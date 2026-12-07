type t = { name : string; source : string; skip_reason : string option }

let skip_reason source =
  let prefix = "// SKIP:" in
  In_channel.with_open_bin source (fun channel ->
      match In_channel.input_line channel with
      | Some line when String.starts_with ~prefix line ->
          let start = String.length prefix in
          let reason = String.trim (String.sub line start (String.length line - start)) in
          if reason = "" then None else Some reason
      | _ -> None)

let discover root =
  let rec walk relative =
    let dir = Filename.concat root relative in
    Sys.readdir dir |> Array.to_list |> List.sort String.compare
    |> List.concat_map (fun name ->
        let name = Filename.concat relative name in
        let source = Filename.concat root name in
        match (Unix.lstat source).st_kind with
        | Unix.S_DIR -> walk name
        | Unix.S_REG when Filename.check_suffix name ".cj" ->
            [{ name; source; skip_reason = skip_reason source }]
        | _ -> [])
  in
  walk ""
