Require Import Camltac.Camltac.

Camltac Module M := ocaml:(let x = 1).
Camltac Module Early := ocaml:(let get () = M.x).
Camltac Module M := ocaml:(let x = 2).
Camltac Eval ocaml:(return M.x).

(** An earlier dependent keeps the definition it was compiled against. *)
Camltac Eval ocaml:(return (Early.get ())).

(** A redefinition can use the previous one, and change types. *)
Camltac Module M := ocaml:(let x = string_of_int (M.x + 1)).
Camltac Eval ocaml:(return M.x).
