# M6-T1c: step (2) after the activation, main merged

Builder-trusted, 2026-10-22, lane S1: CPUs 12–15, nproc 4,
cpu.max `400000 100000`, memory.max `7516192768` (7 GiB).
This is the person's scoped merge step; the gate belongs to step (4).

## Preconditions and unmodified automatic merge

Started clean at `cb5dd5cf2f708443f6c0fe22e7762d2b2afb701f`.
The reviewer's step (1) is committed: README `629eda8c9`, handoff
`cb5dd5cf2`. Main is `f6977ba1ec9e80b0556bc052020bf80adeeb08f9`;
the previous merged main is `de463bcd174b57b754e58e406f19bc61cff7ce86`.
Read the STATUS handoffs, M6 task acceptance, branch history, previous
merge/lifter/lane-T notes and review request, and PLAN 3, 4, 6, 7 and 8.
This step makes no new API or specification assumption.

The prescribed `git merge-tree --write-tree --name-only HEAD main`
exits 0 and prints only `cf321e035d0db652c4e59d7ff78c2dfeee829803`:
no named conflict. Foreground `make t0` passes before merging:
command W14.118 s; tier W13.2/180 s, C16.0, f1.72,
judged9.2/S240 CPU s, Q4/1, every row ok.

`git merge --no-edit main` succeeds, creating
`2ce93dcd13049aa6926bcc450edea1a865c6d1b1`, with parents
`cb5dd5cf2` and `f6977ba1e` and trailer `Role: builder-trusted`.
Its tree equals the preview tree byte for byte. No change of this
session's own accompanies the merge. No conflict was hand-resolved.

## Module checks

Foreground `./gradlew -q :frontend:lift:test :frontend:structure:test
:frontend:kotlin:test` passes, exit 0, W5.738 s. The tasks were up to
date: every XML report has the same modification time as before this
command. Retained reports contain:

| Module | test | gateTest | Failures / errors / skipped |
|---|---:|---:|---|
| lift | 802 | 27 | 0 / 0 / 0 |
| structure | 315 | 1 | 0 / 0 / 0 |
| kotlin | 10 | 5 | 0 / 0 / 0 |

These are retained report counts, not a claim of freshly executing
1,160 tests. No force-rerun was needed.

## Rule 5: STATUS reading, separate from the merge

Read `git diff main -- STATUS.md`: 73 additions, 22 deletions. These
are this task's progress/review/Done history, its answered/closed
questions and the committed activation (21 group-N waiting lines
removed and the header updated). Main removed zero STATUS lines
since the previous merged main; zero obsolete lines were restored by
the union driver. No cleanup is needed. All 164 STATUS additions
from main are retained. This reading and the step-(2) completion line
are recorded in an ordinary documentation commit after the merge.

The exact diff, preflight, automatic-tree comparison, module reports
and foreground command logs/timings are in
`m6-t1c-data/post-activation-step2/` beside this note.

## Commit checks and handoff

Required item-11 command, once in the foreground after the record edit:
`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`:
**PASS, exit 0**, W316.137 s, quiet. No MutationNativeTraceTest /
M6-flake3 stop occurred. Full output and command/timing/load record:
`root.log` and `root.json` in the data directory; fast report inventory:
`root-reports.json`: 21 fast-report modules, 3,572 tests, zero
failures, errors or skips.

Final standalone foreground **T0 PASS**, exit 0, command W15.383 s;
tier **W14.5/180 s, C18.0, f1.00, judged18.0/S240 CPU s, Q4/1**.
Every check row passes; fixture lint 1,397/1,397 valid, zero affected
fixtures or differential results, no cap/limit failure or native-trace
stop. Full table/output and timing/load record: `record-t0.log` and
`record-t0.json`. The normal pre-commit hook decides the separate
record commit; no hook or comparison is bypassed or changed.

No gate, R12 or affected deep ran in this S1 step. The task continues
under Tasks in progress; group N's existing activation/Done history
stands. Review stays `status: requested`, range `main...M6-T1c`.
Next is reviewer step (3): M6-flake8's missing Kotlin class-path jars
and its two sets alone. Then step (4)'s rule-5 reading, R12 and
foreground lane-T gate, followed by round 2. The existing F2 finding
remains recorded for its owner; this merge step changes no text rule.
