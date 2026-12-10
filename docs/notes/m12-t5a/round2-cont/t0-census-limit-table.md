# Census checkpoint — resource-only t0 attempt

```text
tier t0: step                                result          seconds    limit      cpu   factor   judged     throttled
lake preflight (scripts/lake.sh --check)     ok                  0.0    179.4      0.0
lake callers (scripts/lake.sh --census)      ok                  0.7    179.3      1.0
content hash of the checkout                 ok                  0.9        -        -
gradle test (excluding deep, gate)           OVER LIMIT        175.9    175.9      0.0
lake build AchatesExec                       ok                  0.1    177.6      0.0
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.5  cpu   0.8  factor 1.00
total FAILED, wall-clock limit wall=180.1 limit=180 C=290.9 f=1.00 judged=290.9 Q=4/1 S=240.0 tier=t0 host-load=1.92
```
