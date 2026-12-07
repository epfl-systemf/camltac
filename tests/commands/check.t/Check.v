From Camltac Require Import Camltac.

(* Check ocaml:(…). *)
Camltac Check ocaml:(1).
Camltac Check ocaml:(let x = () in x).

(* Functions, polymorphic and abstract types. *)
Camltac Check ocaml:(fun x -> x + 1).
Camltac Check ocaml:(fun x -> x).
Camltac Check ocaml:(Names.Id.of_string "a").

(* A long type. *)
Camltac Check ocaml:{{
  fun (a : int) (b : string) (c : (float * bool) list) (d : int -> string -> unit)
      (e : (int, string) result option) -> (a, b, c, d, e)
}}.

(* Check module. *)
Camltac Module M1 := ocaml:(let foo () = ()).
Camltac Check M1.

(* The expression is not executed. *)
Camltac Check ocaml:{{ Feedback.msg_info (Pp.str "must not be printed") }}.
