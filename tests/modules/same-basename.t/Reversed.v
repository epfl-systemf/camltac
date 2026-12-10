Require Import Camltac.Camltac.
From R Require B.Util A.Util.
Import B.Util.
Import A.Util.
Camltac Eval ocaml:(return (MA.who ^ MB.who)).
