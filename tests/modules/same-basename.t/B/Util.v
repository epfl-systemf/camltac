Require Import Camltac.Camltac.
#[export] Camltac Module MB := ocaml:{{
  let () = Feedback.msg_info (Pp.str "init B")
  let who = "B"
}}.
