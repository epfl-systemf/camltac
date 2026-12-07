Require Import Camltac.Camltac.

(** Tactics act on goals, so they are tested inside proofs. *)
Camltac Module S := ocaml:{{
  let say s = let* () = return () in Feedback.msg_info (Pp.str s); return ()
  let nope () = fail (Pp.str "nope")
  let prove () = let* c = {%constr| I |} in Ltac2.exact_no_check c
}}.

(** [nth], [range] and [only]. An Ltac sentence focuses the first goal, so
    [all:] is needed. *)
Goal True /\ True /\ True /\ True.
Proof.
  repeat apply conj.
  all: ocaml:(only [nth 2] (S.prove ())).
  all: ocaml:(only [range 2 3] (S.prove ())).
  all: ocaml:(only [nth 1] (S.prove ())).
Qed.

(** Mixed selectors. *)
Goal True /\ True /\ True /\ True.
Proof.
  repeat apply conj.
  all: ocaml:(only [nth 1; range 3 4] (S.prove ())).
  exact I.
Qed.

(** Two [nth] selectors. *)
Goal True /\ True /\ True.
Proof.
  repeat apply conj.
  all: ocaml:(only [nth 1; nth 3] (S.prove ())).
  exact I.
Qed.

(** Named goals. *)
Goal True /\ True.
Proof.
  refine (conj ?[left] ?[right]).
  all: ocaml:(only [id "right"] (S.prove ())).
  exact I.
Qed.

(** [all]. *)
Goal True /\ True /\ True.
Proof.
  repeat apply conj.
  all: ocaml:(all (S.prove ())).
Qed.
