Non-local snippets that change Rocq's state run again on [Import]. This is the
limitation described in the documentation of [Camltac Run].

A [Summary.ref] cannot be created twice.

  $ run <<'END'
  > Module M.
  > #[export] Camltac Run ocaml:{{ let _ = Summary.ref ~name:"test-value" 0 }}.
  > End M.
  > Import M.
  > END
  File "./main.v", line 5, characters 0-9:
  Error:
  Anomaly
  "in Summary.declare_summary: Colliding summary names: test-value-SUMMARY vs. test-value-SUMMARY."
  Please report at http://rocq-prover.org/bugs/.
  
  [129]
