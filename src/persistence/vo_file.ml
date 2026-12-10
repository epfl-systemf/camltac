(** Recording operations in [.vo] files. *)

type ('a, 'b) encoder =
  { encode : 'a -> 'b;
    decode : 'b -> 'a }

(** The replay object simply replays [f] on [Require], [Import], and
    section ends. It should not do anything on the initial cache, since
    [f] was already performed. *)
let replay_obj ~stage ~f ~subst name =
  let open Libobject in
  {
    object_name        = name;
    object_stage       = stage;
    cache_function     = (fun _ -> ()); (* [f] was already performed. *)
    load_function      = (fun _ (locality, x) -> if locality = SuperGlobal then f x);
    open_function      = (fun filter n (locality, x) -> if in_filter ~cat:None filter && n = 1 && locality = Export then f x);
    classify_function  = (fun (locality, _) -> if locality = Local then Dispose else Substitute);
    subst_function     = (fun (s, (locality, x)) -> (locality, subst (s, x)));
    discharge_function = (fun (locality, x) -> if locality = Local then None else Some (locality, x));
    rebuild_function   = (fun (locality, x) -> if locality <> Local then f x; (locality, x)); (* Replay on section end. *)
  }

let record ~stage ~encoder ~f ~subst name =
  let obj = Libobject.declare_object
    (replay_obj
       ~stage
       ~f:(fun x -> f (encoder.decode x))
       ~subst:(fun (s, x) -> encoder.encode (subst (s, encoder.decode x)))
       name)
  in
  fun (locality, x) ->
    let x' = encoder.encode x in
    Lib.add_leaf (obj (locality, x'))
