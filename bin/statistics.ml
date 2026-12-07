type means = {
  o0_compile_ms : float;
  o0_run_ms : float;
  o2_compile_ms : float;
  o2_run_ms : float;
  jit_total_ms : float;
}

let means ~runs (t : Execution.timings) =
  let ms seconds = seconds *. 1000. /. float_of_int runs in
  { o0_compile_ms = ms t.o0_compile; o0_run_ms = ms t.o0_run;
    o2_compile_ms = ms t.o2_compile; o2_run_ms = ms t.o2_run;
    jit_total_ms = ms t.jit_total }

let to_json t =
  Json.obj [
    "cjc_o0_compile_ms", Json.float t.o0_compile_ms;
    "cjc_o0_run_ms", Json.float t.o0_run_ms;
    "cjc_o2_compile_ms", Json.float t.o2_compile_ms;
    "cjc_o2_run_ms", Json.float t.o2_run_ms;
    "jit_compile_and_run_ms", Json.float t.jit_total_ms;
  ]

let export_json path cases =
  Out_channel.with_open_bin path (fun channel ->
      output_string channel "{\"tests\":[";
      List.iteri (fun index ((state : Execution.state), means) ->
          if index > 0 then output_char channel ',';
          output_string channel (Json.obj [
              "test", Json.string state.test.name;
              "runs", Json.int state.runs;
              "mean_wall_time", to_json means;
            ])) cases;
      output_string channel "]}\n")
