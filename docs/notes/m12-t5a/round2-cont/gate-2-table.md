# Second gate — fb18cfebf

```text
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
lake preflight (scripts/lake.sh --check)     ok                  0.0   1799.4      0.0
lake callers (scripts/lake.sh --census)      ok                  0.7   1799.4      1.0
content hash of the checkout                 ok                  0.9        -        -
install the achates command                  ok                  0.1   1797.1      0.2
achates fixtures lint                        ok                  0.3   1796.9      0.5
achates fixtures build                       ok                  2.2   1796.5      2.2
achates fixtures list                        ok                  0.9   1794.3      0.7
no forbidden keyword in AchatesExec, AchatesProof, ProofRegression ok                  0.1   1793.4      0.1
mutation runner self-test                    ok                 49.7   1793.1     51.8
deep verdict judge self-test                 ok                  1.4   1743.4      1.3
make check-promise                           ok                  0.0   1741.9      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1   1797.6      0.0
proofs                                       FAILED (2)         26.2   1395.0     17.1
gradle build                                 cancelled             -        -        -
review fixtures: M0-T6                       ok                 15.2   1410.4     11.3     none     11.3       18/16ms
review fixtures: M1-T1d                      ok                  0.1   1410.7      0.1
review fixtures: M2-T1d                      ok                  0.3   1499.2      0.1
review fixtures: M2-T1e                      ok                  0.3   1519.5      0.1
review fixtures: M2-T3b                      ok                 32.8   1552.4     25.4     1.11     22.8       47/32ms
review fixtures: M3-T13a                     ok                 84.0   1588.5     40.6     1.11     36.4      100/67ms
review fixtures: M3-T4a                      ok                 53.2   1498.7     36.6     1.11     32.8       71/60ms
review fixtures: M4-T2b                      cancelled             -        -        -
review fixtures: M4-T4b                      ok                 34.5   1445.3     24.8     1.11     22.4       28/25ms
review fixtures: M6-T4b                      ok                 45.1   1466.6     40.6     1.12     36.1       40/32ms
review fixtures: M8-T5n                      ok                 52.2   1519.0     31.6     1.10     28.5       73/59ms
build of generated code                      cancelled             -        -        -
conformance --profile quick                  ok                  5.1   1504.4      3.9
determinism check (extract, lean twice, cmp) ok                 35.9   1588.5     21.2
coverage rule (achates coverage)             ok                  1.9   1793.4      0.9
licenses of the public fixtures (achates licenses check) ok                  5.1   1793.4      2.3
gradle daemons                               accounting            -        -      0.0
the gate's own shell                         accounting            -        -   1382.1
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.5  cpu   0.8  factor 1.00
  at    211.4  took   1.6  cpu   0.9  factor 1.11
  at    233.0  took   1.7  cpu   0.9  factor 1.13
  at    254.7  took   1.8  cpu   0.9  factor 1.11
  at    276.6  took   1.6  cpu   0.9  factor 1.11
  at    298.3  took   1.8  cpu   0.9  factor 1.10
  at    320.1  took   1.5  cpu   0.9  factor 1.11
  at    341.7  took   1.6  cpu   0.9  factor 1.14
  at    363.4  took   1.3  cpu   0.9  factor 1.12
  at    384.8  took   1.4  cpu   0.9  factor 1.11
  at    406.2  took   1.3  cpu   0.9  factor 1.09
  at    427.6  took   1.4  cpu   0.9  factor 1.10
total FAILED wall=436.3 budget=600 limit=1800.0 C=1697.7 f=1.00 judged=1697.7 Q=4/1 S=2400.0
```
