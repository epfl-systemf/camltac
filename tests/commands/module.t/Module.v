From Camltac Require Import Camltac.

Camltac Module Test_module := ocaml:(let one = 1).

Camltac Run ocaml:{{ Feedback.msg_info (Pp.int (Test_module.one + Test_module.one)) }}.

(** Types, exceptions, nested modules, functors and module types. *)
Camltac Module Features := ocaml:{{
  type color = Red | Green
  exception Oops of int
  module type SHOW = sig val show : unit -> string end
  module Nested = struct let value = 3 end
  module Twice (S : SHOW) = struct let show () = S.show () ^ S.show () end
}}.

Camltac Run ocaml:{{
  let open Features in
  let module A = Twice (struct let show () = "a" end) in
  assert (A.show () = "aa");
  assert (Nested.value = 3);
  assert (match Red with Red -> true | Green -> false);
  assert (try raise (Oops 1) with Oops n -> n = 1)
}}.

(** A module can use another one. *)
Camltac Module Dependent := ocaml:(let two = 2 * Test_module.one).
Camltac Run ocaml:(assert (Dependent.two = 2)).

(** The initializer runs exactly once, at declaration. *)
Camltac Module Noisy := ocaml:{{ let () = Feedback.msg_info (Pp.str "initialized") }}.
Camltac Run ocaml:{{ let module _ = Noisy in () }}.
Camltac Run ocaml:{{ let module _ = Noisy in () }}.

(** An empty module. *)
Camltac Module Empty := ocaml:{{ }}.
Camltac Run ocaml:{{ let module _ = Empty in () }}.
