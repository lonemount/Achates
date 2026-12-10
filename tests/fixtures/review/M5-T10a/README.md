# Review set M5-T10a

Reviewer step on M5-T10a, the gate's own bookkeeping (`scripts/gate.sh`, `scripts/review-reads.sh`, `scripts/GateSupervisor.java`;
builder, untrusted; commits `c5d351ae`, `a640915d`, `d53091c5` on base `d6656346`). The task's text is `git show M5-T7d:plan/M5-tasks.md`,
section M5-T10a, and decision "M5-T7d and M5-T10, the redesign". The verdict is `docs/reviews/M5-T10a.md`.

**The property.** Every review key and every message for a wrong declaration is the one `main`'s functions give, byte for byte, in the
gate's tier and in `--prove-reads`; the waits of the pool start no process for each poll; the two accounting rows (`gradle daemons`,
`the gate's own shell`) change no verdict, cap, share or limit.

| File | What it is |
|---|---|
| `run.sh [<root>]` | the three checks and the notes; exit 0 when all pass; about 5 CPU s, 40 s of wall |
| `tools/keys.sh <root> <out> [--main <rev> \| --notes]` | one planted tree (`MEMO_FILES` as `tree_files` prints it, a `gone` line for a deleted file, a line of a path with a backslash as `sha256sum` escapes it), a planted `STATUS.md` (milestone, "Waiting fixtures" with an entry in an HTML comment, "Done this milestone"), fixed versions; 97 declarations as sets `K00` to `K96`, two undeclared sets `U00` and `U01`; for each: `reads_parse`'s entries, diagnostics and status, and `review_tree`'s key, read as `review_begin` reads them (`reads_prepare`, then `reads_parse` in a command substitution, then `review_tree`) and as `--prove-reads` does; the two readings must agree. With `--main <rev>` the same on `<rev>`'s `scripts/gate.sh` (its `cd` and its sourcing of the checkout's `review-reads.sh` dropped) and `scripts/review-reads.sh`: how `expected/keys.txt` was made. On the checkout's functions it also counts the work in the tier's mode: one `_reads_parse` per set, one `tree_paths` from `reads_index`, one `_install_key` |
| `expected/keys.txt` | the record of `main`'s functions at `d6656346` (779 lines): entries, errors, status and key per set. Regenerate with `tools/keys.sh . <out> --main <rev>` when a key is meant to change, and say so in the review |
| `tools/polls.sh <root> <out>` | three tiers in the calling shell, each with a background `sleep T`: `bg_end` of it, `bg_begin` of a second step at `BG_MAX=1` while it runs, `q_run` of the two at `BG_MAX=1`; xtrace around the wait with `PS4` carrying `$BASHPID`. The forks of a wait: the distinct pids of the trace that are not the tier shell's (a subshell, a command substitution), plus the tier shell's commands whose first word is a program (`type -t` says `file`, or a path). `main`'s waits (`sleep 0.2`, `$(bg_running)`) add about five forks a second; the change's (`read -t 0.2` on a FIFO, `bg_running` in the shell) add none: forks(T=3) must equal forks(T=1), and the T=3 trace must be the longer (the wait polled). Traces go to `<out>` |
| `tools/rows.sh <root> <out>` | `accounting_rows` alone (C 0.5 s, rows 0.125 s, daemons 0.075 s: the shell's row is 0.3, so the residual is from the unrounded readings; `available` 0 gives `-`; a missing, empty, non-numeric, negative or oversized reading gives `-` or a row and no error, and leaves `VERDICT`, `FAILED`, `OVER`), then whole tiers run in the calling shell as a supervised tier (`SPAN_ACTIVE`, with `processes_end`, `usage_us` and `probe_reading` replaced, no probe log, Q 1/1): C 1.5 s under a budget of 2 is `ok` with no reading, a reading of 0, of 0.2 s and of 10^6 s; C 2.5 s is `over budget` with no reading, 0 and a reading equal to C; no budget is `ok`. Then the text: `budget_verdict`, `step_window_us` and `cap_judged_ms` name neither `ROW_CPU_US` nor the daemon file, and `run_tier` calls `budget_verdict` before `accounting_rows`. Tables go to `<out>` |
| `expected/notes.txt` | N1's two lines on the change (pinned: the refusal is the sound reading) |

**What the planted declarations cover** (`tools/keys.sh`, `decls`): empty, comment-only and blank files; `path` of a file, a directory, with
one and two trailing slashes, of a subdirectory, of a prefix of a directory's name (`doc`, `do`, `docs/a`), of a sibling (`docs2`), of a
gone file and a gone directory, of `PLAN.md` and `STATUS.md`, of another set's directory and of `tests/fixtures/review`, of a path with a
space (two words), a double quote, a `#`; selectors with `\/`, `\057`, `\q`, `\\`, a trailing backslash, `\000`, `\n` (mawk's `-v` decodes
them: the change keeps that reading through `reads_query`), the escaped-backslash line, a CR at the end, each refused form (`/docs`, `../x`,
`docs/../a`, `docs/..`, `.`, `..`, `./docs`, `docs/*`, `*`), no path, two words, a path of nothing; `fixture` of a Java and a Kotlin
fixture, a gone fixture, a directory, a file outside `tests/fixtures/`, a missing file, no path, two paths, `tests/fixtures/`; `output`
with a golden that is a prefix (`Arith.ir.json`, `Arith.other.json`, not `Arithmetic.ir.json`), a file (`ecj`), a directory (`lean`), a stem
with dots (`a.b/C.v2`), `kotlinc`, no golden (`assembler`, `manifest ecj`), a gone fixture with a gone golden, a Kotlin source under
`tests/fixtures/kotlin`, a missing fixture, a `.kt` with no golden, a bad kind, a bad compiler, a file outside `tests/fixtures/`, too few
and too many words; `cli` with and without a final newline, `cli x`; `status milestone`, `status waiting`, `status`, `status bad`,
`status milestone x`; an unknown word, `Path`, two spaces, a tab; files with several lines: every kind at once, duplicates, leading blanks
and comments, five errors in order, two `output` lines of one fixture, both `status` forms in either order with `cli` twice, nested
selections. The undeclared sets: one whose `run.sh` names nothing, one that names `docs/notes` and `K07`.

**Notes** (shapes where `main`'s functions and the change differ; neither occurs on a checkout):
- **N1, a selector awk reads as a number.** `main`'s `reads_has_path` compares the selector with each path in mawk, and mawk compares two
  strings that look like numbers as numbers: on a tree with a top-level file `1000`, `path 1e3` is accepted by `main` (and `path 10` with a
  file `10.0`), the change refuses both ("names no file of the checkout"). A top-level file whose name is a number, and a declaration that
  names it by another spelling, is the only way to it; the refusal is the sound reading and is pinned in `expected/notes.txt`.
- **N2, a file whose name begins or ends with a tab.** The change's path table reads `tree_paths` with `IFS=$'\t'`, which strips a leading or
  trailing tab from a path: with a file `tab<TAB>` in the checkout, `path tab` is refused by `main` and accepted by the change (its key then
  selects nothing for it, since `tree_pick` compares whole names). `run.sh` prints the change's two lines and pins nothing: no checkout has
  such a name, and a pin of `main`'s refusal would fail the change over a shape it cannot meet.
- **N3, `install_key` after a tier in one shell.** `INSTALL_KEY` is reset at a tier's start and kept after its end, so an `install_key` called
  later in the same shell with another `MEMO_FILES` prints the tier's key. No path of `scripts/gate.sh` does that (the self-test's `ik`
  runs in a subshell of its own, and each `make` target is one tier in one shell); recorded for the next change that would.

## Since M5-cpubudget-f1 (its reviewer step, 2026-10-10)

M5-cpubudget-f1 moves the table to `scripts/GateSupervisor.java`: `run_tier` records each row in `$CONTROL/records` and, with no
supervisor, prints the table through the supervisor's renderer (`render_records`). Two consequences for this set, both repaired here
with no check changed:
- `tools/rows.sh` runs nine tiers on one `CONTROL`, so each table carried every earlier tier's rows (the last one 17 `gradle daemons`
  rows), and a check that greps a row could pass on an earlier tier's. `run` now empties the records before each tier, as the
  supervisor's control directory of each tier starts empty: each table has its own two rows again.
- the renderer is a file the set reads: `reads` names `scripts/GateSupervisor.java` (without it, `--prove-reads` runs the set in a copy
  where no table comes). `tools/rows.sh` and `tools/polls.sh` compile it once (`TABLE_CLASSES`, as the gate's self-test does) instead
  of launching it from source at each of fifteen tiers: 25.2 CPU s alone at host load 21 to 37, against 50.0 in the builder's gate.
