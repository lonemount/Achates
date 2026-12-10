# The gate's probe (M3-T13c)

Decision "M3-plan" item 5. `scripts/gate-probe.sh` (with `scripts/probe/Probe.java` and `scripts/probe/Probe.lean`): a `javac` compile of a small
class, a JVM run of it (collections, strings, `fib 32`), and `lean` elaborating a fixed file (`decide`, `omega`, `simp`, `bv_omega`,
`decide +kernel`). About 2 CPU s. `gate-probe.sh --hash` hashes the three files and `/opt/java/openjdk/release`.
From M5-cpubudget, every probe program runs at an absolute path under `env -i`.
Both JVMs have `ActiveProcessorCount=1`, `MaxRAM=2g` and Serial GC; Lean is the
pinned `4.34.1` executable with `-j1 -M2048`. Its work no longer sizes itself
from the container's CPUs or memory. The constants and paths are under the hash.

## The quiet CPU

`probe quiet cpu` in `scripts/gate-costs.tsv`: **1906 ms**, the **highest of 15**
successful runs of the fixed probe (user + sys of its processes, bash `times`),
with its file/JDK hash. This is an upper bound of the quiet CPU. The gate
refuses a missing or stale hash with row `probe`, including in t0.
The readings and host loads are in `cpu-budget.md`: load 15.31–16.36, so this
is a conservative bound measured on a busy host, not a quiet-host measurement.
To recalibrate on a quiet host (load 2 or less), use the same count and maximum:

```bash
bash -c '. scripts/gate-budget.sh; CG_DIR=$(cg_dir)
  for ((i=1;i<=15;i++)); do
    read -r load _ < /proc/loadavg
    ms=$(probe_cpu_ms) || exit 1
    printf "%d\t%s\t%s\n" "$i" "$load" "$ms"
  done'
bash scripts/gate-probe.sh --hash
```

Take the highest CPU millisecond reading; record every reading and its load.
A change to a probe input, flag, toolchain path or JDK needs a new line.

**Original M3-T13c measurement (superseded).** This host's load stayed between 8 and 16 for the whole session (other containers; the 1-minute load of
`/proc/loadavg`: 8.3 to 9.3 during the 15 runs). The 15 readings, in order: 2025 2072 2090 2097 2150 2094 1994 1931 1808 1804 1740 1768 1863 1966 1897 ms. A quiet reading is not above these, so the committed value is at or above the quiet CPU, which makes every factor
smaller than it should be: the judgement stays nearer today's, never harsher. That original median is no longer the method or the committed line.

A first version of `Probe.lean` did not elaborate (an `omega` goal that is not linear); `lean` failed in 0.3 s, the first measurements (about 2.1 CPU s) ran without checking the exit code, and the first gate failed with row `probe` (the sampler's check). The file is fixed, the measurements are repeated with the exit code checked, and the self-test of the probe checks it too.

## Measured on NEW (`wy-home-dual`), 2026-10-15

C1-host-probe, decision "C1-host", item 2; PLAN §10.3 item 8.
The preceding 1906 ms value and measurements are OLD's record, retained above.
This measurement was made on 2026-10-15 (the task was planned on 2026-10-13).
Base `311e68ef`, claim `aa5c274e`, after C1-host-sup's merge `2b65f154`.

Shape at 12:43:50 UTC: `nproc` **4**, `cpu.max` **400000 100000**,
`cpuset.cpus.effective` **0,2,4,6**. Nothing else of the project was
running during the readings; no test, tier or build ran beside the loop.
The prescribed loop above ran unchanged, sequentially, all 15 probe calls
exited 0 (the loop would stop on any nonzero exit), and the loop exited 0.
Every sampled load was at most 2.0; the load after the loop was 0.84 at
12:44:02 UTC. No set was discarded.

| Reading | 1-minute load | CPU ms | Exit |
|---|---:|---:|---:|
| 1 | 0.90 | 847 | 0 |
| 2 | 0.90 | 830 | 0 |
| 3 | 0.90 | 832 | 0 |
| 4 | 0.90 | 832 | 0 |
| 5 | 0.90 | 831 | 0 |
| 6 | 0.90 | 838 | 0 |
| 7 | 0.90 | 833 | 0 |
| 8 | 0.91 | 844 | 0 |
| 9 | 0.91 | 831 | 0 |
| 10 | 0.91 | 844 | 0 |
| 11 | 0.91 | 842 | 0 |
| 12 | 0.91 | 826 | 0 |
| 13 | 0.91 | 838 | 0 |
| 14 | 0.91 | 838 | 0 |
| 15 | 0.91 | 838 | 0 |

Highest: **847 ms**. `bash scripts/gate-probe.sh --hash` exited 0 and
printed **b70e669c16374321**, the expected unchanged hash. The only tsv
change is `probe quiet cpu<TAB>847<TAB>b70e669c16374321`; its comment,
all other rows, the probe's files and all budgets, shares, caps and limits
are unchanged. Self-test, hook T0 and the one foreground gate are recorded
in `host-move.md`, section 9, with the gate's complete table.

Self-test passed all 333 checks and the calibration commit's hook T0
passed. The single gate failed five assertions in review/M5-cpubudget
that assume OLD's quiet CPU; the measured line remains 847, no fixture
was edited, and no gate was rerun. The task is blocked for the reviewer,
with its complete gate table and exact failure details in that section.

## Does the probe move with the load?

On this host, not so far. At load 11 to 16: the probe (before its Lean file was fixed, so without its Lean work, about 0.3 s) 1.83 to 2.26 CPU s (user + sys), `M0-T6` 25.2 CPU s alone and 26.8 beside four other
sets and four probes, `M0-T5` 23.2 and `M1-T1a` 24.0 in the same run; the 1.9 to 3 times of M2-R2 and M2-budget4 did not come back (the container's cgroup
has no CPU throttling, `cpu.stat` `nr_throttled 0`: the 2-CPU quota costs wall time, not CPU time). So the probe was built to be the sets' kind of
work (a JVM, `javac`, `lean`), and whether it reads a factor of 2 when the sets read 2 is **not shown here**; the first gate on a host that shows the
inflation tells (the table prints each reading and the factor of each set). If the probe stays at 1.0 while sets read 2, the probe needs
heavier or more parallel work (its own constants), and a new line; the decision's closing sentence applies: it is one function to remove.

## Where the readings are taken

`scripts/gate.sh`, section "the probe". The sets overlap in time, so a reading at the first start and one at the last end would lie inside
few of their runs. While a set with a cap runs, a sampler reads the probe, waits `PROBE_PERIOD_S` (20 s), reads again, and stops when the tier's
steps are over. A set is judged with the lowest factor (CPU over the quiet CPU, at least 1) of the readings whose time overlaps its run; a set
with no such reading (shorter than a reading) has factor 1, today's judgement. The cost: about 2 CPU s every 22 s while sets run, 90 to 200 CPU s
in a cold gate. A set that judges wall-clock time (`TIMED_REVIEW_SETS`) runs alone, so no probe runs beside it; when its CPU is over the cap, one
reading is taken right after it, at the load it ran in.

M5-cpubudget adds a boundary reading before any prelude, and one after final CPU
accounting when C exceeds S. Each boundary factor becomes 1 if other container
work exceeds 0.05 cores during it. The tier uses the lowest factor of all its
readings; review sets retain their original interval factors. The sets' boundary
factor follow-up remains M5-capfactor. A completed reading subtracts at most its
span's container CPU from the tier; a reading cut off by the limit subtracts
nothing, and the final reading after E is outside C.
