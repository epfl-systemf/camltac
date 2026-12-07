Require Import Camltac.Camltac.
Require Import Ltac2.Ltac2.

(** OCaml in Ltac2 *)

Ltac2 zero () := ocaml:(let* zero = {%constr| 0 |} in Ltac2.exact_no_check zero).

Definition zero := ltac2:(zero ()).
Print zero.

(** Direct use, repeated calls and catching failures. *)
Ltac2 refl () := ocaml:(Ltac2.reflexivity).
Ltac2 failing () := ocaml:(fail (Pp.str "nope")).

Goal 1 = 1 /\ 2 = 2.
Proof.
  split.
  - ocaml:(Ltac2.reflexivity).
  - refl ().
Qed.

Goal 1 = 1.
Proof.
  Control.plus failing (fun _ => Message.print (Message.of_string "recovered")).
  Fail failing ().
  refl ().
Qed.

Print Ltac2 refl.
