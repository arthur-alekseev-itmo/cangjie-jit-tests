let emit event fields =
  print_endline (Json.obj (("event", Json.string event) :: fields));
  flush stdout

let case_fields (state : Execution.state) =
  ["test", Json.string state.test.name; "index", Json.int state.index;
   "total", Json.int state.total; "runs", Json.int state.runs]

let report_progress state = emit "progress" (case_fields state)

let failure_json = function
  | Execution.Process_failure { stage; status; stdout; stderr } ->
      let kind, code = match status with
        | Unix.WEXITED code -> "exit", code
        | Unix.WSIGNALED code -> "signal", code
        | Unix.WSTOPPED code -> "stopped", code in
      Json.obj ["kind", Json.string "process_failure"; "stage", Json.string stage;
                "status", Json.string kind; "code", Json.int code;
                "stdout", Json.string stdout; "stderr", Json.string stderr]
  | Execution.Output_mismatch { reference; expected; actual } ->
      Json.obj ["kind", Json.string (if reference then "reference_mismatch" else "stdout_mismatch");
                "expected", Json.string expected; "actual", Json.string actual]

let report_result ~verbose state outcome =
  let fields = match outcome with
    | Execution.Passed timings ->
        let fields = ["status", Json.string "passed"] in
        (match timings with
         | None -> fields
         | Some t -> ("mean_wall_time", Statistics.(to_json (means ~runs:state.Execution.runs t))) :: fields)
    | Execution.Failed { run; failure } ->
        let fields = ["status", Json.string "failed"; "run", Json.int run] in
        if verbose then ("failure", failure_json failure) :: fields else fields
    | Execution.Skipped reason ->
        ["status", Json.string "skipped"; "reason", Json.string reason]
  in
  emit "result" (case_fields state @ fields)

let report_summary (summary : Execution.summary) =
  emit "summary" ["passed", Json.int summary.passed; "failed", Json.int summary.failed;
                  "skipped", Json.int summary.skipped]

let report_error message = emit "error" ["message", Json.string message]
