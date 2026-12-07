(** Scaffolding snippets. *)

(** {1 Scaffolding} *)

type kind =
  | Expression
  | Module of { name: string option }
  | Unit_tactic
  | Value_tactic of { typ: string }

(** File name used for segments added by the scaffold. *)
let scaffold_file = "_scaffold_"

(** A line number directive is of the form [# <line> "<source_file>"] used by
    preprocessors to map line numbers in generated code to their original
    positions.

    @see <https://ocaml.org/manual/5.4/lex.html#sss:lex-linedir> *)
let line_number_directive ~line ~file =
  Format.sprintf {|# %d "%s"|} line (String.escaped file)

(** {2 Buffer}

    We use a {!Buffer.t} to build the scaffold incrementally. *)

let new_line scaffold =
  Buffer.add_char scaffold '\n'

let require_new_line scaffold =
  let length = Buffer.length scaffold in
  if length > 0 && Buffer.nth scaffold (length - 1) <> '\n' then
    new_line scaffold

let line_count scaffold =
  1 + (Buffer.to_seq scaffold
       |> Seq.filter (fun c -> Char.equal c '\n')
       |> Seq.length)

let add_line_number_directive ~line ~file scaffold =
  require_new_line scaffold;
  Buffer.add_string scaffold (line_number_directive ~line ~file);
  new_line scaffold

let add_nonempty_segment ~segment scaffold =
  require_new_line scaffold;
  let line = line_count scaffold in
  add_line_number_directive ~line ~file:scaffold_file scaffold;
  Buffer.add_string scaffold segment

let add_segment ~segment scaffold =
  let segment = String.trim segment in
  if segment <> "" then add_nonempty_segment ~segment scaffold

let indent ~n scaffold =
  for _ = 1 to n do Buffer.add_char scaffold ' ' done

let add_contents snippet scaffold =
  let loc = Snippet.loc snippet in
  let file = Snippet.file snippet in
  let contents = Snippet.contents snippet in
  add_line_number_directive ~line:loc.line_nb ~file scaffold;
  (* Indent the first line to obtain correct column numbers. *)
  indent ~n:(loc.bp - loc.bol_pos) scaffold;
  Buffer.add_string scaffold contents

let module_aliases_format : _ format =
  {|
open struct
  [%@%@%@ocaml.warning "-60"]
  %s
end
|}

let module_aliases aliases =
  match aliases with
  | [] -> "open (struct end)"
  | aliases ->
     List.map (fun (name, mangled) -> Format.sprintf "module %s = %s" name mangled) aliases
     |> String.concat "\n  "
     |> Format.sprintf module_aliases_format

let build_scaffold ~aliases ~header ~footer snippet =
  let scaffold = Buffer.create (String.length (Snippet.contents snippet)) in
  add_segment ~segment:header scaffold;
  add_contents snippet scaffold;
  add_segment ~segment:footer scaffold;
  Buffer.contents scaffold

(** {2 Scaffolds} *)

(** An unlikely name, so that it cannot be confused with regular user code. *)
let single_value_name = "__x"

let expression_scaffold ~aliases =
  Format.sprintf {|
let %s = begin
  let %s in begin
    |} single_value_name aliases, {|
  end
end|}

let named_module_scaffold ~aliases name =
  Format.sprintf {|
open struct
  module Make () = struct
    %s
    ;;
    |} aliases, Format.sprintf {|
  end
end

let () = Runtime.Output.register_module %S
  (fun () -> let module _ = Make () in ())

include Make ()|} name

let anon_module_scaffold ~aliases =
  aliases ^ ";;", {||}

let unit_tactic_scaffold ~aliases =
  Format.sprintf {|
let t : unit tactic = begin
  let %s in begin
    |} aliases, {|
  end
end in Runtime.Output.set_tactic t|}

let value_tactic_scaffold ~aliases typ =
  Format.sprintf {|
let () = Runtime.Output.set_tactic begin
  let* x = begin
    let %s in begin
      |} aliases, Format.sprintf {|
    end
  end in
  let* env = Tactic.env in
  let* sigma = Tactic.sigma in
  let open Api.Printers.Env_printers(struct
    let env = env
    let sigma = sigma
  end) in
  let open struct type t = %s [%@%@deriving show] end in
  return (Pp.(str "- : " ++ str %S ++ spc ()
           ++ str "=" ++ spc () ++ str (show x)))
end
|} typ typ

let make kind ~aliases snippet =
  let aliases = module_aliases aliases in
  let header, footer =
    match kind with
    | Expression                  -> expression_scaffold ~aliases
    | Module { name = Some name } -> named_module_scaffold ~aliases name
    | Module { name = None }      -> anon_module_scaffold ~aliases
    | Unit_tactic                 -> unit_tactic_scaffold ~aliases
    | Value_tactic { typ }        -> value_tactic_scaffold ~aliases typ
  in
  build_scaffold ~aliases ~header ~footer snippet
