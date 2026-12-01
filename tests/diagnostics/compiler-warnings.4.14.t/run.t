OCaml compiler warnings.

An unused variable and a non-exhaustive match.

  $ repl <<'END'
  > Camltac Run ocaml:{{
  >   let f x = match x with Some y -> 0
  >   let _ = f
  > }}.
  > END
  Toplevel input, characters 33-57:
  >   let f x = match x with Some y -> 0
  >             ^^^^^^^^^^^^^^^^^^^^^^^^
  Warning:
  this pattern-matching is not exhaustive.
  Here is an example of a case that is not matched:
  None

A disabled warning.

  $ run <<'END'
  > #[compiler="-w", compiler="-a"]
  > Camltac Run ocaml:{{
  >   let f x = match x with Some y -> 0
  >   let _ = f
  > }}.
  > END

A warning and an error.

  $ repl <<'END'
  > Camltac Run ocaml:{{
  >   let f x = match x with Some () -> 0
  >   let _ : string = f None
  > }}.
  > END
  Toplevel input, characters 33-58:
  >   let f x = match x with Some () -> 0
  >             ^^^^^^^^^^^^^^^^^^^^^^^^^
  Warning:
  this pattern-matching is not exhaustive.
  Here is an example of a case that is not matched:
  None
  Toplevel input, characters 78-84:
  >   let _ : string = f None
  >                    ^^^^^^
  Error:
  This expression has type int but an expression was expected of type
    string

No spurious warnings from the generated code.
NOTE: The "cannot find interface file" is expected.

  $ run <<'END'
  > #[compiler="-w", compiler="+a"]
  > Camltac Run ocaml:(()).
  > END
  File "./main.v", line 1, characters 0-0:
  Warning: Cannot find interface file.
  
