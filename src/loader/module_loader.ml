(** Module loader. *)

open Camltac_compilation

(** {1 Loading modules} *)

let link_module ~name file =
  match name with
  | Some name -> Loader.load_file `Public file
  | None      -> Loader.load_file `Private file

let load_module ?(env = Runtime.Environment.empty) ~name artifact =
  let (), env = Runtime.Environment.with_env ~env
    (fun () ->
      match name with
      | Some name when Loader.is_loaded artifact -> ()
      | _                                        -> link_module ~name artifact)
  in
  env
