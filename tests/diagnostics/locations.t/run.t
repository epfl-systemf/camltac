Locations of compiler errors.

On the first line.

  $ repl <<'END'
  > Camltac Run ocaml:{{ ignore (1 + true) }}.
  > END
  Toplevel input, characters 33-37:
  > Camltac Run ocaml:{{ ignore (1 + true) }}.
  >                                  ^^^^
  Error:
  The constructor true has type bool
  but an expression was expected of type int

On a middle line.

  $ repl <<'END'
  > Camltac Run ocaml:{{
  >   ignore 0;
  >   ignore (1 + true);
  >   ignore 0
  > }}.
  > END
  Toplevel input, characters 47-51:
  >   ignore (1 + true);
  >               ^^^^
  Error:
  The constructor true has type bool
  but an expression was expected of type int

On the last line.

  $ repl <<'END'
  > Camltac Run ocaml:{{
  >   ignore 0;
  >   ignore (1 + true) }}.
  > END
  Toplevel input, characters 47-51:
  >   ignore (1 + true) }}.
  >               ^^^^
  Error:
  The constructor true has type bool
  but an expression was expected of type int

Spanning several lines.

  $ repl <<'END'
  > Camltac Run ocaml:{{
  >   ignore (1 +
  >           String.concat "" []
  >          )
  > }}.
  > END
  Toplevel input, characters 45-64:
  >           String.concat "" []
  >           ^^^^^^^^^^^^^^^^^^^
  Error:
  This expression has type string but an expression was expected of type
    int

An indented command, after other text on the line.

  $ repl <<'END'
  >   Set Printing All. Camltac Run ocaml:(ignore (1 + true)).
  > END
  Toplevel input, characters 51-55:
  >   Set Printing All. Camltac Run ocaml:(ignore (1 + true)).
  >                                                    ^^^^
  Error:
  The constructor true has type bool
  but an expression was expected of type int

Repeated delimiters.

  $ repl <<'END'
  > Camltac Run ocaml:{{{{ ignore (1 + true) }}}}.
  > END
  Toplevel input, characters 35-39:
  > Camltac Run ocaml:{{{{ ignore (1 + true) }}}}.
  >                                    ^^^^
  Error:
  The constructor true has type bool
  but an expression was expected of type int

Unicode before the error.

  $ repl <<'END'
  > Camltac Run ocaml:{{ ignore "∀∀∀"; ignore (1 + true) }}.
  > END
  Toplevel input, characters 53-57:
  > Camltac Run ocaml:{{ ignore "∀∀∀"; ignore (1 + true) }}.
  >                                                ^^^^
  Error:
  The constructor true has type bool
  but an expression was expected of type int

A tab before the error.

  $ repl <<'END'
  > Camltac Run ocaml:{{
  > 	ignore (1 + true) }}.
  > END
  Toplevel input, characters 34-38:
  > 	ignore (1 + true) }}.
  > 	            ^^^^
  Error:
  The constructor true has type bool
  but an expression was expected of type int

The second snippet of a file.

  $ repl <<'END'
  > Camltac Run ocaml:(()).
  > Camltac Run ocaml:(ignore (1 + true)).
  > END
  Toplevel input, characters 31-35:
  > Camltac Run ocaml:(ignore (1 + true)).
  >                                ^^^^
  Error:
  The constructor true has type bool
  but an expression was expected of type int

With a PPX.

  $ repl <<'END'
  > Camltac Run ocaml:{{
  >   ignore {%constr| 0 |};
  >   ignore (1 + true) }}.
  > END
  Toplevel input, characters 60-64:
  >   ignore (1 + true) }}.
  >               ^^^^
  Error:
  The constructor true has type bool
  but an expression was expected of type int

In a term.

  $ repl <<'END'
  > Check ocaml:{{
  >   ignore (1 + true);
  >   return () }}.
  > END
  Toplevel input, characters 29-33:
  >   ignore (1 + true);
  >               ^^^^
  Error:
  The constructor true has type bool
  but an expression was expected of type int

With [rocq c], the location is a file and a line.

  $ run <<'END'
  > Camltac Run ocaml:{{
  >   ignore 0;
  >   ignore (1 + true);
  >   ignore 0
  > }}.
  > END
  File "./main.v", line 4, characters 14-18:
  Error:
  The constructor true has type bool
  but an expression was expected of type int
  
  
  [1]

In a loaded or checked file, the location is in the OCaml file.

  $ printf 'let x = 1\nlet y = x + true\n' > bad.ml
  $ run <<'END'
  > Camltac Load "bad.ml".
  > END
  File "$TESTCASE_ROOT/bad.ml", line 2, characters 12-16:
  Error:
  The constructor true has type bool
  but an expression was expected of type int
  
  
  [1]

  $ run <<'END'
  > Camltac Check "bad.ml".
  > END
  File "$TESTCASE_ROOT/bad.ml", line 2, characters 12-16:
  Error:
  The constructor true has type bool
  but an expression was expected of type int
  
  
  [1]
