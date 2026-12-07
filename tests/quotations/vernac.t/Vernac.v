Require Import Camltac.Camltac.

(** A literal and an interpolated command. *)
Camltac Run ocaml:{{
  let print command = Feedback.msg_info (Ppvernac.pr_vernac command) in
  print {%vernac| Definition from_vernac := 1. |};
  let name = "other" in
  print {%vernac| Definition %{name} := 2. |}
}}.
