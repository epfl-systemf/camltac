Require Import Camltac.Camltac.
Definition captured := 1.
#[global] Camltac Module Captured := ocaml:{{
  let term = {%preterm| captured |}
}}.
