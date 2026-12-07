Require Import Camltac.Camltac.

Goal forall A B : Prop, A -> (A -> B) -> B.
Proof.
  ocaml:(Ltac2.intros [] >> Ltac2.assumption () <+> return ()).
  intros A B a f.
  ocaml:{{
    let* env = Tactic.env in
    let f = Ltac2.Control.hyp env {%ident| f |} in
    let a = Ltac2.Control.hyp env {%ident| a |} in
    let* t = {%constr| %{f} %{a} |} in
    Ltac2.exact_no_check t
  }}.
Qed.

Goal 1 + 1 = 2.
Proof.
  ocaml:(Ltac2.reflexivity).
Qed.
