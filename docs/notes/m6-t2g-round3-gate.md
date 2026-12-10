# M6-T2g: lane-T gate before round 3

2026-10-21, builder-trusted, lane T: nproc 4, effective cpuset
`0,2,4,6`, CPU quota `400000 100000` (Q4/1), memory 7 GiB.
Every long command ran in the foreground, sequentially. No other
timed command ran beside it in this session.

## Prerequisites and rule 5

Checked the lane first. The worktree was clean at `d2397ff7d`;
F4's repair `9b9b99ab1` and its round-3 request `d2397ff7d` were
committed ancestors, and the request began `status: requested`.
The repair and its API reading remain in `m6-t2g-round3.md`.

Current main was `56ca80397`, already an ancestor. Contrary to the
brief's expectation of a newer main, no new merge was necessary:
`git merge-tree --write-tree --name-only HEAD main` exited 0 and
printed only tree `ed895f38fbd270a1e010e12c5f0d2dd238c81319`;
`git merge main` reported `Already up to date.` No conflict,
resolution or merge commit was introduced.

Read the complete `git diff main -- STATUS.md` (406 lines, archived
as `status-rule5.diff.gz`). Only this task's records, earlier gates
and closed CLI handoff differ. No obsolete main line was restored
by the union driver, so no removal was needed. Committed this
reading alone, STATUS only, as `d045f836d` before acceptance and
the gate. Its unmodified hook ran T0 successfully.

## Acceptance and once-only gate

| Foreground command | Result | Wall seconds |
|---|---|---:|
| Required root Gradle command after the rule-5 STATUS edit | PASS, exit 0 | 2.616 |
| Separate rule-5 commit's normal T0 hook | PASS, total ok; C/f9.3/240 CPU s, f1.00 | 7.8 |
| `./gradlew -q :frontend:lift:test` | PASS, exit 0, up to date | 0.364 |
| One `make gate` on `d045f836df2f1083f6534e43d17abe49a4bbdd41` | PASS, exit 0, total ok | 636.9 |

The required root command is
`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`.
The gate's external elapsed time was 637.497 s. Its own table reports
W636.9/600 s, limit1,800 s, raw and judged CPU1,997.0/2,400 s,
f1.00, Q4/1. Wall exceeded 600 s; judged CPU stayed within its share.
All **142 check rows / 119 review sets** are ok, 22 memoized. No
cap failure, check failure, cancellation, wall-limit end or rerun.
The self-tests' deliberate RED/FAILED examples are passing tests of
their judges; the final gate table has no failed row.

The full table is beneath the Done line in STATUS and in
`m6-t2g-round3-gate/gate-table.txt`. The complete gate output is
`gate.log.gz`; preflight checks, command boundaries, exit statuses
and load samples are alongside it. Host one-minute load was 1.63
at start, 11.72 at 600 s, 8.51 at exit (`gate-load.txt`).

`review/M6-T2g` freshly passes (W10.2 s, C9.7 s), as do all prior
gate-stop sets, including `review/M5-T1-f2` (W10.6 s, C8.5 s).
Goldens: 1,956 IR documents, 1,956 manifests, 10,108 Lean modules
all equal, none missing. Fixture build: 2,043 built, 89 waiting
parts, zero errors. Conformance: 125 operations, zero failures.
Differential: 14,340/14,340 methods, 2,829,631 rows, zero
mismatches/timeouts/crashes; all methods memoized. Evidence:
12,428/12,428 pass, 87 stops, 10,119 differential results read.
Determinism and near-miss quick pass. CLI XML records 553 ordinary
and 43 gate-tagged tests, zero failures/errors/skips. The two
native-trace guard tests pass in this gate (W120.552 s). No new
known native-trace stop occurred.

The lift acceptance was up to date. No count is inferred from its
absent XML files; the preceding repair's verified counts remain in
`m6-t2g-round3/module-tests.json`. No module suite was repeated to
recreate reports after a passing acceptance and gate.

## Handoff

STATUS moves the task to Done as `M6-T2g · gate green on lane T;
round 3 next`, with the complete gate table and the repair's
module-only fixture gaps retained. The request's first line stays
`status: requested`, range `main...M6-T2g`, now naming the tested
commit and green result. Every earlier round remains. Round 3 is
the last under PLAN 11.8; the planned affected deep follows
approval, alone or in an approved stack. No affected deep runs here.

This continuation changes records only. PLAN sections 3 and 6,
`docs/ir-spec.md` 2.6 (CP1 to CP4, One reading, Held and not claimed,
P2k, CF3, Stops and their order), and the task's plan remain the
implemented sections. No source, fixture, patch, comparison,
promise or governance file changed. `M6-run-entry.md` in the data
directory is prepared for triage to append to `docs/runs/M6.md`,
outside builder-trusted's path allowlist. `sha256.json` inventories
the evidence.

## Completion checks

After the completion STATUS edit, the required foreground item-11
root command passes, exit 0, W0.565 s. Explicit foreground T0 also
passes: `total ok`, W6.4/180 s, raw C7.9/f1.01 = judged7.8/240 CPU
s, Q4/1; every row ok, no limit end or native-trace stop. The command
results, logs and T0 table are in the data directory. The ordinary,
unmodified commit hook still decides the completion commit.
