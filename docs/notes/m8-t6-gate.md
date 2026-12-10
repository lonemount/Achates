# M8-T6: the gate (lane T, 2026-10-25)

One `make gate` on lane T (nproc 4, `cpuset.cpus.effective` 0,2,4,6, `cpu.max` 400000 100000; nothing timed beside it) on `d4520377b` (`Merge branch 'main' into M8-T6`, `main`'s `eb089f0b1`, `Merge M8-T8a`, merged first; a clean tree), in the foreground (the tool's 10-minute cap on one call made the command run detached, its output to `build/m8-t6-gate.txt`, polled by foreground calls until `GATE-EXIT`). 01:55:02Z to about 02:12:32Z. The host's 1-minute load: 6.2 at the start, 20.3 at 02:03, 8.0 at 02:11, 4.4 at the end (5-minute 12.7). The root Gradle command (decision "M4-S3", item 11) ran first, in 2.8 s (everything up to date after the merge, which touched `STATUS.md` and `docs/runs/M8.md` only), exit 0.

The log is `build/m8-t6-gate.txt` (2,184,121 bytes, 22,771 lines, sha256 2947c8b1286a6acd…), not committed; `make gate` makes it again.

- **Total:** `total FAILED, over budget wall=1046.7 budget=600 limit=1800.0 C=3773.2 f=1.00 judged=3773.2 Q=4/1 S=2400.0 (wall over the budget)`, exit 2.
- **Every step finished and ok:** 166 rows, 28 of them memoized, none `FAILED`, none `OVER CAP`, none ended by the wall-clock limit (1,800 s). `gradle build ok 723.7 1792.1 3.1`: every Gradle `Test` task executed (`44 Test tasks: 42 executed, 2 no-source`), `CounterexampleTest` and `CounterexampleModelTest` among them (compiled in the run; `:frontend:cli:gateTest` ok). `make check-promise`, `make check-roles`, the licenses (104 programs, 0 failing), `coverage rule`, `evidence --all`, `diff --profile quick`, `conformance --profile quick`, the determinism check: ok.
- **One step stall diagnostic, which the step survived:** `===== ACHATES STEP STALL DIAGNOSTIC =====` for `step: gradle build`, `reason: under 1 CPU second in 120 seconds`, epoch-ms 1792893430654 (01:57:10Z, 128 s into the gate; log lines 3132 to 3408). The step went on, its output resumed after the dump, and it ended `ok` at 723.7 s; the limit ended nothing. Recorded as an observation (the dump is the gate's own, `scripts/gate.sh`'s supervisor; the known flakes are `docs/runs/m6-flake6.md`); no row is red.
- **Steps outside the review sets** (seconds, limit, CPU):

```
content hash of the checkout                 ok                  0.8        -        -
install the achates command                  ok                  5.1   1797.3      1.9
achates fixtures lint                        ok                  1.7   1792.1      0.6
achates fixtures build                       ok                  2.5   1790.4      2.4
achates fixtures list                        ok                  0.7   1787.8      0.8
no forbidden keyword in AchatesExec          ok                  0.0   1787.0      0.0
mutation runner self-test                    ok                 52.9   1787.0     57.3
deep verdict judge self-test                 ok                  1.2   1734.0      1.4
make check-promise                           ok                  0.0   1732.8      0.0
lake build AchatesExec AchatesProof conformance ok                 11.0   1798.4     33.7
gradle build                                 ok                723.7   1792.1      3.1
golden IR and Lean of the fixtures           ok                  2.8    891.2      2.5
JDK/Kotlin model closure (49 roots)          ok                  2.3    882.8      2.2
make check-roles                             ok                  0.0    947.1      0.0
```

and after the review sets: `build of generated code ok 69.0 1629.9 53.0`; `keys: the proof's reading of the reports ok 9.5 926.5 8.8`; `conformance --profile quick ok 5.8 1564.5 4.2`; `determinism check (extract, lean twice, cmp) ok 70.9 1283.7 100.3`; `near-miss quick (11 programs, all compilers) ok 0.9 880.2 0.9`; `diff --profile quick, fixtures + generated ok 73.4 1560.7 118.5`; `evidence --all ok 48.4 1371.3 90.0`; `coverage rule ok 1.7 1787.0 1.0`; `licenses ok 5.4 1787.0 2.5`; `review fixtures: M5-T10b ok 52.7 807.4 22.9`; `gradle daemons accounting 12.3 CPU s`; `the gate's own shell accounting 1340.1 CPU s`. The largest review rows: M3-T13a 75.9 s, M6-T4e 71.1 s, M6-T6 65.1 s, M6-T2d 62.4 s; none near its cap.
- **The probe during the run:** quiet CPU 0.8, factors 1.00 to 1.35 (40 readings from 0 s to 1,046.7 s, the highest 1.35 at 191.8 s; the per-set rows are judged with them); the total line's factor is the last reading, 1.00.
- **Reading:** a gate that fails only over its budget counts (CLAUDE.md, "Always"; PLAN §10.3 item 8): every step finished and ok, no set over its cap, nothing ended by the limit; recorded here and not rerun. The merge gate (`ops/finish M8-T6`) is the gate that must be green.
