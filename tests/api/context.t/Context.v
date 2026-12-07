Require Import Camltac.Camltac.

(** Tactics act on goals, so they are tested inside proofs. *)
Camltac Module Cx := ocaml:{{
  let say s = let* () = return () in Feedback.msg_info (Pp.str s); return ()
  let nope () = fail (Pp.str "nope")
  let prove () = let* c = {%constr| I |} in Ltac2.exact_no_check c
}}.

Camltac Module Show_env := ocaml:{{
  let hyps () =
    let* current_env = Tactic.env in
    let* _evd = Tactic.sigma in
    let count = List.length (Environ.named_context current_env) in
    Feedback.msg_info (Pp.int count);
    return ()
}}.

(** [hyps] prints the number of local hypotheses in [env]. With one goal, [env]
    is its context; otherwise it is the global one. *)
Goal nat -> nat -> True /\ True.
Proof.
  intros a b.
  ocaml:(Show_env.hyps ()).
  split.
  Camltac Eval ocaml:(Show_env.hyps ()).
  all: exact I.
  Camltac Eval ocaml:(Show_env.hyps ()).
Qed.

(** Evars assigned in a failed branch are restored. *)
Goal exists n : nat, n = 1.
Proof.
  eexists.
  ocaml:{{ (Ltac2.reflexivity >> Cx.nope ()) <+> return () }}.
  Show.
  instantiate (1 := 1).
  reflexivity.
Qed.
