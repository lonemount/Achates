# M6-T1c: lane-T checks before round 1, continuation 5

Builder-trusted, 2026-10-21. Scoped to prerequisite checks, a clean main
merge, the separate rule-5 STATUS audit, R12 and one gate. No failure is
repaired in this session; affected deep stays after approval.

## Prerequisites and merge

Starting HEAD `bbf3a50e3c3312f71ec17bf5aa16a75ea35f24f6`, clean.
Verified each required commit is an ancestor: F1 `45a19b77f`, F3 rebase
`e8afd2a6a`, triage `99ca50bde`, reviewer re-pins `3a8caeff9`, F4
`da5f0e096`, post-C1-N1 merge step (3) `6c99c427a`, and the builder's
Kotlin near-miss recipe repair `a7fe2ce44` with hook record `bbf3a50e3`.
Read their STATUS and review handoffs and the recipe repair note: the
independent recipe failure is repaired with the exact comparison kept;
F1/F3/F4 have repairs for round 1 to judge, and only non-blocking F2
remains open. The earlier RunCatalog scratch-build limitation is outside
these gate checks, as the reviewer's re-pin handoff records.

Lane T: nproc 4; cpuset `0,2,4,6`; cpu.max `400000 100000`;
memory.max `7516192768`. No other timed command runs in this container.
Machine and commit evidence: `m6-t1c-data/lane-t5-preflight.json`.

Main advanced since the last merged `17ba31bc2` to
`56ca80397e68c96dd5f09ee7885e38f63b8398d3`. The prescribed foreground
`git merge-tree --write-tree --name-only HEAD main` exits 0, printing
only `251dd95a276c7da48eff808b0bbced3993a328c7`; no conflicting file.
`git merge --no-commit main` succeeds automatically. No inherited
source, fixture, golden or governance file is hand-edited. The STATUS
claim and this record accompany the merge; the rule-5 reading has its
own subsequent commit.

All commands run alone in the foreground. Their complete outputs and
command/timing/load records use `m6-t1c-data/lane-t5-*`. The ordinary
pre-commit hook's make t0 decides every commit; no budget, cap, count,
probe constant, comparison or hook changes.

## Merge commit checks

Required item-11 foreground root command after the STATUS edit:
`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`: **PASS,
exit 0**, 168.856 s wall, quiet; no MutationNativeTraceTest stop and no
M6-flake3 occurrence. Log and timing/load record:
`m6-t1c-data/lane-t5-merge-root.{log,json}`. The ordinary pre-commit
hook runs make t0 and decides the merge commit.

Merge committed as `878e2dfda14b70573ee136654c647f2dfa09d8e2`; ordinary hook T0 **PASS**, total ok,
W12.9/180 s, C17.8 CPU s, f1.00, judged17.8/S240, Q4/1.
No native-trace stop. Full hook log/timing:
`lane-t5-merge-commit.log.gz` and `.json` in the data directory.

## Rule 5: separate STATUS audit

After the merge commit, read `git diff main -- STATUS.md` in full.
Its **40 additions / zero deletions** are only this task's own records
(including the answered/closed companion entries). Main removed **zero
lines** since last merged main `17ba31bc2`, so the union driver restored
none and no cleanup is necessary. Exact byte-preserving diff:
`m6-t1c-data/lane-t5-rule5-status.diff.gz`; audit:
`m6-t1c-data/lane-t5-rule5.json`. The reading and its STATUS sub-bullet
have their own ordinary commit before R12 and the gate.

After the audit STATUS edit, the required foreground item-11 root
command **PASS, exit 0**, W0.458 s, up to date, quiet; no M6-flake3
stop. Record: `m6-t1c-data/lane-t5-rule5-root.{log,json}`. The ordinary
hook T0 follows and decides this separate audit commit.

Rule-5 audit committed as `db47a29e8bd5b53596fd47f9b9d906133d67714f`.
Its ordinary hook T0 **PASS**, total ok, W6.4/180 s, C7.9 CPU s, f1.00,
judged7.8/S240 CPU s, Q4/1; no native-trace stop. Hook log/timing:
`m6-t1c-data/lane-t5-rule5-commit.log.gz` and `.json`.

## R12 and the once-only gate: both green

Tested commit: **`db47a29e8bd5b53596fd47f9b9d906133d67714f`**;
request range: `main...M6-T1c`. Main `56ca80397` is merged at `878e2dfda`;
rule-5 STATUS audit is its own commit `db47a29e8` (40 task-owned additions,
zero deletions, zero obsolete union-restored lines). Required foreground
item-11 root commands and both ordinary T0 hooks passed, with no
MutationNativeTraceTest / M6-flake3 stop.

Every required owner step is committed: F1 `45a19b77f`, F3 `e8afd2a6a`,
triage `99ca50bde`, reviewer re-pins `3a8caeff9`, F4 `da5f0e096`, merge
step (3) after C1-N1 `6c99c427a`, and the two Kotlin near-miss recipe
repairs `a7fe2ce44` / hook record `bbf3a50e3`. Only **F2 remains open,
non-blocking**, for round 1; F1/F3/F4 retain their statements and repairs
for the reviewer to judge. No finding, fixture, comparison or source is
repaired in this lane-T session.

Each command ran alone in the foreground on lane T: nproc 4, cpuset
`0,2,4,6`, Q4/1, memory.max 7516192768.

| Command | Result | Wall seconds |
|---|---|---:|
| `scripts/gate.sh --prove-keys` (R12) | **PASS, exit 0**; all nine plants, every retained result equals fresh; baseline 80 methods / 125 operations / 4 packages | 395.458 |
| `make gate`, once | **PASS, exit 0, total ok**; all **141 check rows / 118 review sets** ok, 22 memoized rows; no cap failure, cancellation or wall-limit end | command 709.958; tier 709.4 |

```text
total ok wall=709.4 budget=600 limit=1800.0 C=2196.4 f=1.03 judged=2120.1 Q=4/1 S=2400.0 (wall over the budget)
```

Wall exceeds the 600 s budget; CPU/f is within the 2,400 CPU-s share.
This is green under CLAUDE.md / PLAN 10.3 item 8; the gate is not rerun.
Differential: 14,348 methods, 2,829,706 rows, zero mismatches/timeouts/crashes;
conformance: 125 operations, zero failed. Evidence: 12,428/12,428 pass,
1,956 saved results equal, zero stale/different/missing. Near-miss seed 1,
count 11, all three compilers: 33 exact-code rejections, 1,143 accepted
controls/support methods, zero failures. In particular, review/M6-T5,
review/M5-F3b, review/M3-T18 and review/M4-T3b all pass.

**The lane-T acceptance step is done; round 1 is next.** The request stays
`status: requested`, `main...M6-T1c`; no review verdict is claimed. The
person's requested Done entry records this scoped result. Affected deep
is not run: it follows approval. The planned triage dry run and group-N
activation still follow round 1; no waiting line or activation changed.

Implemented sections for the review: PLAN 3.3, D12, 6.1 and 7;
`docs/ir-spec.md` 6a (KN1–KN3, KN5), L29/N7, 2.7/V-CST-1 and section 11;
`docs/ownership.md` 5.0, 6.1 (F4's index link) and 6.2;
`docs/naming.md` E1–E3; `plan/M6.md`, "Carried from M5-S3" (the three
constant-carrying APIs).

Full output/table/timings: `docs/notes/m6-t1c-lane-t5.md` and
`docs/notes/m6-t1c-data/lane-t5-*`; logs are byte-preserving gzip.
Appendable T1 run entry for triage (docs/runs is outside this role's paths):
`docs/notes/m6-t1c-lane-t5-run-entry.md`. Earlier requests, waits and owner
records are retained below.

## Timing and host observations

R12: 19:26:09.070279 to 19:32:44.529913 UTC, load start/end
`2.90 4.19 4.48` / `4.55 4.71 4.66`.
Gate: 19:32:51.874998 to 19:44:41.833232 UTC, load start/end
`4.27 4.65 4.64` / `4.17 7.38 6.54`. Mid-run host/worker observations:
`m6-t1c-data/lane-t5-gate-observations.tsv` (load 8.59 at 19:41:10;
later 108 workers complete with exit 0). The authoritative CPU, factor
and cap readings are the full gate table, including the probes throughout
the run: `m6-t1c-data/lane-t5-gate-table.txt`; parsed inventory:
`lane-t5-gate-summary.json`. Full logs are `lane-t5-gate.log.gz` and
`lane-t5-prove-keys.log.gz`; the JSON records name the tested commit,
commands, exact intervals and lane limits. Gzip decompression was checked
against the original byte streams. No tier or failed set was rerun.

The Done entry is the person's requested scoped lane-T acceptance result;
round 1, its verdict, the dry run and activation remain future steps. No
review approval or whole activation completion is claimed. This session
hand-edits only STATUS, this role's notes and the review request.

## Final record checks

After the final STATUS edit, once in the foreground, the required
`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`
**PASS, exit 0**, W0.538 s, up to date, quiet; no M6-flake3 stop.
Record: `m6-t1c-data/lane-t5-final-root.{log,json}`. A standalone T0
and the ordinary commit hook follow; the hook remains the deciding check.

Standalone foreground **make t0 PASS, exit 0, total ok**: command
W7.307 s; tier W6.8/180 s, C8.5, f1.01, judged8.3/S240 CPU s, Q4/1.
Every row ok, no M6-flake3 stop. Full output and command/load record:
`m6-t1c-data/lane-t5-final-t0.log.gz` and `.json`. The ordinary hook
still runs its own T0 and decides the final result commit. Edited records
pass git diff --check; nothing is pushed.
