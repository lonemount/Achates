status: approved (round 2)

# C2-T1n — bounded preparation for translation validation

Review range `main...C2-T1n`. The trusted changes are in `frontend/emit/src/main/java/achates/emit/TvEmitter.java`, its `TvEmitterTest`, `lean/AchatesProof/Tv/**` and `docs/naming.md`. The range also contains the 1,748 updated `Tv.lean` goldens, the prover's nine regenerated `lean/ProofRegression/Models/**/Tv.lean` products, and the review-set repairs in `tests/fixtures/review/{C2-T1s,M12-S7,M12-T4,M12-T5c,M12-T5d,M12-T7a,M12-T7e}`.

## Specification

Apply PLAN §§6.1, 6.3, 8 and 13 and the C2-T1n acceptance in `plan/C2-tasks.md`. The following entries in `docs/decisions.md` govern this review.

- **C2-T1m**, item 1, and **C2-T1r**, items 1–3. Check what each preparation command and public theorem reads, the writer's parts, and the expected-word certificates.
- **C2-T1u**, **C2-T1v**, **C2-T1y** and **C2-T1z**, with **C2-T1za**. Check the source of the call-cycle induction and the five measures on a mutual block. N counts every token in the function and A counts what its functions carry.
- **C2-T1zb**, item 2, **C2-T1zd**, items 2–3, and **C2-T1ze**, items 1–3. Check the validation's own bound, the real-shape family, the three limits on carried parameters and results, and checked equations for every unfolding.
- **C2-T1zf**, **C2-T1zh** and **C2-T1zj**. Check the document limits, ordered lookup, per-segment class facts, reachable-name search and the count of each command kind.

The design is in `docs/notes/c2-t1n.md`, “Design and stop,” “Resumption after C2-T1r,” “C2-T1ze resumption,” “C2-T1zj resumption design,” “Emitted count drivers after the class and word changes,” “Option A document bound design,” and “Read inventory origins.” The measurements are under “Measurements,” “Document and cycle replays on the read-origin schedule,” “Whole Guava acceptance with prepared totality,” “Option A limits and boundary tests,” “Clean generated replay on the merged branch,” “Repaired Kotlin theorem-bound face” and “Last Kotlin unit on the shared helper schedule.”

## Acceptance

### Generated programs at real size

`bash scripts/gen-step.sh --count 50 --chunk 5 --seed 20261116` exited 0. The generator reported 8,639 passing differential methods in 30 units, 1,734,978 rows and zero mismatches, errors, timeouts or crashes. Comparing the split and original units yielded the same 9,139 compiler, method ID and verdict rows.

`JOBS=1 bash scripts/generated-tv-sem.sh tv` exited 0, with all 30 units passing and 8,989 accepted and independently validated methods. All units used the writer's part form. The largest held 316 method records. The settled Kotlin replays also exited 0 and checked the same 2,963 theorems, with the 6,026 ECJ and javac theorems unchanged.

The clean 30-unit run sampled a peak of 6,444,420 KiB of Lean RSS and 9,215,770,624 bytes of cgroup memory. P rounds up to 9 GiB. The measured clean-run worker wall times project about 395 hours for 6,000 units at four workers, `min(18, ⌊40/P⌋)`. The Kotlin replays later ran under shared load. Their wall times and shared cgroup readings describe those replays. Per-unit declaration-time medians are unavailable. The earlier scratch profile collected ten theorem timings with a median of 1.672 s.

| Unit | Records | Theorems | Worker wall s | Worker CPU s | Peak Lean RSS KiB |
|---|---:|---:|---:|---:|---:|
| ecj/c0000 | 306 | 306 | 935.136 | 942.79 | 6427308 |
| ecj/c0001 | 301 | 301 | 912.069 | 919.62 | 6415748 |
| ecj/c0002 | 301 | 301 | 918.480 | 925.94 | 6415004 |
| ecj/c0003 | 303 | 303 | 916.866 | 924.29 | 6418372 |
| ecj/c0004 | 300 | 300 | 927.998 | 935.59 | 6408632 |
| ecj/c0005 | 294 | 294 | 945.976 | 953.65 | 6428496 |
| ecj/c0006 | 302 | 302 | 938.051 | 945.73 | 6420844 |
| ecj/c0007 | 305 | 305 | 937.409 | 945.26 | 6421796 |
| ecj/c0008 | 303 | 303 | 917.337 | 924.82 | 6414976 |
| ecj/c0009 | 298 | 298 | 921.089 | 928.57 | 6418096 |
| javac/c0000 | 306 | 306 | 954.104 | 962.02 | 6429624 |
| javac/c0001 | 301 | 301 | 916.699 | 924.19 | 6419944 |
| javac/c0002 | 301 | 301 | 919.813 | 927.25 | 6419332 |
| javac/c0003 | 303 | 303 | 919.322 | 926.74 | 6246320 |
| javac/c0004 | 300 | 300 | 932.665 | 940.26 | 6419008 |
| javac/c0005 | 294 | 294 | 951.980 | 959.77 | 6428948 |
| javac/c0006 | 302 | 302 | 945.188 | 952.95 | 6426408 |
| javac/c0007 | 305 | 305 | 940.652 | 948.30 | 6415028 |
| javac/c0008 | 303 | 303 | 921.733 | 929.14 | 6414372 |
| javac/c0009 | 298 | 298 | 923.307 | 930.74 | 6417488 |
| kotlinc/c0000 | 316 | 301 | 1069.989 | 1078.18 | 6444420 |
| kotlinc/c0001 | 311 | 296 | 1030.901 | 1038.82 | 6429024 |
| kotlinc/c0002 | 311 | 296 | 1033.649 | 1041.53 | 6420756 |
| kotlinc/c0003 | 313 | 298 | 1030.856 | 1038.67 | 6425744 |
| kotlinc/c0004 | 310 | 295 | 1048.125 | 1056.15 | 6426916 |
| kotlinc/c0005 | 304 | 289 | 1074.001 | 1082.14 | 6442452 |
| kotlinc/c0006 | 312 | 297 | 426.350 | 430.63 | 6443728 |
| kotlinc/c0007 | 315 | 300 | 1054.567 | 1062.54 | 6431144 |
| kotlinc/c0008 | 313 | 298 | 1035.628 | 1043.50 | 6425532 |
| kotlinc/c0009 | 308 | 293 | 1037.663 | 1045.44 | 6426216 |

The changed Kotlin units were replayed through the stock worker under the settled helper schedule.

| Unit | Validated | Worker wall s | Worker CPU s | Peak Lean RSS KiB |
|---|---:|---:|---:|---:|
| kotlinc/c0000 | 301 | 2051.420 | 1791.34 | unavailable |
| kotlinc/c0001 | 296 | 1760.008 | 1675.48 | unavailable |
| kotlinc/c0002 | 296 | 1807.636 | 1728.24 | 6425276 |
| kotlinc/c0003 | 298 | 1735.117 | 1669.72 | 6434520 |
| kotlinc/c0004 | 295 | 1817.927 | 1750.04 | 6436256 |
| kotlinc/c0005 | 289 | 1773.730 | 1719.78 | 6449452 |
| kotlinc/c0006 | 297 | 1788.020 | 1722.47 | 6457084 |
| kotlinc/c0007 | 300 | 1700.558 | 1647.50 | 6435620 |
| kotlinc/c0008 | 298 | 1716.786 | 1652.70 | 6429396 |
| kotlinc/c0009 | 293 | 1809.746 | 1649.45 | 6429544 |

### Whole document and document boundaries

The Guava 32.1.2 prefix elaborated. The whole 15,546-method document has 1,161 class records, 1,245 prepared class names and two constants. `lake build Types Consts Funs Ir Tv` exited 0 in 7,471.36 CPU s at 11,801,816 KiB peak process RSS. `bash scripts/tv-check.sh` exited 0 in 8,498.33 CPU s at 8,692,636 KiB peak process RSS. The verdict was 384 accepted, 384 validated and zero uncovered. The respective sampled cgroup peaks were 10,718,539,776 and 8,666,574,848 bytes. Fresh emission after the option A limit change was byte-identical in all five modules.

`TvEmitterTest` passed at each maximum and one past it, including 512 theorem candidates, 2,048 class-side names, 16,384 method records and 16,384 constant records. All three eight-program faces built with exits 0 and 488, 488 and 480 theorems for ECJ, javac and Kotlin. The repaired Kotlin face independently validates 480 of 480 in 639.46 CPU s after its 1,057.63 CPU s build. Its build peaked at 6,587,652 KiB process RSS and 7,822,204,928 cgroup bytes. The nine-program one-past controls built and independently checked with exits 0 and all 551, 551 and 542 accepted methods uncovered as `document.size`. The combined Guava and Commons IO input had 18,646 actual records. Its build and check exited 0 with 464 accepted, zero validated and 464 uncovered as `document.size`.

### Declaration bounds

`python3 build/C2-T1n/reached-row-stage/measure-documents.py` checked the seven shapes. At 200, 230, 270 and 470 records the largest preparation was 10,760 heartbeats, the largest theorem stayed between 25,604 and 25,611, and the largest expected-word certificate stayed at 3,970. The repeated-name packages at F = 1, 5 and 10 each emit six word commands and independently validate their sole theorem.

`taskset -c 8-11 python3 build/C2-T1n/nullable-direction/empty-sequence-cycle-family.py` exited 0 on 34 inputs with 168 theorems and 98 expected uncovered rows. The 10-, 20-, 30- and 32-member ring maxima were 14,809, 23,496, 32,203 and 33,955 heartbeats. The family maximum was 74,289 and its guard found zero realized member `eq_def` declarations. The `aloop` at 137 was refused as `FIXPOINT_BLOCK` and its caller as `UNKNOWN_EXTERNAL`. Its build and independent check exited 0, with zero accepted, validated or uncovered rows. Emitter tests cover the validation face and one past it with a caller, including the 384/385 assignment pair and the three carried-width limits.

### Fixture regression

`bash scripts/tv-build.sh` exited 0 in 194 wall s.

```text
packages  accepted methods  theorems built  failures  memoized
2193      12623             12572           0         2193
```

C2-T1d recorded the same 2,193 packages, 12,623 accepted methods, 12,572 theorems and 51 uncovered methods, with four schema failures. C2-T1k cleared those four failures without changing the counts. All 21 uncovered-kind counts match the repaired baseline. The independent `bash scripts/tv-check.sh --self-test` exited 0 with 22 honest forms, 22 plants and the wrapper replay passing. The emitter's module test task exited 0.

### Proof suite

The prover regenerated the nine model products in `b132df5d0`. `taskset -c 8-11 make proofs` exited 0 in 761 wall s. The pin check passed and AchatesProof built 400 jobs. The validation check reported 54 accepted, 54 validated and zero uncovered. The axiom audit passed after 82,263 declarations, and the statement audit passed with 12 statements, 12 witnesses, four templates and 54 `Sem.tv` theorems. The raw log is `build/C2-T1n-prover/proofs.log`, 1,095,050 bytes, SHA-256 `392acc40cbac8df9ba9d1d7922614f63db33b2c0e8c837d3fa162fb0fa568942`.

### Impact sets

The reviewer's replay and repairs are in `67c9fdc53` and the C2-T1n line in `STATUS.md`. Commands are `bash tests/fixtures/review/<set>/run.sh .` and, for runners that support it, `bash tests/fixtures/review/<set>/run.sh --deep .`.

| Set | Exit | Deciding output |
|---|---|---|
| C2-T1s | 0, 0 | `C2-T1s review: ok`, deep 44 PASS |
| M8-T5n | 0 | `Leaf.lean ok`, `Census.lean ok`, `collide ok`, `BuildConfig ok` after the test import repair |
| M12-T4 | 0 | 2,185 packages, 36 plants refused, 0 failures |
| M12-T5c | 0, 0 | 10 and 32 directional stops, 0 failures |
| M12-S7 | 0, 0 | 1 and 8 directional stops, 0 failures |
| M12-T5d | 0, 0 | 7 and 32 directional stops, steps 6 and 8–13 and the mutants pass |
| M12-T7a | 0, 0 | 0 failures, deep 46 PASS |
| M12-T7c | 0, 0 | `M12-T7c review: ok`, deep 35 PASS |
| M12-T7e | 0, 0 | `M12-T7e review: ok`, deep 37 PASS |
| M12-T9 | 0, 0 | `M12-T9 review: all checks passed` |
| M1-T6, M8-T7-r9, M12-T6a | 0 each | Root-only runners passed |
| M12-T5a, M12-T5b | 0 | Reviewed control and plant checks passed |
| M12-T7g | 0 deep | Independent checker and budget controls passed in 488 s |
| M5-F3a | 0 deep | 21 patches apply, compile and change output, dump judge reports zero failures in 1,108 s |
| C2-T2c | 0 deep | 19 checker patches and 28 witnesses passed |

### Full patch judge

`bin/achates mutate --targets all --check-patches --with-waiting` exited 1 in 3,487.847 wall s, with 8,907.096 CPU s. Of 116 Java patches, 110 applied, compiled and changed a fixture part. The other six match the reviewed pins. All 19 Lean patches applied and built. No patch was stale.

The same command restricted to `--only lift-cf2-name-only --keep --scratch <scratch>` retained the witness for the judge and exited 1. The M3-T18 judge read the full command's two streams and exit against `expected/check-patches.tsv` and reran the kept mutant. It exited 0.

```text
ok   lift-cf2-name-only: the pinned dump stop; the mutant's dump run again stops at the index on kotlin.ContextParametersKt__ContextKt, whose 6 methods named context differ by descriptor (CF2 read on the name alone)
checkpatches: 116 of 116 entries printed, 6 fail the check (5 not applicable, 1 other); 19 of 19 lean-patch entries printed, 0 not `applies, builds`; exit 1, 1 snapshot line(s) on standard error; 0 failure(s)
```

`bash tests/fixtures/review/M3-T18/run.sh .` also exited 0. Its static pins matched every patch, and all 44 judge plants were caught. Raw output is under `build/C2-T1n-gate/`.

## Lane T gate

On lane T with cores 0, 2, 4 and 6 and 16 GiB, run 1 exited 2 in 321.4 s. Its M8-T5n census reported 43 C2-T1n unit test modules outside `AchatesProof.ScanTest`'s import closure. The repair imports them through `lean/AchatesProof/Tv/Tests.lean`, which the census already imports. The focused set passed. The first gate and its failure lines are recorded under “Gate run 1 and the census repair” in `docs/notes/c2-t1n.md`.

`setsid -w make gate </dev/null >build/gate-2.log 2>&1` ran on `ac8e729a2` with that source repair and exited 2 at the wall limit. The sampled one-minute host load ranged from 1.16 to 16.53, with 11.62 at the limit. Finished steps report 93 executed passes and 20 memoized passes. Four steps were stopped by the tier's wall deadline, and 102 rows were marked `not started`.

| Step stopped at the wall limit | Wall s | CPU s |
|---|---:|---:|
| `evidence --all` | 39.6 | 81.4 |
| C2-T1k review | 27.5 | 13.5 |
| C1-S5-f1 review | 20.9 | 11.5 |
| M6-F2 review | 16.2 | 9.3 |

The pool completed four more rows between the last two samples before the limit. The stopped steps had only the final 16–40 wall seconds to run, used CPU during that interval, and the `evidence` process tree still held active JVM workers at cutoff. The table reports zero completed test failures and zero sets over their caps. Under `CLAUDE.md`'s busy-host wall-limit rule, this run counts for the review request.

```text
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
lake preflight (scripts/lake.sh --check)     ok                  0.0   1799.4      0.0
lake callers (scripts/lake.sh --census)      ok                  0.8   1799.4      1.2
content hash of the checkout                 ok                  0.9        -        -
install the achates command                  ok                  0.1   1797.0      0.2
achates fixtures lint                        ok                  0.3   1796.4      0.5
achates fixtures build                       ok                  1.1   1796.0      2.1
achates fixtures list                        ok                  0.5   1794.8      0.7
no forbidden keyword in AchatesExec, AchatesProof, ProofRegression ok                  0.8   1794.3      0.8
semantics sentence citations                 ok                  0.1   1793.4      0.1
deep verdict judge self-test                 ok                  1.0   1793.2      1.2
make check-promise                           ok                  0.0   1792.1      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1   1797.6      0.1
mutation runner self-test                    ok                 50.2   1793.2     56.2
gradle build                                 ok                654.7   1796.4      3.4
coverage rule (achates coverage)             ok                  0.9   1794.3      0.9
licenses of the public fixtures (achates licenses check) ok                  3.6   1794.3      2.3
build of generated code                      ok               1317.2   1581.6   2206.1
keys: the proof's reading of the reports     not started           -        -        -
golden IR and Lean of the fixtures           not started           -        -        -
JDK/Kotlin model closure (49 roots)          not started           -        -        -
make check-roles                             not started           -        -        -
proofs                                       ok               1365.3   1581.5    777.5
review fixtures: M8-T7-r9                    ok                 62.7   1238.8     40.7     1.08     37.5             -
review fixtures: M8-T7-r8                    not started           -        -        -
review fixtures: M8-T7-r7                    not started           -        -        -
review fixtures: M8-T7-r6                    ok (memoized)       0.0        -        -
review fixtures: M8-T7-r5                    ok                 64.9   1362.6     46.2     1.05     43.7             -
review fixtures: M8-T7-r12                   not started           -        -        -
review fixtures: M8-T7-r11                   ok (memoized)       0.0        -        -
review fixtures: M8-T7-r10                   not started           -        -        -
review fixtures: M8-T5u                      not started           -        -        -
review fixtures: M8-T5t                      not started           -        -        -
review fixtures: M8-T5q                      not started           -        -        -
review fixtures: M8-T5n                      ok                 85.8   1581.6     41.5     1.04     39.7             -
review fixtures: M8-T5l                      not started           -        -        -
review fixtures: M8-T5j                      not started           -        -        -
review fixtures: M8-T5i                      not started           -        -        -
review fixtures: M8-T5e                      not started           -        -        -
review fixtures: M8-T3c                      not started           -        -        -
review fixtures: M8-T3b                      not started           -        -        -
review fixtures: M8-T3a                      not started           -        -        -
review fixtures: M8-T1b                      not started           -        -        -
review fixtures: M8-F1                       ok (memoized)       0.0        -        -
review fixtures: M7-T8                       not started           -        -        -
review fixtures: M7-T1b                      not started           -        -        -
review fixtures: M6-T6                       ok                 51.1    714.1     35.5     1.10     32.2             -
review fixtures: M6-T6-act                   ok                 31.7    139.8     20.9     1.09     19.0             -
review fixtures: M6-T5                       not started           -        -        -
review fixtures: M6-T4e                      ok                 50.1   1055.4     37.6     1.10     34.1             -
review fixtures: M6-T4c                      ok                 59.8    584.7     27.7     1.14     24.2             -
review fixtures: M6-T4b                      ok                 38.0    433.1     34.9     1.11     31.5             -
review fixtures: M6-T4b-f1                   ok                 26.5     83.4     20.4     1.11     18.3             -
review fixtures: M6-T4a                      not started           -        -        -
review fixtures: M6-T3b                      not started           -        -        -
review fixtures: M6-T3a                      not started           -        -        -
review fixtures: M6-T2h                      not started           -        -        -
review fixtures: M6-T2g                      not started           -        -        -
review fixtures: M6-T2f                      ok                 37.7    358.2     28.6     1.10     25.9             -
review fixtures: M6-T2d                      ok                 33.2    318.9     25.3     1.10     23.0             -
review fixtures: M6-T2d-f1                   ok                 51.0    770.5     41.8     1.15     36.3             -
review fixtures: M6-T2c                      ok                 26.5    207.0     21.8     1.16     18.8             -
review fixtures: M6-T2b                      not started           -        -        -
review fixtures: M6-T2a                      ok                 46.5    864.7     32.2     1.13     28.5             -
review fixtures: M6-T1e                      not started           -        -        -
review fixtures: M6-T1d                      ok                 38.2    623.7     26.2     1.12     23.3             -
review fixtures: M6-T1c                      ok                 35.3    426.5     26.4     1.11     23.8             -
review fixtures: M6-T1b                      not started           -        -        -
review fixtures: M6-T1a                      ok                 29.9    180.3     27.2     1.09     24.8             -
review fixtures: M6-S1-f3                    ok (memoized)       0.0        -        -
review fixtures: M6-r12-f1                   ok (memoized)       0.0        -        -
review fixtures: M6-P1-f1                    ok                 31.1     82.8     20.5     1.11     18.4             -
review fixtures: M6-P1-f1-p7                 ok                 30.4     51.5     17.2     1.14     15.1             -
review fixtures: M6-P1-f1-mw                 not started           -        -        -
review fixtures: M6-G7                       ok (memoized)       0.0        -        -
review fixtures: M6-G5                       not started           -        -        -
review fixtures: M6-G4                       not started           -        -        -
review fixtures: M6-G4-r                     ok                 36.4    394.8     23.9     1.10     21.6             -
review fixtures: M6-G3                       ok                 47.3    818.0     30.5     1.09     27.9             -
review fixtures: M6-flake-f1                 ok (memoized)       0.0        -        -
review fixtures: M6-flake7                   ok                 31.1    171.2     20.7     1.09     18.8             -
review fixtures: M6-flake5                   ok (memoized)       0.0        -        -
review fixtures: M6-flake3-f1                ok (memoized)       0.0        -        -
review fixtures: M6-F7                       not started           -        -        -
review fixtures: M6-F6                       ok                 29.5    170.2     23.9     1.09     21.8             -
review fixtures: M6-F6b                      ok                 45.5    524.7     28.1     1.12     25.1             -
review fixtures: M6-F5                       ok                 36.6    500.7     24.7     1.12     21.8             -
review fixtures: M6-F4                       ok                 29.3     78.8     20.8     1.11     18.6             -
review fixtures: M6-F2                       OVER LIMIT         16.2     16.2      9.3     1.20      7.7             -
review fixtures: M6-F1                       not started           -        -        -
review fixtures: M6-F1b                      not started           -        -        -
review fixtures: M5-T8-f1                    ok (memoized)       0.0        -        -
review fixtures: M5-T7b                      not started           -        -        -
review fixtures: M5-T2-f1                    not started           -        -        -
review fixtures: M5-T2d                      not started           -        -        -
review fixtures: M5-T2c                      ok                 40.5    664.4     31.4     1.11     28.1             -
review fixtures: M5-T2b                      not started           -        -        -
review fixtures: M5-T2a                      ok                 28.9    271.5     24.4     1.12     21.7             -
review fixtures: M5-T1-f2                    not started           -        -        -
review fixtures: M5-T1-f1                    ok                 36.0    478.8     25.3     1.12     22.4             -
review fixtures: M5-T1d                      not started           -        -        -
review fixtures: M5-T1d-d3                   not started           -        -        -
review fixtures: M5-T1c                      not started           -        -        -
review fixtures: M5-T1b                      not started           -        -        -
review fixtures: M5-T1a                      not started           -        -        -
review fixtures: M5-T10b-port                ok                 29.8    150.3     22.9     1.09     20.8             -
review fixtures: M5-T10a                     ok (memoized)       0.0        -        -
review fixtures: M5-F4                       not started           -        -        -
review fixtures: M5-F3b                      ok                 52.6    767.0     29.1     1.15     25.3             -
review fixtures: M5-F3b-f3                   ok                 30.0    301.7     30.0     1.13     26.4             -
review fixtures: M5-F3b-f2                   not started           -        -        -
review fixtures: M5-F3b-f1                   not started           -        -        -
review fixtures: M5-F3a                      not started           -        -        -
review fixtures: M5-diffmemo                 not started           -        -        -
review fixtures: M5-deeprow-f1               not started           -        -        -
review fixtures: M4-T8e                      not started           -        -        -
review fixtures: M4-T6                       not started           -        -        -
review fixtures: M4-T4b                      ok                 37.1    463.9     26.5     1.12     23.6             -
review fixtures: M4-T4a                      ok                 28.7     56.6     24.9     1.11     22.3             -
review fixtures: M4-T3b                      not started           -        -        -
review fixtures: M4-T3a                      not started           -        -        -
review fixtures: M4-T2b                      not started           -        -        -
review fixtures: M4-T2a                      not started           -        -        -
review fixtures: M4-T1e                      not started           -        -        -
review fixtures: M4-T1d                      not started           -        -        -
review fixtures: M4-T1c                      not started           -        -        -
review fixtures: M4-T1a                      not started           -        -        -
review fixtures: M4-T16d                     not started           -        -        -
review fixtures: M4-T16c                     not started           -        -        -
review fixtures: M4-T16b                     not started           -        -        -
review fixtures: M4-T15b                     not started           -        -        -
review fixtures: M4-T15a                     not started           -        -        -
review fixtures: M4                          not started           -        -        -
review fixtures: M4-F4                       not started           -        -        -
review fixtures: M4-F2                       not started           -        -        -
review fixtures: M3-T6                       ok                 31.1    246.7     24.1     1.20     20.0             -
review fixtures: M3-T4a                      ok                 58.5   1297.5     36.9     1.08     34.1             -
review fixtures: M3-T3c                      not started           -        -        -
review fixtures: M3-T18                      not started           -        -        -
review fixtures: M3-T16b                     ok                 18.5    320.3     14.0     1.10     12.7             -
review fixtures: M3-T13a                     ok                 59.2   1176.0     30.5     1.07     28.4             -
review fixtures: M3-T11                      not started           -        -        -
review fixtures: M3-S1                       not started           -        -        -
review fixtures: M3-D2spike                  ok                 35.0    242.4     28.2     1.16     24.3             -
review fixtures: M2-T6a                      not started           -        -        -
review fixtures: M2-T3b                      ok                 33.4   1401.4     27.2     1.08     25.1             -
review fixtures: M2-T3a                      ok                 14.1    515.0      9.1     1.12      8.1             -
review fixtures: M2-T1e                      ok                  0.2   1367.7      0.1
review fixtures: M2-T1d                      ok                  0.1   1362.9      0.1
review fixtures: M2-S1                       not started           -        -        -
review fixtures: M1-T3                       ok                  9.2    442.5      6.9     none      6.9             -
review fixtures: M1-T1d                      ok                 18.5   1062.9     15.4     none     15.4             -
review fixtures: M1-T1a                      ok (memoized)       0.0        -        -
review fixtures: M1-S2                       not started           -        -        -
review fixtures: M1-S1                       ok                 24.5    834.4     15.4     1.09     14.1             -
review fixtures: M12-T9                      ok                 93.9   1495.5     49.0     1.08     45.2             -
review fixtures: M12-T7m                     ok                 60.9   1116.6     24.6     1.10     22.3             -
review fixtures: M12-T7l                     ok                 42.4    809.7     37.9     1.09     34.7             -
review fixtures: M12-T7k                     ok                 40.9    923.5     33.9     1.11     30.5             -
review fixtures: M12-T7j                     not started           -        -        -
review fixtures: M12-T7i                     ok                 38.4    285.4     26.4     1.12     23.5             -
review fixtures: M12-T7h                     not started           -        -        -
review fixtures: M12-T7g                     ok                 37.2    120.2     25.3     1.09     23.0             -
review fixtures: M12-T7f                     not started           -        -        -
review fixtures: M12-T7e                     not started           -        -        -
review fixtures: M12-T7d                     ok                 32.9     49.3     19.5     1.14     17.1             -
review fixtures: M12-T7c                     ok                 48.4   1111.5     33.2     1.10     30.1             -
review fixtures: M12-T7b                     not started           -        -        -
review fixtures: M12-T7a                     not started           -        -        -
review fixtures: M12-T6a                     ok                 47.8    882.4     32.0     1.08     29.5             -
review fixtures: M12-T5d                     ok                 45.5    216.0     29.4     1.16     25.4             -
review fixtures: M12-T5c                     ok                 43.9    215.4     28.2     1.16     24.3             -
review fixtures: M12-T5b                     not started           -        -        -
review fixtures: M12-T5a                     ok                 24.8    108.4     16.8     1.22     13.8             -
review fixtures: M12-T4                      ok                 41.8    662.6     32.0     1.11     28.7             -
review fixtures: M12-T4c                     ok                 32.3    390.9     28.9     1.10     26.1             -
review fixtures: M12-T3                      not started           -        -        -
review fixtures: M12-T2b                     not started           -        -        -
review fixtures: M12-T10b                    not started           -        -        -
review fixtures: M12-S7                      not started           -        -        -
review fixtures: M12-S4                      not started           -        -        -
review fixtures: M12-S3a                     not started           -        -        -
review fixtures: M12-F1                      ok (memoized)       0.0        -        -
review fixtures: M0-T6                       ok                 18.1   1044.2     11.5     1.10     10.4             -
review fixtures: M0-T5                       ok                 13.1    878.0      9.5     none      9.5             -
review fixtures: M0-T4                       not started           -        -        -
review fixtures: M0-T3b                      not started           -        -        -
review fixtures: C2-T2c                      ok (memoized)       0.0        -        -
review fixtures: C2-T1zc                     not started           -        -        -
review fixtures: C2-T1w                      ok                 31.7    140.4     24.2     1.09     22.0             -
review fixtures: C2-T1s                      ok                 45.2    969.0     37.4     1.10     33.9             -
review fixtures: C2-T1k                      OVER LIMIT         27.5     27.5     13.5     1.20     11.2             -
review fixtures: C1-S5-f1                    OVER LIMIT         20.9     20.9     11.5     1.20      9.6             -
review fixtures: C1-S4                       not started           -        -        -
review fixtures: C1-S4-f1                    not started           -        -        -
review fixtures: C1-S2-f2                    ok (memoized)       0.0        -        -
review fixtures: C1-N1                       ok                 56.6   1025.8     50.5     1.11     45.5             -
review fixtures: C1-codecache-f1             ok                 39.0    358.3     25.5     1.10     23.1             -
conformance --profile quick                  ok                  4.1   1367.2      3.7
determinism check (extract, lean twice, cmp) ok                105.6    620.8    140.7
near-miss quick (11 programs, all compilers) not started           -        -        -
review fixtures: M6-S1-f4                    ok                 65.0   1004.9     31.6     1.10     28.7             -
review fixtures: M6-flake8                   ok                 28.7    107.8     19.3     1.22     15.8             -
review fixtures: M6-flake6                   ok (memoized)       0.0        -        -
review fixtures: M5-t0warm                   not started           -        -        -
review fixtures: M3-T3b                      ok                 54.4    719.1     36.2     1.10     32.8             -
review fixtures: M3-T3a                      not started           -        -        -
review fixtures: M3-T1c                      not started           -        -        -
review fixtures: M3-T1a                      not started           -        -        -
review fixtures: M3-T12                      ok                 61.3    939.5     15.0     1.08     13.9             -
review fixtures: M3-R2                       not started           -        -        -
review fixtures: M2-T2b                      ok (memoized)       0.0        -        -
review fixtures: M2-T2a                      ok (memoized)       0.0        -        -
review fixtures: M2-T1c                      ok (memoized)       0.0        -        -
review fixtures: M2-T1a                      ok                  0.1   1141.4      0.1
review fixtures: M1-T6                       ok                 29.5   1141.2     22.6     1.13     19.9             -
review fixtures: M1-T2                       ok (memoized)       0.0        -        -
review fixtures: M12-T2d                     not started           -        -        -
diff --profile quick, fixtures + generated   ok                224.6    264.3    355.9
evidence --all                               OVER LIMIT         39.6     39.5     81.4
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.5  cpu   0.8  factor 1.00
  at    218.3  took   1.4  cpu   0.8  factor 1.04
  at    239.8  took   1.7  cpu   0.9  factor 1.12
  at    261.5  took   1.7  cpu   0.9  factor 1.07
  at    283.2  took   1.6  cpu   0.9  factor 1.09
  at    304.9  took   1.7  cpu   0.9  factor 1.14
  at    326.7  took   1.5  cpu   0.9  factor 1.13
  at    348.3  took   1.7  cpu   0.9  factor 1.10
  at    370.1  took   1.6  cpu   0.9  factor 1.08
  at    391.7  took   1.6  cpu   0.9  factor 1.13
  at    413.4  took   1.4  cpu   0.9  factor 1.08
  at    434.9  took   1.6  cpu   0.9  factor 1.10
  at    456.6  took   1.3  cpu   0.9  factor 1.07
  at    477.9  took   1.3  cpu   0.9  factor 1.08
  at    499.2  took   1.1  cpu   0.8  factor 1.05
  at    520.3  took   1.2  cpu   0.9  factor 1.10
  at    541.7  took   1.3  cpu   0.9  factor 1.08
  at    563.0  took   1.4  cpu   0.9  factor 1.10
  at    584.5  took   1.4  cpu   0.9  factor 1.08
  at    605.9  took   1.5  cpu   0.9  factor 1.10
  at    627.4  took   1.5  cpu   0.9  factor 1.12
  at    649.0  took   1.2  cpu   0.9  factor 1.07
  at    670.3  took   1.9  cpu   0.9  factor 1.13
  at    692.2  took   1.3  cpu   0.9  factor 1.10
  at    713.6  took   1.3  cpu   0.9  factor 1.10
  at    735.0  took   1.6  cpu   0.9  factor 1.14
  at    756.6  took   1.4  cpu   0.9  factor 1.10
  at    778.0  took   1.6  cpu   0.9  factor 1.11
  at    799.7  took   1.6  cpu   0.9  factor 1.11
  at    821.3  took   1.5  cpu   0.9  factor 1.11
  at    842.9  took   1.5  cpu   0.9  factor 1.10
  at    864.4  took  12.4  cpu   0.9  factor 1.11
  at    896.9  took   1.6  cpu   0.9  factor 1.11
  at    918.6  took   1.3  cpu   0.9  factor 1.08
  at    939.9  took   1.7  cpu   0.9  factor 1.16
  at    961.6  took   1.4  cpu   0.9  factor 1.13
  at    983.1  took   1.4  cpu   0.9  factor 1.09
  at   1004.6  took   1.4  cpu   0.9  factor 1.12
  at   1026.1  took   1.2  cpu   0.9  factor 1.09
  at   1047.4  took   2.0  cpu   0.9  factor 1.16
  at   1069.4  took   1.9  cpu   0.9  factor 1.15
  at   1091.3  took   1.5  cpu   0.9  factor 1.17
  at   1112.9  took   1.6  cpu   0.9  factor 1.10
  at   1134.5  took   1.9  cpu   1.0  factor 1.18
  at   1156.5  took   1.2  cpu   0.9  factor 1.11
  at   1177.8  took   1.7  cpu   0.9  factor 1.15
  at   1199.6  took   1.4  cpu   0.9  factor 1.12
  at   1221.0  took   2.9  cpu   0.9  factor 1.15
  at   1244.0  took   3.1  cpu   1.0  factor 1.22
  at   1267.2  took   2.2  cpu   0.9  factor 1.14
  at   1289.4  took   1.4  cpu   0.9  factor 1.12
  at   1310.9  took   1.6  cpu   0.9  factor 1.12
  at   1332.5  took   1.5  cpu   1.0  factor 1.18
  at   1354.1  took   1.6  cpu   0.9  factor 1.12
  at   1375.8  took   1.7  cpu   1.0  factor 1.19
  at   1397.6  took   1.5  cpu   0.9  factor 1.11
  at   1419.1  took   1.2  cpu   0.9  factor 1.11
  at   1440.3  took   1.4  cpu   0.9  factor 1.10
  at   1461.8  took   1.7  cpu   1.0  factor 1.20
  at   1483.6  took   1.5  cpu   0.9  factor 1.10
  at   1505.1  took   1.7  cpu   0.9  factor 1.15
  at   1526.9  took   1.5  cpu   0.9  factor 1.13
  at   1548.4  took   1.3  cpu   0.9  factor 1.12
  at   1569.7  took   1.7  cpu   1.0  factor 1.20
  at   1591.5  took   1.5  cpu   0.9  factor 1.16
  at   1613.1  took   1.7  cpu   1.0  factor 1.20
  at   1634.9  took   1.5  cpu   0.9  factor 1.09
  at   1656.5  took   1.7  cpu   0.9  factor 1.12
  at   1678.2  took   1.5  cpu   0.9  factor 1.09
  at   1699.8  took   1.4  cpu   1.0  factor 1.22
  at   1721.3  took   1.7  cpu   0.9  factor 1.15
  at   1743.0  took   1.5  cpu   0.9  factor 1.11
  at   1764.6  took   1.9  cpu   0.9  factor 1.14
  at   1786.6  took   2.1  cpu   1.0  factor 1.20
total FAILED, wall-clock limit wall=1800.5 limit=1800 C=7036.3 f=1.00 judged=7036.3 Q=4/1 S=2400.0 tier=gate host-load=11.62
```

## Round 1 — rejected (2026-11-27, reviewer)

On `3309d7882` (`C2: tv: request the review`), lane S1 (cores 12 to 15, 16 GB), the range `main...C2-T1n`. One finding, F1; its fixture fails on the branch, so the round is rejected. Everything else I built against the change held.

### The property

Every theorem `<fn>.tv` that builds states exactly what the validation check (`lean/AchatesProof/TvCheck/**`, unchanged) builds from the manifest and the document, and is checked by the kernel with the three standard axioms. What the commands add to a `Tv` module are the kinds decision "C2-T1m", item 1 (b) admits: `_tv_data_<n>` definitions and lemmas without a declaration range; a precomputed fact is a kernel-checked theorem, never an assumption, an axiom, an `implemented_by`, a trusted evaluation or a weaker statement. A declaration's work grows with the records it names and not with the document (item 1 (a)). No heartbeat count or option, recursion depth, chunk, count, comparison or rule of a result changes, and the trusted base, the scripts and the promise do not move. A valid document whose methods the emitter marks covered still builds and validates.

### Finding

**F1. A class named `callee:<class>` makes `TvEmitter` install one handle twice, and the package of an honest document does not build.**

- *What.* `TvEmitter.sourceList` names a list `<kind>:<owner>:<n>`. `ActivationSchedule.select` passes a method id as the owner (`active:<id>:<n>`). `prepareCalleeReadScope` passes `"callee:" + members.getFirst()` (`active:callee:<id>:<n>`). `docs/ir-spec.md` 2.2 excludes `. ; [ / # ( ) < > " \` from a class name, and not `:`; `LeanNames` writes `:` (ASCII 0x3A). So the id `callee:rv.M#t(I)I` of a method with a theorem gives the handle that the callee scope of `rv.M#t(I)I` gives, with another list. The library refuses the second (`ProductionActivation.install`: `tv.active.duplicate`), three commands after it fail, `lake build Tv` fails, and the check refuses the package (`package.build`): none of the document's accepted methods is validated, though each record says `tv-covered: yes`.
- *The program.* `tests/fixtures/review/C2-T1n/tools/gen_handles.py <out> 'callee:rv.M'`: a marker helper `rv.M#h$default(ILjava/lang/Object;)I` that calls `rv.M#t(I)I`, its caller `rv.M#use(I)I`, and `callee:rv.M#t(I)I`. `achates check` accepts three methods, `achates lean` exits 0 and writes three theorems. On the branch:
  ```text
  error: Tv.lean:195:0: tv.active.duplicate
  error: Tv.lean:209:0: tv.callee.summary.unprepared: "rv.M#t(I)I"
  error: Tv.lean:211:0: tv.callee.summary.unprepared: "rv.M#h$default(ILjava/lang/Object;)I"
  error: Tv.lean:235:0: achates_tv_helper: rv.M#h$default(ILjava/lang/Object;)I: tv.activation.unprepared
  refused	<package>	package.build	build Tv first
  ```
  Its honest twin, the same document with the class `calleeXrv.M`: `tv-check: 3 accepted, 3 validated, 0 uncovered`.
- *Its weight.* It is a coverage failure, not a soundness one: nothing false builds. No Java or Kotlin compiler writes `:` in a class name, so the document is a hand-made class file's or a hand-written IR document's; the IR admits it, `achates check` and `achates lean` accept it, and `main` writes no handle, so the change is what makes it fail. The brief asks for methods whose facts collide by name; this is the one I found.
- *The same kind, searched over the whole change.* Every string the emitter composes from a name: `sourceList`'s four owner families (`select`: a method id; `prepareCalleeReadScope`: `callee:` and a method id; `negativeCycle`: `ancestry:` and a class name; `typingSource`: `class-type:true` and `class-type:false`, once a document) and the `read` kind (a method id only). A method id holds `#` and a class name does not (2.2), so `ancestry:<class>` and `class-type:<bool>` are no method id; a callee scope's first member is taken once (`reached` is a set, the components are disjoint); `typing` runs once. `<owner>:<n>` splits at its last colon, so two owners of one family never give one handle. The writer's part names (`#methodsmethodspart<n>`, `#entriespart<n>`, `#method<n>`) begin with `#`, which no name of a document holds. On the Lean side the handles are opaque strings and every other cache is keyed with the document's term (`mkApp doc id`, `key doc name`). **One instance: `select`'s owner against `prepareCalleeReadScope`'s.**
- *The repair* (word for word; `frontend/emit/src/main/java/achates/emit/TvEmitter.java`, `prepareCalleeReadScope`): replace `"callee:" + members.getFirst()` by `"#callee:" + members.getFirst()`. No method id begins with `#` (its class is not empty and holds no `#`), so no owner of `select` equals it; `ancestry:` and `class-type:` do not begin with `#` either. Then: the five goldens that hold a callee scope move by that string (`kotlinc/review/M4/KRejects`, `kotlinc/kotlin/tricky/KtDataCopy`, `kotlinc/kotlin/tricky/KtDefaultArgs`, `kotlinc/kotlin/spec/KtDataClass`, `kotlinc/kotlin/spec/TvKtDefault`; 152 lines, no other golden, none of the prover's nine products), and `TvEmitterTest` gains the document of `gen_handles.py` (no handle of its `Tv.lean` twice). No library file, review set or pin names `active:callee:`.
- *The repair checked.* `TvEmitter.java` with that one string changed, compiled against the installed CLI's jars and put first on its class path: the F1 document's package builds and `tv-check: 3 accepted, 3 validated, 0 uncovered`; `KtDefaultArgs`'s package (golden document and manifest) differs from its golden in 40 lines of `Tv.lean`, all the handle, builds, and `tv-check: 18 accepted, 18 validated, 0 uncovered`.
- *The fixture.* `tests/fixtures/review/C2-T1n/run.sh`, part 2: gate, `FAIL F1 handles: handles (F1): 1 installed twice with different owners: "active:callee:rv.M#t(I)I:0"`; `--deep`, `FAIL F1 the class callee:rv.M: the package does not build: error: Tv.lean:195:0: tv.active.duplicate`. With the repair both pass.

### The set filed: `tests/fixtures/review/C2-T1n/`

`run.sh [--deep] [<repo root>]`, `README.md`, `tools/{judge.py, kinds.lean, gen_handles.py, gen_bounds.py, gen_cycle.py, gen_tree.py}`, `probes/Uni.java`, `expected/cycles.tsv`. No file carries the fixture marker (tools and inputs of `run.sh`). No timed assertion, so no entry in `TIMED_REVIEW_SETS`. Gate part 14 s wall; `--deep` 959 s wall beside two other builds, its checks under 5 GB. The gate's part also ran in the deep tier's scratch copy (`review_scratch`), with the same lines.

`bash tests/fixtures/review/C2-T1n/run.sh --deep .` on the branch: exit 1, 19 PASS, 2 FAIL (both F1):

```text
PASS: static: 297 modules of lean/AchatesProof/Tv: no option, heartbeat call, trusted evaluation or keyByteLimit; every auxiliary lemma of the library added under commitIfNoEx with Elab.async off
FAIL F1 handles: handles (F1): 1 installed twice with different owners: "active:callee:rv.M#t(I)I:0"
PASS: header: pkg/Tv.lean sets maxRecDepth 16384 and no other option
PASS: F1: the three accepted methods are marked covered
FAIL F1 the class callee:rv.M: the package does not build: error: Tv.lean:195:0: tv.active.duplicate
PASS: F1's plain twin, the class calleeXrv.M: 3 accepted, 3 validated, 0 uncovered
PASS: kinds: 3 theorems with a range, each `<fn>.tv` as written; 466 lemmas and 109 `_tv_data` definitions without one (10 of Lean's matcher definitions); no axiom, no other kind, no equation of a model realized
PASS: axioms: calleeXrv.M.t.tv close with the standard axioms; rv.M.t.tv,rv.M.use.tv do not
PASS: bound: 512 theorems, no record `document.size` (512 records)
PASS: bound: 513 records `document.size`, uncovered, no theorem and no command of the library
PASS: bound: 257 theorems, no record `document.size` (257 records)
PASS: bound: 257 records `document.size`, uncovered, no theorem and no command of the library
PASS: order: names that sort apart by UTF-8 bytes and by UTF-16 units: 7 accepted, 7 validated, 0 uncovered
PASS: kinds: 7 theorems with a range, each `<fn>.tv` as written; 1153 lemmas and 305 `_tv_data` definitions without one (10 of Lean's matcher definitions); no axiom, no other kind, no equation of a model realized
PASS: faces in: 41 methods covered, each with its theorem
PASS: cycle faces within the bound and at the three limits: 41 accepted, 41 validated, 0 uncovered
PASS: kinds: 41 theorems with a range, each `<fn>.tv` as written; 4498 lemmas and 1027 `_tv_data` definitions without one (10 of Lean's matcher definitions); no axiom, no other kind, no equation of a model realized
PASS: faces past: 58 methods of blocks `call.component`, 7 callers uncovered by the coverage rule, no theorem
PASS: cycle faces one past each: 65 accepted, 0 validated, 65 uncovered
PASS: an activation of 329 methods, 329 theorems: 329 accepted, 329 validated, 0 uncovered
PASS: kinds: 329 theorems with a range, each `<fn>.tv` as written; 41582 lemmas and 9552 `_tv_data` definitions without one (10 of Lean's matcher definitions); no axiom, no other kind, no equation of a model realized
C2-T1n review: 2 FAILED
```

What each part holds, beside F1:

- **The cycle part at the validation's bound** (task item 5, third line; `expected/cycles.tsv`). Within: 12 methods of 5 parameters at 25 statements (the real shape at the face), 16 methods of 8 with chains of 38, 8 methods of 16 at 30 statements (`CALL_WIDTH_TV` and `CALL_PARAMS_TV` at once), the loop of 45 live locals at 2 if/else statements (48 parameters a function, `WIDTH_TV`): 41 theorems, all validated. One past each (26, 39, 31 and 3; 7 methods of 17 parameters; 13 methods of 10, 130 in all; 46 live locals): every method of the block `call.component`, every caller uncovered without that kind, no theorem, and the check accepts the package with 65 uncovered. The sizes are the decision's, to the unit: the code and decision "C2-T1ze" agree at every face.
- **The document's bounds** at the command line, emitted only (decision "C2-T1zh", item 5): 512 theorems and 513; 2,047 class records under `java.lang.Object` (2,048 class-side names) and one more. `docs/naming.md`'s sentence reads as the code counts.
- **Order.** `probes/Uni.java`: methods, static tables and classes named with U+FF21 and U+1D400, which sort one way by UTF-8 bytes and the other by UTF-16 units, a call cycle among them. The emitter sorts what the order commands read by UTF-8 bytes (`compareUtf8`); its `TreeSet`s in Java's own order only choose the order of lines.
- **An activation above one part.** `top` reaches 329 methods (two leaves of the active list and their join) in a document of 329 theorems (two parts of the methods list; `achates_tv_checked` every eight theorems).
- **The document edited under its package.** The twin's package with the `Ir.lean` of the document whose `rv.M#t` adds 3: `rv.M.t.tv` and `rv.M.use.tv` (through the helper) fail at their own proof (`stuck at statement /body/0 (return), forward`), `calleeXrv.M.t.tv` closes. The facts are computed in the build that reads the document, so a stale fact has nowhere to come from.
- **Kinds** (`tools/kinds.lean`, every constant of each built `Tv` module, four packages, 59,112 declarations; F1's own package does not build): a declaration with a range is a theorem `<fn>.tv` the emitter wrote, and each of those has one; every other is a theorem or a `_tv_data_<n>` definition without a range, or one of Lean's ten matcher definitions; no axiom (so no recovery axiom of a refused `addDecl` either), no opaque constant, and no `eq_def`, `eq_unfold` or `eq_<n>` of a function of the package (decision "C2-T1zd", items 2 and 3), the cycles' members included.

### Item 5's sets, restored and run

`review/M12-T5b` and `review/M12-T5d` have the sizes they had before M12-S7's cut (decision "C2-T1m", item 1 (e)); documents' sizes, which decision "C2-T1zb" leaves as they are, and the thirty is inside its envelope of 32.

| Set | Command | Exit | Deciding lines |
|---|---|---|---|
| M12-T5b | `run.sh .` | 0 | `M12-T5b: 0 failure(s)` |
| M12-T5b | `run.sh --deep .`, the cycle of thirty, one theorem at a time (the planter as M12-S7 left it) | 0, 265 s | `ok rv.Gap#f0(I)I: closes` to `ok rv.Gap#f29(I)I: closes`; `M12-T5b: 0 failure(s)` |
| M12-T5b | `run.sh --deep .`, the thirty built together (the planter's `Elab.async false` line removed; decision "C2-T1u", item 2) | 0, 360 s | the same thirty; `M12-T5b: 0 failure(s)` |
| M12-T5d | `run.sh .` | 0 | `M12-T5d: 0 failure(s)` |
| M12-T5d | `run.sh --deep .`, steps 8, 9, 10 and 12 at 470 methods, 313 classes, 66 value classes of 79, one candidate among 112 | 0, 2,500 s beside two other builds | below |

```text
ok pad300: rdK, rdT, absI and areaNew close with the standard axioms at 470 methods
ok: rdK, rdT, absI, areaNew and k close with the standard axioms in the 470-method document whose padding has call and read rows
ok: rdK, rdT, absI, areaNew and k close with the standard axioms in the document of 470 methods and 313 classes
ok: 20 theorems close with the standard axioms in step 10's document of 313 classes
ok: 28 theorems close with the standard axioms in the document with two groups of structured classes (35 classes)
ok: 1 theorems close with the standard axioms in the document of 79 classes, 66 of them value classes
ok: 1 theorems close with the standard axioms in the document of 112 classes, one of them a value candidate
M12-T5d: 0 failure(s)
```

Both sets' plants are refused as pinned in these runs (M12-T5b's 44 planted theorems and its 7 patches; M12-T5d's steps 6, 11 and 13 and its 14 patches). The other sets of the impact rule are the request's table; I repaired and ran them on `b132df5d0` (`67c9fdc53`) and did not run them again, the trusted paths being unchanged since.

### What I tried that did not break it

- **The diff's reach.** Nothing under `lean/AchatesProof/TvCheck/**`, `lean/AchatesExec/**`, `frontend/ir/**`, `scripts/**`, `docs/promise/**`, the build's configuration or a governance path is in the range. The 1,757 `Tv.lean` files (1,748 goldens, nine products) have no removed line, and every added line is blank or a command `achates_tv_<name> …` (99 names, 407,663 lines); no golden of another module moves; the emitted header still sets `maxRecDepth 16384` and nothing else.
- **The library's text** (28,170 lines of diff). No `set_option` but the linters' and `autoImplicit` that `main` holds; no `maxHeartbeats`, `withHeartbeats`, `withCurrHeartbeats`; no `native_decide`, `ofReduceBool`, `implemented_by`, `unsafe`, `axiom`, `sorry`; `keyByteLimit` is gone and no branch is chosen by a size (the bounds throw: `tv.active.bound`, `tv.source.bound`). Declarations enter by three routes only: `mkAuxLemma` under `commitIfNoEx` with `Elab.async` off (`DocumentFacts.equation` and `proof`, `ValueGraph.closedEquation?`, `PreparedFixedPoint`), `mkAuxDefinitionFor … _tv_data`, and `main`'s `Method.lean`. A cache holds a proved constant under its closed proposition or under a key with the document's term; a wrong entry can only fail a kernel check. The routes that read no prepared fact remain for a document no command registered (hand-written input, the library's tests), chosen by registration and never by size, and a registered document with a fact missing stops (`…unprepared`).
- **`docs/naming.md`.** The `call.component` paragraph is decision "C2-T1ze", item 2's sentence word for word; the `document.size` sentence states the three bounds as `outsideDocumentBounds` counts them. `withinValidationBound` is 512 J + 4,096 N + Q + 8 P + 512 A ≤ 8,388,608 with the three limits, a method of a block being a function that is its method's own model.
- **The writer's parts mirrored.** `classWriterNodes` and `writerLeafSizes` against `IrLeanWriter.RecordWriter` (a class of 256 fields or more counts 1, else 1 + its fields; the same cut; `namedPartCount`'s numbering of leaves, then parents).
- **Probes not filed**, each built and checked: a marker helper that calls `java.lang.Math#abs(I)I`, a helper that calls a helper, and a method that calls both: 2 of 2 validated; an unmarked superclass cycle of three, a class below it, a class with an absent superclass, beside a final class: 2 accepted, 2 validated, the negative-ancestry commands building.
- **A fact of another document.** Not built as a package: every cache but the handle table is keyed with the document's term, the handle table holds lists of names and no fact, and a theorem that builds is kernel-checked whatever a cache returned; the edited-document plant above is the form of it that a package can take.

### Observations (no finding)

- **O1. A method of 300 calls.** `Fan#top`, 300 calls of 300 leaf methods in one body, reaches the default heartbeats in its own walk (`stuck at statement /body/476 (assign), forward`, at `isDefEq`), and its caller with it (`in callee Fan#top(I)I`); the package then does not build, though its 300 leaf theorems close. It is the method's own cost, which item 1 (a) allows to grow with what the method reaches, and 300 calls a body is above the size scope's forty; a repeated shape, so a measurement. I did not run it on `main`. The tree of part 6 has the same activation at forty calls a body and validates.
- **O2.** `ActivationSchedule.fieldText` writes `ſ`, `ı`, `İ` and U+212A as `\u` escapes in a field key and in no other literal. The strings are equal and nothing fails; the note does not say why field keys alone.
- **O3. Costs, recorded only.** The tree: build 305 s, check 191 s; the cycle faces: build 202 s, check 127 s; a package's `Tv` module holds about 126 lemmas and 29 data definitions a theorem. M12-T5d's deep part at the restored sizes took 2,500 s wall beside two other builds (1,558 s at the cut sizes).
- **O4.** A theorem of a reference method still closes when its two `achates_tv_reference_direction` lines are taken away (`review/M12-T5d`'s `tools/mini.py` keeps a record without them): the tactic proves the two simulations itself. They are the method's own proof, not a fact over the document, so item 1 (a) is not touched.

### For round 2

The repair of F1 and what it touches: `TvEmitter.java`'s one string, its test, the five goldens, `tests/fixtures/review/C2-T1n/run.sh --deep .` exit 0.

## Response to round 1 (builder)

Commit `6f9fc90e9` repairs F1. `TvEmitter.prepareCalleeReadScope` uses
the `#callee:` owner prefix. IR spec §2.2 requires a nonempty class name
at the start of an ordinary method id. The prefix places callee scopes
outside that owner space. The audit found one collision class.

`TvEmitterTest.calleeReadScopeAndPrefixedMethodHaveDistinctHandles`
recreates the four-method document and checks that the emitter writes
three theorems and installs each active handle once. The 35 fast `TvEmitterTest` cases
passed, and regeneration matched all five goldens after the handle
substitution.

| Command | Exit | Wall (s) | Summary |
|---|---:|---:|---|
| `bash tests/fixtures/review/C2-T1n/run.sh --deep .` | 0 | 768 | `C2-T1n review: ok` |
| `bash scripts/proof-models.sh --check` | 0 | 5 | `proof-models: ok (9 model(s) match the emitter)` |
| `bash tests/fixtures/review/C1-S4/run.sh .` | 0 | 5 | `C1-S4 review fixtures: all ok` |
| `bash tests/fixtures/review/C1-S4/run.sh --deep .` | 0 | 17 | `C1-S4 review fixtures: all ok` |
| `bash tests/fixtures/review/C2-T1k/run.sh .` | 0 | 17 | `C2-T1k review: ok` |
| `bash tests/fixtures/review/C2-T1k/run.sh --deep .` | 0 | 129 | `C2-T1k review: ok` |
| `bash tests/fixtures/review/C2-T1n/run.sh .` | 0 | 8 | `C2-T1n review: ok` |
| `bash tests/fixtures/review/C2-T1s/run.sh .` | 0 | 33 | `C2-T1s review: ok` |
| `bash tests/fixtures/review/C2-T1s/run.sh --deep .` | 0 | 1505 | `C2-T1s review: ok` |
| `bash tests/fixtures/review/C2-T2c/run.sh .` | 0 | 0 | `C2-T2c review set: all ok` |
| `bash tests/fixtures/review/C2-T2c/run.sh --deep .` | 0 | 2819 | `C2-T2c review set: all ok` |
| `bash tests/fixtures/review/M12-S7/run.sh .` | 0 | 15 | `M12-S7: 0 failure(s)` |
| `bash tests/fixtures/review/M12-S7/run.sh --deep .` | 0 | 363 | `M12-S7: 0 failure(s)` |
| `bash tests/fixtures/review/M12-T4/run.sh .` | 0 | 25 | `M12-T4 review: 0 failure(s)` |
| `bash tests/fixtures/review/M12-T5a/run.sh .` | 0 | 14 | `M12-T5a: 0 failure(s)` |
| `bash tests/fixtures/review/M12-T5a/run.sh --deep .` | 0 | 127 | `M12-T5a: 0 failure(s)` |
| `bash tests/fixtures/review/M12-T5b/run.sh .` | 0 | 11 | `M12-T5b: 0 failure(s)` |
| `bash tests/fixtures/review/M12-T5b/run.sh --deep .` | 0 | 241 | `M12-T5b: 0 failure(s)` |
| `bash tests/fixtures/review/M12-T5c/run.sh .` | 0 | 24 | `M12-T5c: 0 failure(s)` |
| `bash tests/fixtures/review/M12-T5c/run.sh --deep .` | 0 | 171 | `M12-T5c: 0 failure(s)` |
| `bash tests/fixtures/review/M12-T5d/run.sh .` | 0 | 24 | `M12-T5d: 0 failure(s)` |
| `bash tests/fixtures/review/M12-T5d/run.sh --deep .` | 0 | 2008 | `M12-T5d: 0 failure(s)` |
| `bash tests/fixtures/review/M12-T6a/run.sh .` | 0 | 27 | `M12-T6a review: ok (8 plants)` |
| `bash tests/fixtures/review/M12-T7a/run.sh .` | 0 | 11 | `M12-T7a review: 0 failure(s)` |
| `bash tests/fixtures/review/M12-T7a/run.sh --deep .` | 0 | 590 | `M12-T7a review: 0 failure(s)` |
| `bash tests/fixtures/review/M12-T7b/run.sh .` | 0 | 6 | `M12-T7b review: ok` |
| `bash tests/fixtures/review/M12-T7b/run.sh --deep .` | 0 | 240 | `M12-T7b review: ok` |
| `bash tests/fixtures/review/M12-T7c/run.sh .` | 0 | 29 | `M12-T7c review: ok` |
| `bash tests/fixtures/review/M12-T7c/run.sh --deep .` | 0 | 2240 | `M12-T7c review: ok` |
| `bash tests/fixtures/review/M12-T7d/run.sh .` | 0 | 16 | `M12-T7d review: ok` |
| `bash tests/fixtures/review/M12-T7d/run.sh --deep .` | 0 | 201 | `M12-T7d review: ok` |
| `bash tests/fixtures/review/M12-T7e/run.sh .` | 0 | 14 | `M12-T7e review: ok` |
| `bash tests/fixtures/review/M12-T7e/run.sh --deep .` | 0 | 1686 | `M12-T7e review: ok` |
| `bash tests/fixtures/review/M12-T7g/run.sh .` | 0 | 21 | `M12-T7g review: ok` |
| `bash tests/fixtures/review/M12-T7g/run.sh --deep .` | 0 | 306 | `M12-T7g review: ok` |
| `bash tests/fixtures/review/M12-T7h/run.sh .` | 0 | 8 | `M12-T7h review: all checks passed` |
| `bash tests/fixtures/review/M12-T7h/run.sh --deep .` | 0 | 70 | `M12-T7h review: all checks passed` |
| `bash tests/fixtures/review/M12-T9/run.sh .` | 0 | 44 | `M12-T9 review: all checks passed` |
| `bash tests/fixtures/review/M12-T9/run.sh --deep .` | 0 | 1628 | `M12-T9 review: all checks passed` |
| `bash tests/fixtures/review/M1-T6/run.sh .` | 0 | 16 | `M1-T6 review fixtures: all ok` |
| `bash tests/fixtures/review/M2-T3b/run.sh .` | 0 | 14 | `M2-T3b review fixtures: all ok` |
| `bash tests/fixtures/review/M2-T3b/run.sh --deep .` | 0 | 176 | `M2-T3b review fixtures: all ok` |
| `bash tests/fixtures/review/M3-T18/run.sh .` | 0 | 0 | `M3-T18 review set: all ok` |
| `bash tests/fixtures/review/M3-T18/run.sh --deep .` | 0 | 6510 | `M3-T18 review set: all ok` |
| `bash tests/fixtures/review/M5-F3a/run.sh .` | 0 | 9 | `M5-F3a review set: all ok` |
| `bash tests/fixtures/review/M5-F3a/run.sh --deep .` | 0 | 1033 | `M5-F3a review set: all ok` |
| `bash tests/fixtures/review/M5-F4/run.sh .` | 0 | 5 | `M5-F4 review fixtures: all ok` |
| `bash tests/fixtures/review/M5-F4/run.sh --deep .` | 0 | 82 | `M5-F4 review fixtures: all ok` |
| `bash tests/fixtures/review/M6-F2/run.sh .` | 0 | 11 | `M6-F2 review fixtures: all ok` |
| `bash tests/fixtures/review/M6-F2/run.sh --deep .` | 0 | 15 | `M6-F2 review fixtures: all ok` |
| `bash tests/fixtures/review/M6-F4/run.sh .` | 0 | 12 | `M6-F4 review fixtures: all ok` |
| `bash tests/fixtures/review/M6-F4/run.sh --deep .` | 0 | 24 | `M6-F4 review fixtures: all ok` |
| `bash tests/fixtures/review/M6-F5/run.sh .` | 0 | 14 | `M6-F5 review fixtures: all ok` |
| `bash tests/fixtures/review/M6-F5/run.sh --deep .` | 0 | 40 | `M6-F5 review fixtures: all ok` |
| `bash tests/fixtures/review/M8-T7-r9/run.sh .` | 0 | 36 | `PASS: both names preserve the missing-witness refusal` |

- `PASS: handles: 5 handles, each installed once`
- `PASS: F1 the class callee:rv.M: 3 accepted, 3 validated, 0 uncovered`

Full logs are under `build/C2-T1n-round1/`.

Gate next.

### Round 2 lane T gate

`setsid -w make gate </dev/null >build/gate-3.log 2>&1` exited 2 after 1,502.9 wall seconds.
All checks finished, with 198 executed passes and 29 memoized passes.
The judged CPU time was 5,328.5 seconds at factor 1.00, above the
2,400.0-second share. No set exceeded its cap and no step reached
the 1,800-second wall limit. The run counts under CLAUDE.md's
budget rule.

The full log is 5,231,939 bytes with SHA-256
`f0d13e0a7ec79e9150fd54f2a248745c8d8c6d63cc36fd846ca6c4aba900a9e2`. The table is on
lines 50,087 through 50,367.

The full patch check exited 1 with all six exceptions pinned. The M3-T18
judge exited 0 across 135 entries, with zero newly stale patches. See
`docs/notes/c2-t1n.md`, “Round 2 lane T patch check and gate.”

```text
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
lake preflight (scripts/lake.sh --check)     ok                  0.0   1799.4      0.0
lake callers (scripts/lake.sh --census)      ok                  0.8   1799.3      1.2
content hash of the checkout                 ok                  0.9        -        -
install the achates command                  ok                  0.1   1797.0      0.2
achates fixtures lint                        ok                  0.3   1796.4      0.5
achates fixtures build                       ok                  2.3   1796.0      2.5
achates fixtures list                        ok                  0.5   1793.6      0.7
no forbidden keyword in AchatesExec, AchatesProof, ProofRegression ok                  0.8   1793.1      0.8
semantics sentence citations                 ok                  0.1   1792.2      0.1
deep verdict judge self-test                 ok                  0.8   1792.0      1.2
make check-promise                           ok                  0.0   1791.1      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1   1797.6      0.1
mutation runner self-test                    ok                 49.2   1792.0     55.9
gradle build                                 ok                662.2   1796.4      3.5
golden IR and Lean of the fixtures           ok                  2.4    541.3      2.9
JDK/Kotlin model closure (49 roots)          ok                  2.4    529.4      2.2
make check-roles                             ok                 82.1    622.6     65.6
proofs                                       ok                215.7   1576.0    108.2
review fixtures: C1-codecache-f1             ok                 33.7    985.7     24.6     1.13     21.6       82/68ms
review fixtures: C1-N1                       ok                 52.4   1218.0     49.5     1.13     43.6     159/121ms
review fixtures: C1-S2-f2                    ok (memoized)       0.0        -        -
review fixtures: C1-S4-f1                    ok                  7.9    556.9      8.3     none      8.3         8/3ms
review fixtures: C1-S4                       ok                  8.5    558.9      8.0     none      8.0         7/2ms
review fixtures: C1-S5-f1                    ok                 20.3    771.0     19.5     1.06     18.3       26/20ms
review fixtures: C2-T1k                      ok                 18.2    771.2     16.0     1.06     15.0       24/17ms
review fixtures: C2-T1n                      ok                  9.5    826.0      7.9     1.08      7.3       15/15ms
review fixtures: C2-T1s                      ok                 40.6   1050.8     37.3     1.04     35.8       80/67ms
review fixtures: C2-T1w                      ok                 24.5    850.7     23.6     1.07     21.9       33/28ms
review fixtures: C2-T1zc                     ok                  9.0    606.1      9.4     none      9.4        10/8ms
review fixtures: C2-T2c                      ok (memoized)       0.0        -        -
review fixtures: M0-T3b                      ok                  2.7    561.8      1.7     none      1.7         2/1ms
review fixtures: M0-T4                       ok                  4.3    618.7      4.4     none      4.4         4/4ms
review fixtures: M0-T5                       ok (memoized)       0.0        -        -
review fixtures: M0-T6                       ok (memoized)       0.0        -        -
review fixtures: M12-F1                      ok (memoized)       0.0        -        -
review fixtures: M12-S3a                     ok                  7.5    548.9      6.3     1.06      5.9         9/5ms
review fixtures: M12-S4                      ok                  2.2    530.5      2.2     none      2.2         1/0ms
review fixtures: M12-S7                      ok                 17.2    747.0     15.5     1.06     14.5       31/34ms
review fixtures: M12-T10b                    ok                  5.9    541.3      6.0     none      6.0         5/5ms
review fixtures: M12-T2b                     ok                  4.2    535.3      4.9     none      4.9         8/5ms
review fixtures: M12-T2d                     ok                 14.2    676.0     17.3     1.06     16.3       14/14ms
review fixtures: M12-T3                      ok                  8.1    578.7      8.2     none      8.2         9/6ms
review fixtures: M12-T4c                     ok                 24.7    875.6     28.4     1.05     27.0       36/30ms
review fixtures: M12-T4                      ok                 40.9   1026.9     30.4     1.04     29.2      107/95ms
review fixtures: M12-T5a                     ok                 16.8    774.0     14.9     1.06     14.0       28/20ms
review fixtures: M12-T5b                     ok                 15.3    677.0     12.7     1.06     11.9       15/15ms
review fixtures: M12-T5c                     ok                 31.3   1042.3     25.2     1.04     24.2       56/45ms
review fixtures: M12-T5d                     ok                 28.9   1071.2     25.6     1.07     23.8       51/48ms
review fixtures: M12-T6a                     ok                 30.3   1081.4     28.6     1.05     27.1       35/35ms
review fixtures: M12-T7a                     ok                 14.4    637.3     15.0     1.10     13.6       18/16ms
review fixtures: M12-T7b                     ok                  7.4    550.1      6.7     1.06      6.3        11/6ms
review fixtures: M12-T7c                     ok                 35.1   1137.5     32.3     1.12     28.6       15/10ms
review fixtures: M12-T7d                     ok                 20.7    886.7     17.7     1.07     16.5       34/26ms
review fixtures: M12-T7e                     ok                 15.3    678.7     13.9     1.06     13.1       17/16ms
review fixtures: M12-T7f                     ok                 18.6    750.5     17.6     1.06     16.5       35/38ms
review fixtures: M12-T7g                     ok                 24.6    933.1     22.5     1.05     21.4       24/20ms
review fixtures: M12-T7h                     ok                  9.1    585.3      8.6     none      8.6         5/4ms
review fixtures: M12-T7i                     ok                 26.8    953.1     23.5     1.05     22.3       40/31ms
review fixtures: M12-T7j                     ok                 20.2    648.4     14.8     1.10     13.5       35/32ms
review fixtures: M12-T7k                     ok                 54.3   1007.7     34.0     1.10     30.7     165/143ms
review fixtures: M12-T7l                     ok                 34.0   1042.0     38.4     1.04     36.8       58/49ms
review fixtures: M12-T7m                     ok                 55.2   1291.7     24.4     1.10     22.2       57/47ms
review fixtures: M12-T9                      ok                 84.2   1464.3     49.2     1.10     44.6      113/98ms
review fixtures: M1-S1                       ok                 15.7    908.4     14.6     1.04     14.0       17/10ms
review fixtures: M1-S2                       ok                  5.7    752.8      7.7     none      7.7         7/7ms
review fixtures: M1-T1a                      ok (memoized)       0.0        -        -
review fixtures: M1-T1d                      ok                 15.3   1042.3     15.3     1.04     14.6       36/29ms
review fixtures: M1-T2                       ok (memoized)       0.0        -        -
review fixtures: M1-T3                       ok (memoized)       0.0        -        -
review fixtures: M1-T6                       ok                 18.5   1133.8     22.3     1.12     19.8        10/5ms
review fixtures: M2-S1                       ok                  7.7    645.2     11.1     none     11.1       15/13ms
review fixtures: M2-T1a                      ok                  0.1   1134.0      0.1
review fixtures: M2-T1c                      ok (memoized)       0.0        -        -
review fixtures: M2-T1d                      ok                  0.1   1218.2      0.1
review fixtures: M2-T1e                      ok                  0.2   1292.2      0.1
review fixtures: M2-T2a                      ok (memoized)       0.0        -        -
review fixtures: M2-T2b                      ok (memoized)       0.0        -        -
review fixtures: M2-T3a                      ok (memoized)       0.0        -        -
review fixtures: M2-T3b                      ok                 31.2   1379.8     27.2     1.09     24.9       44/40ms
review fixtures: M2-T6a                      ok                 16.6    728.1     17.6     1.08     16.3       29/22ms
review fixtures: M3-D2spike                  ok                 24.7    900.1     25.2     1.07     23.5       43/32ms
review fixtures: M3-R2                       ok                 11.6    617.9     10.5     1.04     10.1       15/11ms
review fixtures: M3-S1                       ok                  9.4    564.2     11.8     none     11.8        10/4ms
review fixtures: M3-T11                      ok                 18.4    683.2     14.8     1.06     13.9       19/17ms
review fixtures: M3-T12                      ok                 49.8   1124.5     14.5     1.05     13.7       22/17ms
review fixtures: M3-T13a                     ok                 47.9   1266.3     30.5     1.11     27.3       78/58ms
review fixtures: M3-T16b                     ok (memoized)       0.0        -        -
review fixtures: M3-T18                      ok                  0.2    501.5      0.2     none      0.2         0/0ms
review fixtures: M3-T1a                      ok                  0.2    498.2      0.1
review fixtures: M3-T1c                      ok                 10.3    576.9     14.8     1.05     14.0       19/12ms
review fixtures: M3-T3a                      ok                  0.1    498.5      0.1
review fixtures: M3-T3b                      ok                 33.6   1115.2     34.1     1.06     32.0        11/8ms
review fixtures: M3-T3c                      ok                 32.3    525.2     31.9
review fixtures: M3-T4a                      ok                 64.9   1236.3     36.3     1.11     32.4     202/153ms
review fixtures: M3-T6                       ok                 25.2    851.2     23.4     1.07     21.8       33/28ms
review fixtures: M4-F2                       ok                  0.2    501.8      0.1
review fixtures: M4-F4                       ok                  9.2    586.4      9.4     none      9.4         5/3ms
review fixtures: M4                          ok                 10.4    502.8     11.4
review fixtures: M4-T15a                     ok                  3.9    506.9      3.5
review fixtures: M4-T15b                     ok                  5.2    507.1      4.7
review fixtures: M4-T16b                     ok                  0.1    507.2      0.1
review fixtures: M4-T16c                     ok                  9.2    566.4      7.7     1.05      7.3         8/5ms
review fixtures: M4-T16d                     ok                 16.4    713.3     15.7     none     15.7       16/10ms
review fixtures: M4-T1a                      ok                  3.6    511.1      3.4
review fixtures: M4-T1c                      ok                  0.1    511.4      0.1
review fixtures: M4-T1d                      ok                 16.2    523.7     15.4
review fixtures: M4-T1e                      ok                  5.1    535.8      4.4     none      4.4         9/5ms
review fixtures: M4-T2a                      ok                 11.3    630.1     10.5     1.10      9.6         7/5ms
review fixtures: M4-T2b                      ok                 36.6    523.7     34.9
review fixtures: M4-T3a                      ok                 18.4    648.7     13.6     1.10     12.3       34/31ms
review fixtures: M4-T3b                      ok                  3.4    530.7      3.2     none      3.2         2/1ms
review fixtures: M4-T4a                      ok                 21.1    795.4     21.7     1.07     20.2       30/24ms
review fixtures: M4-T4b                      ok                 27.2    940.2     24.7     1.05     23.6       31/24ms
review fixtures: M4-T6                       ok                 12.1    523.7     11.6
review fixtures: M4-T8e                      ok                  0.1    524.0      0.1
review fixtures: M5-deeprow-f1               ok                 10.2    606.2      9.7     none      9.7        11/8ms
review fixtures: M5-diffmemo                 ok                 12.8    630.1     12.4     1.10     11.3         7/5ms
review fixtures: M5-F3a                      ok                 15.8    729.5     14.2     1.08     13.1       30/24ms
review fixtures: M5-F3b-f1                   ok                  5.8    540.3      5.2     none      5.2         7/5ms
review fixtures: M5-F3b-f2                   ok                 15.6    652.4     19.3     1.06     18.2       26/22ms
review fixtures: M5-F3b-f3                   ok                 23.9    841.2     29.4     1.08     27.2       33/29ms
review fixtures: M5-F3b                      ok                 32.2   1176.8     27.5     1.10     25.0       45/38ms
review fixtures: M5-F4                       ok                  8.4    570.3      8.3     1.05      7.9       17/11ms
review fixtures: M5-t0warm                   ok                  4.5    534.2      1.3     none      1.3         7/5ms
review fixtures: M5-T10a                     ok (memoized)       0.0        -        -
review fixtures: M5-T10b-port                ok                 24.5    816.2     22.5     1.07     20.9       36/28ms
review fixtures: M5-T1a                      ok                 11.7    576.0      8.4     1.05      8.0       21/14ms
review fixtures: M5-T1b                      ok                  3.3    532.0      3.3     none      3.3         3/1ms
review fixtures: M5-T1c                      ok                 16.0    661.5     14.0     1.06     13.2       17/13ms
review fixtures: M5-T1d-d3                   ok                 10.3    589.3      9.7     1.07      9.0         6/4ms
review fixtures: M5-T1d                      ok                 16.8    693.0     14.6     1.07     13.6       18/10ms
review fixtures: M5-T1-f1                    ok                 26.0    912.9     24.3     1.04     23.3       34/27ms
review fixtures: M5-T1-f2                    ok                 10.2    595.7      7.9     1.07      7.4        10/6ms
review fixtures: M5-T2a                      ok                 25.4    801.4     23.9     1.07     22.3       45/38ms
review fixtures: M5-T2b                      ok                  6.6    542.5      5.8     none      5.8         4/4ms
review fixtures: M5-T2c                      ok                 45.7   1010.0     31.0     1.10     28.0     157/138ms
review fixtures: M5-T2d                      ok                  0.1    524.1      0.1
review fixtures: M5-T2-f1                    ok                 18.3    731.8     17.6     1.08     16.3       32/25ms
review fixtures: M5-T7b                      ok                  0.0    524.4      0.0     1.04      0.0         0/0ms
review fixtures: M5-T8-f1                    ok (memoized)       0.0        -        -
review fixtures: M6-F1b                      ok                 19.9    755.1     17.9     1.06     16.7       30/31ms
review fixtures: M6-F1                       ok                 12.9    661.5     13.2     1.06     12.4       12/10ms
review fixtures: M6-F2                       ok                 19.8    757.1     18.2     1.06     17.1       26/26ms
review fixtures: M6-F4                       ok                 23.3    817.1     20.1     1.07     18.7       38/30ms
review fixtures: M6-F5                       ok                 23.9    925.9     23.5     1.04     22.6       26/22ms
review fixtures: M6-F6b                      ok                 29.4   1071.8     27.1     1.07     25.3       51/48ms
review fixtures: M6-F6                       ok                 23.4    819.0     23.0     1.07     21.4       36/29ms
review fixtures: M6-F7                       ok                 15.2    694.0     14.8     1.07     13.7        16/8ms
review fixtures: M6-flake3-f1                ok (memoized)       0.0        -        -
review fixtures: M6-flake5                   ok (memoized)       0.0        -        -
review fixtures: M6-flake6                   ok (memoized)       0.0        -        -
review fixtures: M6-flake7                   ok                 24.4    865.7     20.1     1.05     19.1       37/32ms
review fixtures: M6-flake8                   ok                 22.5    793.7     18.7     1.07     17.5       34/29ms
review fixtures: M6-flake-f1                 ok (memoized)       0.0        -        -
review fixtures: M6-G3                       ok                 30.6   1101.9     29.6     1.05     28.0       19/17ms
review fixtures: M6-G4-r                     ok                 25.9    926.2     23.6     1.04     22.6       27/23ms
review fixtures: M6-G4                       ok                 19.0    735.1     16.5     none     16.5       35/34ms
review fixtures: M6-G5                       ok                  6.5    548.1      6.8     1.06      6.4         9/5ms
review fixtures: M6-G7                       ok (memoized)       0.0        -        -
review fixtures: M6-P1-f1-mw                 ok                  0.5    524.5      0.5     1.04      0.5         0/0ms
review fixtures: M6-P1-f1-p7                 ok                 23.2    842.4     16.7     1.07     15.5       35/33ms
review fixtures: M6-P1-f1                    ok                 23.8    866.3     20.3     1.05     19.3       35/30ms
review fixtures: M6-r12-f1                   ok (memoized)       0.0        -        -
review fixtures: M6-S1-f3                    ok (memoized)       0.0        -        -
review fixtures: M6-S1-f4                    ok                 59.5   1131.6     31.0     1.05     29.4       27/21ms
review fixtures: M6-T1a                      ok                 24.0    825.7     26.1     1.08     24.1       32/27ms
review fixtures: M6-T1b                      ok                 19.4    696.7     17.8     1.07     16.5       23/13ms
review fixtures: M6-T1c                      ok                 25.8    901.7     25.2     1.07     23.5       44/33ms
review fixtures: M6-T1d                      ok                 30.7    964.0     25.8     1.13     22.8       43/34ms
review fixtures: M6-T1e                      ok                 10.4    596.9     11.9     1.07     11.1        10/7ms
review fixtures: M6-T2a                      ok                 32.0   1074.5     31.5     1.07     29.4       54/50ms
review fixtures: M6-T2b                      ok                 14.2    663.2     11.8     1.06     11.1       12/10ms
review fixtures: M6-T2c                      ok                 20.6    775.9     20.8     1.06     19.6       30/22ms
review fixtures: M6-T2d-f1                   ok                 33.7   1165.4     40.9     1.06     38.6       44/38ms
review fixtures: M6-T2d                      ok                 26.1    892.5     25.1     1.07     23.4       47/38ms
review fixtures: M6-T2f                      ok                 25.7    951.7     27.7     1.05     26.4       38/29ms
review fixtures: M6-T2g                      ok                 14.9    698.3     16.5     1.07     15.3       18/10ms
review fixtures: M6-T2h                      ok                  2.5    527.1      2.5     1.04      2.4         2/1ms
review fixtures: M6-T3a                      ok                 14.9    713.4     15.5     none     15.5       16/10ms
review fixtures: M6-T3b                      ok                  9.5    599.0      9.7     none      9.7        11/6ms
review fixtures: M6-T4a                      ok                 15.6    708.9     14.9     1.07     13.9       18/12ms
review fixtures: M6-T4b-f1                   ok                 19.9    791.4     19.5     1.07     18.2       33/29ms
review fixtures: M6-T4b                      ok                 27.1    967.5     31.0     1.13     27.4       35/29ms
review fixtures: M6-T4c                      ok                 21.0   1287.5     15.4     1.13     13.6       24/21ms
review fixtures: M6-T4e                      ok                 19.6   1144.4     16.8     1.06     15.8        11/8ms
review fixtures: M6-T5                       ok                  4.1    536.3      4.1     none      4.1         8/5ms
review fixtures: M6-T6-act                   ok                 24.0    875.3     20.5     1.05     19.5       36/30ms
review fixtures: M6-T6                       ok                 33.6   1171.2     34.0     1.06     32.0       42/35ms
review fixtures: M7-T1b                      ok                  1.6    526.0      1.5     1.04      1.4         2/1ms
review fixtures: M7-T8                       ok                 17.0    711.2     15.0     none     15.0       18/12ms
review fixtures: M8-F1                       ok (memoized)       0.0        -        -
review fixtures: M8-T1b                      ok                 10.7    614.1     10.0     1.04      9.6        14/8ms
review fixtures: M8-T3a                      ok                 10.9    617.2     10.3     1.04      9.9       15/11ms
review fixtures: M8-T3b                      ok                  8.6    737.0      8.5     1.06      7.9       20/24ms
review fixtures: M8-T3c                      ok                 12.0    664.6     11.4     none     11.4        10/9ms
review fixtures: M8-T5e                      ok                  6.7    715.9      5.9     1.08      5.4         7/4ms
review fixtures: M8-T5i                      ok                  2.9    551.1      2.6     none      2.6         2/0ms
review fixtures: M8-T5j                      ok                  4.0    603.2      3.7     none      3.7         5/6ms
review fixtures: M8-T5l                      ok                  2.0    538.5      1.8     none      1.8         0/0ms
review fixtures: M8-T5n                      ok (memoized)       0.0        -        -
review fixtures: M8-T5q                      ok                  3.2    554.5      2.9     none      2.9         3/1ms
review fixtures: M8-T5t                      ok                  2.6    528.1      2.6     none      2.6         1/0ms
review fixtures: M8-T5u                      ok                  6.1    636.5      5.3     1.10      4.8       11/10ms
review fixtures: M8-T7-r10                   ok                  1.5    526.8      1.6     none      1.6         0/0ms
review fixtures: M8-T7-r11                   ok (memoized)       0.0        -        -
review fixtures: M8-T7-r12                   ok                  2.3    528.4      2.1     none      2.1         1/0ms
review fixtures: M8-T7-r5                    ok                 67.8   1360.2     47.0     1.09     42.9     106/101ms
review fixtures: M8-T7-r6                    ok (memoized)       0.0        -        -
review fixtures: M8-T7-r7                    ok                  0.2    524.8      0.1     1.04      0.1         1/0ms
review fixtures: M8-T7-r8                    ok                  0.1    525.1      0.0     1.04      0.0         0/0ms
review fixtures: M8-T7-r9                    ok                 57.0   1348.4     40.7     1.09     37.0       88/86ms
build of generated code                      ok                338.6   1576.1    437.6
keys: the proof's reading of the reports     ok                  9.8    627.8      8.9
conformance --profile quick                  ok                  3.6   1291.3      3.7
determinism check (extract, lean twice, cmp) ok                111.4   1576.0    141.2
near-miss quick (11 programs, all compilers) ok                  2.5    501.2      2.4
diff --profile quick, fixtures + generated   ok                 60.2   1237.2    108.5
evidence --all                               ok                 42.9   1010.7     85.4
coverage rule (achates coverage)             ok                  0.9   1793.1      0.9
licenses of the public fixtures (achates licenses check) ok                  3.0   1793.1      2.3
gradle child-JVM tests, alone (solo)         ok                 91.7    482.9      0.8
review fixtures: M1-T4b                      ok                 13.9    388.0     15.4     none     15.4         1/0ms
review fixtures: M3-T2                       ok                  4.6    388.4      4.2     none      4.2         1/0ms
review fixtures: M5-cpubudget                ok (memoized)       0.0        -        -
review fixtures: M5-T10b                     ok                 53.5    389.0     22.8     none     22.8         1/0ms
review fixtures: M6-flake2-f1                ok (memoized)       0.0        -        -
review fixtures: M6-S1-f2                    ok (memoized)       0.0        -        -
gradle daemons                               accounting            -        -   1229.4
the gate's own shell                         accounting            -        -    404.2
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.5  cpu   0.8  factor 1.00
  at    335.6  took   1.5  cpu   0.9  factor 1.11
  at    357.2  took   1.6  cpu   0.9  factor 1.12
  at    378.9  took   1.4  cpu   0.9  factor 1.10
  at    400.3  took   1.7  cpu   0.9  factor 1.13
  at    422.1  took   1.3  cpu   0.9  factor 1.10
  at    443.4  took   1.5  cpu   0.9  factor 1.09
  at    464.9  took   1.3  cpu   0.9  factor 1.09
  at    486.3  took   1.4  cpu   0.9  factor 1.12
  at    507.8  took   1.3  cpu   0.9  factor 1.10
  at    529.2  took   1.3  cpu   0.9  factor 1.13
  at    550.5  took   1.4  cpu   0.9  factor 1.12
  at    571.9  took   1.7  cpu   0.9  factor 1.11
  at    593.7  took   1.9  cpu   0.9  factor 1.14
  at    615.6  took   1.7  cpu   0.9  factor 1.13
  at    637.4  took   1.2  cpu   0.9  factor 1.10
  at    658.7  took   0.9  cpu   0.8  factor 1.06
  at    679.7  took   1.3  cpu   0.9  factor 1.12
  at    701.1  took   1.1  cpu   0.9  factor 1.06
  at    722.2  took   1.1  cpu   0.8  factor 1.05
  at    743.4  took   1.1  cpu   0.9  factor 1.07
  at    764.6  took   1.1  cpu   0.8  factor 1.04
  at    785.7  took   1.0  cpu   0.8  factor 1.04
  at    806.8  took   1.9  cpu   0.9  factor 1.10
  at    828.8  took   1.9  cpu   0.9  factor 1.13
  at    850.8  took   1.4  cpu   0.9  factor 1.13
  at    872.2  took   1.1  cpu   0.8  factor 1.05
  at    893.3  took   0.9  cpu   0.8  factor 1.04
  at    914.3  took   1.7  cpu   0.9  factor 1.07
  at    936.1  took   1.0  cpu   0.8  factor 1.05
  at    957.2  took   1.3  cpu   0.9  factor 1.07
  at    978.5  took   1.2  cpu   0.9  factor 1.08
  at    999.8  took   1.4  cpu   0.9  factor 1.07
  at   1021.3  took   1.2  cpu   0.9  factor 1.07
  at   1042.5  took   1.1  cpu   0.9  factor 1.06
  at   1063.6  took   1.0  cpu   0.9  factor 1.06
  at   1084.7  took   1.0  cpu   0.9  factor 1.08
  at   1105.8  took   1.1  cpu   0.9  factor 1.07
  at   1126.9  took   1.2  cpu   0.9  factor 1.06
  at   1148.1  took   1.2  cpu   0.9  factor 1.06
  at   1169.4  took   1.1  cpu   0.9  factor 1.10
  at   1190.6  took   0.9  cpu   0.8  factor 1.04
  at   1211.5  took   1.0  cpu   0.9  factor 1.07
  at   1232.6  took   1.0  cpu   0.8  factor 1.05
  at   1253.6  took   1.1  cpu   0.9  factor 1.06
  at   1274.8  took   0.9  cpu   0.8  factor 1.04
  at   1295.7  took   1.2  cpu   0.9  factor 1.08
  at   1502.9  took   0.5  cpu   0.8  factor 1.00
total FAILED, over budget wall=1502.9 budget=600 limit=1800.0 C=5328.5 f=1.00 judged=5328.5 Q=4/1 S=2400.0 (wall over the budget)
```

## Round 2 — approved (2026-11-27, reviewer)

On `ba4bbad1a` (`C2: tv: request the review`), lane S1 (cores 12 to 15, 16 GB), the range `main...C2-T1n` (`main` at `bdf7e715b`, all of it in the branch). Round 1's one finding, F1, is repaired as given; every fixture of the set passes on the branch; no new finding. This round checked the repair and what it touches, as round 1 said it would.

### The property

As round 1 states it: every theorem `<fn>.tv` that builds states exactly what the validation check (`lean/AchatesProof/TvCheck/**`, unchanged) builds from the manifest and the document and is checked by the kernel with the three standard axioms; a command adds only `_tv_data_<n>` definitions and lemmas without a declaration range, a precomputed fact being a kernel-checked theorem; a declaration's work grows with the records it names, not with the document; no heartbeat count or option, recursion depth, chunk, count, comparison or rule of a result changes; a valid document whose methods the emitter marks covered builds and validates.

### F1, repaired

- *The change since round 1* (`git diff 119f7854f..HEAD`, outside `docs/` and `STATUS.md`): `TvEmitter.prepareCalleeReadScope`'s owner `"callee:" + members.getFirst()` is `"#callee:" + members.getFirst()`, with a comment (the repair, word for word); `TvEmitterTest.calleeReadScopeAndPrefixedMethodHaveDistinctHandles`; five goldens. Nothing under `lean/**`, no other golden, none of the prover's nine products, no review set. Nothing under `lean/AchatesProof/TvCheck/**`, `lean/AchatesExec/**`, `frontend/ir/**`, `scripts/**` or `docs/promise/**` is in `main...C2-T1n`.
- *The owner families again, on the repaired code.* A handle is `<kind>:<owner>:<n>`, the kind `active` or `read`. The owners of `active`: a method id (`select`), `#callee:<id>` (the callee scope), `ancestry:<class>` (`negativeCycle`), `class-type:true` and `class-type:false` (`typingSource`); of `read`: a method id. ir-spec 2.2: "The class and the name are non-empty", and no part of a class name holds `#`; so no id begins with `#`, and `ancestry:` and `class-type:` do not either. The other strings of the emitter that begin with `#` (`#<table><table>part<n>`, `#<table>part<n>`, `#method<n>`) are selectors of `achates_tv_ir% Ir.doc`, not handles, and a handle begins with its kind. No file names the old handle but this set's `README.md`, which tells round 1.
- *The builder's test is not vacuous.* `TvEmitterTest#calleeReadScopeAndPrefixedMethodHaveDistinctHandles`, run by the JUnit launcher on the built test classes: on the branch `found 1 ok 1 failed 0`; with round 1's `TvEmitter` (`git show 119f7854f:…`, compiled in scratch) first on the class path `found 1 ok 0 failed 1`, the handle `"active:callee:rv.M#t(I)I:0"` twice among five.
- *The five goldens* (`kotlinc/kotlin/spec/{KtDataClass,TvKtDefault}`, `kotlinc/kotlin/tricky/{KtDataCopy,KtDefaultArgs}`, `kotlinc/review/M4/KRejects`): each equals its round-1 text with `"active:callee:` replaced by `"active:#callee:` (48, 16, 36, 40 and 12 lines; 152), and no other `Tv.lean` of the goldens or the products holds a callee scope. The installed tool's package of each golden document and manifest is byte-equal to the golden (but the package's `lakefile.toml` and `lean-toolchain`), and each builds and validates whole:

  ```text
  TvKtDefault: tv-check: 6 accepted, 6 validated, 0 uncovered
  KRejects: tv-check: 8 accepted, 8 validated, 0 uncovered
  KtDefaultArgs: tv-check: 18 accepted, 18 validated, 0 uncovered
  KtDataCopy: tv-check: 27 accepted, 27 validated, 0 uncovered
  KtDataClass: tv-check: 44 accepted, 44 validated, 0 uncovered
  ```

### The sets, run on the branch

The installed CLI holds the repair (`#callee:` in `emit-0.1.0.jar`'s `TvEmitter.class`). The three deep runs ran beside one another and beside the five builds above.

| Set | Command | Exit | Wall | Result line |
|---|---|---:|---:|---|
| C2-T1n | `bash tests/fixtures/review/C2-T1n/run.sh .` | 0 | 9 s | `C2-T1n review: ok` |
| C2-T1n | `bash tests/fixtures/review/C2-T1n/run.sh --deep .` | 0 | 988 s | `C2-T1n review: ok` (22 PASS, no FAIL) |
| M12-T5b | `bash tests/fixtures/review/M12-T5b/run.sh .` | 0 | 15 s | `M12-T5b: 0 failure(s)` |
| M12-T5b | `bash tests/fixtures/review/M12-T5b/run.sh --deep .` (the cycle of thirty, built together) | 0 | 382 s | `ok rv.Gap#f0(I)I: closes` to `ok rv.Gap#f29(I)I: closes`; `M12-T5b: 0 failure(s)` |
| M12-T5d | `bash tests/fixtures/review/M12-T5d/run.sh .` | 0 | 24 s | `M12-T5d: 0 failure(s)` |
| M12-T5d | `bash tests/fixtures/review/M12-T5d/run.sh --deep .` (steps 8, 9, 10 and 12 at 470 methods, 313 classes, 66 value classes of 79, one candidate among 112) | 0 | 2,297 s | `M12-T5d: 0 failure(s)` |

The two lines of the set that failed in round 1:

```text
PASS: handles: 5 handles, each installed once
PASS: F1 the class callee:rv.M: 3 accepted, 3 validated, 0 uncovered
```

The other twenty lines of `--deep` are round 1's, to the count (static text, header, the plain twin, the edited-document plant, the bounds at 512/513 and at the class side, the order by UTF-8, the cycle faces within and one past, the activation of 329, the kinds of four built modules). M12-T5d's deciding lines:

```text
ok pad300: rdK, rdT, absI and areaNew close with the standard axioms at 470 methods
ok: rdK, rdT, absI, areaNew and k close with the standard axioms in the 470-method document whose padding has call and read rows
ok: rdK, rdT, absI, areaNew and k close with the standard axioms in the document of 470 methods and 313 classes
ok: 20 theorems close with the standard axioms in step 10's document of 313 classes
ok: 28 theorems close with the standard axioms in the document with two groups of structured classes (35 classes)
ok: 1 theorems close with the standard axioms in the document of 79 classes, 66 of them value classes
ok: 1 theorems close with the standard axioms in the document of 112 classes, one of them a value candidate
ok 14-helper-write-dropped: 2 changed lines, as pinned
```

Its fourteen patches of `TvEmitter.java` apply after the repair's one line, each with its pinned outcome (`ok 1-mask-const: 6 changed lines, as pinned` to the last line above). The other sets of the impact rule are the builder's table above (all exit 0 on the repaired branch, the gate's review steps all ok); no file of them holds a callee scope's command or handle (`achates_tv_callee_read_scope`, `active:callee:`), and I did not run them again.

### Fixtures

No new fixture: the repair is held by the two of round 1 (`tests/fixtures/review/C2-T1n/run.sh`, part 2: the gate's `judge.py handles`, the deep tier's build and check of the class `callee:rv.M` beside its plain twin). `README.md` gains the round's line. The set's files are otherwise round 1's.

### Observations (no finding)

- Round 1's O1 to O4 stand as written (a body of 300 calls at the default heartbeats, a measurement; `fieldText`'s escapes; costs; the directional lines).
- **O5.** The lane T gate of this round fails only over its CPU budget (5,328.5 judged CPU seconds against 2,400.0; every step finished and ok, no set over its cap, nothing ended by the limit): it counts by CLAUDE.md's rule, and the merge gate runs every step again.
- **O6.** Costs, recorded only: the five golden packages built and checked in 32 to 252 s each beside three deep runs.
