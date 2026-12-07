Require Import Camltac.Camltac.

Definition id' {A : Type} (x : A) := x.
Notation "'twice' x" := (x + x) (at level 10).

(** Notations and implicit arguments are resolved. *)
Camltac Eval ocaml:(return {%preterm| twice (id' 1) |}).

(** All antiquotation kinds. Spliced terms other than the quotation's
    own kind stay placeholders until the result is elaborated. *)
Camltac Eval ocaml:{{
   let* c = {%constr| 1 |} in
   let* o = {%open_constr| 2 |} in
   let p = {%preterm| 3 |} in
   let e = {%expr| 4 |} in
   return {%preterm| (%constr:{c}, %open_constr:{o}, %{p}, %expr:{e}) |}
}}.
