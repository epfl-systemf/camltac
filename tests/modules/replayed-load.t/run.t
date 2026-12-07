Quotations in files loaded with [Camltac Load] keep their meaning when replayed.

  $ echo 'let term = {%preterm| captured |}' > captured.ml
  $ rocq_c -Q . R Defs.v
  $ rocq_c -Q . R Use.v
  - : preterm = Defs.captured
