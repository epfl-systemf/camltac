(** [Camltac Check]: inspecting the types of OCaml code.

    [Camltac Check] is a query command that compiles a snippet up to
    type inference and prints the result. It can be used to check the
    type of expressions, modules, and files. *)

open Camltac_build

(** {1 Expressions}

    {v Camltac Check ocaml:(expr). v}

    Prints the type of the expression(s) in the snippet, as inferred by
    OCaml ([-i]). The snippet is compiled as an expression, so it may refer
    to modules previously declared with [Camltac Module]. *)

module Expression : sig
  type synterp
  (** Result of the synterp phase: the inferred type, ready to print. *)

  val synterp : Snippet.t -> synterp
  (** [synterp snippet] infers the type of [snippet].

      @raise CErrors.UserError if [snippet] does not compile. *)

  val interp : synterp -> unit
  (** [interp res] prints the type held in [res] as a feedback
      message. *)
end

(** {1 Modules}

    {v
    Camltac Check M.
    Camltac Check "file.ml".
    v}

    Prints the signature of a module: either an existing module [M]
    (declared by [Camltac Module] or [Camltac Load]), or the contents of
    a file. The grammar desugars both forms to a snippet, [include M] for
    a module name, or the file contents otherwise, so that this module
    needs only one entry point. *)

module Module : sig
  type synterp
  (** Result of the synterp phase: the inferred signature, ready to
      print. *)

  val synterp : Snippet.t -> synterp
  (** [synterp snippet] infers the signature of [snippet], which is
      compiled as a whole module.

      @raise CErrors.UserError if [snippet] does not compile. *)

  val interp : synterp -> unit
  (** [interp res] prints the signature held in [res] as a feedback
      message. *)
end
