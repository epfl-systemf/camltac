Require Import Camltac.Camltac.

Definition id' {A : Type} (x : A) := x.
Notation "'twice' x" := (x + x) (at level 10).

(** Notations and implicit arguments are resolved. *)
Camltac Eval ocaml:(return {%preterm| twice (id' 1) |}).

(** All antiquotation kinds. Spliced terms other than the quotation's
    own kind stay placeholders until the result is elaborated. Each is printed
    on its own so that the output does not depend on line breaks. *)
Camltac Eval ocaml:{{
   let* c = {%constr| 1 |} in
   return {%preterm| %constr:{c} |}
}}.
Camltac Eval ocaml:{{
   let* o = {%open_constr| 2 |} in
   return {%preterm| %open_constr:{o} |}
}}.
Camltac Eval ocaml:{{
   let p = {%preterm| 3 |} in
   return {%preterm| %{p} |}
}}.
Camltac Eval ocaml:{{
   let e = {%expr| 4 |} in
   return {%preterm| %expr:{e} |}
}}.
