Require Import Camltac.Camltac.
Section S.
  Camltac Run ocaml:(Feedback.msg_info (Pp.str "run in section")).
  Camltac Module In_section := ocaml:(let x = 1).
  Camltac Run ocaml:(assert (In_section.x = 1)).
End S.
(** Modules declared without a locality do not survive their section. *)
Fail Camltac Check ocaml:(In_section.x).

Section Localities.
  #[local] Camltac Module Local_in_section := ocaml:(let x = 1).
  #[export] Camltac Module Export_in_section := ocaml:(let x = 2).
  #[global] Camltac Module Global_in_section := ocaml:(let x = 3).
End Localities.
Fail Camltac Check ocaml:(Local_in_section.x).
Camltac Check ocaml:(Export_in_section.x).
Camltac Check ocaml:(Global_in_section.x).
