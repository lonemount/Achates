# M5-mutdeep-f2: a path setting that means the working directory (architect, 2026-10-14)

Evidence for the eleventh note of 2026-10-14 to the fourth amendment
(`plan/M5-tasks.md`) and decision "M5-mutdeep-f2, step 1, a path setting
that means the working directory". It answers the builder's stop at O1's
Z4 comparison on `333191c1` (recorded at `787b85dc`).

## The stop, on the builder's records

`docs/notes/m5-mutdeep-f2-domain-data/j10-Omega/`, red rows grouped by call
and path (`<co>` is the worktree):

| run | red-checkout rows outside `bin/` |
|---|---|
| base T (`333191c1`) | 2 × `openat 0 <co>/frontend/cli/some/non/existent/path/early-access-registry.txt` (the Kotlin compiler's relative probe; J8 (c)'s class, T6's half) |
| O1 (`333191c1`) | the same 2, plus `openat 0 <co>/frontend/cli/.` and 2 × `getdents64 65536 <co>/frontend/cli` |
| O1 (`7374400c`, j10-Z) | the same 2 as base, nothing at `frontend/cli` itself |

So no committed test, no `mutation/` code run by a test and no child of
either opens or lists the tests' working directory on `333191c1`. The three
extra rows are O1's compile alone (thread 77763, between its source reads
and its class writes, `O1/compile-context.tsv`), which the builder gave
`--class-path ""` in this series and not in j10-Z's.

## The probe (`m5-mutdeep-f2-wd/probe.sh`, 2.9 s)

A scratch beneath `build/`, removed at the end; no achates, Gradle or test
run. Its working directory holds `Helper.java`; the compiled `Main.java`,
elsewhere, names `Helper` and nothing else does. Output: `probe.out`.

| how javac is run | class path | `Helper` compiled |
|---|---|---|
| launcher | omitted, `CLASSPATH` unset | yes, from the working directory |
| launcher | the empty word `""` | yes, from the working directory |
| launcher | omitted, `CLASSPATH` naming a directory with `Helper.java` (none in the working directory) | yes, from `CLASSPATH` |
| launcher | `--class-path` and `--source-path` one empty directory | no (`cannot find symbol`) |
| in-process, JVM launched with `--class-path <its own directory>` | omitted | no: the JVM's `java.class.path` |
| in-process, same | the empty word `""` | yes, from the working directory |
| in-process, same | one empty directory | no |

This is the javap the builder kept (`j10-Omega/JDK-ClassPathLocationHandler.javap`):
`computePath` takes the option, else `env.class.path`, else, when
`application.home` is unset (in-process), `java.class.path`, else `.`; and
`createPath` sets `emptyPathDefault` to `.`.

A child JVM reads its working directory: with a `.hotspotrc` there its first
line of output is `OpenJDK 64-Bit Server VM warning: .hotspotrc file is
present but has been ignored.`; without one it is the version line. T traces
no `stat`, so such a read is N2's (not claimed).

## The sweep

Read for the class: every Java source of `mutation/` with `test-reads.sh`
and `test-reads.init.gradle` (a grep for process starts, compilers, class,
source and output paths, `user.dir`, `Path.of("")`, relative literals and
`toAbsolutePath`, each hit read in context and followed to its callers);
f2's diff of `frontend/cli/src/test` against `main` (the same grep on the
added lines); every plant the section names, by its text.

### Members, each repaired by the note

| site | what it gives | meaning today | repair |
|---|---|---|---|
| O1's plant (and Y's, V2's in the same form) | in-process javac `--class-path ""` | `.`: the test JVM's working directory, `frontend/cli` before R2 | `--class-path` and `--source-path` one new empty directory beneath its JUnit scratch; never omitted (the test JVM's class path names the checkout's build directories) |
| `test-reads.sh`, T's compile | javac launcher, no class or source path | `CLASSPATH`, else T's working directory, the checkout's root | one new empty directory in T's scratch for both |
| `test-reads.sh`, T's environment | `PATH`, `ACHATES_CACHE`, `ACHATES_CACHE_BELOW`, `GRADLE_USER_HOME` passed on | an empty or relative value means each reader's own working directory (T's, the tests' JVMs') | exit 2 before anything is made |
| `NativeDomain.executable` | its own lookup through `PATH` | an empty or relative entry: the helper's working directory | a stop naming the entry |
| `RunCatalog`'s `root` | default `Path.of("").toAbsolutePath()` | the private launch directory (never used: `MutateCommand` always gives `--root`) | `--root` required, exit 2 without it |
| `DomainProbe`:114; `NativeTraceProbe`:255, :329, :382, :419 | `ProcessBuilder` with no directory | the probe's, which every starter names today | name the case's own directory |
| `MutationChangedPathsTest`:69, `MutationCompareTestReadsTest`:78, `SnapshotFifoTest`:23 | `ProcessBuilder` with no directory | the test JVM's: `frontend/cli` before R2 | name the test's `@TempDir` |
| T1, T4, T7, T8 (plants) | a checkout path | a relative name would be the working directory's | absolute, from J8 (c)'s walk |
| T2 (plant) | `git` | started in the working directory | its directory the checkout's root |

### Checked, not members

| site | why |
|---|---|
| 12 in-process compiles in f2's tests with the class path omitted (`MutationChangedPathsTest`, `MutationClassFilesTest`, `MutationCompareTestReadsTest`, `MutationDomainTest`, `MutationHitsTest`, `MutationKeepShapeTest`, `MutationKeyCodeTest`, `MutationNativeTraceTest`, `MutationReferencesTest`, `MutationStoreWalkTest`, `MutationTestReadsTest`, `MutationTraceRecordTest`; `MutateCommandTest`'s two are `main`'s, read the same) | the JVM's own `java.class.path`, Gradle's absolute class path, the test task's (the probe's in-process row; base T has no row at `frontend/cli`) |
| `SnapshotFifoTest`, `MutationCommandListingTest` | `-classpath` one empty directory of their own |
| `RunCatalog`'s structural compile (:1572) | `--class-path` and `--source-path` one empty directory |
| `RunCatalog.compileMemory`, `sourceProblems` | every location set empty, sources in memory |
| `RunCatalog`'s self-test stand-ins (:3571) | in the runner's JVM, whose class path `checkLauncherClassPath` holds to one absolute empty directory |
| `RunCatalog.run(cwd, …)` | the one start its own source check allows, with its directory |
| `RunCatalog`'s path options | resolved in the launch directory `MutateCommand` names; `MutateCommand` gives each absolute |
| `RunCatalog.checkLaunch`'s `user.dir` | read to check the launch, not resolved |
| `freezeInputs(checkout, Path.of("install"), …)` and its tests | relative to the checkout it is given |
| `MutateCommand`'s launch, `MutationDomainTest`, `MutationNativeTraceTest`, `MutationTestReadsTest`, `MutateCommandTest`, `DomainPlatform` | their starts name their directories |
| `NativeTrace`'s and `NativeDomain`'s native starts | a wrapper's target runs in the wrapper's own directory, which its starter names |
| `mutation/` tools' path arguments | resolved in the directory their starter names (T's checkout, a test's scratch, `RunCatalog`'s `owner`) |
| `test-reads.sh`'s `./gradlew` and `mutation/*.java` | T's working directory is its checkout by its contract (`pwd -P`, recorded as `--co`) |
| 13 × `FixturesCommand.findRoot(Path.of("").toAbsolutePath())` | J8 (c)'s walk to the checkout's root; it stats `versions.toml` and opens nothing |
| relative link targets (`DomainProbe`:58, a test's `loop`, `NativeTraceProbe`:119, :126) | the kernel resolves them against the link's directory |
| `ProgressSidesTest`'s `Path.of("model")` | a value compared through a proxy, never resolved |
| `NativeTrace`:290; `NativeTraceProbe`'s relative names (:67 to :71, :184) | the tracee's own bytes (Y7), in the case's named directory |
| the self-test's `.` class-path case (:3443) | run in its own directory, the case's subject |
| T3, T5, T6, W1, Ω2, S1 to S10, G1's guard | an absolute literal; `--root` from the walk; the class's own plants; no tool; the builder's commands from the worktree's root, which `ops/agent` gives every session |

### Outside the sweep

`main`'s tests (for instance `CommandLoadingTest`:98's start, unchanged by
f2) and the CLI's own options, resolved against their user's working
directory (`main`'s documented interface). Before R2 such a start runs in
`frontend/cli`; base T shows no row of one. After R2 it runs in the private
directory (J8 (c)).
