# M6-T4e — gate after group B's activation, before round 3

Builder-trusted, 2026-10-23. Gate head
`1d58cb37024f38138746ab2f7dcfb4065c93af6c`; main
`25251b89cc8f6aa9e07219e3a834ac963604d010`.

## Preconditions and main audit

The first checks were nproc **4** and cpuset **`0,2,4,6`**. The initial
tree was clean at `70b2914af`. That commit contains triage's exact handoff,
“M6-T4e triage, the activation done; the gate on lane T, then round 3”,
and the committed `docs/runs/M6-T4e-act/evidence.txt`: 12,920 judgments
pass, 2,036 stored results equal, none stale or missing. Thus the gate's
activation prerequisite was met before any timed command.

`git merge-tree --write-tree HEAD main` exited 0, with no conflict.
The required `git merge main` returned **Already up to date**. The local
main ref remains `25251b89c`, merged at `2423938bf`; no newer main commit
or additional merge commit exists in this checkout. Rule 5's reading of
`git diff main -- STATUS.md` found 442 additions (this task's records,
tables and activation Done line) and one removal (its waiting line), with
no line removed by main restored. The audit has its own commit,
`1d58cb370`. Item 11's foreground root command passed, exit 0, W2.469 s;
the ordinary audit hook's T0 passed, W8.0/180 s, judged9.8/240 CPU s.

## One foreground gate

`make gate`, 17:18:42Z–17:25:51Z: **PASS, exit 0, `total ok`**.
Lane T: nproc 4, cpuset `0,2,4,6`, cpu.max `400000 100000` (Q4/1),
memory.max 7 GiB. The tracked tree was clean at the gate's start; no
other timed work was launched beside this session's sequential commands.

All **162 check rows / 139 review sets pass**: 67 fresh review sets,
72 memoized review sets; 73 memoized rows overall. No check failure,
set over cap, cancellation, wall-limit end or rerun. Tier W428.0 s,
budget600, limit1800; raw C1263.0 CPU s, f1.00,
**judged1263.0/2400 CPU s**. Wrapper W428.636 s.

```text
total ok wall=428.0 budget=600 limit=1800.0 C=1263.0 f=1.00 judged=1263.0 Q=4/1 S=2400.0
```

- Quick differential: 19,021 methods in 1,439 units, all pass, 3,838,028
  rows, zero mismatches/timeouts/crashes/errors, all 19,021 memoized.
- Goldens: 2,044 IR documents, 2,044 manifests and 10,515 Lean modules
  equal; no listed file missing or failed.
- Evidence: 12,920 judgments pass, 87 recorded stops, none pending or
  failed; 2,036 stored results equal, none stale or missing.
- Conformance: 139 operations, zero failures. Determinism checks the four
  newly activated source fixtures (6 IR documents/manifests, 21 package
  files) twice; 1,436 earlier fixture passes are retained.
- review/M6-T4e: **6 ok, 0 failed**, W50.9/C30.8 s, f1.12, judged27.4.
  review/M3-T4a: **ok**, W41.2/C29.1 s, f1.11, judged26.2. The updated
  review/M1-S1, review/M4-T2a and review/M6-T1c also pass.

Load samples are the time and raw `/proc/loadavg` at start and end
(1-minute load 1.05 and 7.11). The gate ended before the first 600-second
interval. Fifteen probe readings give factors 1.00–1.15. No
MutationNativeTraceTest stop occurred in the root command, audit hook or
gate. Negative verdicts inside self-tests are their expected planted cases;
all corresponding table rows pass.

Exact output: [gate.log.gz](m6-t4e-round3-gate/gate.log.gz).
Exact table: [gate-table.txt](m6-t4e-round3-gate/gate-table.txt).
[Result/timing](m6-t4e-round3-gate/gate.json),
[row counts](m6-t4e-round3-gate/summary.json),
[preflight](m6-t4e-round3-gate/preflight.json),
[load](m6-t4e-round3-gate/gate-load.txt), processes and the audited STATUS
diff are in that directory. The root command and ordinary audit hook have
their own complete outputs and results there.

## Handoff

STATUS moves the task's completed phases, unchanged, from Tasks in
progress to Earlier branch validation, and records Done with the full
table under “M6-T4e · gate green on lane T after the activation; round 3
next”. Group B's activation Done line remains; no waiting line is added.

`docs/reviews/M6-T4e.md` starts `status: requested`, gives
`main...M6-T4e` and the limited range `aafa0835d..1d58cb370`, and asks for
round 3 on the activation and what followed round 2's approval. Rounds 1
and 2 and every intervening step remain. No product, fixture, golden,
promise or governance repair is made in this continuation.

The task's earlier component acceptance and R6 results remain in
`m6-t4e-boundary.md` and `m6-t4e-writeback-repair.md`; the planned second
dry run is triage's committed `b44fddbcd` (105/105 parts, 139 sets alone
green, 97 affected deepTest cases pass). This session's acceptance is the
once-only gate. No acceptance tier is repeated.

`docs/runs/README.md` reserves the milestone run file to triage. The full
T1 output/timings are here and under the task's STATUS line; adjacent
`run-entry.patch` is an unapplied append-only entry for triage
(`git apply --unidiff-zero`). The ordinary final commit hook must still
pass T0; no hook is bypassed.


After the final STATUS edit, the required foreground command
`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist` **PASS,
exit 0, W0.566 s** (17:30:21Z), quiet and up to date. No
MutationNativeTraceTest stop. Its [output](m6-t4e-round3-gate/root-final.log.gz)
and [result](m6-t4e-round3-gate/root-final.json) are archived. The final
ordinary hook independently enforces `make t0` before committing.
