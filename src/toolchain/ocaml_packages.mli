(** Querying installed OCaml packages.

    This module is a thin layer over [findlib]. It gives access to the
    packages installed in the current environment, as found by
    [ocamlfind list]. *)

(** {1 Package management} *)

val package_exists : string -> (unit, string option) result
(** [package_exists name] is [Ok ()] if [name] is the name of an installed
    package, and [Error suggestion] otherwise. *)

(** {1 Package properties}

    Package properties are read from the [META] files of packages using
    {!Findlib}. *)

val ppx_runtime_deps : string -> string list
(** [ppx_runtime_deps ppx] is the list of packages that must be linked
    in alongside the [ppx] preprocessor for the code it generates to
    run.

    These dependencies are read from the [ppx_runtime_deps] property of
    [ppx], which is where Dune puts them, or, if it is not defined, from
    its [requires] property under the [custom_ppx] predicate. If neither
    is defined, the result is [[]].

    @raise Findlib.No_such_package if [ppx] is not an installed package. *)
