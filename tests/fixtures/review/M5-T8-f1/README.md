# Review set M5-T8-f1: reviewer step 0 (rounds 1 to 3)

Probes of the form F1 to F4 of `plan/M5-tasks.md`, "M5-T8-f1" (the deep step is `ok` only when every selected test passed,
judged from the `deepTest` task's JUnit XML against a selection discovered before the run). No product code exists: the
probes run a stand-in consumer, a Gradle project shaped like a module's `deepTest` (the `deep` tag, the test source set's
classes and runtime class path), under the checkout's `gradlew` (Gradle 8.10, JUnit 5.14.4, offline). The verdict, the
finding and what each probe showed are in `docs/reviews/M5-T8-f1.md`, "Step 0, round 1".

**A gate set since the reviewer step on the builder's diff** (the last section below): `run.sh` judges pinned records of the real
step with the branch's judge and drives the branch's recorder without Gradle. The probes of rounds 1 to 3 (`probes.sh`, `probes2.sh`,
`probes3r.sh`) and of the diff review (`probes4.sh`) run Gradle and are not part of `run.sh`.

| File | What it is |
|---|---|
| `probes.sh <mode> [root]` | the driver: `all` runs every mode in order (nine small Gradle builds, about 3 minutes); copies of the consumer go under `build/rv8f1/` |
| `consumer/` | the stand-in: `build.gradle.kts` (the `deep` task, the `discover` task), `settings.gradle.kts`, and under `src/test/java/p/` one class per shape |
| `consumer/src/test/java/p/Discover.java` | F1 as the reviewer reads it: the JUnit Platform's discovery with one class selector per class file of the task's classes directories and the task's tag filter; prints each identifier's type, legacy reporting name, display name and unique id |
| `consumer/plants/` | shapes a mode adds to a copy: `ListenerThrow` (M5-T1b's), `HaltH` and `HaltE` (a JVM that ends with status 0), `TwoTemplates` (a zero-invocation template beside a full one), `load/Ref.java` with `helper/h/Helper.java` (a class that cannot load at run time) |
| `tools/cases.py <dir>` | every `testcase` of Gradle's XML files: class name, name, and the child elements (the result) |
| `tools/BinRead.java <binary dir>` | Gradle's binary results (`results.bin`, `TestResultSerializer`): each result's `name` beside its `displayName` and result type; compiled against the Gradle distribution's jars |
| `expected/step0.txt` | the output of `probes.sh all` in this session: a record, not a pin (display names carry identity hashes, and the halting runs race) |

| Mode | Question of the task's step 1 | What it shows |
|---|---|---|
| `shapes` | which result belongs to no entry, or to two | the selection and the XML of every shape in `consumer/src`: factories, templates, a parameterized class, overloads with one legacy name, a nested class, display names, a disabled test, an aborted assumption, a class aborted in `@BeforeAll` |
| `bin` | the same | Gradle's binary results of that run: `name` is JUnit's legacy reporting name with the parent's (`fullFactory()[1]`, `p(String)[1]`, `m()[1]`), where the XML has the display name |
| `filter`, `stale` | F2: the XML "as Gradle left it" | a run with `--tests p.Plain`, and a run after a class is removed: Gradle empties the XML and binary directories at each execution |
| `listener` | which test ends without a pass and leaves the step ok | a failure whose throwable Gradle's listener cannot report: Gradle 8.10 writes `executionError` (failure) and `skipped`, exit 1 |
| `halt` | the same | `Runtime.halt(0)` and `System.exit(0)` from a test: Gradle exits 0, the test is `skipped`, the classes after it have no file |
| `zero` | which test ends without a pass and leaves the step ok | two deep templates in one class, one with zero invocations (`allowZeroInvocations`): JUnit passes it, the XML holds `[1] javac` and `[2] ecj` under the class and nothing of the other, the binary results name `everyMethodAgrees(String)[1]` |
| `load` | which selection misses a test the run runs | a deep test class whose superclass is absent at run time: `DiscoveryIssueException` in the judge (exit 1) and a failing engine in the run (exit 1) |

## Round 2: the redesign R1 to R6

Probes of the redesigned form (`plan/M5-tasks.md`, "M5-T8-f1", R1 to R6; decision "M5-T8-f1, the redesign"): the verdict from
the JUnit Platform's unique ids, a selection of the discovered plan's leaves before the run against a record of the run's
`executionSkipped`/`executionFinished` events. The stand-in is round 1's consumer in the redesign's shape, written from the text
alone (not from the architect's scratch). The verdict and the findings are in `docs/reviews/M5-T8-f1.md`, "Step 0, round 2".
Still no `run.sh`: the reviewer step on the builder's diff adds one.

| File | What it is |
|---|---|
| `probes2.sh <mode> [root]` | the driver: `all` runs every mode (about 25 small Gradle builds and one build of the checkout's test classes, about 20 minutes on a busy host); copies go under `build/rv8f1r2/` |
| `r2/build.gradle.kts`, `r2/settings.gradle.kts` | the redesign's shape: a `recorder` source set built into a jar on the `deep` task's class path alone; the record directory `build/deep-record` the task's declared output, emptied in `doFirst`; `deepSelection` (before `deep`) reading the task's class path, classes directories and JUnit Platform options from the task object into `build/deep-selection.tsv` |
| `r2/recorder/java/achates/deep/Recorder.java` | R2: `kind TAB status TAB unique id` per `executionSkipped`/`executionFinished`, one write per line under a lock, flushed; registered through `META-INF/services` |
| `r2/recorder/java/achates/deep/Select.java` | R1: one class selector per class file, the task's tag and engine filters; every identifier with no children (`leaf`; the engine root of an empty plan as `root`); every discovery issue with its severity (`issue`), and exit 1 on any unless `-Dissues=critical` |
| `r2/plants/` | the shapes the modes add: `Late*` (X2), `Same` (X3), `Nester` and `NestedOnly` (a launcher inside a deep test), `Issues` and `NotDeepIssue` (discovery issues), `FullFactory` and `Ids` (green shapes, ids with `%5B`) |
| `tools/judge2.py [--union] [--engine-leaf] --exit <rc> <copy>...` | R3 and R4 as the text says (each module against its own record unless `--union`), then the repair this round proposes for X2 (every entry and every identifier above it has its own finished event) |
| `tools/repo-selection.init.gradle.kts` | an init script that runs `Select.java` on every module of the checkout with its `deepTest`'s own class path and options (`repo` mode) |
| `expected/round2.txt` | the output of `probes2.sh all` in this session: a record, not a pin (file names carry pids and the host's order of directory entries) |

| Mode | Question of step 1 | What it shows |
|---|---|---|
| `green` | the control | 12 entries (templates, a repeated test, a class template, a nested class, a display-named method, two overloads with one legacy name, a factory, a dynamic container, an array parameter): `ok` under R3 and the repair |
| `round1` | round 1's shapes | `shapes`, `--tests p.Plain`, `zero`, `listener`, `halt`, `exit`: each red under R3 |
| `late` | which test ends without a pass and leaves the step ok | X2: a template's, a factory's or a class template's second invocation, or a class's `@AfterAll`, ends the JVM with status 0 in the class the worker runs last: Gradle exit 0, R3 `ok`, the repair red; `ZLast` does it in a 13-entry copy; M5-T1b's throwable in a second invocation fails the template (red) |
| `oom`, `kill` | the same, without status 0 | `OutOfMemoryError` in a second invocation, and SIGKILL: the record stops the same way, Gradle exits 1 (red by the exit code alone) |
| `union` | which result belongs to two entries | X3: `p.Same` in modules `a` and `b`; `b`'s JVM ends with status 0 at it. Each module against its own record: red. The union: `ok` |
| `disabled` | which line was not delivered by this run | X4: a green run, then `Plain.ok()` made to fail and `deep { enabled = false }`: Gradle exit 0, the selection recomputed, the record of the earlier execution: `ok`; the same as a dry run (`-m`); a real run: red |
| `predelete` | X4's repair | the record removed before Gradle starts: the same inputs restore it from the build cache (`FROM-CACHE`, the same file, `ok`); a disabled task leaves none (red) |
| `nested` | which line was not delivered by the platform's run of the plan | a deep test that runs a launcher of its own: the recorder writes that plan's events too (red here, by a result under no entry) |
| `issues` | which selection misses a test the run runs | deep `@Test` methods JUnit does not run (private, non-void, inner class not `@Nested`, static `@Nested`): WARNING issues, Gradle exit 0; red only because R1 fails on any issue. A non-deep class's issue fails the deep selection too (issues precede the tag filter) |
| `empty` | the empty selection | a module with no deep test: the plan's only identifier without children is the engine root |
| `repo` | R1 on this checkout | the selection of each of the 20 modules: 54 entries in 7 modules, no discovery issue |

## Round 3: the second redesign R1 to R7 and the classes K1 to K4

Probes of the second redesign (`plan/M5-tasks.md`, "M5-T8-f1"; decision "M5-T8-f1, the second redesign"). The stand-in is the
architect's (`docs/notes/m5-t8-f1-round3/`: R1 and R2 in `Recorder.java` and `Select.java`, R4 in `judge3.py`), laid over `r2/`.
The verdict and the notes are in `docs/reviews/M5-T8-f1.md`, "Step 0, round 3". Still no `run.sh`: the reviewer step on the
builder's diff adds one.

| File | What it is |
|---|---|
| `probes3r.sh <mode>...` | the driver: `all` runs every mode (about 25 small Gradle builds, about 6 minutes alone at load 15 to 28); copies go under `build/rv8f1r3/`; before each Gradle run it deletes the copy's selection and record, as R3 says the step does |
| `r3/standin/` | the architect's `Recorder.java`, `Select.java`, `judge3.py` and plants, copied unchanged from `docs/notes/m5-t8-f1-round3/` at `5007812b`, so that this set does not move when the notes do |
| `r3/plants/` | this round's shapes: `AHalt` (status 0 in the first class's own JVM), `ExitThread` and `ExitThreadZ` (a thread the test does not wait for ends the JVM), `ZeroClass` and `ONest` (a class template with zero invocations as the entry, and nested), `SkipInv` (an `InvocationInterceptor` that skips the body), `Icpt` (a `LauncherInterceptor`), `zz/Nesting.java` (a listener in `org.junit.platform.zz` that runs a launcher at the worker's plan start), `Other` (a second deep class) |
| `expected/round3.txt` | the output of `probes3r.sh all` in this session: a record, not a pin |
| `expected/round3-probes3.txt` | the output of the architect's `docs/notes/m5-t8-f1-round3/probes3.sh all`, rerun in this session: every verdict, line count and passing-test count equals the architect's `expected.txt` |

| Mode | Class | What it shows |
|---|---|---|
| `forks` | K1, K2 | `forkEvery = 1`: one whole file per JVM (12 files, 12 pids), `ok`; `AHalt` in its own JVM: its file cut, red; `maxParallelForks = 2`: 2 files, `ok` |
| `parallel` | K2 | Jupiter's concurrent mode: the green copy `ok`; `LateTemplate`, `LateFactory`, `LateClassTemplate`, `LateAfterAll` beside it each red |
| `exitthread` | K2's outside | a passing test's thread calls `System.exit(0)`: mid-plan red; after the plan's end `ok` (every test had passed) |
| `cachecut` | K3 | a cut record with Gradle exit 0 is stored; after the deletion `FROM-CACHE` restores it cut: red again |
| `platformlistener` | K1 | a listener in `org.junit.platform.zz` runs a launcher at the worker's plan start: a second whole file from the same JVM, naming Gradle's class as its caller; with `--tests p.Other` it stands in for `p.Plain`, which the worker's plan lacks: `ok` (without the listener: red). R3-N1 |
| `zeroclass` | K4 | a class template with zero invocations, as the entry and as a nested class template beside a passing method: red by (g) |
| `skipinv` | outside K4 | `InvocationInterceptor.Invocation.skip()`: `TEST SUCCESSFUL` with no body run, `ok` ("what a test body verifies") |
| `interceptor` | K1, the other side | a `LauncherInterceptor` sits between Gradle and the launcher: no file, red at every run |

## Reviewer step on the builder's diff (303ee896)

The builder's implementation (`frontend/deepverdict`: `Recorder`, `Select`, `Judge`; `build-logic`'s `deepSelection` and `deepTest`;
`scripts/deep-verdict.sh`) against round 3's probes, and R3-N1's rule as the person adopted it on 2026-10-09: one record file per
test JVM (its pid and start instant), a second file from the same JVM red. The verdict is in `docs/reviews/M5-T8-f1.md`, "Reviewer
step on the diff".

| File | What it is |
|---|---|
| `run.sh [<root>] [--power]` | the gate's checks (22, about 4 CPU s, one JVM at a time): `javac` of the branch's `Judge.java`, `Recorder.java`, `Select.java` with `tools/`, and of the plants the checks use; then `tools/Drive4.java` in one JVM. `--power` compiles a copy of `Judge.java` without the one-file-per-JVM line: plat2 and plat4 then read `ok` (round 3's verdict), every other check unchanged |
| `probes4.sh <mode>...` | round 3's probes through the real step: a scratch project under `build/rv8f1d/` includes the checkout's `build-logic` and a copy of `frontend/deepverdict`; each run is `scripts/deep-verdict.sh --project <scratch> :a [:b] -- --offline [args]`. `PROBES4_PIN=<dir>` keeps each run's selections, records and row (the source of `expected/pins/`) |
| `tools/Drive4.java` | (1) each `expected/pins/<case>/` laid out as modules and judged again: the row must equal the pinned `verdict` byte for byte; (2) the R3-N1 harness: each case's classes in a loader of their own (the thread's context loader), `Select` on them (equal to `deepSelection`'s pinned file), `ReviewWorker` runs the plan, the branch's `Recorder` writes, the branch's `Judge` must give the case's row |
| `tools/ReviewWorker.java` | the stand-in for Gradle 8.10's worker in `org.gradle.api.internal.tasks.testing.junitplatform` (the package the recorder's caller test trusts): one request of class selectors and the deep tag filter, one `Launcher.execute`; a narrower class list stands for `--tests` |
| `expected/pins/<case>/` | from `probes4.sh` at 303ee896 (Gradle 8.10, JUnit 5.14.4): `<module>/selection.tsv`, `<module>/record/*.tsv`, `gradle-exit`, `verdict` (the judge's row, the scratch path cut) |
| `expected/diff-review.txt` | this session's record: `probes4.sh` (first executions and the pinning runs), `run.sh`, `run.sh --power` |

| Case (`probes4.sh` mode) | Round 3 (stand-in) | The real step at 303ee896 |
|---|---|---|
| `green` | `ok`, 12 entries, 16 passing tests | `ok`, 12 entries, 1 file, 16 passing tests |
| `plat1`: the listener over `p.NestedOnly` (not deep) | red (e) | red (e), 2 files from 1 JVM |
| `plat2`: the listener over the module's deep `p.Plain` | `ok`, 2 whole files | **red (c), second file from worker JVM** |
| `plat3`: the same, `--tests p.NestedOnly` | red | red (a), Gradle exit 1 (no test matches the filter) |
| `plat4`: `p.Other` too, `--tests p.Other` (R3-N1) | **`ok`** | **red (c), second file from worker JVM** |
| `plat5`: plat4 without the listener, filtered, then whole | red (f), then `ok` | red (f) on `p.Plain`, then `ok` |
| `forks1`: `forkEvery = 1` (`--no-build-cache`) | `ok`, 12 files, 12 pids | `ok`, 12 files from 12 JVMs |
| `forks2`: `maxParallelForks = 2` (`--no-build-cache`) | `ok`, 2 files | `ok`, 2 files from 2 JVMs |
| `forkhalt`: `AHalt` in its own JVM, `forkEvery = 1` | red | red (c), its file has no plan end; the other 12 files from 12 JVMs |
| `two`: `:a` and `:b` in one step (the judge's set of JVMs spans modules) | - | `ok`, 2 files from 2 JVMs |
| `icpt`: a `LauncherInterceptor` | red, no file | red (c), no worker record |

The harness cases of `run.sh` are `green`, `plat2`, `plat4` and `plat5` again, with the branch's recorder under `ReviewWorker`
instead of Gradle's worker: the same rows (the pid and instant aside).

## Diff review, round 3: the record directory as a `PathProperties` location (19d75c78)

Round 2's F1: `deepTest`'s cache key held the record directory's absolute path. The fix passes it as `PathProperties`, with
`deepRecord` still a declared output. `review/M3-T12` pins the keys of emit's and structure's `deepTest`. Here the same property
goes through the real step and the judge. The verdict is in `docs/reviews/M5-T8-f1.md`, "round 3".

| File | What it is |
|---|---|
| `probes5.sh <mode>...` | modes `green` and `plat2`. Two scratch projects shaped like `probes4.sh`'s, X and Y, at paths of different lengths under a fresh `build/rv8f1r3p5.*`, share one Gradle home and so one local build cache. The real step runs on X, then on Y (`--offline --info`). Y's `:a:deepTest` must be `FROM-CACHE` under X's key, its rows the same as X's (the project path cut), and its selection and record byte for byte X's. The rows must be `green` `ok` and `plat2` red by the second file. `PROBES5_LOGIC=<dir> PROBES5_EXPECT=miss` is the control: round 2's `build-logic` (7f4b3ceb) must give different keys, and Y must run the tests itself. Not a gate set: two Gradle builds per mode, about 15 s with a warm daemon |
| `expected/diff-review-r3.txt` | this session's record: `probes5.sh` on the branch and the control, `run.sh` with and without `--power`, `review/M3-T12` with and without `--deep`, and main's deep-route checks on a trial merge |

## M5-T1-f1, step 1a4 (2026-10-11)

Since M5-T1-f1 `deepTest` gives the recorder its directory by the environment variable `ACHATES_DEEP_RECORD` (`Test.environment`),
and the recorder reads that variable (decision "M5-T1-f1, the tool JVM's arguments", item 5; L38.4: a harness setting is never a
JVM argument). A JVM cannot set its own environment, so `run.sh` starts `Drive4` with one `ACHATES_DEEP_RECORD` directory, which
`Drive4` empties before each harness case and whose files it moves to the case's `build/deep-record` after it; the recorder names
each file by its pid and a `nanoTime`, so the cases' records are the ones the property gave. `r3/plants/zz/Nesting.java` nests
only inside `deepTest`, so it now looks for the variable. A second JVM without the variable (`--absent`) runs the green case: the
recorder writes nothing and the judge is red (c), no worker record, as step 1a2 requires. The 12 pins are unchanged.
