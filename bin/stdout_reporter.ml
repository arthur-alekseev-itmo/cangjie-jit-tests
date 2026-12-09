let pretty =
  Unix.isatty Unix.stdout
  && Sys.getenv_opt "TERM" <> Some "dumb"
  && Sys.getenv_opt "NO_COLOR" = None

let case_line ?(prefix = "") ?(ending = "\n") color badge (state : Execution.state) =
  if pretty then
    Printf.printf "%s[\027[1;%dm%s\027[0m] \027[1m%s\027[0m%s%!"
      prefix color badge state.test.name ending
  else
    Printf.printf "[%s] %s\n%!" badge state.test.name

let report_progress state = if pretty then case_line ~ending:"" 34 " .. " state

let report_timings runs totals =
  let t = Statistics.means ~runs totals in
  if pretty then
    Printf.printf
      "  \027[1;34m%-16s\027[0m %14s  %14s  %14s\n\
       \  %-16s %14.3f  %14.3f  %14s\n\
       \  %-16s %14.3f  %14.3f  %14s\n\
       \  %-16s %14s  %14s  %14.3f\n%!"
      (Printf.sprintf "Mean of %d (ms)" runs) "cjc -O0" "cjc -O2" "cangjie-jit"
      "Compile" t.o0_compile_ms t.o2_compile_ms "-"
      "Run" t.o0_run_ms t.o2_run_ms "-"
      "Compile + run" "-" "-" t.jit_total_ms
  else
    Printf.printf
      "  mean of %d (ms): cjc -O0 compile %.3f, run %.3f | cjc -O2 compile %.3f, run %.3f | JIT compile + run %.3f\n%!"
      runs t.o0_compile_ms t.o0_run_ms t.o2_compile_ms t.o2_run_ms t.jit_total_ms

let failure_text = function
  | Execution.Process_failure { stage; status; stdout; stderr } ->
      Printf.sprintf "%s: %s\nstdout:\n%s\nstderr:\n%s" stage (Process.status_text status) stdout stderr
  | Execution.Output_mismatch { reference = true; expected; actual } ->
      Printf.sprintf "reference stdout differs\ncjc -O0:\n%s\ncjc -O2:\n%s" expected actual
  | Execution.Output_mismatch { reference = false; expected; actual } ->
      Printf.sprintf "stdout mismatch\nexpected (cjc):\n%s\nactual (cangjie-jit):\n%s" expected actual

let report_result ~verbose state outcome =
  let prefix = if pretty then "\r" else "" in
  match outcome with
  | Execution.Passed timings ->
      case_line ~prefix 32 (if pretty then " OK " else "PASS") state;
      Option.iter (report_timings state.runs) timings
  | Execution.Failed { run; failure } ->
      case_line ~prefix 31 "FAIL" state;
      if verbose then Printf.printf "run %d: %s\n%!" run (failure_text failure)
  | Execution.Skipped reason ->
      case_line 33 "SKIP" state;
      Printf.printf "  %s\n%!" reason

let report_summary (summary : Execution.summary) =
  Printf.printf "%d passed, %d failed, %d skipped\n" summary.passed summary.failed summary.skipped

let report_error message = Printf.eprintf "error: %s\n" message
