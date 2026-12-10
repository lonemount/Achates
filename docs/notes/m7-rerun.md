# M7-rerun: the gate always runs the Gradle tests (builder's notes)

Plan: `plan/M7-tasks.md`, "M7-rerun"; decision "M7-rerun". Gradle 8.10 (`gradle/wrapper`). Rule 1's step 0 was waived by the person (2026-10-24, "waive"; `STATUS.md`).

## What was built

- `scripts/gradle-gate.init.gradle`: passed by the gate's Gradle command alone (`gradle_build` in `scripts/gate.sh`). For `tasks.withType(Test)` of every project of every build the script applies to (rule, no names): `outputs.upToDateWhen { false }` and `outputs.doNotCacheIf(...) { true }`. In the top-level build it also writes `build/gate/test-tasks.txt` (the Test tasks of the graph, when it is ready) and `build/gate/test-outcomes.tsv` (path, TAB, outcome, at each task's finish).
- `scripts/gate.sh`: `check_test_outcomes` (`--check-test-outcomes`), run after `--check-gradle-reads` in the same locked command; `tier_gate` starts "gradle build" with `bg_begin_always`; the self-test cases (fabricated files, no Gradle); the comment of `gradle_build` states the paths and the non-paths.
- `scripts/gate-install-test.sh`: its pin of the gate build's command line follows the new command (exact equality, as before).
- `docs/testing.md`: the gate row and "Why a second gate run is fast".

## APIs inspected (Gradle 8.10)

The outcome comes from `BuildEventsListenerRegistry.onTaskCompletion` with a `BuildService` that is an `OperationCompletionListener`; the registry is injected with `objects.newInstance` of an interface with an `@Inject` getter, from `gradle.rootProject { }` of the init script. No deprecation warning at `--warning-mode all`. Read on a scratch project (Test tasks with a fake class file, three runs, the build cache on) and on the real build:

| `TaskFinishEvent.result` | the script's outcome |
|---|---|
| `TaskSuccessResult`, `isFromCache()` | `FROM-CACHE` |
| `TaskSuccessResult`, `isUpToDate()` | `UP-TO-DATE` |
| `TaskSuccessResult`, neither | `EXECUTED` |
| `TaskSkippedResult`, `getSkipMessage()` is `NO-SOURCE` | `NO-SOURCE` |
| `TaskSkippedResult`, any other message (`onlyIf`, `enabled = false`) | `SKIPPED` |
| `TaskFailureResult` | `FAILED` |
| any other result class | `UNKNOWN` (the check refuses it) |

Without the switch (a copy of the script with the `allprojects` block removed): the second run of a task reads `UP-TO-DATE`, and a run in a fresh project directory with the same inputs reads `FROM-CACHE`. With the switch, in both situations the task reads `EXECUTED` (the cache entry is neither read nor extended). A Test task of a failing build is `FAILED`; the build's non-zero exit ends the step before the check.

`gradle.parent == null` selects the top-level build: `build-logic` (an included build) records nothing; its Test tasks, if any, would still execute under the switch.

## Sweep of the review sets (the plan's item 5)

The two files are under the checkout's root `build/gate/`, which `.gitignore` (`**/build/`) leaves out of every tree key. No `tests/fixtures/review/*` set reads or counts files under the root `build/` of the checkout: the nearest are `M5-F3b-f2` (`find . -path ./build -prune`, which skips it), `M5-mutdeep-f2/probes2.sh` (`-path "$repo/build"` pruned) and `probes3.sh` (`build/` of a scratch root the probe makes itself). The sets that start Gradle (`review_kind` gradle) run in their own copies.

## What the first gates found (builder, 2026-10-24, lane T)

- **Attempt 1** (`make gate`, 5 m 52 s, stopped): the "gradle build" step failed in `:frontend:conformance:test`, `BatchProcessTest.aProcessThatNeverStartsAnswersNothingAndEveryRowIsACrash` (line 131, `r.stderr().contains("oops")`: `expected: true but was: false`), 1 of 210 tests; the outcome check never ran. The same test failed in `docs/runs/m6-flake6.md` (run 11) and `docs/notes/m6-flake5.md` ("not counted green", "unrelated"): a known race in `BatchProcess.attempt` (the stderr drain thread's `join(1000)` after the process has exited), outside this task and not fixed here. It matters here because the gate now executes every test each time, so the flake no longer hides behind a cache hit: see `STATUS.md`, "Needs a human".
- **Attempt 2** (`make gate`, 11 m 30 s): "gradle build" ok (643.1 s; every test executed), but `tests/fixtures/review/M6-S1-f4` failed its checks 1 and 3: its route stand-in (`tools/route.sh`) records the environment of a `bg_begin "gradle build"` call and defines `bg_begin_always` as a no-op, so a step started with `bg_begin_always` left no record. The step is now spelled `BG_ALWAYS=1 bg_begin "gradle build" ...`, which is what `bg_begin_always` does. The set then also read the gate's words wrongly (checks 9a, 9b, 9e): `tools/keys.sh` takes the row's words from a command that starts with `./gradlew `, and a leading `rm -rf build/gate &&` made it read the row's `--init-script` as one the wrapper adds. The `rm` is gone; the init script empties both files when the root project is loaded instead. With both repairs the set passes alone (`all ok`), and so do M5-T10a, M5-T10b, M6-flake6, M6-flake8, C1-S2-f2, M3-T12 and M3-T3b, the other sets that read `gate.sh` (alone, not in a gate).
- **Not run, read from the code: `M6-S1-f4`'s deep check 10b** (`--deep` only). Its stand-in checkout (`tools/keys.sh`, `standin`) holds the wrapper's files, `scripts/gradle-env.sh`, `scripts/gradle-reads.init.gradle` and the wrapper's own init scripts, and runs the gate's words there; those words now pass `--init-script scripts/gradle-gate.init.gradle`, a file the stand-in lacks, so Gradle stops there ("the specified initialization script does not exist"). The set is the reviewer's (`tests/fixtures/review`): one `cp scripts/gradle-gate.init.gradle "$co/scripts/"` in `standin`.
