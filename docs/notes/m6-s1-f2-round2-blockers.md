# M6-S1-f2 round-2 repair: role and fixture dependencies

2026-10-20, builder-trusted, branch `M6-S1-f2`, starting at `bd5b5d068`.
Lane T: four CPUs (`0,2,4,6`), cgroup quota `400000 100000`.
The review is rejected at round 1; no round-2 request is made here.

## Scope inspected

Read `CLAUDE.md`, `STATUS.md`, `plan/M6.md`, `plan/M6-tasks.md`,
`agents/builder-trusted.md`, `agents/paths.toml`, the latest twenty commits,
PLAN sections 3, 4, 6, 7, 8, 10 and 11, and M5's eighteenth note (Ξ1–Ξ3).
Read the rejection, all files of `review/M6-S1-f2`, the three implicated
self-test scripts, the relevant supervisor implementation, and
`review/M6-flake2-f1`'s pin extractor, runner and README.

## Required role

The supplied session explicitly selects builder-trusted. Its allowlist in
`agents/paths.toml` contains neither `scripts/gate.sh`,
`scripts/gate-budget-test.sh`, `scripts/gate-table-test.sh` nor
`docs/testing.md`. The plan's M6-S1-f2 heading explicitly assigns this task
to builder (untrusted); the earlier implementation commits use that role.
`GIT_AUTHOR_NAME` and `GIT_COMMITTER_NAME` are both
`agent-builder-trusted` in this session.

Changing an identity or bypassing the path hook would not resolve that
instruction conflict. Requested clarification through the user-input tool;
no answer received yet. No script, role configuration or fixture changed.

## F1 and the existing pins

`GateSupervisor.daemonReading` identifies an adopted daemon by its live
command line and remembers its PID/starttime identity. An unidentified
single-threaded zombie no longer supplies that command line. The test's
`.4`-second sleep cannot establish that identification happened.
`daemonSample` also reaps adopted zombies, so an explicit sentinel protocol
can establish supervisor progress before the worker is released.

This is a test repair, not a reason to loosen daemon CPU accounting. Keep
the worker's positive CPU premise and the final-reading assertion. Any
sentinel protocol must also account for enumeration order: seeing a
sentinel reaped can occur during a sampling pass, before a later member of
that pass is visited. Two sequential sentinel acknowledgments after daemon
adoption can establish that a full earlier pass completed while the daemon
remained alive.

However, `review/M6-flake2-f1/tools/extract.awk` extracts the complete
worker and tier heredocs and the reading-mode assertion block.
Its runner compares each byte against the corresponding `expected/` pin.
The F1 handshake changes the tier's text; changing the observation to a
diagnostic changes the assertions. The round-1 reviewer explicitly records
that these pins require a reviewer's port. The user forbids fixture edits,
and both builder roles also forbid them. No pins, comparisons or extraction
rules were changed or bypassed. A reviewer-owned pin port is a separate
dependency for a green gate after this repair.

## F2 repair needed

Each timer, cancellation and overlap case needs an independent case limit,
including the budget and table interruption modes and the lock handshakes.
At that limit, cleanup must end the case's process tree, and its own check
must print a failure. A limit must not depend on `kill_tree`, `step`'s timer,
the background pool or the supervisor limit being tested: the review's five
plants deliberately remove those mechanisms. Preserve the existing elapsed
bounds and assertion predicates. Account for SIGINT/TERM cleanup of infinite
stand-ins and detached processes, as observation O3 requests. Observation
O1 calls for the second lock caller's actual waiting message before release;
O2 can be addressed by narrowing the sentence in `docs/testing.md` to the
three converted scripts.

## Baseline validation

The unchanged review set is run once, in the foreground:

```sh
{ time bash tests/fixtures/review/M6-S1-f2/run.sh --deep; } \
  > docs/notes/m6-s1-f2-round2-data/baseline-review.log 2>&1
```

The complete output is in the companion data directory. The first attempted
timing wrapper used `/usr/bin/time`, which is absent from this image; it
exited 127 before starting any case. Its output is retained as
`timing-setup-error.log`; the command above uses Bash's `time` keyword.
The run exited 1: W128.770/U13.914/S1.523 s. F1 failed with
`daemon final-us=0` after the supervisor was held 1.033 s. All five F2
controls passed. Each of `serial`, `pool-one`, `no-cancel`, `no-timer` and
`no-limit` reached the outer 120 s timeout (rc 124), without the required
case failure line. Both findings remain open; nothing was retried.

The earlier acceptance line and table were moved unchanged from Done to
Earlier branch validation in `STATUS.md`. They are historical results from
before the rejection; the task is claimed under Tasks in progress.

No gate or new review request is appropriate before the authorized repair
and reviewer pin port. `docs/reviews/M6-S1-f2.md` remains byte-for-byte
unchanged, with `status: rejected (round 1)`. The next implementation must
finish the cases, run their controls and plants, the full self-test and
conformance acceptance, then one foreground gate and request round 2.

Closing explicit `make t0`: PASS, `total ok`, W7.4/180 s,
C8.8/f1.02 = judged8.6/240 CPU s, Q4/1, every row ok. Complete output:
`m6-s1-f2-round2-data/t0.log`. `git diff --check` passes. The normal
pre-commit hook also runs t0; no bypass or role-identity change.
