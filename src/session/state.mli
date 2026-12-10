(** Camltac's session state. *)

open Camltac_compilation

(** {1 Synterp state}

    Since compilation runs at synterp time, the synterp state contains
    state relevant to compilation, such as previously defined modules
    (available by name) and available packages.
 *)

module Synterp : sig
  val fresh_snippet_id : unit -> int
  (** [fresh_snippet_id] returns a fresh snippet ID. *)

  val module_exists : string -> bool
  (** [module_exists m] returns [true] if there is a module named [m] in
      the current state. *)

  val declare_module : name:string option -> Compiler.Artifact.t -> unit
  (** [declare_module ~name artifact] declares a new module in the current
      synterp state. *)

  val artifacts : unit -> Compiler.Artifact.t list
  (** [artifacts ()] returns the list of module artifacts in the current
      state. *)

  val module_name_map : unit -> string CString.Map.t
  (** [module_name_map ()] returns the mapping from user module names to
      their real unit names in the current state.

      A module's unit name may differ from its user name because OCaml
      cannot load two units with the same name, and backtracking can
      cause the same module to be loaded more than once. Snippets can
      still refer to the user name through module aliases of the form
      [module Name = Name_XXX], which are added to the top of each
      scaffold using [module_name_map].
   *)
end

(** {1 Interp state}

    The interp state is the counterpart to the synterp state that keeps
    track of loaded modules. *)

module Interp : sig
  val is_loaded : string -> bool
  (** [is_loaded m] returns [true] if [m] is currently loaded. *)

  val load_module : name:string option -> Compiler.Artifact.t -> unit
  (** [load_module ~name artifact] loads the module with the given name. *)

  val mark_loaded : string -> unit
  (** [mark_loaded name] marks the module as loaded. *)
end
