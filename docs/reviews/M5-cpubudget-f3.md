status: approved

# Review of M5-cpubudget-f3: the supervisor reaps what it adopts (F6)

## Reviewer step (reviewer, 2026-10-11): the builder's `517caf93` (implementation `148991bd`)

**Verdict: approved. There is no finding. The branch is ready for the operator's merge gate (`ops/finish M5-cpubudget-f3`).**
Every new check of review/M5-cpubudget passes on the branch, and each fails on at least one deliberately broken supervisor.
No cap, budget, share, limit, probe, quiet CPU or judgement changed.

**The property** (decision "M5-cpubudget-f2", Z1 to Z4; `plan/M5-tasks.md`, "M5-cpubudget-f3"):
- The supervisor reaps each process it adopts at the first sample after the process's thread group has ended. It does so by pid,
  never the tier's bash, and after the daemon row's last reading of the process.
- So no zombie of the supervisor stays, whatever way a process came to it, and the supervisor's own CPU does not grow with the
  processes that have ended.
- The judged total C, the step rows, the tier's exit code and its limit and no-verdict ends are what they were.

**What was read.**
- The request below and the builder's note `docs/notes/m5-cpubudget-f3.md`.
- Decision "M5-cpubudget-f2" (items 1 to 10), `plan/M5-tasks.md` ("M5-cpubudget-f3").
- `git diff main...M5-cpubudget-f3`: `scripts/GateSupervisor.java` (one hunk, `daemonSample`), `scripts/gate-budget-test.sh`
  (`orphan_budget_self_test`), `docs/testing.md` §7, and the builder's notes, runs and status.
- The supervisor whole: the main loop, `descendants`, `tasks`, `daemonReading`, `stepSample`, `Table.processCpu`.
- From `gate.sh`: `step`, `bg_begin`, `q_run`, `bg_cleanup`, `run_tier` and `accounting_rows`. From `gate-budget.sh`: `span_start`,
  `processes_check` and `processes_end`. Also `scripts/gate-supervise.sh`.

The diff changes no golden, nothing in `docs/promise/**` and no trusted path, and no `assumes` word is new. In
`GateSupervisor.java` only `daemonSample` changed. K, G, the 200 ms period, the 20 ms loop and the tier limits are as on main, and
`bash scripts/gate.sh --budgets` still prints `t0 60 gate 600 limits t0 180 gate 1800`. `scripts/gate-costs.tsv` is unchanged.

### The checks filed (review/M5-cpubudget, checks 11 to 16)

`run.sh` now runs `tools/reap.sh` after check 10, on the supervisor it compiled. The new helpers are `tools/reap-tier.sh` (a stand-in
tier's bash that sources `gate-budget.sh`), `tools/reap.py` (the processes) and `tools/stopreaper.py` (ptrace). The README's
section "M5-cpubudget-f3" has the file table; `expected/diff-f3.txt` has every run below.

| Check | Clause | On the branch |
|---|---|---|
| 11 | Z1, Z4 (a) at n = 1,500. Mid-tier, one second after these have all ended, no process in state Z with one task has the supervisor for its parent (exact): 1,500 orphans that end over 300 ms; 20 zombies adopted a second after they ended (their parent ends late); a zombie and a running process that re-parent twice (through a nested child subreaper). A live parent's 5 zombies stay its own. A zombie leader whose second thread runs is kept (`Z 2`). One second after the holder and the leader end, none, and the leader is gone. | census 1 `0 / kept 1 / holder 5`, census 2 `0 / 0 / 0`; the supervisor had none 27 to 154 ms after the last orphan ended, also beside 8 and 16 busy loops |
| 12 | Z2, Z4 (c). The daemon row written at the end of cleanup holds at least the CPU that three daemons read of themselves at their end. Each daemon burns 0.3 s and ends between two samples; one of them ends with its main thread already gone. | 0.92 s against 92 ticks |
| 13 | Z1 "never the tier's bash", Z4 (d). `tools/stopreaper.py` stops the JDK's "process reaper" thread (ptrace), which is the only waiter for the tier's bash. The bash declares a verdict and exits 37 while 8 orphans end around it. It must stay a zombie for a second (five samples), and then the supervisor must exit 37. | stays; exit 37 |
| 14 | Z4 (e). The bash exits with no verdict, or hangs past the self-test tier's limit, just after it leaves 200 orphans. | `FAILED, no verdict` / `FAILED, wall-clock limit`, non-zero; nothing left running |
| 15 (`--deep`) | Z4 (b). `tools/orphans.sh 1500 sleep:40` exceeds `orphans.sh 0 sleep:40` by at most 1 CPU s of the supervisor's own CPU (utime + stime between the censuses `orphaned` and `after`), and no zombie of the supervisor is left after. The stage is a stand-in step that sleeps 40 s. | 160 / 137 ticks (earlier runs: 154 / 129 and 54 / 112) |
| 16 (`--deep`) | The long tier: orphans at 15 a second for 120 s (1,800). At each 30 s reading the supervisor has at most 100 zombies, and its CPU from 90 to 120 s is at most 1 CPU s over that from 30 to 60 s. | 3 zombies at most; 0.88 then 0.54 CPU s |

### Each clause, with a deliberately broken supervisor

Each plant is a copy of the branch's supervisor changed in one place. The table in `expected/diff-f3.txt` has the numbers.

| The request's attack | Plant | Caught by |
|---|---|---|
| a reap that takes the tier's bash | no tier-pid exclusion in `daemonSample` | 13: the bash is reaped within the second, and **the supervisor exits 0** for a tier that exited 37 |
| the same, by a wait over all children | `waitpid(-1, …, WNOHANG)` until none | 13 (exit 0), and 12 (zombies reaped before their reading) |
| reap before the daemon's final reading | reap, then read the stat (gone) | 12: 0.40 s against 0.92 |
| omit that reading | no daemon reading of a zombie (the builder's development copy) | 12: 0.49 s against 0.93 |
| reap a zombie leader while its threads run | no `tasks(pid) == 1` | nothing to catch: the kernel never lets a parent reap a thread-group leader whose other threads run (`wait_consider_task`: `delay_group_leader`); check 11's leader stays `Z 2` until its thread ends, then is gone |
| the same, with a wait that blocks | no task count, `waitpid` without WNOHANG | 11 (1,509 zombies: the sampling thread waits on the leader) and 12 |
| an orphan never reaped: adopted late, or ended between two samples | reap only a pid seen running before | 11: 1,438 then 1,443 zombies |
| the walks' cost and the slots | main's supervisor | 11 (1,525 zombies); 15 (+21.95 CPU s, 1,503 zombies); 16 (1,800 zombies, 9.8 → 14.8 CPU s per 30 s) |
| reaping too slowly | one reap per sample | 11: 1,517 zombies |
| a live process taken for reaped in cleanup | `descendants()`: `running = !Z` | check 2 (D2 of M5-cpubudget, unchanged): the running leader outlives E and the supervisor |

The other half of the fourth attack, a reaped process taken for a live one, has nothing to plant. The supervisor keeps no list of
processes between passes: every sample and every cleanup pass reads /proc again, and a reaped pid is gone from it. Within one pass,
`descendants()` adds a process to the list it waits for only while it runs, and the kernel will not reap a group that still runs.
A live or unreadable process taken for an ended one in `daemonSample` costs nothing either. `waitpid(pid, WNOHANG)` returns 0 for a
child that has not ended, and an unreadable `stat` or task directory skips the process for that sample (`tasks` reads 2 while the
process may still be there).

### Checked, and not broken

- **The judged total.** C is the cgroup's `usage_usec` minus P, read by the tier's bash (B1). The supervisor computes it only for
  an abnormal end's total line, from the same file.
  - Probe (`build/rv-f3/cgroup-reap.py`, not in the set): a child subreaper adopts 200 orphans that burn 10 ms each, and reaps
    them by pid once all are zombies.
  - Across the 200 reaps, `usage_usec` moved +0.001 to +0.002 s against the reaper's own 0.000 to 0.010 s. The reaper's cutime and
    cstime grew by 2.07 s.
  - So a reap moves a zombie's CPU into the reaper's process accounting, never into or out of C. The decision measured 20 reaps;
    this is 200.
- **The step rows.** Every `bg_begin` and `step` runs in the tier's bash itself, in `q_run` too, and never in a command
  substitution or a pipeline. A step root's parent is therefore that bash while the tier runs, so no adopted process is in a step's
  tree and no reap can touch one. Check 7 (the normal end, byte for byte main's) and check 6 (the limit's rows) pass.
- **The tier's bash.**
  - Today the exclusion `process.pid() == tierPid` comes before the reading and the reap, and the parent-field check repeats it.
  - Without the exclusion, JDK 21's reaper thread gets ECHILD, and `Process.exitValue()` then reads 0: a failed tier would pass the
    gate. Plant `tier` shows it.
  - The builder's check (d) passes on that plant in 3 runs of 3. The JDK's thread is already blocked in `waitpid` on the bash and
    takes its status first, so (d) holds the decision's form but cannot see this plant. Check 13 makes the race deterministic.
- **The ends.** With the branch's supervisor, checks 1 to 10 pass (the walk, the running leader, names, the limit's table, the
  normal end, the prelude's rows, the quiet CPU), and so does check 14. My own run of `scripts/gate.sh --self-test` reads 257 of 257
  ok, the builder's four new lines among them.
- **Zombie readings are final for a group that has ended.** A zombie's `stat` gives the same ticks as the process's own reading
  just before its exit: 0 / 0 at 10 ms, 4 / 4 at 50 ms, 29 / 29 at 300 ms. Its CPU is in fields 14 and 15 until the reap.
- **`daemonSample` now `throws Throwable`.** Only `invokeExact` adds a declared throwable, and the native `waitpid` throws nothing.
  Every runtime exception of the loop is still caught, so a missing reading skips the rest of that sample only.
- **Check 13 in future containers.** It needs ptrace of a child. Yama scope 1 allows it here, and so do the perimeter profiles of
  `containers/`: seccomp allows `ptrace` from kernel 4.8, and AppArmor allows `ptrace (trace,tracedby,read,readby)` within the
  profile.

### What the change means for a tier far longer than a gate (C1's deep run)

- **Process slots.**
  - On the branch the supervisor's zombies never passed 10 at a reading: at 50 orphans a second for 120 s (6,000), and at 15 a
    second (1,800).
  - Main's held every one: 6,000 and 1,800 at the end.
  - A deep tier's slots are therefore bounded by its live processes and by those that ended in the last period. Main's
    zombies would reach the container's `pids.max` of 38,224 after about 13 minutes at 50 a second, or after hours at a gate's rate
    (decision item 8).
- **The walks' cost.**
  - On the branch the supervisor's CPU per 30 s is flat: 1.13 then 1.07 s at 50 a second, 0.72 then 0.64 and 0.88 then 0.54 at 15.
  - Main's grew from 9.8 to 14.8 CPU s per 30 s at 15 a second. At 50 a second it filled one core by about 1,500 zombies, and then
    its CPU per window stopped growing: that is why check 16 runs at 15.
- **What still grows with the tier's history.**
  - `stepSample` reads and parses the whole `records` file every 200 ms (decision item 4's table). It grows with step events, and a
    deep table has about 120 rows, so it stays small.
  - The rest costs per live process, by design: live adopted children's command lines are read at every sample, since there is no
    cache.
- **Pid reuse.** Faster reaping frees pids sooner. Linux allocates pids cyclically up to `pid_max` (4,194,304 here), so no gate or
  deep run reuses one. Identities that matter keep the start time: the daemon row, `processCpu` and `ProcessHandle.destroy`.

### Notes (not findings)

- **N1. The reading and the task count come in the wrong order for a delayed leader.**
  - `daemonSample` reads a child's `stat` and merges it, and only then counts its tasks and reaps.
  - Take a zombie leader whose last other thread ends between those two reads. The reap is then made on a reading taken while that
    thread still ran, and the row loses that thread's CPU since the reading. The decision's "final in state Z" holds only for a
    group that had ended at the read.
  - It takes a preemption of the sampling thread in a window of microseconds, at the moment a delayed leader's last thread ends.
    The row is display only, and C, the steps and the verdict are untouched. `descendants()` has had the same order since
    M5-cpubudget, and the decision names it as the model.
  - Instrumented copies show the effect (`expected/diff-f3.txt`). With a modelled preemption at that point, the branch's order
    loses the leader's last 0.3 s (0.61 s against 0.91). Reading the `stat` again after `tasks(pid) == 1`, then merging and then
    reaping, keeps it (0.93 s).
  - That is a three-line change for whoever next edits the supervisor (M5-T7d changes this file). It is not asked of this branch.
- **N2. The decision's form of Z4 (b) with this set as the stage is noisier now.**
  - I ran `orphans.sh <n> M5-cpubudget` in three pairs. They read +1.28, −0.37 and +0.23 CPU s, against the builder's −0.04 before
    checks 11 to 14.
  - The new check 11 starts 1,500 processes inside the stage. The outer supervisor's step walk reads them for a few seconds, so
    the window at n = 0 alone spreads from 1.7 to 3.3 s.
  - The supervisor's own CPU also holds its JIT threads. With the 40 s stand-in stage at a load below 1, pairs differ by −0.08 to
    −0.18 s, and the reaping's JIT finishes sooner at n = 1,500.
  - Check 15 therefore runs the stand-in. Whoever reads (b) by hand on a real set should read more than one pair. The bound itself
    is the decision's and is not changed.
- **N3. The set's cost.** The gate form is 35.0 CPU s alone; checks 11 to 14 are 8.8 of it. In gate.sh's own timed stage it reads
  33.9 to 36.2 at n = 0 and at n = 1,500, where it was 32.8 to 40.4 on main's supervisor. The set is already in
  `TIMED_REVIEW_SETS`. Its key moves with this step, so the merge gate runs it.

### Routing

Nothing for the builder. N1 and N2 are for an architect session. Next: `ops/finish M5-cpubudget-f3` (the operator's merge gate),
then C1's step 2, which waits for this merge.

**Runs**, all in the foreground, one at a time, on the container's four cores with nothing timed beside them; no `make gate`:
- `run.sh .`: all pass, 35.0 CPU s, 48.7 s of wall.
- `run.sh --deep .`: all pass, 95.3 CPU s, 375 s of wall. The host's load was 30, from outside, when it started.
- `scripts/gate.sh --prove-reads M5-cpubudget`: passes, 54.5 s of wall.
- `scripts/gate.sh --self-test`: 257 of 257 ok, 116 s of wall.
- Six `orphans.sh` runs with the set, six with the stand-in stage, and the plants: about 25 minutes of wall in all.
- `make t0` in the commit hook.

## Request (builder, 2026-10-11)

Diff range: `main...M5-cpubudget-f3` (main at `e870a9fc`, implementation `148991bd`).
Implements `plan/M5-tasks.md`, Follow-ups, M5-cpubudget-f3 Z1/Z2;
decision "M5-cpubudget-f2", items 2–6; PLAN §10.3 item 8; docs/testing.md §7.

Builder acceptance is complete. The unchanged full self-test passes all 257
assertions on CPUs 0–3, including the three previously failing assertions and
all four new checks. Foreground before/after orphan measurements pass: changed
n=0/n=1500 supervisor CPU 1.19/1.15 s, growth -0.04 s <= +1 s, and exactly
zero supervisor zombies after both stages. Main's baselines were repeated
without confinement: 1.37/24.75 CPU s, 3/1503 retained zombies.

The single foreground gate passes, exit 0: W326.8/1800 s, C/f830.4/2400.0 s,
Q4, f1.00, all steps and 81 review rows ok, no cap failure or cancellation.
The residual "the gate's own shell" row is 107.8 CPU s beside historical 830.5.
Historical failures and the scratch baseline's setup failure remain recorded;
no comparison, budget, quota, affinity, probe or cleanup limit changed.

The supervisor reaps each adopted zombie with one task at its next accounting
sample, after its daemon reading. It excludes the tier's PID, checks its own
PID in the parent field, uses `waitpid(pid, WNOHANG)`, and preserves zombie
leaders whose workers still run. Cleanup and step CPU accounting are unchanged.
No trusted path or fixture changed.

The reviewer step must attack each clause with a deliberately broken version:

- Allow a reap to take the tier's Bash process (remove its exclusion or use
  a wait over all children); require its declared nonzero exit to survive.
- Reap before the daemon's final stat reading, or omit that reading; require
  its PID/start-time identity to retain all final CPU, with no reused PID read.
- Reap a zombie leader while workers still run; require the group to remain
  alive until its last thread ends and then be reaped at the next sample.
- Treat a reaped process as live, or a live/unreadable process as reaped;
  require cleanup to finish for the former and retain/end the latter.

Add Z4(a), at fixed n, to review/M5-cpubudget's gate portion and Z4(b) under
`--deep`. Run that set alone, with `--deep`, and with
`bash scripts/gate.sh --prove-reads M5-cpubudget`, as the task specifies;
no reviewer gate. The builder's development copy omitting zombie daemon
readings is caught, but does not substitute for these independent attacks.
Then the operator's `ops/finish M5-cpubudget-f3`, before C1's step 2.

Evidence: [builder note](../notes/m5-cpubudget-f3.md),
[full continuation self-test](../notes/m5-cpubudget-f3-data/continuation-self-test.log),
[gate table](../notes/m5-cpubudget-f3-data/continuation-gate.table),
[gate output](../notes/m5-cpubudget-f3-data/continuation-gate.log),
and [milestone run record](../runs/M5.md).
