Stored tactics work from compiled files.

  $ rocq_c -Q . "" StoredDefs.v

  $ rocq_c -Q . "" StoredUse.v
  eq_refl : from_term = 0
       : from_term = 0
  eq_refl : (1 : nat) = 1
       : 1 = 1
  eq_refl : via_ltac = 1
       : via_ltac = 1
  eq_refl : via_ltac2 = 1
       : via_ltac2 = 1
