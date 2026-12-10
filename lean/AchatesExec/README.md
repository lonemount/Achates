# AchatesExec modules

Modules of the trusted runtime go here (trusted builder, M1-T3 and later). They are definitions only, over Lean core, and are imported by `lean/AchatesExec.lean`. The lakefile glob `AchatesExec.*` builds every module in this directory; this file keeps the directory in git, because `lake build AchatesExec` fails when it is missing.

The keyword rule of `CLAUDE.md` applies to this file too.
