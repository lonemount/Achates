# M6-T2c: lane-T gate before round 1

Builder-trusted, 2026-10-22. This session is the gate step only. The task
stays under Tasks in progress; round 1 is next. Its dry run, activation
and affected deep are later steps of plan/M6-tasks.md, M6-T2c/M6-T1c.
Authored changes are records; main's files came from Git's clean automatic
merge. No product repair or budget change was made.

## Preconditions and main merge

- Lane T: nproc 4, cpuset `0,2,4,6`, cpu.max `400000 100000` (Q4/1),
  memory.max 7516192768 (7 GiB). No other timed command ran beside the
  gate in this session. All long commands were foreground commands.
- The reviewer handoff line is committed at `c73ab4e02`, with the request
  still beginning `status: requested`. Starting tree clean.
- `git merge-tree --write-tree --name-only HEAD main` exited 0 and printed
  only tree `e873e170c927aed0b90a7edb514cfc27a75c329e`; no conflict file.
- Main `ddae3a8cc` merged cleanly at `c204f1454`. Its new work is the
  mutation-task merge. No conflict resolution or product repair was needed.
  **Sequencing deviation:** `git merge --no-ff --no-edit main` created the
  automatic merge commit before the item-11 warm-up; Git did not run the
  ordinary pre-commit hook on that automatic merge. The warm-up and normal
  hook then passed for the separate rule-5 commit below, before the gate
  tested the merged tree. The merge was not rewritten or the hook bypassed.
- Rule 5: read `git diff main -- STATUS.md`. It adds only the two existing
  task lines and their blank separator. No main line was restored by the
  union driver; no line needed removal. The reading has its own commit,
  `4a14db911` (STATUS only, separate from the merge).
- The required item-11 root command ran once in the foreground before the
  rule-5 commit: `./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`,
  PASS, W165.893 s, no MutationNativeTraceTest stop. Its normal hook T0
  passed: W8.8/180 s, C/f10.8/240 CPU s, f1.00, Q4/1, every row ok.

## Once-only gate

`make gate` ran once, in the foreground, on clean commit
`4a14db9117502178bd1fb12a0fd98fe8e5bc9ee7`, main
`ddae3a8cc35214eabb4d3d0ce0c53a66ff5ed9bf`. **PASS, exit 0**, all
154 check rows / 131 review sets ok (130 fresh rows, 24 memoized).
No set exceeded its cap; no cancellation or wall-limit end; no rerun.

| Measure | Result | Existing share or limit |
| --- | ---: | ---: |
| Wall seconds | 746.1 | 1800 |
| Raw CPU seconds | 2273.5 | — |
| Tier factor | 1.00 | — |
| Judged CPU seconds | 2273.5 | 2400 |
| Cores / quota | 4 / 1 | unchanged |

Wall exceeds the 600-second budget, but judged CPU is within its share;
this is `total ok` under CLAUDE.md and PLAN 10.3 item 8. The exact table,
including every set's factor, judged CPU and throttling and every probe
reading, is [gate-table.txt](m6-t2c-gate/gate-table.txt). The complete,
unabridged output is [gate.log.gz](m6-t2c-gate/gate.log.gz).

The Gradle row emitted a stall diagnostic (under 1 CPU second in 120 s
in the observed wrapper tree), then completed ok in W299.4 s. It did not
end at the limit or fail. The diagnostic is retained in the full log.
No native-trace known stop occurred.

Load at gate preflight: 2.17 / 2.46 / 3.03. A foreground observation during
the review sweep was 8.58 / 7.34 / 5.18; subsequent saved observations
were 8.19 / 7.33 / 5.23 and 2.53 / 6.03 / 5.23. These are observations,
not a continuous sampler. See [preflight.json](m6-t2c-gate/preflight.json)
and [load.txt](m6-t2c-gate/load.txt). The gate's own probe is unchanged.

Scoped results inside that gate:

- Fixture build: 2,118 variants, zero errors; 1,923 compilation memo hits,
  zero fresh compiles.
- Goldens: all 2,031 IR documents, 2,031 manifests and 10,451 Lean modules
  equal; zero missing or failed.
- Differential: 14,517 methods in 1,426 units, 14,517 pass, 2,859,663 rows,
  zero mismatches, JVM/model timeouts or crashes; all methods memoized.
- Evidence: 12,792 methods judged and passed, zero pending or failed,
  87 stops; 2,023 stored results equal, zero stale/missing/different.
- Closure: 49 roots (42 JDK, 7 Kotlin), listing equal to the reviewed text.
- Review sets, including the newly merged mutation set: every row ok.

## Handoff

STATUS keeps the existing builder and reviewer records and adds
`M6-T2c · gate green on lane T; round 1 next`. The request in
`docs/reviews/M6-T2c.md` keeps its first line, diff range `main...M6-T2c`
and implemented spec sections, and records the tested commit and result.
Waiting lines stay for the planned dry run and activation. Round 1 is
next; no affected deep or activation was attempted in this session.

The required root command before the final STATUS commit ran once in the
foreground: PASS, exit 0, W0.618 s, no native-trace stop. Output:
[item11-final.log](m6-t2c-gate/item11-final.log). Handoff commit
`45be7687a` passed its normal hook T0: W6.6/180 s, C/f8.2/240 CPU s,
f1.00, Q4/1, every step ok, no native-trace stop. Output:
[handoff-commit.log](m6-t2c-gate/handoff-commit.log). Earlier command and
rule-5 hook output are retained beside the gate table. A checked append-only
[run-entry patch](m6-t2c-gate/run-entry.patch) is supplied for triage because
`docs/runs/` is outside the builder-trusted allowlist; `git apply --check`
passes on the current run record. No new tier run is needed to apply it.

The run-entry patch's empty context line is stored without trailing space;
`git apply --check` and the full branch's `git diff --check` pass. This
record-only cleanup and the retained handoff-hook output use an ordinary
commit with the same mandatory T0 hook; STATUS was not edited again.
