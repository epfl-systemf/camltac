(** Loading of shared libraries ([.cmxs]/[.cma]) using {!Dynlink}. *)

open Camltac_compilation

(** {1 Loading shared libraries} *)

val is_loaded : Compiler.Artifact.t -> bool
(** [is_loaded file] returns [true] if the file is dynlinked in the current
    program. *)

val loaded_units : unit -> CString.Set.t
(** [loaded_units ()] returns the set of compilation units dynlinked in the
    current process. *)

val load_file : [`Public | `Private] -> Compiler.Artifact.t -> unit
(** [load_file visibility file] loads the given compiled file into the
    current Rocq context.

    If [visibility] is [`Public], the compilation unit is available to
    subsequently loaded files. *)
