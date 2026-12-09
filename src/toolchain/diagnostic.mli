(** Parsing of OCaml compiler diagnostics.

    This module turns the text that the OCaml compiler prints on its
    standard error stream into structured values. A diagnostic looks
    like:

    {v
    File "foo.ml", line 3, characters 8-11:
    Error: Unbound value bar
    v}

    where the first line is the header line, and the error message may
    span multiple lines. *)

(** {1 Diagnostics} *)

(** Type of compiler diagnostics. *)
type t =
  { loc : location option;
    (** The location of the diagnostic, as printed by the compiler, or
        [None] for diagnostics that have no header. *)

    severity : severity;
    (** The reported severity of the diagnostic. *)

    message : string;
    (** The text of the diagnostic, without the location header and the
        severity. *)
  }

(** Locations as printed by the OCaml compiler. Lines are 1-based,
    characters are 0-based offsets within their line. *)
and location =
  | File of string
  (** [File "file.ml":] *)

  | Line of { file : string; line : int }
  (** [File "file.ml", line l:] *)

  | Range of
      { file  : string;
        lines : int * int;
        chars : int * int }
  (** [File "file.ml", lines l1-l2, characters c1-c2:] *)

(** The severity of a diagnostic. *)
and severity =
  | Warning of int
  (** A warning, with its number: [Warning n [name]:] *)

  | Error
  (** An error: [Error:] *)

  | Unknown
  (** Anything else, e.g., alerts ([Alert deprecated:]) or messages without a
      recognizable severity. *)

(** {1 Parsing} *)

val parse : In_channel.t -> t list
(** [parse ic] reads [ic] until the end and parses its contents into a list of
    diagnostics, in the order in which they appear.

    Blank lines are ignored. Text that is not preceded by a location
    header is returned as a diagnostic with [Unknown] severity. *)
