# M5-T10b — F5 repair validation (2026-10-11, builder-trusted)

Starting branch: `32a91ce0`, main `9720ae93`; decision `0b6d978c`.
The previous session ran long commands sequentially in the foreground at
nice 19, with quota `400000/100000` (four cores), CPU weight 59 and affinity
0–3. The continuation retains foreground, sequential commands; the operator
has supplied priority on cores 0–1 and access to 2–3. Observed continuation
settings: nice 0, the same four-core quota and affinity, CPU weight 303.
The person explicitly directed no wait for host load average, which includes
the other sessions waiting on their confined cores. No resource, budget, share, cap, probe, input count, profile,
fixture, shim or verdict changes. The source reading is in
`m5-t10b-f5-hotspot.md`; its named fallback was not needed. No affected deep,
as the decision's item 7 directs.

## Acceptance

W and shell U+S below come from Bash's `time`. Shell U+S omits the Gradle
daemon and is not a substitute for a tier's cgroup CPU/probe judgement.

| Command | W s | shell U + S s | exit | Result |
|---|---:|---:|---:|---|
| `./gradlew :frontend:lift:test --console=plain` | 277.408 | 1.828 + 0.191 | 0 | PASS: 526 tests (516 fast, 10 gate), no failures/errors/skips; ConstantEnvironmentTest 5/5 |
| `bash tests/fixtures/review/M5-T10b-port/run.sh .` | 48.708 | 9.762 + 1.311 | 0 | PASS: plain, whole and cut; N = 7, T = [4, 5, 6] |
| `bash scripts/gate.sh --prove-reads M5-T10b-port` | 44.014 | 12.486 + 4.238 | 0 | PASS: only declared files |
| `bash scripts/gate.sh --prove-reads M4-T6 (before seeding)` | 171.978 | 44.362 + 9.074 | 1 | FAIL: obsolete cut; whole passed 141 evidence lines and 87 pins |
| `normal reducer seed, M4-T6` | 130.429 | 49.201 + 9.563 | 0 | PASS: stale cut fails, whole passes, updated cut passes |
| `bash scripts/gate.sh --prove-reads M4-T6 (after seeding)` | 164.591 | 50.820 + 9.318 | 0 | PASS: declaration, cut and whole; stdout/stderr equal |
| `make t0 (busy host)` | 184.868 | 8.862 + 2.776 | 2 | WALL LIMIT during Gradle tests, no completed step failed; historical; superseded by continuation below |

### M4-T6's obsolete hint and its normal seed

The initial declaration proof selected the existing hint
`d0b3e8f5b419c9abb695c0936e38800485b84a066105aa4e890de93430f2b46b`.
Its cut trace contains no `ConstantExtraction`, `ConstantValues` or
`JvmVerifier` class. The repaired whole world does contain those classes
and passes the pinned 141 evidence lines and 87 object-shape pins; the
obsolete cut fails both evidence checks and R6 reports different output.
This initial failure is retained, not described as a pass.

I invoked the production `reads_loaded_gate` for M4-T6 twice, with
`GATE_FRESH=1`, the normal prepared install, versions, declared-file index
and a nonempty probe-log path. The first invocation reproduced the stale
cut failure (W 30.0, C 12.6 s), then recorded the passing whole run (W 32.1,
C 14.5 s) and its new hint. The second recorded a passing cut built from
that hint (W 34.1, C 15.0 s), with the same 60 CPU-second cap and f = 1.00.
The new hint is
`0d53051edb159137c7ae7d020fa636775ab6509c614e577b2c81e6858c65de36`.
No stored record was edited or removed manually, and no other set was
seeded by this command.

Repeating the required proof now passes in its declared copy, then in
fresh cut (W 39.6, C 15.3 s) and whole (W 40.2, C 15.2 s) worlds.
Both worlds give every expected evidence line, the same 87 pins, and
byte-identical stdout/stderr. The ordinary gate can reuse the current cut
pass; the reviewer need not seed it if that pass remains current.

### Busy-host T0

The first T0 was ended by its unchanged 180-second wall limit while
Gradle's three test workers were making progress (CPU readings 17, 7 and
13 s shortly before the limit, plus a newly running child). Host load was
19.25 shortly before the end and 20.27 at the supervisor's end reading.
All completed steps are ok. C/f = 104.1/240 CPU s, Q = 4/1, f = 1.00.
This was not an accepted T0. The previous session waited for the quiet
threshold 2 from `docs/notes/probe.md` and was stopped by the operator.
The person resumed it with priority on cores 0–1 and directed immediate
foreground T0 and gate runs without waiting for load. The historical wait
samples and full logs are in `build/m5-t10b-f5/`; the hook stays enabled.

```text
Note: scripts/GateSupervisor.java uses preview features of Java SE 21.
Note: Recompile with -Xlint:preview for details.
== gradle test (excluding deep, gate)
Terminated

tier t0: step                                result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  4.5        -        -
lake build AchatesExec                       ok                  0.2    168.8      0.0
gradle test (excluding deep, gate)           OVER LIMIT        162.5    162.6      0.9
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at      0.1  took   5.6  cpu   1.8  factor 1.00
total FAILED, wall-clock limit wall=180.5 limit=180 C=104.1 f=1.00 judged=104.1 Q=4/1 S=240.0 tier=t0 host-load=20.27
make: *** [Makefile:19: t0] Error 1
```

## Continuation: module check and immediate T0 (2026-10-11)

The unchanged work was whole: `./gradlew :frontend:lift:test --console=plain`
ran all 516 fast tests (Gradle reported 56 s). Its gateTest prerequisite was
up to date, so `./gradlew :frontend:lift:gateTest --rerun --console=plain`
executed those 10 tests once (W 14.038 s, shell U+S 1.304+0.224 s, exit 0).
XML totals: 526 tests, no failures/errors/skips; ConstantEnvironmentTest
5/5. All 15 retained source-file SHA-256 hashes match the installed Temurin
HotSpot source under `build/m5-t10b-f5/hotspot-temurin`.

Immediate foreground `make t0` completed every check ok, but exited 2 only
over its CPU budget: W 144.9 s, C/f 291.7/240.0 CPU s, Q 4/1, f 1.00,
L 180 s. Gradle's cold checks took W 93.0 s. All 1,869 IR documents and
manifests and all 9,657 Lean modules stayed equal; smoke differential
4,221/4,221 methods, 190,569 rows, zero mismatch/error. This is not an
accepted T0. An immediate warm retry follows under the person's explicit
no-load-wait direction. Full log: `build/m5-t10b-f5/t0-continuation.log`.

## Final T0 and single gate

The immediate warm foreground T0 retry passed: W 26.8/180 s,
C/f 41.3/240 CPU s, Q 4/1, f 1.00, exit 0.

The **one foreground gate failed at a review cap**, exit 2. It finished all
103 checks: 102 ok and `review fixtures: M5-cpubudget` OVER CAP. That set
printed `M5-cpubudget review: all checks pass`, but used **87.1/60.0 judged
CPU seconds**, f 1.00, throttling 0/0ms, W 170.6 s. M5-T10b ran alone too
and passed (W 83.2 s, C 50.2 s). All 81 review sets completed: 80 accepted
rows (70 fresh, 10 memoized), one cap failure. No cancellation, unstarted
step or wall-limit termination.

The total was W 1152.0/1800 s, C/f 3063.4/2400.0 CPU s, Q 4/1, f 1.00.
The total is also over its budget, but **this is not a budget-only gate**:
the review-cap failure prevents acceptance. It is not rerun. The person
explicitly directed recording the failing row and stopping on another
failure, so the three post-gate fixture/proof acceptance commands were
not repeated. Their prior successful results remain recorded above.
M5-T10b stays under Tasks in progress; no Done line or F5 review request.
The next step needs disposition of the capped reviewer set, followed by
resumption of step 2's remaining acceptance and review request.

Passing gate evidence: 1,869 IR documents/manifests and 9,657 Lean modules
equal their goldens; determinism reproduces all 1,869 documents/manifests
and 10,580 package files; quick differential 14,122/14,122 methods,
2,788,065 rows, zero mismatch/error; evidence 12,168/12,168 with all 1,869
stored results equal; quick conformance 125 operations, zero failed.
M5-T10b-port passed (W 13.1 s, C 8.7 s, f 1.00). M4-T6's gate row is ok
and retained the current cut pass from the store (key
`6f0d815c3b83ac35aed436fb73777a050684eb293c2eefd17fcc3c2fd4a6a19b`),
so its old unseeded-cut failure has not returned. No assertion failure is
reported, but the cap must stand.

The full official gate table and readings follow the T0 tables below.
Logs are retained under `build/m5-t10b-f5/`.
The ready-to-apply run-log append patch `docs/notes/m5-t10b-f5-runs.patch`
is provided for triage because `docs/runs/**` is outside the
builder-trusted allowlist.

### Continuation T0: all steps ok, over CPU budget (not accepted)

```text
tier t0: step                                result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  3.5        -        -
gradle test (excluding deep, gate)           ok                 93.0    173.0      0.8
install the achates command                  ok                  0.3     79.2      0.3
achates fixtures lint                        ok                  0.5     78.9      0.7
achates fixtures build (--affected)          ok                  2.7     78.3      4.0
achates fixtures list                        ok                  0.9     75.5      1.1
golden IR and Lean of the fixtures (--affected) ok                 11.9     74.5     23.1
lake build AchatesExec                       ok                  0.1    175.0      0.0
achates diff --affected --profile smoke      ok                 27.0     62.5     42.6
gradle daemons                               accounting            -        -      0.0
the gate's own shell                         accounting            -        -    218.7
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at      0.0  took   1.3  cpu   1.7  factor 1.00
  at    144.9  took   1.3  cpu   1.7  factor 1.00
total FAILED, over budget wall=144.9 budget=60 limit=180.0 C=291.7 f=1.00 judged=291.7 Q=4/1 S=240.0 (wall over the budget)
make: *** [Makefile:19: t0] Error 1
```

### Continuation warm T0: PASS

```text
tier t0: step                                result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  2.1        -        -
gradle test (excluding deep, gate)           ok (memoized)       0.0        -        -
install the achates command                  ok                  0.2    173.8      0.3
achates fixtures lint                        ok                  0.6    173.5      0.7
achates fixtures build (--affected)          ok                  2.4    172.9      3.9
achates fixtures list                        ok                  1.0    170.4      1.1
golden IR and Lean of the fixtures (--affected) ok                  2.8    169.4      4.4
lake build AchatesExec                       ok (memoized)       0.0        -        -
achates diff --affected --profile smoke      ok                 12.9    166.5     23.9
gradle daemons                               accounting            -        -      0.0
the gate's own shell                         accounting            -        -      6.7
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at      0.0  took   1.3  cpu   1.7  factor 1.00
total ok wall=26.8 budget=60 limit=180.0 C=41.3 f=1.00 judged=41.3 Q=4/1 S=240.0
```

### Single foreground gate: FAILED at M5-cpubudget cap (not accepted)

```text
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  2.2        -        -
install the achates command                  ok                  0.2   1795.4      0.3
achates fixtures lint                        ok                  0.7   1793.3      0.7
achates fixtures build                       ok                  5.2   1792.5      3.8
achates fixtures list                        ok                  2.2   1787.2      1.1
no forbidden keyword in AchatesExec          ok                  0.0   1784.9      0.0
mutation runner self-test                    ok                  5.7   1784.8      6.2
deep verdict judge self-test                 ok                  2.4   1779.0      2.3
make check-promise                           ok                  0.1   1776.5      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1   1796.3      0.0
gradle build                                 ok                126.9   1793.3      0.8
golden IR and Lean of the fixtures           ok                  5.7    870.3      4.3
JDK model closure (35 roots)                 ok                  3.3    834.3      1.8
make check-roles                             ok                  3.7    882.2      1.4
review fixtures: M0-T3b                      ok (memoized)       0.0        -        -
review fixtures: M0-T4                       ok (memoized)       0.0        -        -
review fixtures: M0-T5                       ok                 45.6   1040.2     22.0     1.00     22.0         0/0ms
review fixtures: M0-T6                       ok (memoized)       0.0        -        -
review fixtures: M1-S1                       ok                 55.6   1138.1     32.1     1.00     32.1         0/0ms
review fixtures: M1-S2                       ok (memoized)       0.0        -        -
review fixtures: M1-T1a                      ok                 29.7   1076.1     22.7     1.00     22.7         0/0ms
review fixtures: M1-T1d                      ok                 31.9   1108.2     21.8
review fixtures: M1-T2                       ok                 23.4    949.6     19.9     1.00     19.9         0/0ms
review fixtures: M1-T3                       ok (memoized)       0.0        -        -
review fixtures: M1-T6                       ok                 50.5   1367.8     37.1     1.00     37.1         0/0ms
review fixtures: M2-S1                       ok                 47.2    901.4     35.5
review fixtures: M2-T1a                      ok                 48.1   1414.1     33.0
review fixtures: M2-T1c                      ok                 16.2    922.1     12.9     none     12.9         0/0ms
review fixtures: M2-T1d                      ok                 38.2   1182.7     32.9
review fixtures: M2-T1e                      ok                 35.8   1316.1     29.3
review fixtures: M2-T2a                      ok                 33.8   1268.8     22.2     1.00     22.2         0/0ms
review fixtures: M2-T2b                      ok                 67.2   1522.4     31.8     1.00     31.8         0/0ms
review fixtures: M2-T3a                      ok (memoized)       0.0        -        -
review fixtures: M2-T3b                      ok                 71.8   1491.9     44.0     1.00     44.0         0/0ms
review fixtures: M2-T6a                      ok                 45.2   1365.8     29.8     1.00     29.8         0/0ms
review fixtures: M3-D2spike                  ok                 66.6   1320.3     39.1     1.00     39.1         0/0ms
review fixtures: M3-R2                       ok                143.4   1666.1     57.1     1.00     57.1         0/0ms
review fixtures: M3-S1                       ok                 28.5    949.4     20.4     1.00     20.4         0/0ms
review fixtures: M3-T11                      ok                 35.9   1144.4     19.7     1.00     19.7         0/0ms
review fixtures: M3-T12                      ok                131.5   1546.0     19.3     1.00     19.3         0/0ms
review fixtures: M3-T13a                     ok                 57.1   1169.2     25.2     1.00     25.2         0/0ms
review fixtures: M3-T16b                     ok (memoized)       0.0        -        -
review fixtures: M3-T18                      ok                  0.9    830.2      0.3     none      0.3         0/0ms
review fixtures: M3-T1a                      ok                 39.4   1046.3     35.5
review fixtures: M3-T1c                      ok                 26.5   1006.9     25.8     1.00     25.8         0/0ms
review fixtures: M3-T3a                      ok                 43.3   1027.3     23.4
review fixtures: M3-T3b                      ok                 50.7   1317.1     37.5     1.00     37.5         0/0ms
review fixtures: M3-T3c                      ok                116.7   1311.0     53.2
review fixtures: M3-T4a                      ok                124.4   1670.7     54.0     1.00     54.0         0/0ms
review fixtures: M3-T6                       ok                 41.8   1082.3     27.2     1.00     27.2         0/0ms
review fixtures: M4-F2                       ok                 16.5    842.1     10.0
review fixtures: M4-F4                       ok                 29.5    925.9     16.3
review fixtures: M4                          ok                 13.2    848.7      8.0
review fixtures: M4-T15a                     ok                 11.2    849.0      6.9
review fixtures: M4-T15b                     ok                 14.8    878.2      8.0
review fixtures: M4-T16b                     ok                 11.6    853.9      6.9
review fixtures: M4-T16c                     ok                 31.2    953.5     15.7     1.00     15.7         0/0ms
review fixtures: M4-T16d                     ok                 43.5   1006.6     24.6     1.00     24.6         0/0ms
review fixtures: M4-T1a                      ok                  8.9    835.3      4.9
review fixtures: M4-T1c                      ok                 13.9    863.1      6.8
review fixtures: M4-T1d                      ok                 38.0    994.2     22.0
review fixtures: M4-T1e                      ok                 14.0    896.4      8.1     1.00      8.1         0/0ms
review fixtures: M4-T2a                      ok                 45.0   1183.3     22.6
review fixtures: M4-T2b                      ok                 68.9   1193.9     35.9
review fixtures: M4-T3a                      ok                 42.2   1353.4     24.8     1.00     24.8         0/0ms
review fixtures: M4-T3b                      ok                 13.3    896.1      6.7     1.00      6.7         0/0ms
review fixtures: M4-T4a                      ok                 54.1   1436.5     35.1     1.00     35.1         0/0ms
review fixtures: M4-T4b                      ok                 66.1   1419.9     38.6     1.00     38.6         0/0ms
review fixtures: M4-T6                       ok                  0.4    905.7      0.1
review fixtures: M4-T8e                      ok                 58.2   1111.9     28.1
review fixtures: M5-deeprow-f1               ok                 30.0    983.9     16.6     1.00     16.6         0/0ms
review fixtures: M5-diffmemo                 ok                 25.0    926.6     14.4     1.00     14.4         0/0ms
review fixtures: M5-F3a                      ok                 51.2   1234.7     23.1     1.00     23.1         0/0ms
review fixtures: M5-F3b-f1                   ok                 10.4    853.0      5.5     none      5.5         0/0ms
review fixtures: M5-F3b                      ok                 87.0   1455.0     43.0     1.00     43.0         0/0ms
review fixtures: M5-F4                       ok                 51.7    904.9     30.8
review fixtures: M5-t0warm                   ok                 12.2    882.7      2.7     1.00      2.7         0/0ms
review fixtures: M5-T10a                     ok                 65.8   1382.2     24.5     1.00     24.5         0/0ms
review fixtures: M5-T10b-port                ok                 13.1    962.8      8.7     1.00      8.7         0/0ms
review fixtures: M5-T1a                      ok                 30.5    980.2     16.8     1.00     16.8         0/0ms
review fixtures: M5-T1b                      ok                  7.8    842.4      5.3     1.00      5.3         0/0ms
review fixtures: M5-T1c                      ok                 46.4   1053.4     24.5     1.00     24.5         0/0ms
review fixtures: M5-T1d-d3                   ok                 29.1    956.0     14.8     1.00     14.8         0/0ms
review fixtures: M5-T1d                      ok                 43.7   1071.3     19.8     1.00     19.8         0/0ms
review fixtures: M5-T1-f2                    ok                 24.0    920.8     13.1
review fixtures: M5-T2a                      ok                 53.2   1124.8     30.9
review fixtures: M5-T2b                      ok (memoized)       0.0        -        -
review fixtures: M5-T2c                      ok                 83.0   1266.1     37.8     1.00     37.8         0/0ms
review fixtures: M5-T2d                      ok                 15.4    864.3      7.1
review fixtures: M5-T7b                      ok                  0.2    830.7      0.0     none      0.0         0/0ms
review fixtures: M5-T8-f1                    ok                  5.7    837.5      3.3     1.00      3.3         0/0ms
build of generated code                      ok                 97.4   1670.8     84.5
conformance --profile quick                  ok                 11.0   1280.0      7.0
determinism check (extract, lean twice, cmp) ok                178.7   1670.8    161.8
near-miss quick (11 programs, all compilers) ok                  6.5    831.6      3.8
diff --profile quick, fixtures + generated   ok                136.3   1573.1    144.4
evidence --all                               ok                 84.1   1253.4    110.1
coverage rule (achates coverage)             ok                  2.9   1784.9      1.5
licenses of the public fixtures (achates licenses check) ok                  9.3   1784.9      4.2
review fixtures: M1-T4b                      ok (memoized)       0.0        -        -
review fixtures: M3-T2                       ok (memoized)       0.0        -        -
review fixtures: M5-cpubudget                OVER CAP          170.6    820.4     87.1     1.00     87.1         0/0ms
review fixtures: M5-T10b                     ok                 83.2    821.5     50.2     none     50.2         0/0ms
gradle daemons                               accounting            -        -     13.6
the gate's own shell                         accounting            -        -    830.5
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at      0.0  took   1.2  cpu   1.7  factor 1.00
  at    129.2  took   2.5  cpu   1.7  factor 1.00
  at    151.7  took   3.2  cpu   1.8  factor 1.00
  at    175.0  took   3.2  cpu   1.7  factor 1.00
  at    198.3  took   3.5  cpu   1.8  factor 1.00
  at    221.9  took   4.7  cpu   1.7  factor 1.00
  at    246.6  took   7.1  cpu   1.8  factor 1.00
  at    273.8  took   5.7  cpu   1.8  factor 1.00
  at    299.5  took   3.8  cpu   1.8  factor 1.00
  at    323.4  took   4.0  cpu   1.9  factor 1.00
  at    347.5  took   4.8  cpu   1.8  factor 1.00
  at    372.3  took   2.7  cpu   1.7  factor 1.00
  at    395.1  took   4.9  cpu   1.8  factor 1.00
  at    420.1  took   2.8  cpu   1.7  factor 1.00
  at    443.0  took   3.5  cpu   1.8  factor 1.00
  at    466.6  took   3.3  cpu   1.8  factor 1.00
  at    490.0  took   6.5  cpu   1.8  factor 1.00
  at    516.5  took   3.2  cpu   1.7  factor 1.00
  at    539.8  took   3.2  cpu   1.7  factor 1.00
  at    563.1  took   5.0  cpu   1.8  factor 1.00
  at    588.1  took   4.2  cpu   1.8  factor 1.00
  at    612.4  took   3.6  cpu   1.7  factor 1.00
  at    636.1  took   4.9  cpu   1.8  factor 1.00
  at    661.1  took   3.2  cpu   1.7  factor 1.00
  at    684.3  took   2.7  cpu   1.7  factor 1.00
  at    707.1  took   3.5  cpu   1.7  factor 1.00
  at    730.7  took   3.5  cpu   1.7  factor 1.00
  at    754.2  took   2.9  cpu   1.7  factor 1.00
  at    777.2  took   3.6  cpu   1.6  factor 1.00
  at    800.9  took   3.6  cpu   1.7  factor 1.00
  at    824.5  took   3.5  cpu   1.8  factor 1.00
  at    848.1  took   2.8  cpu   1.8  factor 1.00
  at    870.9  took   3.1  cpu   1.8  factor 1.00
  at    894.2  took   2.2  cpu   1.6  factor 1.00
  at    916.5  took   3.7  cpu   1.8  factor 1.00
  at    940.2  took   3.7  cpu   1.7  factor 1.00
  at    964.0  took   3.6  cpu   1.7  factor 1.00
  at   1150.2  took   1.3  cpu   1.7  factor 1.00
  at   1152.0  took   1.3  cpu   1.7  factor 1.00
total FAILED wall=1152.0 budget=600 limit=1800.0 C=3063.4 f=1.00 judged=3063.4 Q=4/1 S=2400.0 (wall over the budget)
make: *** [Makefile:21: gate] Error 1
```
