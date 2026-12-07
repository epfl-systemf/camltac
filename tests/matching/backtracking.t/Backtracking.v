Require Import Camltac.Camltac.

Camltac Module B := ocaml:{{
  let say s = Feedback.msg_info (Pp.str s)
  let failure () = fail (Pp.str "no")
}}.

(** Tacticals such as [try_] act on each goal, and do nothing without any. *)
Goal True.
Proof.

(** A failing branch: [rocq] and [multi] try the next one, [lazy] commits. *)
Camltac Eval ocaml:{{
  match%rocq "1" with
  | _ -> B.say "rocq: first"; B.failure ()
  | _ -> B.say "rocq: second"; return ()
}}.
Camltac Eval ocaml:{{
  try_ (match%lazy "1" with
  | _ -> B.say "lazy: first"; B.failure ()
  | _ -> B.say "lazy: second"; return ())
}}.
Camltac Eval ocaml:{{
  match%multi "1" with
  | _ -> B.say "multi: first"; B.failure ()
  | _ -> B.say "multi: second"; return ()
}}.

(** A failure after the match: only [multi] backtracks into the branches. *)
Camltac Eval ocaml:{{
  try_ (
    let* n = match%rocq "1" with _ -> return 1 | _ -> return 2 in
    B.say ("rocq: got " ^ string_of_int n); B.failure ())
}}.
Camltac Eval ocaml:{{
  try_ (
    let* n = match%lazy "1" with _ -> return 1 | _ -> return 2 in
    B.say ("lazy: got " ^ string_of_int n); B.failure ())
}}.
Camltac Eval ocaml:{{
  try_ (
    let* n = match%multi "1" with _ -> return 1 | _ -> return 2 in
    B.say ("multi: got " ^ string_of_int n); B.failure ())
}}.

Abort.

(** The effects of abandoned branches on the proof are rolled back. *)
Goal True.
Proof.
  ocaml:{{
    match%rocq goal with
    | _, _ ->
      let* c = {%constr| I |} in
      Ltac2.exact_no_check c >> B.failure ()
    | _, _ -> return ()
  }}.
  exact I.
Qed.
