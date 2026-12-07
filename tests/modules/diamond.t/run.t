Two paths to the same module. The output records how many times it is
initialized.

  $ rocq_c -Q . "" DiamondBase.v
  init shared

  $ rocq_c -Q . "" DiamondLeft.v
  init shared
  init shared

  $ rocq_c -Q . "" DiamondRight.v
  init shared
  init shared

  $ rocq_c -Q . "" DiamondTop.v
  init shared
  init shared
