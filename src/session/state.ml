(** Camltac's session state. *)

open Camltac_compilation
open Camltac_loader

[%%if rocq >= (9, 4)]
open Summary.Ref
[%%endif]

(** {1 Synterp state} *)

module Synterp = struct
  let snippet_id =
    Summary.ref
      ~stage:Synterp
      ~name:"Camltac:SNIPPET-ID"
      0

  let fresh_snippet_id () =
    let id = !snippet_id in
    snippet_id := id + 1;
    id

  let declared_modules =
    Summary.ref
      ~stage:Synterp
      ~name:"Camltac:DECLARED-MODULES"
      CString.Map.empty

  let declare_module ~name artifact =
    match name with
    | Some name -> declared_modules := CString.Map.add name artifact !declared_modules
    | None      -> ()

  let module_exists name =
    CString.Map.mem name !declared_modules

  let artifacts () =
    CString.Map.bindings !declared_modules |> List.map snd

  let module_name_map () =
    CString.Map.map Compiler.Artifact.unit_name !declared_modules
end

(** {1 Interp state} *)

module Interp = struct
  let loaded_modules =
    Summary.ref
      ~stage:Interp
      ~name:"Camltac:LOADED-MODULES"
      CString.Set.empty

  let is_loaded modname =
    CString.Set.mem modname !loaded_modules

  let mark_loaded name =
    loaded_modules := CString.Set.add name !loaded_modules

  let load_named_module ~name file =
    Loader.load_file `Public file;
    mark_loaded name

  let load_module ~name artifact =
    (* TODO: Warn when the artifact was loaded in the VSRocq language server by another document. *)
    match name with
    | None      -> Loader.load_file `Private artifact
    | Some name ->
       if not (Loader.is_loaded artifact) then
         load_named_module ~name artifact
end
