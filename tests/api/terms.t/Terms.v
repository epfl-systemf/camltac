Require Import Camltac.Camltac.

(** All the conversions between term representations, and printers. *)
Camltac Eval ocaml:{{
  let show label pp = Feedback.msg_info Pp.(str label ++ str ": " ++ pp); return () in
  let e = {%expr| (fun x : nat => x + 1) 2 |} in
  let* g = Terms.Glob_constr.of_constrexpr e in
  let* c = Terms.Constr.of_constrexpr e in
  let* c' = Terms.Constr.of_glob_constr g in
  let* o = Terms.Open_constr.of_constrexpr {%expr| 1 + _ |} in
  let* og = Terms.Glob_constr.of_constrexpr {%expr| 2 + _ |} in
  let* o' = Terms.Open_constr.of_glob_constr og in
  let* eg = Terms.Expr.of_glob_constr g in
  let* ec = Terms.Expr.of_constr c in
  let* gc = Terms.Glob_constr.of_constr c in
  let* p = Terms.Expr.print e in let* () = show "expr" p in
  let* p = Terms.Expr.print eg in let* () = show "expr of glob_constr" p in
  let* p = Terms.Expr.print ec in let* () = show "expr of constr" p in
  let* p = Terms.Glob_constr.print g in let* () = show "glob_constr" p in
  let* p = Terms.Glob_constr.print gc in let* () = show "glob_constr of constr" p in
  let* p = Terms.Constr.print c in let* () = show "constr" p in
  let* p = Terms.Constr.print c' in let* () = show "constr of glob_constr" p in
  let* p = Terms.Open_constr.print o in let* () = show "open_constr" p in
  let* p = Terms.Open_constr.print o' in show "open_constr of glob_constr" p
}}.

(** [Constr] rejects holes; [Open_constr] keeps the new evars. *)
Fail Camltac Eval ocaml:(Terms.Constr.of_constrexpr {%expr| 1 + _ |}).
Camltac Eval ocaml:{{
  let* c = Terms.Open_constr.of_constrexpr {%expr| _ : nat |} in
  let* sigma = sigma in
  return (Evarutil.has_undefined_evars sigma c)
}}.
