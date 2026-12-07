Two libraries declare a module with the same name. Each initializer runs once
and re-importing a library does not run it again, while M resolves to the
most recently imported one.

  $ for l in A B; do rocq_c -Q . R $l.v; done
  init A
  init B
  $ rocq_c -Q . R Main.v
  init A
  - : string = "A"
  init B
  - : string = "B"
  init B
  - : string = "A"

A failed initializer is not recorded as run: the next Import retries it.

  $ FAIL_INIT=1 rocq_c -Q . R Retry.v
  init A
  init B
  File "./Retry.v", line 7, characters 0-9:
  Error:
  The module `A_0__0' is already loaded (either by the main program or a previously-dynlinked library)
  
  [1]
