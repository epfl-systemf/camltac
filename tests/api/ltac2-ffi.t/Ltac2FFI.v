Require Import Camltac.Camltac.
Require Import Ltac2.Ltac2.

Camltac Run ocaml:{{
  let open Ltac2.FFI in
  define "zero_args" (unit @-> ret int) (fun () -> 42);
  define "add" (int @-> int @-> ret int) ( + );
  define "reverse" (list int @-> ret (list int)) List.rev;
  define "default" (option int @-> int @-> ret int)
    (fun o d -> Option.default d o);
  define "same_term" (constr @-> ret constr) Fun.id;
  define "tactic_value" (int @-> tac int) (fun n -> return (n + 1));
  define "tactic_failure" (unit @-> tac unit)
    (fun () -> fail (Pp.str "from OCaml"));
  define "call_back" (closure @-> int @-> tac int) (fun f n ->
    let* v = Ltac2_plugin.Tac2val.apply f [of_int n] in
    return (to_int v))
}}.

Ltac2 @external zero_args : unit -> int := "rocq-camltac.plugin.runtime" "zero_args".
Ltac2 @external add : int -> int -> int := "rocq-camltac.plugin.runtime" "add".
Ltac2 @external reverse : int list -> int list := "rocq-camltac.plugin.runtime" "reverse".
Ltac2 @external default : int option -> int -> int := "rocq-camltac.plugin.runtime" "default".
Ltac2 @external same_term : constr -> constr := "rocq-camltac.plugin.runtime" "same_term".
Ltac2 @external tactic_value : int -> int := "rocq-camltac.plugin.runtime" "tactic_value".
Ltac2 @external tactic_failure : unit -> unit := "rocq-camltac.plugin.runtime" "tactic_failure".
Ltac2 @external call_back : (int -> int) -> int -> int := "rocq-camltac.plugin.runtime" "call_back".

Ltac2 Eval (zero_args ()).
Ltac2 Eval (add 1 2).
Ltac2 Eval (reverse [1; 2; 3]).
Ltac2 Eval (default None 0).
Ltac2 Eval (default (Some 1) 0).
Ltac2 Eval (same_term constr:(1 + 1)).
Ltac2 Eval (tactic_value 1).
Fail Ltac2 Eval (tactic_failure ()).
Ltac2 Eval (call_back (fun n => Int.mul n 10) 4).
