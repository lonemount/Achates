# First continuation t0: progressing smoke rebuild

```text
tier t0: step                                result          seconds    limit      cpu   factor   judged     throttled
lake preflight (scripts/lake.sh --check)     ok                  0.0    178.4      0.0
lake callers (scripts/lake.sh --census)      ok                  2.7    178.3      2.3
content hash of the checkout                 ok                  2.2        -        -
gradle test (excluding deep, gate)           ok                  0.8    170.6      0.6
install the achates command                  ok                  2.4    168.7      2.6
achates fixtures lint                        ok                  0.7    166.2      0.9
achates fixtures build (--affected)          ok                  2.6    165.5      4.4
achates fixtures list                        ok                  1.0    162.9      1.4
golden IR and Lean of the fixtures (--affected) ok                  1.0    161.8      1.3
lake build AchatesExec                       ok                  0.1    173.3      0.1
achates diff --affected --profile smoke      OVER LIMIT        160.8    160.8    495.1
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   1.2  cpu   1.7  factor 1.00
total FAILED, wall-clock limit wall=180.1 limit=180 C=658.8 f=1.00 judged=658.8 Q=4/1 S=240.0 tier=t0 host-load=16.87
make: *** [Makefile:20: t0] Error 1
```
