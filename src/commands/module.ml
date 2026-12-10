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
  let artifact = Build.plugin ~directives Scaffold.Module snippet in
  State.Synterp.declare ~locality ~name artifact;
  (info, artifact)

let interp ({ name; locality; _ }, artifact) =
  let name = Option.map fst name in
  State.Interp.load_module ~locality ~name artifact
