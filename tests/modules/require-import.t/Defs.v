Require Import Camltac.Camltac.

(** This module is available by using Require: *)
#[global]
Camltac Module Global_module := ocaml:{{
  let value = 0
}}.

(** This module is available by using Import: *)
#[export]
Camltac Module Export_module := ocaml:{{
  let value = 1
}}.

(** This module is local and not accessible outside of this file: *)
#[local] Camltac Module Local_module := ocaml:{{
  let value = 2
}}.

(** Within this file, all three are available. *)
#[local]
Camltac Run ocaml:{{
  assert (Global_module.value = 0);
  assert (Export_module.value = 1);
  assert (Local_module.value = 2)
}}.
