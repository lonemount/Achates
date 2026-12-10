# M6-T3b: lane-T gate after the activation, before round 2

2026-10-21. This continuation checks the committed activation, merges main,
records rule 5 separately, and runs the post-activation gate once in the
foreground. A red is recorded with its owner; no repair or gate rerun is
part of this session. Round 2 and the affected deep remain later steps.

## Preconditions and merge

First checks: `nproc` 4; `cpuset.cpus.effective` `0,2,4,6`.
Starting HEAD `8d0a45bdf` commits the required triage line, “M6-T3b triage,
the activation done; the gate on lane T, then round 2”. Its committed
`docs/runs/M6-T3b-act/evidence.txt` records 12,477 judged and passed, zero
pending/fail; 1,969 equal stored results, none different, stale or missing.
The activation removed exactly twelve group-D waiting lines and wrote its
Done line. All four dry-run mismatch repairs precede it.

Main advanced from merge base `0b85f44a9` to `56ca80397`.
`git merge-tree --write-tree --name-only HEAD main` returned exit 0 and
only tree `5e7e13e72c0f133977c9257edf2cb27ee30cb7c9`, with no conflict.
`git merge --no-commit main` merged cleanly; the index equalled that
preview tree. Commit **`92d1f27c0`** preserves the automatic merge, whose
only changed path is `agents/models.toml`. No governance file was authored
or resolved in this session.

Before that commit, the required foreground command
`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`
passed, exit 0, W2.482 s, quiet, no MutationNativeTraceTest stop.
The commit's mandatory hook `make t0` passed: total ok, W8.1/180 s,
C9.6/f1.00, judged 9.6/240 CPU s, Q4/1. No other timed command ran beside
it in this session; no bypass or rerun.

[Root result](m6-t3b-post-activation-lane-t/merge-root.json),
[commit result](m6-t3b-post-activation-lane-t/merge-commit.json),
[hook output](m6-t3b-post-activation-lane-t/merge-commit.log.gz).

## Separate rule 5 reading

Read `git diff main -- STATUS.md`: 215 additions and twelve deletions.
The additions are this branch's task and validation history, findings,
answered routing and activation Done line. The deletions are the twelve
activated group-D waiting lines. Main changed no STATUS line since merge
base `0b85f44a9`, so no main-deleted line was restored by the union driver
and no cleanup is needed. The reading and lane-T claim are committed
separately before the gate.

[Exact STATUS diff](m6-t3b-post-activation-lane-t/status-after-merge.diff),
[comparison](m6-t3b-post-activation-lane-t/rule5-reading.json).

The required item 11 root command ran once in the foreground after this
STATUS edit: PASS, exit 0, W0.471 s, quiet, no MutationNativeTraceTest stop.
[Result](m6-t3b-post-activation-lane-t/rule5-root.json). The normal hook
make t0 decides this separate reading commit.

The separate reading commit is **`d795a8556`**. Its mandatory hook `make
t0` passed: total ok, W6.3/180 s, C7.7/f1.00, judged 7.7/240 CPU s,
Q4/1. [Commit result](m6-t3b-post-activation-lane-t/rule5-commit.json),
[hook output](m6-t3b-post-activation-lane-t/rule5-commit.log.gz).

## One foreground gate: green

The only `make gate` ran on clean tracked commit **`d795a8556`**, from
20:28:59 to 20:34:21 UTC: **PASS, exit 0**, all **142 check rows / 119
review sets ok**, 62 memoized rows. No failed row, cap failure, cancelled
step, wall-limit end or rerun.

```text
total ok wall=321.4 budget=600 limit=1800.0 C=964.4 f=1.00 judged=964.4 Q=4/1 S=2400.0
```

The gate meets its 600 s wall budget, 1,800 s wall limit and 2,400 CPU s
share. Its own probe readings and table, rather than the wrapper's wall
clock (W321.943 s), are authoritative. Lane T: nproc 4, cpuset `0,2,4,6`,
CPU quota `400000 100000`, memory 7,516,192,768 bytes (7 GiB). Host 1-minute
load 2.57 before the gate and 8.24 after it. No other timed command ran
beside it in this session.

All 1,969 IR and manifest goldens and 10,175 Lean modules compare equal.
`evidence --all`: 12,477 judged and passed, zero pending/fail, 87 expected
stops, 10,146 differential results read; all 1,969 stored results equal,
none stale, different or missing. All 119 review sets pass, including the
three after-dry-run repairs and this task's round-1 set.

[Full table and probe readings](m6-t3b-post-activation-lane-t/gate-table.txt),
[output](m6-t3b-post-activation-lane-t/gate.log.gz),
[command result](m6-t3b-post-activation-lane-t/gate.json),
[preflight](m6-t3b-post-activation-lane-t/gate-preflight.json).

## Handoff

The task's result moves to Done this milestone, under “M6-T3b · gate green
on lane T after the activation; round 2 next”, with the full gate table.
The old Tasks in progress block is retained in the
[session history](m6-t3b-post-activation-lane-t/status-history.md).
The existing activation Done line is superseded by the green-gate line.
Its twelve waiting lines stay removed and no golden, stored result, fixture,
product code or review set is edited in this continuation.

The review keeps first line `status: approved` (round 1), as the specific
continuation brief requires, diff `main...M6-T3b`, and records this gate and
the full table under “Step after the dry run”. Round 2 is next; this session
adds no round-2 verdict. The affected deep and operator finish remain later
steps. The module acceptance and R6 planting check passed in the original
implementation session; no trusted source changed here.

The builder-trusted allowlist excludes `docs/runs/**`. The canonical run
record is here; a [ready insertion patch](m6-t3b-post-activation-lane-t/runs-entry.patch)
ports the output and timings to `docs/runs/M6.md` for triage. All authored
changes stay within the role's allowlist; main's automatic merge is kept.

The required item 11 command ran once in the foreground after the final
STATUS edit: PASS, exit 0, W0.601 s, quiet, no MutationNativeTraceTest stop.
[Result](m6-t3b-post-activation-lane-t/final-root.json). All three actual
root commands and both earlier hooks passed, so no M6-flake3 occurrence is
added. The normal mandatory make t0 hook still decides this result-record
commit. The full table was checked in both STATUS and the review document;
its first line and diff/spec references were verified, group D has no
active waiting line, and the triage insertion patch passes git apply --check.
