(** Module loader. *)

open Camltac_compilation

(** {1 Loading modules} *)

let link_module ~name file =
  match name with
  | Some name -> Loader.load_file `Public file
  | None      -> Loader.load_file `Private file

(** {2 Module initializers}

    If the named module is already linked in the current process, we rerun its
    module initializers instead, which were registered through
    {!Runtime.Output.register_module}.
 *)

let run_module_initializers ~name =
  Runtime.Output.get_module name ()

let load_module ?(env = Runtime.Environment.empty) ~name artifact =
  let (), env = Runtime.Environment.with_env ~env
    (fun () ->
      match name with
      | Some name when Loader.is_loaded artifact -> run_module_initializers ~name
      | _                                        -> link_module ~name artifact)
  in
  env
