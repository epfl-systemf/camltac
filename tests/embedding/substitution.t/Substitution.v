Require Import Camltac.Camltac.

Module Type PARAM.
  Parameter n : nat.
End PARAM.

(** Quotations in a functor body must follow the argument of each application. *)
Module Functor (P : PARAM).
  Definition term : nat := ocaml:{{
    let* c = {%constr| P.n |} in Ltac2.exact_no_check c
  }}.
End Functor.

Module One. Definition n := 1. End One.
Module Two. Definition n := 2. End Two.

Module F1 := Functor One.
Module F2 := Functor Two.

Check (eq_refl : F1.term = 1).
Check (eq_refl : F2.term = 2).
