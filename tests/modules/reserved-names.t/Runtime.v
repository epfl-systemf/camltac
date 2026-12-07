Require Import Camltac.Camltac.
Camltac Module Runtime := ocaml:(let x = 1).
Camltac Module Other := ocaml:(let y = 1).
Camltac Eval ocaml:(return Other.y).
