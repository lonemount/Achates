status: approved

Diff range: `main...M6-flake2-f1`. Repair base: `068381d6` (triage's
M6-flake2 record); implementation scope: `scripts/gate-budget-test.sh`'s
generated daemon worker, with notes, run records and STATUS updates.

Implements `docs/runs/M6.md`, "M6-flake2", its prescribed fix by
construction, and the person's M6-flake2-f1 brief. PLAN 10.3 item 8 and
11.6: no budget or comparison changes.

Review the daemon-only marker, the own-stat utime+stime threshold of two
ticks before reporting, the unchanged assertion and supervisor, and the
unchanged loop for the 200 plain workers. Every worker already receives
the release file as its second argument; the daemon alone has the third
argument with the Gradle daemon marker.

Verification: reading case alone, exactly ten runs on CPUs 8,10, **10/10
PASS**, all three original assertions in every run. All daemon own/final
readings were 20000/20000 µs. Each result, wall time and load is recorded
in `docs/runs/M6.md`, "M6-flake2-f1"; complete output and reproducible
driver: `docs/notes/m6-flake2-f1/`. The driver only selects the existing
reading mode; it changes no assertion or worker. The root foreground
Gradle command passed before the claim commit; T0 passed normally and in
its commit hook.
After the repair and records, ordinary T0 passed, W6.4 s, judged
7.3/120 CPU s, Q2/1; the final commit runs the normal hook as well.

Lane-T continuation completed on `20b6b6a1`, 2026-10-19, nproc 4,
cpuset 0,2,4,6: the whole `scripts/gate.sh --self-test` passed, exit 0,
333 top-level assertions, W99.203 s, including both CPU-0 checks and the
daemon CPU assertion (own/final 20000/30000 µs). Then one foreground
`make gate` passed, exit 0, total ok: 120 check rows / 97 review sets ok,
61 memoized, W238.7 s, judged CPU 521.6/2400 s, f1.00, Q4/1; no cap or
limit failure. No other timed work beside either command, no second gate.
Full table and timings: `docs/runs/M6.md`, "M6-flake2-f1: lane-T acceptance";
notes and transcripts: `docs/notes/m6-flake2-f1.md` and its directory.
The Done line records acceptance. This file still requests the task's
reviewer step.

Continuation commit checks: the required root Gradle command passed once
in the foreground (exit 0, W3.239 s); ordinary T0 passed (exit 0, W6.0 s,
judged CPU 7.3/240 s). The commit runs its normal hook.

## Review, round 1 (reviewer, 2026-10-19): APPROVED, no finding

Range read: `main...M6-flake2-f1` on `eef74e86`. Code: the 9 lines in `scripts/gate-budget-test.sh` (`git diff --stat`
over `scripts/`, `frontend/` and `lean/` shows only that file). Records: `docs/runs/M6.md`, `docs/notes/m6-flake2-f1*`,
STATUS.md and this file. Spec read: `docs/runs/M6.md`, "M6-flake2" (the classification and the fix it prescribes);
PLAN 10.3 item 8 and 11.6; the supervisor's daemon reading (`scripts/GateSupervisor.java`, `daemonReading`,
`daemonSample`, `daemonTable`), unchanged. No golden, no `docs/promise/**`, no Lean, no `assumes` word. The tier, the
three assertions, the supervisor and the plain workers are byte for byte the base's. The merge with today's `main`
(`53511791`) is clean (`git merge-tree`), and `main` has not touched `scripts/` since the base.

**Property.** The stand-in daemon (the worker started with the third argument
`org.gradle.launcher.daemon.bootstrap.GradleDaemon`) reports its own `/proc/<pid>/stat` utime+stime only once that sum
is at least two ticks. So the case's assertion "a daemon ending mid-tier retains its final own CPU in the daemon row"
(`daemon > 0 && final >= daemon`, unchanged) cannot fail on its premise. The burn ends on every Linux host. The 200 plain
workers run what they ran. The assertion still fails a supervisor that loses the daemon's final CPU.

**Fixtures filed:** `tests/fixtures/review/M6-flake2-f1/`. It holds `run.sh [--deep] [<root>]`, `reads` (11 `path`
lines under `scripts/`, proven by `scripts/gate.sh --prove-reads M6-flake2-f1`: "passes with only what it declares"),
`README.md`, `tools/{extract.awk,premise.py,case.sh,slack.py}` and `expected/{worker,worker-base,tier,assertions}.txt`.
No file carries the marker. It costs about 14 CPU s in the gate form (13.8 in the gate below, judged 13.2) and 46 CPU s
with `--deep`. It has no wall-clock judgement, so it is not timed.
1. Pins: the worker is the reviewed text; the tier and the reading-mode assertions are the base's text; the worker
   without the daemon's block is the base's worker (the plain workers are unchanged).
2. The premise, outside the supervisor (`premise.py`). The root's worker runs as the daemon: release after 0.2 s,
   RLIMIT_CPU 1 s, its zombie's stat read with `waitid` WNOWAIT before reaping. It exits 0 and reports at least 2 ticks
   with its own pid, and its zombie's utime+stime holds the report: 8 of 8 runs (40 of 40 with `--deep`). Its rtime is
   21 to 30 ms. `main`'s worker: 0 of 8 (rtime 13 ms, 0 or 1 tick).
3. Plants of the worker. **children** (the burn on cutime+cstime) never ends and is cut by SIGXCPU at 1 CPU s (gate
   form). With `--deep`: **one** (threshold 1), **after** (the burn after the report) and **second** (keyed on
   `${2:-}`) each hold in 0 of 8 runs.
4. Control: the case alone (mode list cut to `reading`, nothing else rewritten) on the root's supervisor. The daemon
   assertion passes, own/final 20000/20000 µs (3 of 3 with `--deep`). On `main`'s scripts it fails with own 0 and
   final 0: the flake.
5. Plants of the supervisor, one line each. **first** (the row keeps its first reading) and **zero** (the row is
   written as 0) make the case's daemon assertion fail (gate form). With `--deep`: **nozombie** (the zombie's reading
   dropped) fails 5 of 5, and **ownless** (fields 14 and 15 dropped from the row) fails 3 of 3.

Red on a scratch root of `main`'s `scripts/`: checks 1 (worker), 2 (0 of 8), 3 (the plant has nothing to apply to)
and 4 (own 0, final 0) fail.

**What I tried that did not break it.**
- A worker that reports below the premise. The report re-reads the same fields after the loop. /proc's utime and
  stime come from `cputime_adjust` over the shared `signal->prev_cputime`, so each is monotonic for every reader, and
  the report cannot be below the loop's last reading. The supervisor's zombie reading is at least the report: check 2
  and the case control. The marker is matched exactly; plain workers have two arguments, and the exit mode starts no
  daemon.
- A loop that cannot end. The loop forks nothing (builtins and here-strings in bash 5.2), so its own runtime grows. The
  tick sum is at least floor(runtime / 10 ms) - 1, so the loop ends by about 30 ms of CPU. A burn on fields that never
  move is cut at 1 CPU s in check 3; in the case, the supervisor's 180 s t0 limit would end it.
- A host where 2 ticks is not reachable. `USER_HZ` is 100 on Linux. Utime is set to the runtime when no tick has
  sampled the task, so nohz_full or virtual accounting does not stop it. CPU quotas and load slow it but do not stop it:
  the 40 deep runs and the case runs held at loads 5 to 77 on lane L1.
- An assertion weaker in effect. Its text is pinned. Own moves from 0 or 1 tick to at least 2, so `final >= daemon`
  needs a row of at least 2 ticks where it needed 1. Every supervisor plant above fails it.
- The 12 assertions fewer than M6-runs-f1's failing run (333 against 344 + 1) are that branch's DEEP_GENERATOR checks,
  not on `main` (the two logs' check names compared). The records hold: the ten-run log's source SHA-256 is the file's
  at `20b6b6a1` and `eef74e86`, and the lane-T log reads own/final 20000/30000.

**Observations** (no finding; `README.md` gives the numbers):
- **O1, the children's slack.** The row is fields 14 to 17, which includes the daemon's `sleep` children before the
  release; the worker reports fields 14 and 15. With a long wait before the release, the children's ticks alone reach
  the report, and a row that lost the final reading would pass. By `tools/slack.py` on L1: 1.5 s gives 1 tick, 2 s
  gives 2 or 3 (report 2), 2.5 to 3 s gives 14 to 19. The case's wait (0.4 s plus the start of 200 workers) is about
  0.6 to 1 s here. A traced supervisor read 0 children's ticks in every run, also beside six CPU hogs, and nozombie
  failed 10 of 10. Lane T's record shows a one-tick margin (own 20000, final 30000). This mix of fields is the base's,
  and the change raises the bar. A repair, if wanted, compares like with like (report the same four fields, or burn
  until 2 ticks above the row's reading at the release). That changes the assertion's terms, which this task keeps
  unchanged, so it is for triage or the person.
- **O2.** nozombie can pass legitimately: a live sample after the daemon's last tick holds the final CPU at tick
  resolution, and the daemon stays runnable for about 0.8 s among the 200 workers. So it runs only with `--deep`, with
  a tolerance (at least 4 of 5).
- **O3.** The triage's "same shape beside it": the detached case's burner spins for at least 0.3 s, and `gate.sh`'s
  accounting row check writes a fixed 75000. Neither depends on a short burn.

**Gate** (lane L1, nproc 2, cpuset 8,10, `cpu.max` 200000/100000, with the set in place, untracked; one foreground
`make gate`, detached with a `tail --pid` wait, 22:18:47 to 22:24:38 UTC, load 13.47 → 6.15). **PASS, exit 0,
`total ok`**: 121 check rows ok (57 memoized), 98 review sets. W349.9/600 s, C602.3, f1.00, judged 602.3/1200 CPU s,
Q2/1, limit 1800 s. No set over its cap, nothing ended by the limit. The set's row:

```text
review fixtures: M6-flake2-f1                ok                 16.3   1561.4     13.8     1.04     13.2        12/9ms
total ok wall=349.9 budget=600 limit=1800.0 C=602.3 f=1.00 judged=602.3 Q=2/1 S=1200.0
```

Before the commit, decision M4-S3 item 11's root command
`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist` ran once in the foreground: exit 0, W3.3 s, quiet.
