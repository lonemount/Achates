# M4-T16b: the gate and the deep tier

Builder-trusted, 2026-10-06, branch `M4-T16b`. Host load 8 to 22 on a 2-CPU quota (`/sys/fs/cgroup/cpu.max`) for everything below. The change is `docs/ir-spec.md`, `frontend/ir` (the validator and its tests) and notes; the lifter, the checker and the emitter did not change.

## 1. Before the gate

- `./gradlew :frontend:ir:test --console=plain`: ok (150 tests; `-Pregenerate` once wrote `valid/m4-leaf.json` and `invalid/V-CLS-2--m4-leaf--4.json`, `--5.json`, then the compare mode ran ok).
- `bin/achates fixtures build --out build/fixtures` then `bin/achates fixtures golden`: **992 IR documents equal, 992 manifests equal, 4,960 Lean modules in 992 packages equal**, 0 missing, 0 failures, milestone M4.
- `tests/fixtures/review/M4-T1a/run.sh` (the reviewer's set for the IR text and `frontend/ir`): all ok, 30 checks, 3.9 s wall.
- `MutationFuzzTest` with longer hunts than the fast tier's 6,000 edits of the 31 examples (now `m4-leaf` too): **150,000 edits (seed 4161) and 300,000 edits (seed 7), 0 failures** (the validator never throws; a document it accepts is read, written to valid bytes and read back equal).
- The commits' `make t0`: the first of the code (`490b4d24`) passed in 57.6 s of 60 after `./gradlew -q test :frontend:cli:installDist` had run once to completion (2 min 19 s), as the memory of M3-T1a says; the second (`444de0ee`, a docs row) 9.4 s.

## 2. `make gate`, once (`build/gate-logs/m4-t16b.txt`, git-ignored)

Run detached and waited for in the foreground, on `490b4d24` (the commit after it changes one row of section 7's text and `STATUS.md`; no step of the gate reads that row: the sets that read the spec count the rows that begin with `| V-`). **FAILED over budget: total 603.5 s of 600** (exit 2), at host load 10 to 22. Every step that finished is ok; nothing failed; four review sets were cut at their slices:

| Step | Result | seconds / budget | CPU |
|---|---|---|---|
| content hash, install, fixtures lint, fixtures build, fixtures list, no forbidden keyword, mutation runner self-test, `check-promise` | ok | 0.0 to 7.7 each | |
| `lake build AchatesExec AchatesProof conformance` | ok | 28.7 | 37.9 |
| `review fixtures: M3-S1` | OVER BUDGET (cut) | 32.4 / 32.3 | 14.1 |
| `review fixtures: M4-T1a` | OVER BUDGET (cut) | 15.4 / 15.4 | 2.7 |
| `review fixtures: M2-T6a` | OVER BUDGET (cut) | 28.0 / 27.9 | 8.6 |
| `review fixtures: M2-S1` | OVER BUDGET (cut) | 28.6 / 28.4 | 11.7 |
| `gradle build` | ok | 15.4 | 0.8 |
| `golden IR and Lean of the fixtures` | ok | 42.1 | 12.2 |
| `make check-roles` | ok | 1.0 | |
| 25 more review sets (`M0-T5` to `M4-T3a`) | ok | 23.7 to 103.3 each | 10.7 to 43.4 |
| `build of generated code` | ok | 55.8 | 21.8 |
| `conformance --profile quick` | ok | 16.3 | 6.3 |
| `determinism check (extract, lean twice, cmp)` | ok | 138.4 | 84.2 |
| `diff --profile quick, fixtures + generated` | ok | 82.4 | 33.1 |
| `evidence --all` | ok | 81.8 | 27.0 |
| `coverage rule`, `licenses of the public fixtures` | ok | 5.5, 1.6 | |
| **total** | **FAILED, over budget** | **603.5 / 600.0** | |

The probe's factor was 1.00 on every reading but two (1.02, 1.04). The four cut sets were then **run alone, each ok**: `M3-S1` 15.7 s wall ("0 failed"), `M4-T1a` 4.3 s ("all ok (30 checks)"), `M2-T6a` 14.1 s ("0 failed"), `M2-S1` 11.5 s ("0 failed"). That is not the gate, and CLAUDE.md says a run that fails only over its budget with every finished step ok counts: it is recorded and not rerun.

## 3. The deep tier, by hand (`AFFECTED=1 make deep` starts with a fresh gate; its own steps follow)

`bin/achates affected --since main --list modules`: `:frontend:{cli,emit,ir,lift,own,structure}`; operations: none; units: 15 `gen/…` units (1,305 methods) and the fixtures of the changed documents. The log is `build/gate-logs/m4-t16b-deep.txt`.

| Step | Result |
|---|---|
| `./gradlew -q :frontend:{cli,emit,ir,lift,own,structure}:deepTest` | 4,145 s. `cli`, `emit`, `lift`, `own` ok; `ir` has no deep test; **`structure`: 59 tests, 1 failed** (below) |
| `bin/achates conformance --ops all --affected --since main --profile deep` | 0 of 81 operations affected (no runtime change), exit 0 |
| `bin/achates diff --method all --affected --since main --profile deep` | 1,305 methods in 15 units: **1,305 pass**, 0 fail, 0 not modeled, 0 errors; 6,635,553 rows, 0 mismatches; all memoized; 54 s; exit 0 |
| generator at scale (`scripts/gen-step.sh`) | not run: it is the person's question under "Needs a human" (decision "M4-plan", items 5d and 7), which no task answers, as for M4-T1a |

**The failure of `structure`'s deep tier is not this branch's.** `FixtureTreeTest.everyFixtureOfTheJavaAndKotlinTreesIsLiftedAndStructuredAsItsHeaderSays` stops at `java/tricky/LoopForeverBeside.java`: `no-primary-class: the build has no class 'tricky.LoopForeverBeside'`. The test builds the fixtures with `MILESTONE = 3`, and `LoopForeverBeside` (written by M4-F8, merged to `main` after M4-T1a's deep run, `milestone: M4` in every part) has no part of milestone 3 or earlier, so it is not built and `Resolver` finds no class. It reproduces on a pristine copy of `main` (`git archive main` in `build/m4-t16b/mc1`, `./gradlew :frontend:structure:deepTest --tests '*FixtureTreeTest'`: 1 test, 1 failed, the same message), and it is reproducible here alone (1 min 9 s). The fix is the test's: skip a fixture with no part at or below `MILESTONE`, or raise `MILESTONE` with M4-T1c. `frontend/structure`'s test is M4-T1c's to change when it brings objects to the structurer, so nothing is edited here; STATUS "Findings" files it for that task and for triage. The other 58 tests of the module pass, and no existing fixture met a guard.
