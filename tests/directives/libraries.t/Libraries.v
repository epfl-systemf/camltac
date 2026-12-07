Require Import Camltac.Camltac.

(** As a string. *)
#[libraries="str"]
Camltac Run ocaml:{{ assert (Str.string_match (Str.regexp "a+") "aaa" 0) }}.

(** As a list of identifiers, with several libraries. *)
#[libraries(str, unix)]
Camltac Run ocaml:{{
  ignore (Str.regexp "a");
  assert (Unix.getpid () > 0)
}}.

(** Repeated attributes and packages. *)
#[libraries="str", libraries="unix", libraries="str"]
Camltac Run ocaml:{{ ignore (Str.regexp "a"); ignore (Unix.getpid ()) }}.

(** The dependencies of a module are available to later snippets. *)
#[libraries="str"]
Camltac Module Uses_str := ocaml:{{ let digits = Str.regexp "[0-9]+" }}.
Camltac Run ocaml:{{ assert (Str.string_match Uses_str.digits "42" 0) }}.

(** Also to later tactic-in-terms. *)
Definition one : nat := ocaml:{{
  assert (Str.string_match Uses_str.digits "1" 0);
  let* c = {%constr| 1 |} in
  Ltac2.exact_no_check c
}}.
