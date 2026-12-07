Require Import Camltac.Camltac.

(** Tests for OCaml-in-term quotations. *)

Check (1 + ocaml:(return ())). (* 1 + ltac:(idtac) *)

Goal nat.
Proof.
  pose (a := 1).
  pose (b := 2).
  refine ocaml:(
    let open Ltac2 in
    let* env = Tactic.env in
    let a = Control.hyp env {%ident| a |} in
    let b = Control.hyp env {%ident| b |} in
    let* c = {%constr| %{a} + %{b} |} in
    exact_no_check c
  ).
Qed.

Goal forall x y, x = 1 /\ 1 = y -> x = y.
Proof.
  intros.
  refine ocaml:(Ltac2.etransitivity).
  all: destruct H; eassumption.
Qed.

Camltac Module T := ocaml:{{
  let nat_of n =
    let rec loop n =
      if n = 0 then {%constr| O |} else
        let* m = loop (n - 1) in {%constr| S %{m} |}
    in
    let* c = loop n in
    Ltac2.exact_no_check c
}}.

(** With and without an expected type. *)
Definition typed : nat := ocaml:(T.nat_of 1).
Definition untyped := (ocaml:(T.nat_of 2) : nat).

(** In a binder's type, under binders, and several in one term. *)
Definition binder_type (x : ocaml:{{ let* c = {%constr| nat |} in Ltac2.exact_no_check c }}) := x.
Definition under_binder := fun x : nat => x + ocaml:(T.nat_of 3).
Definition several := ((ocaml:(T.nat_of 1) : nat), (ocaml:(T.nat_of 2) : nat)).
Check (eq_refl : under_binder 0 = 3).
Check (eq_refl : several = (1, 2)).

(** [exact]. *)
Goal nat.
Proof. exact ocaml:(T.nat_of 4). Qed.

(** Unresolved evars are an error. *)
Fail Definition evar : nat := ocaml:{{
  let* c = {%open_constr| _ : nat |} in Ltac2.exact_no_check c
}}.

(** Universe polymorphism. *)
Polymorphic Definition poly (A : Type) : Type := ocaml:{{
  let* env = Tactic.env in
  Tactics.exact_check (Ltac2.Control.hyp env {%ident| A |})
}}.
Check (eq_refl : poly nat = nat).

(** Printing shows the source. *)
Ltac print_me := idtac; exact ocaml:(T.nat_of 1).
Print Ltac print_me.

Set Warnings "-notation-for-abbreviation".

Notation inner :=
  (ocaml:{{ let* c = {%constr| 0 |} in Ltac2.exact_no_check c }} : nat)
  (only parsing).
Camltac Eval ocaml:{{ {%constr| inner |} }}.
