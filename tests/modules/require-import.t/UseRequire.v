Require Import Camltac.Camltac.
Require Defs.

(** After [Require], only the global module is available. *)
Camltac Run ocaml:(assert (Global_module.value = 0)).
Fail Camltac Check ocaml:(Export_module.value).
Fail Camltac Check ocaml:(Local_module.value).

Import Defs.
Camltac Run ocaml:(assert (Export_module.value = 1)).
Fail Camltac Check ocaml:(Local_module.value).
