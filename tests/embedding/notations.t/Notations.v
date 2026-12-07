Require Import Camltac.Camltac.
Require Import Ltac2.Ltac2.

Set Warnings "-notation-for-abbreviation".

(** Term notations, used twice and nested in other terms. *)
Notation answer :=
  (ocaml:{{ let* c = {%constr| 42 |} in Ltac2.exact_no_check c }} : nat)
  (only parsing).

Check (eq_refl : answer = 42).
Check (eq_refl : answer + answer = 84).

(** A notation with an argument that the quotation does not use. *)
Notation "'ignoring' x" :=
  (x + ocaml:{{ let* c = {%constr| 1 |} in Ltac2.exact_no_check c }})
  (at level 10, only parsing).
Check (eq_refl : ignoring 1 = 2).
Check (eq_refl : ignoring 5 = 6).

(** Nested notations. *)
Notation twice := (answer + answer) (only parsing).
Check (eq_refl : twice = 84).

(** A name bound around the use does not affect names in the quotation. *)
Definition value := 1.
Notation get_value :=
  (ocaml:{{ let* c = {%constr| value |} in Ltac2.exact_no_check c }} : nat)
  (only parsing).
Check (eq_refl : (let value := 2 in get_value) = 1).

(** Ltac and Ltac2 notations. *)
Tactic Notation "ocaml_refl" := ocaml:(Ltac2.reflexivity).
Ltac2 Notation "ocaml_refl2" := ocaml:(Ltac2.reflexivity).

Goal 1 = 1.
Proof. ltac1:(ocaml_refl). Qed.

Goal 1 = 1.
Proof. ocaml_refl2. Qed.
