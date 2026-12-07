Compiled files keep working after their tree is moved, without their sources.

  $ rocq_c -Q before R before/sub/Defs.v
  $ mv before after
  $ rocq_c -Q after R Use.v
  - : int = 1

Without the Rocq sources.

  $ rm after/sub/Defs.v
  $ rocq_c -Q after R Use.v
  - : int = 1

Under another logical prefix.

  $ rocq_c -Q after Different.Prefix Other.v
  File "./Other.v", line 2, characters 0-46:
  Error:
  The file $TESTCASE_ROOT/after/sub/Defs.vo contains library
  R.sub.Defs and not library Different.Prefix.sub.Defs.
  
  [1]
