# M5-cpubudget-f3: reap adopted processes at the next sample

Builder, 2026-10-11, branch `M5-cpubudget-f3`, starting from main `e870a9fc`.
Implements decision "M5-cpubudget-f2", Z1/Z2 (`plan/M5-tasks.md`, Follow-ups).
Four cores were explicitly supplied by the operator (`cpu.max=400000 100000`).
The claim T0s read Q=4. At the required orphan readings the effective cpuset
was `2-3`, with the same quota, so the actual share was Q=2. Nothing here
changes quota, cpuset, affinity, budget, cap, probe or cleanup limits.
The operator reserved the host's heavy slot for another builder for the first
quarter hour. The patch and focused stand-ins were prepared first in this
worktree's ignored `build/m5-cpubudget-f3/`; the production supervisor remained
byte-identical to main until both baseline orphan readings were complete.
No fixture, trusted path, governance file or resource constant changed.

## Change and accounting

`daemonSample` already visits adopted children every 200 ms. It now reads their
stat fields, merges the final daemon reading under PID/start time, then calls
`waitpid(pid, WNOHANG)` for a zombie with exactly one task and our PID as parent.
The existing exclusion of the tier's PID comes before both reading and reap.
`descendants()` and cleanup remain unchanged, including preservation of zombie
leaders with running workers, K=5 s, G=15 s, and the 20 ms loop.

The total C is still the cgroup's CPU less completed probe CPU. Adoption removes
a process from a step's tree; early reaping changes no step CPU. Only the daemon
row needs the stat reading before reap. No daemon command-line cache or new
walk of `/proc` was introduced. Ended children no longer grow later scans.

## Stand-ins and observations

The self-test launches exactly 200 workers behind a release file: none can end
until the launcher exits, making every worker an orphan. Each worker reports
its own CPU from the first line of Bash `times`. The tier waits for every report
and every worker's end (zombie or gone), waits one second, then counts all
supervisor-parent zombies in `/proc` while still running. The check requires
exactly zero. Its emitted total C must be at least the sum of the reports.

A daemon stand-in starts before the burst and waits across two accounting
periods before doing its work and ending mid-tier. Its own `/proc` CPU at its
end is compared to the exact `daemon-cpu-us` reading, avoiding display rounding.
In the first draft, comparing Bash `times` to `/proc` ticks exposed their
different precision: `times` reported 0.033 s, whereas the separately truncated
utime/stime fields retained 0.020 s. Orphans keep the finer `times` observation
against C; the daemon uses the same tick units as its accounting row, without
an epsilon. A separate tier exits 37 while eight adopted workers end around
it, with a declared verdict, and the supervisor must return exactly 37.

The draft focused check passes all four assertions. A deliberately broken copy
that omits daemon readings in state Z is caught: the daemon reports 0.020 s
but the retained row is 0, while its other assertions still pass. These copies
were compiled only under `build/`; neither was substituted into a hook run.
The reviewer's attacks on every Z1/Z2 clause remain a separate requested step.

An additional development run on main during the operator's reserved heavy
slot did not yield its census: host load reached 84.19, then 111.42, its first
stand-in hit a draft readiness timeout and the 200-worker exit stand-in reached
cleanup's unchanged G=15 s. These are retained as development failures, not
acceptance. The final test waits for reports under the real t0 limit (180 s),
without a separate readiness cutoff; the exit test needs only eight workers.
Production K, G, accounting period and tier limits remain unchanged.

Claim validation: foreground `make t0` passes, W=88.3 s, C/f=80.6/240 s,
f=1.00; the normal claim hook passes, W=11.6 s, C/f=10.7/240 s.

## Before and after orphan readings

All commands run in the foreground, one at a time, after the reserved quarter
hour. No subsequent wait for low host load. Supervisor source hashes:
before `abd080f0cf16191b38ac44408482d2c65f11db6d5d1315b5e41e6f929031e422`;
after `c65f163871f90dd6e870746331a02af9d66abcd934bebe8270ce6328908e63ed`.
The before source is main's; the patch was applied only after both commands
below finished. `CLK_TCK=100`; differences use utime+stime only.

| Version | n | Start UTC | 1-minute load start/end | Supervisor CPU between orphaned/after | Supervisor zombies after | Set CPU | Result |
|---|---:|---|---|---:|---:|---:|---|
| main | 0 | 16:46:11 | 20.29 / 21.33 | 0.93 s | 1 | 15.7 s | PASS |
| main | 1500 | 16:48:52 | 18.87 / 11.68 | 25.85 s | 1502 | 32.8 s | PASS |

Main's slope is reproduced: +24.92 CPU s with 1,500 orphans; they remain
zombies throughout the stage. The set's assertions pass in both cases.

### Before, n=0

```text
review fixtures: M5-cpubudget                ok                 83.8   1747.9     15.7     none     15.7         0/0ms
the gate's own shell                         accounting            -        -     10.0
total ok wall=136.1 budget=600 limit=1800.0 C=25.8 f=1.00 judged=25.8 Q=2/1 S=1200.0
before    processes    12  zombies     1  of the supervisor     1  supervisor CPU ticks    222
orphaned  processes    12  zombies     1  of the supervisor     1  supervisor CPU ticks    222
after     processes    12  zombies     1  of the supervisor     1  supervisor CPU ticks    315
command wall=145.230 user=22.144 system=7.238; exit=0
```

### Before, n=1500

```text
review fixtures: M5-cpubudget                ok                 50.5   1773.5     32.8     none     32.8         0/0ms
the gate's own shell                         accounting            -        -     38.0
total ok wall=77.4 budget=600 limit=1800.0 C=70.9 f=1.00 judged=70.9 Q=2/1 S=1200.0
before    processes    13  zombies     2  of the supervisor     2  supervisor CPU ticks    229
orphaned  processes  1513  zombies  1502  of the supervisor  1502  supervisor CPU ticks    341
after     processes  1513  zombies  1502  of the supervisor  1502  supervisor CPU ticks   2926
command wall=81.184 user=37.992 system=36.265; exit=0
```

## Acceptance and gate

**First session: stopped, acceptance incomplete.** The final-source full self-test exits 1:
254 passing assertions, including all four new assertions, and three failures
in unchanged checks. Foreground command W=231.855 s, user=71.989 s,
system=21.877 s, start 16:50:47 UTC, 1-minute host load 7.62 before and
15.68 after. These command CPU readings are not tier C.

- `background steps run at the same time`: gate.sh's unchanged lines 1733–1735
  require two 1.5 s background jobs, plus setup and memo/table work, to finish
  within 2.8 wall seconds. This run failed that combined assertion; the log
  does not isolate which conjunct failed. No bound or comparison was changed.
- `the probe JVM flags stay equal under a one-CPU mask`: unchanged
  `taskset -c 0` cannot start the masked JVM under effective cpuset `2-3`.
- `the caller CPU mask cannot raise Q`: the next unchanged `taskset -c 0`
  prints `failed to set pid 70267's affinity: Invalid argument`.

The new mid-tier census is exactly zero. The 200 orphans report 5.680 CPU s
from `times`, against C=7.1 s. The daemon reports 0.030 s of its own `/proc`
CPU and the row retains 0.050 s; the nonzero-exit stand-in returns exactly 37.
The unchanged detached-CPU, table interruption,
loaded-cap and normal-format checks exercised by the self-test pass.

The operator's instruction was to record a failure for another reason and
stop. No self-test retry, after orphan reading or gate was run. Thus check (b)
and the gate's residual comparison to historical 830.5 CPU s remain pending.
The before readings' residuals, 10.0 and 38.0 s, are recorded above, but are
not substitutes for a full gate. No Done line or merge readiness is claimed.

`bash scripts/gate.sh --budgets` still prints:

```text
t0 60 gate 600 limits t0 180 gate 1800
```

**Continuation:** provide an allocation including CPU 0; run the unchanged
full self-test, after `orphans.sh 0 M5-cpubudget` and `orphans.sh 1500
M5-cpubudget`, record (b), run the single foreground gate, record its table in
`docs/runs/M5.md` and residual here, then Done and finalize the review request.
The request file records the required reviewer attacks now, as explicitly
asked at session end, but holds reviewer execution until builder acceptance.
Raw command output is retained in `docs/notes/m5-cpubudget-f3-data/`.

Checkpoint foreground `make t0` **PASS**, W27.5 s, C/f11.6/120 s, Q=2,
f=1.00. Its complete table is `m5-cpubudget-f3-data/checkpoint-t0.log`.
The checkpoint commit also runs the normal hook; no hook or file is bypassed.

## Continuation on four CPUs

2026-10-11, continuing `148991bd`. The operator removed the confinement and
reserved the heavy slot for this task. Affinity and effective cpuset are both
`0-3`; `cpu.max=400000 100000`. No resource setting was changed by the builder.
All long commands run in the foreground, one at a time, without waiting for
the host load to fall.

The unchanged full self-test **passes all 257 assertions**, including the
three failures from the confined session: background concurrency, equal JVM
flags under the CPU-0 mask, and the caller mask not raising Q. Command W
114.475 s, user 70.404 s, system 23.285 s, exit 0; host 1-minute load
2.86 -> 1.40. All four new assertions pass: zero supervisor zombies mid-tier;
5.679 s of orphan CPU <= C 6.6 s; daemon own CPU 0.030 s <= retained final
reading 0.060 s; nonzero exit exactly 37. Raw output:
`m5-cpubudget-f3-data/continuation-self-test.log`.

The previous before readings used cpuset `2-3`, so both baselines are repeated
on an unchanged `git archive main` at `e870a9fc`, inside this worktree's ignored
`build/m5-cpubudget-f3/baseline-main/`. Its supervisor hash matches the original
before hash above. The archive needs its own Git metadata for `tree_files`:
the first n=0 invocation inherited the parent repository, listed no files,
and failed the set's path declaration before running any assertion (row CPU
0.0 s). That setup failure is retained as
`m5-cpubudget-f3-data/continuation-before-0.log`; it is not a baseline reading.
After `git init` in the scratch archive, every source file remains main's.
The production supervisor is never replaced, and no hook runs on the archive.

### Four-CPU before and after readings

`CLK_TCK=100`, source hashes unchanged from the first session. Supervisor CPU
is `(after - orphaned)` utime+stime, excluding child CPU. All four valid
commands pass, with Q=4, f=1.00 and the unchanged 1800 s limit.

| Version | n | Start UTC | 1-minute load start/end | Supervisor CPU between orphaned/after | Supervisor zombies after | Set CPU | Command W s | Result |
|---|---:|---|---|---:|---:|---:|---:|---|
| main | 0 | 17:16:35 | 1.79 / 3.04 | 1.37 s | 3 | 26.6 s | 49.778 | PASS |
| main | 1500 | 17:17:31 | 2.73 / 3.02 | 24.75 s | 1503 | 40.4 s | 52.100 | PASS |
| changed | 0 | 17:18:27 | 3.26 / 3.54 | 1.19 s | 0 | 26.1 s | 49.647 | PASS |
| changed | 1500 | 17:19:22 | 3.49 / 2.18 | 1.15 s | 0 | 26.9 s | 50.132 | PASS |

**Z4(b) passes:** changed n=1500 minus n=0 is **-0.04 CPU s**, within the
exact bound of at most +1 CPU s. Main's growth is +23.38 CPU s. The changed
after census has exactly zero supervisor zombies in both runs. Immediately
after the 1,500 forks, 1,463 zombies are still present; the next accounting
samples reap them before the stage's after census. The set CPU remains
26.1/26.9 s, compared with main's 26.6/40.4 s.

The complete valid censuses and printed tables are retained in
`m5-cpubudget-f3-data/continuation-before-0-valid.log`,
`continuation-before-1500.log`, `continuation-after-0.log` and
`continuation-after-1500.log`. The first session's confined measurements and
failed acceptance remain above; these four readings supersede their use for
acceptance. `docs/testing.md` section 7 already contains the required paragraph
from `148991bd`; no further runtime behavior changed in this continuation.
The budget command still prints exactly
`t0 60 gate 600 limits t0 180 gate 1800`.

### The single continuation gate

Foreground `make gate` **PASS, exit 0**, start 17:20:41 UTC, host 1-minute
load 1.52 -> 3.97. All steps and all 81 review rows pass; no set is over its
cap, nothing is cancelled, and nothing reaches the wall limit. Its final line:

```text
total ok wall=326.8 budget=600 limit=1800.0 C=830.4 f=1.00 judged=830.4 Q=4/1 S=2400.0
```

The table's **"the gate's own shell" is 107.8 CPU s, beside the historical
830.5 CPU s** in M5-T10b's step-2 gate (decision "M5-cpubudget-f2"). That
residual is display-only and includes other unassigned work, so these different
gate trees are not a controlled measure of the fix alone. The paired orphan
readings above directly measure the supervisor's removed growth with n.
The daemon row is 14.3 s. Review/M5-cpubudget passes at 25.3 CPU s; M5-T10b
at 44.2 s. Quick differential: 14,122/14,122 methods, 2,788,065 rows, zero
mismatches/errors; evidence 12,168/12,168; all stored goldens equal.

Command W327.785 s, user 661.427 s, system 183.503 s; command CPU is not
a substitute for C. Complete output and table are
`m5-cpubudget-f3-data/continuation-gate.log` and `continuation-gate.table`;
the table and timings also appear in `docs/runs/M5.md`. No second gate.
Builder acceptance is complete. The environment request is resolved, the task
moves to Done, and `docs/reviews/M5-cpubudget-f3.md` now requests the independent
reviewer step without the first session's hold. No trusted path changed.

Final foreground `make t0` **PASS**, W8.8/180 s, C/f10.3/240.0 s, Q4/f1.00,
command W9.741 s, exit 0. Its complete table is
`m5-cpubudget-f3-data/continuation-t0.log`. The final commit also uses the
normal pre-commit hook; nothing is bypassed.
