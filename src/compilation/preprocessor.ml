(** Preprocessors. *)

open Camltac_workspace
open Camltac_toolchain
open Filesystem.Path

(** {1 Preprocessors} *)

type t =
  | Identity
  | Ppx_rocq
  | Custom_driver of Build_file.t

let resolve = function
  | Identity           -> None
  | Ppx_rocq           -> Some "ppx_rocq" (* TODO: Avoid PATH *)
  | Custom_driver file -> Some (Filename.quote (Build_file.resolve file))

(** {1 Combined preprocessors}

    When more than one preprocessor is involved, we combine them in a
    single executable called a {e custom driver}, so that the AST is
    traversed only once. The cost of compiling this driver is amortized
    over the number of snippets that use the same preprocessors.

    This follows what Dune calls the "fast pipeline" mode:
    {:https://dune.readthedocs.io/en/stable/explanation/preprocessing.html}.
 *)

module Custom_driver = struct
  let contents =
    {|let () = Ppxlib.Driver.standalone ()|}

  let build ~workspace ~file ~ppxs =
    (* TODO: Build drivers per project instead of per file. *)
    let hash = Digest.to_hex (Digest.string (String.concat "," ppxs)) in
    let driver = Build_file.generate ~workspace ~file:(".ppx" / file / "ppx__" ^ hash ^ ".ml") contents in
    (* We compile in bytecode mode since it links much faster than native. *)
    let result, diagnostics = Ocamlfind.ocamlc
      ~backend:`Bytecode
      ~packages:(["ppxlib"; "ppx_rocq"] @ ppxs)
      ~extra_args:["-predicates"; "ppx_driver"]
      Ocamlfind.(Executable { linkpkg = true; linkall = true })
      (Build_file.resolve driver)
    in
    ignore diagnostics; (* We can't report them correctly. *)
    match result with
    | Ok out -> Ok (Build_file.unsafe_of_path ~workspace
                      (Filesystem.Path.relativize_if_under ~dir:(Workspace.root workspace) out))
    | Error _ as e -> e
end

(** {2 Caching}

    Since custom drivers only depend on the ppx list, we cache them so
    that they're built only once per process. This is important for
    [Camltac Eval], since it uses a custom driver that includes
    [ppx_rocq] and [ppx_deriving.show].  *)

module Ppx_list = struct
  type t = string list
  let equal = List.equal String.equal
  let hash = Hashtbl.hash
end

module Cache = Hashtbl.Make(Ppx_list)

let cache = Cache.create 4

let memoize ~key f =
  match Cache.find_opt cache key with
  | Some driver -> Ok (Custom_driver driver)
  | None        ->
     match f key with
     | Ok driver -> Cache.add cache key driver; Ok (Custom_driver driver)
     | Error err -> Error err

let combine ~workspace ~file ~ppxs =
  let key = List.sort_uniq String.compare ppxs in
  memoize ~key (fun ppxs -> Custom_driver.build ~workspace ~file ~ppxs)

(** {1 Preprocessing heuristic}

    Preprocessing can be skipped if the source file does not include
    either the [%] character, or the {v [@ v} character sequence. *)

(* OCaml attributes are false positives introduced by the scaffold itself. *)
let ocaml_attribute = "[@@@ocaml"

let is_ocaml_attribute s i =
  match String.sub s i (String.length ocaml_attribute) with
  | s when String.equal s ocaml_attribute -> true
  | _ | exception Invalid_argument _ -> false

let needs_ppx ~source =
  let n = String.length source in
  let rec loop i =
    if i >= n then false
    else
      match source.[i] with
      | '%' -> true
      | '[' when i + 1 < n && source.[i + 1] = '@' ->
         if is_ocaml_attribute source i then loop (i + String.length ocaml_attribute)
         else true
      | _ -> loop (i + 1)
  in
  loop 0

(** {1 Preprocessing} *)

let select ~workspace ~file ~ppxs ~source =
  match ppxs with
  | [] when needs_ppx ~source -> Ok Ppx_rocq
  | []                        -> Ok Identity
  | _                         -> combine ~workspace ~file ~ppxs

(** {1 Compiler options} *)

let pp_flag_format : _ format =
  {|%s -as-pp --use-compiler-pp --cookie ppx_rocq.camltac_mode=true|}

let pp_flag pp =
  match resolve pp with
  | Some path -> Some (Format.sprintf pp_flag_format path)
  | None      -> None
