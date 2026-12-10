# M5-T8-f1: the redesign after step 0, round 1 (architect, 2026-10-10)

Round 1 (`docs/reviews/M5-T8-f1.md`, X1) showed that Gradle 8.10's JUnit XML names a result by its JUnit display name alone,
so F3's entry checks had no decision procedure over F2's input, and a zero-invocation template or an empty factory was masked by
its siblings. The brief: judge "every selected test has a passed result" from something the JUnit Platform itself identifies
uniquely, not from names. This note records what was measured for the redesigned form R1 to R6 (`plan/M5-tasks.md`, "M5-T8-f1";
decision "M5-T8-f1, the redesign"). The scratch lives under `build/rv8f1-arch/` (not committed): a copy of the reviewer's stand-in
consumer with a recorder on the `deep` task's class path, a selection task, and a judge of about forty lines of Python. Gradle 8.10,
JUnit 5.14.4, offline, as the probes.

## What the platform identifies uniquely

- **Unique ids.** Every identifier of a `TestPlan` has a `UniqueId`, hierarchical by segments (`[engine:junit-jupiter]/[class:p.Params]/
  [test-template:p(java.lang.String)]/[test-template-invocation:#1]`), and the plan is keyed by it. Run-time children of a
  discovered leaf extend the leaf's id: `[test-template-invocation:#n]`, `[dynamic-test:#n]`, `[class-template-invocation:#n]/[method:m()]`.
  The two overloads of round 1's N3 are `[test-template:t(p.Overloads$A$X)]` and `[test-template:t(p.Overloads$B$X)]`: distinct.
- **Where they can be read.** Not from Gradle: its XML carries the display name, its binary results the legacy reporting name, and
  its `TestDescriptor` neither (round 1's "What would hold"). Not from counts: templates, factories and class templates are
  containers at discovery, with no children (N1), so discovery gives no count for them. From the platform's `TestExecutionListener`
  API, which delivers every `executionSkipped` and `executionFinished` with the `TestIdentifier` and a `TestExecutionResult`
  (`SUCCESSFUL`, `ABORTED`, `FAILED`). A listener on the test runtime class path, named in
  `META-INF/services/org.junit.platform.launcher.TestExecutionListener`, is registered by `LauncherFactory` (auto-registration is
  on by default) in the launcher Gradle's worker creates: measured below, the recorder fires under Gradle 8.10 with nothing but the jar
  on the task's class path.
- **The platform's own writer** (`junit-platform-reporting`, the Open Test Reporting events XML, which carries `uniqueId`) is not in
  the offline Gradle cache (`org.junit.platform` holds `commons`, `engine` and `launcher` only; no `org.opentest4j.reporting`), and the
  gate runs offline. A transcribing listener of our own, about forty lines, needs nothing new.

## The recorder and the judge of the scratch

- `achates.deep.Recorder implements TestExecutionListener`: at `testPlanExecutionStarted`, opens `<record dir>/<uuid>.tsv` with
  `CREATE_NEW` (the directory from the system property `achates.deep.record`); writes `plan\tstarted`; per event
  `event\t<TEST|CONTAINER>\t<status>\t<unique id>`, flushed per line; `plan\tfinished` at the end. `executionSkipped` is written as
  `SKIPPED`. Nothing else: no name, no display name, no reason, no throwable (the throwable is what Gradle's listener could not report).
- The `deep` task: `classpath = test runtime class path + recorder.jar`; `systemProperty("achates.deep.record", <build>/test-results/deep/record)`;
  `outputs.dir(record dir)`; `doFirst { delete(record dir) }`.
- `select` (JavaExec on the test runtime class path): the reviewer's `Discover.java` reduced to the plan's leaves, by unique id.
- `judge.py <selection> <record dir> <gradle exit>`: entries are the leaves below the engine root; a result is a `TEST` event at or
  below an entry's id (segment prefix); red when an entry has no result, any event is not `SUCCESSFUL`, a `TEST` event is at or below no
  entry or more than one, Gradle's exit is not 0, or the selection is empty.

## The reviewer's probes against the redesign

| Mode (round 1) | Selection | Record | Verdict |
|---|---|---|---|
| `shapes` | 15 entries: 7 methods (one in `p.Outer$In`, one `pretty method`), 2 factories, 4 templates (the two overloads among them), 1 class template | 36 events, 17 `TEST`; `plan finished`; exit 0 | **red**: `BeforeAllAbort.neverRuns()` has no event at all (JUnit delivers none to a child of a container whose `@BeforeAll` aborts; the XML's `skipped` there was Gradle's); `Factories.emptyFactory()` finished `SUCCESSFUL` as a container with no `TEST` below it; `Skips.aborted()` `ABORTED`; `Skips.disabled()` `SKIPPED`; the container `p.BeforeAllAbort` `ABORTED`. Not red: the overloads (two entries, one invocation each), `p.ParamClass` (one entry, `[class-template-invocation:#1]/[method:m()]` and `#2` below it), `p.Outer.m()` under `[method:m()]` whatever its display name, `Factories.fullFactory()` with `[dynamic-test:#1]`, `#2` |
| `zero` | `+ TwoTemplates`: two template entries | `everyMethodAgrees` has invocations `#1`, `#2`; `verifiesNothing` finished `SUCCESSFUL` as a container, nothing below it; exit 0 | **red** on `verifiesNothing(java.lang.String)`: entry without a result. X1 is closed |
| `listener` | `+ ListenerThrow`: two method entries | `passesAfter()` `SUCCESSFUL`; **no event for `failsUnreportably()` reached the recorder**; the class container `FAILED`; exit 1 | **red** three ways: the entry has no result, a container is not `SUCCESSFUL`, exit 1. The platform's notification of that test's result never came (the reporting of the throwable aborted the method's completion; the class finished `FAILED`); the recorder's silence is red by construction |
| `halt` (`HaltH`, `HaltE`) | 16 entries | 6 events, through `p.Factories`; no `plan finished`; exit 0 both | **red**: the halting test and the 9 entries after it have no result. The file is complete to its last flushed line |
| `filter` (`--tests p.Plain`) | the 15 of `shapes` | 1 `TEST`, 3 events | **red**: 14 entries without a result |
| `stale` (`Stale.java` removed, selection recomputed, run again) | 14 entries | the record directory holds one file, of this run; no `Stale` line (the task emptied it) | the removed test is in neither side |
| cache (`org.gradle.caching=true`; run, `clean`, run) | — | the second run is `FROM-CACHE` and restores the record directory with the same file | judged the same as the first |
| `load` (`Ref` with its superclass absent at run time) | the selection task exits 1: `TestEngine with ID 'junit-jupiter' encountered a critical issue during test discovery`, `ClassSelector [className = 'p.Ref'] resolution failed` | — | the step fails at the selection, as round 1's P5 |
| green (the `shapes` copy without `BeforeAllAbort`, `Skips`, `emptyFactory`) | 10 entries | 14 `TEST` events, 30 events, `plan finished`, exit 0 | **ok**: entries=10 results=14 passes=10 |

## What the builder should know

- **Where the recorder lives** is the builder's choice, under two constraints: it is on `deepTest`'s class path only (so `test`'s and
  `gateTest`'s inputs, hence T0's and the gate's cache keys, do not change), and it is built by the build (no checked-in jar). One small
  module can hold the recorder, the selection's main class and the judge's; the selection needs `junit-platform-launcher`, which every
  module's test runtime class path has (`testRuntimeOnly`).
- **The selection task** (`deepSelection`, say) reads `deepTest`'s `testClassesDirs`, `classpath` and `JUnitPlatformOptions` (include
  and exclude tags, include and exclude engines) from the task object. `Test.filter` patterns and the task's include and exclude
  patterns are not modelled: a module that set one would have entries without results, red, never wrongly ok (round 1's N2; none does).
- **An empty selection** is a module with no deep test (14 of the 20 modules today; `generator` has 4, `frontend/structure` 16 tags).
  Its record is empty too (one file with `plan started`, the engine's `SUCCESSFUL`, `plan finished`). The floor is over the step: the
  union of the selections of the modules it ran is not empty.
- **Unique ids are text** the platform percent-encodes (`UniqueIdFormat`), so `/` inside a segment's value is escaped and the segment
  split is safe; the id is the line's last field, so a tab inside it (none seen) cannot shift the status.
- **The three `main`s** and the row: the row prints modules, entries, results, passes, then the first entry without a pass or the first
  event that is not `SUCCESSFUL`, as in the `RED` lines above.
- **Plants for `--prove-deep-verdict`** that this scratch already showed: a pass; a failure (`FAILED`); an aborted assumption
  (`ABORTED`); `@Disabled` (`SKIPPED`); `Runtime.halt(0)` and `System.exit(0)` (no event, exit 0); the listener-throw shape (no event,
  container `FAILED`, exit 1); a template with one failing invocation (one `FAILED` below the entry); `--tests` below the selection
  (entries without results); a zero-invocation template and an empty factory (container `SUCCESSFUL`, no `TEST` below); a stale record
  file (the task empties the directory). A `@BeforeAll` that aborts (no event for its children).
