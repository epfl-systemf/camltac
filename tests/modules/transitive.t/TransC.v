Require Import Camltac.Camltac.
Require Export TransB.
Import TransB.
#[export] Camltac Module Level_c := ocaml:(let value = Level_b.value + 1).
