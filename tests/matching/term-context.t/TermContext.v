Require Import Camltac.Camltac.

(** With and without [as]. *)
Camltac Eval ocaml:{{
  match%rocq {|(1 + 2) * 3|} with
  | Context {|?x + ?y|} -> return (x, y)
}}.
Camltac Eval ocaml:{{
  match%rocq {|(1 + 2) * 3|} with
  | Context {|_ + _|} as c ->
    let* zero = {%constr| 0 |} in
    return (Ltac2.Pattern.instantiate c zero)
}}.

(** [match%multi] enumerates every occurrence. *)
Goal True.
Proof.
Camltac Eval ocaml:{{
  let seen = ref 0 in
  (match%multi {|(1 + 2) * (3 + 4)|} with
   | Context {|?x + ?y|} ->
     incr seen;
     let* x = Terms.Constr.print x in
     let* y = Terms.Constr.print y in
     Feedback.msg_info Pp.(x ++ str " and " ++ y);
     fail (Pp.str "next"))
  <+> (let* () = return () in
       Feedback.msg_info Pp.(str "visited " ++ int !seen); return ())
}}.
Abort.
