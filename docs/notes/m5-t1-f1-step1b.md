# M5-T1-f1 step 1b: activation and acceptance

Builder-trusted, 2026-10-11, branch `M5-T1-f1`, starting HEAD
`baed4443437213ddb927e46ca0406fef63d43193`, main
`9720ae93a6142e35a39e266faf14c71a077b2173`. Steps 1a2–1a6 are complete;
this is the activation and full acceptance of `plan/M5-tasks.md` step 1b.
Four cores (`cpu.max=400000 100000`), foreground commands, one at a time.
No budget, cap, wall limit, probe baseline, input count or comparison changes.

## Activation and expected-file audit

Removed exactly the twelve waiting entries of steps 0e and 1a5. No fixture,
header, review set, mutation patch, production source or promise file is edited
in this step. Scoped `fixtures golden --update` and `evidence --update` name
only the twelve activated files. All 15,264 preexisting expected files retain
their SHA-256 hashes, including every existing IR, manifest, Lean module and
evidence result. The activation adds 120 files: 15 IR documents, 15 manifests,
75 Lean modules and 15 evidence results (six VerifierChoice assembler units,
six M5-F3b files producing nine compiler units).

The CLI APIs were inspected before using scoped updates:
`FixturesCommand.Golden` sets `partial` when paths are provided and passes it
to `GoldenIr.update`; `EvidenceCommand --update` writes passing results and
leaves other fixture units alone when paths are provided. The full non-update
comparisons below verify both the old and new results. No new JVM or Lean API
behavior is relied on; step 1's spec/API inspection remains in
`docs/notes/m5-t1-f1.md`, section 1.

Every newly stored evidence method agrees with its fixture verdict and manifest,
and every evidence check is `pass`. The six VerifierChoice files have 43 judged
methods; the six M5-F3b files have 28 across their declared compilers. Total:
71 pass, 35 ACCEPT, 36 REJECT, zero pending/fail, 35 differential results read.
The version-50 table gives VERIFIER_CHOICE at its two reads; its version-51
controls remain accepted with their extracted constant.

| Fixture stem | Compiler | Judged | ACCEPT | REJECT |
| --- | --- | ---: | ---: | ---: |
| `StaticNullTop` | assembler | 3 | 1 | 2 |
| `StaticSameNameTypes` | assembler | 3 | 3 | 0 |
| `StaticTableV50` | assembler | 4 | 2 | 2 |
| `VerifierChoiceClass` | assembler | 9 | 6 | 3 |
| `VerifierChoiceConstant` | assembler | 7 | 4 | 3 |
| `VerifierChoiceField` | assembler | 8 | 4 | 4 |
| `VerifierChoiceNew` | assembler | 5 | 2 | 3 |
| `VerifierChoiceNotLinked` | assembler | 3 | 1 | 2 |
| `VerifierChoiceSupertype` | assembler | 11 | 6 | 5 |
| `StaticClinitNullConst` | ecj | 3 | 0 | 3 |
| `StaticNestmateRead` | ecj | 3 | 2 | 1 |
| `StaticReadViaSubclass` | ecj | 3 | 1 | 2 |
| `StaticClinitNullConst` | javac | 3 | 0 | 3 |
| `StaticNestmateRead` | javac | 3 | 2 | 1 |
| `StaticReadViaSubclass` | javac | 3 | 1 | 2 |

## Acceptance before the gate

The module command reuses completed Gradle test outputs. XML totals:
524 lift tests, 18 lift gate-tag module tests and 163 IR tests; zero failures,
errors or skips. The module gate-tag tests are not a `make gate` invocation.
Bash `time` counts the command and waited-for children; it excludes a detached
Gradle daemon. The tier's own cgroup table is authoritative for its CPU budget.

| Command | Result | Wall s | Client/child user + sys CPU s |
| --- | --- | ---: | ---: |
| `./gradlew :frontend:lift:test :frontend:ir:test --console=plain` | PASS, 705 tests | 8.687 | 1.564 |
| `bin/achates fixtures golden --update <twelve paths>` | PASS, 105 new files | 0.836 | 1.647 |
| `bin/achates evidence --update <twelve paths>` | PASS, 71/71, 15 new results | 2.530 | 3.935 |
| `bin/achates fixtures golden` | PASS, 1,884 IR/manifests and 9,732 Lean equal | 5.407 | 10.992 |
| `bin/achates evidence --all` | PASS, 12,239/12,239; 1,884 stored results equal | 47.759 | 117.638 |

## Initial checkpoint 96c8a754: before the quiet window

The first checkpoint preserved the activation and passing pre-gate checks
while the host was busy. A foreground launcher waited 09:48–10:04 UTC at
one-minute load 7.14–12.43, then stopped before invoking any gate. Neither
gate nor affected deep had run at that checkpoint. The later quiet window
and gate below supersede that temporary blocker; the launcher consumed no
gate attempt. The checkpoint committed through the normal hook, T0 PASS:
W 11.7 s, C/f 13.1/240 CPU s, Q 4, f 1.00.

Raw scoped command logs/timings, new-file inventory, compiler/verdict counts
and host samples are in `docs/notes/m5-t1-f1-step1b/`. The expected-file hash
audit before the checkpoint found exactly 120 additions and all 15,264 old
hashes equal.

## Continuation: the one gate counts under the budget-only rule

After checkpoint `96c8a754` committed (normal hook T0 PASS: W 11.7 s,
C/f 13.1/240 CPU s), the quiet window opened: load 3.34, then **3.05**
at the sole `make gate` launch, 10:08:43 UTC. The earlier queued launcher
invoked no gate. This is one standalone gate, run in the foreground.

Raw exit **2**, **counts** under the user's budget-only rule:
W **1,011.3/1,800 s**, C/f **2,965.4/2,400 CPU s**, Q 4, f 1.00.
**Every one of 103 step rows is ok; all 81 review rows pass (70 fresh,
11 memoized)**. No review cap failure, cancellation, unstarted step or
wall-limit termination. All six newly activated M5-F3b files pass their
first gate coverage; `review/M5-F3b` and `review/M3-T18` pass. No review-set
or mutation-pin finding is observed. Standalone gate is not rerun.

Full quick differential: **14,157/14,157 methods**, **2,797,659 rows**,
zero fail, unmodeled method, error or mismatch; all 14,157 comparison
results memoized. Quick conformance: **125 operations**, zero failed.
Evidence: **12,239/12,239**, all **1,884 stored results equal**.
Goldens: all 1,884 IR/manifests and 9,732 Lean modules equal.
Largest review judged CPU is **59.2 s** (`M3-R2`), below its 60 CPU-second cap. Host readings during the run: 11.69 at 10:19:47, 18.73 at 10:23:41,
10.58 at 10:26:20; workers were active and completing work.

One `AFFECTED=1 make deep` started at 10:29:29 UTC in the foreground. Its built-in gate portion is prescribed
by the deep command; no second standalone `make gate` is issued. The base
is pinned to the unchanged main `9720ae93a6142e35a39e266faf14c71a077b2173`.
The general rule in `plan/M5-tasks.md`, "Every task", excludes generator-at-scale
from task acceptance (decision "M4-decide", item 3); record it as not run.
The initial launch update overstated that scope. The normal deep command has
no task-only generator switch; its selected checks are recorded individually.

Selected module checks pass: 21 modules, 54 selection entries, 20 completed
worker records, 92 passing tests. The independent XML audit reads 24 XML
files from exactly those modules: 92 tests, zero failures/errors/skips.
The judge also validates the selection and worker completion records, including
the cached lift/structure selections and cached lift test run. Raw audits:
`m5-t1-f1-step1b/deep-xml-audit.json` and `deep-module-audit.json`.

While waiting for conformance, inspected `ConformanceCommand.call`: it calls
`Harness.run` before `report` prints any operation verdicts. `Harness` constructs
and hashes each operation's input rows before reading a stored result;
`Rows.randomGeneral` locates array values using `pool.indexOf`. Thus this tree
can spend CPU preparing deep inputs while its CLI emits no new result lines.
The final report and tier row determine its verdict.

Deep conformance PASS: all 125 selected operations, 12,896,947 rows, zero
mismatches/timeouts/failures. All 125 comparison results are memoized;
preparing and hashing their inputs accounts for the quiet interval above.
The full report and row audit are `deep-conformance.txt` and
`deep-conformance-audit.json` in the adjacent raw-record directory.
The affected deep differential selects 14,157 methods in 1,323 units.

```text
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  2.2        -        -
install the achates command                  ok                  0.6   1794.9      0.4
achates fixtures lint                        ok                  2.1   1790.5      0.8
achates fixtures build                       ok                  8.8   1788.3      4.1
achates fixtures list                        ok                  4.7   1779.5      1.2
no forbidden keyword in AchatesExec          ok                  0.1   1774.4      0.0
mutation runner self-test                    ok                 14.9   1774.3      6.5
deep verdict judge self-test                 ok                  4.1   1759.3      2.4
make check-promise                           ok                  0.1   1755.1      0.0
lake build AchatesExec AchatesProof conformance ok                 38.7   1796.3     47.9
gradle build                                 ok                145.4   1790.5      0.9
golden IR and Lean of the fixtures           ok                  5.6    806.4      4.4
JDK model closure (35 roots)                 ok                  3.6    804.5      1.9
make check-roles                             ok                  5.6    847.1      2.6
review fixtures: M0-T3b                      ok (memoized)       0.0        -        -
review fixtures: M0-T4                       ok (memoized)       0.0        -        -
review fixtures: M0-T5                       ok                 34.4   1184.3     22.8     1.00     22.8         0/0ms
review fixtures: M0-T6                       ok (memoized)       0.0        -        -
review fixtures: M1-S1                       ok                 50.7   1207.0     33.0     1.00     33.0         0/0ms
review fixtures: M1-S2                       ok                 14.3    861.7     14.9     1.00     14.9         0/0ms
review fixtures: M1-T1a                      ok                 40.2   1123.4     23.6     1.00     23.6         0/0ms
review fixtures: M1-T1d                      ok                 26.1   1149.6     22.6     1.00     22.6         0/0ms
review fixtures: M1-T2                       ok                 23.6    936.9     19.3     1.00     19.3         0/0ms
review fixtures: M1-T3                       ok (memoized)       0.0        -        -
review fixtures: M1-T6                       ok                 69.1   1364.1     40.6     1.01     40.2         0/0ms
review fixtures: M2-S1                       ok                 19.7    990.9     18.3     1.00     18.3         0/0ms
review fixtures: M2-T1a                      ok                 64.0   1588.7     33.2     1.00     33.2         0/0ms
review fixtures: M2-T1c                      ok                 15.9    917.7     12.8     1.00     12.8         0/0ms
review fixtures: M2-T1d                      ok                 44.6   1334.7     33.4     1.01     33.1         0/0ms
review fixtures: M2-T1e                      ok                 39.3   1331.2     29.2     1.01     28.9         0/0ms
review fixtures: M2-T2a                      ok                 31.7   1256.9     22.6     1.00     22.6         0/0ms
review fixtures: M2-T2b                      ok                 56.0   1644.8     31.2     1.00     31.2         0/0ms
review fixtures: M2-T3a                      ok (memoized)       0.0        -        -
review fixtures: M2-T3b                      ok                111.2   1446.2     46.7     1.00     46.7         0/0ms
review fixtures: M2-T6a                      ok                 68.9   1096.6     31.3     1.00     31.3         0/0ms
review fixtures: M3-D2spike                  ok                 63.4   1294.9     42.3     1.00     42.3         0/0ms
review fixtures: M3-R2                       ok                156.6   1603.2     59.2     1.00     59.2         0/0ms
review fixtures: M3-S1                       ok                 28.4    901.5     21.2     1.01     20.8         0/0ms
review fixtures: M3-T11                      ok                 50.5    987.6     19.5     1.00     19.5         0/0ms
review fixtures: M3-T12                      ok                128.0   1468.0     19.6     1.00     19.6         0/0ms
review fixtures: M3-T13a                     ok                 50.3   1150.3     26.5     1.00     26.5         0/0ms
review fixtures: M3-T16b                     ok (memoized)       0.0        -        -
review fixtures: M3-T18                      ok                  0.7    800.5      0.3     none      0.3         0/0ms
review fixtures: M3-T1a                      ok                 38.7    989.9     34.1     1.00     34.1         0/0ms
review fixtures: M3-T1c                      ok                 29.8    977.6     26.0     1.00     26.0         0/0ms
review fixtures: M3-T3a                      ok                 37.2   1027.5     22.4     1.00     22.4         0/0ms
review fixtures: M3-T3b                      ok                 48.4   1289.9     37.8     1.00     37.8         0/0ms
review fixtures: M3-T3c                      ok                 60.2   1663.6     36.0     1.00     36.0         0/0ms
review fixtures: M3-T4a                      ok                145.5   1613.7     54.5     1.00     54.5         0/0ms
review fixtures: M3-T6                       ok                 41.2    941.1     24.7     1.00     24.7         0/0ms
review fixtures: M4-F2                       ok                  9.9    822.6      6.4     1.00      6.4         0/0ms
review fixtures: M4-F4                       ok                 26.7   1123.5     13.2     1.00     13.2         0/0ms
review fixtures: M4                          ok                 10.9    815.7      6.4     1.00      6.4         0/0ms
review fixtures: M4-T15a                     ok                 10.5    827.9      5.6     1.00      5.6         0/0ms
review fixtures: M4-T15b                     ok                 12.9    826.0      6.9     1.00      6.9         0/0ms
review fixtures: M4-T16b                     ok                 11.0    827.0      6.1     1.00      6.1         0/0ms
review fixtures: M4-T16c                     ok                 29.1    876.5     15.5     1.00     15.5         0/0ms
review fixtures: M4-T16d                     ok                 35.3   1185.8     24.5     1.00     24.5         0/0ms
review fixtures: M4-T1a                      ok                  6.3    805.7      3.7     none      3.7         0/0ms
review fixtures: M4-T1c                      ok                 11.1    817.1      6.0     1.00      6.0         0/0ms
review fixtures: M4-T1d                      ok                 34.3   1025.5     20.6     1.00     20.6         0/0ms
review fixtures: M4-T1e                      ok                 15.0    841.3      8.6     1.00      8.6         0/0ms
review fixtures: M4-T2a                      ok                 56.6   1421.2     17.6     1.00     17.6         0/0ms
review fixtures: M4-T2b                      ok                 56.8   1241.4     34.6     1.00     34.6         0/0ms
review fixtures: M4-T3a                      ok                 50.0   1027.8     24.7     1.00     24.7         0/0ms
review fixtures: M4-T3b                      ok                 13.1    847.0      7.0     1.00      7.0         0/0ms
review fixtures: M4-T4a                      ok                 78.4   1099.9     40.0     1.00     40.0         0/0ms
review fixtures: M4-T4b                      ok                 74.9   1339.7     41.3     1.00     41.2         0/0ms
review fixtures: M4-T6                       ok                 22.8    899.7     13.9     1.01     13.6         0/0ms
review fixtures: M4-T8e                      ok                 48.4   1171.9     29.0     1.00     29.0         0/0ms
review fixtures: M5-cpubudget                ok (memoized)       0.0        -        -
review fixtures: M5-deeprow-f1               ok                 33.5   1021.3     17.2     1.00     17.2         0/0ms
review fixtures: M5-diffmemo                 ok                 26.8    866.1     14.5     1.00     14.5         0/0ms
review fixtures: M5-F3a                      ok                 57.3   1083.1     24.2     1.00     24.2         0/0ms
review fixtures: M5-F3b-f1                   ok                 10.8    833.7      5.5     none      5.5         0/0ms
review fixtures: M5-F3b                      ok                 84.3   1291.6     43.7     1.00     43.7         0/0ms
review fixtures: M5-F4                       ok                 21.3    849.5     13.3     1.00     13.3         0/0ms
review fixtures: M5-t0warm                   ok                 13.7    880.0      2.7     none      2.7         0/0ms
review fixtures: M5-T10a                     ok (memoized)       0.0        -        -
review fixtures: M5-T1a                      ok                 32.8    913.0     17.0     1.00     17.0         0/0ms
review fixtures: M5-T1b                      ok                  9.7    812.4      5.7     none      5.7         0/0ms
review fixtures: M5-T1c                      ok                 38.9   1224.9     26.7     1.00     26.7         0/0ms
review fixtures: M5-T1d-d3                   ok                 29.8    971.0     14.7     1.00     14.7         0/0ms
review fixtures: M5-T1d                      ok                 38.7   1156.1     21.2     1.00     21.2         0/0ms
review fixtures: M5-T1-f1                    ok                 85.5    947.4     46.8     1.00     46.8         0/0ms
review fixtures: M5-T1-f2                    ok                 23.1    872.8     11.8     1.00     11.8         0/0ms
review fixtures: M5-T2a                      ok                 49.6   1663.5     31.5     1.00     31.5         0/0ms
review fixtures: M5-T2b                      ok (memoized)       0.0        -        -
review fixtures: M5-T2c                      ok                 59.2   1231.4     40.3     1.00     40.3         0/0ms
review fixtures: M5-T2d                      ok                 11.8    839.0      6.2     1.00      6.2         0/0ms
review fixtures: M5-T2-f1                    ok                 32.9    950.9     19.3     1.00     19.3         0/0ms
review fixtures: M5-T7b                      ok                  0.2    800.5      0.0     none      0.0         0/0ms
review fixtures: M5-T8-f1                    ok                  6.3    813.0      4.0     none      4.0         0/0ms
build of generated code                      ok                127.2   1663.6    113.5
conformance --profile quick                  ok                  7.2   1264.4      7.1
determinism check (extract, lean twice, cmp) ok                193.1   1524.4    168.8
near-miss quick (11 programs, all compilers) ok                  6.2    802.4      3.8
diff --profile quick, fixtures + generated   ok                114.9   1536.2    142.4
evidence --all                               ok                 89.2   1117.3    111.2
coverage rule (achates coverage)             ok                  9.6   1774.7      1.7
licenses of the public fixtures (achates licenses check) ok                 20.0   1774.4      4.3
review fixtures: M1-T4b                      ok (memoized)       0.0        -        -
review fixtures: M3-T2                       ok (memoized)       0.0        -        -
gradle daemons                               accounting            -        -     28.7
the gate's own shell                         accounting            -        -    748.8
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at      0.0  took   1.4  cpu   1.7  factor 1.00
  at    136.3  took   3.3  cpu   1.8  factor 1.00
  at    159.8  took   2.8  cpu   1.8  factor 1.00
  at    182.6  took   2.9  cpu   1.8  factor 1.00
  at    205.7  took   4.1  cpu   1.7  factor 1.00
  at    229.8  took   4.9  cpu   1.9  factor 1.03
  at    254.9  took   3.8  cpu   1.9  factor 1.00
  at    278.8  took   4.7  cpu   1.8  factor 1.00
  at    303.6  took   3.4  cpu   1.8  factor 1.00
  at    327.1  took   5.4  cpu   1.9  factor 1.02
  at    352.6  took   4.9  cpu   2.0  factor 1.08
  at    377.5  took   3.7  cpu   1.8  factor 1.00
  at    401.3  took   6.3  cpu   1.8  factor 1.00
  at    427.6  took   5.5  cpu   1.9  factor 1.00
  at    453.2  took   3.5  cpu   1.9  factor 1.01
  at    476.8  took   5.7  cpu   1.9  factor 1.01
  at    502.5  took   3.3  cpu   1.9  factor 1.01
  at    525.9  took   3.2  cpu   1.9  factor 1.00
  at    549.1  took   5.3  cpu   1.7  factor 1.00
  at    574.4  took   2.9  cpu   1.7  factor 1.00
  at    597.4  took   3.4  cpu   1.9  factor 1.00
  at    620.9  took   2.7  cpu   1.8  factor 1.00
  at    643.6  took   3.6  cpu   1.7  factor 1.00
  at    667.3  took   2.5  cpu   1.8  factor 1.00
  at    689.9  took   5.3  cpu   1.8  factor 1.00
  at    715.3  took   3.9  cpu   1.8  factor 1.00
  at    739.3  took   5.9  cpu   2.1  factor 1.10
  at    765.3  took   3.7  cpu   1.9  factor 1.01
  at    789.0  took   4.5  cpu   1.8  factor 1.00
  at    813.5  took   4.2  cpu   1.8  factor 1.00
  at    837.9  took   4.0  cpu   1.8  factor 1.00
  at    861.9  took   3.4  cpu   1.7  factor 1.00
  at    885.4  took   4.1  cpu   1.8  factor 1.00
  at    909.5  took   5.4  cpu   1.9  factor 1.01
  at    935.0  took   3.2  cpu   1.8  factor 1.00
  at    958.3  took   3.4  cpu   1.8  factor 1.00
  at    981.8  took   3.0  cpu   1.8  factor 1.00
  at   1004.9  took   1.8  cpu   1.7  factor 1.00
  at   1011.3  took   1.3  cpu   1.7  factor 1.00
total FAILED, over budget wall=1011.3 budget=600 limit=1800.0 C=2965.4 f=1.00 judged=2965.4 Q=4/1 S=2400.0 (wall over the budget)
make: *** [Makefile:21: gate] Error 1
```

## Final affected-deep acceptance: every required check passes

One foreground affected deep, pinned to main `9720ae93`, ran once.
Its built-in gate portion passes all 103 checks and all 81 review sets
(4 fresh, 77 memoized), with no cap failure or required-step cancellation.
Its selected module, conformance and differential rows are all `ok`:
106 passing step rows in total before the excluded scale row.

- Modules: 21 selected modules, 54 selection entries, 20 completed worker
  records. All 92 actual test cases pass in 24 XMLs; suite counters agree
  with the testcase elements, with zero failures/errors/skips. The judge
  validates all selections and worker completion records.
- Deep conformance: 125 operations, 12,896,947 rows, zero mismatch/timeout
  or failed operation; all 125 comparison results memoized.
- Deep differential: 14,157/14,157 methods in 1,323 units, 59,050,780 rows,
  zero fail/unmodeled/error/mismatch/timeout; 1,192 methods memoized.
- Fresh-seed near-miss, once by hand after the tier exited: seed 1791724197,
  50 programs under javac, ECJ and kotlinc; 150 exact-code rejections,
  5,304 accepted controls/support methods, zero failures, no compiler
  variant memoized. Raw exit 0.

**Raw deep exit 2 is retained, not reported as an exit-0 tier.** The normal
launch omitted the documented ignored no-scale CLI wrapper used by
M5-T2c. After every required preceding check passed, the normal route
started the excluded 9,999-program generator. Its own script was stopped
with SIGTERM, as `scripts/gen-step.sh` documents, with the process identity
and worktree verified. This is the sole `FAILED (143)` row: 158.6 s wall,
247.2 CPU s. Scale is **NOT RUN to completion**, an interrupted excluded
attempt, never a passed task check. `plan/M5-tasks.md`, "Every task", and
decision "M4-decide", item 3 explicitly exclude it from task acceptance.
No input count, limit or comparison was changed. The required near-miss
was unstarted by that stop and then ran once with the tier's exact arguments
in the foreground. No whole-tier or standalone-gate retry.

The near-miss setup initially selected the built-in quick differential
summary instead of the deep summary and failed its audit assertion. The
following CLI invocation received an empty seed and exited during argument
validation; **no near-miss case ran**. The audit was corrected to read the
deep report, a fresh seed was recorded, and the one executed run above
passed. The usage output/timing is retained beside the successful record.

Deep table: W **9,571.5 s**, C/f **24,942.1 s**, Q **4**, f **1.00**;
no deep budget or wall limit. Bash time: W **9,573.150 s**, user + sys
**24,909.634 CPU s**. This preserves the aggregate cost of the interrupted
excluded attempt. Per-step timing: module checks **2,531.3 s**, deep
conformance **975.0 s**, deep differential **5,487.1 s**. The authoritative
CPU table includes Gradle daemons. Host/progress samples show advancing
workers, including the large array-output comparisons; their output byte
counts are progress observations, not additional verdicts.

Affected-route skips remain explicit: review `--deep`/left-out paths and
mutation analysis (AFFECTED), real-world corpora (M7), proof regression (M8).
No M5-deeprow or M5-mutdeep known-row exception is used. No review-set or
mutation-pin failure occurred, including M5-F3b's first activated gate
coverage. No owner handoff is required.

The final expected-file audit finds **15,384 files**, exactly the original
15,264 plus 120 additions; every old SHA-256 is unchanged, and `git diff
HEAD -- tests/fixtures/expected` is empty. All new files remain the bytes
committed at activation checkpoint `96c8a754`.

The raw tier table, full deep differential/conformance reports, XML and
worker audits, shell timings, stop record and successful/usage near-miss
outputs are in `docs/notes/m5-t1-f1-step1b/`. The full T1/T2 record is also
provided as an append patch for triage: `m5-t1-f1-step1b-runs-record.patch`.
`docs/runs/**` remains outside builder-trusted's allowlist.

## Final commit validation

Final foreground `make t0` PASS, exit 0: W **14.0/180 s**,
C/f **12.1/240 CPU s**, Q 4, f 1.00; every row `ok`. Lint: 1,227 valid,
zero waiting/deferred/errors. Its affected build/golden/smoke selection is
empty after the activation checkpoint; no smoke comparison is claimed.
The normal pre-commit hook remains enabled and must pass on commit.
Raw output/timing: `t0-final.log` and `t0-final.time` beside this note.

```text
tier deep: step                              result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  2.2        -        -
install the achates command                  ok                  0.4     none      0.5
achates fixtures lint                        ok                  1.0     none      1.7
achates fixtures build                       ok                  4.5     none      8.0
achates fixtures list                        ok                  2.2     none      3.4
no forbidden keyword in AchatesExec          ok                  0.0     none      0.0
mutation runner self-test                    ok                  7.0     none      6.5
deep verdict judge self-test                 ok                  1.5     none      2.5
make check-promise                           ok                  0.0     none      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1     none      0.0
gradle build                                 ok (memoized)       0.0        -        -
golden IR and Lean of the fixtures           ok                 11.1     none     11.5
JDK model closure (35 roots)                 ok                  2.7     none      1.3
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
review fixtures: M3-T1c                      ok                 36.6     none     26.9     1.00     26.9         0/0ms
review fixtures: M3-T3a                      ok (memoized)       0.0        -        -
review fixtures: M3-T3b                      ok                 63.8     none     38.6     1.00     38.6         0/0ms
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
review fixtures: M4-T3a                      ok                 64.6     none     25.4     1.00     25.4         0/0ms
review fixtures: M4-T3b                      ok (memoized)       0.0        -        -
review fixtures: M4-T4a                      ok (memoized)       0.0        -        -
review fixtures: M4-T4b                      ok (memoized)       0.0        -        -
review fixtures: M4-T6                       ok (memoized)       0.0        -        -
review fixtures: M4-T8e                      ok (memoized)       0.0        -        -
review fixtures: M5-cpubudget                ok (memoized)       0.0        -        -
review fixtures: M5-deeprow-f1               ok (memoized)       0.0        -        -
review fixtures: M5-diffmemo                 ok (memoized)       0.0        -        -
review fixtures: M5-F3a                      ok (memoized)       0.0        -        -
review fixtures: M5-F3b-f1                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b                      ok (memoized)       0.0        -        -
review fixtures: M5-F4                       ok (memoized)       0.0        -        -
review fixtures: M5-t0warm                   ok (memoized)       0.0        -        -
review fixtures: M5-T10a                     ok (memoized)       0.0        -        -
review fixtures: M5-T1a                      ok (memoized)       0.0        -        -
review fixtures: M5-T1b                      ok (memoized)       0.0        -        -
review fixtures: M5-T1c                      ok (memoized)       0.0        -        -
review fixtures: M5-T1d-d3                   ok (memoized)       0.0        -        -
review fixtures: M5-T1d                      ok (memoized)       0.0        -        -
review fixtures: M5-T1-f1                    ok (memoized)       0.0        -        -
review fixtures: M5-T1-f2                    ok (memoized)       0.0        -        -
review fixtures: M5-T2a                      ok (memoized)       0.0        -        -
review fixtures: M5-T2b                      ok (memoized)       0.0        -        -
review fixtures: M5-T2c                      ok (memoized)       0.0        -        -
review fixtures: M5-T2d                      ok (memoized)       0.0        -        -
review fixtures: M5-T2-f1                    ok (memoized)       0.0        -        -
review fixtures: M5-T7b                      ok (memoized)       0.0        -        -
review fixtures: M5-T8-f1                    ok                  7.3     none      4.2     1.03      4.0         0/0ms
build of generated code                      ok                137.9     none    125.3
conformance --profile quick                  ok                 10.5     none     10.5
determinism check (extract, lean twice, cmp) ok                229.1     none    282.3
near-miss quick (11 programs, all compilers) ok                  2.7     none      1.8
diff --profile quick, fixtures + generated   ok                121.8     none    152.1
evidence --all                               ok                 59.1     none    116.7
coverage rule (achates coverage)             ok                  5.5     none      5.0
licenses of the public fixtures (achates licenses check) ok                  7.6     none      5.3
review fixtures: M1-T4b                      ok (memoized)       0.0        -        -
review fixtures: M3-T2                       ok (memoized)       0.0        -        -
gradle deepTest (affected since 9720ae93a6142e35a39e266faf14c71a077b2173) ok               2531.3     none      6.7
conformance --profile deep --affected        ok                975.0     none   2112.5
diff --profile deep --affected               ok               5487.1     none  13245.1
generator at scale (9999 programs, fresh seed) FAILED (143)      158.6     none    247.2
review fixtures, left-out paths and --deep   skipped (AFFECTED)        -        -        -
mutation analysis                            skipped (AFFECTED)        -        -        -
real-world corpora                           skipped (M7)          -        -        -
proof regression (make proofs)               skipped (M8)          -        -        -
gradle daemons                               accounting            -        -   4243.4
the gate's own shell                         accounting            -        -   4256.2
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at     88.5  took   3.9  cpu   1.7  factor 1.00
  at    112.5  took   4.3  cpu   1.8  factor 1.00
  at    136.9  took   4.2  cpu   1.9  factor 1.01
  at    161.1  took   4.9  cpu   1.9  factor 1.03
  at    186.1  took   3.5  cpu   1.8  factor 1.00
  at    209.7  took   9.0  cpu   1.9  factor 1.02
  at    238.9  took  15.1  cpu   2.3  factor 1.21
  at    274.1  took  12.2  cpu   2.1  factor 1.11
  at    306.4  took   3.4  cpu   1.8  factor 1.00
  at    329.9  took   2.8  cpu   1.8  factor 1.00
  at    352.8  took   3.1  cpu   1.8  factor 1.00
  at    375.9  took   2.8  cpu   1.8  factor 1.00
  at    398.8  took   3.4  cpu   1.8  factor 1.00
total FAILED wall=9571.5 budget=0 limit=0.0 C=24942.1 f=1.00 judged=24942.1 Q=4/1 S=0.0
make: *** [Makefile:23: deep] Error 1
```

Successful standalone near-miss shell timing: `wall=70.493 user=160.870 sys=3.661`.
Final T0 shell timing: `wall=15.739 user=12.492 sys=3.724`.
