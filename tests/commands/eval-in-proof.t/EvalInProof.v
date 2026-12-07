Require Import Camltac.Camltac.

(** Eval outside of a proof is covered by [Eval.v]. *)

(** Uses a hypothesis. *)
Goal forall x : nat, True.
Proof.
  intros.
  Camltac Eval ocaml:{{
    let* env = Tactic.env in
    return (Ltac2.Control.hyp env {%ident| x |})
  }}.
  exact I.
Qed.

(** Zero, one and several goals. *)
Goal True /\ True.
Proof.
  Camltac Eval ocaml:(return 1).
  split.
  Camltac Eval ocaml:(return 2).
  all: exact I.
  Camltac Eval ocaml:(return 3).
Qed.

(** The effects of the tactic on the proof are discarded. *)
Goal True.
Proof.
  Camltac Eval ocaml:{{
    let* c = {%constr| I |} in
    Ltac2.exact_no_check c
  }}.
  exact I.
Qed.

(** Evar assignments are discarded too. *)
Goal exists n : nat, n = 0.
Proof.
  eexists.
  Camltac Eval ocaml:(Ltac2.reflexivity).
  instantiate (1 := 0).
  reflexivity.
Qed.
