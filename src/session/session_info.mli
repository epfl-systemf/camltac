(** Session information. *)

open Names

(** {1 Current library}

    The "current library" refers to the library [.v] file being compiled
    in this Rocq process. *)

val current_library : unit -> string
(** [current_library ()] returns the top Rocq module name of the library.

    This function is affected by the [-top] option. *)

val current_library_path : unit -> DirPath.t
(** [current_library_path ()] returns the full logical path of the
    current library. *)

(** {1 Environment information} *)

val cwd : unit -> CUnix.physical_path
(** [cwd ()] returns the current working directory of the session.
    In the toplevel, this is equivalent to {!Sys.getcwd}. *)
