Modules that must not be visible.

  $ rocq_c -Q . R Defs.v

A local module from another file.

  $ rocq_c -Q . R Local.v
  File "./Local.v", line 3, characters 27-41:
  Error: Unbound module Local_module
  
  
  [1]

An exported module before [Import].

  $ rocq_c -Q . R Export.v
  File "./Export.v", line 3, characters 27-42:
  Error: Unbound module Export_module
  
  
  [1]

A local module after its Rocq module or section closes.

  $ rocq_c Closed.v
  File "./Closed.v", line 6, characters 27-34:
  Error: Unbound module Inner
  
  
  [1]

A module after a rollback.

  $ rocq_c Rollback.v
  File "./Rollback.v", line 3, characters 27-33:
  Error: Unbound module Gone
  
  
  [1]
