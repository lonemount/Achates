# M6-flake2-f1: establish the daemon worker's tick premise

Builder, 2026-10-19, branch from triage's `068381d6`, lane L1 (CPUs
8,10). Implements the fix prescribed in `docs/runs/M6.md`, "M6-flake2",
and the person's task brief; PLAN 10.3 item 8 and 11.6 stay unchanged.

Inspection of the generated worker and its callers in
`scripts/gate-budget-test.sh` shows that **all** workers receive a second
argument, the release-file path. Only the daemon receives the third argument
`org.gradle.launcher.daemon.bootstrap.GradleDaemon`. The new burn therefore
uses that marker, after the existing 10000-iteration loop, before `times`
and the report. The 200 plain workers perform exactly their existing work.

The worker reads its own `/proc/$BASHPID/stat` with shell builtins and uses
the existing parser: remove through the final `) `, then array indexes 11
and 12 are utime and stime. The burn ends only after their sum reaches two
ticks. The final report uses the existing fresh stat read. No wall delay,
assertion retry, skip, supervisor change or comparison change is involved.

The reproduction driver is `m6-flake2-f1/run-reading-ten.sh`. It sources
the gate as a library, compiles the unchanged supervisor once with Java 21,
and sources a temporary copy of the self-test whose mode list selects only
`reading`, as triage did. It runs that case exactly ten times, with all three
original assertions, retaining their failures in the driver's exit status.
It logs each result, wall time, load and daemon own/final reading.

Command, run once in the foreground from the repository root:

```sh
set -o pipefail
bash docs/notes/m6-flake2-f1/run-reading-ten.sh 2>&1 | tee docs/notes/m6-flake2-f1/ten-runs.log
```

Exit 0: 10 passed, 0 failed; all 30 assertions passed. Every daemon report
and final row was 20000 µs (`CLK_TCK=100`). Source SHA-256:
`ee67327992ebb7d77bf7bbff42401766b5fe10b70e1fa22f6c3cf69fdd38c9c9`.
The per-run table is in `docs/runs/M6.md`, "M6-flake2-f1".

Before the claim commit, decision M4-S3 item 11's root Gradle command ran
once in the foreground, exit 0, about 204 s, quiet. Ordinary T0 then passed
(W7.8 s, C/f8.8/120 CPU s); the claim's hook T0 passed (W6.1 s,
C/f6.8/120 CPU s). Shell syntax checks and `git diff --check` passed.
After the repair and records, ordinary T0 passed again, exit 0 (W6.4 s,
C7.4/f1.01, judged 7.3/120 CPU s, Q2/1); the final commit still runs its
normal hook.

Per the person's explicit lane instruction, the full self-test (which has
two CPU-0 affinity checks) and `make gate` wait for lane T. The task stays
under Tasks in progress, ready for that continuation, with a review request.

## Lane-T continuation, 2026-10-19

Continued from `20b6b6a1`. Before any timed run, `nproc` was 4 and
`cpuset.cpus.effective` was `0,2,4,6`, as required. The worktree was clean;
no other timed command ran beside either acceptance command. No code,
assertion, comparison, budget, cap or count changed in this continuation.

The full `scripts/gate.sh --self-test` ran once in the foreground,
21:01:39–21:03:18 UTC: **PASS, exit 0, `self-test: all ok`**, 333 top-level
`self-test ok:` assertions. Bash `time`: W99.203 / U48.120 / S18.788 s.
Both CPU-0 checks passed. All three orphan-reading assertions passed;
the daemon's own CPU was 20000 µs and its final retained CPU was 30000 µs.
Host load (1/5/15 min): start 2.48/3.44/2.78, end 1.06/2.73/2.59.
Full transcript: `m6-flake2-f1/self-test-lane-t-run.log`.

The first timing wrapper could not find `/usr/bin/time` and exited 127
before invoking the self-test. Its transcript is retained separately as
`m6-flake2-f1/self-test-lane-t.log`; the actual run used Bash's `time`.

Then one foreground `make gate`, 21:03:23–21:07:22 UTC: **PASS, exit 0,
`total ok`**, all 120 check rows / 97 review sets ok (61 memoized).
The gate table reports W238.7/600 s, C521.6/f1.00, judged 521.6/2400 CPU s,
Q4/1, wall limit 1800 s. No set exceeded its cap; nothing ended by a limit.
Bash command timing: W239.191 / U444.344 / S81.934 s (the gate's whole
container accounting is the budget reading). Host load: start
0.97/2.69/2.58, end 4.22/4.06/3.16. The full transcript is
`m6-flake2-f1/gate-lane-t.log.gz`; the full table is copied into
`docs/runs/M6.md`, "M6-flake2-f1: lane-T acceptance". No second gate.

Goldens: 1910 IR documents, 1910 manifests and 9870 Lean modules equal,
zero failures. Differential: 14189 methods pass, 2805442 rows, zero
mismatches. Evidence: 12312 judged methods pass, zero pending or failed.
The task moves to Done; the reviewer's step remains requested.

Before the continuation commit, decision M4-S3 item 11's root command
`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist` ran once in
the foreground: exit 0, W3.239 s (U0.711/S0.044), 21:08:07–21:08:10 UTC.
Transcript: `m6-flake2-f1/root-gradle-lane-t.log`.

Ordinary `make t0` then passed, exit 0, W6.0 s, C/f7.3/240 CPU s,
f1.00, Q4/1; full table: `m6-flake2-f1/t0-lane-t.log`.
The continuation commit also runs the normal hook; no hook bypass.
