Require Import Camltac.Camltac.
Camltac Check "lib.ml".
Camltac Eval ocaml:(return (Lib.double 1)).
