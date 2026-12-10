# Review fixtures: M3-T12 (the trusted half of M2-budget4)

The diff under review (`docs/reviews/M3-T12.md`): `frontend/{emit,lift,structure}/build.gradle.kts`, 31 lines, the patch
`docs/notes/budget4-trusted.patch` applied as is. The tests' locations (`achates.spec`, `achates.lean.dir`, `achates.emit.m2`,
`achates.lift.reviewed`, `achates.lift.reviewed.m2`, `achates.structure.reviewed.m2`, `achates.repo`) move from
`systemProperty(...)` to `achates.convention.PathProperties` (a `CommandLineArgumentProvider` whose arguments are `@Internal`);
every `inputs.file/dir/files(...)` stays and gets `withPathSensitivity(PathSensitivity.RELATIVE)`.

**The property** (plan/M3-tasks.md, M3-T12; docs/notes/budget4.md section 3): no input of a test task is dropped, only made
path-independent. For every `Test` task of the three modules: what the tests read under the checkout is a declared input, by
content and relative path, so a change to any of it changes the key; the checkout's absolute path is in no key, so a result
one worktree stores is found by another; and every location still reaches the test JVM under its old name with its old value.

`run.sh [--deep] [<repo root>]`: the gate runs it without `--deep` (about 20 to 25 CPU s of its own processes: 15 Gradle
configurations of about 1.6 CPU s each in the client, the daemon's work apart; about 90 s wall alone). It starts Gradle, so the gate
queues it after its own Gradle build (`scripts/gate.sh`, kind `gradle`). `--deep` adds check 5.

**The tasks** (`expected/roots.tsv`): emit's and structure's `test`, `gateTest` and `deepTest`, lift's `test`. `gateTest` is M5-t0warm's
(the non-deep tests tagged `gate`; `test` depends on it unless `-Pachates.t0=true`), configured by the same `tasks.withType<Test>`
block, so it declares the same roots and is judged the same way; lift's build file configures `tasks.test` only, so lift's
`gateTest` and `deepTest` declare no root and are not judged. **Every probe passes `-Pachates.t0=true`**: it changes no key (the keys
with and without it were compared by hand, `docs/reviews/M5-T1c.md`, "The affected deep after M5-T8"), and without it the probe is not
the filtered one the set describes: `test`'s dependency `gateTest` is not on the command line, so the filter does not bind to it and it
runs the module's real gate tests, in the copy too. That is what failed on 2026-10-09 (M5-T1c's affected deep, `docs/notes/m5-t1c-deep-after-t8.md`):
M5-T1c added emit's first gate-tagged test, `ConstantsRunTest`, which builds the Lean runtime through `lake` with a 300 s limit; in the
copy, whose `lean/.lake` the set does not copy, every changed emit root made emit's `gateTest` rebuild the runtime cold, the limit was hit
under a load of 92 on four cores, `gateTest` failed, Gradle skipped `test` and `compare` reported its key missing. Since then `keys.py keys`
judges the end of every perturbation probe too (one "No tests found" per task, nothing stored), so a probe that ran a real test is a failure
of the set whether or not the test passed, and a missing key prints the probe's task lines (`diagnose`; `M3T12_KEEP=<dir>` keeps the log).

| file | what |
|---|---|
| `run.sh` | the driver: five checks, below |
| `tools/dump.gradle` | a Groovy init script: for every `Test` task in the graph, prints its `systemProperties`, the `-Dachates.*` arguments of `allJvmArgs` (what the test worker is started with, the argument providers included) and its declared output files. Not an input of any task |
| `tools/keys.py` | reads a Gradle log written with `-Dorg.gradle.caching.debug=true --info --max-workers=1` and judges each test task's key: the unnamed file properties `$1..$n` are exactly the roots of `expected/roots.tsv` (a directory: every regular file under it by its relative path; a file: its name), all `RELATIVE_PATH`, none `ABSOLUTE_PATH`; `jvmArgumentProviders.$k` appears as often as `expected/properties.tsv` says and with the same fingerprint in every task (the class, not its arguments); the JVM gets `-D<name>=<checkout>/<path>` for every `path` and `record` row and the `systemProperties` are exactly the `flag` rows (the regenerate flag), no value with a path separator; a `record` row's location is one of the task's declared output files; the run ended with one "No tests found" per task and stored nothing. `keys --filter` reads the keys of a perturbation probe and judges its end the same way. `compare` judges a perturbation: the tasks that declare the changed root have a new key, the others the old one |
| `tools/static-lines.sh` | the lines of a build file that declare inputs or pass properties, comments and indentation stripped |
| `expected/build-files.txt` | those lines of the three build files, as reviewed (the text of the diff) |
| `expected/roots.tsv` | the declared inputs per task: emit `test`/`gateTest`/`deepTest` six (the spec, `lean/AchatesExec/`, `AchatesExec.lean`, `lakefile.toml`, `lean-toolchain`, `src/test/resources/m2/`; `gateTest` two more since M12-T4c, `tests/fixtures/expected/ir/` and `…/lean/`), lift `test` three (the spec, `review/M1-T1a/`, `review/M2-T1a/`), structure `test`/`gateTest` three (the spec, `review/M2-T1a/`, `review/M3-T1a/`) and `deepTest` those plus `tests/fixtures/java/`, `tests/fixtures/kotlin/`, `STATUS.md` |
| `expected/properties.tsv` | per task: the `path` properties and their locations, the `flag` system properties, the `record` directory of emit's and structure's `deepTest` (M5-T8-f1, below), the number of `PathProperties` instances |
| `expected/test-literals.txt` | every `"achates.*"` literal under the three modules' `src/test`, each a location (`path`), the regenerate `flag`, a `tuning` integer with a default, a `marker` a child JVM sets, or a class or package `name` a test compares; the `path` ones must be exactly the `path` rows of `properties.tsv` for the module, both directions |

The checks:

1. **Static.** `static-lines.sh` on the three build files equals `expected/build-files.txt`; every `inputs.` line carries
   `withPathSensitivity(PathSensitivity.RELATIVE)`; no `systemProperty(` line carries a path, in the three build files or in
   build-logic's convention classes. The tests' literals are the pinned ones, and what they read is what the build file passes;
   the recorder's literals (`frontend/deepverdict/src/main`) are the `record` rows' names.
2. **The probe in the checkout.** Every task of `roots.tsv` run with `--tests achates.ReviewProbeNoSuchTest` (no such class)
   and `-Pachates.t0=true` (above): Gradle computes the key, prints its inputs, runs no test, fails on "No tests found" and
   stores nothing (a failed task is never cached; the filter is an input of the key too, so even a stored result would sit
   under another key). `keys.py check` judges the listing and the dump as above. The probe runs with `--no-configuration-cache`:
   a reused configuration skips the init script's hook and the dump is missing (seen on the second identical invocation in a
   checkout). After it, the checkout's test tasks are "failed previously" for Gradle and come `FROM-CACHE` on the next run
   instead of `UP-TO-DATE` (about one second).
3. **The copy.** The checkout copied to a temporary directory (no `build/`, `.git`, `.gradle*`, `lean/.lake`) and probed with
   the checkout's Gradle home (`ACHATES_GRADLE_SHARED=1` keeps `GRADLE_USER_HOME`; same daemon, no seed copy): every key is
   the same as in the checkout. This is the path independence the shared build cache needs.
4. **Each root changed in turn**, in the copy: a byte appended to one file under the root (the first by name), the probe,
   the file restored; `keys.py keys --filter` requires the probe to have run no test and stored nothing, `compare` a new key
   for exactly the tasks that declare the root. Twelve roots, twelve probes; a last probe shows the baseline keys again.
5. **`--deep`.** The real (unfiltered) `test` tasks of the three modules and the `gateTest` of emit and structure, in the
   checkout and in the copy, against the build cache: the keys are the same, and the copy's outcome (`FROM-CACHE`, or executed
   when the cache has no entry) is printed. Without `-Pachates.t0=true`, so `test` runs its `gateTest` first as in `make deep`.

**M5-T8-f1 (2026-10-10; `docs/reviews/M5-T8-f1.md`, "Reviewer step on the diff, round 2").** M5-T8-f1 gives every `deepTest`
a record directory (`plan/M5-tasks.md`, M5-T8-f1, R2: named by a system property of `deepTest`, the task's declared output),
configured in build-logic's `JavaModulePlugin`, not in the three build files. The inventory predated it, so the set's first run
against the branch (its merge gate) also reported the JVM argument as one no row names: that part was stale. Brought up, every
comparison as before: `properties.tsv` has a `record` row for emit's and structure's `deepTest`, delivered as M3-T12 delivers
every location (the JVM gets `-D<name>=<checkout>/<value>`; not in `systemProperties`, so not in the key; one more
`PathProperties` instance, so the `providers` rows are 2 and 3), and two checks are new: the location is one of the task's
declared output files (`dump.gradle` prints them), and the recorder reads exactly the `record` names. Check 1's two `while`
loops now read a process substitution: in a pipe, `fail` ran in a subshell and its count was lost (the three build files are
pinned by `build-files.txt` as well, so no failure went unreported there; the build-logic loop has no such pin).
What the branch (`f853a303`) does is not stale: `systemProperty("achates.deep.record", <absolute path>)` puts the checkout's path
in both `deepTest` keys, against property (b), which the set has pinned for these tasks since M3-T12. Measured: the branch fails
4 (the build-logic line; checks 2 and 3: the system property, the missing instance; the two `deepTest` keys differ in the copy);
a copy of the branch with that one line as a `PathProperties` instance passes every check; the same copy without
`outputs.dir(recordDir)` fails the output rule in checks 2 and 3, with every key still equal in the copy.

**Power** (by hand, 2026-10-03, a copy with three faults: lift's `achates.spec` back to `systemProperty(...)`, lift's
`inputs.dir(reviewed)` without `RELATIVE`, structure's `inputs.files(reviewedM2)` line removed; `expected/build-files.txt`
re-pinned to the mutant so the dynamic checks judge): check 1 reports the two lift lines; `keys.py check` reports `$2`
`ABSOLUTE_PATH` and the root `review/M1-T1a/` without a property, `systemProperties {achates.spec: /.../ir-spec.md}`, and
`review/M2-T1a/` without a property for both structure tasks; check 3 reports the lift key differing between the two paths;
check 4 reports that a change under `review/M2-T1a/` left both structure keys unchanged. 4 failures, exit 1.
**Power of the probe-end rule** (2026-10-09): the log of the old probe (without `-Pachates.t0=true`, emit's `gateTest` run for real
after a change to the spec, on a quiet host where it passed) judged with `keys --filter`: `5 'No tests found' lines ... expected 7`
and `:frontend:emit:gateTest: a cache entry was stored by the probe`; so the old shape fails the set even when the host is quiet.

What the set does not judge, by design: the inputs the tests read outside the checkout (the Lean toolchain and `lake` behind
`lean-toolchain`, the `ACHATES_CACHE` compile cache of structure's deep test, `D2SPIKE_OUT`), which were outside the key before
the change too (`docs/notes/m3-t12.md`); and Gradle's own file hash (not MD5 of the content: the set checks the file *sets*
and proves hash sensitivity by the perturbation, not by recomputing).

## M5-T1-f1, step 1a4 (2026-10-11)

Since M5-T1-f1 every link of the lifter reads L38.4's closed list over the test JVM's arguments, so `deepTest` gives M5-T8-f1's
record directory by the environment variable `ACHATES_DEEP_RECORD` (`Test.environment`; decision "M5-T1-f1, the tool JVM's
arguments", item 5), no longer by `-Dachates.deep.record` through one more `PathProperties`. The set follows the channel and
keeps the property: `expected/properties.tsv`'s `record` rows are now `environment` rows, and the `deepTest` `providers` rows
count the module's own `PathProperties` again (emit 1, structure 2); `tools/dump.gradle` prints the task's `ACHATES_`
variables, and `tools/keys.py check` requires `ACHATES_DEEP_RECORD=<checkout>/<dir>` in the task's environment, the directory
among its declared outputs and in no JVM argument; check 1 pins the recorder's `"ACHATES_*"` literals to the `environment` rows
and requires no `"achates.*"` literal in it (it reads no project property). The keys are still equal in a copy at another path,
and each declared root still moves exactly its tasks' keys.

## The census of the crash form (2026-10-12)

The change that gives the four failure types of the trusted components `internal()` adds a census test to each module
(R7/R11): it parses the module's `src/main/java` with the JDK's parser, so every `Test` task of each module declares that
directory as an input (`inputs.dir(catchSources).withPathSensitivity(RELATIVE)`, `tasks.withType<Test>`) and passes its
location as `ACHATES_CATCH_SOURCES` in `Test.environment`. The set's first run on that branch failed exactly there: the new
lines of the three build files, and a file property `$4`/`$7` of every task that matched no declared root. Not stale in the
property's sense: a new input, declared by content and relative path, and a location outside the key. Brought to the new form,
every comparison as before:
- `expected/build-files.txt` has the new lines; `tools/static-lines.sh` keeps the `environment(` lines too (on main's build
  files the output is the old pin byte for byte).
- `expected/roots.tsv` gives every task its module's `src/main/java/`; lift's `gateTest` and `deepTest` now declare that one
  root, so they are probed and judged too (9 tasks, 15 roots, 18 Gradle runs; about 33 CPU s alone).
- `expected/properties.tsv` has a `source` row per task; `tools/keys.py check` requires `ACHATES_CATCH_SOURCES=<checkout>/<dir>`
  in the task's environment, the directory among the task's roots and in no JVM argument. Check 1 requires each module's tests'
  `"ACHATES_*"` literals to be its `source` rows (structure's `ACHATES_CACHE`, outside the key by design, apart).
- Check 4 changes such a root by adding a file that is no `.java` file, so no compile task runs again: each moves exactly the
  keys of its module's tasks. Check 3: every key is the same in a copy at another path, so the environment's absolute path is
  not in a key.
The ir and own modules declare the same root the same way; this set judges the three modules of its review only.

**Round 2 of that review (2026-10-12).** Round 1's repair adds `ConstantExtractionAnswersTest` to the lift module's tests. Its own
class loader compares three `"achates.*"` literals, `"achates.lift."`, `"achates.lift.ConstantExtraction"` and
`"achates.lift.LiftFailure"`: a package prefix and two class names, no property. Check 1 failed on them alone. They are pinned in
`expected/test-literals.txt` with a new kind, `name`: not read with `System.getProperty`, not passed by the build file. No key
moved.

**M12-T4c (2026-11-03): the goldens as inputs of emit's `gateTest`.** That branch's `ClassDeclarationsTest` (gate) reads every
golden IR document and generated `Types.lean` under `tests/fixtures/expected/`, reaching the checkout through the parent of
`achates.spec` (no new literal, no new property), and its build file declares the two directories as inputs of `gateTest` alone,
RELATIVE (`tasks.named<Test>("gateTest")`). The gate on that branch failed check 1 (four lines) and check 2 (`$8`, `$9` of
`:frontend:emit:gateTest` matched no root), the set's intended refusal of an undeclared read's twin: a declared root the pins
do not hold. Re-cut: the four lines in `expected/build-files.txt`, the two roots in `expected/roots.tsv`; `properties.tsv`
unchanged. Check 4 now changes those two roots too (the first file under each, sorted), so emit's `gateTest` key alone moves.

**C2-T1w (2026-11-21): one `name` literal of emit's tests.** That branch's `ShapeDeferralTest` (emit, the test of the repair of
its review's finding F1: bad checker output gets no block counts from the checker's copy of the emitter's shapes, and the
emitter's own guard still stops it) compares the class name of the top frame of the stop with `"achates.emit." + frame`, the
frame one of `Heap`, `Flow`, `Translator`, `ObjectTypes`: a package prefix compared with a stack frame's, as structure's
`"achates.lift.Lifter"` is; the test reads no property, no environment variable and no file, and the branch changes no build
file. Its lane-T gate failed check 1 on that one line (`+emit	"achates.emit."`), normal and `--deep` alike; checks 2 to 5
passed. Pinned in `expected/test-literals.txt` as `name`, the kind's header naming the test. No root, no property row and no
key rule changed; the check's text is unchanged.
