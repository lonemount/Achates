```text
tier t0: step                                result          seconds    limit      cpu   factor   judged     throttled
lake preflight (scripts/lake.sh --check)     ok                  0.0    179.4      0.0
lake callers (scripts/lake.sh --census)      FAILED (1)          0.6    179.4      0.9
content hash of the checkout                 ok                  0.9        -        -
gradle daemons                               accounting            -        -      0.0
the gate's own shell                         accounting            -        -      3.9
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.5  cpu   0.8  factor 1.00
total FAILED wall=4.5 budget=60 limit=180.0 C=4.9 f=1.00 judged=4.9 Q=4/1 S=240.0
make: *** [Makefile:20: t0] Error 1
```
