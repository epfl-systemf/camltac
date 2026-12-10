(** Recording operations in [.vo] files. *)

(** {1 Encoding}

    Values in [.vo] files must be marshallable and path-independent. *)

(** Type of encoders into [.vo] files. The type ['b] must be
    marshallable and path-independent. *)
type ('a, 'b) encoder =
  { encode : 'a -> 'b;
    decode : 'b -> 'a }

(** {1 Recording} *)

val record :
  stage:Summary.Stage.t ->
  encoder:('a, _) encoder ->
  f:('a -> unit) ->
  subst:((Mod_subst.substitution * 'a) -> 'a) ->
  string ->
  ((Libobject.locality * 'a) -> unit)
(** [record ~stage ~encoder ~f ~subst name] records operation [f] at [stage]
    in the [.vo] file, so that it can be replayed on [Import] or [Require],
    depending on the locality.

    [f] may take any argument as long as it has a proper representation
    in [.vo] files given by [encoder].

    [subst] is used to apply module substitutions (e.g. functor
    applications).
 *)
