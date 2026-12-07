OCaml type errors.

NOTE: Currently, [Camltac Eval] reports unclear errors for polymorphic
results, for abstract types without a printer, and for modules.

A type mismatch.

  $ repl <<'END'
  > Camltac Run ocaml:{{
  >   ignore (1 ^ "x")
  > }}.
  > END
  Toplevel input, characters 31-32:
  >   ignore (1 ^ "x")
  >           ^
  Error:
  The constant 1 has type int but an expression was expected of type
    string

An unbound value.

  $ repl <<'END'
  > Camltac Run ocaml:{{
  >   ignore undefined_value
  > }}.
  > END
  Toplevel input, characters 30-45:
  >   ignore undefined_value
  >          ^^^^^^^^^^^^^^^
  Error: Unbound value undefined_value

An unbound module.

  $ repl <<'END'
  > Camltac Run ocaml:{{
  >   ignore Undefined.value
  > }}.
  > END
  Toplevel input, characters 30-39:
  >   ignore Undefined.value
  >          ^^^^^^^^^
  Error: Unbound module Undefined

An unbound constructor.

  $ repl <<'END'
  > Camltac Run ocaml:{{
  >   ignore Undefined_constructor
  > }}.
  > END
  Toplevel input, characters 30-51:
  >   ignore Undefined_constructor
  >          ^^^^^^^^^^^^^^^^^^^^^
  Error: Unbound constructor Undefined_constructor

A value instead of a tactic for Eval.

  $ repl <<'END'
  > Camltac Eval ocaml:(1).
  > END
  Toplevel input, characters 20-21:
  > Camltac Eval ocaml:(1).
  >                     ^
  Error: Expected a value of type _ tactic but got int instead.

A module instead of a tactic for Eval.

  $ repl <<'END'
  > Camltac Eval ocaml:(let x = 1).
  > END
  Toplevel input, characters 29-29:
  > Camltac Eval ocaml:(let x = 1).
  >                              
  Error: Syntax error

A polymorphic result for Eval.

  $ repl <<'END'
  > Camltac Eval ocaml:(return []).
  > END
  Toplevel input, characters 29-29:
  > Camltac Eval ocaml:(return []).
  >                              
  Error: The type variable 'a is unbound in this type declaration.

A function result for Eval.

  $ repl <<'END'
  > Camltac Eval ocaml:(return (fun x -> x + 1)).
  > END
  - : (int -> int) = <fun>

An abstract result for Eval.

  $ repl <<'END'
  > Camltac Eval ocaml:(return (Names.Id.of_string "x")).
  > END
  Toplevel input, characters 51-51:
  > Camltac Eval ocaml:(return (Names.Id.of_string "x")).
  >                                                    
  Error: Unbound value Ltac2.pp_ident

A signature mismatch, with several locations.

  $ repl <<'END'
  > Camltac Run ocaml:{{
  >   let module F : sig val x : int end = struct let x = "a" end in ()
  > }}.
  > END
  Toplevel input, characters 60-82:
  >   let module F : sig val x : int end = struct let x = "a" end in ()
  >                                        ^^^^^^^^^^^^^^^^^^^^^^
  Error:
  Signature mismatch:
  Modules do not match:
    sig val x : string end
  is not included in
    sig val x : int end
  Values do not match: val x : string is not included in val x : int
  The type string is not compatible with the type int
  File "_toplevel_", line 3, characters 21-32: Expected declaration
  File "_toplevel_", line 3, characters 50-51: Actual declaration

A suggestion.

  $ repl <<'END'
  > Camltac Run ocaml:{{
  >   let value = 1 in ignore (valu + 1)
  > }}.
  > END
  Toplevel input, characters 48-52:
  >   let value = 1 in ignore (valu + 1)
  >                            ^^^^
  Error: Unbound value valu
  Hint:   Did you mean value?

A long type.

  $ repl <<'END'
  > Camltac Run ocaml:{{
  >   let f (x : (int * string * bool * int list * (float -> char -> unit) option) list) = x in
  >   let _ : unit = f [] in ()
  > }}.
  > END
  Toplevel input, characters 130-134:
  >   let _ : unit = f [] in ()
  >                  ^^^^
  Error:
  This expression has type
    (int * string * bool * int list * (float -> char -> unit) option)
    list
  but an expression was expected of type unit
