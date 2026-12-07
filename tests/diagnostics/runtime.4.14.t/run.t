Errors raised while running OCaml code.

NOTE: OCaml exceptions that Rocq does not know are reported as anomalies, which
[Fail] cannot catch.

A Rocq user error.

  $ repl <<'END'
  > Camltac Run ocaml:{{
  >   CErrors.user_err (Pp.str "This message should be an error!")
  > }}.
  > END
  Toplevel input, characters 0-87:
  > Camltac Run ocaml:{{
  >   CErrors.user_err (Pp.str "This message should be an error!")
  > }}. 
  Error: This message should be an error!

A user error in a module initializer.

  $ repl <<'END'
  > Camltac Module M := ocaml:{{ let () = CErrors.user_err (Pp.str "init") }}.
  > END
  Toplevel input, characters 0-74:
  > Camltac Module M := ocaml:{{ let () = CErrors.user_err (Pp.str "init") }}.
  > ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  Error: init

A raised OCaml exception.

  $ repl <<'END'
  > Camltac Run ocaml:{{
  >   failwith "oops"
  > }}.
  > END
  Toplevel input, characters 0-42:
  > Camltac Run ocaml:{{
  >   failwith "oops"
  > }}. 
  Error: Anomaly "Uncaught exception Failure("oops")."
  Please report at http://rocq-prover.org/bugs/.

A failed assertion.

  $ repl <<'END'
  > Camltac Run ocaml:{{
  >   assert false
  > }}.
  > END
  Toplevel input, characters 0-39:
  > Camltac Run ocaml:{{
  >   assert false
  > }}. 
  Error: Anomaly "File "_toplevel_", line 3, characters 2-8: Assertion failed."
  Please report at http://rocq-prover.org/bugs/.

[Not_found].

  $ repl <<'END'
  > Camltac Run ocaml:{{
  >   raise Not_found
  > }}.
  > END
  Toplevel input, characters 0-42:
  > Camltac Run ocaml:{{
  >   raise Not_found
  > }}. 
  Error: Anomaly "Uncaught exception Not_found."
  Please report at http://rocq-prover.org/bugs/.

A stack overflow.

  $ repl <<'END'
  > Camltac Run ocaml:{{
  >   let rec loop n = 1 + loop (n + 1) in ignore (loop 0)
  > }}.
  > END
  Toplevel input, characters 0-79:
  > Camltac Run ocaml:{{
  >   let rec loop n = 1 + loop (n + 1) in ignore (loop 0)
  > }}. 
  Error: Stack overflow.

An uncaught tactic failure.

  $ repl <<'END'
  > Camltac Eval ocaml:{{ (fail (Pp.str "tactic failure") : unit tactic) }}.
  > END
  Toplevel input, characters 0-72:
  > Camltac Eval ocaml:{{ (fail (Pp.str "tactic failure") : unit tactic) }}.
  > ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  Error: Tactic failure: tactic failure.

An uncaught user error.

  $ repl <<'END'
  > Camltac Eval ocaml:{{ (user_error (Pp.str "user error") : unit tactic) }}.
  > END
  Toplevel input, characters 0-74:
  > Camltac Eval ocaml:{{ (user_error (Pp.str "user error") : unit tactic) }}.
  > ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  Error: user error

A timeout.

  $ repl <<'END'
  > Goal True.
  > Proof.
  > ocaml:{{ timeout 1 (let rec loop () = let* () = return () in loop () in loop ()) }}.
  > END
  1 goal
    
    ============================
    True
  Toplevel input, characters 0-84:
  > ocaml:{{ timeout 1 (let rec loop () = let* () = return () in loop () in loop ()) }}.
  > ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  Error: Tactic failure: [Proofview.tclTIMEOUT] Tactic timeout!.
