Require Import Camltac.Camltac.
#[export] Camltac Module MA := ocaml:{{
  let () = Feedback.msg_info (Pp.str "init A")
  let who = "A"
}}.
