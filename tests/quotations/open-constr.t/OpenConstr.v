Require Import Camltac.Camltac.

(** Anonymous and named holes. *)
Camltac Eval ocaml:({%open_constr| 1 + _ |}).
Camltac Eval ocaml:({%open_constr| ?[x] |}).

(** An evar survives to a later quotation. *)
Camltac Eval ocaml:{{
  let* hole = {%open_constr| ?[y] : nat |} in
  {%open_constr| %{hole} + %{hole} |}
}}.

(** All antiquotation kinds. *)
Camltac Eval ocaml:{{
   let* c = {%constr| 1 |} in
   let* o = {%open_constr| 2 |} in
   let p = {%preterm| 3 |} in
   let e = {%expr| 4 |} in
   {%open_constr| (%constr:{c}, %{o}, %preterm:{p}, %expr:{e}, _ : nat) |}
}}.
