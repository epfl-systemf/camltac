(** Build process for Camltac snippets.

    This module orchestrates the build process for Camltac snippets by
    calling the compiler with the right context. *)

open Camltac_workspace
open Camltac_compilation
open Camltac_loader
open Camltac_session

(** {1 Context} *)

type ctxt =
  { (* Environment *)
    workspace : Workspace.t;
    file : Filesystem.Path.t;
    args : Compilation_args.t;

    (* State *)
    loaded_units : CString.Set.t;
    aliases : (string * string) list;
  }

let default_args =
  let open Compilation_args in
  empty
  |> add_packages ["rocq-camltac.plugin.runtime"; "rocq-camltac.plugin.api"; "ppx_rocq.runtime"]
  |> add_open_modules ["Api"; "Prelude"]

let current_args () =
  let modules = State.Synterp.artifacts () in
  let open Compilation_args in
  default_args
  |> add_packages (List.concat_map Compiler.Artifact.dependencies modules)
  |> add_include_dirs (List.map Compiler.Artifact.dirname modules)

let pp_flag ~workspace ~file ~ppxs snippet =
  match Preprocessor.select ~workspace ~file ~ppxs ~source:(Snippet.contents snippet) with
  | Ok pp -> Preprocessor.pp_flag pp
  | Error err ->
     CErrors.user_err ~loc:(Snippet.loc snippet)
       Pp.(str "Compilation of PPX driver failed with exit code " ++ int err)

let compilation_args ~workspace ~file ~directives snippet =
  current_args ()
  |> Build_directives.extend_args directives
  |> Compilation_args.add_pp (pp_flag ~workspace ~file ~ppxs:directives.Build_directives.ppx snippet)

let dirpath_to_path dirpath =
  let open Names in
  DirPath.repr dirpath
  |> List.rev_map Id.to_string
  |> String.concat Filename.dir_sep

let current_context ?(directives = Build_directives.empty) snippet =
  let workspace    = Workspace.at (Session_info.cwd ()) in
  let file         = dirpath_to_path (Session_info.current_library_path ()) in
  let aliases      = CString.Map.bindings (State.Synterp.module_name_map ()) in
  let args         = compilation_args ~workspace ~file ~directives snippet in
  let loaded_units = Loader.loaded_units () in
  { workspace; file; args; aliases; loaded_units }

(** {1 Common build steps} *)

let scaffold ~ctxt kind snippet =
  let aliases = ctxt.aliases in
  Scaffold.make kind ~aliases snippet

let create_source_file ~ctxt contents =
  let workspace = ctxt.workspace in
  let file = ctxt.file in
  let n = State.Synterp.fresh_snippet_id () in
  Source_file.create ~workspace ~file ~n contents

let create_merlin_file ~ctxt source_file =
  let workspace = ctxt.workspace in
  let args = ctxt.args in
  Editor_support.create_merlin_file ~workspace ~args source_file;
  source_file

let fresh_build_file basename ~linked_units =
  let n = ref 0 in
  let prefix = Filename.remove_extension basename ^ "__" in
  let filename () = prefix ^ string_of_int !n ^ ".ml" in
  while CString.Set.mem (Filesystem.Path.module_name (filename ())) linked_units do
    n := !n + 1
  done;
  filename ()

let create_build_file ~ctxt source_file =
  let workspace = ctxt.workspace in
  let fresh name = fresh_build_file name ~linked_units:ctxt.loaded_units in
  Build_file.copy_source ~workspace ~fresh source_file

(** "Ghost" files are build files that do not have a corresponding
    source file. *)
let create_ghost_file ~ctxt ~file contents =
  let workspace = ctxt.workspace in
  let file = Filename.concat ctxt.file file in
  Build_file.generate ~workspace ~file contents

let compile ~ctxt ?(report_warnings = true) ~source mode build_file =
  let args = ctxt.args in
  let result, diagnostics = Compiler.compile ~args mode build_file in
  if report_warnings then Error_reporter.report_all ~source diagnostics;
  match result with
  | Ok artifact -> artifact
  | Error code  ->
     Error_reporter.report_all ~source diagnostics;
     (* Fallback to a generic message if [report_all] doesn't already raise. *)
     CErrors.user_err ~loc:(Snippet.loc source)
       Pp.(str "Compilation failed with exit code " ++ int code)

(** {1 Plugins} *)

let plugin ?directives ?(report_warnings = true) kind snippet =
  let ctxt = current_context ?directives snippet in
  scaffold ~ctxt kind snippet
  |> create_source_file ~ctxt
  |> create_merlin_file ~ctxt
  |> create_build_file ~ctxt
  |> compile ~report_warnings ~ctxt (Compiler.Plugin { linkall = true }) ~source:snippet

(** {1 Type inference} *)

let parse_interface artifact =
  Compiler.Artifact.file artifact
  |> Build_file.resolve
  |> Filesystem.read
  |> String.trim
  |> Interface.parse

let infer_type snippet =
  let ctxt = current_context snippet in
  scaffold ~ctxt Scaffold.Expression snippet
  |> create_source_file ~ctxt
  |> create_merlin_file ~ctxt
  |> create_build_file ~ctxt
  |> compile ~ctxt ~source:snippet Compiler.Infer_interface
  |> parse_interface

let infer_interface snippet =
  let ctxt = current_context snippet in
  scaffold ~ctxt Scaffold.Module snippet
  |> create_ghost_file ~ctxt ~file:"check.ml"
  |> compile ~ctxt ~source:snippet Compiler.Infer_interface
  |> parse_interface
