let absolute path =
  if Filename.is_relative path then Filename.concat (Sys.getcwd ()) path else path

let command path = if String.contains path '/' then absolute path else path

let rec remove_tree path =
  match (Unix.lstat path).st_kind with
  | Unix.S_DIR ->
      Sys.readdir path |> Array.iter (fun name -> remove_tree (Filename.concat path name));
      Unix.rmdir path
  | _ -> Unix.unlink path

let with_workspace f =
  let parent = absolute (Filename.get_temp_dir_name ()) in
  let rec create () =
    let path = Filename.concat parent (Printf.sprintf "cangjie-jit-tests-%06x" (Random.bits ())) in
    match Unix.mkdir path 0o700 with
    | () -> path
    | exception Unix.Unix_error (Unix.EEXIST, _, _) -> create ()
  in
  let path = create () in
  Fun.protect ~finally:(fun () -> remove_tree path) (fun () -> f path)

let run ~cwd program args stdout stderr =
  (* chdir belongs in the child: all worker threads share the parent's cwd. *)
  let shell = "/bin/sh" in
  let argv = Array.of_list
      (shell :: "-c" :: "cd \"$1\" && shift && exec \"$@\"" :: shell :: cwd :: program :: args) in
  let pid = Unix.create_process shell argv Unix.stdin stdout stderr in
  let rec wait () =
    match Unix.waitpid [] pid with
    | _, status -> status
    | exception Unix.Unix_error (Unix.EINTR, _, _) -> wait ()
  in
  wait ()

let status_text = function
  | Unix.WEXITED n -> Printf.sprintf "exit %d" n
  | Unix.WSIGNALED n -> Printf.sprintf "signal %d" n
  | Unix.WSTOPPED n -> Printf.sprintf "stopped by signal %d" n

let with_output path f =
  let fd = Unix.openfile path [Unix.O_WRONLY; Unix.O_CREAT; Unix.O_TRUNC; Unix.O_CLOEXEC] 0o600 in
  Fun.protect ~finally:(fun () -> Unix.close fd) (fun () -> f fd)

let capture ~cwd ~measure ~read_stdout program args =
  (* Files let the child write both streams without a pipe filling before wait. *)
  let stdout_path = Filename.concat cwd "stdout" in
  let stderr_path = Filename.concat cwd "stderr" in
  let status, elapsed =
    with_output stdout_path (fun stdout ->
        with_output stderr_path (fun stderr ->
            if measure then (
              let start = Unix.gettimeofday () in
              let status = run ~cwd program args stdout stderr in
              status, Unix.gettimeofday () -. start)
            else run ~cwd program args stdout stderr, 0.))
  in
  let read path = In_channel.with_open_bin path In_channel.input_all in
  match status with
  | Unix.WEXITED 0 -> Ok ((if read_stdout then read stdout_path else ""), elapsed)
  | _ -> Error (status, read stdout_path, read stderr_path)
