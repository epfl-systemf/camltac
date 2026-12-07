(** Tests for OCaml in Ltac. *)

From Camltac Require Import Camltac.

Goal forall x : nat, x = x.
Proof.
  ocaml:(Ltac2.reflexivity).
Qed.

(** Sequencing, [all:] and branching. *)
Goal True /\ True.
Proof.
  split; ocaml:{{
    let* c = {%constr| I |} in Ltac2.exact_no_check c
  }}.
Qed.

Goal 1 = 1 /\ 2 = 2.
Proof.
  split.
  all: ocaml:(Ltac2.reflexivity).
Qed.

(** Failures can be caught from Ltac. *)
Goal 1 = 1.
Proof.
  first [ ocaml:(fail (Pp.str "nope")) | idtac "recovered" ].
  try ocaml:(fail (Pp.str "nope")).
  Fail ocaml:(fail (Pp.str "nope")).
  ocaml:(Ltac2.reflexivity).
Qed.

(** In a definition, used repeatedly and with arguments. *)
Ltac reflexivity' := ocaml:(Ltac2.reflexivity).
Ltac after t := t; ocaml:(Ltac2.reflexivity).

Goal 1 = 1 /\ 2 = 2.
Proof. split; reflexivity'. Qed.

Goal forall n : nat, n = n.
Proof. after ltac:(intro). Qed.

Print Ltac reflexivity'.
