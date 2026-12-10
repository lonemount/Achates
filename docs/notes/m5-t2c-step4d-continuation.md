# M5-T2c round 4, step 4d: continuation after the M2 reader repair

Builder-trusted, 2026-10-10, launch HEAD `8564e76e7930980d80590e4bf9c1bc91a012ff2a`, main snapshot `1e1ac40c48777b126312fcf2a3480429dacfa862`. The operator authorized one gate and one affected deep after the reviewer repaired the stale M2 reader. The activation and step-5 component/lint/golden/evidence acceptance remain as recorded in `m5-t2c-step4d.md`; those commands were not repeated. The existing triage run-log patch is untouched (SHA-256 `32c26439679470d8111af10b894d2523467b08ae165df7709cda4aef88cc3ba8`). No product, fixture, verdict, golden, stored evidence, comparison, timeout, budget, wall limit, CPU share or probe quiet CPU change.

## One foreground gate: PASS

One shell launch in one tool call, held in the same foreground executor through exit, without a detached process or separate wait shell. UTC 07:34:57 to 07:49:32. Enclosing wall 875.541 s; tier wall 873.7 s, fixed limit 1800 s, judged CPU 1749.2 / 2400 s share, factor 1.00, Q 4, exit 0. All steps completed and passed; no cap failure or cancellation. Seventy review rows pass, 24 memoized, including M2-T6a and M5-T2c (231 checks, 37.0 CPU s). The host's one-minute load was 21.67 at launch, observed up to 54.40 during the run, and 32.71 at exit. Resources: cpu.max `400000 100000`, cpu.weight `303`, memory.max `10737418240`.

Full quick differential: 12,319/12,319 methods in 1,265 units; 2,511,830 rows, zero mismatches/errors, all methods memoized. Evidence: 11,891/11,891 methods pass, 9,748 differential results read. All 1,785 IR/manifest pairs and 9,237 Lean modules equal. Raw output and command timings: ignored `build/m5-t2c-step4d-continuation-20261010/gate.log`.

```bash
set -o pipefail
TIMEFORMAT='command_wall_seconds=%3R command_user_seconds=%3U command_system_seconds=%3S'
{ date -u '+started_utc=%Y-%m-%dT%H:%M:%SZ'; cat /proc/loadavg;
  time make gate; gate_rc=$?;
  date -u '+finished_utc=%Y-%m-%dT%H:%M:%SZ'; cat /proc/loadavg;
  printf 'gate_exit=%s\n' "$gate_rc"; exit "$gate_rc";
} 2>&1 | tee build/m5-t2c-step4d-continuation-20261010/gate.log
```

```text
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  2.5        -        -
install the achates command                  ok                  0.6   1794.7      0.4
achates fixtures lint                        ok                  1.0   1792.1      0.8
achates fixtures build                       ok                  2.8   1791.0      3.6
achates fixtures list                        ok                  1.1   1788.2      1.2
no forbidden keyword in AchatesExec          ok                  0.0   1786.9      0.0
mutation runner self-test                    ok                  4.7   1786.8      4.9
make check-promise                           ok                  0.0   1781.8      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1   1795.5      0.0
gradle build                                 ok (memoized)       0.0        -        -
golden IR and Lean of the fixtures           ok                  6.3    946.7      4.4
JDK model closure (35 roots)                 ok                  4.2    946.3      1.9
make check-roles                             ok                 17.8    964.4      8.1
review fixtures: M0-T3b                      ok (memoized)       0.0        -        -
review fixtures: M0-T4                       ok (memoized)       0.0        -        -
review fixtures: M0-T5                       ok (memoized)       0.0        -        -
review fixtures: M0-T6                       ok (memoized)       0.0        -        -
review fixtures: M1-S1                       ok                 90.4   1329.5     32.5     1.00     32.5         0/0ms
review fixtures: M1-S2                       ok                 18.7    998.7     15.2     1.00     15.2         0/0ms
review fixtures: M1-T1a                      ok (memoized)       0.0        -        -
review fixtures: M1-T1d                      ok (memoized)       0.0        -        -
review fixtures: M1-T2                       ok                 26.1   1051.7     20.5     1.00     20.5         0/0ms
review fixtures: M1-T3                       ok (memoized)       0.0        -        -
review fixtures: M1-T6                       ok (memoized)       0.0        -        -
review fixtures: M2-S1                       ok                 17.1    981.7     18.4     1.00     18.4         0/0ms
review fixtures: M2-T1a                      ok (memoized)       0.0        -        -
review fixtures: M2-T1c                      ok                 18.4   1013.5     13.0     1.00     13.0         0/0ms
review fixtures: M2-T1d                      ok                 45.7   1238.7     33.0     1.00     33.0         0/0ms
review fixtures: M2-T1e                      ok                 43.6   1318.9     29.8     1.00     29.8         0/0ms
review fixtures: M2-T2a                      ok                 34.0   1263.2     23.0     1.02     22.5         0/0ms
review fixtures: M2-T2b                      ok                 74.2   1498.4     31.9     1.00     31.9         0/0ms
review fixtures: M2-T3a                      ok (memoized)       0.0        -        -
review fixtures: M2-T3b                      ok                 75.6   1418.8     45.2     1.00     45.2         0/0ms
review fixtures: M2-T6a                      ok                 61.4   1192.7     28.1     1.02     27.5         0/0ms
review fixtures: M3-D2spike                  ok                 87.5   1343.0     40.6     1.00     40.6         0/0ms
review fixtures: M3-R2                       ok (memoized)       0.0        -        -
review fixtures: M3-S1                       ok                 33.1   1133.2     20.6     1.00     20.6         0/0ms
review fixtures: M3-T11                      ok (memoized)       0.0        -        -
review fixtures: M3-T12                      ok                 94.0   1423.8     19.6     1.00     19.6         0/0ms
review fixtures: M3-T13a                     ok (memoized)       0.0        -        -
review fixtures: M3-T16b                     ok (memoized)       0.0        -        -
review fixtures: M3-T18                      ok                  0.4    938.8      0.1     none      0.1         0/0ms
review fixtures: M3-T1a                      ok                 42.6   1129.0     34.7     1.00     34.7         0/0ms
review fixtures: M3-T1c                      ok                 34.2   1111.0     26.5     1.00     26.5         0/0ms
review fixtures: M3-T3a                      ok                 38.4   1075.1     23.2     1.00     23.2         0/0ms
review fixtures: M3-T3b                      ok                 66.7   1228.8     39.3     1.00     39.3         0/0ms
review fixtures: M3-T3c                      ok                 74.9   1394.1     35.6     1.00     35.6         0/0ms
review fixtures: M3-T4a                      ok (memoized)       0.0        -        -
review fixtures: M3-T6                       ok                 50.8   1184.1     26.0     1.02     25.5         0/0ms
review fixtures: M4-F2                       ok                  9.7    960.8      6.5     1.00      6.5         0/0ms
review fixtures: M4-F4                       ok                 24.5   1076.6     12.3     1.00     12.3         0/0ms
review fixtures: M4                          ok                 11.1    966.8      7.0     1.00      7.0         0/0ms
review fixtures: M4-T15a                     ok                 12.9    994.8      5.7     1.00      5.7         0/0ms
review fixtures: M4-T15b                     ok                 12.0    951.0      7.1     none      7.1         0/0ms
review fixtures: M4-T16b                     ok                  8.7    955.6      6.2     none      6.2         0/0ms
review fixtures: M4-T16c                     ok                 31.5   1010.6     16.2     1.00     16.2         0/0ms
review fixtures: M4-T16d                     ok                 55.4   1130.7     25.6     1.00     25.6         0/0ms
review fixtures: M4-T1a                      ok                  5.5    942.0      3.9     none      3.9         0/0ms
review fixtures: M4-T1c                      ok                 10.8    950.5      6.1     none      6.1         0/0ms
review fixtures: M4-T1d                      ok (memoized)       0.0        -        -
review fixtures: M4-T1e                      ok                 14.4    975.4      8.8     none      8.8         0/0ms
review fixtures: M4-T2a                      ok                 37.7   1051.3     16.0     1.00     16.0         0/0ms
review fixtures: M4-T2b                      ok (memoized)       0.0        -        -
review fixtures: M4-T3a                      ok                 70.6   1255.2     26.4     1.00     26.4         0/0ms
review fixtures: M4-T3b                      ok                 16.3    978.9      7.4     none      7.4         0/0ms
review fixtures: M4-T4a                      ok (memoized)       0.0        -        -
review fixtures: M4-T4b                      ok                 78.7   1498.2     41.5     1.00     41.5         0/0ms
review fixtures: M4-T6                       ok                 27.2   1025.3     14.6     1.00     14.6         0/0ms
review fixtures: M4-T8e                      ok (memoized)       0.0        -        -
review fixtures: M5-cpubudget                ok (memoized)       0.0        -        -
review fixtures: M5-diffmemo                 ok                 28.6   1027.6     15.3     1.00     15.3         0/0ms
review fixtures: M5-F3a                      ok                 50.3   1161.7     22.6     1.00     22.4         0/0ms
review fixtures: M5-F4                       ok                 25.5   1036.4     13.8     1.00     13.8         0/0ms
review fixtures: M5-t0warm                   ok                 12.6    979.7      2.8     none      2.8         0/0ms
review fixtures: M5-T1a                      ok                 34.6   1086.1     17.3     1.00     17.3         0/0ms
review fixtures: M5-T1-f2                    ok                 22.3    998.0     12.0     1.00     12.0         0/0ms
review fixtures: M5-T2a                      ok (memoized)       0.0        -        -
review fixtures: M5-T2b                      ok (memoized)       0.0        -        -
review fixtures: M5-T2c                      ok                 71.6   1099.6     37.0     1.00     37.0         0/0ms
review fixtures: M5-T2d                      ok                 11.5    962.2      6.5     1.00      6.5         0/0ms
review fixtures: M5-T7b                      ok                  0.2    939.3      0.0     none      0.0         0/0ms
build of generated code                      ok                168.1   1498.8    143.9
conformance --profile quick                  ok                 11.1   1274.9      7.5
determinism check (extract, lean twice, cmp) ok                103.4   1498.0     41.5
near-miss quick (11 programs, all compilers) ok                  5.7    940.1      3.8
diff --profile quick, fixtures + generated   ok                117.5   1330.2    145.2
evidence --all                               ok                 83.2   1212.5    112.4
coverage rule (achates coverage)             ok                  3.8   1786.9      1.6
licenses of the public fixtures (achates licenses check) ok                  6.4   1786.9      4.2
review fixtures: M1-T4b                      ok (memoized)       0.0        -        -
review fixtures: M3-T2                       ok (memoized)       0.0        -        -
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at      0.0  took   1.7  cpu   1.8  factor 1.00
  at    301.5  took   3.2  cpu   1.8  factor 1.00
  at    324.7  took   3.6  cpu   1.8  factor 1.00
  at    348.4  took   4.0  cpu   1.9  factor 1.00
  at    372.4  took   3.6  cpu   1.9  factor 1.01
  at    396.1  took   4.3  cpu   1.8  factor 1.00
  at    420.5  took   4.4  cpu   1.8  factor 1.00
  at    445.0  took   5.2  cpu   1.8  factor 1.00
  at    470.3  took   3.2  cpu   1.8  factor 1.00
  at    493.6  took   6.7  cpu   1.9  factor 1.02
  at    520.3  took   4.3  cpu   1.8  factor 1.00
  at    544.7  took   6.0  cpu   1.9  factor 1.02
  at    570.8  took   3.5  cpu   1.8  factor 1.00
  at    594.4  took   5.6  cpu   1.9  factor 1.00
  at    620.0  took   6.4  cpu   2.0  factor 1.09
  at    646.5  took   5.5  cpu   1.9  factor 1.02
  at    672.0  took   4.3  cpu   1.9  factor 1.00
  at    696.4  took   4.7  cpu   1.8  factor 1.00
  at    721.2  took   3.8  cpu   1.9  factor 1.03
  at    745.1  took   3.4  cpu   1.8  factor 1.00
  at    768.6  took   4.1  cpu   1.9  factor 1.00
  at    792.8  took   4.4  cpu   1.8  factor 1.00
  at    817.3  took   2.8  cpu   1.7  factor 1.00
  at    840.2  took   3.1  cpu   1.8  factor 1.00
  at    863.4  took   2.5  cpu   1.9  factor 1.03
total ok wall=873.7 budget=600 limit=1800.0 C=1749.2 f=1.00 judged=1749.2 Q=4/1 S=2400.0 (wall over the budget)
command_wall_seconds=875.541 command_user_seconds=1452.577 command_system_seconds=338.418
finished_utc=2026-10-10T07:49:32Z
32.71 39.85 32.32 15/1783 275035
gate_exit=0
```

## One affected deep: FAILED solely at sizeFromElem

The sole foreground launch ran from 07:50:50 to 09:23:13 UTC, enclosing wall 5543.054 s; tier wall 5541.3 s, reported CPU 8953.5 s, factor 1.00, Q 4, make exit 2. Deep has no budget or wall limit. The unchanged affected inventory selects ten modules: adapter, cli, coverage, emit, evidence, fixture, ir, lift, own, structure. Five have an empty deep selection; the other five have 45 source test methods expanding to 83 expected cases (CLI 7, emit 8, lift 4, own 3, structure 61). No deep XML existed before the run. Every resulting suite and actual case was audited for failures, errors, skips and missing/unexpected results, independently of the Gradle exit code.

Only the exact default twelve-argument scale launch is excluded by the ignored task CLI wrapper: `diff --method all --profile quick --no-fixtures --generated 9999 --gen-seed <nonnegative seed> --gen-chunk 25`. Like M5-T1c's run, it prints NOT RUN and returns 0 to allow the later required near-miss; every other invocation delegates to bin/achates. An excluded step is not a pass. The copied historical wrapper was narrowed to this exact argument list and its return changed from 125 to 0, matching that documented behavior. SHA-256 `24071c1462df4dd68031109a1fd9aa9683852ce5f55fb15c52765289ea00a60d`. No required step is excluded.

```bash
set -o pipefail
TIMEFORMAT='command_wall_seconds=%3R command_user_seconds=%3U command_system_seconds=%3S'
{ date -u '+started_utc=%Y-%m-%dT%H:%M:%SZ'; cat /proc/loadavg;
  time AFFECTED=1 AFFECTED_SINCE=1e1ac40c48777b126312fcf2a3480429dacfa862 \
    ACHATES_CLI="$PWD/build/m5-t2c-step4d-continuation-20261010/no-scale-cli" make deep;
  deep_rc=$?; date -u '+finished_utc=%Y-%m-%dT%H:%M:%SZ'; cat /proc/loadavg;
  printf 'deep_exit=%s\n' "$deep_rc"; exit "$deep_rc";
} 2>&1 | tee build/m5-t2c-step4d-continuation-20261010/deep.log
```

The full gate prerequisite passed, including all 70 review sets (memoized). Deep tests and conformance passed. The sole failing step is the affected differential: 12,317 pass / two compiler instances of sizeFromElem fail; no not-modeled method or error. The tier stops there, without reaching the scale generator or the fresh-seed near-miss. The generator remains NOT RUN, never a passed task step. The near-miss is run separately below as instructed. Host one-minute load was 26.47 at launch, observed up to 59.17 during the gate portion, and 17.98 at exit. No tier retry, cancellation, budget, count or resource change.

## JUnit XML audit at the Gradle step's end: PASS

All 83 expected cases in 19 XML reports pass. Each suite's counters agree with its actual testcase elements; no failure, error or skipped element exists. The source inventory covers all 45 selected methods, the javac/ECJ parameterized invocations, the 36 dynamic cases derived from ReviewedM3DocumentsTest's source-file recipe, and the five empty deep selections. The initial audit mistook JUnit's parameterized display names `[1] javac` and `[2] ecj` for method-name prefixes. The corrected matcher uses the single selected source method in each of those classes and compares the complete expected display-name list strictly; dynamic display names are also compared to the source recipe. No test, comparison or selected case changed, and no test was rerun. Both audits are retained in the ignored run directory.

| Module | XML reports | Tests | Fail / error / skip | Suite seconds | Result |
|---|---:|---:|---:|---:|---|
| `:frontend:adapter` | 0 | 0 | 0 / 0 / 0 | 0.000 | EMPTY DEEP SELECTION |
| `:frontend:cli` | 3 | 7 | 0 / 0 / 0 | 1307.221 | PASS |
| `:frontend:coverage` | 0 | 0 | 0 / 0 / 0 | 0.000 | EMPTY DEEP SELECTION |
| `:frontend:emit` | 5 | 8 | 0 / 0 / 0 | 1236.181 | PASS |
| `:frontend:evidence` | 0 | 0 | 0 / 0 / 0 | 0.000 | EMPTY DEEP SELECTION |
| `:frontend:fixture` | 0 | 0 | 0 / 0 / 0 | 0.000 | EMPTY DEEP SELECTION |
| `:frontend:ir` | 0 | 0 | 0 / 0 / 0 | 0.000 | EMPTY DEEP SELECTION |
| `:frontend:lift` | 2 | 4 | 0 / 0 / 0 | 284.556 | PASS |
| `:frontend:own` | 1 | 3 | 0 / 0 / 0 | 14.143 | PASS |
| `:frontend:structure` | 8 | 61 | 0 / 0 / 0 | 2678.829 | PASS |

Read-only thread snapshots at 08:33 and 08:39 showed structure advancing from the Kotlin-call test (inside Compilers.onBigStack) to the Java-call test. It completed before 08:44:38; no process was terminated or restarted. The final audit after the deep command's exit confirms all 19 report hashes are unchanged from the Gradle step's end and all 83 cases still pass.

## Deep conformance: PASS

All 125 operations / 12,896,947 rows pass, zero mismatches/timeouts, all operations memoized, 1493.1 s wall. A read-only thread snapshot at 09:05 showed Rows.randomGeneral generating array inputs and searching the existing array pool through ArrayList.indexOf. Harness.runOperation constructs and hashes all rows before cache lookup. Both source files match main. This explains work before a memoized outcome; no count, profile, code, JVM option, cap or memory change was made. The full operation table is retained in the ignored deep log; step timing follows in the final tier table.

## Known-row exception: condition (a) preflight

Main's decision M5-deeprow item 2 allows the known row only when all four conditions hold. Its condition (a) prescribes unchanged method IR/Lean and no branch change to the fixture, `lean/`, or `frontend/{diff,verify,jvmrun,conformance,value,cli,fixture}`. All 98 M3-T4b IR/Lean/manifest files equal the launch main snapshot, and the branch changes none of those paths except four CLI files:

```text
frontend/cli/src/main/java/achates/cli/LeanCommand.java
frontend/cli/src/main/java/achates/cli/LeanPackage.java
frontend/cli/src/test/java/achates/cli/LeanCommandTest.java
frontend/cli/src/test/java/achates/cli/LeanPackageTest.java
```

These are earlier writer/test changes, not changes in this session. Inspection finds that the differential's existing map-based LeanPackage writer and BUILD_SETTINGS are unchanged, while the added template-preserving overload is called by LeanCommand. The sources used by the differential's module-code hash, fixture recipe, runtime/Lake inputs and M3-T4b goldens are unchanged. That narrower dependency inspection does not satisfy the decision's prescribed no-CLI-change check. The task cannot claim the four-condition exception merely from the unchanged goldens or the row's previous occurrence on main. Condition (a) is a stop under item 2's "A failure that misses one of them is red as usual"; the named follow-up is to wait for f1 and run the method alone at deep.

Read-only source inspection: Diff's code key calls Hashes.code on Diff, Verdict, ValueCodec, JvmRunner, HeapMonitor and verify.InputGenerator. Hashes.code hashes their complete module jars, not class dependencies discovered by a source-text scan. RuntimeKey hashes the whole Lean runtime and its Lake inputs. DiffUnits supplies the package's own Lean modules, manifest, BUILD_SETTINGS, shapes and ranges. Report prints its aggregate table only after Diff.run returns; it does not publish partial verdicts while the worker pool is running. MemoCache entries are immutable and installed atomically. None of these APIs was changed, and no cache entry was altered by hand.

## Differential: the known row stays red

The affected differential completed in 835.8 s wall / 1883.3 s reported CPU. It compared 52,236,893 rows across 12,319 methods in 1,265 units: 12,317 pass, two fail, zero not modeled/errors; 11,315 methods memoized. The failures are only `review.Checks#sizeFromElem([II)I`, javac and ECJ, 5,060 rows and 657 mismatches/model timeouts each; zero JVM timeouts or crashes. No failure is counted among the passes.

**Condition (b): holds.** For each compiler, the first failures are rows 1144, 1833, 3505 and 4407, all JVM `out-of-memory`; the fifth reported mismatch is row 4408, whose JVM answer is ArrayIndexOutOfBoundsException. The unchanged BatchProcess.run increments a cumulative failure count and stops when it exceeds MAX_FAILURES = 3. Thus only four rows actually ran and failed. After row 4407 it writes the last timeout line for the remaining 653 rows, which were never run by the model. The exact count is 3 + (5060 - 4407 + 1) = 657. This matches decision M5-deeprow item 1; row 4408 is an unrun model row, not a fifth failed attempt.

**Condition (c): holds.** Main's `docs/notes/M4-T1a-gate.md` section 5 records a scratch main run with the same method failing under both compilers, 657 rows each. The current timeout label rather than crash is the load-dependent label described by decision item 1. It does not make the comparison pass.

The complete current mismatch report:

```text
fail            5060       657      657      1365     10443  review.Checks#sizeFromElem([II)I (javac/review/M3-T4b/Checks)
fail            5060       657      657      1561     10916  review.Checks#sizeFromElem([II)I (ecj/review/M3-T4b/Checks)
  review.Checks#sizeFromElem([II)I (javac/review/M3-T4b/Checks) row 1144 mismatch: {"v":"achates-value/0.1","args":[[2049,-1073741825,1234731977,65536,482019314],2]}
    jvm:   {"v":"achates-value/0.1","fail":"out-of-memory"}
    model: {"v":"achates-value/0.1","timeout":true}
  review.Checks#sizeFromElem([II)I (javac/review/M3-T4b/Checks) row 1833 mismatch: {"v":"achates-value/0.1","args":[[-9,1349222315],1]}
    jvm:   {"v":"achates-value/0.1","fail":"out-of-memory"}
    model: {"v":"achates-value/0.1","timeout":true}
  review.Checks#sizeFromElem([II)I (javac/review/M3-T4b/Checks) row 3505 mismatch: {"v":"achates-value/0.1","args":[[1941361994,2059493090,-33,-67108863,8,-402286574,-989590356,2097835805,1,-1341119352,675676561,32767,1981260081,16,-2147483647,-65535,1556180967],16]}
    jvm:   {"v":"achates-value/0.1","fail":"out-of-memory"}
    model: {"v":"achates-value/0.1","timeout":true}
  review.Checks#sizeFromElem([II)I (javac/review/M3-T4b/Checks) row 4407 mismatch: {"v":"achates-value/0.1","args":[[-5,1931644785,823319205,1385049521,-1132574067],2]}
    jvm:   {"v":"achates-value/0.1","fail":"out-of-memory"}
    model: {"v":"achates-value/0.1","timeout":true}
  review.Checks#sizeFromElem([II)I (javac/review/M3-T4b/Checks) row 4408 mismatch: {"v":"achates-value/0.1","args":[[-263402777,2097153,-1093889833,-1152180058,-1418384055],-128]}
    jvm:   {"v":"achates-value/0.1","throw":"java.lang.ArrayIndexOutOfBoundsException"}
    model: {"v":"achates-value/0.1","timeout":true}
  review.Checks#sizeFromElem([II)I (javac/review/M3-T4b/Checks): 657 mismatch(es) in all
  review.Checks#sizeFromElem([II)I (javac/review/M3-T4b/Checks): 0 JVM timeout(s), 657 model timeout(s), 0 crash(es): a timeout is never a pass (D13)
  review.Checks#sizeFromElem([II)I (ecj/review/M3-T4b/Checks) row 1144 mismatch: {"v":"achates-value/0.1","args":[[2049,-1073741825,1234731977,65536,482019314],2]}
    jvm:   {"v":"achates-value/0.1","fail":"out-of-memory"}
    model: {"v":"achates-value/0.1","timeout":true}
  review.Checks#sizeFromElem([II)I (ecj/review/M3-T4b/Checks) row 1833 mismatch: {"v":"achates-value/0.1","args":[[-9,1349222315],1]}
    jvm:   {"v":"achates-value/0.1","fail":"out-of-memory"}
    model: {"v":"achates-value/0.1","timeout":true}
  review.Checks#sizeFromElem([II)I (ecj/review/M3-T4b/Checks) row 3505 mismatch: {"v":"achates-value/0.1","args":[[1941361994,2059493090,-33,-67108863,8,-402286574,-989590356,2097835805,1,-1341119352,675676561,32767,1981260081,16,-2147483647,-65535,1556180967],16]}
    jvm:   {"v":"achates-value/0.1","fail":"out-of-memory"}
    model: {"v":"achates-value/0.1","timeout":true}
  review.Checks#sizeFromElem([II)I (ecj/review/M3-T4b/Checks) row 4407 mismatch: {"v":"achates-value/0.1","args":[[-5,1931644785,823319205,1385049521,-1132574067],2]}
    jvm:   {"v":"achates-value/0.1","fail":"out-of-memory"}
    model: {"v":"achates-value/0.1","timeout":true}
  review.Checks#sizeFromElem([II)I (ecj/review/M3-T4b/Checks) row 4408 mismatch: {"v":"achates-value/0.1","args":[[-263402777,2097153,-1093889833,-1152180058,-1418384055],-128]}
    jvm:   {"v":"achates-value/0.1","throw":"java.lang.ArrayIndexOutOfBoundsException"}
    model: {"v":"achates-value/0.1","timeout":true}
  review.Checks#sizeFromElem([II)I (ecj/review/M3-T4b/Checks): 657 mismatch(es) in all
  review.Checks#sizeFromElem([II)I (ecj/review/M3-T4b/Checks): 0 JVM timeout(s), 657 model timeout(s), 0 crash(es): a timeout is never a pass (D13)
12319 method(s) in 1265 unit(s): 12317 pass, 2 fail, 0 not modeled, 0 error(s); 52236893 row(s), 1314 mismatch(es); 11315 memoized
```

## Full affected deep table

```text
tier deep: step                              result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  2.5        -        -
install the achates command                  ok                  0.7     none      0.6
achates fixtures lint                        ok                  1.8     none      2.2
achates fixtures build                       ok                  4.4     none      7.9
achates fixtures list                        ok                  2.6     none      3.4
no forbidden keyword in AchatesExec          ok                  0.0     none      0.0
mutation runner self-test                    ok (memoized)       0.0        -        -
make check-promise                           ok                  0.1     none      0.0
lake build AchatesExec AchatesProof conformance ok (memoized)       0.0        -        -
gradle build                                 ok (memoized)       0.0        -        -
golden IR and Lean of the fixtures           ok (memoized)       0.0        -        -
JDK model closure (35 roots)                 ok (memoized)       0.0        -        -
make check-roles                             ok (memoized)       0.0        -        -
review fixtures: M0-T3b                      ok (memoized)       0.0        -        -
review fixtures: M0-T4                       ok (memoized)       0.0        -        -
review fixtures: M0-T5                       ok (memoized)       0.0        -        -
review fixtures: M0-T6                       ok (memoized)       0.0        -        -
review fixtures: M1-S1                       ok (memoized)       0.0        -        -
review fixtures: M1-S2                       ok (memoized)       0.0        -        -
review fixtures: M1-T1a                      ok (memoized)       0.0        -        -
review fixtures: M1-T1d                      ok (memoized)       0.0        -        -
review fixtures: M1-T2                       ok (memoized)       0.0        -        -
review fixtures: M1-T3                       ok (memoized)       0.0        -        -
review fixtures: M1-T6                       ok (memoized)       0.0        -        -
review fixtures: M2-S1                       ok (memoized)       0.0        -        -
review fixtures: M2-T1a                      ok (memoized)       0.0        -        -
review fixtures: M2-T1c                      ok (memoized)       0.0        -        -
review fixtures: M2-T1d                      ok (memoized)       0.0        -        -
review fixtures: M2-T1e                      ok (memoized)       0.0        -        -
review fixtures: M2-T2a                      ok (memoized)       0.0        -        -
review fixtures: M2-T2b                      ok (memoized)       0.0        -        -
review fixtures: M2-T3a                      ok (memoized)       0.0        -        -
review fixtures: M2-T3b                      ok (memoized)       0.0        -        -
review fixtures: M2-T6a                      ok (memoized)       0.0        -        -
review fixtures: M3-D2spike                  ok (memoized)       0.0        -        -
review fixtures: M3-R2                       ok (memoized)       0.0        -        -
review fixtures: M3-S1                       ok (memoized)       0.0        -        -
review fixtures: M3-T11                      ok (memoized)       0.0        -        -
review fixtures: M3-T12                      ok (memoized)       0.0        -        -
review fixtures: M3-T13a                     ok (memoized)       0.0        -        -
review fixtures: M3-T16b                     ok (memoized)       0.0        -        -
review fixtures: M3-T18                      ok (memoized)       0.0        -        -
review fixtures: M3-T1a                      ok (memoized)       0.0        -        -
review fixtures: M3-T1c                      ok (memoized)       0.0        -        -
review fixtures: M3-T3a                      ok (memoized)       0.0        -        -
review fixtures: M3-T3b                      ok (memoized)       0.0        -        -
review fixtures: M3-T3c                      ok (memoized)       0.0        -        -
review fixtures: M3-T4a                      ok (memoized)       0.0        -        -
review fixtures: M3-T6                       ok (memoized)       0.0        -        -
review fixtures: M4-F2                       ok (memoized)       0.0        -        -
review fixtures: M4-F4                       ok (memoized)       0.0        -        -
review fixtures: M4                          ok (memoized)       0.0        -        -
review fixtures: M4-T15a                     ok (memoized)       0.0        -        -
review fixtures: M4-T15b                     ok (memoized)       0.0        -        -
review fixtures: M4-T16b                     ok (memoized)       0.0        -        -
review fixtures: M4-T16c                     ok (memoized)       0.0        -        -
review fixtures: M4-T16d                     ok (memoized)       0.0        -        -
review fixtures: M4-T1a                      ok (memoized)       0.0        -        -
review fixtures: M4-T1c                      ok (memoized)       0.0        -        -
review fixtures: M4-T1d                      ok (memoized)       0.0        -        -
review fixtures: M4-T1e                      ok (memoized)       0.0        -        -
review fixtures: M4-T2a                      ok (memoized)       0.0        -        -
review fixtures: M4-T2b                      ok (memoized)       0.0        -        -
review fixtures: M4-T3a                      ok (memoized)       0.0        -        -
review fixtures: M4-T3b                      ok (memoized)       0.0        -        -
review fixtures: M4-T4a                      ok (memoized)       0.0        -        -
review fixtures: M4-T4b                      ok (memoized)       0.0        -        -
review fixtures: M4-T6                       ok (memoized)       0.0        -        -
review fixtures: M4-T8e                      ok (memoized)       0.0        -        -
review fixtures: M5-cpubudget                ok (memoized)       0.0        -        -
review fixtures: M5-diffmemo                 ok (memoized)       0.0        -        -
review fixtures: M5-F3a                      ok (memoized)       0.0        -        -
review fixtures: M5-F4                       ok (memoized)       0.0        -        -
review fixtures: M5-t0warm                   ok (memoized)       0.0        -        -
review fixtures: M5-T1a                      ok (memoized)       0.0        -        -
review fixtures: M5-T1-f2                    ok (memoized)       0.0        -        -
review fixtures: M5-T2a                      ok (memoized)       0.0        -        -
review fixtures: M5-T2b                      ok (memoized)       0.0        -        -
review fixtures: M5-T2c                      ok (memoized)       0.0        -        -
review fixtures: M5-T2d                      ok (memoized)       0.0        -        -
review fixtures: M5-T7b                      ok (memoized)       0.0        -        -
build of generated code                      ok (memoized)       0.0        -        -
conformance --profile quick                  ok                  8.9     none      9.0
determinism check (extract, lean twice, cmp) ok                204.4     none    258.2
near-miss quick (11 programs, all compilers) ok                  2.4     none      1.8
diff --profile quick, fixtures + generated   ok                 93.9     none    150.2
evidence --all                               ok                110.0     none    126.1
coverage rule (achates coverage)             ok (memoized)       0.0        -        -
licenses of the public fixtures (achates licenses check) ok (memoized)       0.0        -        -
review fixtures: M1-T4b                      ok (memoized)       0.0        -        -
review fixtures: M3-T2                       ok (memoized)       0.0        -        -
gradle deepTest (affected since 1e1ac40c48777b126312fcf2a3480429dacfa862) ok               2714.0     none      4.7
conformance --profile deep --affected        ok               1493.1     none   2163.7
diff --profile deep --affected               FAILED (1)        835.8     none   1883.3
review fixtures, left-out paths and --deep   skipped (AFFECTED)        -        -        -
mutation analysis                            skipped (M5)          -        -        -
real-world corpora                           skipped (M7)          -        -        -
proof regression (make proofs)               skipped (M8)          -        -        -
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
total FAILED wall=5541.3 budget=0 limit=0.0 C=8953.5 f=1.00 judged=8953.5 Q=4/1 S=0.0
make: *** [Makefile:23: deep] Error 1
command_wall_seconds=5543.054 command_user_seconds=8040.680 command_system_seconds=873.544
finished_utc=2026-10-10T09:23:13Z
17.98 23.64 28.55 16/1559 587508
deep_exit=2
```

## Fresh-seed near-miss, once by hand: PASS

The tier stopped at the differential, so its unstarted near-miss was run exactly as scripts/gate.sh tier_deep runs it, with no profile override, once in the foreground in one executor call:

```bash
bin/achates near-miss --seed "$(date -u +%s)" --count 50 --out build/near-miss-deep
```

Seed 1791624215, UTC 09:23:35 to 09:24:57, wall 82.685 s, child-process user + system CPU 165.656 s; exit 0. Launch/end one-minute load 15.77 / 14.85. All compilers pass: each valid variant has 921 accepted methods; each mutated variant has 871 accepted methods and 50 intended rejections. Total 150 exact-code rejections, 5,376 accepted controls/support methods, zero failures, zero memoized compiler variants. This standalone step is not added to the original tier's wall/CPU total and has no separate tier-budget judgment.

```text
started_utc=2026-10-10T09:23:35Z
15.77 22.76 28.16 10/1600 587532
near-miss: seed 1791624215, 50 programs, all compilers; extract/check only
near-miss javac valid: 921 accepted, 0 intended rejections
near-miss javac mutated: 871 accepted, 50 intended rejections
near-miss ecj valid: 921 accepted, 0 intended rejections
near-miss ecj mutated: 871 accepted, 50 intended rejections
near-miss kotlinc valid: 921 accepted, 0 intended rejections
near-miss kotlinc mutated: 871 accepted, 50 intended rejections
near-miss: seed 1791624215, 50 programs, 150 exact-code rejections, 5376 accepted controls/support methods, 0 memoized compiler variants; 0 failures
command_wall_seconds=82.685 command_user_seconds=161.817 command_system_seconds=3.839
finished_utc=2026-10-10T09:24:57Z
14.85 20.75 26.98 10/1495 593445
near_miss_exit=0
```

## Acceptance under decision M5-deeprow item 2: STOP

| Condition | Result | Evidence |
|---|---|---|
| (a) Main's dependencies, with the prescribed unchanged-path check | **NOT SATISFIED** | M3-T4b's 98 golden files match main, but four branch CLI writer/test files changed; full path list and dependency inspection above |
| (b) Only four actually failed model rows, all JVM out-of-memory; other failures unrun | Holds | Rows 1144, 1833, 3505, 4407; first unrun row 4408; exact 657-count reconciliation and unchanged BatchProcess.run |
| (c) Same failure recorded on main | Holds | Main's M4-T1a-gate section 5, scratch main, 657 rows each compiler |
| (d) Every other required deep step green, near-miss included | Holds | All gate steps; 83 passing selected deep tests / 19 audited XMLs; 125 passing conformance operations; other 12,317 methods pass; one manual fresh-seed near-miss passes |

The sole differential failure is the known row (decision M5-deeprow), and it stays red. The decision requires all four conditions and says a failure missing one is red as usual. The prescribed check in (a) does not hold on this branch, so M5-T2c's deep acceptance **does not stand** under that item. No rule, comparison, result, fixture or source is changed to obtain acceptance.

M5-T2c remains under Tasks in progress; no Done line and no round-4 review request. The existing review status remains rejected (three rounds), and no new review round was consumed. The activation remains committed and active. The decision's named follow-up for a task missing (a) is to wait for M5-deeprow-f1, then run the method alone at deep; this continuation does not rerun the tier or the gate, or import an unmerged fix. The record can also be used by the decision's owner to resolve the narrower dependency inspection against its prescribed path check.

## Run-log handoff

Builder-trusted's allowlist does not include docs/runs/**. This continuation's standalone gate, deep table/XML audit and separate near-miss record are prepared as a new append-only patch, docs/notes/m5-t2c-step4d-continuation-runs-record.patch, for triage. Apply the historical docs/notes/m5-t2c-step4d-runs-record.patch first, then this new continuation patch. The historical patch is left untouched and still awaits triage. Both applications are checked in an ignored copy under this worktree; no direct edit of docs/runs/M5.md.

## Continuation commit check: PASS

Foreground make t0 passed, exit 0, UTC 09:28:07 to 09:28:21: 12.5 s tier wall / 180 s limit, 11.8 s judged CPU / 240 s share, factor 1.00, Q 4; enclosing wall 13.771 s. Gradle tests memoized; all other rows ok. Only records changed, so affected fixture/golden/smoke selection since HEAD is empty. The normal pre-commit hook also runs T0; no hook is bypassed.

```text
tier t0: step                                result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  2.8        -        -
gradle test (excluding deep, gate)           ok (memoized)       0.0        -        -
install the achates command                  ok                  0.4    172.6      0.4
achates fixtures lint                        ok                  0.8    172.2      0.9
achates fixtures build (--affected)          ok                  0.8    171.4      1.0
achates fixtures list                        ok                  1.1    170.5      1.2
golden IR and Lean of the fixtures (--affected) ok                  0.9    169.4      1.0
lake build AchatesExec                       ok                  0.1    175.2      0.0
achates diff --affected --profile smoke      ok                  0.6    168.4      0.7
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at      0.0  took   1.4  cpu   1.7  factor 1.00
total ok wall=12.5 budget=60 limit=180.0 C=11.8 f=1.00 judged=11.8 Q=4/1 S=240.0
command_wall_seconds=13.771 command_user_seconds=11.791 command_system_seconds=3.527
finished_utc=2026-10-10T09:28:21Z
7.63 14.41 23.25 7/1503 594526
t0_exit=0
```
