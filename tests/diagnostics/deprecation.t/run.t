Deprecation warnings.

A deprecated value.

  $ repl <<'END'
  > Camltac Run ocaml:{{
  >   let module M : sig val old : int [@@deprecated "use new"] end =
  >     struct let old = 0 end in
  >   ignore M.old
  > }}.
  > END
  Toplevel input, characters 126-131:
  >   ignore M.old
  >          ^^^^^
  Alert deprecated: M.old
  use new
