Require Import Camltac.Camltac.
From R Require A B.

(** The initializer of [A] fails. The next [Import] runs it again. *)
Fail Import A.
Import B.
Import A.
