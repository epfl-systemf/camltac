(** Build directives. *)

open Camltac_compilation
open Camltac_toolchain

(** {1 Build directives} *)

type t =
  { libraries        : string list;
    ppx              : string list;
    compiler_options : string list;
  }

let empty =
  { libraries        = [];
    ppx              = [];
    compiler_options = []
  }

let eval_directives =
  { libraries        = [];
    ppx              = ["ppx_deriving.show"];
    compiler_options = []
  }

let extend_args directives args =
  let open Compilation_args in
  args
  |> add_packages directives.libraries
  |> add_packages (List.concat_map Ocaml_packages.ppx_runtime_deps directives.ppx)
  |> add_extras directives.compiler_options
