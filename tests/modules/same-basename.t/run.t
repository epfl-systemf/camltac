Two libraries whose files share a base name (here [Util.v]). Both are
initialized on [Import], and each provides its own module.

  $ for l in A B; do rocq_c -Q . R $l/Util.v; done
  init A
  init B
  $ rocq_c -Q . R Main.v
  init A
  init B
  - : string = "AB"

The order of [Require] and [Import].

  $ rocq_c -Q . R Reversed.v
  init B
  init A
  - : string = "AB"
