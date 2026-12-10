# The gates of M3-T1c (builder-trusted, 2026-10-04)

Written to `docs/notes/` and not `docs/runs/M3.md`: `docs/runs/**` is triage's path (`agents/paths.toml`), as for the other trusted tasks (`m3-t2-gate.md`, `m3-t11-gate.md`).

## Gate (branch `M3-T1c`; builder-trusted step 1; `main` merged at `33e700f`)

**Commands:** `make gate` on the branch at `7bd4c7b` (before the merge of `main`), then four gates in a scratch copy (`build/scratch1/`, git-ignored) with the `run.sh` of the sets that are red for a reason of the change turned off one at a time, because the gate stops at the first red step and cancels the rest (recipe: the builder's memory of M3-T2; **never the gate of record**). The scratch copy is `git archive` of the branch, committed alone, with the tools of each set still in place. Host load 3 to 7 during these runs.

**1. `make gate` on the branch:** FAILED at `review fixtures: M2-T2b` (16.5 s): `M2-T1d/tools/Blocks.java` does not compile against `BlockForm.Branch.cond()`, which is an `Ir.Cond` now (`nullcmp`); 164.5 s, steps `M0-T5`, `M2-T1d`, `M3-D2spike`, `diff --profile quick` cancelled. Everything that ran was ok: gradle build 17.0 s, lake 30.7 s, build of generated code 98.6 s (CPU 48.6), `M1-T6`, `M2-T1a`, `M2-T3b`, coverage.

**2. The scratch copy, set by set.** Each failure is a reviewer's set whose own derivation of M1 or M2 disagrees with a golden or a block form that M3 changes on purpose; none is a step this task owns. In the order found:
- `M2-T1d`, `M2-T1e`, `M2-T2b`, `M2-T6a`, `M3-S1`, `M3-D2spike`: compile `tests/fixtures/review/M2-T1d/tools/Blocks.java` (`Branch.cond()` as `Ir.Cmp`; its `default -> throw` for a `return` with no value and the new conversions).
- `M1-T1a`: `FAIL golden Refuse.java: review.Refuse#arrays([I[I)I: the golden's record differs from the expected document's` (also `mixedRefuse`, `str`, `tryDiv`, `v`).
- `M1-S1`: dozens of `FAIL` lines, the goldens of `Refuse`, `Unsup…`, `RefArgument`, `RefJoin` against the set's M1 reasons, and `V-TYP-1` of `[I`/`V` in its M1 validator.
- `M3-T12`: `the input and property lines of the build files are not the reviewed text` and `the "achates.*" literals of the tests are not the pinned ones` (the new `achates.structure.reviewed.m3`).

**3. The scratch copy with those nine off: ok, 395.4 s**, every other step and the 20 other sets, among them `golden IR and Lean of the fixtures` (18.2 s), the determinism check (121.8 s), `build of generated code`, `conformance --profile quick`, `diff --profile quick`, `coverage`, `make check-roles`, `M3-T1a` and `M3-T2`:

```
tier gate: step                              result          seconds   budget      cpu   factor   judged
content hash of the checkout                 ok                  0.6        -        -
install the achates command                  ok                  0.3    599.1      0.3
achates fixtures lint                        ok                  0.4    598.4      0.6
achates fixtures build                       ok                  0.9    597.9      1.5
achates fixtures list                        ok                  0.6    597.0      0.7
no forbidden keyword in AchatesExec          ok                  0.0    596.3      0.0
mutation runner self-test                    ok                  2.2    596.2      3.1
make check-promise                           ok                  0.0    593.9      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1    599.3      0.0
gradle build                                 ok (memoized)       0.0        -        -
golden IR and Lean of the fixtures           ok                 18.2    262.3      5.0
make check-roles                             ok                  0.0    281.5      0.0
review fixtures: M0-T3b                      ok                 18.7    281.3      3.1     1.00      3.1
review fixtures: M0-T4                       ok                 30.6    293.1      8.9     1.00      8.9
review fixtures: M0-T5                       ok                 75.7    524.8     22.1     1.00     22.1
review fixtures: M0-T6                       ok                 88.8    448.8     23.2     1.00     23.2
review fixtures: M1-S2                       ok                 50.5    375.9     14.2     1.00     14.2
review fixtures: M1-T1d                      ok                 62.7    447.1     19.8     1.00     19.8
review fixtures: M1-T2                       ok                 64.1    422.3     16.7     1.00     16.7
review fixtures: M1-T3                       ok                 63.4    357.3     12.4     1.00     12.4
review fixtures: M1-T6                       ok                 87.7    590.1     31.0     1.00     31.0
review fixtures: M2-S1                       ok                 35.2    292.2     15.1     1.00     15.1
review fixtures: M2-T1a                      ok                 84.2    590.0     29.1     1.00     29.1
review fixtures: M2-T1c                      ok                 42.3    324.7     11.1     1.00     11.1
review fixtures: M2-T2a                      ok                 54.2    501.7     18.0     1.00     18.0
review fixtures: M2-T3a                      ok                 91.7    384.2     15.7     1.00     15.7
review fixtures: M2-T3b                      ok                 64.8    589.8     39.3     1.00     39.3
review fixtures: M3-T11                      ok                 63.8    440.0     12.0     1.00     12.0
review fixtures: M3-T13a                     ok                 68.3    491.4     17.8     1.00     17.8
review fixtures: M3-T1a                      ok                 56.5    496.9     32.9     1.00     32.9
build of generated code                      ok                 30.8    590.1      8.7
conformance --profile quick                  ok                 13.7    505.3      4.8
determinism check (extract, lean twice, cmp) ok                121.8    359.5     35.2
diff --profile quick, fixtures + generated   ok                 62.0    559.3     13.8
coverage rule (achates coverage)             ok                  1.5    596.3      1.0
review fixtures: M1-T4b                      ok                 31.8    236.6     24.3     none     24.3
review fixtures: M3-T2                       ok                 15.5    237.0      9.1     none      9.1
evidence --all                               skipped (M3)          -        -        -
probe readings: 14 readings, factor 1.00 to 1.22 (quiet CPU 1.9)
total                                        ok                395.4    600.0
```

**4. By hand:** `./gradlew -q test` (every fast test of every module) ok; `:frontend:structure:deepTest` `FixtureTreeTest` (538 fixtures, 2,157 parts, 5,591 ACCEPT methods, 576,508 runs, 39 filed findings, none other), `RandomArraysTest` deep (1,560 methods, 249,600 runs for each of `javac` and `ecj`), `ArraysPipelineTest` deep, `ReviewedM3DocumentsTest` deep; `bin/achates fixtures golden --with-waiting tests/fixtures/java tests/fixtures/kotlin`: 0 failures (the M3 fixtures have no goldens yet).

## `AFFECTED=1 make deep`

Run in a second scratch copy (`build/scratch2/`: a base commit of `main` at `33e700f`, the branch committed on it with `Role: builder-trusted`, the nine `run.sh` of the first entry turned off in the working tree only, so that the commits stay legal for `make check-roles`; the recipe of the builder's memory of M3-T2). **The tier stopped at its fresh gate, as it does:** `review fixtures: M3-T13a` FAILED (74.1 s; `run 4, the same jar: a recorded pass`, `run 5, the jar changed`, `determinism: a pass recorded under a key that holds no jar stands after the CLI changed`: checks of M3-T13d's keys about the determinism memo; the same set is ok in the ordinary gate of the same tree, 68.3 s, and the fresh form runs without the memo; not a cause in this diff). `M1-T1d`, `M2-T1a`, `M2-T3b` and `diff --profile quick` were cancelled; the steps that ran were ok (gradle build 150.5 s, lake 54.8 s, build of generated code, conformance quick, coverage).

The steps the tier never reached, run by hand in the branch's worktree as `tier_deep` runs them (`build/deep-by-hand.sh`, not kept; host load 14 to 41):

| Step | Result |
|---|---|
| `./gradlew -q --continue :frontend:cli:deepTest :frontend:emit:deepTest :frontend:lift:deepTest :frontend:structure:deepTest` | **ok**, 4,849 s (`bin/achates affected --since main --list modules` gives these four): `FixtureTreeTest` (538 fixtures, 2,157 parts, 5,591 ACCEPT methods, 576,508 runs, the 39 filed findings and no other), `RandomArraysTest` (1,560 methods and 249,600 runs for each of `javac` and `ecj`), `ArraysPipelineTest`, `ReviewedM3DocumentsTest`, `RandomProgramTest`, `DeepGraphsTest`, `OutliningTest`, the emitter's `ScaleFlowTest`, `RandomFlowRunTest`, `GeneratedCodeTest`, `ScaleTest`, `D2SpikeDump`, the CLI's `GeneratedKotlinTest`, the lifter's `RandomBranchTest`, `RandomProgramTest` |
| `bin/achates conformance --ops all --affected --since main --profile deep` | **ok**: 37 operations, 0 failed |
| `bin/achates diff --method all --affected --since main --profile deep` | **FAILED on 4 of 4,701 methods**, 20,724,295 rows: `review.D2Shapes#mulConstDivisorLoop(II)I` (javac and ecj) and `#callsALoop(II)I` (ecj), `model: timeout` against a JVM answer, 2,323 rows for the first two. The same class of failure as the entry "`diff --profile deep --affected` FAILED on five loop methods in `AFFECTED=1 make deep` of M3-R2" under "Failures under triage" (fixtures of `review/M3-D2spike`, the loops of D2's `partial_fixpoint` under a loaded host); M3-T1c changes no emitted Lean for an emitted method (the 50 goldens are comments of `Funs.lean`) and the 4,697 other methods pass. Not rerun (CLAUDE.md) |


## Gate of builder-trusted step 4 (branch `M3-T1c` at `4e9cc4c`; the test-writer step `cc87cd9` in the tree; host load 16 to 39)

What the step changes: `FixtureTreeTest.OPEN_FINDINGS` is empty (no `src/main` file, no golden, no fixture). The reviewer step has not run, so the sets that are red for the change are still red.

**1. `make gate` on the branch (once; the table of record): FAILED at `review fixtures: M2-T2b`, 87.1 s of 600** (`M2-T1d/tools/Blocks.java` does not compile against `BlockForm.Branch.cond()`, an `Ir.Cond` now: the same error as in step 1). Every step that ran is ok: lint, build and list of the fixtures, the keyword check, the mutation runner self-test, `check-promise`, `lake build`, `gradle build` (11.2 s), the coverage rule; cancelled: `M1-T1a`, `M3-T12`, `M3-T3b`, `build of generated code`. Log `build/gate-logs/M3-T1c-step4.txt` (git-ignored). Probe factors 1.00 to 1.02.

**2. A scratch copy** (`build/scratch3/`, `git archive` of `4e9cc4c` committed alone with `Role: builder-trusted`; the `run.sh` of the nine sets of step 1 renamed to `run.sh.off`, tools in place; **never the gate of record**):
- **Run 1: FAILED at `review fixtures: M3-T4a`** (105.3 s; 561.0 s in all, load 29 to 39; every step that finished is ok; `golden IR and Lean`, `M1-S2`, `M2-S1` and the determinism check cancelled). **A tenth reviewer set is red for the change.** `M3-T4a` (a second emitter, `Reemit3`, written from the text of "Control flow (M2)") must equal every golden Lean package: `goldens same 525, different 7` against `532, 0`. The seven are the documents of earlier fixtures with a method that lifts under M3 (section 6 of `lift-m3.md`: the twelve methods of `review/M1-T1a/Refuse`, `review/M2-T1e/{AbsentRef,Closure,IrreducibleCaller,Shape}`, `review/M2-T2b/{NopCallee,NopDead}`), whose `Funs.lean` now has the `-- Lifted, and not yet modeled: …` line of `Deferred`: `Reemit3` throws on six (`IllegalStateException: [[I`; `NullPointerException` in `Reemit3.m`: it reads no array type and no deferred method) and differs on `NopDead`. The set was not in the tree at step 1 (it came with `main`'s merge `2b12b85`), so the first scratch copy could not find it. It is the reviewer's, as the nine are: no file of it is edited. It is red until `frontend/emit` writes these methods (M3-T4b removes `Deferred`) or the reviewer states the set's reading for them.
- **Run 2, with `M3-T4a` off as well: ok, 219.7 s of 600** (the passed steps of run 1 memoized). Fresh: `golden IR and Lean of the fixtures` (37.2 s), `M1-S2`, `M2-S1`, `M3-T3a`, `M3-T3b` (125.4 s, 32.4 CPU s), `build of generated code` (71.1 s), `conformance --profile quick`, the determinism check (163.8 s), `diff --profile quick, fixtures + generated` (96.0 s), the coverage rule, `check-roles`. So: with ten sets off, the rest of the gate is green on this tree.

**3. By hand, in the worktree:**

| Step | Result |
|---|---|
| `./gradlew :frontend:structure:deepTest --tests achates.structure.FixtureTreeTest` | **ok**, 3 min 47 s: 539 fixtures, 2,180 parts, 5,590 `ACCEPT` methods (576,503 runs, 126 past the interpreter's budget), 213 `REJECT` methods of the lifter, 123 of the checker (lifted), **0 failures, `open findings: 0`**. Before the test-writer step: 538 fixtures, 5,591, 208, and 39 filed findings |
| `./gradlew test :frontend:cli:installDist` | **ok** (every fast test of every module; only `:frontend:structure:test` ran again) |
| `bin/achates fixtures lint` | 539 valid, 0 errors |
| `bin/achates fixtures golden` (the active parts) | IR: 455 documents equal, 0 failures; Lean: 2,275 modules in 455 packages equal, 0 failures |
| `bin/achates fixtures golden --with-waiting` | IR 818 documents (455 equal, 363 missing: the M3 files that wait for M3-T15a, `PitNullFirst` among them), Lean 4,090 modules (2,275 equal); 0 failures |
| `make t0` | ok, 12.7 s (and 9.9 s in the commit hook) |

The deep tier (`AFFECTED=1 make deep`) was not run again: this step changes a test file and no `src/main` file, and its one test that reads the changed fixtures is the first row above. The last deep run of the branch is the one of the section above.
