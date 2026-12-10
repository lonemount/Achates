# M6-T1c: lane-T checks before round 1, continuation 2

Builder-trusted, 2026-10-21. This session performs only the person's merge,
rule-5 audit and lane-T checks; it repairs no red result.

## Preconditions and main merge

Starting head `b17b018af6f895711091ad5ab5eb80ef15ab6c91`, branch `M6-T1c`,
clean working tree. Reviewer owner updates `23a0252b3`, merge step (3)
`fbf7fe629`, test-writer headers `1351b42c4` and triage evidence `b17b018af`
are all committed and their required handoff lines are present in STATUS.

Lane T: nproc 4, effective cpuset `0,2,4,6`, cpu.max `400000 100000`,
memory.max `7516192768`. Process inspection finds no other timed workload
in this container. Initial host load: `18.16 16.76 13.67`.

Main advanced from the last merged `a7e4893f5` to
`068797b70d7cc92734542e307da83dfbeee07b30`. The prescribed
`git merge-tree --write-tree --name-only HEAD main` exits 0 and prints only
`2897b31861a4ea857898f242189e071b122bf530` (no file named).
`git merge --no-commit main` succeeds automatically. No hand resolution or
source, fixture or golden edit is made. Rule 5's STATUS reading follows in
a separate commit before R12 or the gate.

Foreground command logs and JSON timing records are under
`docs/notes/m6-t1c-data/lane-t2-*`. The normal commit hook's T0 decides each
commit; no bypass, budget/cap/input change or probe adjustment is made.

## Merge commit checks

Required foreground item-11 root command, after the STATUS edit:
`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`: **PASS, exit 0**,
186.202 s wall (07:09:55 to 07:13:01 UTC), quiet; no M6-flake3 stop.
Full command record: `m6-t1c-data/lane-t2-merge-root.{json,log}`.
The ordinary hook runs `make t0` before the merge is committed.

Merge commit: `7ddcf6f8f`; its ordinary pre-commit hook **PASS**,
`total ok`, W16.0/180 s, raw C26.2 CPU s, f1.04, judged25.2/S240, Q4/1.
Smoke: 4,221 methods / 190,569 rows, zero mismatches/timeouts/crashes.
No M6-flake3 stop. A whole staged `git diff --check` also reported three
pre-existing whitespace-only lines inherited unchanged from main in
`docs/decisions.md` (18218, 18249, 18255); none was edited.

## Rule 5: separate STATUS reading

After merge commit `7ddcf6f8f`, read `git diff main -- STATUS.md`.
It has **19 added lines, zero deleted lines**; each nonblank addition is
this task's own progress/reviewer/triage/closed companion record. Main
replaced one old task-list line since `a7e4893f5`; the obsolete line is
absent. No line removed by main was restored, so no cleanup is needed.
Exact diff and line-set audit: `m6-t1c-data/lane-t2-rule5-status.diff` and
`lane-t2-rule5.json`. This reading and the updated claim are committed
separately before R12 and the gate. No waiting line changes.

After the audit's STATUS edit, the required foreground root command
**PASS, exit 0**, 164.518 s wall (07:14:28 to 07:17:12 UTC), quiet, no
M6-flake3 stop (`lane-t2-rule5-root.{json,log}`). The ordinary hook's T0
follows and decides this separate audit commit.

Audit commit: `17ca968249325662d1f5831fcc6c90a865f37470`. Its ordinary
hook **PASS**, `total ok`, W6.4/180 s, C7.8 CPU s, f1.00,
judged7.8/S240, Q4/1. No M6-flake3 stop. Full hook output and timing:
`lane-t2-rule5-commit.{json,log}`.

## R12: PASS

On `17ca96824`, with main `068797b70` already merged, alone in the foreground:
`scripts/gate.sh --prove-keys`: **exit 0**, 487.392 s wall,
07:17:51 to 07:25:59 UTC. Baseline: 80 methods, 125 conformance operations,
four packages. All nine plants pass: used operation, unused operation,
added definition, `set_option`, instance, conformance runner, renamed
operation, fixture source/class file, comparison code. Every retained
result equals a fresh result. The renamed operation deliberately breaks
two package builds; the proof sees the failures rather than retaining a pass.
The command ends: `keys: every result a selection kept is the result of a
fresh run, for each planted change`. Load start/end: 5.66/17.29 (1-minute).
Full output/timing: `lane-t2-prove-keys.log.gz` and `.json`.

## Once-only gate: RED; stop and route to triage

On the same `17ca96824`, alone in the foreground: `make gate`, **exit 2**,
command wall 272.495 s, 07:26:13 to 07:30:45 UTC. Tier:

```text
evidence --all                               FAILED (1)         28.4   1561.5     71.6
total FAILED wall=271.7 budget=600 limit=1800.0 C=843.9 f=1.04 judged=805.2 Q=4/1 S=2400.0
```

27 check rows: 23 ok, one failed, three cancelled. Nine review-set rows:
seven ok, two cancelled. `gradle build`, `review fixtures: M3-T4a` and
`review fixtures: M5-F3b` were cancelled when evidence failed; the remaining
scheduled work did not complete. No cap failure or wall-limit end. The CPU
is within its share; the red is the stored-result equality check.

The failure's exact log line (2801):

```text
DIFFERS from the evidence result: kotlinc/review/M4/KRejects.evidence.json: line 7: golden     {"id": "review.KRHold#<init>()V", "verdict": "REJECT", "manifest": "REJECTED", "reasons": ["NULLABLE_FIELD"], "ev... / now     {"id": "review.KRHold#<init>()V", "verdict": "ACCEPT", "manifest": "ACCEPTED", "reasons": [], "evidence": [{"kind...
```

**Owner: triage, for the stored evidence result.** The affected reviewer
fixture/set is `review/M4/KRejects.kt` / `review/M4`; its committed header
already says ACCEPT / diff+monitor for `review.KRHold#<init>()V` (lines
10–13), and its set's ACCEPT pin was ported by the reviewer. The stale file
is `tests/fixtures/expected/evidence/kotlinc/review/M4/KRejects.evidence.json`,
line 7. The reviewer explicitly assigned this saved-result update to triage
in `docs/reviews/M6-T1c.md`, step-before-round-1 sections 8 (the `review/M4`
row and the triage handoff) and 9 (the real-root ACCEPT part). This red is
in `evidence --all`, not a failed `review fixtures:` row. No new header,
comparison, code or fixture change is indicated by this run.

Evidence judged 12,428 methods: 12,428 pass, zero pending/fail, 87 expected
stops, 10,127 differential results read. Saved results: 1,955 equal, one
stale/different, zero missing. The gate's differential passed 14,348 methods
and 2,829,706 rows with zero mismatches/timeouts/crashes (14,257 memoized);
conformance passed 125 operations. Determinism, coverage and licenses passed.
These completed rows do not make the interrupted gate green.

Host load start/end: `16.02 10.82 11.19` / `21.72 16.51 13.42`.
Full table: `lane-t2-gate-table.txt`; full output: `lane-t2-gate.log.gz`;
command/precondition/timing record: `lane-t2-gate.json`; row summary:
`lane-t2-gate-summary.json`. No timed work shared this container.

Per the person's stop instruction, **no repair, evidence update, red-set
rerun, gate rerun or affected deep** is attempted. The task stays under
Tasks in progress; round 1 waits for a green lane-T gate. The review request
retains first line `status: requested`, range `main...M6-T1c`, implemented
sections, the reviewer's records and F1–F3. Deep remains after approval.

The role allowlist excludes `docs/runs/`; the appendable run entry for triage
is `docs/notes/m6-t1c-lane-t2-run-entry.md`. No outside-role path is edited
by this record step. This session's final STATUS edit is followed by the
required foreground item-11 root command and ordinary T0 hook.

## Final record checks

After the final STATUS edit, the required foreground root command **PASS,
exit 0**, 1.814 s wall, quiet (07:33:33 to 07:33:34 UTC), no M6-flake3
stop. Record: `lane-t2-final-root.{json,log}`. `git diff --check` passes for
this record step. Only STATUS, this role's notes and the review request are
hand-edited. The normal pre-commit hook runs T0 and decides the final record
commit; no bypass is used. Nothing is pushed.
