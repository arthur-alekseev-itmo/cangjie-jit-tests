module type Reporter = sig
  val report_progress : Execution.state -> unit
  val report_result : verbose:bool -> Execution.state -> Execution.outcome -> unit
  val report_summary : Execution.summary -> unit
  val report_error : string -> unit
end

let prepare ~json root =
  let log, fd = if json then stderr, Unix.stderr else stdout, Unix.stdout in
  Printf.fprintf log "[PREP] Building cangjie-jit in Release (%s)\n%!" root;
  match Process.run ~cwd:root "python3" ["build.py"] fd Unix.stderr with
  | Unix.WEXITED 0 -> ()
  | status -> failwith ("Release build failed: " ^ Process.status_text status)

let main () =
  let input = ref "tests" and root = ref "../cangjie-jit-standalone" in
  let cjc = ref "cjc" and skip_build = ref false and runs = ref 1 in
  let benchmark = ref false and json = ref false and stats_json = ref None in
  let jobs = ref None in
  let verbose = ref false in
  Arg.parse
    [ "--input-dir", Arg.Set_string input, "DIR Recursively discover .cj cases (default: tests)";
      "--jit-dir", Arg.Set_string root, "DIR Standalone JIT checkout (default: ../cangjie-jit-standalone)";
      "--cjc-path", Arg.Set_string cjc, "PATH Reference compiler (default: cjc)";
      "--skip-build", Arg.Set skip_build, " Use the existing JIT binary without rebuilding";
      "--benchmark", Arg.Set benchmark, " Report mean subprocess wall times";
      "--verbose", Arg.Set verbose, " Include diagnostics for failed tests";
      "--json", Arg.Set json, " Emit newline-delimited JSON reports on stdout";
      "--stats-json", Arg.String (fun path -> stats_json := Some path), "FILE Measure and export per-test timing statistics";
      "--jobs", Arg.Int (fun count -> jobs := Some count), "N Parallel cases (default: 4; 1 when measuring)";
      "--runs", Arg.Set_int runs, "N Run each case N times (default: 1)" ]
    (fun arg -> raise (Arg.Bad ("unexpected argument: " ^ arg)))
    "Usage: dune exec bin/main.exe -- [OPTIONS]";
  let module Report = (val (if !json then (module Json_reporter : Reporter)
                            else (module Stdout_reporter : Reporter))) in
  let error message = Report.report_error message; 2 in
  try
    if !runs < 1 then failwith "--runs must be positive";
    let export = !stats_json in
    let measure = !benchmark || Option.is_some export in
    let jobs = Option.value !jobs ~default:(if measure then 1 else 4) in
    if jobs < 1 then failwith "--jobs must be positive";
    let input = Process.absolute !input and root = Process.absolute !root in
    let tests = Test_case.discover input in
    if tests = [] then failwith ("no .cj tests found in " ^ input);
    let jit = Filename.concat root "build-clang/cangjie-jit" in
    if List.exists (fun (test : Test_case.t) -> Option.is_none test.skip_reason) tests then (
      if not !skip_build then prepare ~json:!json root;
      Unix.access jit [Unix.X_OK]);
    let config : Execution.config =
      { cjc = Process.command !cjc; jit; runs = !runs; measure } in
    let stats = ref [] in
    let report_result state outcome =
      Report.report_result ~verbose:!verbose state outcome;
      match export, outcome with
      | Some _, Execution.Passed (Some timings) ->
          stats := (state, Statistics.means ~runs:state.Execution.runs timings) :: !stats
      | _ -> ()
    in
    let summary = Execution.run_suite config ~jobs ~report_progress:Report.report_progress ~report_result tests in
    Option.iter (fun path -> Statistics.export_json path (List.rev !stats)) export;
    Report.report_summary summary;
    if summary.failed = 0 then 0 else 1
  with
  | Failure message | Sys_error message -> error message
  | Unix.Unix_error (code, operation, path) ->
      error (Printf.sprintf "%s %s: %s" operation path (Unix.error_message code))

let () =
  Random.self_init ();
  exit (main ())
