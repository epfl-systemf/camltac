Tests for "Camltac Check" on files.

The signature is printed, and the initializer does not run.

  $ rocq_c main.v
  val double : int -> int

No module is declared.

  $ rocq_c declared.v
  val double : int -> int
  File "./declared.v", line 3, characters 28-38:
  Error: Unbound value Lib.double
  
  
  [1]
