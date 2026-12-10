# M5-mutdeep-f2 step 1: what the CLI's tests read, and what keys them (architect, 2026-10-13)

What the architect read and ran for the third dated amendment of the consolidated section
(`plan/M5-tasks.md`, "Amended 2026-10-13 (third): the CLI tests' inputs"; decision "M5-mutdeep-f2, step 1,
the CLI tests' inputs"). Branch head `ca3d3146`, merge base `e9e38f2b`. The builder's stop and its measured
probe: `docs/notes/m5-mutdeep-f2-step1.md`, "Item 9 component and stop: missing Gradle inputs", and
`docs/notes/m5-mutdeep-f2-domain-data/m5-mutdeep-f2-dependency-probe.log`. Two probes of seconds below, in
the foreground, in a private scratch beneath the worktree's `build/` (removed after), on NEW, CPUs 0,2,4,6.
No Gradle run, no test run and no tier: what the tests read *when run* is the builder's measurement (T, the
amendment's I4), and this note is the static reading that the design starts from.

## 1. What Gradle keys for the CLI's test tasks

`frontend/cli/build.gradle.kts` at the merge base (and at `ca3d3146`: `git diff e9e38f2b...HEAD` of the
build files is empty):

- lines 66 to 70: `mutation/RunCatalog.java`, by relative path and content, on `test` only, with the
  comment "gate/deep-tagged tests do not read it";
- lines 72 to 84, on every `Test` task: `lean/AchatesExec/`, `lean/AchatesExec.lean`, `lean/Conformance/`, the
  three pin and build files of `lean/`, and `tests/values/achates-value-0.1.ndjson`; `achates.lean.dir` as a
  `-D` value that is not an input (`PathProperties`).

The convention plugin (`build-logic/.../JavaModulePlugin.java`) declares no checkout file on any test task.
The class path (test classes, test resources, the modules' outputs, the dependency jars) is the rest of the
key.

Gradle's own model of these tasks, as G2's init script lists it, recorded at C1-S2-f1
(`docs/notes/c1-s2-f1-build.md`, "G2 listing", from line 557): for `:frontend:cli:test` and
`:frontend:cli:gateTest`, the rows are the `lean/` files above, the value vectors and `achates.lean.dir`;
`:frontend:cli:test` alone has `mutation/RunCatalog.java` (line 768). No row of either task lies under
`conformance/cases/`, and none under `mutation/` but that one. Paths beneath a project's build directory
(the install among them) are not in G2's listing by its rule (`scripts/gradle-reads.init.gradle`: the
`ignored` set).

## 2. What the tests that f2 adds or changes read from the checkout, by the code

Probe 1 (seconds): every `resolve("<literal>")` on a checkout root (`repo`, `root`, `checkout`, the parent of
`achates.lean.dir`) in the Java files that `git diff --name-only e9e38f2b...HEAD` lists under
`frontend/cli/src/test` and `mutation/`, 56 rows, read by hand into those on the real checkout and those on
a stand-in root in the test's scratch. The real-checkout rows:

| test (fast unless marked) | finds the checkout by | reads |
|---|---|---|
| `MutationDomainTest` | the working directory, walked up to `versions.toml` (`FixturesCommand.findRoot`) | compiles `mutation/NativeDomain.java`, `DomainProbe.java`, `DomainLines.java` (:20, :25) |
| `MutationClassFilesTest` | the same | compiles `mutation/ClassFiles.java` (:22, :25); walks `frontend/cli/build/classes/java/main` (:70, :71), a class path directory |
| `MutationReferencesTest` | the same | compiles `mutation/ClassFiles.java`, `References.java` (:25 to :29); reads `mutation/brackets.tsv` (:32, :138); lists the install's `lib/` (`frontend/cli/build/install/achates/lib`, :26) |
| `MutationStoreWalkTest` | the same | compiles `mutation/StoreWalk.java` (:18, :21) |
| `MutationCommandListingTest` | the parent of `achates.lean.dir` | `mutation/RunCatalog.java` (:42); the install's `bin/achates` (:52) |
| `SnapshotFifoTest` | the parent of `achates.lean.dir` | `mutation/RunCatalog.java` (:41) |
| `MutationHitsTest`, its gate-tagged case | the working directory, walked up | the conformance harness on `conformance/cases` (:154, :175) |
| `MutateCommandTest.selfTestUsesTheSameRunnerAsTheGate` (on `main` too) | the parent of `achates.lean.dir` | the self-test on the checkout (below) |

The self-test, as `MutateCommandTest` starts it on the real checkout (`mutation/RunCatalog.java` at
`ca3d3146`): `structuralChecks` (:1548) freezes `mutation/ClassFiles.java`, `References.java`, `nests.txt`,
`brackets.tsv`, `reflective-sites.tsv`, `gate-suite-lines.tsv`, `catalog.toml` and every
`conformance/cases/*.case` (:1551 to :1554) with the install (`frontend/cli/build/install/achates`, :1556);
`commandListingChecks` (:1483) lists `conformance/cases` (:1487), parses `mutation/catalog.toml` (:1491) and
reads `mutation/gate-suite-lines.tsv` (:1506); the report cases are read at their source path under
`frontend/cli/src/test/resources/achates/cli/` (:3303), as on `main`.

On `main` (probe 1's reading of `main`'s CLI tests): the tests that read the real checkout are
`MutateCommandTest` (`RunCatalog.java`, declared; the self-test then reads only the test resources above),
the `lean/` readers (declared) and `ExtractionMemoTreeTest`, which is deep-tagged. Every other CLI test
builds its own tree in its scratch. So the instances in section 2 are new on this branch.

The install: no task orders `:frontend:cli:test` or `:frontend:cli:gateTest` after `:frontend:cli:installDist`
(the build file and the convention plugin name no such dependency). t0 runs `test :frontend:cli:installDist`
in one invocation and the gate's "gradle build" step runs `build`, which does not make the install. So the
tests above read whatever install the last build left: none (a red), an older one (a stale read), or, since
nothing orders the two tasks, one that the same invocation may be writing.

## 3. The gate's left-out list against the directories the design declares

Probe 2 (2 s): `scripts/gate.sh` sourced in a subshell (it returns before its dispatch), `MEMO_FILES` from
`tree_files "$PWD"`, then `gradle_left_out`: 161 lines; none is `mutation/...` or `conformance/...` or lies
under `frontend/cli/build`. So a whole-directory input of `mutation/` or `conformance/cases/` is no row that
G2 makes red; and none of section 2's reads is a left-out path (`docs/`, `scripts/`, `plan/`, the other
rows), which G2 would make red if declared and the gate's own key would not see if read.

## 4. Gradle's behaviour that the design relies on (Gradle 8.10, from its documentation; not measured here)

- `inputs.dir(d).withPathSensitivity(RELATIVE)`: the task's key holds every file beneath `d` by its path
  relative to `d` and its content; a file added, changed or removed moves it. G2's recorded listing shows the
  model expands such an input into its files (`lean/AchatesExec/...` rows, section 1).
- `inputs.files(tasks.named("installDist"))`: a task given as input files stands for its outputs and makes the
  task a dependency, so the install is made before the test and its bytes are in the test's key.
- The build cache (`org.gradle.caching=true`, per checkout unless `ACHATES_SHARED_BUILD_CACHE=1`) keys a test
  result by the same declared inputs, so an undeclared read can also come back `FROM-CACHE`.
- `--rerun` (a built-in option of every task since Gradle 7.6) runs the named task whatever its key; used
  only as a measurement in the interim, never as the repair.

These are what the builder's rows S1 to S9 (the amendment's I5) measure on this tree after the change.
