Issue 5: an ill-typed term quotation must be reported as a typing error.

  $ rocq_c main.v
  File "./main.v", line 2, characters 0-129:
  Error:
  The term "@eq_refl" has type "forall (A : Type) (x : A), x = x"
  while it is expected to have type "nat".
  
  [1]
