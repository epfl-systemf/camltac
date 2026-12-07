Require Import Camltac.Camltac.
From R Require A B.
Import A.
Camltac Eval ocaml:(return M.who).
Import B.
Camltac Eval ocaml:(return M.who).
Import A.
Camltac Eval ocaml:(return M.who).
