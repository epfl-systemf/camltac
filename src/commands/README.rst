Camltac commands
================

This directory implements Camltac's vernacular commands, one module per
command. Each command exposes the same two entry points, ``synterp`` and
``interp``, which correspond to the two phases in which Rocq evaluates a
command.

Synterp and interp
------------------

Rocq evaluates every command in two distinct phases:

- **Syntactic interpretation**, or *synterp*, does just enough to be
  able to parse the rest of the file. For example, it processes
  ``Module`` and ``Import`` so that notations and grammar extensions are
  known to the parser.
- **Interpretation**, or *interp*, performs the actual effect of the
  command.

Usually, interp runs right after synterp, which is what ``rocq c``,
``rocq top``, and ProofGeneral do, but this does not have to be the
case. In particular, VSRocq runs synterp on the whole document before
interpreting any of it.

In Camltac, compilation happens at synterp, while interp loads the
compiled code into the running Rocq process and runs it.

Commands
--------

==========================  ===============  ===============================
Command                     Module           Synterp / Interp
==========================  ===============  ===============================
``Camltac Module``          ``module.ml``    compile and declare / load
``Camltac Run``             ``module.ml``    compile and declare / load
``Camltac Load``            ``module.ml``    compile and declare / load
``Camltac Eval``            ``eval.ml``      compile / load and run
``Camltac Check``           ``check.ml``     infer types / print
==========================  ===============  ===============================

``Module``, ``Run`` and ``Load`` define a module that persists: it is
declared at synterp and replayed from ``.vo`` files according to its
locality. ``Eval`` and ``Check`` are queries which are not recorded in
``.vo`` files.

Attributes
----------

Module commands accept build options through Rocq attributes, parsed by
``camltac_attributes.ml``.
