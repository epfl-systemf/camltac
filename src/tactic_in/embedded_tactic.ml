(** Embedded tactics. *)

open Camltac_build
open Camltac_compilation
open Camltac_loader

type raw =
  { source: Snippet.t;
    artifact: Compiler.Artifact.t
  }

type glob =
  { source: Snippet.t;
    env: Runtime.Environment.t;
    artifact: State.Logical_artifact.t
  }

(** {2 Embedding} *)

let embed (source: Snippet.t) =
  let artifact = Build.plugin Scaffold.Unit_tactic source in
  { source; artifact }

(** {2 Globalization} *)

let globalize glob_sign ({ source; artifact }: raw) =
  let env = Runtime.Environment.capture glob_sign in
  let artifact = State.Logical_artifact.of_physical artifact in
  { source; env; artifact }

(** {2 Module substitution} *)

let mod_subst s glob =
  let f = Detyping.subst_glob_constr (Global.env ()) s in
  let env = Runtime.Environment.map f glob.env in
  { glob with env }

let subst_notation_vars f glob =
  let env = Runtime.Environment.map_unresolved f glob.env in
  { glob with env }

(** {2 Interpretation} *)

let load_tactic artifact =
  (* TODO: Deduplicate with Eval? *)
  let dependencies = Compiler.Artifact.dependencies artifact in
  let file         = Compiler.Artifact.file artifact in
  Loader.load_file ~dependencies `Private file;
  Runtime.Output.get_tactic ()

let interp { source; env; artifact } =
  let artifact = State.Logical_artifact.to_physical artifact in
  let tactic, _ = Runtime.Environment.with_env ~env (fun () -> load_tactic artifact) in
  tactic

(** {2 Printers} *)

let print_raw _env _evd ({ source; _ }: raw) =
  Pp.str (Snippet.contents source)

let print_glob _env _evd ({ source; _ }: glob) =
  Pp.str (Snippet.contents source)
