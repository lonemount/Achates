# Round 2 standalone t0

## Cold Gradle attempt (prescribed warm-up follows)

```text
tier t0: step                                result          seconds    limit      cpu   factor   judged     throttled
lake preflight (scripts/lake.sh --check)     ok                  0.0    178.2      0.0
lake callers (scripts/lake.sh --census)      ok                  5.2    178.2      2.3
content hash of the checkout                 ok                  2.8        -        -
gradle test (excluding deep, gate)           OVER LIMIT        166.6    166.5      0.0
lake build AchatesExec                       ok                  0.1    169.9      0.0
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.1  took   1.0  cpu   1.5  factor 1.79
total FAILED, wall-clock limit wall=180.7 limit=180 C=481.8 f=1.79 judged=267.9 Q=4/1 S=240.0 tier=t0 host-load=8.91
make: *** [Makefile:20: t0] Error 1
```

## After unchanged foreground Gradle warm-up: passed

```text
tier t0: step                                result          seconds    limit      cpu   factor   judged     throttled
lake preflight (scripts/lake.sh --check)     ok                  0.0    178.7      0.0
lake callers (scripts/lake.sh --census)      ok                  1.4    178.7      2.0
content hash of the checkout                 ok                  1.8        -        -
gradle test (excluding deep, gate)           ok                  0.7    172.6      0.6
install the achates command                  ok                  2.4    170.9      2.6
achates fixtures lint                        ok                  0.6    168.4      0.9
achates fixtures build (--affected)          ok                  2.4    167.7      4.2
achates fixtures list                        ok                  1.0    165.3      1.3
golden IR and Lean of the fixtures (--affected) ok                  0.9    164.2      1.2
lake build AchatesExec                       ok                  0.1    175.3      0.0
achates diff --affected --profile smoke      ok                 43.8    163.3    142.4
gradle daemons                               accounting            -        -      0.0
the gate's own shell                         accounting            -        -     14.5
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.9  cpu   1.4  factor 1.00
total ok wall=64.6 budget=60 limit=180.0 C=170.2 f=1.00 judged=170.2 Q=4/1 S=240.0 (wall over the budget)
```
