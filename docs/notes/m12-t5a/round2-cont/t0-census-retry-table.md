# Second resource-only t0 attempt

```text
tier t0: step                                result          seconds    limit      cpu   factor   judged     throttled
lake preflight (scripts/lake.sh --check)     ok                  0.0    179.4      0.0
lake callers (scripts/lake.sh --census)      ok                  0.7    179.4      1.0
content hash of the checkout                 ok                  0.9        -        -
gradle test (excluding deep, gate)           ok                172.1    175.8      0.4
install the achates command                  ok                  1.6      3.1      1.7
achates fixtures lint                        ok                  0.3      1.5      0.5
achates fixtures build (--affected)          ok                  0.4      1.1      0.6
achates fixtures list                        ok                  0.5      0.7      0.7
golden IR and Lean of the fixtures (--affected) OVER LIMIT          0.2      0.2      0.3
lake build AchatesExec                       ok                  0.1    177.6      0.0
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.5  cpu   0.8  factor 1.00
total FAILED, wall-clock limit wall=180.0 limit=180 C=285.9 f=1.00 judged=285.9 Q=4/1 S=240.0 tier=t0 host-load=1.42
```
