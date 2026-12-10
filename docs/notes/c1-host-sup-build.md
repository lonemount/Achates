# C1-host-sup: identify a daemon first seen with a zombie leader

Builder, 2026-10-13, branch `C1-host-sup`, starting at triage's
`8fde341f`. Implements the task brief and STATUS's C1-host-sup finding
(PLAN §9.6 and §10.3 item 8). The branch's only implementation change is
`scripts/GateSupervisor.java`; triage's pin is unchanged.

All commands run in the foreground on NEW (`wy-home-dual`), with
`Cpus_allowed_list=8,10`, `cpuset.cpus.effective=8,10` and
`cpu.max=200000 100000`. Cores 0,2,4,6 remain reserved for M5-mutdeep-f2.
No resource setting, probe, budget, cap, wall limit or verdict changes.
No wait for host load, no builder gate, no push. The task brief explicitly
reserves the gate for the operator's `ops/finish` on the fast cores between
the other builder's timed steps.

## What /proc retains and why this identifies the class

The normal identification remains an exact NUL-separated argument equal to
`org.gradle.launcher.daemon.bootstrap.GradleDaemon` in the leader's cmdline.
For an unknown identity whose leader is `Z` and whose cmdline is empty, the
supervisor now reads `/proc/<pid>/task/<tid>/cmdline` for the other tasks.
A surviving task exposes the process's shared arguments even after the
leader has lost its memory mapping. The same exact argument is required;
neither a thread name nor adoption alone identifies a daemon. A task that
exits during the walk is skipped so the remaining tasks can be tried.

Observed on this kernel with a diagnostic copy compiled only in `/tmp`:
the immediate pin's leader state was `Z`, its cmdline length was zero,
and task 21336's stat state was `R`. That live task's cmdline ended in
`immediate <temporary-directory>/own org.gradle.launcher.daemon.bootstrap.GradleDaemon`.
The diagnostic copy only appended these observations on the fallback read;
it was never installed or substituted for a hook. Its pin also exited 0,
both rows 290000 us against 29 ticks. Raw observation: `c1-host-sup-data/proc-evidence.log`.

The existing parent check (`ppid == SELF.pid()`), identity (`pid:starttime`),
maximum tick merge, final reading before reap, task-count cleanup checks,
signals, timers and renderer are unchanged. Once a daemon has been identified,
its cached identity keeps the final reading even after every thread exits.
The judged CPU remains the cgroup's `usage_usec`; this repairs only the
displayed daemon row. Accounting read failures still cannot decide a verdict.

## Reproduction and focused acceptance

Both supervisors compiled with the pinned Java 21, using the review runner's
flags (`--release 21 --enable-preview`, one active processor, SerialGC,
TieredStopAtLevel=1 for javac). No fixture was changed.

```sh
bash tests/fixtures/regression/C1-host-sup/daemon-leader-first-seen-dead.sh . <classes>
bash tests/fixtures/review/M5-cpubudget/tools/reap.sh --only 12 . <classes>
bash tests/fixtures/review/M5-cpubudget/run.sh .
```

| Pin | Immediate row us / own ticks | Delayed guard row us / own ticks | Exit |
|---|---:|---:|---:|
| Before (`8fde341f`) | 0 / 29 | 290000 / 29 | 1 |
| Fixed (`2990327b`, uninstrumented) | 290000 / 29 | 290000 / 29 | 0 |

Six successive focused runs on the uninstrumented fixed supervisor all
exited 0. `--only 12` also runs all check-11 census assertions: every run
kept the live leader, reaped ended orphans, and ended cleanup successfully.
CLK_TCK is 100; comparisons use the fixture's unchanged exact inequalities.

| Focused run | Daemon row us | Own ticks | Command wall s | User s | System s | Exit |
|---|---:|---:|---:|---:|---:|---:|
| 1 | 880000 | 88 | 4.258 | 2.147 | 1.742 | 0 |
| 2 | 880000 | 88 | 4.233 | 2.161 | 1.727 | 0 |
| 3 | 900000 | 90 | 4.243 | 1.956 | 1.546 | 0 |
| 4 | 890000 | 89 | 4.258 | 2.190 | 1.713 | 0 |
| 5 | 880000 | 88 | 4.276 | 2.110 | 1.789 | 0 |
| 6 | 870000 | 87 | 4.243 | 2.165 | 1.771 | 0 |

Command timings are Bash `time` readings, not judged tier C; adopted orphans'
CPU is checked through the fixture's own tick reports. Full logs are in
`c1-host-sup-data/check12-<n>.log`.

## Whole review set and commits

Three successive whole gate-form runs (`run.sh .`, checks 1 through 14)
all exited 0 and printed `M5-cpubudget review: all checks pass`. Each run
compiled the committed, uninstrumented supervisor itself. The expected
`total FAILED` lines inside the log are assertions about abnormal stand-in
tiers, not failures of the review set. All normal rendering, exit-code,
cleanup, limit and no-verdict assertions pass unchanged.

| Whole run | Check 12 row us | Own ticks | Command wall s | User s | System s | Exit |
|---|---:|---:|---:|---:|---:|---:|
| 1 | 870000 | 87 | 44.349 | 17.917 | 6.899 | 0 |
| 2 | 890000 | 89 | 44.426 | 17.584 | 6.440 | 0 |
| 3 | 880000 | 88 | 44.432 | 17.742 | 6.877 | 0 |

Thus check 12 passed nine consecutive times: six focused runs and three
whole gate-form runs. No acceptance run failed or needed a retry. These
are the gate form, not the separate `--deep` form. Raw whole-set output
and command timings: `c1-host-sup-data/whole-<n>.log`.

Before the implementation commit, foreground `make t0` passed:
W4.2 s, C/f4.7/120 s, Q2/1, f1.00. The normal hook passed again:
W4.3 s, C/f4.7/120 s, Q2/1, f1.00. Implementation commit `2990327b`
has `Role: builder`. No trusted path changes and no review request is needed.

The implementation hash is
`ebf55bce0b5071f8b2851b87df7dff0412a15587bbc779ca5866ac2269b55e69`.
The pin's hash is
`2c4f9ec3ecf1128fe3e29095e60f1f72ad8f18480805a950a220e5e8fe424604`,
equal to its hash at triage's `8fde341f`. The only changed implementation
lines are daemon identification and its exact-argument helper. STATUS moves
the builder task to Done; the operator's fast-core merge gate remains required.

Final foreground `make t0` before the record commit also passed: W4.1 s,
C/f4.6/120 s, Q2/1, f1.00, every row ok. Raw table:
`c1-host-sup-data/record-t0.log`. The record commit runs the normal hook again.
