Errors in embedded tactics.

A type error in a term, Ltac and Ltac2.
TODO: Fix error location.

  $ repl <<'END'
  > Definition x : nat := ocaml:(1).
  > END
  Toplevel input, characters 27-30:
  > Definition x : nat := ocaml:(1).
  >                            ^^^
  Error:
  This expression has type int but an expression was expected of type
    unit tactic

In Ltac.

  $ run <<'END'
  > Ltac t := ocaml:(1).
  > END
  File "./main.v", line 2, characters 18-18:
  Error:
  This expression has type int but an expression was expected of type
    unit tactic
  
  
  [1]

In Ltac2.

  $ run <<'END'
  > Require Import Ltac2.Ltac2.
  > Ltac2 t () := ocaml:(1).
  > END
  File "./main.v", line 2, characters 0-0:
  Error:
  This expression has type int but an expression was expected of type
    unit tactic
  
  
  [1]

A tactic that is not of type unit.
TODO: Fix error location.

  $ repl <<'END'
  > Definition x : nat := ocaml:(return 1).
  > END
  Toplevel input, characters 27-37:
  > Definition x : nat := ocaml:(return 1).
  >                            ^^^^^^^^^^
  Error:
  This expression has type int tactic
  but an expression was expected of type unit tactic
  Type int is not compatible with type unit 

An ill-typed term (exact_no_check).

  $ run <<'END'
  > Definition x : nat := ocaml:{{ let* c = {%constr| true |} in Ltac2.exact_no_check c }}.
  > END
  File "./main.v", line 2, characters 0-87:
  Error:
  The term "true" has type "bool" while it is expected to have type "nat".
  
  [1]

An ill-typed term (exact).

  $ run <<'END'
  > Definition x : nat := ocaml:{{
  >   let* c = {%constr| true |} in
  >   let* z = {%constr| 0 |} in
  >   let rejected () = let* () = return () in Feedback.msg_info (Pp.str "rejected"); return () in
  >   Tactics.exact_check c <+> (rejected () >> Tactics.exact_check z)
  > }}.
  > END
  rejected

A goal that is not solved.

  $ run <<'END'
  > Definition x : nat := ocaml:(return ()).
  > END
  File "./main.v", line 2, characters 0-40:
  Error:
  The following term contains unresolved implicit arguments:
    ?Goal
  More precisely: 
  - ?Goal: Cannot infer an existential variable of type "nat".
  
  [1]

A failing tactic.

  $ run <<'END'
  > Definition x : nat := ocaml:(fail (Pp.str "custom failure")).
  > END
  File "./main.v", line 2, characters 0-61:
  Error: Tactic failure: custom failure.
  
  [1]

A name that is not in scope in a quotation.

  $ run <<'END'
  > Goal forall n : nat, nat.
  > Proof.
  > intro n.
  > ocaml:{{ let* c = {%constr| n |} in Ltac2.exact_no_check c }}.
  > END
  File "./main.v", line 5, characters 0-62:
  Error: The reference n was not found in the current environment.
  
  [1]
