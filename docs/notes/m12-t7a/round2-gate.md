# M12-T7a round 2 gate, 2026-11-12

Validation at `de828d39d`, after merging `main` (`7f53374d1`) into the
initially clean `01ef491e1`. Lane T: cores 0,2,4,6, 16 GB. The only
conflict resolution retains the static imports from both sides in
`lean/AchatesProof/ScanTest.lean`. The normal merge hook passes.

`make proofs` once: exit 0, 49.519 s wall, user 51.910 s, system 7.949 s;
54 IR entries / 54 Sem.tv theorems; statement and axiom audits ok.
`make gate` once: budget-only exit 2; all 205 checks ok, 77 memoized,
two accounting rows, every step finished, no set over cap, no limit stop.
Wall 1520.2 s, C 5542.9, f 1.00, judged 5542.9/2400 CPU s; not rerun.
The full table is appended under the builder's round-1 response in
[the review](../../reviews/M12-T7a.md). Earlier review bytes are preserved
apart from its required round-2 status line. All 13 prior acceptance-command
logs still match their recorded sizes and hashes.

Gradle: 44 Test tasks, 42 executed and 2 no-source. M12-T7a, M12-T7b,
M12-T3 and M8-T5n pass. Quick differential: 20,606 methods in 1,562 units,
4,180,852 rows; zero failures/mismatches/timeouts/crashes/skipped rows,
none memoized. `evidence --all` passes. No M6-flake3 occurrence identified.

Raw evidence remains under `build/m12-t7a-r2-gate/`; its commands, sizes and
SHA-256 hashes are in [the inventory](round2-gate-acceptance.json).

## Merge-validation t0 and the prescribed cold-Gradle cure

First t0 ends at the 180 s limit in Gradle, without a reported test failure.
The unchanged foreground command read from `scripts/gate.sh:830,860` is:

```bash
bash -c './gradlew -q -Pachates.t0=true "$0" :frontend:cli:installDist && rm -f frontend/cli/build/install/achates/.built && touch frontend/cli/build/install/.built' test
```

It exits 0 in 173.683 s. Standalone t0 then passes, followed by the normal
merge-commit hook. No limit/share/probe/input change or bypass.

### Cold standalone t0

```text
tier t0: step                                result          seconds    limit      cpu   factor   judged     throttled
lake preflight (scripts/lake.sh --check)     ok                  0.0    179.2      0.0
lake callers (scripts/lake.sh --census)      ok                  0.7    179.2      1.1
content hash of the checkout                 ok                  0.9        -        -
gradle test (excluding deep, gate)           OVER LIMIT        175.8    175.8      0.0
lake build AchatesExec                       ok                  0.1    177.5      0.0
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.5  cpu   0.8  factor 1.00
total FAILED, wall-clock limit wall=180.7 limit=180 C=364.4 f=1.00 judged=361.2 Q=4/1 S=240.0 tier=t0 host-load=3.54
```

### Standalone t0 after warm-up

```text
tier t0: step                                result          seconds    limit      cpu   factor   judged     throttled
lake preflight (scripts/lake.sh --check)     ok                  0.0    179.4      0.0
lake callers (scripts/lake.sh --census)      ok                  0.7    179.4      1.1
content hash of the checkout                 ok                  0.9        -        -
gradle test (excluding deep, gate)           ok                  0.4    176.0      0.3
install the achates command                  ok                  1.6    175.0      1.7
achates fixtures lint                        ok                  0.3    173.4      0.5
achates fixtures build (--affected)          ok                  0.4    173.0      0.6
achates fixtures list                        ok                  0.5    172.6      0.7
golden IR and Lean of the fixtures (--affected) ok                  0.4    172.0      0.6
lake build AchatesExec                       ok                  0.1    177.6      0.0
achates diff --affected --profile smoke      ok                  0.4    171.6      0.6
gradle daemons                               accounting            -        -      0.0
the gate's own shell                         accounting            -        -      5.4
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.5  cpu   0.8  factor 1.00
total ok wall=9.7 budget=60 limit=180.0 C=11.9 f=1.00 judged=11.9 Q=4/1 S=240.0
```

### Normal merge-commit hook

```text
tier t0: step                                result          seconds    limit      cpu   factor   judged     throttled
lake preflight (scripts/lake.sh --check)     ok                  0.0    179.2      0.0
lake callers (scripts/lake.sh --census)      ok                  0.7    179.2      1.0
content hash of the checkout                 ok                  0.9        -        -
gradle test (excluding deep, gate)           ok (memoized)       0.0        -        -
install the achates command                  ok                  0.1    175.3      0.2
achates fixtures lint                        ok                  0.3    175.1      0.5
achates fixtures build (--affected)          ok                  0.4    174.7      0.6
achates fixtures list                        ok                  0.5    174.2      0.7
golden IR and Lean of the fixtures (--affected) ok                  0.4    173.7      0.6
lake build AchatesExec                       ok                  0.1    177.5      0.0
achates diff --affected --profile smoke      ok                  0.4    173.3      0.6
gradle daemons                               accounting            -        -      0.0
the gate's own shell                         accounting            -        -      6.5
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.5  cpu   0.8  factor 1.00
total ok wall=9.3 budget=60 limit=180.0 C=11.2 f=1.00 judged=11.2 Q=4/1 S=240.0
```

## Final standalone t0 before the review-request commit

Every step passes: wall 10.2 s, C/f/judged 12.1/1.00/12.1 CPU s of 240.
The review-request commit uses the normal hook.

```text
tier t0: step                                result          seconds    limit      cpu   factor   judged     throttled
lake preflight (scripts/lake.sh --check)     ok                  0.0    179.4      0.0
lake callers (scripts/lake.sh --census)      ok                  0.7    179.4      1.1
content hash of the checkout                 ok                  0.9        -        -
gradle test (excluding deep, gate)           ok (memoized)       0.0        -        -
install the achates command                  ok                  0.1    175.2      0.2
achates fixtures lint                        ok                  0.3    175.0      0.5
achates fixtures build (--affected)          ok                  0.4    174.6      0.6
achates fixtures list                        ok                  0.5    174.1      0.7
golden IR and Lean of the fixtures (--affected) ok                  0.4    173.6      0.6
lake build AchatesExec                       ok                  0.1    177.6      0.0
achates diff --affected --profile smoke      ok                  0.2    173.1      0.4
gradle daemons                               accounting            -        -      0.0
the gate's own shell                         accounting            -        -      7.7
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.5  cpu   0.8  factor 1.00
total ok wall=10.2 budget=60 limit=180.0 C=12.1 f=1.00 judged=12.1 Q=4/1 S=240.0
```
