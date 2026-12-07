Require Import Camltac.Camltac.

(** A literal and the default antiquotation. *)
Camltac Eval ocaml:{{
   let a = {%expr| 1 |} in
   let b = {%expr| 2 |} in
   return {%expr| %expr:{a} + %{b} |}
}}.

(** The other antiquotation kinds. Spliced terms other than the quotation's
    own kind stay placeholders until the result is elaborated. *)
Camltac Eval ocaml:{{
   let* c = {%constr| 3 |} in
   let* o = {%open_constr| 4 |} in
   let p = {%preterm| 5 |} in
   return {%expr| (%constr:{c}, %open_constr:{o}, %preterm:{p}) |}
}}.
