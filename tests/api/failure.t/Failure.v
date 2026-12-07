Require Import Camltac.Camltac.

(** Tactics act on goals, so they are tested inside proofs. *)
Camltac Module F := ocaml:{{
  let say s = let* () = return () in Feedback.msg_info (Pp.str s); return ()
  let nope () = fail (Pp.str "nope")
  let prove () = let* c = {%constr| I |} in Ltac2.exact_no_check c
}}.

(** [fail] backtracks. *)
Goal True.
Proof.
  ocaml:(F.nope () <+> F.say "backtracked").
  Fail ocaml:(fail ~level:0 (Pp.str "level 0")).
  Fail ocaml:(fail ~level:1 (Pp.str "level 1")).
  (** A higher level escapes more enclosing [first]s. *)
  first [ first [ ocaml:(fail ~level:1 (Pp.str "x")) | idtac "inner" ] | idtac "outer" ].
  first [ first [ ocaml:(fail ~level:0 (Pp.str "x")) | idtac "inner" ] | idtac "outer" ].
  (** [user_error] fails too. *)
  Fail ocaml:(user_error (Pp.str "user error")).
  exact I.
Qed.
