```text
tier t0: step                                result          seconds    limit      cpu   factor   judged     throttled
lake preflight (scripts/lake.sh --check)     ok                  0.0    179.4      0.0
lake callers (scripts/lake.sh --census)      ok                  0.7    179.4      1.0
content hash of the checkout                 ok                  0.9        -        -
gradle test (excluding deep, gate)           ok                  0.5    175.7      0.3
install the achates command                  ok                  0.2    174.7      0.3
achates fixtures lint                        ok                  0.3    174.5      0.5
achates fixtures build (--affected)          ok                  1.1    174.1      2.3
achates fixtures list                        ok                  0.5    173.0      0.7
golden IR and Lean of the fixtures (--affected) ok                  1.8    172.4      3.0
lake build AchatesExec                       ok                  0.1    177.6      0.0
achates diff --affected --profile smoke      ok                114.4    170.6    259.7
gradle daemons                               accounting            -        -      0.0
the gate's own shell                         accounting            -        -     10.9
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.5  cpu   0.8  factor 1.00
  at    124.1  took   0.5  cpu   0.8  factor 1.00
total FAILED, over budget wall=124.1 budget=60 limit=180.0 C=279.2 f=1.00 judged=279.2 Q=4/1 S=240.0 (wall over the budget)
make: *** [Makefile:20: t0] Error 1
```
