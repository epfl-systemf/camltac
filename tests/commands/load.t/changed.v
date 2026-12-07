Require Import Camltac.Camltac.
Camltac Load "changed.ml".
Camltac Eval ocaml:(return Changed.version).
