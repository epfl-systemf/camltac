Require Import Camltac.Camltac.

Camltac Module M1 := ocaml:(let x = 1).
Camltac Module With_underscore := ocaml:(let x = 2).
Camltac Module Primed' := ocaml:(let x = 3).
Camltac Module A_rather_long_module_name_with_many_words_in_it_0123456789 := ocaml:(let x = 4).

Camltac Run ocaml:{{
  assert (M1.x + With_underscore.x + Primed'.x
          + A_rather_long_module_name_with_many_words_in_it_0123456789.x = 10)
}}.
