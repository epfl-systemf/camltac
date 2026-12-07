Require Import Camltac.Camltac.
(** Quotations in module initializers keep their meaning when replayed. *)
Require CapturedDefs.
Definition captured := true.
Camltac Eval ocaml:(return Captured.term).
