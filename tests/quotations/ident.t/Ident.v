Require Import Camltac.Camltac.

(** Literals and interpolations. *)
Camltac Run ocaml:{{
   let open Names in
   let check expected ident = assert (Id.to_string ident = expected) in
   check "x" {%ident| x |};
   let sub = "012" in
   check "ident_012" {%ident| ident_%{sub} |};
   let a = "ab" and b = "cd" in
   check "ab_cd" {%ident| %{a}_%{b} |};
   check "x'" {%ident| x' |};
   check "α" {%ident| α |}
}}.
