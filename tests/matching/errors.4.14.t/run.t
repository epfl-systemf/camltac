Errors in pattern matching.

No term case matches.

  $ repl <<'END'
  > Camltac Eval ocaml:{{ match%rocq "true" with "?x + ?y" -> return () }}.
  > END
  Toplevel input, characters 46-48:
  > Camltac Eval ocaml:{{ match%rocq "true" with "?x + ?y" -> return () }}.
  >                                               ^^
  Warning: unused variable x.
  Toplevel input, characters 51-53:
  > Camltac Eval ocaml:{{ match%rocq "true" with "?x + ?y" -> return () }}.
  >                                                    ^^
  Warning: unused variable y.
  Toplevel input, characters 46-48:
  > Camltac Eval ocaml:{{ match%rocq "true" with "?x + ?y" -> return () }}.
  >                                               ^^
  Warning: unused variable x.
  Toplevel input, characters 51-53:
  > Camltac Eval ocaml:{{ match%rocq "true" with "?x + ?y" -> return () }}.
  >                                                    ^^
  Warning: unused variable y.
  Toplevel input, characters 0-71:
  > Camltac Eval ocaml:{{ match%rocq "true" with "?x + ?y" -> return () }}.
  > ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  Error: No matching clauses for match.

No goal case matches.

  $ run <<'END'
  > Goal True.
  > Proof.
  > ocaml:{{ match%rocq goal with _, "False" -> return () }}.
  > END
  File "./main.v", line 4, characters 0-57:
  Error: No matching clauses for match.
  
  [1]

A guard on a case.

  $ repl <<'END'
  > Camltac Run ocaml:{{ let _ = match%rocq "1" with _ when true -> return () }}.
  > END
  Toplevel input, characters 29-73:
  > Camltac Run ocaml:{{ let _ = match%rocq "1" with _ when true -> return () }}.
  >                              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  Error: None expected

An invalid hypothesis pattern.

  $ repl <<'END'
  > Camltac Run ocaml:{{ let _ = match%rocq goal with 1, _ -> return () }}.
  > END
  Toplevel input, characters 50-51:
  > Camltac Run ocaml:{{ let _ = match%rocq goal with 1, _ -> return () }}.
  >                                                   ^
  Error: record expected

An unbound pattern variable.

  $ repl <<'END'
  > Camltac Run ocaml:{{ let _ = match%rocq "1" with "1" -> return x }}.
  > END
  Toplevel input, characters 63-64:
  > Camltac Run ocaml:{{ let _ = match%rocq "1" with "1" -> return x }}.
  >                                                                ^
  Error: Unbound value x

A pattern that is not a string.

  $ repl <<'END'
  > Camltac Run ocaml:{{ let _ = match%rocq "1" with 1 -> return () }}.
  > END
  Toplevel input, characters 49-50:
  > Camltac Run ocaml:{{ let _ = match%rocq "1" with 1 -> return () }}.
  >                                                  ^
  Error: string expected

An invalid pattern.

  $ run <<'END'
  > Camltac Eval ocaml:{{ match%rocq "1" with ")" -> return () }}.
  > END
  File "./main.v", line 2, characters 0-62:
  Error: Syntax error: illegal begin of cpattern_eoi.
  
  [1]

A scrutinee of the wrong type.

  $ repl <<'END'
  > Camltac Eval ocaml:{{ match%rocq 1 with _ -> return () }}.
  > END
  Toplevel input, characters 33-34:
  > Camltac Eval ocaml:{{ match%rocq 1 with _ -> return () }}.
  >                                  ^
  Error:
  This expression has type int but an expression was expected of type
    constr
