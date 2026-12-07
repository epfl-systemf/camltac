Require Import Camltac.Camltac.

(** A single flag: allow recursive types. *)
#[compiler="-rectypes"]
Camltac Run ocaml:{{ type t = 'a list as 'a  let _ = ([] : t) }}.

(** Several flags, in order. The last one wins, so the unused variable is not an
    error. *)
#[compiler="-w", compiler="+26", compiler="-warn-error", compiler="+26",
  compiler="-warn-error", compiler="-26", compiler="-w", compiler="-26"]
Camltac Run ocaml:{{ let () = let unused = 1 in () }}.

(** Flags do not affect later snippets. *)
Fail Camltac Run ocaml:{{ type t = 'a list as 'a }}.
