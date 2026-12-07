  $ rocq_c Eval.v
  - : string = "Hello"
  - : int = 42
  - : bool = true
  - : unit = ()
  - : int list = [1; 2; 3]
  - : string array = [|"a"; "b"|]
  - : (int * string * bool) = (1, "a", false)
  - : (int option * int option) = ((Some 1), None)
  - : (int, string) result = (Ok 1)
  - : [ `A of int | `B ] = `A (1)
  - : constr = (1 + 1)
  - : constr = ?x
  - : constr = (forall x : nat, x = S x)
  - : expr = x
  - : preterm = (1 + 1)
  - : (expr * preterm list) = (1, [2])
  - : (constr option * constr array) = ((Some 3), [|(S ?n)|])
  - : (constr * preterm) = (4, 5)
  - : (int * string * bool array option list * (float * char * (unit * int)))
    list
  = [(1, "a long string", [(Some [|true; false|])], (3.5, 'c', ((), 2)))]
