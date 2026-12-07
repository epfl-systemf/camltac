Require Import Camltac.Camltac.

(** Tactics act on goals, so they are tested inside proofs. *)
Camltac Module C := ocaml:{{
  let say s = let* () = return () in Feedback.msg_info (Pp.str s); return ()
  let nope () = fail (Pp.str "nope")
  let prove () = let* c = {%constr| I |} in Ltac2.exact_no_check c
}}.

Goal True.
Proof.
  ocaml:(repeat ~n:0 (C.say "never")).
  ocaml:(repeat (C.nope ()) >> C.say "repeat stopped").
  (** [once] and [exactly_once]. *)
  ocaml:{{ try_ (once (C.say "once 1" <+> C.say "once 2") >> C.nope ()) }}.
  Fail ocaml:(exactly_once (C.nope ())).
  Fail ocaml:(exactly_once (return () <+> return ()) >> C.nope ()).
  ocaml:(exactly_once (return ())).
  (** [progress] and [timeout]. *)
  Fail ocaml:(progress (return ())).
  ocaml:(timeout 100 (return ())).
  ocaml:(progress (C.prove ())).
Qed.

(** [repeat] with a count larger than needed. *)
Goal True /\ True /\ True.
Proof.
  ocaml:(repeat ~n:10 (first [Ltac2.split (); C.prove ()])).
Qed.

(** [dispatch], with the right and wrong number of tactics. *)
Goal True /\ True.
Proof.
  Fail ocaml:{{ let* _ = dispatch (Ltac2.split ()) [C.prove ()] in return () }}.
  ocaml:{{
    let* _ = dispatch (Ltac2.split ()) [C.prove (); C.prove ()] in
    return ()
  }}.
Qed.

(** [abstract] moves the proof into a separate constant. *)
Goal True.
Proof.
  ocaml:(abstract ~name:(Names.Id.of_string "named_subproof") (C.prove ())).
  Show Proof.
Qed.

Definition transparent_proof : True.
Proof.
  ocaml:(abstract ~opaque:false (C.prove ())).
  Show Proof.
Defined.
