Require Import Camltac.Camltac.
Require Defs.
Fail Camltac Check ocaml:(Lib.answer).
Import Defs.
Camltac Eval ocaml:(return Lib.answer).
