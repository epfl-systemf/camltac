Require Import Camltac.Camltac.
Succeed Camltac Module Gone := ocaml:(let x = 3).
Camltac Eval ocaml:(return Gone.x).
