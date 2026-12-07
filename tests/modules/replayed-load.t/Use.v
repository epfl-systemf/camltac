Require Import Camltac.Camltac.
From R Require Defs.
Definition captured := true.
Camltac Eval ocaml:(return Captured.term).
