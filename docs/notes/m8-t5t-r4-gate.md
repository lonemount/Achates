# M8-T5t round 4: gate and evidence

One foreground run, lane T, cores 0,2,4,6, `cpu.max = 400000 100000`.
No budget, share, wall limit, probe setting or input count changed.

Command:
`LC_ALL=en_US.UTF-8 LANG=en_US.UTF-8 make gate > build/m8-t5t-r4-gate.log 2>&1`.
Started 2026-10-27T23:51:39Z; initial load `1.00 1.03 0.57 1/1163 13861`.
Finished 2026-10-28T00:02:03Z; final load `3.70 5.96 4.07 1/1193 362787`.
Exit 0. All 178 step rows ok: 84 ran, 94 memoized; 152 review sets ok.
The M8-T5t set ran all 76 cases and source pins unchanged.
Gradle reports `44 Test tasks: 42 executed, 2 no-source`.
No cap exceeded, limit stop, stall diagnostic or M6-flake3 occurrence.
Wall 622.7 s; judged CPU 2061.1 s of the 2400 s share, factor 1.00.
The wall time exceeds 600 s, but the CPU share is within budget: `total ok`.

```text
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
lake preflight (scripts/lake.sh --check)     ok                  0.0   1799.4      0.0
lake callers (scripts/lake.sh --census)      ok                  0.1   1799.4      0.1
content hash of the checkout                 ok                  0.8        -        -
install the achates command                  ok                  0.5   1798.0      0.6
achates fixtures lint                        ok                  0.3   1797.4      0.5
achates fixtures build                       ok                  1.1   1797.0      2.1
achates fixtures list                        ok                  0.7   1795.9      0.7
no forbidden keyword in AchatesExec, AchatesProof, ProofRegression ok                  0.1   1795.1      0.0
mutation runner self-test                    ok                 47.2   1794.9     53.2
deep verdict judge self-test                 ok                  1.1   1747.7      1.3
make check-promise                           ok                  0.0   1746.5      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1   1798.4      0.0
gradle build                                 ok                566.7   1797.4      3.0
golden IR and Lean of the fixtures           ok                  2.5   1376.4      2.6
JDK/Kotlin model closure (49 roots)          ok                  3.2   1369.2      2.2
make check-roles                             ok                  0.3   1394.5      0.1
proofs                                       ok (memoized)       0.0        -        -
review fixtures: C1-codecache-f1             ok (memoized)       0.0        -        -
review fixtures: C1-N1                       ok (memoized)       0.0        -        -
review fixtures: C1-S2-f2                    ok (memoized)       0.0        -        -
review fixtures: C1-S4-f1                    ok (memoized)       0.0        -        -
review fixtures: C1-S4                       ok (memoized)       0.0        -        -
review fixtures: C1-S5-f1                    ok                 23.1   1466.9     19.6     1.08     18.2       31/25ms
review fixtures: M0-T3b                      ok (memoized)       0.0        -        -
review fixtures: M0-T4                       ok (memoized)       0.0        -        -
review fixtures: M0-T5                       ok (memoized)       0.0        -        -
review fixtures: M0-T6                       ok (memoized)       0.0        -        -
review fixtures: M1-S1                       ok                 32.7   1523.5     14.7     1.14     12.8      101/84ms
review fixtures: M1-S2                       ok (memoized)       0.0        -        -
review fixtures: M1-T1a                      ok (memoized)       0.0        -        -
review fixtures: M1-T1d                      ok                  0.2   1573.7      0.1
review fixtures: M1-T2                       ok (memoized)       0.0        -        -
review fixtures: M1-T3                       ok (memoized)       0.0        -        -
review fixtures: M1-T6                       ok                 16.3   1230.3     18.3     1.01     18.0         4/3ms
review fixtures: M2-S1                       ok                 15.5   1414.6     18.7
review fixtures: M2-T1a                      ok                  0.1   1230.4      0.1
review fixtures: M2-T1c                      ok (memoized)       0.0        -        -
review fixtures: M2-T1d                      ok                  0.1   1640.1      0.1
review fixtures: M2-T1e                      ok                  0.4   1644.7      0.1
review fixtures: M2-T2a                      ok (memoized)       0.0        -        -
review fixtures: M2-T2b                      ok (memoized)       0.0        -        -
review fixtures: M2-T3a                      ok (memoized)       0.0        -        -
review fixtures: M2-T3b                      ok (memoized)       0.0        -        -
review fixtures: M2-T6a                      ok                 15.4   1427.3     16.8     1.08     15.5        13/9ms
review fixtures: M3-D2spike                  ok                 37.5   1490.5     24.3     1.10     22.0       82/64ms
review fixtures: M3-R2                       ok (memoized)       0.0        -        -
review fixtures: M3-S1                       ok                  9.0   1386.9     10.8     1.08      9.9         3/2ms
review fixtures: M3-T11                      ok                 11.7   1381.5      8.4     none      8.4        12/9ms
review fixtures: M3-T12                      ok                 38.7   1230.3     11.0     1.01     10.8       24/16ms
review fixtures: M3-T13a                     ok                 70.3   1644.2     32.2     1.09     29.5      118/99ms
review fixtures: M3-T16b                     ok (memoized)       0.0        -        -
review fixtures: M3-T18                      ok                  0.2   1361.1      0.1     none      0.1         0/0ms
review fixtures: M3-T1a                      ok                  0.2   1192.1      0.1
review fixtures: M3-T1c                      ok                  7.6   1196.5     13.8     1.09     12.6         5/2ms
review fixtures: M3-T3a                      ok                  0.1   1192.3      0.1
review fixtures: M3-T3b                      ok                 33.7   1230.3     35.6     1.01     35.0       19/14ms
review fixtures: M3-T3c                      ok                 54.1   1535.8     26.2
review fixtures: M3-T4a                      ok (memoized)       0.0        -        -
review fixtures: M3-T6                       ok                 49.6   1573.2     24.1     1.12     21.4     142/114ms
review fixtures: M4-F2                       ok                  0.4   1361.4      0.3
review fixtures: M4-F4                       ok                 11.8   1398.9     10.3
review fixtures: M4                          ok                  0.3   1361.6      0.1
review fixtures: M4-T15a                     ok                  4.6   1369.4      3.6
review fixtures: M4-T15b                     ok                  0.1   1361.6      0.1
review fixtures: M4-T16b                     ok                  0.2   1362.0      0.1
review fixtures: M4-T16c                     ok (memoized)       0.0        -        -
review fixtures: M4-T16d                     ok (memoized)       0.0        -        -
review fixtures: M4-T1a                      ok                  0.3   1362.1      0.1
review fixtures: M4-T1c                      ok                  0.1   1362.3      0.1
review fixtures: M4-T1d                      ok                  0.2   1362.7      0.1
review fixtures: M4-T1e                      ok (memoized)       0.0        -        -
review fixtures: M4-T2a                      ok                  0.7   1363.0      0.5
review fixtures: M4-T2b                      ok                  0.2   1363.0      0.1
review fixtures: M4-T3a                      ok                 17.0   1411.7     13.4     1.06     12.5       26/18ms
review fixtures: M4-T3b                      ok                  5.3   1373.7      3.3     none      3.3         4/2ms
review fixtures: M4-T4a                      ok (memoized)       0.0        -        -
review fixtures: M4-T4b                      ok                 36.8   1481.4     23.8     1.08     22.0       66/48ms
review fixtures: M4-T6                       ok                  0.2   1363.2      0.1
review fixtures: M4-T8e                      ok                  0.3   1363.4      0.1
review fixtures: M5-deeprow-f1               ok (memoized)       0.0        -        -
review fixtures: M5-diffmemo                 ok (memoized)       0.0        -        -
review fixtures: M5-F3a                      ok                 16.0   1410.5     13.4     1.06     12.5       23/16ms
review fixtures: M5-F3b-f1                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b-f2                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b-f3                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b                      ok (memoized)       0.0        -        -
review fixtures: M5-F4                       ok                  1.7   1365.5      1.3
review fixtures: M5-t0warm                   ok                  5.1   1196.4      1.4     1.09      1.2         5/2ms
review fixtures: M5-T10a                     ok (memoized)       0.0        -        -
review fixtures: M5-T10b-port                ok (memoized)       0.0        -        -
review fixtures: M5-T1a                      ok (memoized)       0.0        -        -
review fixtures: M5-T1b                      ok (memoized)       0.0        -        -
review fixtures: M5-T1c                      ok (memoized)       0.0        -        -
review fixtures: M5-T1d-d3                   ok                  9.8   1394.1      9.2     1.08      8.5         9/5ms
review fixtures: M5-T1d                      ok (memoized)       0.0        -        -
review fixtures: M5-T1-f1                    ok (memoized)       0.0        -        -
review fixtures: M5-T1-f2                    ok                  0.1   1363.5      0.1
review fixtures: M5-T2a                      ok                  0.1   1363.7      0.1
review fixtures: M5-T2b                      ok (memoized)       0.0        -        -
review fixtures: M5-T2c                      ok (memoized)       0.0        -        -
review fixtures: M5-T2d                      ok                  0.1   1363.7      0.1
review fixtures: M5-T2-f1                    ok (memoized)       0.0        -        -
review fixtures: M5-T7b                      ok                  0.0   1364.0      0.0     none      0.0         0/0ms
review fixtures: M5-T8-f1                    ok                  2.6   1368.3      2.1     none      2.1         3/1ms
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
review fixtures: M6-flake8                   ok                 21.4   1213.9     19.2     1.09     17.6       20/13ms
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
review fixtures: M6-S1-f4                    ok                 33.5   1230.1     13.1     1.01     12.8       19/14ms
review fixtures: M6-T1a                      ok                  0.2   1364.4      0.1
review fixtures: M6-T1b                      ok (memoized)       0.0        -        -
review fixtures: M6-T1c                      ok (memoized)       0.0        -        -
review fixtures: M6-T1d                      ok (memoized)       0.0        -        -
review fixtures: M6-T1e                      ok (memoized)       0.0        -        -
review fixtures: M6-T2a                      ok                 53.9   1589.9     26.8     1.11     24.2     157/136ms
review fixtures: M6-T2b                      ok (memoized)       0.0        -        -
review fixtures: M6-T2c                      ok (memoized)       0.0        -        -
review fixtures: M6-T2d-f1                   ok (memoized)       0.0        -        -
review fixtures: M6-T2d                      ok (memoized)       0.0        -        -
review fixtures: M6-T2f                      ok (memoized)       0.0        -        -
review fixtures: M6-T2g                      ok                 12.7   1394.3     10.6     1.08      9.7        10/6ms
review fixtures: M6-T2h                      ok (memoized)       0.0        -        -
review fixtures: M6-T3a                      ok                 15.1   1425.8     14.9     1.08     13.8        13/8ms
review fixtures: M6-T3b                      ok (memoized)       0.0        -        -
review fixtures: M6-T4a                      ok (memoized)       0.0        -        -
review fixtures: M6-T4b-f1                   ok (memoized)       0.0        -        -
review fixtures: M6-T4b                      ok (memoized)       0.0        -        -
review fixtures: M6-T4c                      ok                 16.1   1431.0     13.6     1.08     12.6        13/9ms
review fixtures: M6-T4e                      ok                 17.5   1443.6     16.2     1.08     15.0       14/10ms
review fixtures: M6-T5                       ok (memoized)       0.0        -        -
review fixtures: M6-T6-act                   ok                 16.9   1444.4     17.2     none     17.2        12/9ms
review fixtures: M6-T6                       ok                 49.8   1639.8     28.4     1.09     26.0       71/51ms
review fixtures: M7-T1b                      ok (memoized)       0.0        -        -
review fixtures: M7-T8                       ok (memoized)       0.0        -        -
review fixtures: M8-F1                       ok                  0.0   1364.6      0.0     none      0.0         0/0ms
review fixtures: M8-T1b                      ok                  8.3   1377.6      6.5     none      6.5        10/8ms
review fixtures: M8-T5e                      ok                  7.8   1384.2      6.0     1.08      5.5         5/3ms
review fixtures: M8-T5i                      ok (memoized)       0.0        -        -
review fixtures: M8-T5j                      ok (memoized)       0.0        -        -
review fixtures: M8-T5l                      ok (memoized)       0.0        -        -
review fixtures: M8-T5n                      ok (memoized)       0.0        -        -
review fixtures: M8-T5q                      ok (memoized)       0.0        -        -
review fixtures: M8-T5t                      ok                  4.6   1365.7      1.8     1.04      1.7         3/2ms
build of generated code                      ok                 56.3   1644.7     45.8
keys: the proof's reading of the reports     ok (memoized)       0.0        -        -
conformance --profile quick                  ok                  4.4   1644.6      3.9
determinism check (extract, lean twice, cmp) ok                 21.6   1452.8     19.7
near-miss quick (11 programs, all compilers) ok                  0.8   1360.9      0.7
diff --profile quick, fixtures + generated   ok                 70.6   1588.2    103.4
evidence --all                               ok                 50.5   1517.5     83.6
coverage rule (achates coverage)             ok                  1.9   1795.1      0.9
licenses of the public fixtures (achates licenses check) ok                  5.1   1795.1      2.3
review fixtures: M1-T4b                      ok (memoized)       0.0        -        -
review fixtures: M3-T2                       ok (memoized)       0.0        -        -
review fixtures: M5-cpubudget                ok (memoized)       0.0        -        -
review fixtures: M5-T10b                     ok (memoized)       0.0        -        -
gradle daemons                               accounting            -        -     13.7
the gate's own shell                         accounting            -        -   1183.6
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.5  cpu   0.8  factor 1.00
  at    155.2  took   1.2  cpu   0.9  factor 1.09
  at    176.5  took   1.9  cpu   0.9  factor 1.10
  at    198.4  took   1.5  cpu   0.9  factor 1.09
  at    219.9  took   1.7  cpu   0.9  factor 1.11
  at    241.7  took   1.8  cpu   0.9  factor 1.12
  at    263.5  took   2.2  cpu   0.9  factor 1.13
  at    285.8  took   2.2  cpu   0.9  factor 1.15
  at    308.0  took   2.2  cpu   0.9  factor 1.14
  at    330.3  took   1.7  cpu   0.9  factor 1.10
  at    352.0  took   1.0  cpu   0.9  factor 1.08
  at    373.1  took   1.0  cpu   0.9  factor 1.08
  at    394.1  took   1.1  cpu   0.9  factor 1.06
  at    415.2  took   1.1  cpu   0.9  factor 1.08
  at    436.5  took   1.3  cpu   0.8  factor 1.04
  at    458.1  took   0.6  cpu   0.8  factor 1.01
  at    478.8  took   0.6  cpu   0.8  factor 1.01
  at    499.4  took   0.6  cpu   0.8  factor 1.01
  at    520.0  took   0.6  cpu   0.8  factor 1.00
  at    540.6  took   0.5  cpu   0.8  factor 1.00
  at    561.2  took   0.5  cpu   0.8  factor 1.02
  at    581.8  took   1.3  cpu   0.8  factor 1.01
  at    603.1  took   1.0  cpu   0.9  factor 1.09
total ok wall=622.7 budget=600 limit=1800.0 C=2061.1 f=1.00 judged=2061.1 Q=4/1 S=2400.0 (wall over the budget)
```

## Raw evidence (not committed)

The note `docs/notes/m8-t5t-r4.md` gives the commands and pure encoder probe.
The baseline and current reviewer runs both execute the full unchanged set.
These files remain under `build/`; the table above is the gate's summary.

| File under `build/` | Bytes | SHA-256 |
|---|---:|---|
| `m8-t5t-r4-baseline.log` | 1767 | `375e4b2198f541e5bb682eae47e30ad4cfae0915698fea102626f6ea1d0b8348` |
| `m8-t5t-r4-baseline.time` | 32 | `096d86ba112a38fa40a1614123df142b5cc6a65bf297b6a3ae0a3fecc968b272` |
| `m8-t5t-r4-review.log` | 457 | `58061ea435a679b89337ed06781ebcf7b751275a23cc97aeab9271484c41e8b2` |
| `m8-t5t-r4-review.time` | 32 | `55beae26042c3bd977f02ad79e8146a2664327b188c15accb19e1451d03bac63` |
| `m8-t5t-r4-reads.log` | 523 | `0e2a40898fb56bc7eb269df2165c8b5f2ca6ee66c69964192bdf12710936477e` |
| `m8-t5t-r4-reads.time` | 32 | `3dc8c18dd80844edc9f214e5660a580055fa0fa82d56e32d9a6a9f6339a8c067` |
| `m8-t5t-r4-real-lake.log` | 3399 | `815bfd3d15be761d4eb914db5d16cd047b290553894f3a93ff53867587d32a0a` |
| `m8-t5t-r4-real-lake.time` | 32 | `60f9b0f62c88a4acfc253450e9e56ba0f769dd8f9116bf687c47fee2005c3f4f` |
| `m8-t5t-r4-root.log` | 0 | `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855` |
| `m8-t5t-r4-root.time` | 33 | `5738c3c5d8d4f3cdcc4b02c0f017b6bc956e5a6bca35180cffdcb5affc8da87a` |
| `m8-t5t-r4-strings.toml` | 148 | `32ac6f2bbf1c97b9955a5eaee25c80726eed851eb40d936f2460c5091127b28d` |
| `m8-t5t-r4-gate.log` | 1563592 | `4966ceddc341e5781c7f6b07e8a7dbb203d945d44a265ba3b50d0f2e87b2306d` |
| `m8-t5t-r4-gate.meta` | 140 | `9f20903c24f93d66d3c45c5ba089775d20ac9b2acfca5b6068710d3899b61abc` |
| `m8-t5t-r4-gate.exit` | 2 | `9a271f2a916b0b6ee6cecb2426f0b3206ef074578be55d9bc94f6f3fe3ab86aa` |
| `m8-t5t-r4-t0.log` | 2512 | `23aa6d390e577036d7f387e97dc9fe3bcd195962a57750c856feeb2b9876db4a` |
| `m8-t5t-r4-t0.exit` | 2 | `9a271f2a916b0b6ee6cecb2426f0b3206ef074578be55d9bc94f6f3fe3ab86aa` |

Final explicit `make t0`: exit 0, wall 49.5 s, judged CPU 70.9 s
of the 240 s share. No M6-flake3 occurrence.

T1/T2 hand-off: the operator/triage can copy this result to `docs/runs/M8.md`,
which is outside builder-trusted's allowlist.
