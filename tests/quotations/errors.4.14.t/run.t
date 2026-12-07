Errors in quotations and antiquotations.

A Rocq syntax error in [%expr].

  $ run <<'END'
  > Camltac Run ocaml:{{
  >   let _ = {%expr| ) |}
  > }}.
  > END
  File "./main.v", line 2, characters 0-47:
  Error: Syntax error: illegal begin of term_eoi.
  
  [1]

A Rocq syntax error in [%preterm].

  $ run <<'END'
  > Camltac Run ocaml:{{
  >   let _ = {%preterm| ) |}
  > }}.
  > END
  File "./main.v", line 2, characters 0-50:
  Error: Syntax error: illegal begin of term_eoi.
  
  [1]

A Rocq syntax error in [%constr].

  $ run <<'END'
  > Camltac Run ocaml:{{
  >   let _ = {%constr| ) |}
  > }}.
  > END
  File "./main.v", line 2, characters 0-49:
  Error: Syntax error: illegal begin of term_eoi.
  
  [1]

A Rocq syntax error in [%open_constr].

  $ run <<'END'
  > Camltac Run ocaml:{{
  >   let _ = {%open_constr| ) |}
  > }}.
  > END
  File "./main.v", line 2, characters 0-54:
  Error: Syntax error: illegal begin of term_eoi.
  
  [1]

A Rocq syntax error in [%ident].

  $ run <<'END'
  > Camltac Run ocaml:{{
  >   let _ = {%ident| ) |}
  > }}.
  > END
  File "./main.v", line 2, characters 0-48:
  Error: Syntax error: illegal begin of ident_eoi.
  
  [1]

A Rocq syntax error in [%qualid].

  $ run <<'END'
  > Camltac Run ocaml:{{
  >   let _ = {%qualid| ) |}
  > }}.
  > END
  File "./main.v", line 2, characters 0-49:
  Error: Syntax error: illegal begin of qualid_eoi.
  
  [1]

A Rocq syntax error in [%vernac].

  $ run <<'END'
  > Camltac Run ocaml:{{
  >   let _ = {%vernac| ) |}
  > }}.
  > END
  File "./main.v", line 2, characters 0-49:
  Error: Syntax error: illegal begin of vernac_control_eoi.
  
  [1]

An unbound reference.

  $ run <<'END'
  > Camltac Run ocaml:{{
  >   let _ = {%constr| does_not_exist |}
  > }}.
  > Camltac Eval ocaml:({%constr| does_not_exist |}).
  > END
  File "./main.v", line 2, characters 0-62:
  Error: The reference does_not_exist was not found in the current environment.
  
  [1]

An ill-typed term.

  $ run <<'END'
  > Camltac Eval ocaml:({%constr| 1 + true |}).
  > END
  File "./main.v", line 2, characters 0-43:
  Error:
  The term "true" has type "bool" while it is expected to have type "nat".
  
  [1]

A hole in [%constr].

  $ run <<'END'
  > Camltac Eval ocaml:({%constr| 1 + _ |}).
  > END
  File "./main.v", line 2, characters 0-40:
  Error: Cannot infer this placeholder of type "nat".
  
  [1]

An unknown antiquotation, with a suggestion.

  $ repl <<'END'
  > Camltac Run ocaml:{{
  >   let x = {%expr| 1 |}
  >   let _ = {%expr| %exp:{x} |}
  > }}.
  > END
  Toplevel input, characters 63-66:
  >   let _ = {%expr| %exp:{x} |}
  >                    ^^^
  Warning: Unknown antiquotation "exp"
  Toplevel input, characters 0-77:
  > Camltac Run ocaml:{{
  >   let x = {%expr| 1 |}
  >   let _ = {%expr| %exp:{x} |}
  > }}. 
  Error: Syntax error: illegal begin of term_eoi.

A disallowed antiquotation kind.

  $ repl <<'END'
  > Camltac Run ocaml:{{
  >   let x = {%expr| 1 |}
  >   let _ = {%expr| %ident:{x} |}
  > }}.
  > END
  Toplevel input, characters 63-68:
  >   let _ = {%expr| %ident:{x} |}
  >                    ^^^^^
  Warning: Unknown antiquotation "ident"
  Toplevel input, characters 0-79:
  > Camltac Run ocaml:{{
  >   let x = {%expr| 1 |}
  >   let _ = {%expr| %ident:{x} |}
  > }}. 
  Error: Syntax error: illegal begin of term_eoi.

An unclosed antiquotation.

  $ repl <<'END'
  > Camltac Run ocaml:{{
  >   let x = {%expr| 1 |}
  >   let _ = {%expr| %{x |}
  > }}.
  > END
  Toplevel input, characters 62-66:
  >   let _ = {%expr| %{x |}
  >                   ^^^^
  Error: Unclosed antiquotation
  Hint: close the antiquotation with '}'

An empty antiquotation.

  $ run <<'END'
  > Camltac Run ocaml:{{
  >   let _ = {%expr| %{} |}
  > }}.
  > END
  File "./main.v", line 3, characters 20-20:
  Error: Syntax error
  
  
  [1]

An antiquotation of the wrong OCaml type.

  $ repl <<'END'
  > Camltac Run ocaml:{{
  >   let _ = {%expr| %{1} |}
  > }}.
  > END
  Toplevel input, characters 41-42:
  >   let _ = {%expr| %{1} |}
  >                     ^
  Error:
  This expression has type int but an expression was expected of type
    expr = Constrexpr.constr_expr_r CAst.t

An invalid interpolation.

  $ repl <<'END'
  > Camltac Run ocaml:{{
  >   let _ = {%ident| a%{1} |}
  > }}.
  > END
  Toplevel input, characters 43-44:
  >   let _ = {%ident| a%{1} |}
  >                       ^
  Error:
  This expression has type int but an expression was expected of type
    string

An interpolation that yields an invalid identifier.

  $ run <<'END'
  > Camltac Run ocaml:{{
  >   let s = "a b" in ignore {%ident| %{s} |}
  > }}.
  > END
  File "./main.v", line 2, characters 0-67:
  Error: Syntax error: end of input expected after [ident] (in [ident_eoi]).
  
  [1]
