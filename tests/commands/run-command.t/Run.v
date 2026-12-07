Require Import Camltac.Camltac.

Camltac Run ocaml:(Feedback.msg_info (Pp.str "This message should be printed!")).

(** Every locality runs immediately within the file. *)
#[local] Camltac Run ocaml:{{ Feedback.msg_info (Pp.str "local") }}.
#[export] Camltac Run ocaml:{{ Feedback.msg_info (Pp.str "export") }}.
#[global] Camltac Run ocaml:{{ Feedback.msg_info (Pp.str "global") }}.

(** Import replays the non-local ones. *)
Module M.
  #[local] Camltac Run ocaml:{{ Feedback.msg_info (Pp.str "inner local") }}.
  #[export] Camltac Run ocaml:{{ Feedback.msg_info (Pp.str "inner export") }}.
End M.

Import M.
