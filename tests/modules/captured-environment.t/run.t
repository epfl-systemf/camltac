Quotations in module initializers keep their meaning when replayed.

  $ rocq_c -Q . "" CapturedDefs.v

  $ rocq_c -Q . "" CapturedUse.v
  - : preterm = CapturedDefs.captured
