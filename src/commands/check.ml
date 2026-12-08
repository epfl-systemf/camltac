(** [Camltac Check]: infer the signature of expressions and modules. *)

open Camltac_build
open Camltac_compilation

(** {1 Expressions} *)

module Expression = struct
  type synterp = Interface.t

  let synterp snippet = Build.infer_type snippet
  let interp intf = Feedback.msg_info (Interface.print intf)
end

(** {1 Modules} *)

module Module = struct
  type synterp = Interface.t

  let synterp snippet = Build.infer_interface snippet
  let interp intf = Feedback.msg_info (Interface.print intf)
end
