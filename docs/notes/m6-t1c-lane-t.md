# M6-T1c: lane-T continuation, stopped at the main merge preview

Builder-trusted, 2026-10-21. This session is limited to the person's lane-T
checks before round 1; it makes no code, golden or fixture change.

## Preconditions

- Branch/head: `M6-T1c`, `23a0252b3f9ebb50f36cac94cb2c4f0c96d47a42`.
- The working tree was clean on entry.
- The reviewer's owner updates and STATUS line "reviewer, owner updates done;
  the lane-T checks next" are committed at this head. Its predecessor
  `a301beabc` records the key companion `47f6e9e9c`.
- `nproc`: `4`; `/sys/fs/cgroup/cpuset.cpus.effective`: `0,2,4,6`;
  `/sys/fs/cgroup/cpu.max`: `400000 100000` (four cores).
- No other test, gate or timed workload was running in this container.

## Prescribed main merge preview

The last main ancestor is `65ea3a18b1cd0efe509d077c7c83260547dcbd57`.
Main now names `a7e4893f58f68de8ac84e108c142855e03b475ae`
(`Merge M6-T4b-f1`). Ran once:

```text
git merge-tree --write-tree --name-only HEAD main
92eb201ad5388a1aa6513204c21a599e3b14328d
tests/fixtures/review/M4-T2b/README.md

Auto-merging STATUS.md
Auto-merging tests/fixtures/review/M4-T2b/README.md
CONFLICT (content): Merge conflict in tests/fixtures/review/M4-T2b/README.md
```

The conflict is in a reviewer-owned file. The person's instruction says
"a conflict is recorded with its files and the session stops". No actual
merge or conflict repair was attempted, and no union-driver STATUS cleanup
is due before a merge exists. The preview only writes a Git tree object;
the index and working tree stayed unchanged.

## Acceptance and next step

- R12, `scripts/gate.sh --prove-keys`: **not run**, stopped at the merge
  precondition.
- `make gate`: **not run**, stopped at the merge precondition.
- Affected deep: **not run**, remains after approval.

The task remains under Tasks in progress. The review request retains
`status: requested`, diff range `main...M6-T1c`, its implemented spec sections,
and the reviewer's original records. The reviewer must reconcile
`tests/fixtures/review/M4-T2b/README.md` before the lane-T continuation can
merge main, record rule 5's STATUS reading in its own commit, then run R12
and the once-only gate. No waiting line or Done state changes.

## Commit checks

- Required root command, once in the foreground after the STATUS edit:
  `./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`:
  **PASS, exit 0**, 2.475 s wall, quiet. Record:
  `m6-t1c-data/root-lane-t.json` and `root-lane-t.log`.
- Standalone foreground `make t0`: **PASS, exit 0**, command wall 8.334 s;
  tier W7.8/180 s, raw C9.2 CPU s, f1.03, judged8.9/S240 CPU s, Q4/1.
  Every row ok; Gradle memoized, 1,397/1,397 fixture files valid, no affected
  product/evidence result. Full table/output:
  `m6-t1c-data/t0-lane-t.log.gz`; command record `t0-lane-t.json`.
- No MutationNativeTraceTest / M6-flake3 stop occurred. No budget, cap,
  quiet-CPU setting, input count or hook changed. The ordinary commit hook
  runs T0 again and decides the documentation commit.
