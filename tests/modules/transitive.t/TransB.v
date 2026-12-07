Require Import Camltac.Camltac.
Require Export TransA.
Import TransA.
#[export] Camltac Module Level_b := ocaml:(let value = Level_a.value + 1).
