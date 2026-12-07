Require Import Camltac.Camltac.
#[export] Camltac Module M := ocaml:{{
  let () = Feedback.msg_info (Pp.str "init A")
  let () =
    if Sys.getenv_opt "FAIL_INIT" <> None then
      CErrors.user_err (Pp.str "failure")
  let who = "A"
}}.
