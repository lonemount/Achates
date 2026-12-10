# M8-T5p: one way to run Lake on a checkout, the tiers' first two steps, the proof-step key by the walk's bytes

Base: `a6a346d63` (`Merge M8-T5q`), checked on the first-parent line. Scope: branch `M8-T5`'s `plan/M8-tasks.md`, `## M8-T5p`; decision "M8-T5b", round 8,
items 73, 74, 76, 82 and 83 (the second opinion's F1 and F2; the reviewer's F22, O1 and O2); `docs/notes/m8-t5b-binding.md`, "The routes and the key (round 8)";
`docs/promise/proof-templates.md` sections 1 and 5, both on branch `M8-T5`. No promise text changes; `ops/` is not edited (the census proves it runs no Lake).

## What changed

- `scripts/lake.sh` (new): `[--root DIR] [-C PKG] <lake arguments>`, `--check`, `--census`, `--self-test`. The check is by `lstat`, in the task's order, one line
  `lake: REFUSED, <reason>` and exit 1 before any other process starts: (a) `lean/lakefile.lean` has no entry of any kind; (b) the three configuration files are
  regular files, no links, byte-equal to their regular-file copies under `lean/AchatesProof/BuildConfig/`; (c) in a git work tree, `git ls-files --full-name --
  lean/.lake` prints nothing. One addition the task does not list: (a0) `lean` itself must be a directory and no link (a link would end the key's walk at the link).
  Then `exec env -C "$PKG" lake "$@"`.
- Routes (the 19 lines): `scripts/gate.sh` (`tree_versions`, `lake_exec`, `lake_all`, `lake_lib`), `scripts/proofs.sh` (step 0 is `lake.sh --check`; steps 1, 5, 6
  and the key's `--version`), `scripts/check-proof-statements.sh` (four calls with `--root "$root"`, two with `--root "$here"`), `scripts/build-generated.sh`
  (`-C "$leandir"`, `-C "$p"`; the self-test's stand-in `lake` answers `env lean --version`), `scripts/bootstrap.sh`.
- `scripts/gate.sh`: `tier_t0` and `tier_gate` begin with `step "lake preflight (scripts/lake.sh --check)"` and `step "lake callers (scripts/lake.sh --census)"`;
  `proofs_tree` is the listing of `lean/` but `lean/.lake` (`find -P`, `%y %p %l`, C locale), the `sha256sum` of every regular file of it, each path outside `lean/`
  (`PROOFS_PATHS` and the goldens the models name, plus `scripts/lake.sh`) by bytes, `absent <path>` or `kind <y> <path>`, then the install key and the versions;
  `MEMO_FILES` and git are not read. `scripts/gate-costs.tsv` gains no row: `step` is a foreground step, which `step_cost` (it orders the pool) never reads.
- `scripts/proof-suite.sh` line 17 (item 6) and `docs/proof-regression.md` ("The commands", the order of `make proofs`, the tiers' first steps, the key).

## The census

Scope: the tracked files of `Makefile`, `scripts/`, `ops/` and `bin/`. A file of another language (`.lean`, `.java`, `.gradle`, `.tsv`, `.json`, `.md`, `.txt`,
`.toml`, `.xml`, `.properties`) has no command position, so a line of it is refused only for the quoted word `"lake"` or `"lean"` (an argument vector); no such line
exists. Every other file is read as shell, line by line: a comment line is dropped, a three-backquote markdown fence is dropped, a `case` pattern list is turned into
a separator, and the rest is cut into pieces by a small lexer that knows single quotes, double quotes and `$(…)` inside them (a first version cut at every `|`, and read
`sed "s|$LEAN_DIR|<lean>|g"` as a command `$LEAN_DIR`; the lexer is the repair). The first word of each piece is read past `NAME=value`, `if`/`then`/`do`/…, `exec`,
`env` (with `-C <dir>`, `-u <name>`), `nice`, `nohup`, `time`, `setsid`, `sudo`, `xargs`, `timeout <n>`, `flock <file>`, `command` (but `command -v` asks and does not
run), and `bash -c 'SCRIPT'` re-reads the script. The word is `lake`/`lean`, quoted or with a path, or a variable named `lake`, `lean`, `lake_*`, `lean_*`. The one
allowed entry is `scripts/gate-probe.sh`'s `"$lean"`, only while the file holds `readonly lean=/cache/elan/toolchains/…/bin/lean`.

Before (the same program, all hits, over `git archive a6a346d63 Makefile scripts ops bin`; `build/m8-t5p/census-main-before.txt`): 19 lines, exactly the note's table
and no more: `bootstrap.sh` 69; `build-generated.sh` 47 (two commands), 66, 81, 186; `check-proof-statements.sh` 169, 171, 190, 193, 257, 260; `gate.sh` 199, 664, 772,
1743; `proofs.sh` 68, 80, 88, 95. The measurement missed none. `scripts/gate-probe.sh:24` is the allowed entry. After: `scripts/lake.sh --census` exit 0.
`lean/Spikes/` is outside the scope (no tier, script or `ops/` file runs a spike).

## Tools string and versions key: byte-equal to `main`'s

On this checkout (Lake 5.0.0-src+5045d00, Lean 4.34.1): the old `{ env -C "$leandir" lake --version; env -C "$leandir" lean --version; uname -sm; } 2>&1` and the new
`{ lake.sh -C "$leandir" --version; lake.sh -C "$leandir" env lean --version; uname -sm; } 2>&1` print the same three lines (sha256 of the string with a newline,
`1f1d386bfaf3ad0cd8d7f1f01cb8f796e40facd660871cab748f92e09df9e5c0`), so no generated package's key moves. The old `tree_versions` string and
`tree_versions` with `lake.sh --root "$1" --version` are equal (286 bytes; sha256 with a newline `947a76ff5dc344db01413671b0190a6e6e1b055c7bf301c20e703d09e8945901`),
so `MEMO_VERSIONS` and no memo key move.

## Runs

Self-tests (exit 0 each): `scripts/lake.sh --self-test` 109 checks, 2.2 s (the plants: a `lakefile.lean`, a dangling link, a directory, `lean` a link; each of the three
files with a byte appended, removed, a link to its copy; each copy removed, changed, a link; a scratch repository with a tracked `lean/.lake/x` and a tracked link
`lean/.lake`; an untracked `lean/.lake` admitted; each refused with one line and the stand-in `lake` never started; the admitted plant calls the stand-in once with
`build AchatesExec`, in `lean/`; `-C`, `--root`, `--version`, the exit status; the census on the tree, on a plant with one more `lake build` line, with `lake` in a
comment only, 35 command forms and 29 non-command forms, the allowed entry and its three refusals); `scripts/proof-suite.sh --self-test` 1.4 s; `scripts/audit-axioms.sh
--self-test` 0.3 s; `scripts/build-generated.sh --self-test` 31 checks, 1.7 s; `scripts/check-proof-statements.sh --self-test` 40 s; `scripts/gate.sh --self-test` 536
checks, 163 s (the new ones: the key's plant with an ignored `Hidden.lean`, `NoWitness.lean` in its place, an untracked file under `lean/AchatesProof/`, a byte in
`BuildConfig/lakefile.toml`, `lean/.lake` not moving it; the two lines and their place in `tier_t0`/`tier_gate`; the order through the tier functions on a plant with and
without the second opinion's `lean/lakefile.lean`; the nine step-0 refusals take the script's lines).

`docs/notes/m8-t5p/acceptance.sh` (items 7 and 8; writes only under `build/m8-t5p/`; the probes perform no file or process IO): the snapshot of
`docs/notes/m8-t5m/snapshot.sh` (M8-T3a `9d034924e`, M8-T3b `132a3b71e`, M8-T3c `c8f261e6e`; the doc of M8-T5) `make proofs` exit 0 in 19.0 s: step 0 the script's
line, `scan_sources: 39 files admitted`, `check-proof-statements: ok (12 statements, 12 witnesses, 4 templates in the doc)`, `audit-axioms: ok` (2894 declarations),
`proofs: ok`. With the second opinion's `lean/lakefile.lean` added to a copy without `lean/.lake`: `make proofs` exit 2 (make's status for proofs.sh's 1), 0.0 s,
`lake: REFUSED, lean/lakefile.lean exists (a file, a directory or a link, a dangling one too): Lake would read it before lean/lakefile.toml`, no `== 1.` line, no
`lean/.lake`, the marker `M8_T7_R7_CONFIG_EXECUTED` nowhere. F22: `A.B.lean`, `my-file.lean`, `Sub/.hidden.lean` each refused at the `suite=` line (`proof-suite: …
is no module name: a component is letters, digits and underscores, first not a digit`, then `proofs: FAIL: the suite is refused …`), no step line. Review sets against
this branch, all exit 0: `M8-T5n` 30.5 s, `M8-T5l` 1.7 s, `M8-T1b` 6.0 s, `M8-T5i` 2.4 s, `M8-T5j` 3.5 s, `M8-T5e` 5.4 s; from branch `M8-T5` (copied under `build/`, not on
`main`): `M8-T7-r7/run.sh` exit 0 (`F1 configuration refused before the first gate build`, `F2 ignored module contents change the proof key`), `M8-T7-r6/run.sh`
exit 0 (`ok (the linked directory invalidates the proof key)`, `ok (the linked source is refused before the suite build)`), `M8-T7-r6/key.sh` exit 0. `make t0`
on the branch: exit 0, 6.2 s; its first two rows `lake preflight (scripts/lake.sh --check)` 0.0 s and `lake callers (scripts/lake.sh --census)` 0.1 s, both ok.

The cold root Gradle command (decision "M4-S3", item 11) ran first in the foreground: exit 0, 3 m 44 s.
