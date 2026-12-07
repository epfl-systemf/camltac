Require Import Camltac.Camltac.
Module M.
#[local] Camltac Module Inner := ocaml:(let x = 2).
End M.
Import M.
Camltac Eval ocaml:(return Inner.x).
