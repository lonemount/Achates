# M6-T1c: post-activation lane-T continuation, stopped before the main merge

Builder-trusted, 2026-10-22. This session is limited to the person's gate
handoff after the activation, before round 2. It changes only the stop record.

## Preconditions

- Starting branch/head: `M6-T1c`, `bed3dc3de92462228e0e07b9b684ffcdc8098300`,
  clean index and working tree.
- Before other work, checked triage's committed line: "M6-T1c triage, the
  activation done; the gate on lane T, then round 2" in that commit.
- That commit includes `docs/runs/M6-T1c-act/evidence-all.txt`: 12,551 methods
  judged, 12,551 pass, zero pending/fail; 1,989 saved results equal, zero
  stale/different/missing, 87 stops. Recorded wall 34.961 s. This is the
  committed activation result, not a new evidence run in this session.
- Lane T matches: `nproc` 4, `cpuset.cpus.effective` `0,2,4,6`, `cpu.max`
  `400000 100000`, `memory.max` 7516192768 (7 GiB).
- No other gate, test or timed workload was running in this container.

Read the role and path rules, STATUS handoffs, M6 plan and task acceptance,
branch history, earlier lane-T and merge notes, and the review's dry-run
continuation. PLAN sections 3, 4, 6, 7 and 8 supply the component context;
this stop requires no API/spec assumption or implementation change.

## Prescribed merge preview

The last merged main is `de463bcd174b57b754e58e406f19bc61cff7ce86`.
Main now names `f6977ba1ec9e80b0556bc052020bf80adeeb08f9` (Merge M6-T2e).
Ran once in the foreground:

```text
git merge-tree --write-tree --name-only HEAD main
40143aa4427cc229d8cb9587ae59d234ec732db3
tests/fixtures/review/M3-T1c/README.md

Auto-merging STATUS.md
Auto-merging docs/runs/M6.md
Auto-merging tests/fixtures/review/M3-T1c/README.md
CONFLICT (content): Merge conflict in tests/fixtures/review/M3-T1c/README.md
Auto-merging tests/fixtures/review/M3-T1c/tools/Judge.java
```

Exit 1. Exactly one conflict, owned by the reviewer:
`tests/fixtures/review/M3-T1c/README.md`. The existing review's "Step after
the dry run" already observes this README conflict after main's earlier
move to `2d94b40c1`. Both sides append their owner-update prose.

The person's brief says "git merge-tree shows any conflict: stop and record
it, with the files". No actual merge or repair was attempted. The preview
writes a Git tree object but leaves the index and working tree untouched.
Rule 5's STATUS cleanup/audit in a separate commit follows an actual merge;
there is no merge to audit here.

## Acceptance and handoff

- R12 `scripts/gate.sh --prove-keys`: **not run**, merge prerequisite blocked.
- `make gate`: **not run**, merge prerequisite blocked; no gate table.
- Affected deep: **not run** in this scoped continuation.
- Task continuation stays under Tasks in progress; no new Done claim.
- Review first line remains `status: requested`, range `main...M6-T1c`;
  implemented sections and earlier review records retained.

Next: the reviewer's README reconciliation, then builder-trusted's merge
of main, separate rule-5 STATUS audit/commit with item-11 check, R12 once
and the once-only foreground gate before round 2. No source, fixture,
golden, stored result, waiting line, comparison, budget or hook changed.

## Commit checks

- Required item-11 command, once in the foreground after the STATUS edit:
  `./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`: **PASS,
  exit 0**, wall 2.518 s, quiet. No MutationNativeTraceTest / M6-flake3 stop.
  Output and timing/load record:
  `m6-t1c-data/post-activation-lane-t-root.{log,json}`.
- Standalone foreground `make t0`: **PASS, exit 0**, command wall 8.479 s;
  tier `total ok`, W8.0/180 s, C9.5 CPU s, f1.01, judged9.3/S240 CPU s,
  Q4/1. All nine check rows ok, Gradle memoized; 1,397/1,397 fixture files
  valid, zero affected fixtures/results. Load 1.93 to 1.94; no cap/limit
  failure or native-trace stop. Full output/table and timing/load record:
  `m6-t1c-data/post-activation-lane-t-t0.{log,json}`.
- The ordinary pre-commit hook runs T0 again and decides this record commit.
  No hook, budget, cap, input count or quiet-CPU setting changes.
