# C1-N1: lane-T gate before round 4 stopped at the merge preview

Builder-trusted, 2026-10-20, branch `C1-N1`, starting at
`72f97a4d9ff2edb39d3d2f119693db32639dceb7`.
The person's continuation brief requires a stop on any merge-preview
conflict. This session records that stop; no gate is run.

## Prerequisites and lane

F5/F6 repair `4995db1932514c83394db9227bb23bf5a96ebcc0` and round-4
request `72f97a4d9` are committed. STATUS contains the requested
`C1-N1 · F5 and F6 repaired; the gate on lane T, then round 4` handoff.
The request's first line is `status: requested`, its diff range is
`main...C1-N1`, and the earlier rounds remain. The person allowed
round 4 after the third rejection, to the operator on 2026-10-20
about 10:00 -0700, R10 (c).

The initial worktree is clean. Lane T passes: nproc 4, effective
cpuset `0,2,4,6`, cpu.max `400000 100000`, memory.max
7,516,192,768 bytes (7 GiB). The container process list contains no
other timed workload. Initial host load: `5.62 5.48 6.91`.
All commands are sequential and in the foreground.

## Main advanced; one reviewer-owned conflict

The last merged main / merge base is
`afb69cb3e2e0e56f2d2477accf0b1981d98aad25` (merge `c71162e76`).
Current main is `65ea3a18b1cd0efe509d077c7c83260547dcbd57`.
The prescribed `git merge-tree --write-tree --name-only HEAD main`
reports preview tree `be46e59110928527acb2066a7c8d8a5ccd8b8a7a`:

```text
tests/fixtures/review/M5-F3b/expected/changed-lines.sha256

Auto-merging STATUS.md
Auto-merging tests/fixtures/review/M5-F3b/expected/changed-lines.sha256
CONFLICT (content): Merge conflict in tests/fixtures/review/M5-F3b/expected/changed-lines.sha256
```

The named path belongs to the reviewer. No actual merge is attempted;
the preview changes no branch, index or worktree file. No conflict,
review pin, fixture, implementation or mutation patch is repaired.
There is no post-merge rule-5 reading to claim.

## Handoff and validation

C1-N1 stays in Tasks in progress. Acceptance, the once-only lane-T
gate, its table and Done move wait for a role-correct merge/port
handoff under R10 (a) in `plan/M6-tasks.md`, "Every task". After main
merges, rule 5's STATUS reading has its own commit and the required
foreground item-11 Gradle command. Round 4 starts only after the
gate is recorded. The affected deep follows approval on lane T at
12 GiB before merge, alone or in an approved stack.

The review document keeps `status: requested`, `main...C1-N1`, the
round-4 request, all previous rounds and the Step before round 1.
Its new paragraph records the conflict and pending gate explicitly.
Only STATUS, this note and the review handoff change. No new API or
spec interpretation is needed; the repair's sources remain in
`c1-n1-f5-f6.md`.

After the STATUS edit, run the exact required foreground
`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist` once,
then standalone `make t0`. The unchanged pre-commit hook still
decides the commit; no bypass is permitted. Results follow below.

- Required foreground root Gradle command: **PASS**, exit 0,
  W4.990 s, quiet output; no native-trace stop. No STATUS edit
  follows this run. [Output](c1-n1-round4-lane-t-stop/root-gradle.txt)
  and [elapsed time](c1-n1-round4-lane-t-stop/root-gradle-time.txt).
- Standalone foreground `make t0`: **PASS**, exit 0, `total ok`;
  W16.0/180 s, budget60 s, C12.4, f1.00, judged12.3/240 CPU s,
  Q4/1. All rows ok; no native-trace stop, cap failure or limit end.
  Gradle is memoized, no fixture or differential result is affected,
  and the Lean build passes. [Exact table](c1-n1-round4-lane-t-stop/t0-table.txt),
  [full output](c1-n1-round4-lane-t-stop/t0.txt) and
  [elapsed time](c1-n1-round4-lane-t-stop/t0-time.txt).
- These checks validate the stop record on the unmerged branch;
  they are not a gate or acceptance record against current main.
  The commit runs the unchanged pre-commit hook's own T0 next.
