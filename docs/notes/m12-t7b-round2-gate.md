# M12-T7b: round-2 review gate (2026-11-12)

Clean start `f725984c0`; branch M12-T7b, builder-trusted, lane T, cores
0,2,4,6, 16 GB. Main `9c1c2c790` is already an ancestor: zero commits in
`HEAD..main`. No merge or product source repair was needed. The session
claim is under the round-2 builder line in STATUS.md.

The standalone proof command ran once, alone in the foreground:

```sh
{ time make proofs > build/m12-t7b-r2-gate-proofs.log 2>&1; } 2> build/m12-t7b-r2-gate-proofs.time
```

Exit 0, wall 18.717 s, wrapper user 24.386 s and sys 5.131 s. Deciding lines:

```text
proof-models: ok (9 model(s) match the emitter)
audit-axioms: ok
check-proof-statements: ok (12 statements, 12 witnesses, 4 templates in the doc; 54 IR entries, 54 Sem.tv theorems)
proofs: ok
```

Then one foreground gate, alone:

```sh
{ time make gate > build/m12-t7b-r2-gate.log 2>&1; } 2> build/m12-t7b-r2-gate.time
```

Make exits 2 solely because the tier is over budget. It counts under
CLAUDE.md: all 204 check rows pass (123 fresh, 81 memoized); the other two
rows account for Gradle daemons and the gate shell. No failed check, set
over cap, cancellation, missing verdict or wall-limit stop. All steps
finish, so no busy-host exception is needed. Not rerun.

| Reading | Value |
|---|---:|
| tier wall / limit | 1519.0 / 1800 s |
| C | 5178.7 CPU s |
| factor | 1.00 |
| judged / share | 5178.7 / 2400.0 CPU s |
| Q | 4/1 |
| wrapper wall | 1520.522 s |
| wrapper user / sys | 3903.932 / 1326.111 s |
| sampled one-minute load (41 samples) | 7.82–20.49 |
| final one-minute load | 8.87 |

Deciding lines from the full table and output:

```text
44 Test tasks: 42 executed, 2 no-source
M12-T7b review: ok
gradle build                                 ok                758.2   1796.5      4.6
build of generated code                      ok               1179.9   1592.2   2179.5
keys: the proof's reading of the reports     ok                 11.9    412.0     13.4
diff --profile quick, fixtures + generated   ok                 34.7    412.0    106.7
evidence --all                               ok                 38.3    377.2     85.1
20606 method(s) in 1562 unit(s): 20606 pass, 0 fail, 0 not modeled, 0 error(s); 4180852 row(s), 0 mismatch(es); 20606 memoized
0 JVM timeout(s), 0 model timeout(s), 0 crash(es); 0 model row(s) not run; 0 failure(s) stopped batches
total FAILED, over budget wall=1519.0 budget=600 limit=1800.0 C=5178.7 f=1.00 judged=5178.7 Q=4/1 S=2400.0 (wall over the budget)
```

No M6-flake3 occurrence, cold-Gradle stop or outside-task failure. Review
first line becomes `status: requested (round 2)`. The entire earlier body is
preserved, including the rejected round and builder response; this gate's
full table is appended under that response. Range: `main...M12-T7b`.

No API or specification behavior changed here. The gate rule was read in
CLAUDE.md and PLAN 10.3 item 8; scripts/gate.sh supplies the unchanged tier
commands. Its t0 Gradle test/install command remains the cold-build recovery
route if needed; none was needed by the gate. Final-source API readings,
acceptance commands and plants remain in docs/notes/m12-t7b.md and the review.

Raw evidence stays under build and is not committed. Proof/gate logs are
reproduced by the commands above. The sample script reads /proc/loadavg,
the gate supervisor's private pool records, and active Lean process paths;
its output is diagnostic, never an input to the tier's verdict or factor.
The 3.7 MB gate log is represented by deciding lines, its size and hash.

| Raw evidence | Bytes | SHA-256 |
|---|---:|---|
| `build/m12-t7b-r2-gate-proofs.log` | 98238 | `85be6b8ab66f0ea0684032198dcaf13b842afb94e8320638b4f7737643c924f2` |
| `build/m12-t7b-r2-gate-proofs.time` | 44 | `db436656e212ffd996436680781992db2602ed68cc541e4984b45932e169091c` |
| `build/m12-t7b-r2-gate.log` | 3676687 | `1fb493d27d7531f5c26ae69fa0aa7ba013c8ed9947d052d2e2b1bd751d56f37d` |
| `build/m12-t7b-r2-gate.time` | 46 | `78fa08e9c69c218ee363262343da32ab1e8ea8c2eb7941abb94b0548b30da38c` |
| `build/m12-t7b-r2-gate-load.log` | 2672 | `df84bf2531a524a0b8419e7f85e56c32f99edb4be2f6c43d82ecc2f24a762d11` |
| `build/m12-t7b-r2-gate-progress.log` | 12454 | `63ece2265391673a7a3fc97f7dc080b74736698936029891db4697e955508a3d` |
| `build/m12-t7b-r2-gate-sample.py` | 1510 | `1e18fd53548d7892bf78f31f62ab0585851a5741fcdb1c351639a1fe48e72217` |

Earlier review body SHA-256: `bfeea4a361f0c426de989a2f39c5e1b398149b7ef17ba6adc3809bb70ccbe0cd`.

## Commit check

Explicit `make t0` passes, all rows ok, no cold-Gradle recovery or
M6-flake3 occurrence. It ran after the request/status/notes edits:

```sh
{ time make t0 > build/m12-t7b-r2-gate-t0.log 2>&1; } 2> build/m12-t7b-r2-gate-t0.time
# exit 0
# total ok wall=12.2 budget=60 limit=180.0 C=9.7 f=1.13 judged=8.6 Q=4/1 S=240.0
# real 12.866 s; user 8.819 s; sys 3.113 s
```

`git diff --check` passes. `git diff --numstat -- lean frontend tests` is
empty: this gate session changes only STATUS, the review and this note.
The normal commit hook enforces t0 again; no bypass.

| Raw evidence | Bytes | SHA-256 |
|---|---:|---|
| `build/m12-t7b-r2-gate-t0.log` | 2576 | `29a42b2b40f6ce3484a37f010dffb63eb8df8e623c61fb19e5594e7511fd1c38` |
| `build/m12-t7b-r2-gate-t0.time` | 43 | `2887b505b411ce9f2ae822af7e3f4df8ecfa3fa332c3642bcbbe8d03310c2674` |
