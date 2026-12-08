(** [Camltac Eval]: evaluating OCaml tactics.

    {v Camltac Eval ocaml:(tactic). v}

    Runs an OCaml tactic of type ['a tactic] once, and prints its
    result. This is the vernacular counterpart of embedding an OCaml
    tactic in a term or in Ltac: it is useful for experimenting with
    tactics without writing a proof around them.

    Unlike [Camltac Run], [Eval] is not persistent: the snippet is
    compiled and loaded privately, it defines no module, and it is not
    replayed from [.vo] files. *)

open Camltac_build

(** {1 Eval} *)

type synterp
(** Result of the synterp phase: the compiled tactic, not yet loaded. *)

val synterp : Snippet.t -> synterp
(** [synterp snippet] compiles [snippet] as a tactic.

    The snippet is first type-checked to find its tactic type ['a], then
    compiled as a [Value_tactic] of that type so that its result can be
    printed.

    @raise CErrors.UserError if the snippet does not compile, or if its
    type is not of the form [_ tactic]. *)

val interp : ?proof:Declare.Proof.t -> synterp -> unit
(** [interp ?proof res] loads the compiled tactic, runs it, and prints
    its result as a feedback message.

    If [proof] is given, the tactic runs in [proof]'s
    environment. Otherwise it runs in a fresh, empty proof. Effects on
    the proof are discarded. *)
