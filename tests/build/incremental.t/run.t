Rebuilding after changes.

  $ echo "let value = 1" > lib.ml
  $ build () { for f in Defs Mid Use; do rocq_c -Q . R $f.v || return; done; }
  $ build
  - : int = 10

Without changes.

  $ build
  - : int = 10

A changed OCaml file.

  $ echo "let value = 2" > lib.ml
  $ build
  - : int = 20

After deleting the artifacts.

  $ rm -rf .camltac
  $ build
  - : int = 20

An upstream interface change without rebuilding dependents.

  $ echo "let value = \"three\"" > lib.ml
  $ rocq_c -Q . R Defs.v
  $ rocq_c -Q . R Use.v 2>&1 | grep -c Error
  1
