(** [Camltac Module M := ocaml:(…)]: definition of Camltac modules. *)

open Camltac_build
open Camltac_compilation

(** {1 Modules} *)

type info =
  { name : (string * Loc.t) option;
    locality : Libobject.locality;
    directives : Build_directives.t
  }

type synterp = info * Compiler.Artifact.t

let synterp ({ name; locality; directives } as info) snippet =
  let name = Option.map fst name in
  let artifact = Build.plugin ~directives (Scaffold.Module { name }) snippet in
  State.Synterp.declare ~locality ~name artifact;
  (info, artifact)

let check_module_shadowing state = function
| Some (name, loc) ->
   if State.Interp.is_loaded name state then
     Feedback.msg_warning ~loc (Pp.(str "Module " ++ str name ++ str " shadows a previously-defined module."));
| None -> ()

let interp ({ name; locality; _ }, artifact) =
  check_module_shadowing (State.Interp.current ()) name;
  let name = Option.map fst name in
  State.Interp.load_module ~locality ~name artifact
