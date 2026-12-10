# t0 on a host commit and the gate under load (M2-budget3, 2026-10-02, builder)

Two problems, to fix without raising a budget or dropping a check: (1) a cold `make t0` on a host commit (a fresh container, no Gradle daemon) spends 30 to 60 s in the Gradle step, so a commit that touches no Java can fail the 60 s budget; (2) `make gate` took 583 s at load 7 to 9 (M2-T1d's merge) and decision "M2-plan" item 9 wants a cold gate under 450 s there. Measured before and after, under the load the host happened to have (it was between 5 and 200 on 4 cores during this task: other containers, not mine). Budgets are unchanged (t0 60 s, gate 600 s, second gate run 30 s).

## What the container is

`/sys/fs/cgroup/cpu.max` reads `200000 100000`: **the container has a quota of two cores**, whatever `nproc` (4) says, and 5 GiB of memory (`memory.max`). `cpu.stat` shows it: about half of all periods throttled (`nr_throttled` 45,452 of 94,409). So a CPU-bound tier cannot run in less than its CPU seconds divided by two, and on a loaded host it gets less than two cores. `scripts/measure-t0.sh` now prints the quota, the load average and the host's CPU pressure (PSI, `/proc/pressure/cpu`) before and after a run, and the CPU seconds the run used. `scripts/gate.sh` has a `cpu` column in its table: the user and system seconds of the processes a step started and waited for (a Gradle daemon is not one of them, so a step that Gradle does the work of shows little).

Where the CPU of a gate goes (a cold gate, the Gradle build cache warm; `/proc` sampled every 0.4 s, CPU by kind of process, 815 s in all): the 17 review sets 422 s (52 %: M2-T1d 62, M2-T1a 60, M1-T6 36, M0-T6 29, M1-T4b 28, M2-S1 24, M1-T1a 24, M0-T5 23, M1-T1d 23, M1-S1 21, ...), the build of generated code 93, the differential run 90, conformance 74, Lake 33, the fixture build 14, determinism 8. By process: `java` (the CLI and its workers, the sets' judges, Gradle) about 500, `lean` 155 (215 processes), `clang` 50 (138), `javac` 45. When Gradle has to run the tests (a cache miss: any merge that changes Java) it adds about 230.

## What grows with load

1. **Everything, because the quota is the bottleneck.** The cold gate measured 453 s at host pressure 4 to 65 % and 552 s at 70 to 91 % for the same work (870 and 815 CPU s). The M2-T1d merge's 583 s fits: about 1,100 CPU s (Gradle running the tests) at 1.9 cores. Nothing in the schedule is idle: wall 453 s for 870 CPU s is 1.92 cores of the two.
2. **Checks that judge wall-clock time fail, and a failed gate is worse than a slow one.** Found at load: `review/M1-T4b`'s `Stress.lean` (budgets of 5,000 and 10,000 ms for work that takes 0.1 to 5 s alone; it failed twice, on 4 and on 1 cases, in a container that also ran four busy loops of mine, a load that shares the quota and is harsher than the host's; it passed in the six runs at real host pressure up to 90 %. The gate runs the set first and alone, which keeps the gate's own work away, not the host's); `JvmRunnerTest.aLoopThatNeverEndsIsATimeoutAndTheRunnerRecovers` (a worker JVM that starts after a timeout must answer within 500 ms: failed at load 27, 5,000 ms now; the assertions are the same); `HarnessTest.aModelThatDoesNotAnswerInTimeIsNeverAPass` (the per-call limit of 200 ms is the model's and the JVM's, D13; when the JVM's call timed out nothing of it was stored and the last assertion failed: 1,000 ms now). The first is the reviewer's file and is in "Needs a human" in `STATUS.md`.
3. **A Gradle cache miss.** A tree whose test inputs nobody has built (a merge of two branches) runs the tests for real: 224 and 202 CPU s (`./gradlew --no-build-cache cleanTest test`, 110 to 128 s of wall). The gate's `gradle build` step then took 335 to 416 s of wall and the five sets that run `./gradlew` wait for it (`review_kind gradle`), so in a miss the critical path is install, Gradle, those sets.
4. **The prefix before the pool**, which is serial and the same at any load: the CLI install (Gradle's cold start: 35 s at light load, 58 to 70 s at 65 to 90 % pressure), the fixture steps, the timed set. About a quarter of the wall of a loaded gate.

## What was done

| Change | Where | Effect |
|---|---|---|
| **t0's Gradle step is keyed on what a test reads**, not on the whole checkout. The key is the checkout's files without `docs/runs`, `docs/reviews`, `docs/notes`, `docs/decisions.md`, `docs/promise`, three more documents nobody reads, `PLAN*.md`, `RUNBOOK.md`, `CLAUDE.md`, `AGENTS.md`, the Makefile, `agents/`, `ops/`, `scripts/`, `.claude/`, the plan's `*.md` (`plan/coverage.toml` is read), the review sets that no Java source or build file names (`M1-T1a` and `M2-T1a` are named), and `STATUS.md` reduced to what the review sets' keys keep (milestone, "Waiting fixtures" and their Done lines). A new kind of file is in the key until someone lists it: the list names what is known not to be read. | `gradle_left_out`, `gradle_tree`, `tier_t0` in `scripts/gate.sh` | a commit that changes none of them has the key of the commit before it, and t0 reuses that pass |
| **The CLI install is restored from the memo store**, keyed by its real inputs (the main sources and resources of the Gradle modules, their build files, `build-logic/`, `gradle/`, the root build files, `versions.toml`, the tool versions): a checkout with no install copies it from `$ACHATES_CACHE/gate/install/<key>` (0.4 s; 70 MB, kept 14 days), else builds as before and publishes what it built. Without this a memoized Gradle step still starts Gradle for `installDist`: 25 s of the 28 s that remained. | `install_left_out`, `install_key`, `install_cli`, `install_step` | a host commit's cold t0: 45 s (Gradle step 39 s) to 6.5 s at host pressure 50 to 90 % |
| **The proofs of both keys are in `make deep`** (`gradle_scratch`, `install_scratch`, and alone `scripts/gate.sh --prove-t0-key`): the tests run for real (no build cache) in a copy of the checkout without the paths the key leaves out, and pass; the CLI is built from the key's inputs alone and its jars hold the same entries (names and CRCs) as the installed ones. Both were run, and both bite: with `docs/fixture-format.md` also left out a test fails, with `gradle/libs.versions.toml` left out the build fails. The scratch copy of the review sets' proof moved into `scratch_make`. | `scripts/gate.sh` | the keys cannot go stale unnoticed |
| `gate.sh --self-test`: 20 new checks of the two keys (what leaves them, what changes them) | | |
| **C1 and the serial collector for the test JVMs** (`jvmArgs` of every `Test` task) and **for the CLI in t0 and the gate** (`JAVA_OPTS`, which the start script reads; the deep tier keeps the defaults: its runs are long). A short JVM spends about a third to a half less CPU: `achates fixtures ir` 3.9 to 1.7 CPU s, `fixtures list` 1.08 to 0.67, `./gradlew cleanTest test` 224 and 202 to 154 and 151, determinism 22.5 to 8.1, a second gate run 58 CPU s and 32.7 s (over the 30 s limit at load) to 26 CPU s and 17 to 20 s. For long runs it is neutral (conformance 78 to 74, diff 67 to 63). Not done for the sets' own `java`: M1-T3 and M2-T3a run the JVM in `-Xint`, default and `-XX:-TieredCompilation` modes on purpose, and a `java` earlier in `PATH` would defeat them. | `build-logic`, `short_jvm` in `scripts/gate.sh` | cold gate CPU -2 % to -6 % (below); the second run well inside 30 s |
| Two load-sensitive tests given room (above, item 2) | `JvmRunnerTest`, `HarnessTest` | the gate no longer fails there |
| The CPU column, and quota, load and pressure in `measure-t0.sh`; `measure-t0.sh --host-commit` (a priming t0, then a fresh container on a tree that differs only in `docs/notes` and `plan/`) | | |

## Numbers

All with `scripts/measure-t0.sh` (every ignored build output, the private Gradle home and the memo cache removed; the Gradle seed stays), 2026-10-02, 4 cores with a quota of 2. "Pressure" is `avg60` of `/proc/pressure/cpu` before and after the run: another container's work, which cannot be held steady, so read the CPU column and use the wall column only against its pressure. The budget of the gate was lifted for the cold runs below (a local edit of `BUDGET_GATE`, not committed: the runs at pressure 60 to 90 % do not end in 600 s), which is why the wall times may exceed 600.

**t0 on a host commit** (`--host-commit`: a fresh container, the tree changed in `docs/notes` and `plan/`, the commit before it had passed t0):

| | total | Gradle test | install | host pressure |
|---|---|---|---|---|
| before (`05642d6`) | 45.2 s | 39.1 s | 0.6 s | 80 to 89 % |
| before, an earlier run | 29.4 s | 26.4 s | 0.3 s | 20 % |
| after | **6.5 s** | 0.0 (memo) | 0.6 s (from the store) | 46 to 50 % |
| after, the second t0 on the tree | 4.7 s | | | |

A commit that does change Java still has to run the tests of the modules it reaches (the build cache covers the rest); `make t0` after a change to `build-logic/` or `gradle/` runs the whole smoke differential (`achates affected`: everything affected), 40 to 50 s at load 18 and over 60 s twice before it passed on the memo it had filled.

**Cold gate** (`--tier gate`):

| Run | state | wall | CPU s | pressure | second run |
|---|---|---|---|---|---|
| before (`05642d6` + the CPU column) | Gradle cache hit | 453.5 s | 870 | 4 to 65 % | 13 s |
| after | Gradle cache hit | 552 s | 815 | 82 to 70 % | 17 s |
| before | Gradle cache miss | 766 s | 1,129 | 74 to 68 % | 32.7 s (limit 30) |
| after | Gradle cache miss | 652 s | 1,100 | 63 to 67 % | 19.6 s |

The CPU is the comparable column: -6 % and -3 %, where the sets (52 %) and the model's own work (differential run, conformance, packages: 30 %) are not touched. Wall at load 8 is CPU divided by the cores the host gives the container, 1.5 to 1.9 in these runs: **the cold gate is under 450 s only if it gets about two full cores (815 / 2 = 410 s), and at 1.5 cores it is 540 s.** Two earlier runs at host pressure 90 % did not end inside 600 s at all (one failed on `JvmRunnerTest`, one on the budget).

## What is left, and why 450 s at load 8 is not reached

- **The CPU is the work.** More than half of it is the 17 review sets, which are the reviewers' files (`tests/fixtures/review/**` is not a builder's path); each is a re-implementation checked against the JVM (random programs, 82 patches, Lean spikes) and none of what it spends is overhead the gate adds (M2-T1d alone: 60 CPU s, the same as in the gate). Next come the differential run, conformance and the packages, which are the checks. To get under 450 s at 1.5 cores the gate would need about 675 CPU s; this change took 55 (cache hit) and 29 (miss) off.
- **Options that do reach it, for a person or the architect:** (a) run the gate's container with more than two cores (`ACHATES_DOCKER_ARGS="--cpus=4"`, RUNBOOK): 815 CPU s are 205 s of wall on four free cores and 270 s on three; (b) give the sets a CPU budget each (`STATUS.md`, "Needs a human"): M2-T1d and M2-T1a are 15 % of the gate between them; (c) narrower keys for the sets, which does not shorten a cold gate but most merge gates: a set key now holds every file but the documents, so any change to Java or Lean reruns all 17; keyed by what each reads (`frontend/`, `generator/`, `lean/`, the CLI's inputs when `bin/achates` is named) the seven sets that, by a rough `grep`, name neither a Java module nor the CLI (M0-T3b, M0-T4, M0-T5, M0-T6, M1-T1a, M1-T3, M2-T3a) would skip a Java-only merge: about 120 CPU s. Proved the way the document keys are (the deep tier, a copy without the paths): not done here, since it changes every set's key and what "passed before" means for them.
- The timed set (M1-T4b) fails when the host is loaded; making it measure CPU time or scale its budgets by a calibration run is the reviewer's (`STATUS.md`).
- `HarnessTest` and `BatchProcessTest` still hold per-call limits of 100 to 1,000 ms; they passed at load 18 to 27 except the one above.
- AppCDS for the CLI (0.73 to 0.47 CPU s for `--version`, measured with `-XX:+AutoCreateSharedArchive`) would save about 0.3 CPU s for each of the 240 CLI starts of a gate (6 %); not done: the archive has to be written once, by the install, and checked against the install's path.
- The numbers above come from one container and a host nobody could hold steady; a rerun at another time will differ in wall and little in CPU.
