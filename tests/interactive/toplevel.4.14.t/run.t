Camltac in [rocq repl], as used by editors. There is no file name, and no
logical path.

Each command, with redefinition and recovery after an error.

  $ cat > input <<'END'
  > Require Import Camltac.Camltac.
  > Camltac Module M := ocaml:(let x = 1).
  > Camltac Run ocaml:(assert (M.x = 1)).
  > Camltac Run ocaml:(ignore (1 ^ "")).
  > Camltac Eval ocaml:(return M.x).
  > Camltac Check M.
  > END
  $ rocq_repl < input
  Toplevel input, characters 27-28:
  > Camltac Run ocaml:(ignore (1 ^ "")).
  >                            ^
  Error:
  This expression has type int but an expression was expected of type
    string
  - : int = 1
  val x : int

Sources are stored under the default top module name.

  $ ls .camltac/sources
  Top

A custom top module name.

NOTE: a qualified top name fails, since its parent has no physical path.

  $ rm -rf .camltac
  $ rocq_repl -top Custom < input > /dev/null
  $ ls .camltac/sources
  Custom
  $ rocq_repl -top Custom.Name < input | grep "physical path"
  Error: Cannot find physical path for Custom.
  Error: Cannot find physical path for Custom.
  Error: Cannot find physical path for Custom.
  Error: Cannot find physical path for Custom.
  Error: Cannot find physical path for Custom.

Stepping back.

  $ cat > back <<'END'
  > Require Import Camltac.Camltac.
  > Camltac Module Undone := ocaml:(let x = 1).
  > BackTo 2.
  > Camltac Module Undone := ocaml:(let x = "again").
  > Camltac Eval ocaml:(return Undone.x).
  > END
  $ rocq_repl < back
  - : string = "again"
