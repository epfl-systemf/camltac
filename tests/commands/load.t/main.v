Require Import Camltac.Camltac.
Camltac Load "lib.ml".
Camltac Load "sub/nested.ml".
Camltac Load "with space/spaced.ml".
Camltac Eval ocaml:(return Lib.answer).
Camltac Eval ocaml:(return Spaced.value).
