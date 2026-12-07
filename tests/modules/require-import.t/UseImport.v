Require Import Camltac.Camltac.
(** [Require Import], then repeated imports. *)
Require Import Defs.

Camltac Run ocaml:(assert (Global_module.value + Export_module.value = 1)).
Fail Camltac Check ocaml:(Local_module.value).

Import Defs.
Import Defs.
Camltac Run ocaml:(assert (Export_module.value = 1)).
