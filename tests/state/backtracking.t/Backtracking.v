From Camltac Require Import Camltac.

(** To test backtracking, we use [Restart] in proof-mode instead of [Undo]
    because [Undo] says "cannot undo". *)
Set Warnings "-undo-batch-mode,-missing-proof-command".

Goal True.
Proof.
  Camltac Module M := ocaml:{{let x = 1}}.
  Camltac Eval ocaml:{{ return M.x }}.
  Restart.
  Camltac Module M := ocaml:{{let x = 2}}.
  Camltac Eval ocaml:{{ return M.x }}.
  exact I.
Qed.

(** A module declared in an aborted proof stays declared, like other commands, so
    declaring it again shadows it. *)
Goal True.
Proof.
  Camltac Module In_aborted := ocaml:(let x = 1).
Abort.
Camltac Module In_aborted := ocaml:(let x = 2).
Camltac Eval ocaml:(return In_aborted.x).

(** [Succeed] and [Fail] around each command. *)
Succeed Camltac Module S := ocaml:(let x = 1).
Fail Camltac Check S.
Succeed Camltac Run ocaml:(assert true).
Succeed Camltac Eval ocaml:(return 1).
Fail Camltac Eval ocaml:(fail (Pp.str "no")).

(** Several rounds of rollback and redeclaration, with different types. *)
Succeed Camltac Module R := ocaml:(let x = 1).
Succeed Camltac Module R := ocaml:(let x = "two").
Succeed Camltac Module R := ocaml:(let x = 3.0).
Camltac Module R := ocaml:(let x = true).
Camltac Eval ocaml:(return R.x).
