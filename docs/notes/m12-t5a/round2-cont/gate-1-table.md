# First gate — 52a902fe9

```text
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
lake preflight (scripts/lake.sh --check)     ok                  0.0   1799.4      0.0
lake callers (scripts/lake.sh --census)      ok                  0.7   1799.4      1.0
content hash of the checkout                 ok                  0.9        -        -
install the achates command                  ok                  0.1   1797.1      0.2
achates fixtures lint                        ok                  0.3   1796.9      0.5
achates fixtures build                       ok                  1.1   1796.5      2.2
achates fixtures list                        ok                  0.6   1795.3      0.7
no forbidden keyword in AchatesExec, AchatesProof, ProofRegression ok                  0.1   1794.6      0.1
mutation runner self-test                    ok                 48.4   1794.4     52.8
deep verdict judge self-test                 ok                  1.2   1746.0      1.2
make check-promise                           ok                  0.0   1744.7      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1   1797.6      0.0
review fixtures: M8-T5n                      FAILED (1)         55.4   1476.7     31.8
gradle build                                 cancelled             -        -        -
review fixtures: M2-T1d                      ok                  0.1   1447.9      0.1
review fixtures: M2-T1e                      ok                  0.3   1477.2      0.1
review fixtures: M2-T3b                      ok                 31.6   1483.4     25.4     1.12     22.6       64/59ms
review fixtures: M3-T13a                     ok                109.3   1586.6     41.1     1.10     37.3      145/99ms
review fixtures: M3-T4a                      cancelled             -        -        -
build of generated code                      cancelled             -        -        -
conformance --profile quick                  ok                  3.5   1451.6      4.0
determinism check (extract, lean twice, cmp) ok                103.0   1586.6    118.1
coverage rule (achates coverage)             ok                  1.7   1794.7      0.9
licenses of the public fixtures (achates licenses check) ok                  5.2   1794.7      2.3
gradle daemons                               accounting            -        -      0.0
the gate's own shell                         accounting            -        -   1176.3
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.5  cpu   0.8  factor 1.00
  at    213.3  took   1.4  cpu   0.9  factor 1.10
  at    234.8  took   1.5  cpu   0.9  factor 1.11
  at    256.3  took   2.6  cpu   0.9  factor 1.16
  at    279.0  took   2.9  cpu   1.0  factor 1.19
  at    302.0  took   5.1  cpu   0.9  factor 1.14
  at    327.2  took   2.1  cpu   0.9  factor 1.12
  at    349.4  took   1.3  cpu   0.9  factor 1.11
  at    370.7  took   1.3  cpu   0.9  factor 1.10
total FAILED wall=386.9 budget=600 limit=1800.0 C=1459.7 f=1.00 judged=1459.7 Q=4/1 S=2400.0
```
