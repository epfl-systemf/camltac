Require Import Camltac.Camltac.

(** All three kinds of delimiters. *)
Camltac Run ocaml:(assert (1 + 1 = 2)).
Camltac Run ocaml:[assert (1 + 1 = 2)].
Camltac Run ocaml:{assert (1 + 1 = 2)}.

(** Repeated delimiters. *)
Camltac Run ocaml:(((assert true))).
Camltac Run ocaml:[[[assert true]]].
Camltac Run ocaml:{{{assert true}}}.

(** Shorter runs of the delimiter inside the code. *)
Camltac Run ocaml:(( assert (fst (1, 2) = 1) )).
Camltac Run ocaml:[[assert (List.length [1; 2] = 2)]].
Camltac Run ocaml:{{
  let r = { contents = 1 } in assert (!r = 1)
}}.

(** A period followed by a space does not end the command inside [{{ }}]. *)
Camltac Run ocaml:{{ assert (Stdlib. List.length [] = 0) }}.
