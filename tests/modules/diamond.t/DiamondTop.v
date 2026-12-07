Require Import Camltac.Camltac.
(** Both sides refer to the same definition, so their types agree. The expected
    output records how many times initializers run. *)
Require Import DiamondLeft.
Require Import DiamondRight.
Camltac Run ocaml:(assert (Left.value = Right.value)).
