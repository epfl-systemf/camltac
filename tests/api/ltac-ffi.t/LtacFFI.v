Require Import Camltac.Camltac.

Camltac Run ocaml:{{
  Ltac.FFI.define "ocaml_hello"
    (let* () = return () in Feedback.msg_info (Pp.str "hello"); return ());
  Ltac.FFI.define "ocaml_fail" (fail (Pp.str "from OCaml"));
  Ltac.FFI.define "ocaml_reflexivity" Ltac2.reflexivity
}}.

Goal 1 = 1.
Proof.
  ocaml_hello. ocaml_hello.
  Fail ocaml_fail.
  first [ ocaml_fail | idtac "caught" ].
  ocaml_reflexivity.
Qed.
