# M5-T8: deep-test compiler and code-cache measurements

Task: `plan/M5-tasks.md`, M5-T8; background: decision "M4-S3", item 12.

## Installed JVM defaults

The container has OpenJDK 21.0.12.1+1, a two-CPU quota (`cpu.max` is
`200000 100000`) and 7 GiB (`memory.max` is `7516192768`). Before this change,
the convention plugin gave every `Test` task `-XX:TieredStopAtLevel=1`,
`-XX:+UseSerialGC` and `-XX:-UsePerfData`.

Read the actual installed JVM's values, without running any suite:

```sh
java -XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData -XX:+PrintFlagsFinal -version
java -XX:+UseSerialGC -XX:-UsePerfData -XX:+PrintFlagsFinal -version
```

| JVM setting | Baseline test flags | Without the tier limit |
|---|---:|---:|
| `TieredCompilation` | true | true |
| `TieredStopAtLevel` | 1 | 4 (default) |
| `ReservedCodeCacheSize` | 50,331,648 bytes (48 MiB) | 251,658,240 bytes (240 MiB) |
| `SegmentedCodeCache` | false | true |
| `UseSerialGC` | true | true |

These values establish the configuration difference, not whether this
suite fills the cache. The task requires one complete baseline suite and
one complete suite after changing only `deepTest`'s compiler flags.

## Planned measurement

`docs/notes/m5-t8-codecache.init.gradle` configures only
`:frontend:structure:deepTest`, adding `-XX:+PrintCodeCache` and
`-Xlog:codecache*=info:stdout:uptime,level,tags`. Test logging includes
started/passed/failed/skipped events and standard streams, so the cache
warnings can be read against suite progress. `--info` records the worker
command, including its unchanged heap. Bash's `time` records wall time
(`/usr/bin/time` is absent in this image). Its CPU readings cover the
launcher, not the persistent Gradle daemon and its worker, so they are not
suite CPU totals. The same diagnostics apply to both runs;
no seed, sample count, test or budget changes.

Host scheduling must keep merge gates off the host during these long
runs (`plan/M5-tasks.md`, rule 4). The agent's PID namespace shows only
its own container, so it cannot establish this from `ps`.

## Resume setup

The user supplied the operator's scheduling confirmation on 2026-10-09:
no merge gate is running, and merges are held until both deep runs end.
Before the baseline suite started, the first timed launch failed because
`/usr/bin/time` is absent (exit 127), and a Bash-timed configuration attempt
failed in 17.976 s because an init script also applies to the included
`build-logic` build. The diagnostic script now uses `findProject` and skips
that build, which has no `:frontend:structure`. Neither failed launch ran
any test; no suite was repeated.

With `--info`, Gradle's information-level test logging takes precedence
over the configured lifecycle events. The JVM's code-cache readings are
visible, but individual test starts are not. The final JUnit XML records
test order and durations; an occasional `jcmd Thread.print` identifies the
active test without changing tests or inputs. At worker uptime 147 s it
was `manyRandomJavaMethodsAgreeWithTheJvmAndTheirBlocks`; after 338 s it
was `manyReducibleGraphsRunTheSameProgram`. The cache readings themselves
carry worker uptime.

## Baseline result

One complete foreground structure suite at `cab1a05a` with the resumed
claim and diagnostic script: **61 tests pass, 0 failures/errors/skips;
4,838.048 s wall**. The worker command confirms tier level 1, serial GC,
no perf data and the unchanged `-Xmx512m` heap. Gradle executed `deepTest`
under key `36e0e64b531952ae6343110b16c26c08`.

The code cache nearly fills. The final JVM high-water mark is **48,783 KiB
of 49,152 KiB (99.25%)**, leaving only 369 KiB at that peak. A logged GC
trigger reaches **89.866% at worker uptime 3,051.940 s**, during
`manyMoreRandomKotlinFunctionsWithCallsAgreeWithTheJvmAndTheirBlocks`
(its suite begins at 18:00:03 UTC; the preceding Kotlin test takes
334.586 s). The final cache has reclaimed space, with 14,204 KiB used.
Compilation remains enabled: `full_count=0`, `stopped_count=0`,
`restarted_count=0`. This run confirms the narrow cache margin; it does
**not** reproduce M4-S3's compiler-disable event. No baseline retry is
needed or permitted to seek that event.

The measured tests and cache footer are copied unchanged to
`m5-t8-before-results.txt`; the run entry is in `docs/runs/M5.md`.
The fixed fixture-tree comparison reports 884 fixtures, 2,209 parts,
577,389 runs and zero failures (111 runs past its existing interpreter
step budget). Both array compiler variants report 1,560 methods and
249,600 runs each, zero past budget. Host load varies: about 8 before
launch, 23 at 18 minutes, 29 at 28 minutes and 12 near the end. Wall-time
differences must be read with that contention in mind.

## Implementation

`JavaModulePlugin` adds `-XX:TieredStopAtLevel=1` only when a test task's
name is not `deepTest`. The registered deep task therefore uses the
installed JVM's default tiered compiler (level 4) and segmented 240 MiB
cache. `test` and `gateTest` keep the same ordered argument list as
before. All tasks retain serial GC and disabled perf data; no heap,
test, sample, seed or budget changes. The diagnostics remain task-local
and opt-in through the init script.

The after run's actual worker command has no tier limit and keeps
`-Xmx512m`. Gradle explicitly reports changed input property `jvmArgs`
and executes the deep suite under a new key,
`6752db367ebaf3b442e495b2ee007978`, rather than reusing the baseline pass.

## After result

The same foreground command and diagnostics, with only the production
deep-test tier limit removed: **61 tests pass, 0 failures/errors/skips;
3,047.598 s wall**. The case identities, including duplicate parameter
labels across different classes, match exactly after sorting the extracted
class/name pairs. All printed fixture, array and random-program counts
match the baseline. The immutable JUnit lines and cache footer are in
`m5-t8-after-results.txt`.

The worker's `jcmd VM.flags` confirms `ReservedCodeCacheSize=251658240`,
`SegmentedCodeCache=true`, `MaxHeapSize=536870912`, serial GC and disabled
perf data. The JVM reports aggregate `max_used=129943Kb` of `245760Kb`
(**52.87%**); the three per-heap maxima sum to that reported aggregate:

| Code heap | Capacity (KiB) | Reported max used (KiB) |
|---|---:|---:|
| Non-profiled nmethods | 120,036 | 49,341 |
| Profiled nmethods | 120,032 | 78,802 |
| Non-nmethods | 5,692 | 1,800 |

Compilation remains enabled throughout: `full_count=0`,
`stopped_count=0`, `restarted_count=0`. No individual heap nearly fills.
The observed wall time is 37.01% lower, from 80.63 to 50.79 minutes;
variable host contention prevents treating that as an isolated compiler
benchmark. Some suites take longer after the change; the full per-case
timings are retained instead of assuming every test improves.

Changing the convention plugin also changes the class-loader fingerprint
of the unchanged JVM argument providers (the Gradle diagnostic above).
Before budgeted acceptance, one foreground
`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist --console=plain --info`
warms the short-test outputs. Its actual worker commands still contain
`-XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData`. It does not
run `deepTest` or `gateTest`; the subsequent T0 and gate retain their
budgets and selection.
