# M5-T1b: affected deep stop, 2026-10-09

Builder-trusted, starting head `58d40244`; affected base
`main` at `b9d9eabb`. Round 2 is approved at `bc3b0894`.
The separate builder installed the three mutation rebases at `58d40244`;
each installed patch equals its reviewer-supplied rebase byte for byte.

## Invocation and scope

Ran the sole authorized affected deep tier as one foreground shell
invocation, in one executor call that stayed attached until completion:

```sh
set -o pipefail
AFFECTED=1 ACHATES_CLI="$PWD/build/m5-t1b-deep-cli" make deep 2>&1 | tee build/m5-t1b-affected-deep-20261009/deep.log
```

The existing ignored wrapper delegates every command except the exact
`diff --method all --profile quick --no-fixtures --generated 9999`
invocation. That invocation would print NOT RUN and exit 125, as recorded
in `docs/notes/m4-t2a-step5-fifth.md` and the previous M5-T1b handoff.
The generator step was **not reached**, so the override excluded no
executed check. No budget, cap, profile, input count, test or JVM option
changed. Existing container limits: cpu.max `400000 100000`,
memory.max `10737418240`; initial load `7.77 11.27 13.65 19/1632 314`.
No standalone gate or completed acceptance command was repeated.

## Red finding and owner

**Acceptance is incomplete; stop, no rerun. Owner: builder, M5-T8
(`build-logic/`, deepTest JVM flags), with the failed-test reporting issue
also belonging to the builder's test harness.**

`gradle deepTest (affected since main)` returned exit 0 after **7880.7 s**,
but the CLI JUnit XML is not a passing result. It reports 4 Kotlin tests,
zero failures/errors and one skipped test. Its system-err records that
`theKotlinTwinOfFeaturesM1ComputesWhatTheJavaClassDoes` finished **FAILED**:

```text
TestExecutionResult [status = FAILED, throwable = java.lang.VirtualMachineError: Out of space in CodeCache for method handle intrinsic]
java.lang.VirtualMachineError: Out of space in CodeCache for adapters
  at org.gradle.api.internal.tasks.testing.DefaultTestFailure.fromTestFrameworkFailure(DefaultTestFailure.java:91)
  at org.gradle.api.internal.tasks.testing.junitplatform.JUnitPlatformTestExecutionListener.reportTestFailure(JUnitPlatformTestExecutionListener.java:148)
  at org.gradle.api.internal.tasks.testing.junitplatform.JUnitPlatformTestExecutionListener.executionFinished(JUnitPlatformTestExecutionListener.java:134)
```

The listener threw while reporting the original VM error. The XML then
contains `<skipped/>` for this failed test, and Gradle returned success.
This is **not an intentional exclusion, a pass, or a budget-only failure**.
The raw tier table's `ok` row is retained exactly; it must not be used as
evidence that all module deep tests passed. No product behavior mismatch
is established by a VM code-cache failure.

The source of the test flags is
`build-logic/src/main/java/achates/convention/JavaModulePlugin.java:109`:
its `withType(Test.class)` configuration gives deepTest the same
`-XX:TieredStopAtLevel=1`, `-XX:+UseSerialGC`, `-XX:-UsePerfData` settings as
short tests. M5-T8 already owns the planned separation of long-lived deep
JVM flags. This session changes neither those settings nor test reporting.

During the structure tests the JVM separately printed at **2641.462 s**:

```text
CodeCache is full. Compiler has been disabled.
CodeCache: size=49152Kb used=49151Kb max_used=49151Kb free=0Kb
Compilation: disabled (not enough contiguous free space left), stopped_count=1, restarted_count=0
```

A read-only process/stack inspection while waiting showed the structure
worker executing the ECJ generated-methods-with-calls test and creating
fresh `achates-structure` threads, rather than evidence of a deadlock.
At that inspection host load was `20.35 14.55 17.80` and the worker had
used about 41 min of CPU in 115 min wall time. No test was restarted.

When the module XML became available, its skipped count was inspected
and the hidden failure found. Deep conformance had automatically started
before that inspection. At **2026-10-09 21:37:46 UTC**, SIGTERM was sent
only to this run's conformance CLI after verifying its arguments.
Its parent tier stayed attached, recorded **FAILED (143), 158.2 s**, and
printed the complete table below. The conformance result is cancelled,
not a conformance mismatch. The foreground command exited **2**, total
**9648.9 s** (executor wall 9649.098 s).

**Not started:** affected deep differential, the excluded 9,999-program
generator, and the 50-program fresh-seed near-miss suite. Deep conformance
selected all 91 operations and value vectors but has no completed result.
No residual heavy check was run after the red finding.

## Retained completed checks

The whole gate portion completed: 66 review-set rows passed or were
memoized, none over cap. In particular M3-T18 passes after the installed
rebases, and M5-T1b passes. All 1690 IR documents, 1690 manifests and 8450
Lean modules remain equal. Generated-code build, determinism, evidence,
roles, promise, JDK closure, coverage, licenses and near-miss quick pass.
Quick conformance: 91 operations plus value vectors, zero failed.
Quick differential: 11509/11509 methods in 1189 units, 2368665 rows,
zero mismatches, failures, not-modeled results or errors; all comparisons
memoized. The earlier standalone gate record is retained and not rerun.

These are the module XML counters, **not a clean acceptance result**:

| Module | Tests reported | Failures reported | Errors reported | Skipped reported | Sum of suite seconds |
|---|---:|---:|---:|---:|---:|
| cli | 7 | 0 | 0 | 1 | 3222.162 |
| emit | 8 | 0 | 0 | 0 | 1704.604 |
| lift | 4 | 0 | 0 | 0 | 701.408 |
| own | 3 | 0 | 0 | 0 | 32.039 |
| structure | 61 | 0 | 0 | 0 | 7729.651 |

83 tests are reported, with 82 successful executions and the one hidden
CLI failure described above. The sums are each module's JUnit suite times,
not additional tier wall time. IR has no deep-tagged tests. No fixture,
verdict, golden, trusted implementation, promise or governance file is
changed by this continuation.

## Complete raw tier table

The table is transcribed byte for byte, including the misleading Gradle
`ok` row and the explicit conformance stop. Triage should copy the table
and the red finding to `docs/runs/M5.md`, outside builder-trusted's
allowlist.

```text
tier deep: step                              result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  2.5        -        -
install the achates command                  ok                  0.9     none      0.6
achates fixtures lint                        ok                  4.0     none      1.9
achates fixtures build                       ok                 12.0     none      8.3
achates fixtures list                        ok                  4.0     none      3.0
no forbidden keyword in AchatesExec          ok                  0.0     none      0.0
mutation runner self-test                    ok                 12.6     none      4.9
make check-promise                           ok                  0.3     none      0.0
lake build AchatesExec AchatesProof conformance ok                  0.2     none      0.1
gradle build                                 ok                 19.1     none      1.7
golden IR and Lean of the fixtures           ok                 11.8     none      9.7
JDK model closure (35 roots)                 ok                  3.2     none      1.3
make check-roles                             ok                  3.3     none      0.6
review fixtures: M0-T3b                      ok (memoized)       0.0        -        -
review fixtures: M0-T4                       ok (memoized)       0.0        -        -
review fixtures: M0-T5                       ok (memoized)       0.0        -        -
review fixtures: M0-T6                       ok (memoized)       0.0        -        -
review fixtures: M1-S1                       ok                113.5     none     30.5     1.04     29.4         0/0ms
review fixtures: M1-S2                       ok (memoized)       0.0        -        -
review fixtures: M1-T1a                      ok                 37.1     none     24.4     1.07     22.7         0/0ms
review fixtures: M1-T1d                      ok                 55.9     none     29.6     1.07     27.5         0/0ms
review fixtures: M1-T2                       ok                 45.0     none     20.4     1.15     17.7         0/0ms
review fixtures: M1-T3                       ok (memoized)       0.0        -        -
review fixtures: M1-T6                       ok                106.2     none     39.0     1.05     37.0         0/0ms
review fixtures: M2-S1                       ok                 20.2     none     18.6     1.08     17.2         0/0ms
review fixtures: M2-T1a                      ok                 91.3     none     31.8     1.06     29.8         0/0ms
review fixtures: M2-T1c                      ok                 16.3     none     13.8     1.05     13.0         0/0ms
review fixtures: M2-T1d                      ok                 67.1     none     32.4     1.03     31.3         0/0ms
review fixtures: M2-T1e                      ok                 52.2     none     26.7     1.05     25.3         0/0ms
review fixtures: M2-T2a                      ok                 68.6     none     23.2     1.07     21.6         0/0ms
review fixtures: M2-T2b                      ok (memoized)       0.0        -        -
review fixtures: M2-T3a                      ok (memoized)       0.0        -        -
review fixtures: M2-T3b                      ok                122.3     none     46.4     1.06     43.6         0/0ms
review fixtures: M2-T6a                      ok                 99.7     none     26.7     1.03     25.8         0/0ms
review fixtures: M3-D2spike                  ok                124.1     none     39.3     1.05     37.3         0/0ms
review fixtures: M3-R2                       ok                314.4     none     50.2     1.04     48.0         0/0ms
review fixtures: M3-S1                       ok                 45.1     none     20.6     1.06     19.2         0/0ms
review fixtures: M3-T11                      ok                 68.8     none     19.7     1.09     17.9         0/0ms
review fixtures: M3-T12                      ok                225.0     none     31.2     1.10     28.1         0/0ms
review fixtures: M3-T13a                     ok                 65.0     none     24.6     1.07     22.9         0/0ms
review fixtures: M3-T16b                     ok (memoized)       0.0        -        -
review fixtures: M3-T18                      ok                  0.2     none      0.1     1.09      0.0         0/0ms
review fixtures: M3-T1a                      ok                 46.0     none     34.8     1.07     32.4         0/0ms
review fixtures: M3-T1c                      ok                 57.1     none     27.1     1.06     25.4         0/0ms
review fixtures: M3-T3a                      ok                 43.2     none     23.2     1.05     22.0         0/0ms
review fixtures: M3-T3b                      ok                 92.4     none     38.9     1.04     37.4         0/0ms
review fixtures: M3-T3c                      ok                253.5     none     35.4     1.04     33.9         0/0ms
review fixtures: M3-T4a                      ok                258.5     none     51.8     1.10     46.8         0/0ms
review fixtures: M3-T6                       ok                 83.1     none     25.5     1.03     24.6         0/0ms
review fixtures: M4-F2                       ok                 15.5     none      6.9     none      6.9         0/0ms
review fixtures: M4-F4                       ok                 29.6     none     12.2     1.13     10.7         0/0ms
review fixtures: M4                          ok                 19.6     none     10.0     1.10      9.1         0/0ms
review fixtures: M4-T15a                     ok                 14.8     none      6.4     1.10      5.8         0/0ms
review fixtures: M4-T15b                     ok                 17.2     none      7.4     1.10      6.7         0/0ms
review fixtures: M4-T16b                     ok                 15.6     none      6.6     1.09      6.0         0/0ms
review fixtures: M4-T16c                     ok                 42.2     none     16.0     1.14     14.1         0/0ms
review fixtures: M4-T16d                     ok                 75.6     none     26.3     1.09     23.9         0/0ms
review fixtures: M4-T1a                      ok                  7.1     none      4.2     1.09      3.9         0/0ms
review fixtures: M4-T1c                      ok                 17.7     none      6.6     1.09      6.0         0/0ms
review fixtures: M4-T1d                      ok                 52.8     none     21.1     1.14     18.5         0/0ms
review fixtures: M4-T1e                      ok                 24.6     none      9.7     1.06      9.1         0/0ms
review fixtures: M4-T2a                      ok                 39.2     none     16.0     1.18     13.4         0/0ms
review fixtures: M4-T2b                      ok                103.4     none     35.9     1.07     33.5         0/0ms
review fixtures: M4-T3a                      ok                 96.6     none     25.7     1.04     24.7         0/0ms
review fixtures: M4-T3b                      ok                 17.6     none      9.9     1.07      9.2         0/0ms
review fixtures: M4-T4a                      ok                112.3     none     37.3     1.05     35.4         0/0ms
review fixtures: M4-T4b                      ok                141.4     none     40.1     1.04     38.5         0/0ms
review fixtures: M4-T6                       ok                 26.3     none     14.4     1.05     13.7         0/0ms
review fixtures: M4-T8e                      ok                 92.6     none     31.0     1.07     28.8         0/0ms
review fixtures: M5-diffmemo                 ok                 34.6     none     15.5     1.05     14.6         0/0ms
review fixtures: M5-F4                       ok                 38.0     none     13.7     1.06     12.8         0/0ms
review fixtures: M5-t0warm                   ok                 14.4     none      4.5     1.13      4.0         0/0ms
review fixtures: M5-T1a                      ok                 46.7     none     17.6     1.14     15.4         0/0ms
review fixtures: M5-T1b                      ok                 12.0     none      6.9     1.13      6.0         0/0ms
review fixtures: M5-T1-f2                    ok                 36.8     none     12.8     1.06     11.9         0/0ms
review fixtures: M5-T2a                      ok                124.1     none     34.8     1.03     33.6         0/0ms
review fixtures: M5-T2d                      ok                 16.4     none      6.6     1.10      6.0         0/0ms
build of generated code                      ok                247.6     none    115.7
conformance --profile quick                  ok                 18.9     none     10.2
determinism check (extract, lean twice, cmp) ok                503.6     none    256.8
near-miss quick (11 programs, all compilers) ok                 14.5     none     11.9
diff --profile quick, fixtures + generated   ok                275.7     none    158.4
evidence --all                               ok                123.2     none    124.9
coverage rule (achates coverage)             ok                 12.5     none      4.6
licenses of the public fixtures (achates licenses check) ok                 16.4     none      5.7
review fixtures: M1-T4b                      ok (memoized)       0.0        -        -
review fixtures: M3-T2                       ok (memoized)       0.0        -        -
gradle deepTest (affected since main)        ok               7880.7     none      7.6
conformance --profile deep --affected        FAILED (143)      158.2     none    128.6
review fixtures, left-out paths and --deep   skipped (AFFECTED)        -        -        -
mutation analysis                            skipped (M5)          -        -        -
real-world corpora                           skipped (M7)          -        -        -
proof regression (make proofs)               skipped (M8)          -        -        -
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at    311.8  took   7.5  cpu   2.4  factor 1.20
  at    339.3  took   7.1  cpu   2.4  factor 1.22
  at    366.5  took  10.3  cpu   2.3  factor 1.15
  at    396.8  took   8.3  cpu   2.2  factor 1.10
  at    425.1  took   9.6  cpu   2.4  factor 1.20
  at    454.9  took  20.1  cpu   2.3  factor 1.16
  at    495.0  took   7.6  cpu   2.3  factor 1.15
  at    522.6  took   7.9  cpu   2.3  factor 1.15
  at    550.5  took   7.3  cpu   2.6  factor 1.33
  at    577.9  took  17.6  cpu   2.3  factor 1.18
  at    615.6  took  18.3  cpu   2.1  factor 1.06
  at    654.2  took  19.3  cpu   2.2  factor 1.10
  at    693.5  took  12.1  cpu   2.3  factor 1.15
  at    725.6  took  13.2  cpu   2.2  factor 1.09
  at    758.8  took  12.1  cpu   2.3  factor 1.15
  at    790.9  took   6.1  cpu   2.2  factor 1.12
  at    817.1  took   6.2  cpu   2.1  factor 1.04
  at    843.3  took   8.6  cpu   2.2  factor 1.12
  at    872.0  took   5.6  cpu   2.0  factor 1.04
  at    897.6  took   7.3  cpu   2.2  factor 1.10
  at    925.0  took   5.9  cpu   2.2  factor 1.13
  at    950.9  took   8.7  cpu   2.1  factor 1.06
  at    979.7  took   5.3  cpu   2.2  factor 1.12
  at   1005.0  took   8.1  cpu   2.3  factor 1.15
  at   1033.1  took   6.5  cpu   2.2  factor 1.09
  at   1059.6  took   7.9  cpu   2.1  factor 1.08
  at   1087.5  took   7.5  cpu   2.1  factor 1.05
  at   1115.1  took  10.3  cpu   2.2  factor 1.10
  at   1145.5  took   7.7  cpu   2.1  factor 1.07
  at   1173.1  took   6.1  cpu   2.1  factor 1.08
  at   1199.2  took   4.6  cpu   2.0  factor 1.03
  at   1223.9  took   9.8  cpu   2.2  factor 1.12
  at   1253.7  took   5.8  cpu   2.2  factor 1.11
  at   1279.5  took   5.9  cpu   2.2  factor 1.12
  at   1305.5  took   5.3  cpu   2.2  factor 1.09
  at   1330.8  took   5.0  cpu   2.2  factor 1.14
  at   1355.8  took   5.4  cpu   2.1  factor 1.07
  at   1381.2  took   5.1  cpu   2.1  factor 1.07
  at   1406.3  took   3.5  cpu   2.2  factor 1.13
  at   1429.8  took   5.4  cpu   2.2  factor 1.14
  at   1455.3  took   5.4  cpu   2.3  factor 1.18
  at   1480.6  took   3.2  cpu   2.1  factor 1.05
  at   1503.8  took   5.9  cpu   2.1  factor 1.08
  at   1529.7  took   5.2  cpu   2.1  factor 1.06
  at   1554.9  took   4.6  cpu   2.2  factor 1.10
  at   1579.5  took   3.9  cpu   2.2  factor 1.09
total                                        FAILED           9648.9     none
```

## Handoff

M5-T1b remains under Tasks in progress. The mutation-installation request
is closed; the current blocker is the deep JVM/reporting failure above.
The trusted implementation's round-2 approval is retained. Constants
fixtures stay waiting for M5-T1d. A continuation must reconcile this
failed module check and the uncompleted deep conformance, differential
and near-miss checks with their owners; no fresh whole-tier retry is
claimed or authorized by this stop record.

`docs/reviews/M5-T1b.md` is unchanged; SHA-256:
`a8018d3d0348fbc3366740738819c3d1bec45ecc13277bc71445014a7b8078da`.
Ignored full output: `build/m5-t1b-affected-deep-20261009/deep.log`, SHA-256
`076206f3b5affa3c94111b0eadc5245ef2c7e73b373b15f46e02d4260ef85902`. The ignored run directory also preserves the failing
JUnit XML, module counters, stack snapshot, launch metadata and stop
metadata. Relevant failure evidence is included above so the committed
handoff does not depend on those ignored files.

## Documentation T0

One foreground `make t0` passed, exit 0, **26.6/60 s**. Every step passed.
No fixture/golden/smoke result is affected by the documentation-only
working-tree changes; the fast Gradle test result is memoized. This T0
pass does not clear the deep JVM failure or complete the task.
The commit uses the normal pre-commit and commit-msg hooks.

```text
tier t0: step                                result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  3.8        -        -
gradle test (excluding deep, gate)           ok (memoized)       0.0        -        -
install the achates command                  ok                  1.2     49.5      0.4
achates fixtures lint                        ok                  3.2     48.3      0.9
achates fixtures build (--affected)          ok                  1.6     45.0      1.1
achates fixtures list                        ok                  3.4     43.3      1.4
golden IR and Lean of the fixtures (--affected) ok                  3.5     39.9      1.1
lake build AchatesExec                       ok                  1.2     56.0      0.0
achates diff --affected --profile smoke      ok                  2.1     36.2      0.6
total                                        ok                 26.6     60.0
```
