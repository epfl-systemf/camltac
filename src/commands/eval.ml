(** [Camltac Eval ocaml:(…)]: evaluating OCaml tactics. *)

open Camltac_build
open Camltac_compilation
open Camltac_loader

(** {1 Eval} *)

type synterp = Compiler.Artifact.t

let tactic_type snippet =
  Build.infer_type snippet
  |> Interface.tactic_type
  |> function
    | Ok typ    -> typ
    | Error typ -> CErrors.user_err ~loc:(Snippet.loc snippet)
                     Pp.(str "Expected a value of type _ tactic but got " ++ str typ ++ str " instead.")

let synterp snippet =
  let typ = tactic_type snippet in
  Build.plugin
    ~directives:Build_directives.eval_directives
    ~report_warnings:false
    (Scaffold.Value_tactic { typ }) snippet

let load_tactic artifact =
  let dependencies = Compiler.Artifact.dependencies artifact in
  let file         = Compiler.Artifact.file artifact in
  Loader.load_file ~dependencies `Private file;
  Runtime.Output.get_tactic ()

[%%if rocq >= (9, 2)]
let poly_default = PolyFlags.default
[%%else]
let poly_default = false
[%%endif]

let run_tactic ?proof tactic =
  let env = Global.env () in
  let proof =
    match proof with
    | Some proof ->
       Declare.Proof.get proof
    | None ->
       let sigma = Evd.from_env env in
       Proof.start
         ~name:(Names.Id.of_string "CamltacEval")
         ~poly:poly_default
         sigma []
  in
  let (_, _, result) = Proof.run_tactic env tactic proof in
  result

let interp ?proof artifact =
  load_tactic artifact
  |> run_tactic ?proof
  |> Feedback.msg_info
