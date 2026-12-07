Require Import Camltac.Camltac.
Require Import DepDefs.
Camltac Run ocaml:(assert (Str.string_match Dep.regex (Dep.show Dep.A) 0)).
