# M8-T5x on branch M8-T5: item 5, first part (the four `M8-T7-r*` files)

Reviewer, 2026-10-28, lane L1 (cores 8 and 10), nothing timed, no gate. Branch `M8-T5` at `8c244efab`, a clean tree. `main` has
`Merge M8-T5x` (`1179d5ad8`), and the line by kind is the one in `main`'s merged sets and in `docs/reviews/M8-T5x/record.md` on `main`
(`git show main:docs/reviews/M8-T5x/record.md`). Only the four files of item 5 change. `M8-T7-r10` is the second opinion's and is not
touched.

## The listing, by the rule

The tool is M8-T5y's `census_awk` (`git show M8-T5y:scripts/lake.sh`, the heredoc; the same text as `2624812bf`), run file by file
from the checkout's root.

| file | refused before (rule; the first command the awk names) | the line after |
|---|---|---|
| `M8-T7-r2/reproduce.py` | 35, Python start `"lean"` (the `git archive` path list; its `lake` starts are 47, 75, 98, 99); first command 2, the docstring | Python, line 10, after the imports. `E` = `Path(__file__).resolve().parents[4]`: the file takes no repo argument, so `E` is its own `ROOT` (`HERE.parents[3]`), resolved. |
| `M8-T7-r3/reproduce.py` | 53, Python start `'lake'`; first command 2, the docstring | Python, line 9, after the imports. `E` = `(Path(sys.argv[1]).resolve() if len(sys.argv) > 1 else Path(__file__).resolve().parents[4])`, the file's `repo` expression unchanged and in parentheses. |
| `M8-T7-r6/run.sh` | 30, command position `lake` (`env -C "$work/lean" lake build`); first command 10 (`bash "$fixtures/key.sh"`) | Shell, line 6, right after `root=`. |
| `M8-T7-r8/run.sh` | 26, command position `lake` (the stand-in function `lake()` in a `bash -c`); first command 6 (`mkdir -p "$root/build"`) | Shell, line 6, right after `root=`. |

After the change, the awk admits all four (`CHECKED 1`: the check line armed each file). The Python line needs `os` and `sys`, so
`import os` is added to both files and `import sys` to r2, among their imports. Beyond the line, each docstring moves below it (the
awk allows only blank lines, comments and imports before the line). Nothing else changes. None of the four sets has a `reads` file,
so no declaration is needed: they keep `review_tree`'s key, and that key holds the script.

`bash scripts/lake.sh --census`, the branch's census (`eb2102b91`'s scope): `lake: census ok`, before and after.

## Each run alone, before and after

Each set ran alone with `taskset -c 8,10` from the checkout's root. r6 and r8 ran as `bash <set>/run.sh .`, r3 as its header says,
and r2 as its README says with `--snapshot build/rvt5x5/r2-<phase>`, a fresh snapshot each time so both runs build from scratch.
Comparing the logs with the scratch names masked, both phases are byte for byte the same.

| set | exit before / after | last line (both) | wall s before / after |
|---|---|---|---|
| `M8-T7-r8` | 0 / 0 | `gate-probe exception: census exit 0; lake: census ok (…)` | 0.04 / 0.04 |
| `M8-T7-r6` | 0 / 0 | `M8-T7-r6: ok (the linked source is refused before the suite build)` | 1.33 / 1.32 |
| `M8-T7-r3` | 1 / 1 | `Failed expectations: F1-prover-statement-check, positive-controls, F2-zero-args, F3-binder-name` | 4.97 / 5.27 |
| `M8-T7-r2` | 1 / 1 | `setup/control failed: …/build/review-r2/baseline-check.log` | 55.24 / 55.17 |

The lane had every resource the runs needed (Lean toolchain, `bin/achates`, javac, git).

## The refusal, by hand, before Lake starts

The plant is a root under `build/rvt5x5/` holding a copy of `scripts/lake.sh`, `lean/`'s three configuration files and their
`BuildConfig/` copies, and a `lean/lakefile.lean` whose only line is not Lean, so it would be a parse error if Lake ever read it. The
control is the same root without that file. The stand-in `lake` and `lean` were first on `PATH`; each only prints `STAND-IN` on
stderr and exits 1. Each set ran on its own copy: r3, r6 and r8 were given the copy as their root argument, and r2 ran as a copy of
the file placed in the copy's tree.

| root | set | exit | first line of note | stand-in lines | root's `build/` made |
|---|---|---|---|---|---|
| plant | r2, r3, r6, r8 | 1 each | `lake: REFUSED, lean/lakefile.lean exists (…)` | 0 | no |
| control | r2 | 1 | `git archive main` fails (the copy is not a repository) | 0 | yes |
| control | r3 | 1 | `FileNotFoundError` at its `mkdtemp` under `<repo>/build` | 0 | no (it does not make one) |
| control | r6 | 2 | `M8-T7-r6: setup failed: the Lake control must build` | 1 (it reached `lake build`) | yes |
| control | r8 | 0 | its own census lines, the bare spelling refused as before | 0 | yes |

On the plant, each file stops at its new line, with nothing started and nothing written. On the control, each one passes the line
and goes on to its next step.

## Observations (not findings on this change)

1. **r2 and r3 fail on this branch, before and after.** Their snapshots copy `scripts/check-proof-statements.sh` from `main` but not
   `scripts/proof-suite.sh`, which that script now sources (`line 79: …/scripts/proof-suite.sh: No such file or directory`). This is
   the sets' own staleness, and the change neither causes nor hides it.
2. **r8's fallback is now unreachable.** Lines 12 to 17 handle a root without `scripts/lake.sh` ("The promise branch need not yet
   contain the builder's merged mechanics"), but the check line now exits 1 on such a root first. Every root these sets run on has the
   script, so no run changes.
3. **Seven refusals are `main`'s, not this branch's.** M8-T5y's awk refuses the seven files that `main`'s M8-T5x lined (`M0-T4/check.sh`,
   `M1-T6/tools/Driver.java`, `M2-T3b/tools/Emit.java`, `M4-F4/tools/emitrun.py`, `M5-T10b/tools/r7battery.sh`, `M6-T3a/run.sh`,
   `M8-T5t/run.sh`). They are refused here because the branch has not yet merged `1179d5ad8`; they arrive with the next merge of
   `main` into `M8-T5`. With the four changed, these seven are the only refusals in `tests/fixtures/review/`.

## Commands (the scratch is under `build/rvt5x5/`, not committed)

- The awk: `git show M8-T5y:scripts/lake.sh | awk '/^read -r -d .. census_awk <<.AWK.$/{f=1;next} f&&/^AWK$/{exit} f' > census-y.awk`,
  then `awk -f census-y.awk <file>`, its exit and first line, for each tracked regular file.
- The edits: `apply.py`, exact replacements, each asserted to match once.
- The pairs: `pair.sh <phase> <label> <command…>`, one set at a time under `taskset -c 8,10`.
- The probe: `probe.sh plant` and `probe.sh control`, on fresh copies `plant-<set>` and `control-<set>`.
