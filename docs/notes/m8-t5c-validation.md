# M8-T5c validation

2026-10-26, builder-trusted, lane T, cores `0,2,4,6`, quota four cores.
Implementation `505cc22c1`, from `main` `31107721d`; claim `93704a1a5`.
For the operator/triage's `docs/runs/M8.md` record: this role cannot edit that path.
Initial session: no gate rerun, fixture edit, promise edit or independent reviewer round.

Commands run in the foreground:

- `./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`: cold, exit 0,
  before the first commit. No M6-flake3 occurrence reported.
- `env -C lean lake build AchatesProof`: exit 0, including `TemplatesTest`
  and its imported stand-ins. The test has 49 exact `#guard_msgs` checks,
  including the four honest schema displays and four axiom lists (no axioms).
  A further environment assertion checks that refused commands left no declaration.
- `make proofs`: exit 0. Final output below. Existing native dependencies are
  listed separately by the standard audit, as before.
- `scripts/check-proof-statements.sh`: exit 0, no statements on this checkout.
- The marker bytes of each of the four schemas were independently compared
  to `M8-T5` `05916ac4b`'s fenced blocks and hashed with Python `hashlib.sha256`:
  byte-for-byte equal, every hash equals its `fingerprints` entry.
- Claim t0: exit 0, wall 7.2 s, judged CPU 8.4 s; claim hook: exit 0, wall 5.5 s,
  judged CPU 6.6 s. Implementation t0: exit 0, wall 8.3 s, judged CPU 10.1 s;
  implementation hook: exit 0, wall 5.7 s, judged CPU 6.8 s.
- Handoff t0: exit 0, wall 5.5 s, judged CPU 6.7 s.
- `make gate > build/m8-t5c-gate.log 2>&1`: exit 2 (make), **failed**.
  53 action rows ok, one failed, three cancelled, plus two accounting rows.
  The sole failed row is `review fixtures: M8-T1b`: `Shadow.lean` and
  `ShadowDef.lean` define their models in their statement modules, forbidden
  by design step 2. Cascading unknown-theorem errors follow. The fixtures'
  owner must move those stand-ins to imported model modules and configure the
  option; the witness-shadowing assertions themselves remain applicable.
  The first reported failure cancels outstanding steps (gate.sh's stated rule):
  Gradle, review/M5-T2b, and the generated-code build. Other queued sets have
  not all run. Gradle's cancellation captured a diagnostic saying
  `under 1 CPU second in 120 seconds`; it is not a completed Gradle verdict.
  There was no wall-limit termination and no row over a set's cap.
  The total also exceeded its CPU share; this is **not** over-budget-only.
  Host load samples during Gradle ranged from about 4 to 14 (one-minute),
  including `13.94 7.99 3.78` from `/proc/loadavg`; final sample
  `9.40 9.47 5.82`. The probe readings and unchanged limits are in the table.

```text
audit-axioms: 1274 declarations audited, 755 use standard axioms (propext, Classical.choice, Quot.sound)
audit-axioms: ok
proofs: ok
```

Deciding fixture lines:

```text
M8-T1b review: FAIL F1 (a): Shadow.lean does not build:
tests/fixtures/review/M8-T1b/lean/ReviewM8T1b/Shadow.lean:14:39: error: model module rule: model must be imported from ProofRegression.Models.
tests/fixtures/review/M8-T1b/lean/ReviewM8T1b/Shadow.lean:20:36: error: model module rule: model must be imported from ProofRegression.Models.
M8-T1b review: FAIL F1 (b): ShadowDef.lean does not build (a witness of _root_.rv1b_d refused):
tests/fixtures/review/M8-T1b/lean/ReviewM8T1b/ShadowDef.lean:10:39: error: model module rule: model must be imported from ProofRegression.Models.
M8-T1b review: FAILED
```

Complete table and probe readings:

```text
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  0.8        -        -
install the achates command                  ok                  0.1   1798.1      0.2
achates fixtures lint                        ok                  0.3   1797.9      0.5
achates fixtures build                       ok                  1.6   1797.5      2.0
achates fixtures list                        ok                  1.1   1795.9      0.7
no forbidden keyword in AchatesExec, AchatesProof, ProofRegression ok                  0.1   1794.7      0.0
mutation runner self-test                    ok                 47.2   1794.5     52.2
deep verdict judge self-test                 ok                  1.1   1747.3      1.2
make check-promise                           ok                  0.0   1746.1      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1   1798.6      0.0
review fixtures: M8-T1b                      FAILED (1)          1.9   1137.3      1.0
gradle build                                 cancelled             -        -        -
make check-roles                             ok                  0.0   1192.8      0.0
proofs                                       ok                  0.3   1483.0      0.1
review fixtures: C1-S5-f1                    ok                 28.5   1452.8     20.3     1.09     18.5       51/32ms
review fixtures: M0-T3b                      ok                  3.3   1153.9      1.8     1.12      1.6         6/3ms
review fixtures: M0-T4                       ok                  6.8   1190.9      4.6     none      4.6        12/7ms
review fixtures: M0-T5                       ok                 15.3   1424.1      9.5     1.11      8.5       32/23ms
review fixtures: M0-T6                       ok                 26.0   1509.2     11.9     1.14     10.4       39/24ms
review fixtures: M1-T1d                      ok                  0.5   1509.9      0.1
review fixtures: M1-T3                       ok                  9.3   1381.7      6.6     none      6.6        15/9ms
review fixtures: M2-S1                       ok                  1.6   1215.5      1.0
review fixtures: M2-T1d                      ok                  0.2   1578.3      0.1
review fixtures: M2-T1e                      ok                  0.3   1619.4      0.1
review fixtures: M2-T3a                      ok                 13.6   1397.4      8.7     1.11      7.8       22/12ms
review fixtures: M2-T3b                      ok                 31.8   1651.4     21.9     1.07     20.4       64/40ms
review fixtures: M3-D2spike                  ok                 32.8   1430.5     23.9     1.09     21.8       57/35ms
review fixtures: M3-S1                       ok                 13.0   1150.5     11.1     1.12      9.8        16/9ms
review fixtures: M3-T11                      ok                 18.2   1192.5     10.5     1.11      9.4       38/19ms
review fixtures: M3-T13a                     ok                 72.9   1651.3     29.8     1.07     27.8      139/85ms
review fixtures: M3-T16b                     ok                 20.5   1211.5     13.0     1.11     11.7       31/19ms
review fixtures: M4-T3a                      ok                 23.9   1235.6     14.1     1.10     12.8       31/19ms
review fixtures: M4-T4a                      ok                 25.5   1241.2     18.6     1.11     16.8       37/23ms
review fixtures: M4-T4b                      ok                 41.6   1339.8     24.3     1.14     21.1       79/46ms
review fixtures: M5-T1a                      ok                 15.3   1151.8      8.9     1.12      7.9       20/12ms
review fixtures: M5-T1c                      ok                 20.7   1213.6     13.9     1.11     12.5       27/16ms
review fixtures: M5-T2b                      cancelled             -        -        -
review fixtures: M5-T2c                      ok                 43.5   1383.6     27.9     1.10     25.3       78/48ms
review fixtures: M6-T1d                      ok                 43.8   1372.2     25.4     1.10     23.1       81/46ms
review fixtures: M6-T1e                      ok                 13.5   1167.5      9.0     none      9.0        20/9ms
review fixtures: M6-T2a                      ok                 53.3   1612.3     26.9     1.10     24.3      103/60ms
review fixtures: M6-T2b                      ok                 22.1   1174.2     12.1     1.09     11.0       32/18ms
review fixtures: M6-T2c                      ok                 26.1   1262.0     17.3     1.09     15.8       47/25ms
review fixtures: M6-T2f                      ok                 33.9   1298.1     20.1     1.11     18.1       62/33ms
review fixtures: M6-T2g                      ok                 16.1   1183.8     10.9     1.09     10.0       32/18ms
review fixtures: M6-T3a                      ok                 22.6   1264.1     15.4     1.09     14.0       37/21ms
review fixtures: M6-T4b-f1                   ok                 27.8   1290.0     17.7     1.11     15.9       46/24ms
review fixtures: M6-T4b                      ok                 67.8   1577.9     36.4     1.14     31.9      113/70ms
review fixtures: M6-T4c                      ok                 38.1   1328.3     22.1     1.14     19.3       79/47ms
review fixtures: M6-T4e                      ok                 51.9   1482.6     30.7     1.09     28.1       79/50ms
review fixtures: M6-T6-act                   ok                 26.9   1408.7     17.9     1.11     16.0       39/21ms
review fixtures: M6-T6                       ok                 55.8   1558.7     29.4     1.14     25.7       88/58ms
build of generated code                      cancelled             -        -        -
conformance --profile quick                  ok                  6.5   1618.9      3.9
determinism check (extract, lean twice, cmp) ok                 49.7   1502.8     22.1
coverage rule (achates coverage)             ok                  1.7   1794.7      0.9
licenses of the public fixtures (achates licenses check) ok                  5.1   1794.7      2.3
gradle daemons                               accounting            -        -      0.0
the gate's own shell                         accounting            -        -   1974.8
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.5  cpu   0.8  factor 1.00
  at    148.6  took   1.2  cpu   0.9  factor 1.07
  at    169.9  took   1.9  cpu   0.9  factor 1.09
  at    191.9  took   1.9  cpu   0.9  factor 1.12
  at    213.8  took   1.5  cpu   0.9  factor 1.10
  at    235.4  took   2.0  cpu   0.9  factor 1.14
  at    257.4  took   2.0  cpu   0.9  factor 1.14
  at    279.5  took   2.2  cpu   0.9  factor 1.15
  at    301.8  took   2.0  cpu   0.9  factor 1.14
  at    323.9  took   2.4  cpu   0.9  factor 1.14
  at    346.3  took   1.8  cpu   0.9  factor 1.17
  at    368.2  took   1.3  cpu   0.9  factor 1.09
  at    389.6  took   1.7  cpu   0.9  factor 1.11
  at    411.4  took   1.4  cpu   0.9  factor 1.11
  at    432.9  took   2.0  cpu   0.9  factor 1.14
  at    454.9  took   1.4  cpu   0.9  factor 1.10
  at    476.3  took   1.8  cpu   0.9  factor 1.14
  at    498.2  took   1.5  cpu   0.9  factor 1.15
  at    519.8  took   1.8  cpu   0.9  factor 1.11
  at    541.7  took   1.5  cpu   0.9  factor 1.09
  at    563.3  took   1.4  cpu   0.9  factor 1.11
  at    584.8  took   1.4  cpu   0.9  factor 1.10
  at    606.2  took   1.4  cpu   0.9  factor 1.11
  at    627.7  took   1.4  cpu   0.9  factor 1.09
  at    649.1  took   1.7  cpu   0.9  factor 1.12
  at    674.0  took   0.5  cpu   0.8  factor 1.01
total FAILED wall=674.0 budget=600 limit=1800.0 C=2638.5 f=1.00 judged=2638.5 Q=4/1 S=2400.0 (wall over the budget)
```

Raw gate log (kept under build, not committed): `build/m8-t5c-gate.log`, 462315
bytes, SHA-256 `4f4b5fc4f6c4cb5937d1f89b7244ce5719e0c4c4c9c99a11f962489d324532a1`.
Reproduce with the gate command above. Raw proof log: `build/m8-t5c-proofs.log`,
35637 bytes, SHA-256 `405df09ba36c4f952d19002e1e589522bcd03de22421ca92ddb77c37cdb506b2`.

Initial handoff: resume at the reviewer-fixture compatibility blocker in
`STATUS.md`; leave M8-T5c in progress until a compatible tree passes acceptance.
The reviewer answered it with `bdf18aaa0`; the resumed validation below closes it.


## Resumed acceptance after the reviewer fixture change

2026-10-26, builder-trusted, lane T, cores `0,2,4,6`, quota four cores.
Reviewer commit `bdf18aaa0` moves M8-T1b's stand-ins to imported model
modules; witness assertions and expected outcomes are unchanged. No
implementation changes were needed in this session. The blocker is answered
in place in `STATUS.md` and M8-T5c is Done.

Commands, in order, all in the foreground:

- `env -C lean lake build AchatesProof > build/m8-t5c-resume-acceptance.log 2>&1`:
  exit 0, 63 jobs including the template tests; 281 proof-support theorems
  checked, one existing native dependency listed separately.
- `make proofs > build/m8-t5c-resume-proofs.log 2>&1`: exit 0;
  1,274 declarations audited, 755 use standard axioms; existing native
  dependencies listed separately; `audit-axioms: ok`, `proofs: ok`.
- `scripts/check-proof-statements.sh > build/m8-t5c-resume-statements.log 2>&1`:
  exit 0, no statement on this checkout.
- `make gate > build/m8-t5c-resume-gate.log 2>&1`: make exit 2,
  **accepted, over budget only**. Every one of the 169 table rows is `ok`
  (93 memoized), including 145 reviewer sets and the formerly blocking
  M8-T1b set. No set exceeded its cap, no cancellation, no wall-limit stop.
  Gradle completed 44 test tasks: 42 executed, two no-source. No
  M6-flake3 occurrence. The unchanged gate budget, CPU share and wall-clock
  limit are shown below. The gate was not rerun.

One-minute host load before the gate was 0.25; samples during the run ranged
from 4.73 to 11.64, ending at 5.05. Quiet output was checked for progress:
new Java/Lean compiler jobs remained active; compilation advanced from Java
fixtures through Kotlin ownership and tricky fixtures. The generated-code
step completed in 950.5 s; Gradle completed in 680.8 s.

Complete unchanged table and probe readings from the resumed gate:

```text
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  0.8        -        -
install the achates command                  ok                  1.6   1798.1      1.7
achates fixtures lint                        ok                  0.3   1796.5      0.5
achates fixtures build                       ok                  1.1   1796.2      2.1
achates fixtures list                        ok                  0.5   1795.0      0.7
no forbidden keyword in AchatesExec, AchatesProof, ProofRegression ok                  0.0   1794.4      0.0
mutation runner self-test                    ok                 46.5   1794.3     52.6
deep verdict judge self-test                 ok                  1.1   1747.8      1.2
make check-promise                           ok                  0.0   1746.6      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1   1798.6      0.0
gradle build                                 ok                680.8   1796.5      3.1
golden IR and Lean of the fixtures           ok                  2.8   1444.8      2.6
JDK/Kotlin model closure (49 roots)          ok                  2.8   1438.5      2.2
make check-roles                             ok                  0.2   1481.4      0.0
proofs                                       ok (memoized)       0.0        -        -
review fixtures: C1-codecache-f1             ok (memoized)       0.0        -        -
review fixtures: C1-N1                       ok (memoized)       0.0        -        -
review fixtures: C1-S2-f2                    ok (memoized)       0.0        -        -
review fixtures: C1-S4-f1                    ok (memoized)       0.0        -        -
review fixtures: C1-S4                       ok (memoized)       0.0        -        -
review fixtures: C1-S5-f1                    ok                 29.9   1563.5     19.7     1.12     17.5       48/14ms
review fixtures: M0-T3b                      ok (memoized)       0.0        -        -
review fixtures: M0-T4                       ok (memoized)       0.0        -        -
review fixtures: M0-T5                       ok (memoized)       0.0        -        -
review fixtures: M0-T6                       ok (memoized)       0.0        -        -
review fixtures: M1-S1                       ok                 26.3   1596.8     14.5     1.10     13.1       53/15ms
review fixtures: M1-S2                       ok (memoized)       0.0        -        -
review fixtures: M1-T1a                      ok (memoized)       0.0        -        -
review fixtures: M1-T1d                      ok                  0.2   1602.1      0.1
review fixtures: M1-T2                       ok (memoized)       0.0        -        -
review fixtures: M1-T3                       ok (memoized)       0.0        -        -
review fixtures: M1-T6                       ok                 27.4   1115.6     19.1     1.12     17.1       46/13ms
review fixtures: M2-S1                       ok                 29.9   1511.4     22.3
review fixtures: M2-T1a                      ok                  0.1   1115.6      0.1
review fixtures: M2-T1c                      ok (memoized)       0.0        -        -
review fixtures: M2-T1d                      ok                  0.2   1649.5      0.1
review fixtures: M2-T1e                      ok                  0.3   1650.0      0.1
review fixtures: M2-T2a                      ok (memoized)       0.0        -        -
review fixtures: M2-T2b                      ok (memoized)       0.0        -        -
review fixtures: M2-T3a                      ok (memoized)       0.0        -        -
review fixtures: M2-T3b                      ok (memoized)       0.0        -        -
review fixtures: M2-T6a                      ok                 28.1   1513.9     17.3     1.14     15.1       50/15ms
review fixtures: M3-D2spike                  ok                 32.8   1570.4     23.4     1.12     20.8       46/13ms
review fixtures: M3-R2                       ok (memoized)       0.0        -        -
review fixtures: M3-S1                       ok                 16.8   1485.5     11.2     1.14      9.8        21/8ms
review fixtures: M3-T11                      ok (memoized)       0.0        -        -
review fixtures: M3-T12                      ok                 43.7   1115.3     11.5     1.12     10.2       60/19ms
review fixtures: M3-T13a                     ok (memoized)       0.0        -        -
review fixtures: M3-T16b                     ok (memoized)       0.0        -        -
review fixtures: M3-T18                      ok                  0.2   1412.6      0.2     none      0.2         0/0ms
review fixtures: M3-T1a                      ok                  0.2   1040.6      0.1
review fixtures: M3-T1c                      ok                 12.9   1060.5     14.1     1.12     12.5        25/8ms
review fixtures: M3-T3a                      ok                  0.2   1041.1      0.1
review fixtures: M3-T3b                      ok                 54.8   1115.5     36.9     1.12     33.0       91/31ms
review fixtures: M3-T3c                      ok                 30.0   1435.2     24.1
review fixtures: M3-T4a                      ok (memoized)       0.0        -        -
review fixtures: M3-T6                       ok                 38.1   1601.7     23.5     1.10     21.3       66/19ms
review fixtures: M4-F2                       ok                  0.4   1413.2      0.3
review fixtures: M4-F4                       ok                 13.4   1426.7     10.4
review fixtures: M4                          ok                  0.2   1427.2      0.1
review fixtures: M4-T15a                     ok                  0.1   1427.4      0.1
review fixtures: M4-T15b                     ok                  0.1   1427.7      0.1
review fixtures: M4-T16b                     ok                  0.2   1428.1      0.1
review fixtures: M4-T16c                     ok (memoized)       0.0        -        -
review fixtures: M4-T16d                     ok (memoized)       0.0        -        -
review fixtures: M4-T1a                      ok                  0.1   1428.3      0.1
review fixtures: M4-T1c                      ok                  0.1   1428.6      0.1
review fixtures: M4-T1d                      ok                  0.1   1428.8      0.1
review fixtures: M4-T1e                      ok                  5.9   1444.6      4.5     none      4.5        11/5ms
review fixtures: M4-T2a                      ok                  0.6   1429.6      0.5
review fixtures: M4-T2b                      ok                  0.2   1430.0      0.1
review fixtures: M4-T3a                      ok                 23.5   1537.5     13.6     1.11     12.2        30/9ms
review fixtures: M4-T3b                      ok                  4.5   1439.8      3.3     none      3.3         1/0ms
review fixtures: M4-T4a                      ok (memoized)       0.0        -        -
review fixtures: M4-T4b                      ok (memoized)       0.0        -        -
review fixtures: M4-T6                       ok                  0.2   1430.5      0.1
review fixtures: M4-T8e                      ok                  0.2   1430.9      0.1
review fixtures: M5-deeprow-f1               ok (memoized)       0.0        -        -
review fixtures: M5-diffmemo                 ok (memoized)       0.0        -        -
review fixtures: M5-F3a                      ok                 23.3   1480.9     14.1     1.14     12.3        28/8ms
review fixtures: M5-F3b-f1                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b-f2                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b-f3                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b                      ok (memoized)       0.0        -        -
review fixtures: M5-F4                       ok                  1.9   1441.9      1.3
review fixtures: M5-t0warm                   ok                  7.0   1047.3      1.4     none      1.4        16/5ms
review fixtures: M5-T10a                     ok (memoized)       0.0        -        -
review fixtures: M5-T10b-port                ok (memoized)       0.0        -        -
review fixtures: M5-T1a                      ok (memoized)       0.0        -        -
review fixtures: M5-T1b                      ok (memoized)       0.0        -        -
review fixtures: M5-T1c                      ok (memoized)       0.0        -        -
review fixtures: M5-T1d-d3                   ok                 13.0   1468.6      9.5     none      9.5        16/5ms
review fixtures: M5-T1d                      ok (memoized)       0.0        -        -
review fixtures: M5-T1-f1                    ok (memoized)       0.0        -        -
review fixtures: M5-T1-f2                    ok                  0.2   1431.4      0.1
review fixtures: M5-T2a                      ok                  0.1   1431.6      0.1
review fixtures: M5-T2b                      ok                 10.6   1455.4      5.9     1.08      5.4         9/3ms
review fixtures: M5-T2c                      ok (memoized)       0.0        -        -
review fixtures: M5-T2d                      ok                  0.1   1431.8      0.1
review fixtures: M5-T2-f1                    ok (memoized)       0.0        -        -
review fixtures: M5-T7b                      ok                  0.0   1432.1      0.0     none      0.0         0/0ms
review fixtures: M5-T8-f1                    ok                  2.6   1435.5      2.1     none      2.1         2/0ms
review fixtures: M6-F1b                      ok (memoized)       0.0        -        -
review fixtures: M6-F1                       ok (memoized)       0.0        -        -
review fixtures: M6-F2                       ok (memoized)       0.0        -        -
review fixtures: M6-F4                       ok (memoized)       0.0        -        -
review fixtures: M6-F5                       ok (memoized)       0.0        -        -
review fixtures: M6-F6b                      ok (memoized)       0.0        -        -
review fixtures: M6-F6                       ok (memoized)       0.0        -        -
review fixtures: M6-F7                       ok (memoized)       0.0        -        -
review fixtures: M6-flake2-f1                ok (memoized)       0.0        -        -
review fixtures: M6-flake3-f1                ok (memoized)       0.0        -        -
review fixtures: M6-flake5                   ok (memoized)       0.0        -        -
review fixtures: M6-flake6                   ok (memoized)       0.0        -        -
review fixtures: M6-flake7                   ok (memoized)       0.0        -        -
review fixtures: M6-flake8                   ok                 34.6   1071.4     19.8     1.12     17.6       74/26ms
review fixtures: M6-flake-f1                 ok (memoized)       0.0        -        -
review fixtures: M6-G3                       ok (memoized)       0.0        -        -
review fixtures: M6-G4-r                     ok (memoized)       0.0        -        -
review fixtures: M6-G4                       ok (memoized)       0.0        -        -
review fixtures: M6-G5                       ok (memoized)       0.0        -        -
review fixtures: M6-G7                       ok (memoized)       0.0        -        -
review fixtures: M6-P1-f1-mw                 ok (memoized)       0.0        -        -
review fixtures: M6-P1-f1-p7                 ok (memoized)       0.0        -        -
review fixtures: M6-P1-f1                    ok (memoized)       0.0        -        -
review fixtures: M6-r12-f1                   ok (memoized)       0.0        -        -
review fixtures: M6-S1-f2                    ok (memoized)       0.0        -        -
review fixtures: M6-S1-f3                    ok (memoized)       0.0        -        -
review fixtures: M6-S1-f4                    ok                 46.7   1088.1     13.3     1.12     11.8       85/31ms
review fixtures: M6-T1a                      ok                  0.2   1432.5      0.1
review fixtures: M6-T1b                      ok (memoized)       0.0        -        -
review fixtures: M6-T1c                      ok (memoized)       0.0        -        -
review fixtures: M6-T1d                      ok (memoized)       0.0        -        -
review fixtures: M6-T1e                      ok (memoized)       0.0        -        -
review fixtures: M6-T2a                      ok                 52.1   1649.1     26.9     1.09     24.6       90/30ms
review fixtures: M6-T2b                      ok (memoized)       0.0        -        -
review fixtures: M6-T2c                      ok (memoized)       0.0        -        -
review fixtures: M6-T2d-f1                   ok (memoized)       0.0        -        -
review fixtures: M6-T2d                      ok (memoized)       0.0        -        -
review fixtures: M6-T2f                      ok (memoized)       0.0        -        -
review fixtures: M6-T2g                      ok (memoized)       0.0        -        -
review fixtures: M6-T2h                      ok (memoized)       0.0        -        -
review fixtures: M6-T3a                      ok                 21.5   1533.1     15.1     1.11     13.5        30/9ms
review fixtures: M6-T3b                      ok (memoized)       0.0        -        -
review fixtures: M6-T4a                      ok (memoized)       0.0        -        -
review fixtures: M6-T4b-f1                   ok (memoized)       0.0        -        -
review fixtures: M6-T4b                      ok (memoized)       0.0        -        -
review fixtures: M6-T4c                      ok (memoized)       0.0        -        -
review fixtures: M6-T4e                      ok (memoized)       0.0        -        -
review fixtures: M6-T5                       ok (memoized)       0.0        -        -
review fixtures: M6-T6-act                   ok (memoized)       0.0        -        -
review fixtures: M6-T6                       ok (memoized)       0.0        -        -
review fixtures: M7-T1b                      ok (memoized)       0.0        -        -
review fixtures: M7-T8                       ok (memoized)       0.0        -        -
review fixtures: M8-F1                       ok                  0.0   1432.8      0.0     none      0.0         0/0ms
review fixtures: M8-T1b                      ok                 12.5   1457.5      6.3     1.08      5.8        11/4ms
build of generated code                      ok                950.5   1650.0   2222.1
keys: the proof's reading of the reports     ok (memoized)       0.0        -        -
conformance --profile quick                  ok                  4.6   1650.0      3.9
determinism check (extract, lean twice, cmp) ok                 42.9   1645.2     20.6
near-miss quick (11 programs, all compilers) ok                  1.0   1412.1      0.9
diff --profile quick, fixtures + generated   ok                 26.5    699.3     92.3
evidence --all                               ok                 20.8    672.6     75.3
coverage rule (achates coverage)             ok                  1.1   1794.4      0.9
licenses of the public fixtures (achates licenses check) ok                  3.3   1794.4      2.3
review fixtures: M1-T4b                      ok                 13.6    648.7     15.8     none     15.8         0/0ms
review fixtures: M3-T2                       ok                  4.0    649.2      4.2     none      4.2         0/0ms
review fixtures: M5-cpubudget                ok (memoized)       0.0        -        -
review fixtures: M5-T10b                     ok (memoized)       0.0        -        -
gradle daemons                               accounting            -        -   1059.6
the gate's own shell                         accounting            -        -    175.7
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.5  cpu   0.8  factor 1.00
  at    149.9  took   1.4  cpu   0.9  factor 1.09
  at    171.4  took   2.6  cpu   0.9  factor 1.13
  at    194.1  took   1.7  cpu   0.9  factor 1.11
  at    215.9  took   1.9  cpu   0.9  factor 1.10
  at    237.8  took   1.6  cpu   0.9  factor 1.12
  at    259.4  took   1.7  cpu   0.9  factor 1.12
  at    281.2  took   1.8  cpu   0.9  factor 1.11
  at    303.0  took   1.9  cpu   0.9  factor 1.14
  at    325.0  took   1.9  cpu   0.9  factor 1.14
  at    347.0  took   1.3  cpu   0.9  factor 1.08
  at    368.4  took   1.1  cpu   0.9  factor 1.08
  at    389.6  took   1.0  cpu   0.8  factor 1.05
  at    410.7  took   1.4  cpu   0.9  factor 1.14
  at    432.1  took   1.0  cpu   0.9  factor 1.12
  at    453.2  took   1.1  cpu   0.9  factor 1.10
  at    474.3  took   1.1  cpu   0.9  factor 1.08
  at    495.4  took   1.2  cpu   0.9  factor 1.12
  at    516.6  took   1.2  cpu   0.9  factor 1.13
  at    537.9  took   1.3  cpu   0.9  factor 1.11
  at    559.2  took   1.0  cpu   0.9  factor 1.08
  at    580.2  took   1.1  cpu   0.9  factor 1.10
  at    601.4  took   1.0  cpu   0.9  factor 1.06
  at    622.4  took   1.7  cpu   0.9  factor 1.14
  at    644.2  took  20.3  cpu   0.9  factor 1.11
  at    684.6  took   1.3  cpu   0.9  factor 1.14
  at    705.9  took   1.5  cpu   0.9  factor 1.12
  at    727.4  took   2.0  cpu   0.9  factor 1.13
  at    749.5  took   1.9  cpu   0.9  factor 1.12
  at    771.5  took   0.9  cpu   0.9  factor 1.12
  at    792.5  took   0.9  cpu   0.9  factor 1.10
  at    813.4  took   1.0  cpu   0.9  factor 1.10
  at    834.5  took   1.0  cpu   0.9  factor 1.10
  at    855.5  took   0.7  cpu   0.9  factor 1.08
  at    876.3  took   0.8  cpu   0.9  factor 1.10
  at    897.2  took   0.9  cpu   0.9  factor 1.13
  at    918.1  took   0.8  cpu   0.9  factor 1.09
  at    939.0  took   0.8  cpu   0.9  factor 1.10
  at    959.9  took   0.9  cpu   0.9  factor 1.12
  at    980.8  took   0.9  cpu   0.9  factor 1.11
  at   1001.7  took   0.8  cpu   0.9  factor 1.08
  at   1022.6  took   0.8  cpu   0.9  factor 1.12
  at   1043.5  took   1.1  cpu   0.9  factor 1.13
  at   1064.6  took   2.6  cpu   0.8  factor 1.00
  at   1087.3  took   1.7  cpu   0.9  factor 1.08
  at   1109.0  took   1.1  cpu   0.8  factor 1.04
  at   1130.2  took   1.2  cpu   0.9  factor 1.09
  at   1166.5  took   0.6  cpu   0.8  factor 1.04
total FAILED, over budget wall=1166.5 budget=600 limit=1800.0 C=4131.9 f=1.00 judged=4131.9 Q=4/1 S=2400.0 (wall over the budget)
```

Raw evidence stays under `build/` and is not committed. Reproduce with the
commands above (and the same lane); samples of `/proc/loadavg` are in
`build/m8-t5c-resume-load.log`.

| File under `build/` | Bytes | SHA-256 |
|---|---:|---|
| `m8-t5c-resume-gate.log` | 1506247 | `08072f45248c05a9d520ab53f525837eb10edb6944590a3dc43a2286d89cbbeb` |
| `m8-t5c-resume-acceptance.log` | 32929 | `578e004fa10d76247738885f4d8bb26995b5520d585b2025fe8f681fd851f27e` |
| `m8-t5c-resume-proofs.log` | 35401 | `1f045d112bc5c41d61445720f916926d5965cf793f60af49666e88b61f7a150e` |
| `m8-t5c-resume-statements.log` | 96 | `4fbe061560ad7af33ed90d32c7213979f69d3962097345b70454b8f6a8dec4fa` |
| `m8-t5c-resume-load.log` | 1122 | `32ac85a88b5c2fb557048aea32edcedea2b5bed5b7529fb6397691013815e718` |

Final explicit `make t0 > build/m8-t5c-resume-t0.log 2>&1`: exit 0,
`total ok wall=5.6 budget=60 limit=180.0 C=6.8 f=1.00 judged=6.8 Q=4/1 S=240.0`.
The commit uses the normal pre-commit hook, which runs `make t0` again;
no hook is bypassed.

Raw t0 log: `build/m8-t5c-resume-t0.log`, 2187 bytes,
SHA-256 `a0a0e8582d0d729b57301ed70512306dd4ecaeb687c361c6092c81d00fc95925`.
