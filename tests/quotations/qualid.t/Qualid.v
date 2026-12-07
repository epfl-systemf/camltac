Require Import Camltac.Camltac.

Camltac Run ocaml:{{
   let check expected qualid = assert (Libnames.string_of_qualid qualid = expected) in
   check "nat" {%qualid| nat |};
   check "Corelib.Init.Datatypes.nat" {%qualid| Corelib.Init.Datatypes.nat |};
   let m = "Datatypes" in
   check "Datatypes.nat" {%qualid| %{m}.nat |}
}}.
