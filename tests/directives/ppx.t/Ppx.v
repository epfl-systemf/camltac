Require Import Camltac.Camltac.

(** A PPX with runtime dependencies. *)
#[ppx="ppx_deriving.show"]
Camltac Run ocaml:{{
  type t = A of int [@@deriving show { with_path = false }]
  let () = Feedback.msg_info (Pp.str (show (A 1)))
}}.

(** Several PPXs, then the same ones in another order and reused. *)
#[ppx="ppx_deriving.show", ppx="ppx_deriving.eq"]
Camltac Run ocaml:{{
  type t = B [@@deriving show { with_path = false }, eq]
  let () = assert (equal B B); Feedback.msg_info (Pp.str (show B))
}}.

#[ppx="ppx_deriving.eq", ppx="ppx_deriving.show"]
Camltac Run ocaml:{{
  type t = C [@@deriving show { with_path = false }, eq]
  let () = assert (equal C C); Feedback.msg_info (Pp.str (show C))
}}.

(** A custom PPX combined with Rocq quotations. *)
#[ppx="ppx_deriving.eq"]
Camltac Run ocaml:{{
  type t = D [@@deriving eq]
  let () = assert (equal D D); ignore {%expr| 1 + 1 |}
}}.

(** A PPX that the code does not use. *)
#[ppx="ppx_deriving.show"]
Camltac Run ocaml:(assert true).
