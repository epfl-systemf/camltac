Require Import Camltac.Camltac.
#[export] Camltac Module Shared := ocaml:{{
  let () = Feedback.msg_info (Pp.str "init shared")
  type t = T
  let value = T
}}.
