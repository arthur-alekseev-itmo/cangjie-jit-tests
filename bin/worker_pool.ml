let iter ~jobs ~before ~work ~after inputs =
  if jobs <= 1 then
    List.iter (fun input -> before input; after input (work input)) inputs
  else (
    let inputs = Array.of_list inputs in
    let count = Array.length inputs in
    let results = Array.make count None in
    let next = ref 0 and stopped = ref false and workers = ref [] in
    let mutex = Mutex.create () and ready = Condition.create () in
    let locked f =
      Mutex.lock mutex;
      Fun.protect ~finally:(fun () -> Mutex.unlock mutex) f
    in
    let rec worker () =
      let index = locked (fun () ->
          if !stopped || !next = count then count
          else let index = !next in incr next; index) in
      if index < count then (
        let result =
          try Ok (work inputs.(index)) with
          | exn -> Error (exn, Printexc.get_raw_backtrace ())
        in
        locked (fun () ->
            results.(index) <- Some result;
            Condition.signal ready);
        worker ())
    in
    let await index = locked (fun () ->
        let rec wait () = match results.(index) with
          | Some result -> results.(index) <- None; result
          | None -> Condition.wait ready mutex; wait ()
        in
        wait ()) in
    Fun.protect
      ~finally:(fun () ->
        locked (fun () -> stopped := true);
        List.iter Thread.join !workers)
      (fun () ->
        for _ = 1 to min jobs count do
          workers := Thread.create worker () :: !workers
        done;
        Array.iteri (fun index input ->
            before input;
            match await index with
            | Ok result -> after input result
            | Error (exn, backtrace) -> Printexc.raise_with_backtrace exn backtrace)
          inputs))
