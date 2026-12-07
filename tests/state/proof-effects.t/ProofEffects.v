From Camltac Require Import Camltac.

(** The "Camltac Run" command is marked as a kernel side-effect, so it gets run
    twice: once during the proof, and once at [Qed] time. This is because [Qed]
    backtracks the global state to the state before the proof, and thus all
    commands that can have a side-effect on the environment are re-run from that
    state.

    See https://rocq-prover.zulipchat.com/#narrow/channel/237658-MetaRocq/topic/running.20TemplateMonad.20inside.20a.20tactic/near/321351073

    The expected output records how many times each message is printed.
 *)

Goal True.
Proof.
  Camltac Run ocaml:(Feedback.msg_info (Pp.str "Qed")).
  exact I.
Qed.

Goal True.
Proof.
  Camltac Run ocaml:(Feedback.msg_info (Pp.str "Defined")).
  exact I.
Defined.

Goal True.
Proof.
  Camltac Run ocaml:(Feedback.msg_info (Pp.str "Admitted")).
Admitted.

Goal True.
Proof.
  Camltac Run ocaml:(Feedback.msg_info (Pp.str "Abort")).
Abort.
