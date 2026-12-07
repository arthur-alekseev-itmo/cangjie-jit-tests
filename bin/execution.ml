type config = { cjc : string; jit : string; runs : int; measure : bool }

type timings = {
  mutable o0_compile : float;
  mutable o0_run : float;
  mutable o2_compile : float;
  mutable o2_run : float;
  mutable jit_total : float;
}

type failure =
  | Process_failure of { stage : string; status : Unix.process_status; stdout : string; stderr : string }
  | Output_mismatch of { reference : bool; expected : string; actual : string }

type state = { test : Test_case.t; index : int; total : int; runs : int }
type outcome =
  | Passed of timings option
  | Failed of { run : int; failure : failure }
  | Skipped of string

type summary = { passed : int; failed : int; skipped : int }

let ( let* ) = Result.bind

let check_case config (test : Test_case.t) totals =
  Process.with_workspace (fun cwd ->
      let capture ?(read_stdout = true) stage program args =
        match Process.capture ~cwd ~measure:config.measure ~read_stdout program args with
        | Ok result -> Ok result
        | Error (status, stdout, stderr) -> Error (Process_failure { stage; status; stdout; stderr })
      in
      let native opt =
        let output = "./native" ^ opt in
        let* _, compile = capture ~read_stdout:false ("cjc " ^ opt ^ " compile")
            config.cjc [opt; test.source; "-o"; output] in
        let* stdout, run = capture ("cjc " ^ opt ^ " run") output [] in
        Ok (stdout, compile, run)
      in
      let* o0, o0_compile, o0_run = native "-O0" in
      let* o2, o2_compile, o2_run = native "-O2" in
      let* actual, jit_total = capture "cangjie-jit -O0 " config.jit [test.source; "--"] in
      if o0 <> o2 then Error (Output_mismatch { reference = true; expected = o0; actual = o2 })
      else if actual <> o0 then Error (Output_mismatch { reference = false; expected = o0; actual })
      else (
        Option.iter (fun t ->
            t.o0_compile <- t.o0_compile +. o0_compile;
            t.o0_run <- t.o0_run +. o0_run;
            t.o2_compile <- t.o2_compile +. o2_compile;
            t.o2_run <- t.o2_run +. o2_run;
            t.jit_total <- t.jit_total +. jit_total) totals;
        Ok ()))

let run_case config state =
  let timings = if config.measure then
      Some { o0_compile = 0.; o0_run = 0.; o2_compile = 0.; o2_run = 0.; jit_total = 0. }
    else None in
  let rec repeat run =
    match check_case config state.test timings with
    | Ok () when run < state.runs -> repeat (run + 1)
    | Ok () -> Passed timings
    | Error failure -> Failed { run; failure }
  in
  repeat 1

let run_suite (config : config) ~jobs ~report_progress ~report_result tests =
  let total = List.length tests in
  let states = List.mapi (fun i test -> { test; index = i + 1; total; runs = config.runs }) tests in
  let before state =
    if Option.is_none state.test.skip_reason then report_progress state
  in
  let work state = match state.test.skip_reason with
    | Some reason -> Skipped reason
    | None -> run_case config state
  in
  let summary = ref { passed = 0; failed = 0; skipped = 0 } in
  let after state outcome =
    report_result state outcome;
    let counts = !summary in
    summary := match outcome with
      | Passed _ -> { counts with passed = counts.passed + 1 }
      | Failed _ -> { counts with failed = counts.failed + 1 }
      | Skipped _ -> { counts with skipped = counts.skipped + 1 }
  in
  Worker_pool.iter ~jobs ~before ~work ~after states;
  !summary
