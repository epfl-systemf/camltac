Errors in the syntax of the vernacular commands.

A lowercase module name.

  $ repl <<'END'
  > Camltac Module foo := ocaml:(()).
  > END
  Toplevel input, characters 15-18:
  > Camltac Module foo := ocaml:(()).
  >                ^^^
  Error: Module names must be capitalized.
  Hint: did you mean Foo?

A name starting with an underscore.

  $ repl <<'END'
  > Camltac Module _Foo := ocaml:(()).
  > END
  Toplevel input, characters 15-19:
  > Camltac Module _Foo := ocaml:(()).
  >                ^^^^
  Error: Module names must be capitalized.
  Hint: did you mean _Foo?

A non-ASCII character.

  $ repl <<'END'
  > Camltac Module Cafα := ocaml:(()).
  > END
  Toplevel input, characters 23-24:
  > Camltac Module Cafα := ocaml:(()).
  >                       ^
  Error: Character '�' is not allowed in an OCaml module name.

A missing ":=".

  $ repl <<'END'
  > Camltac Module Foo ocaml:(()).
  > END
  Toplevel input, characters 19-29:
  > Camltac Module Foo ocaml:(()).
  >                    ^^^^^^^^^^
  Error: Syntax error: ':=' expected after [ocaml_module] (in [command]).

A missing quotation.

  $ repl <<'END'
  > Camltac Run.
  > END
  Toplevel input, characters 11-12:
  > Camltac Run.
  >            ^
  Error:
  Syntax error: 'Check' or 'Load' or 'Module' or 'Run' or 'Eval' expected after 'Camltac' (in [command]).

An unclosed quotation.

  $ repl <<'END'
  > Camltac Run ocaml:(assert true.
  > END
  Toplevel input, characters 12-31:
  > Camltac Run ocaml:(assert true.
  >             ^^^^^^^^^^^^^^^^^^^
  Error: Syntax Error: Lexer: Unterminated quotation

Mismatched delimiters.

  $ repl <<'END'
  > Camltac Run ocaml:(assert true].
  > END
  Toplevel input, characters 12-32:
  > Camltac Run ocaml:(assert true].
  >             ^^^^^^^^^^^^^^^^^^^^
  Error: Syntax Error: Lexer: Unterminated quotation
