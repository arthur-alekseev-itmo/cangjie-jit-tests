let string value =
  let buffer = Buffer.create (String.length value + 2) in
  Buffer.add_char buffer '"';
  let rec loop i =
    if i < String.length value then
      match value.[i] with
      | ('"' | '\\') as c -> Buffer.add_char buffer '\\'; Buffer.add_char buffer c; loop (i + 1)
      | c when c < ' ' -> Printf.bprintf buffer "\\u%04x" (Char.code c); loop (i + 1)
      | c when c < '\128' -> Buffer.add_char buffer c; loop (i + 1)
      | _ ->
          let decoded = String.get_utf_8_uchar value i in
          let length = Uchar.utf_decode_length decoded in
          if Uchar.utf_decode_is_valid decoded then Buffer.add_substring buffer value i length
          else Buffer.add_string buffer "\\ufffd";
          loop (i + length)
  in
  loop 0;
  Buffer.add_char buffer '"';
  Buffer.contents buffer

let obj fields =
  "{" ^ String.concat "," (List.map (fun (key, value) -> string key ^ ":" ^ value) fields) ^ "}"

let int = string_of_int
let float value = Printf.sprintf "%.17g" value
