Require Import Camltac.Camltac.

(** [Require Export] makes the whole chain available through [TransC]. *)
Require TransC.
Fail Camltac Check ocaml:(Level_c.value).
Fail Camltac Check ocaml:(Level_a.value).

Import TransC.
Camltac Run ocaml:(assert (Level_a.value + Level_b.value + Level_c.value = 6)).
