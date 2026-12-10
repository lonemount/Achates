# M5-T2c: final merged-tree acceptance and affected deep

Builder-trusted, 2026-10-10. Launch HEAD `79f8046a`, main snapshot
`0eab4e85`. This completes step 4d of plan/M5-tasks.md, Round 4,
after the architect/reviewer ports `26c3e223` and `b7cb1274`.
Both main merges and the separate STATUS reconciliation are in
`docs/notes/m5-t2c-merge-main.md`. The earlier counted standalone gate
on `423c870d` is retained and not rerun. This deep's gate portion is
the final merged tree's gate; no additional standalone gate is run.

## Acceptance before deep: PASS

| Command | Result | Wall seconds |
|---|---|---:|
| ./gradlew :frontend:own:test :frontend:emit:test :frontend:lift:test --console=plain | 415 own / 121 emit / 524 lift tests; zero failure/error/skip | 88.166 |
| bin/achates fixtures lint | 1,215 valid fixtures; zero waiting parts/errors | 1.136 |
| bin/achates fixtures golden | 1,869 IR documents, 1,869 manifests, 9,657 Lean modules equal | 4.340 |
| bin/achates evidence --all | 12,168/12,168 methods pass; 1,869 stored results equal | 49.307 |

Each command runs once, sequentially, without --update. The component
command executes three gateTest tasks; its fast tests are up to date
from the foreground fast build. Their 99 JUnit reports are checked
against actual testcase elements and suite counters, with no failed,
error or skipped case. An initial shell grouping completed lint and
exited before the later two commands; those unstarted commands were
then launched once. Lint and all completed checks were not repeated.

The immutable merged expected inventory has 15,264 files: the starting
branch's 14,592, with main's 1,008 approved updates (672 additions,
336 modifications). All 1,072 branch additions since the merge base
and all 672 main additions remain byte-identical. All final bytes are
snapshotted before acceptance and checked after it. No fixture source,
verdict, golden or stored evidence file is edited in this continuation.

## One foreground affected deep

One shell launch and one executor call hold make deep in the foreground
through exit; that same executor polls its running shell. No detached
command or separate wait shell. Base pinned to the imported main:

```bash
AFFECTED=1 AFFECTED_SINCE=0eab4e852e33414435d7a8dc30f872a642bc1375 \
  ACHATES_CLI="$PWD/build/m5-t2c-final-20261010/no-scale-cli" make deep
```

Only the exact twelve-argument 9,999-program scale invocation is excluded,
using the prior documented wrapper (SHA-256
`24071c1462df4dd68031109a1fd9aa9683852ce5f55fb15c52765289ea00a60d`). It
prints NOT RUN and returns zero so the later required near-miss runs;
every other CLI invocation delegates to bin/achates. This is the
person's scale exclusion, never a passed scale test. No required check,
count, profile, comparison, budget, probe or resource limit is changed.

## Gate portion: PASS

All 97 gate rows are ok: 76 review sets, 65 fresh and 11 memoized.
No cap failure or cancellation. Largest judged review CPUs: M3-R2
58.0 s, M3-T4a 55.3 s; M5-T2c passes 231 checks in 37.0 CPU s.
M4-F4's JDK/static-table plants and probes pass, and the ownership patch
pins remain unchanged. Fresh quick differential: 12,472/12,472 methods
in 1,310 units, 2,540,661 rows, zero mismatch/failure/error; all methods
memoized. Evidence 12,168/12,168, all 1,869 stored results equal.
Determinism: 1,869 IR documents, 1,869 manifests and 10,580 package
files identical across both runs, 1,215/1,215 fixtures. All gate steps
finish before module deepTest starts. The full final tier table follows.

## JUnit XML selection

The current affected selection is cli, emit, ir, lift, own and structure.
There are 45 deep source methods expanding to 83 expected cases; ir has
an empty deep selection. All 19 deep-tagged source files match `8564e76e`
byte for byte, so the prior independently derived case inventory is
reused for these selected modules. The earlier four extra affected
modules had empty selections; no actual case is lost. Before the run,
six previous XML reports were snapshotted, without deleting reports or
changing Gradle's inputs. The final audit checks every expected method,
parameterized/dynamic display name, suite counter and actual case, and
rejects missing/unexpected/failed/error/skipped cases.

## Final deep outcome: PASS, exit 0

UTC **14:07:30 to 15:07:28**, command wall **3597.177 s**; tier wall
**3595.8 s**, reported C/f **9694.6 s**, f **1.00**, Q **4**. Deep has
no budget or wall limit. All required steps finish green, with no cap
failure, cancellation or interrupted step. This is the task's sole
final merged-tree affected deep; no tier or completed set is repeated.

Resources observed at launch: cpu.max `400000 100000`, cpu.weight `532`,
memory.max `10737418240`. Host one-minute load: **19.48** at launch,
sampled as high as **71.38**, **11.91** at exit. The values are observed,
never changed. Raw command output, load/progress samples and immutable
XML audits are under ignored `build/m5-t2c-final-20261010/`.

- Affected module deepTest: **2139.6 s**; all **83/83 cases in 19 XMLs**
  pass. The audit at the module step's end and the final audit agree;
  every suite counter matches its actual cases, all 45 selected source
  methods and expanded display names are present, and no unexpected,
  failed, error or skipped test exists. All 19 reports are newly written.
- Deep conformance: **0/125 operations selected**, **0.6 s**; no runtime
  operation differs from imported main. The gate's full quick conformance
  runs all **125**, zero failed; no fresh deep conformance result is claimed.
- Affected deep differential: **3573/3573 methods in 130 units**,
  **15,713,587 rows**, zero failures/mismatches/not-modeled/errors,
  **2571 memoized**, **384.8 s**, **1000.6 CPU s**.
- The closed `sizeFromElem` row is unchanged from main and absent from
  this affected selection, as the saved method inventory confirms. The
  full quick differential includes its unit and passes. It receives the
  ordinary affected selection; no M5-deeprow exception is used.
- Scale generator: **NOT RUN**, the explicit authorized exclusion. Its
  raw table row says ok only because the exact wrapper returns zero to
  let the remaining required steps run; it is never a passed scale test.
- Fresh-seed near-miss: seed **1791644780**, **50 programs**, all three
  compilers, **150 exact-code rejections**, **5310 accepted controls/support
  methods**, zero failures or memoized compiler variants; **66.6 s**.
- Mutation analysis: **skipped (AFFECTED)**, from M5-mutdeep-f1; no
  mutation result or historical four-condition exception is claimed.
  Optional review deep parts, M7 corpora and M8 proofs are the tier's
  standard skip rows.

All **15,264** expected files retain their exact merged SHA-256 values
at exit. No fixture, verdict, golden or evidence result is rewritten.

| Module | XML reports | Expected / actual cases | Failure / error / skip | Suite seconds | Result |
|---|---:|---:|---:|---:|---|
| `:frontend:cli` | 3 | 7 / 7 | 0 / 0 / 0 | 1197.964 | PASS |
| `:frontend:emit` | 5 | 8 / 8 | 0 / 0 / 0 | 1130.137 | PASS |
| `:frontend:ir` | 0 | 0 / 0 | 0 / 0 / 0 | 0.000 | EMPTY DEEP SELECTION |
| `:frontend:lift` | 2 | 4 / 4 | 0 / 0 / 0 | 278.831 | PASS |
| `:frontend:own` | 1 | 3 / 3 | 0 / 0 / 0 | 15.139 | PASS |
| `:frontend:structure` | 8 | 61 / 61 | 0 / 0 / 0 | 2112.977 | PASS |

## Full raw final table and probe readings

```text
tier deep: step                              result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  2.5        -        -
install the achates command                  ok                  0.4     none      0.6
achates fixtures lint                        ok                  1.4     none      1.9
achates fixtures build                       ok                  6.8     none      8.0
achates fixtures list                        ok                  1.9     none      3.2
no forbidden keyword in AchatesExec          ok                  0.0     none      0.0
mutation runner self-test                    ok                  6.5     none      5.7
make check-promise                           ok                  0.1     none      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1     none      0.0
gradle build                                 ok                103.7     none      1.4
golden IR and Lean of the fixtures           ok                  7.8     none     10.4
JDK model closure (35 roots)                 ok                  2.1     none      1.3
make check-roles                             ok                 15.3     none      8.6
review fixtures: M0-T3b                      ok (memoized)       0.0        -        -
review fixtures: M0-T4                       ok (memoized)       0.0        -        -
review fixtures: M0-T5                       ok                 36.6     none     22.3     1.00     22.3         0/0ms
review fixtures: M0-T6                       ok (memoized)       0.0        -        -
review fixtures: M1-S1                       ok                 78.9     none     34.3     1.00     34.3         0/0ms
review fixtures: M1-S2                       ok                 15.8     none     15.2     1.00     15.2         0/0ms
review fixtures: M1-T1a                      ok                 26.9     none     22.0     1.00     22.0         0/0ms
review fixtures: M1-T1d                      ok                 33.0     none     28.4     1.00     28.4         0/0ms
review fixtures: M1-T2                       ok                 18.1     none     18.6     1.00     18.6         0/0ms
review fixtures: M1-T3                       ok (memoized)       0.0        -        -
review fixtures: M1-T6                       ok                 66.8     none     38.3     1.00     38.3         0/0ms
review fixtures: M2-S1                       ok                 15.0     none     18.1     none     18.1         0/0ms
review fixtures: M2-T1a                      ok                 58.1     none     33.2     1.00     33.2         0/0ms
review fixtures: M2-T1c                      ok                 15.6     none     13.2     1.00     13.2         0/0ms
review fixtures: M2-T1d                      ok                 33.9     none     32.1     1.00     32.1         0/0ms
review fixtures: M2-T1e                      ok                 35.2     none     29.3     1.00     29.3         0/0ms
review fixtures: M2-T2a                      ok                 37.1     none     23.6     1.00     23.6         0/0ms
review fixtures: M2-T2b                      ok                 71.8     none     32.3     1.00     32.3         0/0ms
review fixtures: M2-T3a                      ok (memoized)       0.0        -        -
review fixtures: M2-T3b                      ok                 65.4     none     45.2     1.00     45.2         0/0ms
review fixtures: M2-T6a                      ok                 47.9     none     30.3     1.00     30.3         0/0ms
review fixtures: M3-D2spike                  ok                 72.2     none     40.5     1.00     40.5         0/0ms
review fixtures: M3-R2                       ok                162.7     none     58.0     1.00     58.0         0/0ms
review fixtures: M3-S1                       ok                 22.3     none     20.6     1.00     20.6         0/0ms
review fixtures: M3-T11                      ok                 37.0     none     20.0     1.00     20.0         0/0ms
review fixtures: M3-T12                      ok                 91.3     none     29.7     1.00     29.7         0/0ms
review fixtures: M3-T13a                     ok                 69.3     none     26.0     1.00     26.0         0/0ms
review fixtures: M3-T16b                     ok (memoized)       0.0        -        -
review fixtures: M3-T18                      ok                  0.5     none      0.1     none      0.1         0/0ms
review fixtures: M3-T1a                      ok                 37.2     none     34.6     1.00     34.6         0/0ms
review fixtures: M3-T1c                      ok                 25.6     none     26.3     1.00     26.3         0/0ms
review fixtures: M3-T3a                      ok                 31.3     none     21.8     1.00     21.8         0/0ms
review fixtures: M3-T3b                      ok                 64.4     none     38.9     1.00     38.9         0/0ms
review fixtures: M3-T3c                      ok                 78.3     none     36.6     1.00     36.6         0/0ms
review fixtures: M3-T4a                      ok                155.0     none     55.3     1.00     55.3         0/0ms
review fixtures: M3-T6                       ok                 34.1     none     24.7     1.00     24.7         0/0ms
review fixtures: M4-F2                       ok                  9.3     none      6.7     none      6.7         0/0ms
review fixtures: M4-F4                       ok                 22.5     none     13.1     1.00     13.1         0/0ms
review fixtures: M4                          ok                 12.0     none      9.3     none      9.3         0/0ms
review fixtures: M4-T15a                     ok                 11.7     none      6.0     1.00      6.0         0/0ms
review fixtures: M4-T15b                     ok                 12.6     none      7.2     none      7.2         0/0ms
review fixtures: M4-T16b                     ok                 11.7     none      6.5     1.00      6.5         0/0ms
review fixtures: M4-T16c                     ok                 27.4     none     15.4     1.00     15.4         0/0ms
review fixtures: M4-T16d                     ok                 51.5     none     25.4     1.00     25.4         0/0ms
review fixtures: M4-T1a                      ok                  5.7     none      4.0     1.00      4.0         0/0ms
review fixtures: M4-T1c                      ok                  7.9     none      6.0     none      6.0         0/0ms
review fixtures: M4-T1d                      ok                 31.2     none     21.2     1.00     21.2         0/0ms
review fixtures: M4-T1e                      ok                 18.7     none      9.7     1.00      9.7         0/0ms
review fixtures: M4-T2a                      ok                 31.8     none     17.4     1.00     17.4         0/0ms
review fixtures: M4-T2b                      ok                 75.2     none     35.5     1.00     35.5         0/0ms
review fixtures: M4-T3a                      ok                 69.2     none     25.6     1.00     25.6         0/0ms
review fixtures: M4-T3b                      ok                 13.7     none      9.4     1.00      9.4         0/0ms
review fixtures: M4-T4a                      ok                 61.4     none     36.2     1.00     36.2         0/0ms
review fixtures: M4-T4b                      ok                 76.6     none     39.6     1.00     39.6         0/0ms
review fixtures: M4-T6                       ok                 19.2     none     13.8     1.00     13.8         0/0ms
review fixtures: M4-T8e                      ok                 74.7     none     30.4     1.00     30.4         0/0ms
review fixtures: M5-cpubudget                ok (memoized)       0.0        -        -
review fixtures: M5-deeprow-f1               ok                 27.7     none     17.0     1.00     17.0         0/0ms
review fixtures: M5-diffmemo                 ok                 24.6     none     14.7     1.00     14.7         0/0ms
review fixtures: M5-F3a                      ok                 40.5     none     22.6     1.00     22.6         0/0ms
review fixtures: M5-F4                       ok                 21.7     none     13.6     1.00     13.6         0/0ms
review fixtures: M5-t0warm                   ok                 14.2     none      4.5     1.00      4.5         0/0ms
review fixtures: M5-T10a                     ok (memoized)       0.0        -        -
review fixtures: M5-T1a                      ok                 30.0     none     17.2     1.00     17.2         0/0ms
review fixtures: M5-T1b                      ok                 11.8     none      7.2     1.00      7.2         0/0ms
review fixtures: M5-T1c                      ok                 40.5     none     25.4     1.00     25.4         0/0ms
review fixtures: M5-T1d-d3                   ok                 24.4     none     15.1     1.00     15.1         0/0ms
review fixtures: M5-T1d                      ok                 38.6     none     21.1     1.00     21.1         0/0ms
review fixtures: M5-T1-f2                    ok                 22.8     none     12.8     1.00     12.8         0/0ms
review fixtures: M5-T2a                      ok                 81.5     none     38.1     1.00     38.1         0/0ms
review fixtures: M5-T2b                      ok (memoized)       0.0        -        -
review fixtures: M5-T2c                      ok                 72.8     none     37.0     1.00     37.0         0/0ms
review fixtures: M5-T2d                      ok                  8.7     none      6.5     none      6.5         0/0ms
review fixtures: M5-T7b                      ok                  0.1     none      0.0     none      0.0         0/0ms
build of generated code                      ok                438.7     none    526.5
conformance --profile quick                  ok                  7.7     none      9.2
determinism check (extract, lean twice, cmp) ok                186.4     none    253.2
near-miss quick (11 programs, all compilers) ok                  8.1     none      9.5
diff --profile quick, fixtures + generated   ok                103.5     none    150.7
evidence --all                               ok                 81.2     none    118.2
coverage rule (achates coverage)             ok                  5.4     none      5.3
licenses of the public fixtures (achates licenses check) ok                  7.5     none      5.2
review fixtures: M1-T4b                      ok (memoized)       0.0        -        -
review fixtures: M3-T2                       ok (memoized)       0.0        -        -
gradle deepTest (affected since 0eab4e852e33414435d7a8dc30f872a642bc1375) ok               2139.6     none      4.0
conformance --profile deep --affected        ok                  0.6     none      1.0
diff --profile deep --affected               ok                384.8     none   1000.6
generator at scale (9999 programs, fresh seed) ok                  0.0     none      0.0
review fixtures, left-out paths and --deep   skipped (AFFECTED)        -        -        -
near-miss suite (50 programs, fresh seed)    ok                 66.6     none    160.0
mutation analysis                            skipped (AFFECTED)        -        -        -
real-world corpora                           skipped (M7)          -        -        -
proof regression (make proofs)               skipped (M8)          -        -        -
gradle daemons                               accounting            -        -      0.0
the gate's own shell                         accounting            -        -   5945.0
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at    105.3  took   2.8  cpu   1.8  factor 1.00
  at    128.1  took   4.4  cpu   1.9  factor 1.00
  at    152.6  took   2.7  cpu   1.8  factor 1.00
  at    175.3  took   4.2  cpu   1.8  factor 1.00
  at    199.5  took  10.5  cpu   1.9  factor 1.00
  at    230.2  took  11.2  cpu   2.0  factor 1.05
  at    261.5  took   5.2  cpu   1.7  factor 1.00
  at    286.7  took   3.6  cpu   1.8  factor 1.00
  at    310.4  took   3.7  cpu   1.8  factor 1.00
  at    334.1  took   3.5  cpu   1.8  factor 1.00
  at    357.7  took   3.5  cpu   1.8  factor 1.00
  at    381.3  took   4.2  cpu   1.8  factor 1.00
  at    405.6  took   3.6  cpu   1.7  factor 1.00
  at    429.3  took   4.0  cpu   1.8  factor 1.00
  at    453.3  took   2.4  cpu   1.7  factor 1.00
  at    475.8  took   3.8  cpu   1.8  factor 1.00
  at    499.7  took   3.6  cpu   1.8  factor 1.00
  at    523.4  took   3.9  cpu   1.8  factor 1.00
  at    547.3  took   4.5  cpu   1.8  factor 1.00
  at    571.9  took   3.4  cpu   1.7  factor 1.00
  at    595.3  took   3.7  cpu   1.8  factor 1.00
  at    619.1  took   3.0  cpu   1.7  factor 1.00
  at    642.1  took   3.0  cpu   1.8  factor 1.00
  at    665.3  took   5.9  cpu   1.9  factor 1.00
  at    691.3  took   4.3  cpu   1.8  factor 1.00
  at    715.6  took   4.6  cpu   1.7  factor 1.00
  at    740.3  took   4.5  cpu   1.8  factor 1.00
  at    764.9  took   2.8  cpu   1.7  factor 1.00
  at    787.7  took   3.1  cpu   1.7  factor 1.00
  at    810.9  took   2.5  cpu   1.7  factor 1.00
  at    833.5  took   3.0  cpu   1.7  factor 1.00
  at    856.5  took   2.8  cpu   1.8  factor 1.00
  at    879.4  took   3.4  cpu   1.7  factor 1.00
  at    902.8  took   3.1  cpu   1.8  factor 1.00
  at    926.0  took   4.0  cpu   1.8  factor 1.00
  at    950.0  took   2.3  cpu   1.7  factor 1.00
  at    972.4  took   3.7  cpu   1.8  factor 1.00
total ok wall=3595.8 budget=0 limit=0.0 C=9694.6 f=1.00 judged=9694.6 Q=4/1 S=0.0
```

## Completion

M5-T2c moves to Done this milestone. Round 4, the person's and the last,
is requested in `docs/reviews/M5-T2c.md`; no approval is claimed. The
request preserves the records of rounds 1 to 3 and cites the closed
form, the three reviewer steps, both main merges and activation
`41f05f21`. Triage's apply-ready run-log append is
`docs/notes/m5-t2c-final-deep-runs-record.patch`; this role does not edit
`docs/runs/M5.md`. Final foreground T0 passes as recorded below. The normal commit hook
remains enabled and must pass before the record/request commit. Never push.


## Final foreground T0: PASS

W **12.0/180 s**, C/f **11.2/240 CPU s share**, Q **4**, f **1.00**,
exit **0**. Every step passes. The documentation-only completion selects
no affected differential or golden. Source, expected bytes and deep XML
are unchanged after acceptance. Role-path and whitespace checks pass; the
apply-ready run-log append passes git apply --check. The normal hook is
not bypassed.

```text
tier t0: step                                result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  2.3        -        -
gradle test (excluding deep, gate)           ok (memoized)       0.0        -        -
install the achates command                  ok                  0.4    173.2      0.4
achates fixtures lint                        ok                  0.7    172.8      0.8
achates fixtures build (--affected)          ok                  1.0    172.1      1.0
achates fixtures list                        ok                  1.1    171.1      1.2
golden IR and Lean of the fixtures (--affected) ok                  0.9    169.9      1.0
lake build AchatesExec                       ok                  0.1    175.8      0.0
achates diff --affected --profile smoke      ok                  0.6    168.9      0.7
gradle daemons                               accounting            -        -      0.0
the gate's own shell                         accounting            -        -      5.9
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at      0.0  took   1.8  cpu   1.8  factor 1.00
total ok wall=12.0 budget=60 limit=180.0 C=11.2 f=1.00 judged=11.2 Q=4/1 S=240.0
```
