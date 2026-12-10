# M8-T5x: the check line in every file of the sets that starts Lake or Lean itself, by the census's rule

Reviewer, 2026-10-28, lane T, cores 0,2,4,6. Branch `M8-T5x` from `main` `de44c7e3d` (`Merge M8-T5v`; `Merge M8-T5w`
`01334942e` on its first-parent line). The task is `M8-T5:plan/M8-tasks.md`, "M8-T5x", items 1 to 4 and 6, by decision
"M8-T5b", round 11, items 107 to 115, and `M8-T5:docs/notes/m8-t5b-binding.md`, "The check in every tree (round 11)". Item 5 (the
branch's four files in `wt/M8-T5` and the prover branches' three) is for the reviewer sessions the operator starts after
`Merge M8-T5x`. The lines are `d2311393c`.

**The property.** Every tracked file of `tests/fixtures/review/` that starts Lake or Lean directly, in the forms the census reads
for its kind (item 108), has the check of its root as its first command (item 109 (iii) and (iv)). A Java file has no first line
a check can own, so it starts Lake only through `scripts/lake.sh`. Nothing else of a set changes: the same exit and the same
last line, alone, before and after.

## 1. The listing, by the rule

**The tool.** M8-T5y's session-1 `census_awk` (`2624812bf`, `git show M8-T5y:scripts/lake.sh`, the heredoc), run file by file
from the checkout's root over every tracked regular file of `tests/fixtures/review` (`git ls-files -z`, then `-f`, no link). Its
record-tree scope already names `tests/fixtures/review/` (`rec`, its line 447), so its verdict on a set file is item 109's. The
awk stops at a file's first refusal. It refuses 7 of 3,063 files before the change and **0 after**.

| file | the refusing line (rule) | the first command the awk names | what the file gets |
|---|---|---|---|
| `M0-T4/check.sh` | 25, command position `lake`: `if ( cd "$top/lean" && lake env lean … )` | 13: `top="$(git -C "$here" rev-parse --show-toplevel)"` | line 13 becomes `top="$(cd "$here/../../../.." && pwd)"`. The check line (14, `$top`) was already there and is now the first command. |
| `M1-T6/tools/Driver.java` | 175, literal (a) `"lake"`: `run(List.of("lake", "build"), work, …)` | (a Java file has no check line) | `String root = leanDir.getParent().toString();` and `run(List.of(root + "/scripts/lake.sh", "--root", root, "-C", work.toString(), "build"), work, "", 900)` (176). Its `run.sh` passes `"$root/lean"` as `<lean dir>`, so `root` is the checkout. |
| `M2-T3b/tools/Emit.java` | 226, literal (a) `"lake"`: `run(List.of("lake", "build", "Gen"), dir, …)`, and 250, 500 and 523 past it | (as above) | All four starts go through the script: `List.of(root + "/scripts/lake.sh", "--root", root, "-C", dir.toString(), <the same lake arguments>)` (227, 251, 502, 525), with `String root = lean.getParent().toString();` after each `Path lean = Path.of("lean").toAbsolutePath();`. Its three sets (`M2-T3b`, `M4-T4b`, `M5-T1c`) run it with `cd "$root"`. |
| `M4-F4/tools/emitrun.py` | 79, Python start `'lake'`: `subprocess.run(['lake', 'build', 'Gen'], cwd=pkg, …)` | 1: the module docstring | The Python line at line 2, right after `import json, os, subprocess, sys`, with `E` = `os.path.dirname(os.path.abspath(sys.argv[6]))`, the parent of the `<lean dir>` its `run.sh` passes (`"$root/lean"`). The docstring moves below the line. |
| `M5-T10b/tools/r7battery.sh` | 19, command position `lean`: `"lean fixtures" …`, a word of the `cases=(` array at the start of a line | 5: `inst="$1"; out="$2"; d="$(mktemp -d)"; cd "$d"` | The file had no root variable: it gets an install and an out file. Line 5 is `root="$(cd "$(dirname "$0")/../../../../.." && pwd)"` (its own checkout), line 6 the check line, then the old line 5. |
| `M6-T3a/run.sh` | 89, command position `lean`: `lean = ('  lean=' + e['lean']) …`, a line of a Python heredoc | 48: `tmp="$(mktemp -d)"` | The check line at 48, right after `root=`. |
| `M8-T5t/run.sh` | 32, command position `lake`: a line of an awk program in a heredoc | 21: `n="$(grep -cF "$q" …)"` | The check line at 14, right after `root=`. |

**The admitted line** (item 111). `M8-T5t/tools/real-lake.sh` has no direct start, and the awk admits it before and after. It gets
the shell line at 10, right after `root=`, so the second opinion's `M8-T7-r10` reads a refusal first. No claim rests on that line.

No other file is refused. That includes the files M8-T5w lined and the tools that reach Lake only through the script (item 111).
Of the three hits that are not starts (r7battery's array word, M6-T3a's heredoc, M8-T5t's awk text), each is the shell rule
reading a line as it reads every line. By item 109 each file still gets the line.

`main`'s census (`bash scripts/lake.sh --census`, unchanged scope): `lake: census ok` on the branch.

## 2. What the sets need to keep passing

The `reads` of the sets whose files changed already name what the line and the script read. `M0-T4`, `M1-T6` and `M2-T3b` have
`path lean` and `path scripts/lake.sh`. `M4-T4b` and `M5-T1c` (which run `Emit`) have `path lean/` and `path scripts/lake.sh`.
`M4-F4` and `M8-T5t` have the script, the three configuration files and `BuildConfig`. `M6-T3a` has no `reads`, and
`M5-T10b/run.sh` does not run `r7battery.sh` ("not in run.sh", its header). No declaration changes.
`bash scripts/gate.sh --prove-reads M0-T4 M1-T6 M2-T3b M4-T4b M5-T1c M4-F4 M8-T5t`: exit 0, 172 s. Each set prints
`passes with only what it declares`. So the Java tools' exec of `scripts/lake.sh` works in a copied world too: `cp -pL` keeps its
mode, 100755.

## 3. Every changed set and tool alone, before and after

Each ran one at a time, in the foreground, from the checkout's root. *Before* is this tree at `3e7a98bca`: `main` but for
`STATUS.md`. *After* is `d2311393c`. A tool ran as its header says. `r7battery.sh` ran on
`$PWD/frontend/cli/build/install/achates` with an absolute out file. `real-lake.sh` ran with `.`. `check.sh` ran with no
argument. `emitrun.py` ran through `M4-F4/run.sh --deep`, its only caller.

| set or tool | exit before / after | last line (both) | wall s before / after |
|---|---|---|---|
| `M0-T4` | 0 / 0 | `M0-T4 review fixtures: all ok` | 3.6 / 3.7 |
| `M0-T4/check.sh` | 0 / 0 | `M0-T4 review fixture: oracle-encoding guards pass` | 3.6 / 3.6 |
| `M1-T6` (Driver) | 0 / 0 | `M1-T6 review fixtures: all ok` | 14.9 / 14.9 |
| `M2-T3b` (Emit) | 0 / 0 | `M2-T3b review fixtures: all ok` | 42.1 / 13.8 (the first run built `lean/` cold) |
| `M4-T4b` (Emit) | 0 / 0 | `M4-T4b review: all checks pass` | 20.1 / 20.4 |
| `M5-T1c` (Emit) | 0 / 0 | `M5-T1c review fixtures: all ok` | 11.0 / 10.9 |
| `M4-F4` | 0 / 0 | `M4-F4 review set: all ok` | 4.7 / 4.7 |
| `M4-F4 --deep` (emitrun.py) | 1 / 1 | `M4-F4 review set: 1 FAIL` | 378.7 / 377.3 |
| `M5-T10b` | 0 / 0 | `M5-T10b review fixtures: all ok` | 52.0 / 52.1 |
| `M5-T10b/tools/r7battery.sh` | 0 / 0 | (no output; its out file: 3,839 lines, equal but for the `mktemp` name) | 17.3 / 17.4 |
| `M6-T3a` | 0 / 0 | `M6-T3a review probes: ok (end)` | 7.8 / 7.6 |
| `M8-T5t` | 0 / 0 | `review/M8-T5t: all ok` | 2.1 / 2.0 |
| `M8-T5t/tools/real-lake.sh` | 1 / 1 | `F5.utf8.build with the real lake: the planted lakefile.lean did not run; AssertionError: Lake route requires printable ASCII …` | 3.0 / 3.3 |

Beyond the last line, every log is equal line for line once `/tmp` names and seconds are masked. In `real-lake.sh` only Lake's
millisecond timings differ. `real-lake.sh` exits 1 on `main` by its header: the planted configuration ran in none of its runs.
The `--deep` logs are equal as a multiset of lines. The 55 `FAIL` rows come in another order, and the `mutation-snapshot` hash
differs, since that hash covers `tests/fixtures/review`. Deep 2, the part that runs `emitrun.py`, prints
`ok   the emit probes: 23 lines, as expected/emit-run.tsv` both times. The red is deep 1's (O1). No pair differs.

## 4. The round-9 probe, refused by hand before Lake starts

**The plant** (`build/rvt5x/probe/plant`): `git archive d2311393c | tar -x`, so no `lean/.lake`; `git init`, with nothing
tracked; `lean/lakefile.lean` holds `#check M8_T5X_R11_LAKEFILE_READ`. **The stand-ins** `build/rvt5x/probe/bin/{lake,lean}` come
first on `PATH`; each appends `<name> <arguments>` to a marker file and exits 0. **The control** is the same copy without the
plant, with the real Lake. `bash scripts/lake.sh --root <plant> --check` exits 1; on the control it exits 0. The driver is
`build/rvt5x/probe.sh <tree> <stand-ins>`, not committed.

On the plant, with the stand-ins:

| case | exit | stderr's last line | starts of a stand-in |
|---|---|---|---|
| `M6-T3a/run.sh <plant>` (a newly lined run.sh) | 1 | `lake: REFUSED, lean/lakefile.lean exists (a file, a directory or a link, a dangling one too): Lake would read it before lean/lakefile.toml` | 0 |
| `env -C <plant> bash tests/fixtures/review/M6-T3a/run.sh .` (the plant's own copy) | 1 | the same | 0 |
| `M8-T5t/run.sh <plant>`; the plant's own copy | 1; 1 | the same | 0; 0 |
| `M8-T5t/tools/real-lake.sh <plant>` (a newly lined tool) | 1 | the same | 0 |
| `<plant>/…/M5-T10b/tools/r7battery.sh <install> <out>` (root from its own path) | 1 | the same | 0 |
| `<plant>/…/M0-T4/check.sh` (root by `cd` and `pwd`) | 1 | the same | 0 |
| `M4-F4/run.sh --deep <plant>` (emitrun.py by its set); `M4-F4/run.sh <plant>` | 1; 1 | the same | 0; 0 |
| `emitrun.py <work> x x x x <plant>/lean x control` (by itself, the plant's `lean/` as `<lean dir>`) | 1 | the same | 0 |
| `M1-T6/run.sh <plant>` (Driver.java's set) | 1 | the same | 0 |
| `Driver cases/good <plant>/lean <work>` (by itself) | 1 | (stdout: `FAIL good: lake build of the generated package: exit 1`) | 0 |
| `env -C <plant> java … Emit java fuel <out> M2-T3b/P.java` (by itself) | 1 | (stdout: `FAIL P.java [fuel]: lake build failed (exit 1, 0.0 s):`) | 0 |

**The reference.** `main`'s `Driver.java` and `Emit.java` (`git show main:…`), compiled the same way and run the same way on the
plant, each start the stand-in once (`lake build`). With the real Lake that start would read the planted `lakefile.lean` through
the package's `require` path. The branch's two tools start nothing.

**The controls**, on the unplanted copy with the real Lake (`build/rvt5x/probe/control.tsv`):

| case | exit | last line | wall s |
|---|---|---|---|
| `M6-T3a/run.sh <control>`; its own copy | 0; 0 | `M6-T3a review probes: ok (end)` | 48.5 (the copy's first CLI build); 7.2 |
| `M8-T5t/run.sh <control>`; its own copy | 0; 0 | `review/M8-T5t: all ok` | 2.1; 2.1 |
| `M8-T5t/tools/real-lake.sh <control>` | 1 | item 3's F5 line | 3.3 |
| the copy's `r7battery.sh` | 0 | (none; its out file equal to item 3's but for the `mktemp` name) | 17.4 |
| the copy's `M0-T4/check.sh` | 0 | `M0-T4 review fixture: oracle-encoding guards pass` | 3.7 |
| `M4-F4/run.sh <control>` | 0 | `M4-F4 review set: all ok` | 4.7 |
| `M4-F4/run.sh --deep <control>` | 1 | `M4-F4 review set: 2 FAIL`. Deep 2 (emitrun.py, the real Lake on the copy's `lean/`): `ok   the emit probes: 23 lines, as expected/emit-run.tsv`. Deep 1 needs a commit, which the copy lacks (a `git init`, nothing committed): `RunCatalog: snapshot HEAD failed: fatal: Needed a single revision` | 62.6 |
| `emitrun.py … <control>/lean …` with the plant's dummy arguments | 1 | `FileNotFoundError: … 'x.tsv'`: past the line, at its first read | 0.0 |
| `M1-T6/run.sh <control>` | 0 | `M1-T6 review fixtures: all ok` | 16.0 |
| `Driver cases/good <control>/lean <work>` | 0 | `ok   good: protocol, an id twice: exit 2, 0 output lines` (built through the script) | 1.8 |
| `env -C <control> java … Emit java fuel <out> P.java` | 0 | `1 ok, 0 failed (334 rows run, 0 rows the interpreter could not finish)` | 1.7 |

Each control is item 3's exit and last line. The one exception is `--deep`'s deep 1, which needs a commit the copy lacks; it is
recorded here by name and was not skipped. Its deep 2 is item 3's.

## 5. Observations (not findings on this change)

- **O1, `M4-F4 --deep` is red on `main`.** At `3e7a98bca`, before any edit, deep 1's `tools/dumps4.py` reports 54 failures, and
  after the edit the same 54. Three are `own-summary-drop-callee-writes` rows
  `OwnJdkStaticFill#clearViaWrapper(I)V: R STATIC_ARRAY_WRITE -> A w=: not a loss of ALIAS_ARGS (or of UNKNOWN_EXTERNAL)` (ecj,
  javac, kotlinc). The other 51 are `emit-ctor-result-zero-object` rows `the function gen.G00nnData.«new_IIILkotlin/jvm/internal/DefaultConstructorMarker;_V» belongs to no method`
  (`gen/kotlinc/s1/c0000` to `c0004`). The set's gate part is green. This is outside M8-T5x and goes to triage (`STATUS.md`,
  "Failures under triage").
- **O2, a Java tool's refusal shows as a failed build.** On a refused tree, `Driver` prints `lake build of the generated package: exit 1`
  and `Emit` prints `lake build failed (exit 1, …)`. Neither prints the script's `lake: REFUSED, …` line, because each keeps the
  stderr of Lake to itself as before (the entry: "the tool's output and exit as before"). Their sets refuse first, on stderr.
- **O3, the Java and Python tools derive their root from their lean dir.** `Driver` and `emitrun.py` check the parent of their
  `<lean dir>` argument, and `Emit` the parent of `./lean`. Their only callers pass `"$root/lean"` or run in `$root`. A by-hand
  run with a lean dir not named `lean` would check `<parent>/lean`, not the directory Lake reads. Item 110 leaves that reading to
  the reviewer; no caller does it.

**Tried, and it did not break:** the 13 probe cases on the plant; the old and new tools by themselves on the plant; every changed set
in its `reads` world; the census over the branch.

## 6. The gate

`make gate` on lane T (cores 0,2,4,6), once, on `adc55397e`, with `main`'s census (its scope does not read the sets yet): exit 0,
`total ok wall=672.1 budget=600 limit=1800.0 C=2151.1 f=1.04 judged=2056.5 Q=4/1 S=2400.0 (wall over the budget)`. Every step
is ok. `lake preflight`, `lake callers (scripts/lake.sh --census)` and every changed set's review step are ok:

| step | seconds | cpu | judged |
|---|---|---|---|
| `review fixtures: M0-T4` | 5.2 | 5.0 | 5.0 |
| `review fixtures: M1-T6` | 19.5 | 23.0 | 18.3 |
| `review fixtures: M2-T3b` | 40.6 | 25.0 | 22.1 |
| `review fixtures: M4-F4` | 16.6 | 16.8 | (cli loaded) |
| `review fixtures: M4-T4b` | 29.9 | 26.4 | 22.7 |
| `review fixtures: M5-T1c` | 16.0 | 14.9 | 14.9 |
| `review fixtures: M5-T10b` | 52.0 | 22.9 | 22.9 |
| `review fixtures: M6-T3a` | 15.6 | 15.1 | 13.0 |
| `review fixtures: M8-T5t` | 3.2 | 2.4 | 2.4 |

The log is `build/rvt5x/gate.log` (17,265 lines), not committed.

## Commands (to reproduce; the scratch is under `build/rvt5x/`, not committed)

- The awk: `git show M8-T5y:scripts/lake.sh | awk '/^read -r -d .. census_awk <<.AWK.$/{f=1;next} f&&/^AWK$/{exit} f' > census-y.awk`,
  then for each `f` of `git ls-files -z tests/fixtures/review` that is a regular file and no link: `awk -f census-y.awk "$f"`, its
  exit and first line (`listing.sh`).
- The edits: `apply.py`, exact replacements, each asserted to match once.
- The pairs: `pairs.sh <phase> list.tsv`, one `label<TAB>command` per line, in sequence. The deep:
  `bash tests/fixtures/review/M4-F4/run.sh --deep .`, once per phase. The comparison masks `/tmp/…` names and seconds.
- The probe: `probe.sh plant 1` and `probe.sh control 0` on the copies above. The reference compiles `git show main:…` copies of
  `Driver.java` and `Emit.java` beside the same tools.
