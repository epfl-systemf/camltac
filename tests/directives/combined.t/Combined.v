Require Import Camltac.Camltac.

Module M.
  #[export, libraries="str", ppx="ppx_deriving.show", compiler="-w", compiler="-32"]
  Camltac Module Everything := ocaml:{{
    type color = Red [@@deriving show { with_path = false }]
    let pattern = Str.regexp "R.*"
    let () = assert (Str.string_match pattern (show_color Red) 0)
  }}.
End M.

Import M.
Camltac Run ocaml:{{ assert (Str.string_match Everything.pattern "Red" 0) }}.
