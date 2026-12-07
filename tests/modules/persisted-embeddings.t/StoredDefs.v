Require Import Camltac.Camltac.
Require Ltac2.Ltac2.

#[export] Camltac Module Helper := ocaml:{{
  let exact_nat n =
    let* c = if n = 0 then {%constr| 0 |} else {%constr| 1 |} in
    Ltac2.exact_no_check c
}}.

Definition from_term : nat := ocaml:(Helper.exact_nat 0).
Set Warnings "-notation-for-abbreviation".

Notation from_notation := (ocaml:(Helper.exact_nat 1) : nat) (only parsing).
Ltac from_ltac := ocaml:(Helper.exact_nat 1).

Module L2.
  Import Ltac2.Ltac2.
  Ltac2 from_ltac2 () := ocaml:(Helper.exact_nat 1).
End L2.
