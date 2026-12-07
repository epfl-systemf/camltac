Require Import Camltac.Camltac.

(** A literal and the default antiquotation. *)
Camltac Eval ocaml:{{
   let a = {%expr| 1 |} in
   let b = {%expr| 2 |} in
   return {%expr| %expr:{a} + %{b} |}
}}.

(** The other antiquotation kinds. Spliced terms other than the quotation's
    own kind stay placeholders until the result is elaborated. Each is printed
    on its own so that the output does not depend on line breaks. *)
Camltac Eval ocaml:{{
   let* c = {%constr| 3 |} in
   return {%expr| %constr:{c} |}
}}.
Camltac Eval ocaml:{{
   let* o = {%open_constr| 4 |} in
   return {%expr| %open_constr:{o} |}
}}.
Camltac Eval ocaml:{{
   let p = {%preterm| 5 |} in
   return {%expr| %preterm:{p} |}
}}.
