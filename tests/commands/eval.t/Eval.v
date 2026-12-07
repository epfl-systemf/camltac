Require Import Camltac.Camltac.

(** Base types. *)
Camltac Eval ocaml:{{ return "Hello" }}.
Camltac Eval ocaml:(return 42).
Camltac Eval ocaml:(return true).
Camltac Eval ocaml:(return ()).

(** Containers. *)
Camltac Eval ocaml:(return [1; 2; 3]).
Camltac Eval ocaml:(return [| "a"; "b" |]).
Camltac Eval ocaml:(return (1, "a", false)).
Camltac Eval ocaml:(return (Some 1, (None : int option))).
Camltac Eval ocaml:(return (Ok 1 : (int, string) result)).

(** Anonymous record-like and variant types. *)
Camltac Eval ocaml:(return (`A 1 : [ `A of int | `B ])).

(** Rocq terms. *)
Camltac Eval ocaml:({%constr| 1 + 1 |}).
Camltac Eval ocaml:({%open_constr| ?[x] |}).
Camltac Eval ocaml:({%constr| forall x : nat, x = S x |}).
Camltac Eval ocaml:(return {%expr| x |}).
Camltac Eval ocaml:(return {%preterm| 1 + 1 |}).

(** Nested terms. *)
Camltac Eval ocaml:(return ({%expr| 1 |}, [{%preterm| 2 |}])).
Camltac Eval ocaml:{{
  let* c = {%constr| 3 |} in
  let* p = {%open_constr| S _ |} in
  return (Some c, [| p |])
}}.

(** Type definition from another module. *)
Camltac Module R := ocaml:{{ type pair = constr * preterm }}.
Camltac Eval ocaml:{{
  let* c = {%constr| 4 |} in
  return ((c, {%preterm| 5 |}) : R.pair)
}}.

(** Long inferred types. *)
Camltac Eval ocaml:{{
  return [ (1, "a long string", [Some [| true; false |]], (3.5, 'c', ((), 2))) ]
}}.
