# Helpers available in every Cram test, loaded by the [cram] stanza.

# Rocq must load Camltac from the Dune build, not from the Opam switch. Setting
# [OCAMLPATH] alone is not enough: [-I] selects the plugin, and [-R] takes
# precedence over an installed copy of the library.
export ROCQPATH="${OCAMLPATH%%:*}/coq/user-contrib"

# Usage: rocq_c [OPTION]... FILE
rocq_c () {
  rocq c -q -I "${OCAMLPATH%%:*}" -R "$ROCQPATH/Camltac" Camltac "$@"
}

# Usage: rocq_repl [OPTION]... < COMMANDS
# Removes the banner, the prompts and blank lines. The exit status does not
# tell whether a command failed.
rocq_repl () {
  rocq repl -q -I "${OCAMLPATH%%:*}" -R "$ROCQPATH/Camltac" Camltac "$@" 2>&1 |
    sed -E -e '/Welcome|Skipping rcfile|Loading ML file/d' \
           -e 's/^((Rocq|Unnamed_thm) < )+//' -e '/^$/d'
}

# Adds the [Require] of Camltac before the commands read from standard input.
with_camltac () {
  echo 'Require Import Camltac.Camltac.'
  cat
}

# Usage: run < COMMANDS
# Compiles the commands as [main.v].
run () {
  with_camltac > main.v
  rocq_c main.v
}

# Usage: repl < COMMANDS
# Runs the commands in [rocq repl], which highlights error locations.
repl () {
  with_camltac | rocq_repl
}
