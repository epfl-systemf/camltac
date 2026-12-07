Require Import Camltac.Camltac.

(** Nested OCaml comments, and comments around the code. *)
Camltac Run ocaml:{{
  (* before (* nested (* twice *) *) *)
  assert true
  (* after *)
}}.

(** Strings containing delimiters, comment closers and periods. *)
Camltac Run ocaml:{{ assert (String.length ") ] } *). " = 10) }}.

(** Quoted strings. *)
Camltac Run ocaml:{{ assert ({|a "b" c|} = "a \"b\" c") }}.
Camltac Run ocaml:{{ assert ({id| |} |id} = " |} ") }}.

(** Surrounding blank lines. *)
Camltac Run ocaml:{{


  assert true


}}.

(** Unicode in strings and comments. *)
Camltac Run ocaml:{{ (* ∀ é λ *) assert (String.length "é" = 2) }}.

(** Characters that look like PPX syntax, but are not. *)
Camltac Run ocaml:{{ assert (String.length "100% [@x]" = 9) }}.

(** OCaml attributes that need no preprocessor. *)
Camltac Run ocaml:{{
  let[@inline] f x = x
  let () = assert (f 1 = 1) [@@warning "-8"]
}}.
