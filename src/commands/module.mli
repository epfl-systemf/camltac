(** Definition of Camltac modules.

    This module implements the three commands that define an OCaml
    module in the Rocq environment:

    {v
    Camltac Module M := ocaml:(…).    (named module)
    Camltac Run ocaml:(…).            (anonymous module)
    Camltac Load "M.ml".              (named module, from a file)
    v}

    All three compile the snippet as a whole OCaml module and load it,
    running its top-level code. They differ only in how the module is
    named: [Run] has no name, and [Load] names the module after the
    file.

    Unlike [Camltac Eval], these commands are persistent. The module is
    declared so that later snippets can refer to it by name, and the
    declaration is replayed from [.vo] files according to its
    [locality] ([Local], [Export] or [SuperGlobal]).

    Declaration is performed at {e synterp}, so that later commands may
    reference previous modules. Loading happens in {e interp}. *)

open Camltac_build

(** {1 Modules} *)

type synterp
(** Result of the synterp phase: the compiled module, declared but not
    yet loaded. *)

(** Information about the module being defined. *)
type info =
  { name : (string * Loc.t) option;
    (** Name of the module and the location where it is written, or
        [None] for [Camltac Run]. *)

    locality : Libobject.locality;
    (** Whether the module is replayed on [Import] or [Require]. *)

    directives : Build_directives.t
    (** Build directives given through attributes. *)
  }

val synterp : info -> Snippet.t -> synterp
(** [synterp info snippet] compiles [snippet] as a module and declares
    it in the synterp state, making it available to subsequent
    compilations.

    @raise CErrors.UserError if the snippet does not compile. *)

val interp : synterp -> unit
(** [interp res] loads the module compiled by [res] and runs its
    initializers.

    If the module is named and shadows a module that is already loaded,
    a warning is emitted. *)
