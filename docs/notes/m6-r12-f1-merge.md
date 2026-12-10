# M6-r12-f1 merge of main and post-merge acceptance

2026-10-19, builder. Resumed at `78ef0a82` with round 1 approved in
`docs/reviews/M6-r12-f1.md`. Main was `be380df5` throughout this continuation.
Lane T checked before any timed command: nproc 4, effective cpuset
`0,2,4,6`, cpu.max `400000 100000`, memory.max `7516192768` (7 GiB).
All commands ran sequentially in the foreground; no other timed work was
started beside them.

## Merge and rule 5

Merged main at `0661fc7a` (parents `78ef0a82`, `be380df5`). The only conflict
was the deep-tier table row of `docs/testing.md` section 7. The resolution
retains the branch's history-free scratch and content-keyed historical test
resources clause, and main's complete `DEEP_GENERATOR=later` clause.
Outside that conflicted row, the automatic merge's text is unchanged. No
manual code, test or fixture edit was made. The approved review stays approved;
the branch changes none of the trusted paths that require another request.

Read `git diff main -- STATUS.md` after the merge: it added only this
branch's review line and prior Done line. No line main removed was restored
by the union driver, so there was nothing to remove. The STATUS-only commit
`f8dddb69` records that reading and temporarily reopens this task for its
post-merge checks, preserving the previous acceptance and approval in their
existing records.

Decision M4-S3 item 11's exact root command ran once before the first commit:

```sh
./gradlew -q -Pachates.t0=true test :frontend:cli:installDist
```

PASS, exit 0, W156.750 s, quiet. Start/end load `5.03 8.21 8.03` /
`5.66 7.15 7.65`. [Complete root output](m6-r12-f1-merge/root.log).
Explicit pre-merge T0: PASS, W8.8 s, C10.0, f1.32, judged7.5/240 CPU s;
merge hook T0: PASS, W6.3 s, C7.7, f1.08, judged7.1/240.
Explicit STATUS-commit T0: PASS, W6.1 s, C7.5, f1.09, judged6.9/240;
its hook T0: PASS, W6.1 s, C7.4, f1.12, judged6.6/240. Complete outputs
are in [the log directory](m6-r12-f1-merge/).

## R12, once on the merged tree

On `f8dddb69`, 23:36:05–23:44:41 UTC:

```sh
scripts/gate.sh --prove-t0-key && scripts/gate.sh --check-gradle-reads && scripts/gate.sh --prove-gradle-lock
```

PASS, exit 0, W515.779 s. Install equality and the history-free scratch
Gradle tests passed, followed by the declared-read check and lock proof.
Both historical baseline archives appear as `processTestResources` inputs.
Eight locked rounds: 0 with a failed build and 0 incomplete cache entries.
The unchanged unlocked comparison reports 1 / 1, informational as before.
Start/end load `5.18 6.72 7.47` / `7.10 7.29 7.63`.

[Complete R12 output](m6-r12-f1-merge/r12.log.gz), uncompressed SHA-256
`b36497e57113dcd2e93aab9f606b710fd73473e3797d515f8d670441991a7869`.

## One foreground gate

On `f8dddb69`, 23:44:44–23:53:50 UTC, `make gate` ran once:
PASS, exit 0, all 123 check rows / 100 review sets ok, 17 memoized.
No cap failure, cancellation or wall-limit end; no rerun.

```text
total ok wall=544.7 budget=600 limit=1800.0 C=1620.1 f=1.06 judged=1525.5 Q=4/1 S=2400.0
```

Wrapper W545.293 s. Both wall budget and CPU share are satisfied. Start/end
host load `7.10 7.29 7.63` / `9.99 12.22 10.16`; during the run load was
also observed at `17.04 10.60 8.75` and `15.61 11.99 9.44`. Gate probe
readings and the complete table are in `docs/runs/M6.md` under this merge's
record. The R12 review row passed in 0.4 s, 0.2 CPU s.

Differential: 14,189/14,189 methods pass, 1,338 units, 2,805,442 rows,
0 mismatches; all 14,189 method results memoized. Evidence: 12,312/12,312
methods pass, all 1,910 evidence files equal. Build, conformance,
determinism, coverage and licenses pass under the existing milestone rules.

[Complete gate output](m6-r12-f1-merge/gate.log.gz), uncompressed SHA-256
`2b06e7901a8a5345ef837ab38c1b86f81599307b01c12e875e27e9ad31d3021a`.

The final record moves this task's own line to Done with these post-merge
results. No code, comparison, fixture, budget, cap, count, probe or hook was
changed in this continuation. Normal T0 hooks apply to every commit. Never
pushed; the operator's `ops/finish` remains.

Before the final record commit, explicit `make t0` passed: W6.4 s,
C8.0, f1.00, judged8.0/240 CPU s, Q4/1; every row ok.
[Complete final T0 output](m6-r12-f1-merge/final-t0.log).
`git merge-base --is-ancestor main HEAD` succeeds and
`git merge-tree --write-tree main HEAD` reports no conflict.
