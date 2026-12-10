# M6-runs-f1: generator deferral and acceptance records

2026-10-19, builder, branch `M6-runs-f1`, based on `e63f2d49`.
Implements decision "M6-runs", item 1 (c), and the task's section in
`plan/M6-tasks.md`; tier selection is documented in `docs/testing.md` §7.

`tier_deep` validates `DEEP_GENERATOR` before affected selection or the gate
portion. Unset and empty preserve the existing selection. `later` records
`generator at scale (9999 programs, fresh seed) skipped (LATER)` in whole and
affected deep, including when no generated unit is affected. Other values
return 2. The generator's invocation and the near-miss invocation are unchanged.

The existing stand-in route test now supplies generated and non-generated
affected selections. Twelve new assertions check whole deep and both affected
selections for empty, unset, deferred and invalid settings. Deferral must leave
every other output row byte-equal; each baseline also pins the near-miss command.

Validation on lane S:

- `./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`: exit 0 before
  the claim commit, and exit 0 again after the final `STATUS.md` edit before
  the implementation commit, as the session brief requires.
- Claim commit `3abc10ec`: hook's `make t0` passed, wall 12.3 s, C14.8 CPU s,
  f1.75, judged 8.4 CPU s, Q4/1, S240 CPU s.
- `bash -n scripts/gate.sh` and `git diff --check`: passed.
- `bash scripts/gate.sh --self-test`: once, exit 1. All twelve new assertions
  and the existing mutation-route assertions passed. Full output:
  [self-test.log](m6-runs-f1/self-test.log).

The two failures are existing affinity probes in `scripts/gate-budget-test.sh`
lines 44–49: `the probe JVM flags stay equal under a one-CPU mask` and
`the caller CPU mask cannot raise Q`. Both execute `/usr/bin/taskset -c 0`.
This container's `cpuset.cpus.effective` and `/proc/self/status` allow only
16–19, so taskset fails with `Invalid argument`. Its quota is `400000 100000`
and its memory limit is 7,516,192,768 bytes. No affinity, quota, test or probe
was changed to make acceptance pass.

The task remains in progress. Continue on lane T, where CPU 0 is available:
the complete self-test must pass before the once-only gate and its Done line.
No gate, deep run or review request was made on lane S.

## Lane-T continuation, 2026-10-19

Validation on implementation commit `b4123462`, with only this task's claim
edited in `STATUS.md`. Preflight passed: `nproc` 4,
`cpuset.cpus.effective` `0,2,4,6`, `cpu.max` `400000 100000`, memory limit
7,516,192,768 bytes. Commands ran sequentially in the foreground, with no
other timed command beside them.

- `scripts/gate.sh --self-test`: **exit 1**, 344 `self-test ok` assertions and
  one `self-test FAIL`. All twelve generator-route assertions passed, as did
  both CPU-0 affinity checks that failed on lane S. The deep verdict judge's
  23 checks also passed. Full output: [self-test-lane-t.log](m6-runs-f1/self-test-lane-t.log).
- The sole failure was the existing assertion
  `a daemon ending mid-tier retains its final own CPU in the daemon row`
  (`scripts/gate-budget-test.sh`, line 326). Its worker reported
  `daemon-own-us=0`, and the final row reported `daemon final-us=0`.
  The assertion requires a positive tick-scale worker reading and a final
  reading at least that large. This record does not establish lost CPU:
  the positive-reading premise itself failed. The 200-orphan CPU check and
  the zero-zombie check passed; their row was `own-us=2253000`.
  Host load beside the failure: `5.38 2.58 1.01`. No check, worker, supervisor,
  budget or limit was changed, and the self-test was not rerun.
- `make gate`: **PASS, exit 0**, once, 2026-10-19 15:43:22–15:52:50 UTC.
  All 120 check rows / 97 review sets passed (16 memoized). Wall 567.6 s;
  C1833.4 CPU s, f1.01, judged 1804.5 CPU s against S2400, Q4/1;
  budget 600 s, wall limit 1800 s. No cap failure, cancellation or limit end.
  The full table and probe readings are in `docs/runs/M6.md`, section
  "M6-runs-f1 — lane-T acceptance continuation". Full output:
  [gate-lane-t.log](m6-runs-f1/gate-lane-t.log).
  Start/end load: `4.22 2.65 1.11` / `7.65 8.84 5.38`; periodic readings:
  [gate-lane-t-load.txt](m6-runs-f1/gate-lane-t-load.txt).
- Before this continuation's first commit,
  `./gradlew -q -Pachates.t0=true test :frontend:cli:installDist` ran once in
  the foreground: **exit 0**, quiet. No `MutationNativeTraceTest` stop.

The gate is complete and is not to be rerun to refresh this record. Acceptance
remains blocked by the unrelated supervisor self-test, so the task stays under
"Tasks in progress". A builder follow-up needs to address that check before
the full self-test can be accepted. No trusted path changed on this branch;
no affected deep or review request is required.

## Lane-T continuation after the premise repair, 2026-10-19

The person's new continuation instruction supersedes the previous no-rerun
stop: merge `main`, record rule 5's reading in its own commit, then run the
whole self-test and one gate on the merged tree. The earlier results remain
historical records.

Preflight: `nproc` 4, `cpuset.cpus.effective` `0,2,4,6`, `cpu.max`
`400000 100000`, memory limit 7,516,192,768 bytes. Nothing else timed beside
this task. `main` was `754dccb7`; `git merge-tree --write-tree main HEAD`
reported no conflict, and `git merge main` completed without a conflict.
`git diff main -- STATUS.md` after the merge added only this task's claim:
no line removed by main came back, and the header is main's. The claim now
records this continuation. This commit records that reading separately from
acceptance; the hook still runs its normal `make t0`.

After the claim edit, item 11's root command ran once in the foreground:
`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`, **exit 0**,
quiet (22:41–22:43 UTC). Transcript:
[m6-runs-f1/root-gradle-merged-lane-t.log](m6-runs-f1/root-gradle-merged-lane-t.log).

### Acceptance complete on `5ddd6347`

The standalone rule-5 reading commit's normal hook passed T0: W16.9 s,
C10.2/f1.03, judged 9.8/240 CPU s. No removed status line needed deletion.

Commands ran sequentially in the foreground, with nothing else timed beside
this task, on the same lane T preflight above:

- `scripts/gate.sh --self-test`, 22:44:11–22:45:39 UTC: **PASS, exit 0**,
  `self-test: all ok`, all **345 top-level assertions** passed, including
  the twelve generator-route assertions and both CPU-0 affinity checks.
  The deep-verdict judge's 23 checks passed. The formerly failing daemon
  assertion passed: own CPU 20000 µs, retained final CPU 20000 µs;
  zero orphan zombies, orphan own CPU 2434000 µs. Bash timing:
  W87.666 / U44.759 / S6.940 s. Start/end load (1/5/15 min):
  5.67/6.23/9.07 and 6.33/6.20/8.81. Full transcript:
  [self-test-merged-lane-t.log](m6-runs-f1/self-test-merged-lane-t.log).
- `make gate`, 22:45:43–22:52:30 UTC: **PASS, exit 0**, `total ok`,
  all **122 check rows / 99 review sets** ok, 20 memoized. W406.4/600 s,
  C1196.5/f1.00, judged 1196.5/2400 CPU s, Q4/1, wall limit 1800 s.
  No failed row, cap failure, cancellation or limit end; no second gate.
  Bash timing: W406.996 / U982.111 / S137.236 s; whole-container accounting
  in the table is the budget reading. Start/end load (1/5/15 min):
  6.14/6.16/8.78 and 5.61/8.04/8.88. During the gate the observed one-minute
  load included 9.36 and 13.47; active test subprocesses continued.
  Evidence: 12312/12312 pass, zero pending or failed. Full transcript:
  [gate-merged-lane-t.log.gz](m6-runs-f1/gate-merged-lane-t.log.gz).
  The complete table and probe readings are also in `docs/runs/M6.md`,
  "M6-runs-f1 — acceptance after merging main".

The task moves to Done. `git diff --name-only main...HEAD` contains no trusted
path, expected fixture, proof regression or bridge change; no affected deep or
review request is required. No implementation, assertion, comparison, budget,
cap, input count or fixture changed during this continuation. The person's
explicit new instruction authorized the self-test and one gate on the merged
tree; the earlier lane-S and lane-T results remain above.

After the final `STATUS.md` edit, item 11's root Gradle command ran once
in the foreground, 22:53:21 UTC: **exit 0**, W0.527 / U0.582 / S0.045 s.
Transcript: [root-gradle-done-lane-t.log](m6-runs-f1/root-gradle-done-lane-t.log).
`git diff --check` passed. The final commit uses the normal T0 hook.
