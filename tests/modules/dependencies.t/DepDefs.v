Require Import Camltac.Camltac.
#[export, libraries="str", ppx="ppx_deriving.show"]
Camltac Module Dep := ocaml:{{
  type t = A [@@deriving show { with_path = false }]
  let regex = Str.regexp "A"
}}.

(** The dependencies of a local module must not break users of this file. *)
#[local, libraries="unix"]
Camltac Module Dep_local := ocaml:(let pid = Unix.getpid ()).
