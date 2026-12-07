Require Import Camltac.Camltac.

(** A literal, a dependent type and binders. *)
Camltac Eval ocaml:({%constr| 1 + 1 |}).
Camltac Eval ocaml:({%constr| forall (n : nat), n = n |}).
Camltac Eval ocaml:({%constr| fun (A : Type) (x : A) => x |}).

(** All antiquotation kinds. *)
Camltac Eval ocaml:{{
   let* c = {%constr| 1 |} in
   let* o = {%open_constr| 2 |} in
   let p = {%preterm| 3 |} in
   let e = {%expr| 4 |} in
   {%constr| (%{c}, %open_constr:{o}, %preterm:{p}, %expr:{e}) |}
}}.

(** Repeated use, and compound OCaml expressions. *)
Camltac Eval ocaml:{{
   let* two = {%constr| 2 |} in
   let pick x _ = x in
   {%constr| %{two} + %{two} + %{pick two 0} |}
}}.

(** Antiquoted expressions are evaluated once each. *)
Camltac Run ocaml:{{
   let count = ref 0 in
   let next () = incr count; {%preterm| 0 |} in
   ignore {%preterm| %{next ()} + %{next ()} |};
   assert (!count = 2)
}}.
