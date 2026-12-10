# M12-T7b: lane T review gate (2026-11-12)

Initial tree clean at `7db80efcd`. Main (`9c1c2c790`) had 41 commits this
branch lacked and merged without conflicts at `27e412464`. Claimed this
session in STATUS before running the commands. Lane T, cores 0,2,4,6, 16 GB.
No product source changed in this session. The direct-acceptance program
sources are unchanged by the merge (`git diff --exit-code 7db80efcd HEAD --
lean/AchatesProof frontend/ir
frontend/cli/src/main/java/achates/cli/ValidateIrCommand.java`, exit 0).

`make proofs > build/m12-t7b-gate-proofs.log 2>&1` ran once, exit 0:

```text
proof-models: ok (9 model(s) match the emitter)
audit-axioms: ok
check-proof-statements: ok (12 statements, 12 witnesses, 4 templates in the doc; 54 IR entries, 54 Sem.tv theorems)
proofs: ok
```

One foreground `make gate > build/m12-t7b-gate-final.log 2>&1` ran
alone after the standalone proofs, on merged checkpoint `27e412464` (only the
session claim in STATUS was uncommitted). The command returned nonzero at the
existing wall limit. It **counts under CLAUDE.md's busy-host/progress rule**
and was not rerun: the sole limit-ended step was still compiling new fixture
modules, the host was busy, and no test failed or set exceeded its cap.

| Result | Rows |
|---|---:|
| ok, fresh | 172 |
| ok, memoized | 21 |
| OVER LIMIT: build of generated code | 1 |
| not started: dependent rows | 3 |
| total | 197 |

The dependent rows are `keys: the proof's reading of the reports`,
`diff --profile quick, fixtures + generated`, and `evidence --all`.
They did not run after the generated-code step reached the tier's wall limit.
No row is FAILED, CANCELLED or OVER CAP. No M6-flake3 occurrence.
Gradle passes at 793.8 s; all 44 Test-task outcomes are present (42 EXECUTED,
2 NO-SOURCE). The gate's proofs pass. M8-T5n passes at 84.2 s, 40.4 CPU s,
factor 1.12, 36.1 judged CPU s; the earlier census blocker is closed.

| Reading | Value as printed by the gate |
|---|---:|
| wall / wall limit | 1800.5 / 1800 s |
| measured CPU C | 6767.6 s |
| aggregate factor f | 1.02 |
| judged CPU (unrounded factor used) | 6583.2 s |
| cores Q / CPU share S | 4/1 / 2400.0 s |
| final host load (one minute) | 16.37 |
| periodic one-minute load samples | 15.54 to 28.27 |

The generated-code row runs 1558.9 s, its remaining wall allowance, before
being stopped. At 01:26:45 UTC it was compiling
`javac/review/M2-T3b/_pack-Calls/Funs.lean` (PID 635642, six CPU seconds).
At 01:27:21 UTC, five seconds before the limit, new Lean workers were
compiling `javac/review/M4-T1c/Statics/Ir.lean` (PID 645897) and
`javac/review/M4-T1c/NullMessage/Bridge.lean` (PID 645935), alongside Types
and Consts for Statics. The sampled host loads then were 16.95 and 17.01.
These are new fixture/module compilations, not a stopped step. The last live
review case M3-T1a finishes successfully before the limit; only generated code
is stopped. All rows and the command's final verdict are reproduced below.

The supervisor also emitted a Gradle diagnostic, `under 1 CPU second in 120
seconds`, early in the run. The Test-task outcomes subsequently advance from
36 through 44 and Gradle ultimately passes; that diagnostic is not a test
failure or a limit-ended Gradle step. Worker and load snapshots remain raw
under build, with hashes in `docs/notes/m12-t7b-review-gate.md`.

The full gate table, property, paths, direct-acceptance commands/results and
all 16 plants with their refusal sites are in `docs/reviews/M12-T7b.md`.
Its first line is `status: requested`; no rejected M12-T7b round exists.
The approved, unrelated M12-S3a review is unchanged.

Raw evidence stays out of git. Commands for the proof/gate logs are above.
During the foreground gate, periodic reads of `/proc/loadavg`, the count of
`build/gate/test-outcomes.tsv` and the supervisor pool's done/hit records
produced `build/m12-t7b-gate-load.jsonl`. Late `ps -eo
pid,ppid,etime,time,pcpu,args --sort=-pcpu` snapshots and live pool labels
produced `build/m12-t7b-gate-worker-progress.log`; only the decisive worker
paths, PIDs and readings are recorded above.

| Evidence under build/ | Bytes | SHA-256 |
|---|---:|---|
| m12-t7b-gate-proofs.log | 98238 | dd63e433d02ef92e064184beff371a0dd5d9e13a2fe610a8c50c278f4d73bb01 |
| m12-t7b-gate-final.log | 359448 | f73543904b20c4bee7cf96529fe224811e2673a95d1d580f869bb2d034ed7b51 |
| m12-t7b-gate-load.jsonl | 3526 | f98ca0b755ade9b13baea93c576a6e312539819a2ce41c9cf226e6f2e4b644e1 |
| m12-t7b-gate-worker-progress.log | 9635 | 7120fe4c9978ed79332c5cd46fef27409bcece1425edb804c1657bcd2fa0f252 |

## Commit check

`make t0 > build/m12-t7b-review-t0.log 2>&1` exits 0; every row passes.
No cold-Gradle recovery or M6-flake3 occurrence in this session.

```text
total ok wall=11.5 budget=60 limit=180.0 C=10.9 f=1.12 judged=9.8 Q=4/1 S=240.0
```

`git diff --check` passes. Raw t0 evidence: 2538 bytes, SHA-256
`a7ad6f345d2361bb4659612cfad8eb4d60359a0942202a9f58f1b9210ae6eb38`. The normal hook decides the review
request commit; it is never bypassed.
