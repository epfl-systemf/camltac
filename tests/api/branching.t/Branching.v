Require Import Camltac.Camltac.

(** Tactics act on goals, so they are tested inside proofs. *)
Camltac Module Br := ocaml:{{
  let say s = let* () = return () in Feedback.msg_info (Pp.str s); return ()
  let nope () = fail (Pp.str "nope")
  let prove () = let* c = {%constr| I |} in Ltac2.exact_no_check c
}}.

Goal True.
Proof.
  ocaml:(try_ (Br.nope ()) >> Br.say "after try_").
  ocaml:(tryif (return ()) ~then_:(Br.say "then") ~else_:(Br.say "else")).
  ocaml:(tryif (Br.nope ()) ~then_:(Br.say "then") ~else_:(Br.say "else")).
  (** [<+>] backtracks into the second branch after a later failure. *)
  ocaml:{{ (Br.say "+ first" <+> Br.say "+ second")
           >> (let* () = Br.say "+ then" in Br.nope ()) <+> return () }}.
  (** [<||>] does not. *)
  ocaml:{{ ((Br.say "|| first" <||> Br.say "|| second")
            >> (let* () = Br.say "|| then" in Br.nope ())) <+> return () }}.
  ocaml:(Br.nope () <||> Br.say "|| fallback").
  (** [first]: the first and a later success, then none. *)
  ocaml:(first [Br.say "first 1"; Br.say "first 2"]).
  ocaml:(first [Br.nope (); Br.say "first 2"]).
  Fail ocaml:(first [Br.nope (); Br.nope ()]).
  Fail ocaml:(first []).
  (** [solve] skips tactics that succeed without solving the goal. *)
  Fail ocaml:(solve [return ()]).
  ocaml:(solve [return (); Br.prove ()]).
Qed.
