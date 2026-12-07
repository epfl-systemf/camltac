Require Import Camltac.Camltac.

(** A valid snippet runs after a parse, type or PPX error. *)
Fail Camltac Run ocaml:(let = in).
Camltac Run ocaml:(assert true).
Fail Camltac Run ocaml:(1 ^ "x").
Camltac Run ocaml:(assert true).
Fail #[ppx="ppx_deriving.show"] Camltac Run ocaml:{{ type t = int [@@deriving nope] }}.
Camltac Run ocaml:(assert true).

(** A module that does not compile is not declared. *)
Fail Camltac Module Broken := ocaml:(let x : int = "one").
Fail Camltac Check ocaml:(Broken.x).
Camltac Module Broken := ocaml:(let x = 2).
Camltac Run ocaml:(assert (Broken.x = 2)).

(** A tactic that fails when run leaves nothing behind. *)
Fail Camltac Eval ocaml:(fail (Pp.str "no")).
Camltac Eval ocaml:(return 3).

(** A unit that raises while being loaded cannot be unloaded, so the rollback must
    not let the next snippet reuse its name. The failed code does not run
    again. *)
Fail Camltac Run ocaml:{{ CErrors.user_err (Pp.str "old error") }}.
Camltac Run ocaml:(assert true).

(** A module whose initializer raises can be redeclared. *)
Fail Camltac Module Failed_init := ocaml:{{ let () = CErrors.user_err (Pp.str "init") }}.
Camltac Module Failed_init := ocaml:(let x = 2).
Camltac Run ocaml:(assert (Failed_init.x = 2)).
