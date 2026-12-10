# Isolated continuation t0

```text
tier t0: step                                result          seconds    limit      cpu   factor   judged     throttled
lake preflight (scripts/lake.sh --check)     ok                  0.0    178.7      0.0
lake callers (scripts/lake.sh --census)      ok                  4.4    178.6      2.9
content hash of the checkout                 ok                  2.1        -        -
gradle test (excluding deep, gate)           ok (memoized)       0.0        -        -
install the achates command                  ok                  0.3    167.8      0.5
achates fixtures lint                        ok                  0.6    167.4      0.9
achates fixtures build (--affected)          ok                  2.3    166.7      4.2
achates fixtures list                        ok                  1.0    164.4      1.3
golden IR and Lean of the fixtures (--affected) ok                  0.9    163.4      1.2
lake build AchatesExec                       ok                  0.1    172.0      0.0
achates diff --affected --profile smoke      ok                 43.9    162.4    141.2
gradle daemons                               accounting            -        -      0.0
the gate's own shell                         accounting            -        -     11.5
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.9  cpu   1.4  factor 1.00
total ok wall=62.7 budget=60 limit=180.0 C=164.1 f=1.00 judged=164.1 Q=4/1 S=240.0 (wall over the budget)
```
