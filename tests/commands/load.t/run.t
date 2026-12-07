Tests for the "Camltac Load" command.

Paths are relative to the current file. The loaded module is named after the
file, and its initializer runs once.

  $ rocq_c main.v
  Loading lib.ml
  Loading nested.ml
  - : int = 42
  - : string = "spaced"

A parent directory, when the file has a logical path.

  $ rocq_c -Q . Root child/parent.v
  Loading lib.ml

NOTE: the documentation says that paths are relative to the current file. This
only holds when the file has a parent logical path; otherwise, they are relative
to the working directory.

  $ rocq_c child/parent.v
  File "./child/parent.v", line 2, characters 13-24:
  Error:
  File $TESTCASE_ROOT/../lib.ml does not exist.
  
  [1]

An absolute path.

  $ cat > absolute.v <<END
  > Require Import Camltac.Camltac.
  > Camltac Load "$PWD/lib.ml".
  > END
  $ rocq_c absolute.v
  Loading lib.ml

Loading the same file twice.

  $ rocq_c twice.v
  Loading lib.ml
  File "./twice.v", line 3, characters 13-21:
  Warning: Module Lib shadows a previously-defined module.
  Loading lib.ml
  - : int = 42

A changed file is read again.

  $ cat > changed.ml <<'END'
  > let version = 1
  > END
  $ rocq_c changed.v
  - : int = 1
  $ echo 'let version = 2' > changed.ml
  $ rocq_c changed.v
  - : int = 2

Locality attributes apply to the loaded module.

  $ cp lib.ml locality/
  $ (cd locality && rocq_c -Q . "" Defs.v && rocq_c -Q . "" Use.v)
  Loading lib.ml
  Loading lib.ml
  - : int = 42
