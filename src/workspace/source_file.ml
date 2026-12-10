(** OCaml source files. *)

open Filesystem
open Path

(** {1 Source file} *)

type t = Path.t (** Path of the file in the workspace. *)

let path_to_basename file =
  String.split_on_char Filename.dir_sep.[0] file
  |> String.concat "__"

let fresh_source ~file ~n =
  let basename = path_to_basename file in
  file / string_of_int n / Format.sprintf "%s_%d.ml" basename n

let path file = file

let resolve ~workspace source =
  Workspace.resolve (Workspace.sources_dir_name / path source) workspace

let create ~workspace ~file ~n contents =
  let source = fresh_source ~file ~n in
  let file = resolve ~workspace source in
  Filesystem.mkdir ~p:true (Filename.dirname file);
  Filesystem.write ~file contents;
  source

let create_companion ~workspace ~name source contents =
  let companion = Filename.dirname source / name in
  Filesystem.write ~file:(resolve ~workspace companion) contents;
  companion
