(** Low-level interface to [ocamlfind]. *)

(** {1 [ocamlfind]} *)

[%%if rocq >= (9, 1)]
let ocamlfind () = Boot.Env.ocamlfind ()
[%%else]
let ocamlfind () = Envars.ocamlfind ()
[%%endif]

let run_command ?stdout ?stderr prog args =
  let command = Filename.quote_command prog ?stdout ?stderr args in
  let err = Sys.command command in
  if err = 0 then Ok () else Error err

let run_ocamlfind ?stdout ?stderr args =
  run_command ?stdout ?stderr (ocamlfind ()) args

(** {1 [ocamlfind ocamlc]/[ocamlopt] *)

(** {2 Building the argument list} *)

type mode =
  | Plugin of { linkall: bool }
  | Executable of { linkall: bool; linkpkg: bool }
  | Infer_interface

let output_extension mode ~backend =
  match mode, backend with
  | Plugin _, `Native   -> ".cmxs"
  | Plugin _, `Bytecode -> ".cma"
  | Executable _    , _ -> ".exe"
  | Infer_interface , _ -> ".check.mli"

let arguments name list =
  let[@tail_mod_cons] rec loop = function
    | [] -> []
    | arg :: args -> name :: arg :: loop args
  in
  loop list

let compilation_args
      ~backend
      ~packages
      ~include_dirs ~open_modules
      ?optimize
      ?pp
      ~extra_args
      mode
      impl =
  let out = Filename.remove_extension impl ^ output_extension mode ~backend in
  let out = if Filename.is_relative out then Filename.concat (Sys.getcwd ()) out else out in
  let args =
     (match mode, backend with
      | Plugin _, `Native   -> ["-shared"]
      | Plugin _, `Bytecode -> ["-a"]
      | Executable _    , _ -> []
      | Infer_interface , _ -> ["-i"])
    @ ["-impl"; impl]
    @ (if mode <> Infer_interface then ["-o"; out] else [])
    @ (match optimize, backend with
      | Some `O2, `Native -> ["-O2"]
      | Some `O3, `Native -> ["-O3"]
      | _       , _       -> [])
    @ arguments "-package" packages
    @ arguments "-I" include_dirs
    @ arguments "-open" open_modules
    @ (match pp with
      | Some pp -> ["-pp"; pp]
      | None    -> [])
    @ (match mode with
      | Plugin { linkall = true }
      | Executable { linkall = true; _ } -> ["-linkall"]
      | _                                -> [])
    @ (match mode with
      | Executable { linkpkg = true; _ } -> ["-linkpkg"]
      | _                                -> [])
    @ ["-color"; "never"; "-error-style"; "short"] (* Options for easier parsing. *)
    @ ["-thread"] (* Silence [ocamlfind] warning on OCaml 4.14; see PR #79. *)
    @ extra_args
  in
  args, out

(** {2 Calling the compiler} *)

let ocamlc
      ?(backend = (if Sys.backend_type = Sys.Native then `Native else `Bytecode))
      ?(packages = [])
      ?(include_dirs = [])
      ?(open_modules = [])
      ?optimize
      ?pp
      ?(extra_args = [])
      mode impl =
  let compiler =
    match backend with
    | `Native   -> "ocamlopt"
    | `Bytecode -> "ocamlc"
  in
  let args, out =
    compilation_args
      ~backend
      ~packages
      ~include_dirs
      ~open_modules
      ?optimize
      ?pp
      ~extra_args
      mode impl
  in
  (* The output of [Infer_interface] is printed on the standard output. *)
  let stdout =
    match mode with
    | Infer_interface -> Some out
    | _               -> None
  in
  let stderr = Filename.remove_extension out ^ ".stderr" in
  let get_diagnostics () = In_channel.with_open_text stderr Diagnostic.parse in
  match run_ocamlfind ?stdout ~stderr (compiler :: args) with
  | Ok ()      -> Ok out, get_diagnostics ()
  | Error code -> Error code, get_diagnostics ()
