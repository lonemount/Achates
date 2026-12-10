# M6-T1c: post-activation step (4), resumed after the unsigned cases merge

Builder-trusted, 2026-10-22. Scoped continuation: merge main, separate rule-5
STATUS audit, module acceptance, R12 once, then one lane-T gate. Stop and
record the owner on any red; repair nothing in this session. No API/spec
assumption is added. Prior attempts and round-1 approval remain on record.

## Preconditions, lane and automatic merge

Started clean at `6deb0e664`. First verified committed activation
`bed3dc3de`: `docs/runs/M6-T1c-act/evidence-all.txt` records 12,551/12,551
methods pass, 1,989 saved results equal, zero stale/missing. Reviewer's
step (1) `629eda8c9` / `cb5dd5cf2`, builder-trusted's step (2) merge
`2ce93dcd1` / `22fd8b537` and reviewer's step (3) `3f90831a0` are committed
ancestors. Read STATUS, M6 plan/tasks, branch history, earlier task/merge/
key-anchor/step-(4) notes, the review request and PLAN 3, 4, 6, 7 and 8.

Lane T: nproc 4, cpuset `0,2,4,6`, cpu.max `400000 100000`, memory.max
7516192768 (7 GiB). Each command runs in a waiting foreground subprocess;
no other timed work is run beside R12 or the gate. No limits, profiles,
counts, comparison, probe or hook settings change.

Main advanced from merged `b527281c6` to `df64c54c3` (Merge unsigned cases),
adding all fourteen conformance case files absent at the prior R12 stop,
and the installed-jar class-path repair. The preview
`git merge-tree --write-tree --name-only HEAD main` exits 0 and prints
only tree `17fd198e509cb51bf1b527f849daf8deb9582a4f`, no file. Automatic
merge commit `808e03a4d` has exactly that tree, no hand resolution or
session-owned changes in the merge.

| Foreground check | Result | Command wall seconds |
|---|---|---:|
| Item-11 root command before merge | PASS, exit 0, quiet | 2.518 |
| Item-11 root command on merged tree | PASS, exit 0, quiet | 164.210 |
| Standalone `make t0` before merge commit | PASS, total ok; tier W8.5/180, C/f10.3/S240 CPU s | 8.965 |
| Merge commit and normal hook T0 | PASS, total ok; tier W6.6/180, C/f8.1/S240 CPU s | 7.226 |

No MutationNativeTraceTest / known native-trace stop occurred.

## Rule 5: separate STATUS audit

Read `git diff main -- STATUS.md`: 78 added lines / 22 deleted lines,
this task's existing progress, reviewer, Done and activation records;
the 21 group-N waiting lines remain removed. Main removed zero STATUS
lines since `b527281c6`, so no union-restored obsolete line exists. All
157 new main lines are retained, no cleanup needed. This reading and
the continuation's claim are committed separately before R12/the gate.
The review request stays `status: requested`, range `main...M6-T1c`.
Round 1's approval and the existing F2 record remain.

Byte-preserving logs and command/head/timing/load/lane metadata:
`m6-t1c-data/post-activation-step4-resume/` (`preflight.json`,
`rule5-audit.json`, the STATUS diff and main changes, `premerge-root`,
`merged-root`, `merge-t0`, `merge-commit`). No affected deep is requested
in this scoped step; it remains outside this continuation.

Audit-commit preparation: required foreground item-11 root command PASS,
exit 0, W0.500 s, quiet; standalone T0 PASS, exit 0, command W6.959 s,
tier W6.4/180 s, C/f8.0/S240 CPU s, Q4/1. No native-trace stop. Logs:
`rule5-root` and `rule5-t0`. The normal commit hook decides this separate
STATUS-audit commit.

## Audit commit and acceptance

Separate audit commit: `86fe3a2c2`; normal hook T0 PASS, W6.5/180 s,
C/f8.0/S240 CPU s, Q4/1, no native-trace stop (`rule5-commit`).
`./gradlew -q :frontend:lift:test :frontend:kotlin:test` PASS, exit 0,
W0.353 s, quiet/up to date. No newly executed module tests are claimed.

R12 **PASS, exit 0**, once in the foreground on `86fe3a2c2`, W420.670 s
(04:08:43.699 to 04:15:44.370 UTC), nothing else timed beside it. Baseline:
80 methods, 139 operations, 4 packages; the prior missing-case notice is gone.
All nine plants complete with zero kept results differing from fresh runs.
The deliberately wrong arithmetic and renamed-operation build errors in the log
are the expected plants; the proof's final line confirms every retained result
matches a fresh run. Load start/end 1.05/5.62 (1-minute); lane T unchanged.

One foreground **`make gate` PASS, exit 0 (`total ok`)** on `86fe3a2c2`,
04:15:53.115 to 04:27:16.158 UTC. All **147 check rows / 124 review sets**
ok, **21 memoized** (126 fresh); no failed row, set over cap, cancellation,
reader refusal or wall-limit end. Tier **W682.5/1800 s**, budget 600 s;
**C2176.9 CPU s, f1.00, judged2176.9/S2400 CPU s, Q4/1**. Wall exceeds
600 s, judged CPU is within its share: green under CLAUDE.md / PLAN 10.3(8),
no rerun. Command W683.041 s. Probe factors 1.00–1.19 across 25 readings;
load start/end 5.57/4.46 (1-minute), 7 GiB, CPUs `0,2,4,6`, nothing else
timed beside the gate.

Conformance: 139 operations, zero failed. Differential: 14,453 methods in
1,403 units, 2,844,277 rows, zero mismatches/timeouts/crashes/errors, 14,273
memoized methods. Evidence: 12,563/12,563 pass; 1,992 saved results equal,
zero stale/missing. All three activated catalog sets and this task's review
set pass. No MutationNativeTraceTest / known native-trace stop occurred.

The gate step is Done; round 2 is next. Review first line remains
`status: requested`, range `main...M6-T1c`, with all implemented sections,
round-1 approval and F2 retained. No affected deep in this scoped step.
No source, fixture, golden, comparison, count, budget, probe or hook was
changed. Full exact logs, metadata, summary and table are in the data
directory. This role cannot edit `docs/runs/**`; the appendable T1 entry
for triage is `m6-t1c-post-activation-step4-resume-run-entry.md`.

## Final record checks

After the last STATUS edit, required foreground item-11 root command PASS,
exit 0, W0.450 s, quiet/up to date; no known native-trace stop. Standalone
foreground T0 PASS, exit 0, command W7.019 s, tier W6.5/180 s,
C8.2/f1.01 = judged8.0/S240 CPU s, Q4/1, all rows ok. These commands run
sequentially; `final-root` and `final-t0` retain exact output and timing/
load/lane metadata. An additional quiet root warm-up before the record
edit also passed (W0.569 s, `before-record-root`).

Checked the review request's unchanged first line/range, Done placement,
and byte-for-byte full gate-table copies in STATUS and under "Step after
the dry run". `git diff --check` passes. The normal pre-commit hook runs
T0 and decides the final record commit. Nothing is pushed.
