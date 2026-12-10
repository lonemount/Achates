# M5-T8-f1: the second redesign after step 0, round 2 (architect, 2026-10-10)

Round 2 (`docs/reviews/M5-T8-f1.md`, "Step 0, round 2") rejected R1 to R6 on X2, X3 and X4. The brief asked for X1 to X4 to be read
as one list: name the class each falls in, remove each class's cause rather than the cases, say why no further member can exist
from the JUnit Platform's and Gradle's own behaviour, and what the form leaves outside. The result is R1 to R7 and the classes K1 to
K4 (`plan/M5-tasks.md`, "M5-T8-f1"; decision "M5-T8-f1, the second redesign"). This note records what was read and measured.

## The platform's and Gradle's behaviour the arguments rest on (javap on the pinned jars)

Gradle 8.10 (`/cache/gradle/wrapper/dists/gradle-8.10-bin/.../lib/plugins/gradle-testing-junit-platform-8.10.jar`) and JUnit
Platform 1.14.4 (`junit-platform-launcher`, `junit-platform-engine` from the offline cache; no sources jars, so bytecode only):

- **One execution per worker JVM.** `JUnitPlatformTestClassProcessor$CollectAllTestClassesExecutor.execute(String)` loads each
  class it is sent, skips inner classes (`isInnerClass`) and classes nested in an `Enclosed` runner, and adds the rest to a list.
  At `stop()`, `processAllTestClasses()` builds one `LauncherDiscoveryRequest` from the list and calls `Launcher.execute(request,
  gradleListener)` once. Under `--test-dry-run` (`JUnitPlatformSpec.isDryRun()`) it calls `Launcher.discover` and reports a dry run
  to Gradle's listener only: no plan executes, so no recorder hears `testPlanExecutionStarted`.
- **A container ends after its children.** `NodeTestTask.execute()`: `prepare`, `checkWhetherSkipped`, `executeRecursively`,
  `cleanUp`, `reportCompletion`. `executeRecursively` reports `executionStarted`, then runs `before`, `Node.execute` with a
  `DefaultDynamicTestExecutor` (which reports `dynamicTestRegistered` and submits each dynamic child), `invokeAll` over the
  discovered children, `awaitFinished` on the dynamic ones, then `after` (`@AfterAll`). Only then does `reportCompletion` report
  `executionFinished` (or `executionSkipped`).
- **The plan's end is the last event.** `EngineExecutionOrchestrator.execute(InternalTestPlan, …)`: `testPlanExecutionStarted`,
  then the engines (or JUnit's own dry run), then `testPlanExecutionFinished`. It has no exception table, so an error that unwinds
  the execution never reaches the end. `executeEngine` catches what an engine throws, calls
  `UnrecoverableExceptions.rethrowIfUnrecoverable` first, and only then reports a recoverable failure as the engine's.
- **Listeners.** `CompositeTestExecutionListener.notifyEach` calls each listener inside its own catch. It rethrows unrecoverable
  errors and logs the rest, so one listener's recoverable exception does not keep the event from the others. Started events go
  in registration order (`IterationOrder.ORIGINAL`), finished events and the plan's end in reverse (`REVERSED`).
- **JUnit's dry run** (`junit.platform.execution.dryRun.enabled`): the orchestrator's visitor reports each container started and
  finished `SUCCESSFUL`, and each test `executionSkipped` ("JUnit Platform dry-run mode is enabled").
- **Ids.** `TestPlan.addInternal` keeps identifiers in a map keyed by `UniqueId` (`containsKey` on add).

## The stand-in

`docs/notes/m5-t8-f1-round3/`, run as `docs/notes/m5-t8-f1-round3/probes3.sh all`. It copies the reviewer's set
(`tests/fixtures/review/M5-T8-f1/`) to `build/rv8f1-arch3/set*` and lays over it:
- `Recorder.java` (R2): about sixty lines. The caller test at `testPlanExecutionStarted` takes the first frame outside
  `org.junit.platform.`, `java.`, `jdk.`, `sun.` and the recorder; that frame must be in Gradle's
  `org.gradle.api.internal.tasks.testing.junitplatform.`. Then the plan's start, `registered`/`started`/`skipped`/`finished`
  lines and the plan's end, each one write under a lock, flushed, and nothing after a failed write.
- `Select.java` (R1): the reviewer's, which now lists every root and the number of class files read.
- `judge3.py` (R4 (a) to (h)).
- `plants/`: `ClassTemplateZero`, `FactoryEmptyContainer` (K4's members one level down), `NesterDeep` (a deep test that runs the
  module's deep class in a launcher of its own; with `-Dnester.halt=true` it then ends the JVM with status 0).

Before each Gradle run the driver deletes the copy's selection and record, as R3 says the step does. `expected.txt` is the record
of the run below: 2026-10-10, 04:36 to 04:46 UTC, 1-minute load 44 then 35 on 4 CPUs, about 10 minutes. On a quiet host the same
modes took about 6 minutes.

The caller every record names is `org.gradle.api.internal.tasks.testing.junitplatform.JUnitPlatformTestClassProcessor$CollectAllTestClassesExecutor`.

## Verdicts

| Mode | What | Round 3 |
|---|---|---|
| `green` | round 2's control: 12 entries (templates, a repeated test, a class template, a nested class, a display-named method, two overloads with one legacy name, a factory, a dynamic container, an array parameter) | **ok**: 1 file, 88 lines, 16 passing tests |
| `round1` | `shapes` | **red**: `BeforeAllAbort` `ABORTED` and its child without an end; `Skips` `ABORTED` and `SKIPPED`; `emptyFactory()` a container that ran no test |
| | `shapes --tests p.Plain` | **red**: 14 entries without an end |
| | `zero` | **red**: `verifiesNothing(String)` ran no test |
| | `listener` (M5-T1b's shape) | **red**: `failsUnreportably()` started and never ended; its class `FAILED`; exit 1 |
| | `halt`, `exit` | **red**: no plan end; the halting test, its class and the engine started and never ended; the classes after it without an end |
| `stale` | a class removed after a run | **ok**, and the removed class is in neither file |
| `load` | a deep class that cannot load | **red**: the selection fails (critical discovery issue); exit 1 |
| `late` | X2: `LateTemplate`, `LateFactory`, `LateClassTemplate`, `LateAfterAll` (status 0 after each entry's first pass); `ZLast` beside the green copy | **red** each: no plan end; the second invocation (or the class, for `@AfterAll`) started and never ended |
| | `LateUnreportable` (M5-T1b's throwable in a second invocation) | **red**: invocation `#2` started and never ended, though the plan ended; the template `FAILED`; exit 1 |
| `oom`, `kill` | the second invocation throws `OutOfMemoryError`, or the JVM is killed | **red**, and red again with Gradle's exit read as 0: the record is red by itself (round 2's N7) |
| `union` | X3: `p.Same` in modules `a` and `b`; `b`'s JVM ends with status 0 | **red**: `b`'s file has no end, and `b`'s entry has no end of its own |
| `disabled` | X4: a passing run, then `Plain.ok()` fails and `deep { enabled = false }`; then `-m`; then `-x deep`; then a real run | **ok**, then **red** (no record; the selection read 12 class files), **red** (no selection), **red** (no selection), **red** (`FAILED`, exit 1) |
| `cache` | the step's deletion with `org.gradle.caching=true` | **ok** both times: `> Task :deep FROM-CACHE`, the same file. Without the deletion the task is `UP-TO-DATE` and keeps the earlier outputs, X4's mechanism |
| `nested` | round 2's N1: a deep test runs a launcher over a class that is not deep | **ok**: one file, the worker's; the nested plan leaves none (round 2's text: red at every run) |
| | the same over the module's deep class `p.Plain` | **ok**: one file |
| | the same, then the JVM ends with status 0 | **red**: the worker's file has no end |
| `issues` | round 2's P5 and N2 | **red**: WARNING issues fail the selection |
| `empty` | a module with no deep test | alone **red** by the floor (h) only; beside the green copy **ok**. Its file: plan start, the engine root's start and `SUCCESSFUL` end, plan end; the root is a root of the selection, not an entry |
| `vacuity` | K4 one level down: a class template whose zero-invocation template sits beside a passing method; a factory whose dynamic container is empty | **red** each by (g) |
| `r2vacuity` | the same two plants under round 2's text, with the reviewer's own recorder and `judge2.py` | **ok** under R3 and under the reviewer's X2 repair: members of X1's class that the case repairs did not reach |
| `dryrun` | Gradle's `--test-dry-run`; JUnit's `junit.platform.execution.dryRun.enabled=true` | **red**: no record; tests `SKIPPED` and every template, factory and class template a container that ran no test |
| `deactivate` | `junit.platform.execution.listeners.deactivate=achates.deep.*` | **red**: no record |

## What the builder should know

- **The caller test** is the recorder's only reading of Gradle's internals: a package name, pinned with Gradle by
  `versions.toml`. A Gradle that moved the class would leave no file, so every module would be red and the self-test would show it
  at once. It is never wrongly `ok`. Do not replace it with a nesting counter: a plan run before the worker's (a discovery-time
  hook), or in another class loader, would be at depth 0.
- **Lines.** About three per identifier (a registration, a start, an end). `:frontend:structure`'s templates and factories add a
  few hundred lines at most. Write each line in one call under a lock: Jupiter's parallel mode, though off here, calls from
  several threads.
- **The deletion** is the step's, in `scripts/gate.sh`, before `./gradlew` and before `deep_modules`' Gradle call, for every
  module in the list. A failed `rm` fails the step. `deepTest` may still empty its directory in `doFirst`; that is harmless.
- **Empty modules.** All 20 modules have test sources today, so every `deepTest` starts a worker and leaves a whole file with the
  engine root's start and end. The judge's "unless its selection read no class file" covers a module without test classes
  (`NO-SOURCE`).
- **(e) and the roots.** A container line above every entry is either an ancestor of an entry (a class, a nested class) or a
  root of the selection's plan (`[engine:junit-jupiter]`). Read the roots from the selection; do not hard-code the engine.
- **(g) on this checkout.** No deep test has a dynamic container or a zero-invocation template; the four templates and
  factories of `:frontend:structure` yield at least one test each.
- **Plants already shown** by this stand-in and the reviewer's, for `--prove-deep-verdict`: every row of the table above.
