Require Import Camltac.Camltac.

Camltac Module Check_match := ocaml:{{
  let say s = let* () = return () in Feedback.msg_info (Pp.str s); return ()
  let show label c =
    let* c = Terms.Constr.print c in
    Feedback.msg_info Pp.(str label ++ str ": " ++ c);
    return ()
}}.

(** A literal, an expression and a quotation as the matched term. *)
Camltac Eval ocaml:{{
  let open Check_match in
  match%rocq {|1 + 2|} with
  | {|?x + ?y|} -> show "literal x" x >> show "literal y" y
}}.
Camltac Eval ocaml:{{
  let open Check_match in
  let* c = {%constr| 3 + 4 |} in
  match%rocq c with {|?x + _|} -> show "expression" x
}}.
Camltac Eval ocaml:{{
  let open Check_match in
  match%rocq {%constr| 5 + 6 |} with {|_ + ?y|} -> show "quotation" y
}}.

(** The first matching case, a later case, and the wildcard. *)
Camltac Eval ocaml:{{
  let open Check_match in
  match%rocq {|1 + 2|} with
  | {|_ + _|} -> say "first"
  | _ -> say "second"
}}.
Camltac Eval ocaml:{{
  let open Check_match in
  match%rocq {|1 * 2|} with
  | {|_ + _|} -> say "first"
  | {|_ * _|} -> say "second"
}}.
Camltac Eval ocaml:{{
  let open Check_match in
  match%rocq {|true|} with
  | {|_ + _|} -> say "first"
  | _ -> say "wildcard"
}}.

(** No case matches. *)
Fail Camltac Eval ocaml:{{ match%rocq {|true|} with {|_ + _|} -> return () }}.

(** Nonlinear variables: equal, unequal and alpha-equivalent. *)
Camltac Eval ocaml:{{
  let open Check_match in
  match%rocq {|1 + 1|} with {|?x + ?x|} -> say "equal" | _ -> say "unequal"
}}.
Camltac Eval ocaml:{{
  let open Check_match in
  match%rocq {|1 + 2|} with {|?x + ?x|} -> say "equal" | _ -> say "unequal"
}}.
Camltac Eval ocaml:{{
  let open Check_match in
  match%rocq {|(fun a : nat => a, fun b : nat => b)|} with
  | {|(?x, ?x)|} -> say "alpha-equivalent"
  | _ -> say "different"
}}.

(** Second-order variables and patterns under binders. *)
Camltac Eval ocaml:{{
  let open Check_match in
  match%rocq {|forall n : nat, n = n|} with
  | {|forall n, @?p n|} -> show "predicate" p
}}.
