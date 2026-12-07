(** Preprocessors.

    A preprocessor is an executable that the OCaml compiler runs on a
    snippet's source code, through its [-pp] option, to perform
    source-to-source transformations (typically PPX rewriters) before
    type-checking. *)

open Camltac_workspace

(** {1 Preprocessors} *)

type t
(** A preprocessor. *)

val select :
  workspace:Workspace.t ->
  file:string ->
  ppxs:string list ->
  source:string ->
  (t, int) result
(** [select ~workspace ~file ~ppxs ~source] selects the preprocessor to
    run on [source]. *)

val pp_flag : t -> string option
(** [pp_flag pp] returns the value of the OCaml compiler's [-pp] argument
    for [pp], or [None] if no preprocessing is needed. *)
