# Fresh t0 after the plant invocation repair

```text
tier t0: step                                result          seconds    limit      cpu   factor   judged     throttled
lake preflight (scripts/lake.sh --check)     ok                  0.0    178.9      0.0
lake callers (scripts/lake.sh --census)      ok                  1.4    178.9      2.0
content hash of the checkout                 ok                  1.9        -        -
gradle test (excluding deep, gate)           ok                  0.8    172.9      0.6
install the achates command                  ok                  0.3    171.0      0.5
achates fixtures lint                        ok                  0.6    170.7      0.9
achates fixtures build (--affected)          ok                  2.2    170.0      4.2
achates fixtures list                        ok                  1.0    167.7      1.3
golden IR and Lean of the fixtures (--affected) ok                  0.9    166.7      1.3
lake build AchatesExec                       ok                  0.1    175.6      0.0
achates diff --affected --profile smoke      ok                 45.1    165.7    146.7
gradle daemons                               accounting            -        -      0.0
the gate's own shell                         accounting            -        -     11.2
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.9  cpu   1.4  factor 1.00
total ok wall=60.3 budget=60 limit=180.0 C=169.2 f=1.00 judged=169.2 Q=4/1 S=240.0 (wall over the budget)
```
