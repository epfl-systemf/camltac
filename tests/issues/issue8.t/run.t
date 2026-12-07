Issue 8: an Ltac2 external defined with [Camltac Run] works from another
file.

  $ rocq_c -Q . "" Issue8.v
  - : unit = ()

  $ rocq_c -Q . "" Issue8_2.v
  - : Init.unit = ()
