# M6-T3b: merge step (2) after M6-T2g

2026-10-21, builder-trusted, lane L2: cpuset `9,11`, quota `200000 100000`
(Q2/1), memory 7,516,192,768 bytes (7 GiB). Start `846dfa6c3`, main
`84b6139d4` (Merge M6-T2g), merge base `56ca80397`. Step (1) is committed
in `af3051353` and `846dfa6c3`; no initial tracked change or pending merge.

## Merge and exact resolution

`git merge-tree --write-tree --name-only HEAD main` exited 1 and named
only `frontend/lift/src/test/resources/catch-census.txt`, owned by
builder-trusted (`frontend/lift/**`). Its preview tree was
`dfc177fa6d4ea91bfadb22f104141b8a96cce73d`.

`git merge main` conflicted only at that file's final rows. The resolution
is main's complete file plus this branch's existing companion row, with all
three conflicted rows retained verbatim:

```text
achates/lift/World.java platformElement IndexFailure	preserved: L18 unwraps the internal index carrier of a chain's stopped member.
achates/lift/World.java platformElement IndexStop	preserved: L18 unwraps the decided index carrier of a chain's stopped member (CF3).
achates/lift/ConstantGrammar.java companion LiftFailure	preserved: L40 closed constructor stream refuses only a decided unreadable encoding; internal rethrows.
```

The texts settle this resolution: docs/ir-spec.md 2.6's CF3 and index-stop
order, and L18, retain the two index carriers' failure forms; L38.3–L38.4
and L40 retain the companion constructor's decided/internal distinction.
The merged World.platformElement has both catches, and ConstantGrammar's
companion scan retains its catch. CatchCensusTest compares exact signatures
and stably sorts them; this row's position adds no new permission. No source,
fixture, promise, golden or comparison was authored or weakened here.

Before committing, the staged tree was compared with the automatic preview:
only the census differed. Every other path is Git's automatic merge,
including the reviewer-owned paths that step (3) will read. The merge is
`cf94e498289d2a5146525b8f777172e9555f9bb7`, with parents `846dfa6c3` and
`84b6139d4`, Role: builder-trusted. After it, merge-tree HEAD main exits 0,
no conflicted path; main is an ancestor.

An incidental whole-merge `git diff --cached --check` exited 2 on inherited
trailing spaces in main's archived `docs/notes/m6-t2g-lane-t/status-rule5.diff`
and `docs/runs/M6-T2g-deep.log`. Both index blobs equal main's byte for byte;
they remain exactly as merged, per this step's brief. This was before the
commit attempt, not a failed hook or test. [Diagnostic](m6-t3b-merge-step2/inherited-whitespace.log.gz).

## Foreground acceptance and merge hook

| Command | Result | Wall seconds |
|---|---|---:|
| `./gradlew -q :frontend:lift:test :frontend:own:test :frontend:emit:test` | PASS, exit 0 | 109.572 |
| `./gradlew -q -Pachates.t0=true test :frontend:cli:installDist` | PASS, exit 0, quiet | 223.610 |
| merge commit, with the normal `make t0` hook | PASS, exit 0 | 35.371 |

Every lift, own and emit module test passed: 790, 473 and 130 respectively,
1,393 total, no failure/error/skip. The required root command passed all
selected module tests; the 20 JUnit module reports contain 3,481 tests and
zero failures/errors/skips. No MutationNativeTraceTest stop occurred.

The merge hook's own judgement (authoritative for T0):

```text
total ok wall=34.5 budget=60 limit=180.0 C=49.1 f=1.01 judged=48.4 Q=2/1 S=120.0
```

All rows were ok; no cap, budget or wall-limit failure, rerun or bypass.
All 1,969 IR/manifest and 10,175 Lean goldens compared equal. The smoke
comparison had 4,221 methods pass, 190,569 rows, zero mismatches/timeouts/
crashes. This is the required hook T0, not a lane-T gate.

[Module result](m6-t3b-merge-step2/modules.json),
[counts](m6-t3b-merge-step2/module-counts.json),
[root result](m6-t3b-merge-step2/merge-root.json),
[root module counts](m6-t3b-merge-step2/root-module-counts.json),
[merge result](m6-t3b-merge-step2/merge-commit.json),
[merge hook log](m6-t3b-merge-step2/merge-commit.log.gz).

## Separate rule 5 reading and handoff

Read `git diff main -- STATUS.md`: before this record, 171 additions (only
this task's records) and twelve deletions (its activated group-D waiting
lines). Main removed no STATUS line since `56ca80397`, so the union driver
restored none. No removal is needed. The reading is recorded in a commit
after the merge, under the requested step-(2) line in Tasks in progress.

[Exact diff before this record](m6-t3b-merge-step2/status-after-merge.diff.gz),
[reading](m6-t3b-merge-step2/rule5-reading.json).

The task remains in progress. The next step is reviewer-owned step (3):
restore the two README additions preserved at `830490e15` as step (1)
specifies, derive the changed pins on the merged branch, and run its named
sets. The remaining gate and affected deep require lane T (12 GiB for the
deep), per plan/M6-tasks.md, Every task. No gate, deep, reviewer-set run or
fixture restoration ran on L2. No T1/T2 output was created or docs/runs file
authored. No push occurred.

The review request starts `status: requested`, names `main...M6-T3b`, and
requests the merge follow-up; both earlier review approvals and all earlier
steps are retained. The task's earlier Done validation remains historical;
no final Done claim is made before the pending steps. The final item-11
command and the ordinary mandatory hook guard this record commit.

Before the separate record commit, the required item-11 root command ran
once more in the foreground: PASS, exit 0, W176.528 s, quiet; every
selected module test passed, with no M6-flake3 occurrence.
[Record root result](m6-t3b-merge-step2/record-root.json). The normal
mandatory `make t0` hook decides the record commit.
