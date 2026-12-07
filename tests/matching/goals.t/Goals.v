From Camltac Require Import Camltac.

Camltac Module G := ocaml:{{
  let say s = let* () = return () in Feedback.msg_info (Pp.str s); return ()
  let name label h = say (label ^ " " ^ Names.Id.to_string h)
}}.

Goal forall x y z : nat, True.
Proof.
  intros.
  (** Normal and reverse order. *)
  ocaml:{{
    match%rocq goal with
    | { h = _ :: {|nat|} }, _ -> G.name "normal" h
  }}.
  ocaml:{{
    match%rocq reverse goal with
    | { h = _ :: {|nat|} }, _ -> G.name "reverse" h
  }}.
  (** Conclusion only. *)
  ocaml:{{ match%rocq goal with _, {|True|} -> G.say "conclusion" }}.
  (** Distinct hypotheses are not bound twice. *)
  ocaml:{{
    match%rocq goal with
    | { a = _ :: {|nat|}; b = _ :: {|nat|} }, _ ->
      assert (not (Names.Id.equal a b));
      G.name "first" a >> G.name "second" b
  }}.
  exact I.
Qed.

(** A variable shared between a hypothesis and the conclusion. *)
Goal forall n m : nat, n = m -> m = m.
Proof.
  intros n m H.
  ocaml:{{
    match%rocq goal with
    | { h = _ :: {|_ = ?r|} }, {|?r = ?r|} -> ignore r; G.name "shared" h
  }}.
  reflexivity.
Qed.

(** Assumptions and local definitions. *)
Goal let d := 1 + 1 in forall a : nat, True.
Proof.
  intros d a.
  (** [_] matches any hypothesis. *)
  ocaml:{{ match%rocq reverse goal with { h = _ :: {|nat|} }, _ -> G.name "any" h }}.
  (** A body pattern rejects assumptions. *)
  ocaml:{{ match%rocq reverse goal with { h = {|_|} :: {|nat|} }, _ -> G.name "definition" h }}.
  (** Body and type patterns, with [Context]. *)
  ocaml:{{
    match%rocq goal with
    | { h = Context {|1 + _|} :: Context {|nat|} }, Context "True" -> G.name "context" h
  }}.
  exact I.
Qed.
