OCaml parse errors.

A syntax error.

  $ repl <<'END'
  > Camltac Run ocaml:(let = in).
  > END
  Toplevel input, characters 23-24:
  > Camltac Run ocaml:(let = in).
  >                        ^
  Error: Syntax error

An empty expression for Eval.

  $ repl <<'END'
  > Camltac Eval ocaml:().
  > END
  Toplevel input, characters 20-20:
  > Camltac Eval ocaml:().
  >                     
  Error: Expected a value of type _ tactic but got unit instead.

An empty snippet for Check.

  $ repl <<'END'
  > Camltac Check ocaml:{{ }}.
  > END
  - : unit

An empty tactic-in-term.

  $ repl <<'END'
  > Check ocaml:{{ }}.
  > END
  Toplevel input, characters 15-15:
  > Check ocaml:{{ }}.
  >                
  Error:
  This expression has type unit but an expression was expected of type
    unit tactic

An extra "end".

  $ repl <<'END'
  > Camltac Eval ocaml:{{ return 1 end }}.
  > END
  Toplevel input, characters 35-35:
  > Camltac Eval ocaml:{{ return 1 end }}.
  >                                    
  Error: Syntax error

A missing "end".

  $ repl <<'END'
  > Camltac Eval ocaml:{{ begin return 1 }}.
  > END
  Toplevel input, characters 37-37:
  > Camltac Eval ocaml:{{ begin return 1 }}.
  >                                      
  Error: Syntax error: 'end' expected
