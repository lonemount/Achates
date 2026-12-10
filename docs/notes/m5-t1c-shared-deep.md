# M5-T1c and M5-T1b: shared affected deep after the reviewed repairs

Builder-trusted, 2026-10-10, branch M5-T1c. **Acceptance incomplete: stopped
on deep conformance, make exit 2.** M5-T1c stays in Tasks in progress.
The four failing comparisons contain timeouts; they remain red under D13.
No check was retried. No timeout, budget, CPU share, limit, input count or
comparison was changed. After the authorized merges, no product source,
fixture or verdict was edited.

## Merges and retained acceptance

Merged the entire approved M5-T1b head `e54820ef9235f9e67206557880791c90fcd7e89b`
cleanly at `8e4af097`, then main `3f825762e909f2fcf5c996a8de8ebc0dbb744d19`
cleanly at `76a4f174`. M5-T1b is an ancestor of this branch. The reviewed
M3-T12 repair is `2f7e27e6`; the five re-based M5-F3a mutations and their
review are in `e54820ef`. Their approvals stand.

Followed plan/M5.md rule 5: the foreground
`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist` passed before
the main merge commit, in 7.638 s. An unavailable `/usr/bin/time` initially
returned 127 before Gradle launched; Bash's builtin `time` measured the sole
actual Gradle preparation. Removed superseded STATUS lines restored by the
union driver in the separate STATUS-only commit `c383d711`.

| Commit preparation | T0 wall s | Judged CPU s / share | Normal hook wall s | Hook CPU s / share |
|---|---:|---|---:|---|
| M5-T1b merge | 29.7 | 19.8 / 240 | 14.4 | 11.5 / 240 |
| main merge | 13.7 | 11.5 / 240 | 11.4 | 11.3 / 240 |
| STATUS cleanup | 10.4 | 10.8 / 240 | 10.6 | 10.7 / 240 |

Retained task acceptance: `./gradlew :frontend:emit:test --console=plain`
passed all 114 tests (112 regular, two gate) in 267.300 s; the standalone
`bin/achates fixtures golden` passed in 57.150 s with 1,690 IR documents,
1,690 manifests and 8,450 Lean modules unchanged. The original standalone
gate and the approved round-1 gate are recorded in
[m5-t1c-constants.md](m5-t1c-constants.md) and the existing review. Those
historical commands were not repeated. This deep invocation completed its
full gate prerequisite; the newly reported failure is later, in deep
conformance.

## Single foreground invocation

```bash
set -o pipefail
TIMEFORMAT='command_wall_seconds=%3R'
{ time AFFECTED=1 AFFECTED_SINCE=b9d9eabb \
  ACHATES_CLI="$PWD/build/m5-t1c-shared-deep-20261010/task-cli" \
  make deep; } 2>&1 | tee build/m5-t1c-shared-deep-20261010/deep.log
```

**This one run is the affected deep of both M5-T1c and M5-T1b, because this
branch contains M5-T1b whole.** It is their shared failed acceptance run,
not two passing runs. One foreground command was launched in a single tool
call and its same executor session awaited through exit; no detached shell,
separate wait shell, second invocation or manual termination.

Launch HEAD: `c383d711bcca538d706a8a4905b5eae29d2f8a8c`; fixed affected base:
`b9d9eabb`. Launch metadata captured at 2026-10-10 00:34:24 UTC. Selected
20 Gradle modules, 1,189 differential units, all 124 operation names and the
value vectors (125 conformance entries). Resources stayed at four CPUs
(`cpu.max` = `400000 100000`), CPU weight 100 and 10,737,418,240 bytes memory.
Launch load was 14.80 / 20.54 / 20.32; the observed one-minute load reached
65.70. The table preserves the actual probe readings. Deep has no tier
budget or wall limit; this is a per-call timeout failure, not a budget-only
outcome. Tier wall: **6,534.4 s**; measured command wall: **6,535.761 s**;
CPU and judged CPU: **9,987.5 s**, factor 1.00; make exit **2**.

The only exclusion is the exact default 9,999-program scale-generator
launch from [m4-t2a-step5-fifth.md](m4-t2a-step5-fifth.md). The ACHATES_CLI
wrapper delegates every other invocation to `bin/achates`. It matches only
`diff --method all --profile quick --no-fixtures --generated 9999 --gen-seed
<nonnegative seed> --gen-chunk 25`, prints NOT RUN and returns 0 so the
required near-miss could run in the same invocation, as documented in
[m5-t1b-deep-after-t8.md](m5-t1b-deep-after-t8.md). The scale step was never
reached here: the wrapper exclusion did not fire. Its SHA-256 is
`a58f55f7a829e721042c919d48514ff11a7e26a853a269561fbd0ad859abad78`.
No generator success is claimed.

## Red step and owner

**Owner: triage, deep conformance timeout classification and run recording;
follow-up owner: builder (untrusted conformance runners), if classification
finds a runner defect.** The relevant paths are `frontend/conformance/`
and `frontend/cli/src/main/java/achates/cli/ConformanceCommand.java`; a demonstrated completed-value
runtime disagreement would be handed to M5-T2b's trusted builder. This run
establishes four timeout comparisons, without establishing a runtime defect.

Deep conformance ran all **125 entries**, **12,896,947 rows**: **123 pass,
two fail**, four mismatches, four timeouts, no reported crashes. The failures
are `jdk_arraycopy_b` (one JVM timeout) and `jdk_arrays_copyof_s` (two JVM
and one model timeout). The default per-call limit remains **2,000 ms** on
each side; startup allowance remains **10 s**. PLAN D13 and docs/testing.md
section 2.1 require investigating a timeout and forbid counting it as pass.
Host load alone does not clear these rows. Nothing was dropped, relaxed,
re-pinned or rerun.

Exact failing rows and outcomes from this single invocation:

```text
jdk_arraycopy_b fail        107535         1        1      95644       3100
  jdk_arraycopy_b row 91208 mismatch: {"v":"achates-value/0.1","args":[[7,-7,10,-10,15],-2147483648,null,524507440,4,true]}
    jvm:   {"v":"achates-value/0.1","timeout":true}
    model: {"v":"achates-value/0.1","throw":"java.lang.ArrayIndexOutOfBoundsException"}
  jdk_arraycopy_b: 1 JVM timeout(s), 0 model timeout(s), 0 crash(es): a timeout is never a pass (D13)
jdk_arrays_copyof_s fail        100884         3        3      84748      10129
  jdk_arrays_copyof_s row 31414 mismatch: {"v":"achates-value/0.1","args":[[-15133],-1]}
    jvm:   {"v":"achates-value/0.1","throw":"java.lang.NegativeArraySizeException"}
    model: {"v":"achates-value/0.1","timeout":true}
  jdk_arrays_copyof_s row 38345 mismatch: {"v":"achates-value/0.1","args":[[-31958,255,-128,-12263,4095],100]}
    jvm:   {"v":"achates-value/0.1","timeout":true}
    model: {"v":"achates-value/0.1","ok":[-31958,255,-128,-12263,4095,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],"post":[]}
  jdk_arrays_copyof_s row 56586 mismatch: {"v":"achates-value/0.1","args":[[5,-16456,1023],-17]}
    jvm:   {"v":"achates-value/0.1","timeout":true}
    model: {"v":"achates-value/0.1","throw":"java.lang.NegativeArraySizeException"}
  jdk_arrays_copyof_s: 2 JVM timeout(s), 1 model timeout(s), 0 crash(es): a timeout is never a pass (D13)
```

The conformance command returned 1 naturally; the tier reported
`FAILED (1)`, 2,508.9 s wall / 3,391.7 CPU s. `make deep` then returned 2.
A read-only thread snapshot during the long step showed all four workers
active in `Rows.randomGeneral`, doing array-pool lookups through
`ArrayList.indexOf`; the CLI prints its aggregate report only after its
futures finish. The foreground command was allowed to finish without a
setting change or extra input.

## Completed and unstarted checks

The gate prerequisite passed: all **72 review rows** passed or reused valid
passing memo results; no review set exceeded its cap and none was cancelled.
The repaired M3-T12 row passed (182.6 s), the re-based M5-F3a row passed
(55.7 s), M3-T18's pins passed, and M5-T1b/M5-T1c passed (11.2 / 61.6 s).
The full Gradle and Lean builds, generated-code build, determinism, 35-root
JDK closure, coverage, licenses (104 public fixtures), quick conformance and
quick near-miss passed. All 1,690 IR documents, 1,690 manifests and 8,450 Lean
modules stayed equal. Quick differential passed **11,509 methods / 1,189
units / 2,368,665 rows**, zero mismatches or errors. Evidence judged all
10,927 entries pass, with no pending, failed, stale or missing evidence.

| Later step | Result in this invocation | Owner / scope |
|---|---|---|
| Affected module deepTest | PASS, independently audited below | 20 selected modules |
| Deep conformance | FAILED (1), four timeout comparisons | triage; conformance builder after classification |
| Affected deep differential | NOT RUN after the red step | acceptance incomplete for both tasks |
| 9,999-program scale generator | NOT RUN; authorized exclusion, never reached | operator/triage scale run |
| Fresh-seed 50-program near-miss | NOT RUN after the red step | acceptance incomplete for both tasks |

The raw skipped tier rows for AFFECTED review expansion and the future M5,
M7 and M8 work are the script's existing scope declarations. They are not
JUnit test skips. Neither required unstarted check is treated as green.

## Every selected module's deepTest XML

The Gradle deep row returned 0 (3,089.5 s), and was judged independently by
its JUnit XML. At launch there were **zero** existing deep XML reports.
The final audit parsed all **24 XML files**, checked root counts and every
`testcase` for `failure`, `error` and `skipped` elements, and checked for a
hidden `TestExecutionResult [status = FAILED` report. **92 tests passed;
zero failures, errors, skips or missing selected results.** All XML hashes
remained unchanged between the completed-module audit and tier exit.

The source tag inventory has **54 selected methods**: three parameterized
methods have two compiler invocations each, and one dynamic factory has
35 fixture cases plus its interpreter-budget assertion. These expand to
exactly 92 XML results. Every ordinary selected method, both invocations of
each parameterized method, and every dynamic case name match the reports.
The 13 zero-result modules have no deep-tagged tests; their selection is
empty, not an absent or aborted selected suite. Suite times below are sums
of XML suite times and are not the Gradle step's elapsed time.

| Module | XML files | Tests | Failures | Errors | Skips | Suite seconds | Verdict |
|---|---:|---:|---:|---:|---:|---:|---|
| `:frontend:adapter` | 0 | 0 | 0 | 0 | 0 | 0 | EMPTY DEEP SELECTION |
| `:frontend:affected` | 0 | 0 | 0 | 0 | 0 | 0 | EMPTY DEEP SELECTION |
| `:frontend:cli` | 3 | 7 | 0 | 0 | 0 | 1372.338 | PASS |
| `:frontend:conformance` | 1 | 5 | 0 | 0 | 0 | 107.48 | PASS |
| `:frontend:coverage` | 0 | 0 | 0 | 0 | 0 | 0 | EMPTY DEEP SELECTION |
| `:frontend:diff` | 0 | 0 | 0 | 0 | 0 | 0 | EMPTY DEEP SELECTION |
| `:frontend:emit` | 5 | 8 | 0 | 0 | 0 | 1298.849 | PASS |
| `:frontend:evidence` | 0 | 0 | 0 | 0 | 0 | 0 | EMPTY DEEP SELECTION |
| `:frontend:fixture` | 0 | 0 | 0 | 0 | 0 | 0 | EMPTY DEEP SELECTION |
| `:frontend:ir` | 0 | 0 | 0 | 0 | 0 | 0 | EMPTY DEEP SELECTION |
| `:frontend:jdkclosure` | 0 | 0 | 0 | 0 | 0 | 0 | EMPTY DEEP SELECTION |
| `:frontend:jvmrun` | 0 | 0 | 0 | 0 | 0 | 0 | EMPTY DEEP SELECTION |
| `:frontend:license` | 0 | 0 | 0 | 0 | 0 | 0 | EMPTY DEEP SELECTION |
| `:frontend:lift` | 2 | 4 | 0 | 0 | 0 | 274.370 | PASS |
| `:frontend:own` | 1 | 3 | 0 | 0 | 0 | 11.225 | PASS |
| `:frontend:scan` | 0 | 0 | 0 | 0 | 0 | 0 | EMPTY DEEP SELECTION |
| `:frontend:structure` | 8 | 61 | 0 | 0 | 0 | 2958.931 | PASS |
| `:frontend:value` | 0 | 0 | 0 | 0 | 0 | 0 | EMPTY DEEP SELECTION |
| `:frontend:verify` | 0 | 0 | 0 | 0 | 0 | 0 | EMPTY DEEP SELECTION |
| `:generator` | 4 | 4 | 0 | 0 | 0 | 288.224 | PASS |

The CLI Kotlin-twin test that previously held a skipped code-cache failure
now has a fresh passing result; the CLI's seven results are all passing.
Observed deep JVM command lines use M5-T8's default tiered compiler, with
`-XX:+UseSerialGC -XX:-UsePerfData -Xmx512m` and no `TieredStopAtLevel=1`.
No JVM flag was changed for this run.

## Full raw tier table and probe readings

```text
tier deep: step                              result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  2.1        -        -
install the achates command                  ok                  0.4     none      0.5
achates fixtures lint                        ok                  1.1     none      1.8
achates fixtures build                       ok                  4.0     none      7.3
achates fixtures list                        ok                  1.5     none      3.1
no forbidden keyword in AchatesExec          ok                  0.0     none      0.0
mutation runner self-test                    ok                  6.1     none      5.7
make check-promise                           ok                  0.0     none      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1     none      0.0
gradle build                                 ok                  2.9     none      1.3
golden IR and Lean of the fixtures           ok                  7.1     none      9.7
JDK model closure (35 roots)                 ok                  2.1     none      1.3
make check-roles                             ok                  5.1     none      1.3
review fixtures: M0-T3b                      ok (memoized)       0.0        -        -
review fixtures: M0-T4                       ok (memoized)       0.0        -        -
review fixtures: M0-T5                       ok (memoized)       0.0        -        -
review fixtures: M0-T6                       ok (memoized)       0.0        -        -
review fixtures: M1-S1                       ok                 62.3     none     30.0     1.00     30.0         0/0ms
review fixtures: M1-S2                       ok                 23.5     none     15.5     1.00     15.5         0/0ms
review fixtures: M1-T1a                      ok (memoized)       0.0        -        -
review fixtures: M1-T1d                      ok                 53.9     none     28.9     1.00     28.9         0/0ms
review fixtures: M1-T2                       ok                 31.7     none     19.5     1.00     19.5         0/0ms
review fixtures: M1-T3                       ok (memoized)       0.0        -        -
review fixtures: M1-T6                       ok                 81.2     none     40.6     1.00     40.6         0/0ms
review fixtures: M2-S1                       ok                 25.4     none     18.5     1.00     18.5         0/0ms
review fixtures: M2-T1a                      ok                 54.3     none     31.1     1.00     31.1         0/0ms
review fixtures: M2-T1c                      ok                 20.9     none     13.2     1.00     13.2         0/0ms
review fixtures: M2-T1d                      ok                 45.0     none     31.9     1.00     31.9         0/0ms
review fixtures: M2-T1e                      ok                 38.2     none     26.3     1.00     26.3         0/0ms
review fixtures: M2-T2a                      ok (memoized)       0.0        -        -
review fixtures: M2-T2b                      ok (memoized)       0.0        -        -
review fixtures: M2-T3a                      ok (memoized)       0.0        -        -
review fixtures: M2-T3b                      ok                 79.3     none     45.1     1.00     45.1         0/0ms
review fixtures: M2-T6a                      ok                 55.2     none     26.7     1.00     26.7         0/0ms
review fixtures: M3-D2spike                  ok                 79.7     none     41.4     1.00     41.4         0/0ms
review fixtures: M3-R2                       ok                 99.2     none     48.8     1.00     48.8         0/0ms
review fixtures: M3-S1                       ok                 33.8     none     20.3     1.00     20.3         0/0ms
review fixtures: M3-T11                      ok                 50.0     none     19.1     1.00     19.1         0/0ms
review fixtures: M3-T12                      ok                182.6     none     31.1     1.00     31.1         0/0ms
review fixtures: M3-T13a                     ok                 68.5     none     24.5     1.00     24.5         0/0ms
review fixtures: M3-T16b                     ok (memoized)       0.0        -        -
review fixtures: M3-T18                      ok                  0.3     none      0.1     1.00      0.1         0/0ms
review fixtures: M3-T1a                      ok                 56.1     none     35.1     1.04     33.5         0/0ms
review fixtures: M3-T1c                      ok                 37.8     none     26.5     1.00     26.5         0/0ms
review fixtures: M3-T3a                      ok                 42.1     none     23.3     1.00     23.3         0/0ms
review fixtures: M3-T3b                      ok                 67.4     none     38.5     1.00     38.5         0/0ms
review fixtures: M3-T3c                      ok                130.8     none     34.6     1.00     34.6         0/0ms
review fixtures: M3-T4a                      ok                104.2     none     51.7     1.00     51.7         0/0ms
review fixtures: M3-T6                       ok                 50.1     none     25.1     1.00     25.1         0/0ms
review fixtures: M4-F2                       ok                 17.2     none      6.6     none      6.6         0/0ms
review fixtures: M4-F4                       ok                 30.6     none     12.1     1.00     12.1         0/0ms
review fixtures: M4                          ok                 22.5     none      9.3     1.02      9.1         0/0ms
review fixtures: M4-T15a                     ok                 20.6     none      6.4     1.02      6.2         0/0ms
review fixtures: M4-T15b                     ok                 18.6     none      7.4     1.00      7.4         0/0ms
review fixtures: M4-T16b                     ok                 10.9     none      6.3     1.00      6.3         0/0ms
review fixtures: M4-T16c                     ok                 45.2     none     15.9     1.00     15.9         0/0ms
review fixtures: M4-T16d                     ok                 51.5     none     25.2     1.00     25.2         0/0ms
review fixtures: M4-T1a                      ok                  7.1     none      4.1     none      4.1         0/0ms
review fixtures: M4-T1c                      ok                 16.1     none      6.4     1.02      6.3         0/0ms
review fixtures: M4-T1d                      ok                 61.0     none     21.8     1.00     21.8         0/0ms
review fixtures: M4-T1e                      ok                 25.9     none      9.6     1.00      9.6         0/0ms
review fixtures: M4-T2a                      ok                 36.0     none     15.8     1.00     15.8         0/0ms
review fixtures: M4-T2b                      ok                 68.3     none     35.0     1.00     35.0         0/0ms
review fixtures: M4-T3a                      ok                 63.9     none     25.1     1.00     25.1         0/0ms
review fixtures: M4-T3b                      ok                 18.3     none      9.0     1.02      8.8         0/0ms
review fixtures: M4-T4a                      ok                 71.3     none     39.1     1.02     38.2         0/0ms
review fixtures: M4-T4b                      ok                 87.2     none     41.6     1.02     40.7         0/0ms
review fixtures: M4-T6                       ok                 33.0     none     14.2     1.00     14.2         0/0ms
review fixtures: M4-T8e                      ok                 82.6     none     30.2     1.00     30.2         0/0ms
review fixtures: M5-cpubudget                ok (memoized)       0.0        -        -
review fixtures: M5-diffmemo                 ok                 38.3     none     15.1     1.00     15.1         0/0ms
review fixtures: M5-F3a                      ok                 55.7     none     22.1     1.00     22.1         0/0ms
review fixtures: M5-F4                       ok                 29.8     none     13.7     1.00     13.7         0/0ms
review fixtures: M5-t0warm                   ok                 17.5     none      4.5     1.02      4.4         0/0ms
review fixtures: M5-T10a                     ok (memoized)       0.0        -        -
review fixtures: M5-T1a                      ok                 41.9     none     17.7     1.00     17.7         0/0ms
review fixtures: M5-T1b                      ok                 11.2     none      7.0     none      7.0         0/0ms
review fixtures: M5-T1c                      ok                 61.6     none     25.7     1.00     25.7         0/0ms
review fixtures: M5-T1-f2                    ok                 31.3     none     12.7     1.00     12.7         0/0ms
review fixtures: M5-T2a                      ok                127.0     none     34.9     1.00     34.9         0/0ms
review fixtures: M5-T2b                      ok (memoized)       0.0        -        -
review fixtures: M5-T2d                      ok                 15.2     none      6.4     1.00      6.4         0/0ms
review fixtures: M5-T7b                      ok                  0.3     none      0.0     1.00      0.0         0/0ms
build of generated code                      ok                 73.7     none     96.3
conformance --profile quick                  ok                  9.1     none      9.8
determinism check (extract, lean twice, cmp) ok                245.5     none    242.8
near-miss quick (11 programs, all compilers) ok                  7.4     none     10.2
diff --profile quick, fixtures + generated   ok                100.0     none    149.4
evidence --all                               ok                110.3     none    120.8
coverage rule (achates coverage)             ok                  4.7     none      5.2
licenses of the public fixtures (achates licenses check) ok                  6.3     none      5.8
review fixtures: M1-T4b                      ok (memoized)       0.0        -        -
review fixtures: M3-T2                       ok (memoized)       0.0        -        -
gradle deepTest (affected since b9d9eabb)    ok               3089.5     none      4.6
conformance --profile deep --affected        FAILED (1)       2508.9     none   3391.7
review fixtures, left-out paths and --deep   skipped (AFFECTED)        -        -        -
mutation analysis                            skipped (M5)          -        -        -
real-world corpora                           skipped (M7)          -        -        -
proof regression (make proofs)               skipped (M8)          -        -        -
gradle daemons                               accounting            -        -      0.0
the gate's own shell                         accounting            -        -   4667.2
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at     79.3  took   2.8  cpu   1.8  factor 1.00
  at    102.3  took   4.0  cpu   1.8  factor 1.00
  at    126.3  took   4.2  cpu   1.8  factor 1.00
  at    150.6  took   3.4  cpu   1.8  factor 1.00
  at    174.1  took   4.4  cpu   1.8  factor 1.00
  at    198.5  took   4.2  cpu   2.1  factor 1.10
  at    222.7  took   4.6  cpu   2.0  factor 1.06
  at    247.4  took   3.8  cpu   1.9  factor 1.02
  at    271.3  took   2.6  cpu   1.7  factor 1.00
  at    294.0  took   8.3  cpu   1.8  factor 1.00
  at    322.4  took   4.1  cpu   1.8  factor 1.00
  at    346.5  took   4.7  cpu   1.8  factor 1.00
  at    371.3  took   3.6  cpu   1.8  factor 1.00
  at    394.9  took   7.2  cpu   1.9  factor 1.02
  at    422.4  took   5.2  cpu   1.9  factor 1.01
  at    447.7  took   5.4  cpu   1.9  factor 1.04
  at    473.2  took   6.1  cpu   2.0  factor 1.06
  at    499.3  took  13.0  cpu   1.9  factor 1.02
  at    532.4  took  11.0  cpu   1.8  factor 1.00
  at    563.5  took  10.6  cpu   2.0  factor 1.05
  at    594.2  took   3.5  cpu   1.8  factor 1.00
  at    617.7  took   5.0  cpu   1.9  factor 1.02
  at    642.8  took   4.0  cpu   1.8  factor 1.00
  at    666.9  took   3.8  cpu   1.8  factor 1.00
  at    690.8  took   5.4  cpu   1.8  factor 1.00
  at    716.3  took   4.9  cpu   1.8  factor 1.00
  at    741.3  took   4.0  cpu   1.8  factor 1.00
  at    765.4  took   4.5  cpu   1.7  factor 1.00
  at    790.1  took   5.9  cpu   1.8  factor 1.00
  at    816.0  took   4.6  cpu   1.8  factor 1.00
  at    840.7  took   5.5  cpu   1.8  factor 1.00
  at    866.3  took   6.0  cpu   1.8  factor 1.00
  at    892.4  took   6.8  cpu   1.9  factor 1.02
  at    919.2  took   3.0  cpu   1.8  factor 1.00
total FAILED wall=6534.4 budget=0 limit=0.0 C=9987.5 f=1.00 judged=9987.5 Q=4/1 S=0.0
make: *** [Makefile:23: deep] Error 1
command_wall_seconds=6535.761
```

## Record commit T0

The mandatory foreground `make t0` passed once before the record commit:
**10.8 s wall**, **11.5 s judged CPU / 240 s share**, factor 1.00, exit 0.
No affected product result changed; its smoke differential reports nothing
affected since HEAD. The normal commit hook remains enabled.

```text
tier t0: step                                result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  2.4        -        -
gradle test (excluding deep, gate)           ok (memoized)       0.0        -        -
install the achates command                  ok                  0.2    173.3      0.3
achates fixtures lint                        ok                  0.6    173.0      0.8
achates fixtures build (--affected)          ok                  0.7    172.4      1.0
achates fixtures list                        ok                  0.9    171.6      1.1
golden IR and Lean of the fixtures (--affected) ok                  0.7    170.7      1.0
lake build AchatesExec                       ok                  0.1    175.5      0.0
achates diff --affected --profile smoke      ok                  0.4    169.9      0.6
gradle daemons                               accounting            -        -      0.0
the gate's own shell                         accounting            -        -      6.3
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at      0.0  took   1.2  cpu   1.7  factor 1.00
total ok wall=10.8 budget=60 limit=180.0 C=11.5 f=1.00 judged=11.5 Q=4/1 S=240.0
```

## Handoff and preservation

M5-T1c remains in Tasks in progress, with this red step and its owner;
M5-T1b's shared affected-deep acceptance is incomplete too. Stop here after
recording and the mandatory passing commit T0. No review request or review
file edit: all **99 tracked docs/reviews files** match the hashes captured
after the authorized merges, including both standing approvals. Constants
waiting lines stay unchanged for M5-T1d's activation.

T1/T2 output is recorded here because `docs/runs/**` is outside
builder-trusted's allowlist. Triage should copy this full table and the module
XML audit to `docs/runs/M5.md`, then classify the four timeout rows under
PLAN §9.6 / docs/testing.md section 2.1 before assigning a fix. No acceptance
retry was performed in this session.
