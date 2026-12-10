(** Build files. *)

open Filesystem
open Filesystem.Path

(** {1 Build files} *)

type t =
  { workspace: Workspace.t;   (** Workspace that includes the build file. *)
    path: Path.t (** Path relative to the workspace root. *)
  }

let unsafe_of_path ~workspace path =
  { workspace; path }

let workspace { workspace } = workspace
let path { path } = path

(** {2 Creating build files} *)

open Filesystem

let build_dir source =
  Workspace.build_dir_name / Filename.dirname (Source_file.path source)

let build_filename ~fresh source =
  fresh (Source_file.path source |> Filename.basename)

let copy_source ~workspace ~fresh (source: Source_file.t) =
  let dir = build_dir source in
  let absolute_dir = Workspace.resolve dir workspace in
  Filesystem.mkdir ~p:true absolute_dir;
  let filename = build_filename ~fresh source in
  Filesystem.write
    ~file:(absolute_dir / filename)
    (Filesystem.read (Source_file.resolve ~workspace source));
  { workspace; path = dir / filename }

let generate ~workspace ~file contents =
  let file = Workspace.build_dir_name / file in
  let absolute_file = Workspace.resolve file workspace in
  Filesystem.mkdir ~p:true (Filename.dirname absolute_file);
  Filesystem.write ~file:absolute_file contents;
  { workspace; path = file }

let with_extension ext file =
  { file with path = Filename.remove_extension file.path ^ ext }

(** {2 Path resolution} *)

let resolve (file: t) =
  Workspace.resolve file.path file.workspace
