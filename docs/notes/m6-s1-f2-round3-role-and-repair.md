# M6-S1-f2: round-3 repair prepared under the supplied role

2026-10-20, builder-trusted, branch `M6-S1-f2`, starting at `025248053`.
The review is rejected at round 2. No round-3 request is made yet.

## Role dependency

The current user prompt explicitly assigns builder-trusted. That role's
allowlist in `agents/paths.toml` excludes `scripts/gate.sh` and
`scripts/gate-table-test.sh`, the two paths the reviewer assigns to the
builder for F4 and F5. `plan/M6-tasks.md`, M6-S1-f2, assigns the task to
builder (untrusted). Both Git author/committer identities are currently
`agent-builder-trusted`.

The previous role resolution in STATUS.md concerned the explicit builder
continuation that repaired round 1. The current prompt again explicitly
selects builder-trusted. Clarification was requested through the user-input
tool; no answer has arrived. No role identity, hook or governance file was
changed. The actual scripts and every fixture remain unchanged.

The concrete repair is `m6-s1-f2-round3.patch` beside this note. It passes
`git apply --check`. A builder continuation can apply it without changing
any fixture, run the task acceptance and one foreground `make gate`, record
the T1 table in `docs/runs/M6.md`, then change the review's first line to
`status: requested (round 3)`, add its validation note and commit as builder.
The current review's rejection and earlier findings are retained.

## F4: distinguish the supervisor's limit from the case limit

The legacy renderer check retains its nonzero-exit and absent-completion
requirements. It additionally requires a `total FAILED, wall-clock limit`
line. `GateSupervisor.java`'s final render supplies that reason when its own
limit fired; the independent case watchdog alone cannot supply it. Thus a
removed supervisor timer is red at the existing 17-second case limit.
No timer, budget or existing comparison is relaxed.

## F5: establish overlap by publication

`bg_begin` records the set's start before launching `probe_ensure`.
`probe_reading` (`scripts/gate-budget.sh`) appends its start/end/CPU record
only after the reading completes. The proposed burn stand-in waits after
its calibrated work until the pool's `probe.log` has a reading or
`probe.fail` has a failure. Its own end therefore follows that publication;
the successful reading overlaps the set regardless of scheduler delay.
The pool path comes from the current tier's `CONTROL/pool`, which
`bg_begin` creates before launching the child.

The wait exits 124 after 20 seconds if neither publication occurs. A probe
that never reports cannot stall the case forever or impersonate a factor.
The four existing assertions, CPU calibration, cap and fake probe's
`sleep 0.05` are unchanged. The latter also preserves the review tracer's
match. The remaining `st_burn_after` sleep concerns a set whose reading is
explicitly taken after completion and establishes no required overlap.

This corrects the earlier census: sampler delay is a measurement, but
requiring that its reading overlap a set is a member of Xi1. The required
order now comes from the publication handshake, not the old `sleep 0.4`.

## Candidate validation

An own private copy of `scripts/` below the companion data directory held
only the two proposed edits. No actual source or reviewer file was edited.
The unchanged review runner was invoked once, in the foreground:

```sh
bash tests/fixtures/review/M6-S1-f2/run.sh --deep \
  docs/notes/m6-s1-f2-round3-data/candidate
```

PASS, exit 0, all 20 top-level checks. W66.247/U36.675/S4.030 seconds.
Log: `m6-s1-f2-round3-data/candidate-review-deep.log`. Lane T: nproc 4,
cpuset `0,2,4,6`, quota `400000 100000`, memory.max 10 GiB as supplied;
no limit changed. Load after the run: 3.25 / 2.68 / 2.99.

F1/F3 controls and forced orders pass, as do all six deep controls.
The held-sampler case passes with four readings held for their full
two-second bound. Each of the six plants produces its required red check:
serial 3 s, pool-one 3 s, no-cancel 10 s, no-timer 10 s,
no-limit/budget-reading 21 s, no-limit/table-legacy 18 s.
All plant anchors apply unchanged. No outer 120-second limit is reached.
Both candidate scripts also pass `bash -n`.

The private candidate is removed after saving the patch and log; it is not
part of the proposed tracked change. Full task acceptance and the real
checkout's gate await application by the allowed role. This candidate
result is not represented as a passing gate or completed task.

Closing explicit `make t0` on the actual checkout: PASS, `total ok`,
W7.5/180 s, C/f9.0/240 CPU seconds, f1.00, Q4/1. Log: companion
`t0.log`. `git diff --check` passes. The normal pre-commit hook is also
required. The earlier round-2 acceptance block and table were moved
byte-for-byte from Done to Earlier branch validation in STATUS.md, so
they cannot be mistaken for acceptance of the still-unapplied repair.
