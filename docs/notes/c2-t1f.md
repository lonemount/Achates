# C2-T1f: the tests that start a child JVM and wait a fixed time run alone, after the pool

Task `C2-T1f` (builder; branch `C2-T1f` from `146f81de3`; lane S1, cores 12 to 15, this container 16 GB; 2026-11-17). It does repair (a) of triage's record, `docs/runs/C2.md`, "C2-T1e" ("Repair routed"): the gate's red tests of 2026-10-28 to 2026-11-17 (`ImmutableRoutesTest.s11TwoStarts`, `ToolImageRoutesTest.pinnedExtractionEqualsMainByteForByte`, `CutReplyTest` case 23) wait a fixed 10 or 30 seconds for a child JVM, and in the gate's pool a child needs more than that when the host is busy. Repair (b) (a smaller child class path) is not this task. No wait, timeout, budget, CPU share, limit or assertion changed.

## What changed

| path | change |
|---|---|
| `build-logic/.../JavaModulePlugin.java` | `-Pachates.solo=defer` makes `test` and `gateTest` leave out the classes tagged `solo`; `-Pachates.solo=only` makes them run those classes and no others (`gateTest`: `gate & solo`; `test`: the untagged and `fast` classes tagged `solo`); no property: both tasks as before; any other value is a build error |
| 19 test classes (list below) | `@Tag("solo")` added beside the tag they had (`fast` or `gate`) |
| `scripts/gate.sh` | the pool's `gradle build` passes `-Pachates.solo=defer` and, after its two checks, `--check-solo-split pool`; a new step `gradle child-JVM tests, alone (solo)` in `tier_gate`, after the last `bg_end` of the pool and before the timed review sets, with the probe's sampler stopped; `solo_classes`, `solo_command`, `check_solo_split`, the option `--check-solo-split pool|only`; 15 self-test checks |
| `docs/testing.md` | the tag `solo`, the property and the step; the sentence of M5-t0warm that said the gate and T0 run `test` with identical filters |

No new Gradle task. A third Test task in the CLI module would be outside `mutation/TestReads.java`, whose model of the CLI tests' reads names exactly `:frontend:cli:test` and `:frontend:cli:gateTest` (`TASKS`; its `GradleReading.checkTests` reads both result directories): the workers of a `soloTest` would open files that model does not know, and the mutation harness's `T` domain would judge them red. With the property the two tasks keep their names, result directories and models.

## What runs where

| | `make t0` | the gate's pool (`gradle build -Pachates.solo=defer`) | the gate's solo step (`-Pachates.solo=only`, one module at a time, `--no-parallel`) | `make deep` | `./gradlew test` (no property) |
|---|---|---|---|---|---|
| class tagged `solo` and `fast` (12) | yes (as before: `test`) | no | yes (`test`) | yes: `tier_gate` is the gate | yes |
| class tagged `solo` and `gate` (7) | no (as before) | no | yes (`gateTest`) | yes | yes (`gateTest`) |
| every other class | as before | as before | no | as before | as before |

`make deep` runs `tier_gate` first (`GATE_FRESH=1`), so it runs the step too; `deepTest` is unchanged. Every class still runs once in the gate: `--check-solo-split pool` (after the pool's build: no tagged class has a result) and `--check-solo-split only` (after the step: every tagged class has results with at least one test that did not skip, in one task only, and the result directories of those modules hold no class that is not tagged). The step's log lines, one per class, are the evidence; the check also fails when a file has the tag outside `frontend/*/src/test/java`, `generator/src/test/java` (a class that is left out of the pool and that no step runs).

## The search

Question: which tests the gate runs start a child JVM and give up on it after a fixed wait of their own? "Of that kind", by the record's finding 4: the test, not the product, names the child (a `java` of the JDK image or the Gradle test class path, a `bin/achates` start, a worker on the test class path, `jcmd`) and a fixed wait of 30 seconds or less in the test's own source ends the wait: a `waitFor(n, unit)`, an `await`, a limit in milliseconds given to a worker request, `Harness.Config` or `BatchProcess.runJvm`, a `@Timeout`. The cut at 30 s is the evidence's: the red tests waited 10 and 30 s; no red record names a wait of 60 s or more.

1. All test sources that start a process: `grep -rlE 'ProcessBuilder|Runtime\.getRuntime\(\)\.exec|\.waitFor\(' --include=*.java frontend/*/src/test generator/src/test` gave 58 files.
2. All that reach a child through the launch paths of the product: `grep -rlE 'new Worker\(|Harness\.Config\(|BatchProcess\.run|EvidenceJvm\.|JvmRunner|Harness\.jvmCommand'` over the same trees gave 38 files, 24 of them not in the first 58.
3. For each, by `grep -nE` on the waits (`waitFor(` with arguments, `TimeUnit`, `Duration`, `await(`, `_000`, four-digit millisecond arguments, `@Timeout`) and on the launch (`java.home`, `java.class.path`, `bin/java`, `bin/achates`, `jcmd`), then a read of the lines: starts a JVM? which fixed waits? which Gradle task runs it (the tags)? (The scratch listings are `build/c1f-*.txt`; not committed.)

**Moved: 19 classes** (`@Tag("solo")`); the waits are those of the source:

| module | class | task | the test's own fixed waits |
|---|---|---|---|
| cli | `ImageRoutesTest` | `gateTest` | 30 s (`capture`) |
| cli | `ToolImageRoutesTest` | `gateTest` | 30 s (through `ImageRoutesTest.capture`) |
| cli | `ImageStoreProcessTest` | `gateTest` | 30 s at two sites, one in a loop of three starts (`bin/achates`) |
| cli | `LaunchEnvironmentTest` | `gateTest` | 30 s at three sites, a 10 s deadline |
| cli | `JdkClosureCommandTest` | `test` | 15 s at two sites |
| cli | `MutationChangedPathsTest` | `test` | 10 s at two sites |
| cli | `MutationNativeDomainTest` | `test` | 30 s |
| conformance | `JdkCompilationTest` | `gateTest` | 10 s twice, a 10,000 ms connect |
| conformance | `JvmBatchLaunchTest` | `test` | 15 s |
| conformance | `CutHarnessTest` | `test` | `Harness.Config` 2,000 / 5,000 ms (and a 60 s `waitFor`) |
| conformance | `FramingHarnessTest` | `test` | 2,000 / 5,000 ms (and 60 s) |
| diff | `CutIdentityTest` | `test` | 2,000 / 5,000 ms (and 60 s) |
| fixture | `KotlinServerTest` | `test` | 1 s twice (a killed parent's orphan child) |
| jvmrun | `AttachTest` | `test` | 15 s (`jcmd`) |
| jvmrun | `ChannelLifecycleTest` | `test` | 10,000 ms request, 10 s |
| jvmrun | `CutCallTest` | `gateTest` | 30 s (`await`, "method entered"), 60 s twice |
| jvmrun | `CutReplyTest` | `test` | 10,000 ms requests |
| jvmrun | `ImmutableRoutesTest` | `gateTest` | 30 s twice |
| verify | `ImageRecordTest` | `test` | 30 s |

**Found, of the kind, and not moved: four classes, because of the gate's wall.** `conformance`'s `EnvironmentTest`, `HarnessTest`, `FrameBatchTest` and `FramingBatchTest` name a JVM command and give a fixed limit of 5 s or less to it (`BatchProcess.runJvm` 5,000 / 5,000, 1,000 / 5,000, 2,000 / 10,000 ms; `Harness.Config` 2,000 / 10,000 ms), but everything they run goes through `BatchProcess` and `Harness`. They were tagged and measured: the step with all 23 classes took 334 s wall (`build/c1f-solo-run-23.out`, host load 8 to 9, one module at a time), against 125 s for the first 15 (load 15). The four alone took 72.1 s, 47.6 s, 17.9 s and 4.8 s of test time, 142 s of serial wall that the pool no longer overlaps. The last recorded gate on lane T ran 1,498 s of its 1,800 s wall limit (`docs/runs/C2.md`, "C2-T7a"); 1,498 s plus 334 s is over it, and the limit ends the gate where it stands. So they are not tagged, and nothing else was done to them. If the gate's wall allows it later (a faster gate; the limit is PLAN §11.6's, not this task's), one `@Tag("solo")` each moves them; no red record names them.

**Not moved, by the same reading:**
- only waits of 60 s or more: `MutationCheckLaunchTest`, `MutationDomainTableTest`, `MutationDomainTest`, `MutationExitStopTest`, `MutationNativeTraceTest` (60 s, M6-flake3's own stall guard), `FrameReplyOrderTest` (`get(60 s)`), `LinkProcessTest` (180 s), `ProgramBootLayerTest`, `RendererArgumentsTest` (120 s), `RuntimeImportsTest` (5 min);
- the wait is `waitFor()` with no time: `CommandLoadingTest`, `DocumentFixtureTest`, `GeneratedMemoryTest`, `RowsSnapshotTest`, `MutationStreamingTraceTest`, `MutationPathSettingsTest`, `MutationTestReadsTest`, `MutationCompareTestReadsTest`, `MutationKDriverTest`;
- no child JVM of the test's own: `BatchProcessStderrTest`, `BatchProcessTest`, `CutBatchTest` (shell scripts), `ImageRecordCopyTest` (`cp`), `DiffTest` (its 2,000 / 10,000 ms go to stubs), the Lean helpers; the tests of `jvmrun` that call `JvmRunner` with its own defaults (`JvmRunnerTest`, `ObjectRunnerTest`, `FrameReplyTest`, `HeapMonitorTest`, `EnvironmentTest`, ...): the wait is in product code, not in the test;
- `deep`: `PlantedBugTest`, `MeterLimitsTest` (not in the gate).

**Not found by this search, and said so:** a test that reaches a child JVM only through a higher layer (`Diff`, `evidence`, `extract`, the CLI's own commands) and holds no number of its own. The tag is the extension point: one `@Tag("solo")` moves a class, nothing else changes.

**For the trusted builder (`frontend/lift/**` is not a builder path):** `LibraryExceptionsTest` (a 30 s `waitFor` on the image query child) and `RefusedCallAnalysisTest` (an 8 s `waitFor`, `@Timeout(10)` on a child JVM) have the same shape and stay in the pool until they carry the tag; the line is one `@Tag("solo")` under the class's existing `@Tag`, and nothing else: the step reads the tag from the sources, so `:frontend:lift:test` joins it by itself. (`LaunchFrameProcessTest` waits 180 s, and five more lift classes wait without a time (`AnalysisChildTest`, `ConstantEnvironmentTest`, `VerifierEnvironmentTest`, `VerifierTest`, `ClassPathRulesTest`): not of this kind.) STATUS.md, "Blockers", carries the line.

## Measurements

Host wy-home-dual, lane S1 (cores 12 to 15, `cpu.max` 400000 100000), this container 16 GB, branch head `146f81de3` plus this task's working tree; the host was busy throughout (1-minute load 6 to 18, other lanes). Scripts under `build/` (not committed): `c1f-solo-run.sh` (the step's command as `tier_gate` runs it, through `solo_command` and `achates_gradle_locked_run`), `c1f-pool-run.sh` (the pool's mode, or the default mode, for the same modules, with the gate's checks), `c1f-collect.sh` (one row per test class result), `c1f-all.sh`, `c1f-impact.sh`. Every run is a cold-built tree after t0's own Gradle command (`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`, ran ok before the final tagging).

| run | exit | wall | load before to after | test classes | tests |
|---|---|---|---|---|---|
| the step (19 classes): `./gradlew -q --no-configuration-cache --no-parallel --init-script scripts/gradle-gate.init.gradle -Pachates.solo=only :frontend:{cli,conformance,diff,fixture,jvmrun,verify}:test -x :frontend:cli:installDist`, then `--check-test-outcomes` and `--check-solo-split only` | 0 | 172 s (the classes' own times sum to 138.9 s) | 17.9 to 16.8 | 19 | 113 |
| the pool's mode, same six modules, `-Pachates.solo=defer`, then `--check-test-outcomes` and `--check-solo-split pool` | 0 | 614 s | 16.8 to 6.0 | 172 | 1,349 |
| the default mode, same six modules, no property, then `--check-test-outcomes` | 0 | 717 s | 7.7 to 7.4 | 191 | 1,462 |
| the step with 15 classes (an earlier tagging, four modules) | 0 | 125 s | 15.2 to 10.1 | 15 | 98 |
| the step with 23 classes (the four wall-heavy classes of "Found, of the kind, and not moved" tagged) | 0 | 334 s | 7.6 to 8.9 | 23 | 213 |

**The split is exact.** The rows of the pool's mode and of the step (module, task, class, tests, skipped, failures, errors), sorted, are the rows of the default mode: 191 classes, 1,462 tests (1,349 + 113), 0 failures, 0 errors, 0 skipped. `--check-test-outcomes` passed each time (`12 Test tasks: 12 executed, 0 no-source`: `test` and `gateTest` of the six modules, in each run). The step's output is, for each of the 19 classes, one line `solo: <module> <class> tests=<n> skipped=<s> time=<t>s (<task>)` and `solo split: 19 classes, 113 tests, each in one task, nothing else`; the pool's mode ends `solo split: 19 classes tagged solo, none ran in the pool`. The step's longest classes: `ImmutableRoutesTest` 33.5 s, `JdkCompilationTest` 16.7 s, `CutCallTest` 16.9 s, `ImageRecordTest` 15.0 s.

**t0 runs what it ran.** With t0's own Gradle command (no property) the `test` task ran the 12 classes that are `fast` and `solo` (`JdkClosureCommandTest`, `MutationChangedPathsTest`, `MutationNativeDomainTest`, `JvmBatchLaunchTest`, `ChannelLifecycleTest`, `CutReplyTest` with 25 cases, `AttachTest`, `ImageRecordTest`, and in the final tagging `CutHarnessTest`, `FramingHarnessTest`, `CutIdentityTest`, `KotlinServerTest`) and none of the seven that are `gate`, as before.

**What the gate will show, on lane T** (`make gate` is not this session's): after the last row of the pool (`licenses of the public fixtures`), a row `gradle child-JVM tests, alone (solo)` (a `step`: the pool has ended, the probe's sampler is stopped, nothing of the gate runs beside it) and before the timed `review fixtures:` rows; its output has the 19 `solo:` lines; the row of `gradle build` ends with `solo split: 19 classes tagged solo, none ran in the pool`. The step's wall is the one new serial time of the gate: 125 to 172 s here, against the 1,498 s that the last recorded gate on lane T ran of its 1,800 s wall limit (`docs/runs/C2.md`, "C2-T7a"); the pool's own wall is not shortened by it (the proofs step, 905.7 s there, was the pool's longest).

**The impact rule** (the rule of `plan/C2-tasks.md`; this task changes a tier's rows and how the Gradle tests are selected). One grep: `grep -rlE '<the pattern in build/c1f-impact-pattern.txt: gradle_build, gradle-gate.init, check-test-outcomes, check-gradle-reads, check-solo, solo_classes, achates.solo, tier_gate, JavaModulePlugin, gateTest, excludeTags, includeTags, gate.sh --self-test, gate.sh t0, gate.sh gate, gradle build", child-JVM tests>' tests/fixtures/review/*/run.sh tests/fixtures/review/*/tools` finds eight sets (the wider grep for `gate.sh` alone finds forty and more: they call it as a tool, which this task does not change). Each ran alone, one after another, `run.sh .`, and `run.sh --deep .` for the three that advertise it:

| set | `run.sh .` | `run.sh --deep .` |
|---|---|---|
| `C1-S2-f2` | exit 0, 72 s | not advertised |
| `M3-T12` | exit 0, 62 s ("9 tasks, 17 roots, 20 Gradle runs") | exit 0, 246 s ("22 Gradle runs") |
| `M5-cpubudget` | exit 0, 48 s | exit 0, 373 s |
| `M5-T10b` | exit 0, 59 s | not advertised |
| `M5-T8-f1` | exit 0, 2 s | not advertised |
| `M6-flake6` | exit 0, 14 s | not advertised |
| `M6-S1-f4` | exit 0, 59 s | exit 0, 181 s |
| `M8-T7-r7` | exit 0, 0 s | not advertised |

No set is red; none is routed. (Host load 7 to 12 while they ran; the two timed sets, `M5-T10b` and `M5-cpubudget`, ran alone.)

## Observations that are not this task's

- `bash mutation/gate-listing.sh gate 1700000000` (the mutation harness's K0 listing of the gate's command lines, with `K0CONTROL`, `K0LOG`, `ACHATES_CACHE` set to scratch paths) stops at `146f81de3` before any edit of this task: `STOP: process runners differ: _achates_gradle_run_held bg_begin self_test self_test_limit step st_over`. The functions `scripts/gradle-env.sh` and the self-test added (M6-flake6, M6-S1-f4) are not in its closed list, and `GateListing.family` pins the gate's Gradle command in its form before M7-rerun. So `GateListing` is stale on `main` whatever this task does; the new step is one more line in no family. Not repaired here (the mutation harness's, C2-T1d's `make deep` mutation line would meet it).
- The gate's total has been over its CPU share in the last two gates on lane T (5,906.7 and 5,396.4 of 2,400 CPU seconds, `docs/runs/C2.md`, "C2-T7a"), and a gate that fails only over budget counts. The step moves work and adds, per module that has a tagged class, the start of the two Test workers; its own CPU is in the measurements.

## The gate (2026-11-17, lane T)

`make gate` ran twice. Gate 1 ended at the 1800 s limit before the new step: this worktree had no Lean library, and the gate built it (768.4 s, against 0.1 s warm) ahead of `proofs` (830.7 s). Gate 2, on the library gate 1 had built, was `total ok` (judged 1941.0 of 2400.0 CPU s; wall 670.5 s, short because 142 of its 221 rows were memoized from gate 1) and ran the step: 19 classes, 113 tests, 86.3 s, `solo split` ok on both sides. The record, the tables and the arithmetic of the wall of a gate in which every step runs (1584 to 1888 s with the step, against the 1800 s limit) are in `docs/runs/C2.md`, "C2-T1f". Lesson for a fresh worktree: build the Lean library before the first gate (`bash scripts/lake.sh --root . build AchatesProof`, as `docs/notes/m12-t9.md` has it), or the first gate is a library build that ends at the limit.
