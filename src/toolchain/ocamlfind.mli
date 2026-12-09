(** Low-level interface to [ocamlfind]. *)

(** {1 [ocamlfind ocamlc]/[ocamlopt]} *)

(** What the compiler should produce:

    {t
    | mode             |  native     |  bytecode   |
    |------------------|-------------|-------------|
    | Shared_library   |  .cmxs      |  .cma       |
    | Executable       |  .exe       |  .exe       |
    | Compile_only     |  .cmx       |  .cmo       |
    | Infer_interface  |  .check.mli |  .check.mli |
    t}
 *)
type mode =
  | Shared_library of { linkall : bool }
  (** Build a shared library that can be loaded by {!Loader.load_file}, i.e.,
      a [.cmxs] file ([-shared]) for native or a [.cma] file ([-a]) for
      bytecode.

      If [linkall] is [true], all the modules of the library are linked,
      even those that are not referenced. *)

  | Executable of { linkall : bool; linkpkg : bool }
  (** Build an executable [.exe].

      If [linkall] is [true], all the modules are linked, even those that are
      not referenced.

      If [linkpkg] is [true], the libraries of the selected [packages]
      are linked in. *)

  | Compile_only
  (** Only compile, do not link ([-c]). *)

  | Infer_interface
  (** Infer the interface of the source file. *)

val ocamlc :
  ?native:bool ->
  ?packages:string list ->
  ?include_dirs:string list ->
  ?open_modules:string list ->
  ?optimize:[`O2 | `O3] ->
  ?pp:string ->
  ?extra_args:string list ->
  mode ->
  string ->
  (string, int) result * Diagnostic.t list
(** [ocamlc mode impl] runs [ocamlfind ocamlc] (or [ocamlopt] when compiling
    natively) on the implementation file [impl] according to [mode].

    Returns [Ok output, diagnostics] if the command succeeded, where
    [output] is the produced file, or [Error exit_code, diagnostics] if
    it failed. In both cases [diagnostics] contains the errors and
    warnings reported by the compiler on stderr.

    [output] is always an absolute path. Relative paths are resolved
    against the current working directory.

    @param native (default = [Sys.backend_type = Sys.Native])
      Whether to use the native compiler ([ocamlopt]) or the bytecode
      compiler ([ocamlc]).

    @param packages (default = [[]])
      [findlib] packages to use for compilation ([-package]).

    @param include_dirs (default = [[]])
      Directories to add to the compilation's search path ([-I]).

    @param open_modules (default = [[]])
      Modules automatically opened before compiling ([-open]), in the
      given order.

    @param optimize (default = no optimization flag)
      Sets the Flambda optimization level ([-O2] or [-O3]). Ignored in
      bytecode mode.

    @param pp (default = no preprocessing)
      Command to run as a source-to-source preprocessor ([-pp]).

    @param extra_args (default = [[]])
      Extra arguments appended at the end of the command.
*)
