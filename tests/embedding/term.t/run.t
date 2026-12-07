  $ rocq_c Term.v
  1 + ?Goal
       : nat
  where
  ?Goal : [ |- nat]
  eq_refl : under_binder 0 = 3
       : under_binder 0 = 3
  eq_refl : several = (1, 2)
       : several = (1, 2)
  eq_refl : poly nat = nat
       : poly nat = nat
  Ltac print_me := idtac; exact ocaml-in-term:(T.nat_of 1)
  - : constr = (0 : nat)
