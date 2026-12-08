(** Rocq attributes for Camltac commands.

    Attributes are the [#[…]] prefix of a Rocq command. Camltac uses
    them as a simple method to pass build options. *)

open Camltac_build

(** {1 Build directives}

    {v
    #[libraries(eio, eio_main), ppx=ppx_deriving.show, compiler="-w -27"]
    Camltac Module M := ocaml:(…).
    v}

    Three keys are recognized:

    - [libraries]: packages to link against;
    - [ppx]: preprocessors to apply to the snippet;
    - [compiler]: extra flags passed to the OCaml compiler.

    Each key takes a single value ([ppx=ppx_deriving.show], or a string),
    or a list of identifiers ([libraries(eio, eio_main)]). A key can be
    repeated, and the values accumulate. Keys that are absent default to
    the empty list. *)

val directives : Build_directives.t Attributes.attribute
(** [directives] parses the build attributes described above.

    Package names in [libraries] and [ppx] are checked against the
    installed findlib packages.

    @raise CErrors.UserError if a value is missing, is not an
    identifier, or names an unknown package. *)
