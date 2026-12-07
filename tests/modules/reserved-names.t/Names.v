Require Import Camltac.Camltac.
Camltac Module Names := ocaml:(let x = 1).
Camltac Module Other := ocaml:(let y = 1).
Camltac Eval ocaml:(return Other.y).
