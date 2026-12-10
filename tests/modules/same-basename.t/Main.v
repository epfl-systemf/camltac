Require Import Camltac.Camltac.
From R Require A.Util B.Util.
Import A.Util.
Import B.Util.
Camltac Eval ocaml:(return (MA.who ^ MB.who)).
