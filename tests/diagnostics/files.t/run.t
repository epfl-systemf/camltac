Errors with files.

A missing file for Load.

  $ repl <<'END'
  > Camltac Load "does_not_exist.ml".
  > END
  Toplevel input, characters 13-32:
  > Camltac Load "does_not_exist.ml".
  >              ^^^^^^^^^^^^^^^^^^^
  Error:
  File $TESTCASE_ROOT/does_not_exist.ml does not exist.

A missing file for Check.

  $ repl <<'END'
  > Camltac Check "does_not_exist.ml".
  > END
  Toplevel input, characters 14-33:
  > Camltac Check "does_not_exist.ml".
  >               ^^^^^^^^^^^^^^^^^^^
  Error:
  File $TESTCASE_ROOT/does_not_exist.ml does not exist.

A directory instead of a file.

  $ mkdir directory.ml
  $ run <<'END'
  > Camltac Load "directory.ml".
  > END
  File "./main.v", line 2, characters 0-28:
  Error: System error: "Is a directory"
  
  [1]

A file name that is not a module name.

  $ echo 'let x = 1' > not-a-module.ml
  $ repl <<'END'
  > Camltac Load "not-a-module.ml".
  > END
  Toplevel input, characters 65-66:
  Error: Character '-' is not allowed in an OCaml module name.

[.camltac] exists as a regular file.

  $ rm -rf .camltac && touch .camltac
  $ run <<'END'
  > Camltac Run ocaml:(()).
  > END
  File "./main.v", line 2, characters 0-23:
  Error:
  System error: "$TESTCASE_ROOT/.camltac/sources: Not a directory"
  
  [1]
