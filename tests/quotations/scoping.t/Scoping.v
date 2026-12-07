Require Import Camltac.Camltac.

(** Local hypotheses and section variables are in scope. *)
Section S.
  Variable v : nat.
  Definition from_section : nat := ocaml:{{
    let* c = {%constr| v + 1 |} in Ltac2.exact_no_check c
  }}.
End S.
Check (eq_refl : from_section 1 = 2).

(** Names resolve where the quotation is written, even from a delayed function. *)
Definition target := 1.
Camltac Module Delayed := ocaml:{{
  let eager = {%preterm| target |}
  let delayed () = {%preterm| target |}
}}.
Module Other.
  Definition target := true.
  Camltac Eval ocaml:(return Delayed.eager).
  Camltac Eval ocaml:(return (Delayed.delayed ())).
End Other.

(** The same quotation in a loop, with changing antiquotations. *)
Definition sum : nat := ocaml:{{
  let rec loop acc n =
    if n = 0 then return acc else
      let* acc = {%constr| S %{acc} |} in
      loop acc (n - 1)
  in
  let* zero = {%constr| 0 |} in
  let* c = loop zero 5 in
  Ltac2.exact_no_check c
}}.
Check (eq_refl : sum = 5).

(** The same antiquoted quotation reused for goals with different hypotheses. *)
Ltac double_x := ocaml:{{
  let* env = Tactic.env in
  let x = Ltac2.Control.hyp env {%ident| x |} in
  let* c = {%constr| %{x} + %{x} |} in
  Ltac2.exact_no_check c
}}.
Definition double_one : nat. Proof. pose (x := 1). double_x. Defined.
Definition double_two : nat. Proof. pose (x := 2). double_x. Defined.
Check (eq_refl : double_one = 2).
Check (eq_refl : double_two = 4).
