# OBJECT_METHOD in the fixture format

M6-T3a-f2, builder, 2026-10-19, lane S1 (cores 12–15).

The row in fixture-format 6.1 is the exact row required by
`docs/notes/m6-t3a-text.md` section 2. Ownership section 6's `object-methods`
rule rejects lifted instance methods with the signatures
`equals(Ljava/lang/Object;)Z`, `hashCode()I`, and
`toString()Ljava/lang/String;`, using `OBJECT_METHOD` without detail, offset,
or line. This is a cautious policy exclusion; its evidence is `none`.
Callers retain the existing `UNKNOWN_EXTERNAL` closure reason.

`ReasonCodes` adds only the new row. No existing evidence requirement changes.
The parser regression checks the bare reason with `none` and no witness,
rejects other evidence kinds and a witness, and checks that combining the code
with `ALIAS_STORE` still requires monitor evidence and its witness. The existing
document/table equality test also checks row order.

This lane runs the fixture module tests, fixtures lint, the required root
Gradle command, and T0. The gate belongs to the lane T continuation.

Acceptance passed: `./gradlew -q :frontend:fixture:test` (exit 0), and
`bin/achates fixtures lint` (exit 0; 1,248 fixture files, all valid, no errors,
eight waiting parts). Both required foreground runs of
`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist` passed (exit 0),
the second after the final STATUS edit. The explicit T0 and the claim commit's
hook T0 passed. The hand-off commit also runs explicit T0 and the normal hook.

## Lane T continuation: stopped at a reviewer's set

2026-10-20, builder. Preflight: `nproc` 4, cpuset `0,2,4,6`,
`cpu.max` `400000 100000`, memory limit 7,516,192,768 bytes. No other timed
command was started alongside any validation command in this session.

`git merge-tree --write-tree HEAD main` reported no conflicts. Main
`12b7d81b7f07650ddb679734e5761d5be8d84892` merged cleanly at
`8a981071bd2ddf86508b3b5044f06ec174e9113b`. Rule 5's reading of
`git diff main -- STATUS.md` found only this task's claim: no removed line was
restored by the union driver. The separate STATUS record is commit
`a7b0e5ec88a16b62126d09af6db18e298b44e502`. Before that commit, the required
foreground root Gradle command passed, explicit T0 passed (W7.9 s,
C/f9.6/240 CPU s, f1.00, Q4/1), and the ordinary hook's T0 passed (W6.0 s,
C/f7.3/240 CPU s). Pre-merge T0 also passed (W14.9 s, C/f10.2/240 CPU s).

Acceptance on the merged tree passed again: `./gradlew -q :frontend:fixture:test`
(exit 0) and `bin/achates fixtures lint` (exit 0; 1,261 valid files, zero
errors, 10 waiting parts).

Exactly one foreground `make gate` ran on `a7b0e5ec8`. It **FAILED**
(make exit 2; tier failure exit 1) at this reviewer-owned row:

```text
review fixtures: M5-T1a                      FAILED (1)          9.6   1407.7      8.5
```

The columns are result, wall seconds, remaining wall limit, and CPU seconds.
Owner: the reviewer of `tests/fixtures/review/M5-T1a/`. The gate's main log
contains no more specific diagnostic for that set. The gate cancelled
`gradle build`, `review fixtures: M2-T6a`, and
`review fixtures: M5-deeprow-f1`. Its final totals were W406.6/600 s,
limit 1,800 s; C1397.8, f1.00, judged1397.8/2400 CPU s, Q4/1. This is a
review-set failure, not an over-budget-only result or a wall-limit stop.
The task stays in progress. No repair, standalone set rerun, or second gate
was attempted, as the person's continuation instruction requires.

Host load observations (1/5/15 minutes): before the gate 5.03/6.98/8.96;
during the run 47.59/26.19/15.74; after it 17.26/21.88/15.27.
The full table and probe readings are in
[m6-t3a-f2-lane-t/gate-table.txt](m6-t3a-f2-lane-t/gate-table.txt), and the
complete output is in
[m6-t3a-f2-lane-t/gate.log.gz](m6-t3a-f2-lane-t/gate.log.gz).
Acceptance and pre-gate commit-check logs are in the same directory.

`main...M6-T3a-f2` changes only this task's untrusted fixture table, parser
test, fixture-format row, and records. No trusted-path review request is
required; `docs/reviews/M6-T3a-f2.md` did not exist.

For the stop-record commit, decision M4-S3 item 11's root Gradle command ran
once in the foreground after the STATUS edit and passed (exit 0,
`m6-t3a-f2-lane-t/root-stop.log`). Explicit T0 and the normal commit hook remain
the required commit checks; they do not replace the failed gate.

The stop-record explicit T0 passed: W6.1 s, C/f7.5/240 CPU s, f1.00, Q4/1;
log `m6-t3a-f2-lane-t/t0-stop.log`. The ordinary hook runs T0 again on commit.

## Completion after the reviewer set

2026-10-21, builder, lane T. The reviewer brought the failing set and four
copied tables to the new 6.1 row; all 16 named sets passed alone. Preflight was
again nproc 4 and cpuset `0,2,4,6`. Main `a7e4893f` merged without conflict at
`b13e7c20`; rule 5's separate commit `c91980152` found no obsolete STATUS line.
The required root Gradle command, explicit T0 and hook T0 passed.

On `c91980152`, fixture module tests passed and lint reported 1,397 valid
files, zero errors and 89 planned waiting parts. The one foreground gate then
passed, exit 0, `total ok`: 136 check rows and 113 review sets green; W759.5 s,
C2220.4, f1.01, judged2181.1/2400 CPU s, Q4/1. Its wall time exceeded the
600-second budget, but its judged CPU was within the share and it ended before
the 1,800-second limit; no row failed, exceeded its cap or was cancelled. The
complete table is in `docs/runs/M6.md`, "M6-T3a-f2: completion gate after the
reviewer set". No rerun was made.
