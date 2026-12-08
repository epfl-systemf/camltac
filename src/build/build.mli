(** Build process for Camltac snippets.

    The build process turns a {!Snippet.t} into something Rocq can use,
    by running the full pipeline:

    {v
    Scaffold → Source file → Merlin file → Build file → Compile → Report diagnostics
    v}

    - The snippet is {e scaffolded} into a complete OCaml program
      ({!Scaffold.make}).
    - The program is written to a {e source file} in the workspace, next
      to a {e Merlin file} so that editors can analyze it.
    - The source is copied to a {e build file}, under a unit name that
      does not clash with any module already loaded in the process.
    - The build file is compiled, and the compiler's diagnostics are
      reported to Rocq through {!Error_reporter}. *)

open Camltac_compilation

(** {1 Building plugins} *)

val plugin :
  ?directives:Build_directives.t ->
  ?report_warnings:bool ->
  Scaffold.kind ->
  Snippet.t ->
  Compiler.Artifact.t
(** [plugin ?directives ?report_warnings kind snippet] scaffolds
    [snippet] according to [kind] and compiles it to a shared library
    that can be loaded into Rocq.

    @param directives (default = {!Build_directives.empty})
      Extra libraries, preprocessors, and compiler flags to build with.

    @param report_warnings (default = [true])
      Whether to report compiler warnings and alerts on successful
      compilations. Errors are always reported.

    @raise CErrors.UserError if compilation fails. *)

(** {1 Type inference}

    These functions compile a snippet with the compiler's [-i] option,
    which only type-checks it and prints the inferred interface. *)

val infer_type : Snippet.t -> Interface.t
(** [infer_type snippet] infers the type of the OCaml expression
    [snippet].

    @raise CErrors.UserError if [snippet] does not type-check. *)

val infer_interface : Snippet.t -> Interface.t
(** [infer_interface snippet] infers the interface of [snippet], which
    is compiled as a whole module.

    Unlike {!infer_type}, this function does not create a source file,
    since the result is only meant to be printed.

    @raise CErrors.UserError if [snippet] does not type-check. *)
