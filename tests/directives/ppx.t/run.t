Errors related to preprocessors.

A package that is not a PPX.

NOTE: it is silently accepted.

  $ run <<'END'
  > #[ppx="str"]
  > Camltac Run ocaml:(()).
  > END

An error raised by a PPX.

  $ repl <<'END'
  > #[ppx="ppx_deriving.show"]
  > Camltac Run ocaml:{{ type t = A of (int -> int) [@@deriving nope] }}.
  > END
  Toplevel input, characters 87-91:
  > Camltac Run ocaml:{{ type t = A of (int -> int) [@@deriving nope] }}.
  >                                                             ^^^^
  Error: Cannot locate deriver nope

A snippet succeeds after a failed one.

  $ run <<'END'
  > Fail #[ppx="ppx_deriving.show"]
  > Camltac Run ocaml:{{ type t = int [@@deriving nope] }}.
  > #[ppx="ppx_deriving.show"]
  > Camltac Run ocaml:{{ type t = int [@@deriving show] let () = Feedback.msg_info (Pp.str "recovered") }}.
  > END
  recovered

The tests in [Ppx.v].

  $ rocq_c Ppx.v
  (A 1)
  B
  C
