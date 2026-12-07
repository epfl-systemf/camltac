Errors in attributes and build directives.

A missing value.

  $ repl <<'END'
  > #[libraries] Camltac Run ocaml:(()).
  > END
  Toplevel input, characters 2-11:
  > #[libraries] Camltac Run ocaml:(()).
  >   ^^^^^^^^^
  Error: Expected a value.

A missing value for "ppx".

  $ repl <<'END'
  > #[ppx] Camltac Run ocaml:(()).
  > END
  Toplevel input, characters 2-5:
  > #[ppx] Camltac Run ocaml:(()).
  >   ^^^
  Error: Expected a value.

A missing value for "compiler".

  $ repl <<'END'
  > #[compiler] Camltac Run ocaml:(()).
  > END
  Toplevel input, characters 2-10:
  > #[compiler] Camltac Run ocaml:(()).
  >   ^^^^^^^^
  Error: Expected a value.

An ill-formed list item.

  $ repl <<'END'
  > #[libraries(str="x")] Camltac Run ocaml:(()).
  > END
  Toplevel input, characters 12-19:
  > #[libraries(str="x")] Camltac Run ocaml:(()).
  >             ^^^^^^^
  Error: Ill-formed attribute value (expected an identifier).

A nested list.

  $ repl <<'END'
  > #[libraries(str(unix))] Camltac Run ocaml:(()).
  > END
  Toplevel input, characters 12-21:
  > #[libraries(str(unix))] Camltac Run ocaml:(()).
  >             ^^^^^^^^^
  Error: Ill-formed attribute value (expected an identifier).

An unknown library.

  $ repl <<'END'
  > #[libraries="does_not_exist"] Camltac Run ocaml:(()).
  > END
  Toplevel input, characters 2-28:
  > #[libraries="does_not_exist"] Camltac Run ocaml:(()).
  >   ^^^^^^^^^^^^^^^^^^^^^^^^^^
  Error: Cannot find package named does_not_exist.

An unknown PPX.

  $ repl <<'END'
  > #[ppx="does_not_exist"] Camltac Run ocaml:(()).
  > END
  Toplevel input, characters 2-22:
  > #[ppx="does_not_exist"] Camltac Run ocaml:(()).
  >   ^^^^^^^^^^^^^^^^^^^^
  Error: Cannot find package named does_not_exist.

An unknown attribute.

  $ repl <<'END'
  > #[unknown] Camltac Run ocaml:(()).
  > END
  Toplevel input, characters 2-9:
  > #[unknown] Camltac Run ocaml:(()).
  >   ^^^^^^^
  Error: This command does not support this attribute: unknown.
  [unsupported-attributes,parsing,default]

Conflicting localities.

  $ repl <<'END'
  > #[local, global] Camltac Run ocaml:(()).
  > END
  Toplevel input, characters 9-15:
  > #[local, global] Camltac Run ocaml:(()).
  >          ^^^^^^
  Error: Attribute for Locality specified twice.

Directives on Eval.

  $ repl <<'END'
  > #[libraries="str"] Camltac Eval ocaml:(return 1).
  > END
  Toplevel input, characters 2-17:
  > #[libraries="str"] Camltac Eval ocaml:(return 1).
  >   ^^^^^^^^^^^^^^^
  Error: This command does not support this attribute: libraries.
  [unsupported-attributes,parsing,default]

Directives on Check.

  $ repl <<'END'
  > #[libraries="str"] Camltac Check ocaml:(1).
  > END
  Toplevel input, characters 2-17:
  > #[libraries="str"] Camltac Check ocaml:(1).
  >   ^^^^^^^^^^^^^^^
  Error: This command does not support this attribute: libraries.
  [unsupported-attributes,parsing,default]

Directives on Load.

  $ repl <<'END'
  > #[libraries="does_not_exist"] Camltac Load "main.v".
  > END
  Toplevel input, characters 2-28:
  > #[libraries="does_not_exist"] Camltac Load "main.v".
  >   ^^^^^^^^^^^^^^^^^^^^^^^^^^
  Error: Cannot find package named does_not_exist.

An invalid compiler flag. Only the first and last lines are checked, because
the compiler prints its whole usage message.

  $ run <<'END' > output 2>&1
  > #[compiler="-no-such-flag"] Camltac Run ocaml:(()).
  > END
  [1]
  $ grep -E 'Compilation|^File' output
  File "./main.v", line 2, characters 48-48:
  Error: Compilation failed with exit code 2

NOTE: the list form only accepts identifiers, so it cannot express packages
whose name contains a period.

  $ repl <<'END'
  > #[ppx(ppx_deriving.show)] Camltac Run ocaml:(()).
  > END
  Toplevel input, characters 18-23:
  > #[ppx(ppx_deriving.show)] Camltac Run ocaml:(()).
  >                   ^^^^^
  Error: Syntax error: ')' expected after [attribute_list] (in [attr_value]).

NOTE: compiler flags are not propagated to dependents. A module compiled with
[-rectypes] makes every later snippet that uses it fail.

  $ run <<'END'
  > #[compiler="-rectypes"]
  > Camltac Module Recursive := ocaml:{{ type t = 'a list as 'a }}.
  > Camltac Run ocaml:(()).
  > Camltac Run ocaml:{{ let _ = ([] : Recursive.t) }}.
  > END
  File "./main.v", line 3, characters 0-0:
  Warning:
  no valid cmi file was found
  in path for module Main_0__0. Main_0__0 uses recursive types
  
  File "./main.v", line 1, characters 0-0:
  Error:
  Invalid import of Main_0__0, which uses recursive types.
  The compilation flag -rectypes is required
  
  
  [1]
