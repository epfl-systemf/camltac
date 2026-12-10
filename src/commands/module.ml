(** [Camltac Module M := ocaml:(…)]: definition of Camltac modules. *)

open Camltac_build
open Camltac_compilation
open Camltac_session
open Camltac_persistence
open Vo_file

(** {1 Modules} *)

type info =
  { name : (string * Loc.t) option;
    locality : Libobject.locality;
    directives : Build_directives.t
  }

(** {2 Synterp} *)

type synterp = info * Compiler.Artifact.t

type vo_module_declaration =
  { name : string option;
    artifact : Compiler.Artifact.t
  }

let vo_record_declaration : (Libobject.locality * vo_module_declaration) -> unit =
  Vo_file.record
    ~stage:Summary.Stage.Synterp
    ~encoder:{
      encode = (fun { name; artifact } -> name, Logical_artifact.of_physical artifact);
      decode = (fun (name, artifact)   -> { name; artifact = Logical_artifact.to_physical artifact })
    }
    ~f:(fun { name; artifact } -> State.Synterp.declare_module ~name artifact)
    ~subst:(fun (subst, x) -> x)
    "Camltac:MODULE-DECLARATION"

let synterp ({ name; locality; directives } as info) snippet =
  let name = Option.map fst name in
  let artifact = Build.plugin ~directives Scaffold.Module snippet in
  State.Synterp.declare_module ~name artifact;
  vo_record_declaration (locality, { name; artifact });
  (info, artifact)

(** {2 Interp} *)

type vo_module_load =
  { name : string option;
    artifact : Compiler.Artifact.t;
    env : Runtime.Environment.t
  }

let vo_record_load : (Libobject.locality * vo_module_load) -> unit =
  Vo_file.record
    ~stage:Summary.Stage.Interp
    ~encoder:{
      encode = (fun { name; artifact; env } -> name, Logical_artifact.of_physical artifact, env);
      decode = (fun (name, artifact, env)   -> { name; artifact = Logical_artifact.to_physical artifact; env })
    }
    ~f:(fun { name; artifact; env } ->
      let _ = Runtime.Environment.with_env ~env (fun () -> State.Interp.load_module ~name artifact) in
      ())
    ~subst:(fun (subst, m) -> { m with env = Runtime.Environment.apply_subst subst m.env })
    "Camltac:MODULE-LOAD"

let interp ({ name; locality; _ }, artifact) =
  let name = Option.map fst name in
  (* Load immediately to get the replay env. *)
  let (), env =
    Runtime.Environment.with_env
      ~env:Runtime.Environment.empty
      (fun () -> State.Interp.load_module ~name artifact)
  in
  vo_record_load (locality, { name; artifact; env })
