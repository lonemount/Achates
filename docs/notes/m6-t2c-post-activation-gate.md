# M6-T2c: lane-T gate after the activation

Builder-trusted, 2026-10-22. The once-only gate step after activation,
before round 2. Authored changes are records only.

## Preconditions and main

First checked nproc **4** and cpuset **0,2,4,6**, as required. Q4/1,
7 GiB; no other timed command ran beside this session's foreground commands.
Starting head `7298a7910` was clean. Triage's activation is committed at
`ad2fe4d48`, with its handoff placed under Tasks in progress at `7298a7910`.
The committed `docs/runs/M6-T2c-act/evidence-all.txt` records 12,792/12,792
pass, 2,023 results equal, zero stale/missing/different.

`git merge-tree --write-tree --name-only HEAD main` exited 0 and printed
only tree `196518ac0758fe28ee80f3345a42999a62020434`, no conflict file.
`git merge main` reported Already up to date: local main is still
`ddae3a8cc35214eabb4d3d0ce0c53a66ff5ed9bf`, merged at `c204f1454`
before round 1. No new main merge or conflict resolution was needed.
Rule 5's reading of `git diff main -- STATUS.md` found only this task's
own progress/activation records and three intended waiting-line removals;
no main line restored by the union driver. The reading has its own commit,
`a55a33ec3e8ffaac3e60be753d998078bfdce950`, separate from the gate record.

The required root command ran once in the foreground before that commit:
`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`, PASS,
exit 0, W2.556 s. An initial launcher attempt found no `/usr/bin/time`
in the image and did not start Gradle; the actual invocation used Bash's
built-in `time`. No test retry or native-trace stop occurred. The normal
commit hook T0 passed: W8.3/180 s, C9.6/f1.00 = judged9.6/240 CPU s.
Logs: [item11-preflight.log](m6-t2c-post-activation-gate/item11-preflight.log),
[preflight-commit.log](m6-t2c-post-activation-gate/preflight-commit.log).

## Once-only post-activation gate

`make gate` ran once in the foreground on tracked-clean commit
`a55a33ec3e8ffaac3e60be753d998078bfdce950`. **PASS, exit 0**.
All **155 check rows / 132 review sets ok**, 77 fresh and 78 memoized.
No cap failure, cancellation, wall-limit end, stall diagnostic,
native-trace stop or rerun. No limit, budget, count or comparison changed.

| Measure | Result | Existing share or limit |
| --- | ---: | ---: |
| Wall seconds | 316.4 | 1800 |
| Raw CPU seconds | 912.0 | — |
| Tier factor | 1.00 | — |
| Judged CPU seconds | 912.0 | 2400 |
| Cores / quota | 4 / 1 | unchanged |

Full table, every set's factor and judged CPU, throttling and every probe:
[gate-table.txt](m6-t2c-post-activation-gate/gate-table.txt).
Complete unabridged output (gzip, verified byte for byte after compression):
[gate.log.gz](m6-t2c-post-activation-gate/gate.log.gz).
[Preflight](m6-t2c-post-activation-gate/preflight.json),
[load observations](m6-t2c-post-activation-gate/load.txt), and
[result counts](m6-t2c-post-activation-gate/result.json) are retained.
The load file contains observations, not a continuous sampler; the gate
lasted less than the long-run sampling interval of 600 seconds.

Scoped results:

- Fixtures: 2,118 built, zero errors, 1,923 compile memo hits, zero compiles.
- Goldens: 2,031 IR documents, 2,031 manifests and 10,451 Lean modules equal.
- Differential: 14,517 methods / 1,426 units, all pass, 2,859,663 rows,
  zero mismatches; all 14,517 methods memoized.
- Evidence: 12,792 judged and pass, zero pending/fail, 87 stops;
  2,023 stored results equal, zero stale/missing/different.
- JDK/Kotlin closure: all 49 roots agree with the listing.
- All review sets pass. M6-T2c ran fresh: W15.7 s, C12.6 s, f1.16,
  judged10.8 s. M3-T12 completed ok in W49.0 s.

## Handoff

STATUS moves this task's progress history under its Done line,
`M6-T2c · gate green on lane T after the activation; round 2 next`,
with the complete gate table. The group-U activation stays in force.
The review request starts `status: requested`, range `main...M6-T2c`,
delta `416248e9f..M6-T2c` from round 1's approval. Round 1 and every
earlier review/step are retained. That delta is the dry run, activation,
placement, rule-5 reading and gate/request records; no product or golden
change, and no new main merge since round 1. Round 2 is next.

No affected-deep tier ran in this gate-only session. Triage's seven-module
dry-run `deepTest` record is retained as that run, not relabelled a tier.
The earlier module acceptance and R6 results remain in the unsigned-linking
note. `docs/runs/` is outside this role's allowlist, so an append-only
[run-entry.patch](m6-t2c-post-activation-gate/run-entry.patch) is prepared
for triage; this session writes no run-record file directly.

Final required item-11 command after the STATUS edit ran once in the
foreground: PASS, exit 0, W0.576 s, no native-trace stop. Output:
[item11-final.log](m6-t2c-post-activation-gate/item11-final.log). The normal
pre-commit hook enforces `make t0` on the final record/request commit;
no bypass is used.
