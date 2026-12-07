Require Import Camltac.Camltac.
(** Stored tactics work from compiled files, with their dependencies. *)
Require Import StoredDefs.
Require Ltac2.Ltac2.
Check (eq_refl : from_term = 0).
Check (eq_refl : from_notation = 1).
Definition via_ltac : nat. Proof. from_ltac. Defined.
Check (eq_refl : via_ltac = 1).
Import Ltac2.Ltac2.
Definition via_ltac2 : nat. Proof. L2.from_ltac2 (). Defined.
Check (eq_refl : via_ltac2 = 1).
