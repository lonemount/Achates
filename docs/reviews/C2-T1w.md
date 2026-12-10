status: approved (round 2)

# C2-T1w — the bound of a `mutual` block: `FIXPOINT_BLOCK`

## Review request

Review `main...C2-T1w` and the C2-T1w acceptance in [plan/C2-tasks.md](../../plan/C2-tasks.md#c2-t1w--trusted--builder-trusted-then-the-builder-then-the-reviewer--the-bound-of-a-mutual-block-fixpoint_block). The product diff is in `frontend/own` (callable closure, block shape and counts, tests) and `frontend/emit` (independent emitted-body counts, guard behavior, tests). The specification is in [ownership §7](../ownership.md#7-reasons) and [naming](../naming.md), “Recursion and the order of definitions”, implementing PLAN D2, §6.2–6.3 and §7. The range also includes the reviewer's set repairs for M4-T1d, M4-T16d and M3-T12. The fixture-format §6.1 row remains with the builder.

Review [decision C2-T1v item 2 and decisions C2-T1y and C2-T1z](../decisions.md) with the [package-build counter](../notes/c2-t1w.md#package-build-counter-and-inspected-lean-api), [four-measure family](../notes/c2-t1w.md#remaining-family-at-the-four-measure-face) and [design](../notes/c2-t1w.md#design-before-the-first-code-commit). The package build uses the pinned Lean default of 200,000 heartbeats and the measurements target 100,000. The cycle calibration builds at 128 members and fails at 192. All 16 supplemental shapes on or immediately above the integer face build and peak at 69,242 displayed heartbeats. The 21 earlier rows on or above the face peak at 91,636. The 32-member cycle builds at 5,176.

The rule compares `512J + 512N + Q + 8P ≤ 8,388,608` in integers. J is the number of functions times their internal reference occurrences, N counts body steps and expression nodes, Q sums squared step counts and P sums each function's non-pure steps times its nodes. The checker derives block shapes from validated IR and ownership resolutions, rejects contributing methods above the bound with `FIXPOINT_BLOCK`, and recomputes S*. Removing methods can only shrink or split a surviving SCC. The emitter independently checks each actual mutual command against the checker's allowances and names the first function on error. The [F1 repair](../notes/c2-t1w.md#f1-repair-preserve-the-emitters-checks-of-checker-output) discards tentative document counts when checked data trips an emitter guard and leaves the original verdicts and emitter guards in place. Missing and lowered allowances have module tests.

### Acceptance

| Command | Exit | Result |
|---|---:|---|
| `git diff --stat main...C2-T1w -- tests/fixtures/expected lean/ProofRegression` | 0 | Empty. The direct byte diff against `main` also exits 0 with empty output. |
| `./gradlew :frontend:own:test :frontend:emit:test :frontend:cli:installDist` | 0 | `BUILD SUCCESSFUL in 2m 11s`. 494 ownership, 169 emitter and 17 emitter gate tests passed. |
| `bin/achates fixtures build --out build/fixtures` | 0 | `2280 built, 0 deferred part(s), 0 waiting part(s), 0 skipped compiler(s), 0 error(s), milestone M12`. |
| `bin/achates coverage --milestone M12` | 0 | 802 of 802 requirements met. `coverage M12: ok`. |
| `bash tests/fixtures/review/M3-T18/run.sh .` | 0 | 116 Java patches parsed, 44 of 44 judge plants caught. `M3-T18 review set: all ok`. |
| `bash tests/fixtures/review/M3-T18/run.sh --deep .` | 0 | 7,458.021 s. All 116 Java and 19 Lean entries printed. Six existing pins account for the patch command's exit 1. Zero judge failures, zero dump failures and all attribution rows pass. `M3-T18 review set: all ok`. |

The whole M3-T18 run invokes the all-target patch check through `bin/achates mutate --check-patches --with-waiting --keep --scratch "$tmp/scratch" --root "$root"` in a fresh store. The final judge records zero newly stale patches. `own-statics-array-write-allowed`, `own-statics-array-write-local-alias-missed` and `own-statics-read-anchored-as-allocation` apply, compile and change 6, 2 and 98 parts. The read plant's 92 errors stop in emit.

The retained census was read with J_MAX = 16,384, N_MAX = 16,384, Q_MAX = 8,388,608 and P_MAX = 1,048,576. All 19,845 blocks fit. The maximum conservative score is 0.668866276741. The former stopping block has exact P = 207,827 and scores 0.399847388268. Each of the following validation commands exited 0.

```sh
javac -cp 'build/c2t1w/flowclasses:frontend/cli/build/install/achates/lib/*' -d build/c2t1w/f1/replay-classes build/c2t1w/ReplayRewrite.java build/c2t1w/Replay.java
java -Xss64m -Xmx4g -cp 'build/c2t1w/f1/replay-classes:build/c2t1w/flowclasses:frontend/cli/build/install/achates/lib/*' achates.emit.Replay saved
java -Xss64m -Xmx4g -cp 'build/c2t1w/f1/replay-classes:build/c2t1w/flowclasses:frontend/cli/build/install/achates/lib/*' achates.emit.Replay flow
```

`PASS saved documents=1211 blocks=2075` and `PASS flow documents=12200 blocks=17770`. Checker n, R, N and Q cover the recorded counts. Independent emitted measurements, including per-function b and N_f, fit the checker allowances. Zero bound refusals. Saved `Funs.lean` bytes match with the recorded ProofRegression import-prefix normalization.

```sh
grep -lE 'mutual|partial_fixpoint|FixpointCheck|Funs\.lean|REJECTED' tests/fixtures/review/*/run.sh tests/fixtures/review/*/tools/*
```

The exact impact grep lists 149 files in 71 sets. Exit 2 comes from directory operands in `tools/*`. A recheck before the gate reproduced the matches and diagnostics byte for byte. Each selected `bash tests/fixtures/review/<set>/run.sh .` and each offered `bash tests/fixtures/review/<set>/run.sh --deep .` exits 0 (71 normal and 57 deep). The [per-command evidence](../notes/c2-t1w.md#f1-acceptance-complete-lane-t-gate-next) records the complete set list, exits, timings and log hashes. With M3-T18 and the seven base checks, all 137 commands exit 0. The intervening M3-T12 repair is outside the impact inventory. The reviewer verified it separately, normal and deep. `main` is already an ancestor of the gate head `3e11ec2e7`.

### Lane-T gate

The gate ran on `3e11ec2e7` on 2026-11-21, lane T (cores 0, 2, 4, 6, 16 GB). `setsid -w make gate </dev/null >build/gate-2.log 2>&1` exits 2 from the tier's budget verdict. Every step finished and passed (171 executed, 53 memoized), with zero sets over cap and no step ended by the 1,800 s limit. The run counts under CLAUDE.md's budget rule. Wall 1,411.0 s, tier CPU and judged CPU 4,875.6 s at factor 1.00, share 2,400 CPU s. Sampled one-minute load was 0.23 before launch and peaked at 13.24 during the run. M3-T12 reports all checks pass (9 tasks, 17 roots, 20 Gradle runs). The solo Gradle run covers 21 classes and 136 tests. The proof suite reports `proofs: ok`.

The full log stays under `build/gate-2.log` (4,927,667 bytes, SHA-256 `e2603e5e77d016417c463f30a1f2113bc797a052d12ea48238f29a86d9f3a912`).

```text
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
lake preflight (scripts/lake.sh --check)     ok                  0.0   1799.4      0.0
lake callers (scripts/lake.sh --census)      ok                  0.7   1799.4      1.1
content hash of the checkout                 ok                  0.9        -        -
install the achates command                  ok                  1.5   1797.0      1.7
achates fixtures lint                        ok                  0.3   1795.0      0.5
achates fixtures build                       ok                  1.1   1794.6      2.1
achates fixtures list                        ok                  0.5   1793.4      0.7
no forbidden keyword in AchatesExec, AchatesProof, ProofRegression ok                  0.6   1792.9      0.6
semantics sentence citations                 ok                  0.1   1792.2      0.1
deep verdict judge self-test                 ok                  0.9   1792.0      1.2
make check-promise                           ok                  0.0   1791.0      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1   1797.6      0.0
mutation runner self-test                    ok                 50.6   1792.0     56.9
gradle build                                 ok                610.8   1795.0      3.3
golden IR and Lean of the fixtures           ok                  2.2    655.3      2.7
JDK/Kotlin model closure (49 roots)          ok                  2.7    644.4      2.2
make check-roles                             ok                  0.4    715.8      0.2
proofs                                       ok                842.5   1581.9    635.8
review fixtures: C1-codecache-f1             ok                 25.3   1122.8     23.7     1.06     22.3       39/18ms
review fixtures: C1-N1                       ok                 43.9   1410.6     48.8     1.05     46.1       64/33ms
review fixtures: C1-S2-f2                    ok (memoized)       0.0        -        -
review fixtures: C1-S4-f1                    ok                  8.5    665.7      8.2     1.06      7.7       15/11ms
review fixtures: C1-S4                       ok                  9.6    669.9      8.1     1.06      7.6        15/8ms
review fixtures: C1-S5-f1                    ok                 19.4    927.6     19.8     1.16     17.0       29/15ms
review fixtures: C2-T1k                      ok                 18.7    828.2     17.2     1.08     15.9       22/10ms
review fixtures: C2-T1s                      ok (memoized)       0.0        -        -
review fixtures: C2-T2c                      ok (memoized)       0.0        -        -
review fixtures: M0-T3b                      ok (memoized)       0.0        -        -
review fixtures: M0-T4                       ok (memoized)       0.0        -        -
review fixtures: M0-T5                       ok (memoized)       0.0        -        -
review fixtures: M0-T6                       ok (memoized)       0.0        -        -
review fixtures: M12-F1                      ok                  0.0    608.0      0.0     none      0.0         0/0ms
review fixtures: M12-S3a                     ok                  9.0    671.7      6.4     1.06      6.0       18/10ms
review fixtures: M12-S4                      ok                  2.3    640.9      2.2     none      2.2         2/1ms
review fixtures: M12-S7                      ok                 22.0    890.8     18.7     1.17     15.9       28/14ms
review fixtures: M12-T10b                    ok                  5.8    652.8      6.0     none      6.0         5/3ms
review fixtures: M12-T2b                     ok                  4.3    648.9      4.9     none      4.9         5/1ms
review fixtures: M12-T2d                     ok                 18.0    734.1     17.5     1.07     16.2       27/11ms
review fixtures: M12-T3                      ok                  7.8    662.3      8.2     none      8.2       16/11ms
review fixtures: M12-T4c                     ok                 25.6   1094.1     28.2     1.04     26.9       29/18ms
review fixtures: M12-T4                      ok                 29.2   1324.2     30.1     1.01     29.6       44/26ms
review fixtures: M12-T5a                     ok                 23.8    971.5     21.5     1.14     18.8       30/18ms
review fixtures: M12-T5b                     ok                 17.3    795.6     15.6     1.09     14.3       25/15ms
review fixtures: M12-T5c                     ok                 21.4    931.4     19.9     1.16     17.1       32/17ms
review fixtures: M12-T5d                     ok                 23.1    997.3     21.3     1.15     18.4       40/22ms
review fixtures: M12-T6a                     ok                 41.9   1395.7     32.7     1.05     30.9       59/28ms
review fixtures: M12-T7a                     ok                 13.5    721.3     13.7     none     13.7        15/8ms
review fixtures: M12-T7b                     ok                  6.7    657.0      6.3     none      6.3         6/3ms
review fixtures: M12-T7c                     ok                 69.2   1581.9     34.2     1.11     30.6      108/58ms
review fixtures: M12-T7d                     ok                 19.7    848.1     18.2     1.14     15.9       25/15ms
review fixtures: M12-T7e                     ok                 15.1    754.8     14.6     1.17     12.4       23/13ms
review fixtures: M12-T7f                     ok                 18.4    849.0     17.9     1.14     15.6       23/13ms
review fixtures: M12-T7g                     ok                 22.0    933.8     20.2     1.16     17.4       30/15ms
review fixtures: M12-T7h                     ok                  9.2    703.3      8.5     none      8.5        14/8ms
review fixtures: M12-T7i                     ok                 28.3   1050.9     23.9     1.11     21.4       40/23ms
review fixtures: M12-T7j                     ok                 15.8    763.3     14.6     1.17     12.4       20/12ms
review fixtures: M12-T7k                     ok                 32.7   1219.4     30.0     1.16     25.8       53/29ms
review fixtures: M12-T7l                     ok (memoized)       0.0        -        -
review fixtures: M12-T7m                     ok (memoized)       0.0        -        -
review fixtures: M12-T9                      ok (memoized)       0.0        -        -
review fixtures: M1-S1                       ok                 22.5   1418.5     14.8     1.09     13.6       54/28ms
review fixtures: M1-S2                       ok (memoized)       0.0        -        -
review fixtures: M1-T1a                      ok (memoized)       0.0        -        -
review fixtures: M1-T1d                      ok (memoized)       0.0        -        -
review fixtures: M1-T2                       ok (memoized)       0.0        -        -
review fixtures: M1-T3                       ok (memoized)       0.0        -        -
review fixtures: M1-T6                       ok (memoized)       0.0        -        -
review fixtures: M2-S1                       ok                  8.1    739.1     11.1     none     11.1        13/6ms
review fixtures: M2-T1a                      ok                  0.1   1184.0      0.1
review fixtures: M2-T1c                      ok (memoized)       0.0        -        -
review fixtures: M2-T1d                      ok                  0.2   1508.1      0.1
review fixtures: M2-T1e                      ok                  0.2   1512.5      0.1
review fixtures: M2-T2a                      ok (memoized)       0.0        -        -
review fixtures: M2-T2b                      ok (memoized)       0.0        -        -
review fixtures: M2-T3a                      ok (memoized)       0.0        -        -
review fixtures: M2-T3b                      ok (memoized)       0.0        -        -
review fixtures: M2-T6a                      ok                 15.9    798.9     17.5     1.09     16.0       23/13ms
review fixtures: M3-D2spike                  ok                 25.6   1042.0     26.6     1.11     23.8       36/21ms
review fixtures: M3-R2                       ok                 12.2    713.4     10.8     1.08      9.9         8/4ms
review fixtures: M3-S1                       ok                 10.5    680.6     11.7     none     11.7       20/11ms
review fixtures: M3-T11                      ok                 15.7    767.2     14.5     none     14.5        10/5ms
review fixtures: M3-T12                      ok                 34.5   1183.7     14.2     1.14     12.5       39/21ms
review fixtures: M3-T13a                     ok (memoized)       0.0        -        -
review fixtures: M3-T16b                     ok (memoized)       0.0        -        -
review fixtures: M3-T18                      ok                  0.2    608.3      0.2     none      0.2         0/0ms
review fixtures: M3-T1a                      ok                  0.1    604.5      0.1
review fixtures: M3-T1c                      ok                 11.6    677.5     14.8     none     14.8       22/12ms
review fixtures: M3-T3a                      ok                  0.1    604.7      0.1
review fixtures: M3-T3b                      ok                 36.9   1161.4     34.6     1.07     32.2       51/32ms
review fixtures: M3-T3c                      ok                 30.5    639.0     29.0
review fixtures: M3-T4a                      ok (memoized)       0.0        -        -
review fixtures: M3-T6                       ok                 26.1   1068.4     23.6     1.11     21.2       37/22ms
review fixtures: M4-F2                       ok                  5.7    609.0      5.8
review fixtures: M4-F4                       ok                 10.5    672.9      9.1     1.06      8.6       20/11ms
review fixtures: M4                          ok                 10.6    611.9     11.3
review fixtures: M4-T15a                     ok                  3.7    615.8      3.5
review fixtures: M4-T15b                     ok                  5.1    621.1      4.8
review fixtures: M4-T16b                     ok                  0.1    621.4      0.1
review fixtures: M4-T16c                     ok                  9.3    691.8      7.7     1.06      7.2       14/10ms
review fixtures: M4-T16d                     ok                 16.8    771.8     16.0     1.07     14.9        13/6ms
review fixtures: M4-T1a                      ok                  3.6    625.1      3.3
review fixtures: M4-T1c                      ok                  0.1    625.4      0.1
review fixtures: M4-T1d                      ok                 28.2    637.4     27.1
review fixtures: M4-T1e                      ok                  5.0    652.8      4.4     none      4.4         3/2ms
review fixtures: M4-T2a                      ok                 11.3    703.4     10.6     none     10.6        16/9ms
review fixtures: M4-T2b                      ok                 37.3    637.7     34.6
review fixtures: M4-T3a                      ok                 15.7    802.6     13.4     1.09     12.2       21/12ms
review fixtures: M4-T3b                      ok                  3.8    644.9      3.2     1.10      2.9         4/1ms
review fixtures: M4-T4a                      ok                 23.0    891.5     25.5     1.17     21.7       28/14ms
review fixtures: M4-T4b                      ok                 28.1   1097.3     24.8     1.04     23.6       34/22ms
review fixtures: M4-T6                       ok                 12.1    637.7     11.6
review fixtures: M4-T8e                      ok                  0.1    637.8      0.1
review fixtures: M5-deeprow-f1               ok                 10.2    707.6      9.6     1.08      8.9         9/5ms
review fixtures: M5-diffmemo                 ok                 16.4    730.0     12.5     1.07     11.5       25/10ms
review fixtures: M5-F3a                      ok                 15.0    830.5     14.2     none     14.2        17/9ms
review fixtures: M5-F3b-f1                   ok                  5.1    654.3      4.8     none      4.8         4/3ms
review fixtures: M5-F3b-f2                   ok                 18.0    739.6     19.3     1.07     17.9       29/12ms
review fixtures: M5-F3b-f3                   ok                 23.9   1069.1     28.5     1.11     25.6       31/18ms
review fixtures: M5-F3b                      ok                 28.5   1227.3     26.6     1.17     22.6       39/21ms
review fixtures: M5-F4                       ok                  9.2    682.3      8.4     none      8.4        11/6ms
review fixtures: M5-t0warm                   ok                  4.3    647.6      1.3     none      1.3         5/1ms
review fixtures: M5-T10a                     ok (memoized)       0.0        -        -
review fixtures: M5-T10b-port                ok                 22.1    997.8     22.8     1.15     19.8       36/18ms
review fixtures: M5-T1a                      ok                 10.9    682.8      8.4     none      8.4        14/7ms
review fixtures: M5-T1b                      ok                  3.3    646.6      3.3     none      3.3         3/1ms
review fixtures: M5-T1c                      ok                 14.6    778.2     13.8     1.07     12.8       23/16ms
review fixtures: M5-T1d-d3                   ok                 10.1    688.0      9.8     1.06      9.2       15/11ms
review fixtures: M5-T1d                      ok                 15.4    782.8     14.5     1.07     13.5       25/17ms
review fixtures: M5-T1-f1                    ok                 26.0   1149.1     24.1     1.07     22.5       43/26ms
review fixtures: M5-T1-f2                    ok                 10.2    691.1      7.9     1.06      7.4       14/11ms
review fixtures: M5-T2a                      ok                 23.4   1016.2     24.0     1.09     21.9       25/10ms
review fixtures: M5-T2b                      ok                  7.1    660.2      5.8     none      5.8        11/7ms
review fixtures: M5-T2c                      ok                 29.1   1353.5     31.0     1.00     30.9       41/24ms
review fixtures: M5-T2d                      ok                  0.1    638.1      0.1
review fixtures: M5-T2-f1                    ok                 18.2    908.0     18.2     1.03     17.5       26/12ms
review fixtures: M5-T7b                      ok                  0.0    638.1      0.0     none      0.0         0/0ms
review fixtures: M5-T8-f1                    ok (memoized)       0.0        -        -
review fixtures: M6-F1b                      ok                 19.1    852.4     18.2     1.14     15.9        19/9ms
review fixtures: M6-F1                       ok                 14.9    730.8     13.0     1.07     12.1       24/10ms
review fixtures: M6-F2                       ok                 18.9    909.8     18.1     1.03     17.4       29/13ms
review fixtures: M6-F4                       ok                 22.3   1020.3     20.2     1.09     18.5       25/10ms
review fixtures: M6-F5                       ok                 26.7   1077.6     23.7     1.11     21.3       31/19ms
review fixtures: M6-F6b                      ok                 30.0   1124.3     27.3     1.06     25.6       45/23ms
review fixtures: M6-F6                       ok                 21.6    974.0     23.4     1.14     20.5       26/16ms
review fixtures: M6-F7                       ok                 13.7    809.5     14.8     none     14.8       20/15ms
review fixtures: M6-flake3-f1                ok (memoized)       0.0        -        -
review fixtures: M6-flake5                   ok (memoized)       0.0        -        -
review fixtures: M6-flake6                   ok (memoized)       0.0        -        -
review fixtures: M6-flake7                   ok                 22.0    975.5     20.2     1.14     17.6       30/20ms
review fixtures: M6-flake8                   ok                 20.0    911.6     18.6     1.03     17.9       34/17ms
review fixtures: M6-flake-f1                 ok (memoized)       0.0        -        -
review fixtures: M6-G3                       ok                 32.2   1333.8     29.6     1.01     29.2       50/30ms
review fixtures: M6-G4-r                     ok                 25.1   1186.5     23.5     1.14     20.6       35/18ms
review fixtures: M6-G4                       ok                 20.0    868.3     16.7     1.11     15.0       33/17ms
review fixtures: M6-G5                       ok                  6.8    662.4      6.8     none      6.8       15/11ms
review fixtures: M6-G7                       ok (memoized)       0.0        -        -
review fixtures: M6-P1-f1-mw                 ok                  0.4    638.4      0.5     none      0.5         0/0ms
review fixtures: M6-P1-f1-p7                 ok                 19.7    947.5     16.4     1.08     15.1       24/15ms
review fixtures: M6-P1-f1                    ok                 20.7    952.2     20.1     1.08     18.5       23/16ms
review fixtures: M6-r12-f1                   ok (memoized)       0.0        -        -
review fixtures: M6-S1-f3                    ok (memoized)       0.0        -        -
review fixtures: M6-S1-f4                    ok                 45.7   1174.7     29.4     1.07     27.4       62/37ms
review fixtures: M6-T1a                      ok                 24.4   1044.9     26.9     1.11     24.1       36/22ms
review fixtures: M6-T1b                      ok                 17.5    833.1     18.2     1.14     15.9       23/14ms
review fixtures: M6-T1c                      ok                 24.8   1022.3     25.2     1.09     23.0       29/12ms
review fixtures: M6-T1d                      ok                 40.9   1260.5     26.2     1.07     24.3       68/38ms
review fixtures: M6-T1e                      ok                 11.0    694.0     12.0     1.06     11.2       15/11ms
review fixtures: M6-T2a                      ok                 32.4   1366.6     31.5     1.00     31.4       49/26ms
review fixtures: M6-T2b                      ok                 12.5    815.4     11.6     1.08     10.7       22/15ms
review fixtures: M6-T2c                      ok                 19.3    953.4     20.6     1.08     18.9       20/14ms
review fixtures: M6-T2d-f1                   ok (memoized)       0.0        -        -
review fixtures: M6-T2d                      ok                 23.6   1198.5     24.9     1.16     21.4       42/23ms
review fixtures: M6-T2f                      ok                 25.4   1103.2     27.7     1.04     26.4       36/22ms
review fixtures: M6-T2g                      ok                 17.1    747.4     16.7     none     16.7        19/9ms
review fixtures: M6-T2h                      ok                  2.6    641.4      2.5     none      2.5         2/1ms
review fixtures: M6-T3a                      ok                 14.9    786.9     15.6     none     15.6       22/16ms
review fixtures: M6-T3b                      ok                  9.1    697.3      9.7     none      9.7        14/7ms
review fixtures: M6-T4a                      ok                 17.0    751.4     15.0     1.17     12.7       26/15ms
review fixtures: M6-T4b-f1                   ok                 19.2    868.5     20.2     1.11     18.2       33/17ms
review fixtures: M6-T4b                      ok                 34.2   1295.0     32.9     1.10     29.9       36/18ms
review fixtures: M6-T4c                      ok                 25.4   1128.9     26.5     1.06     24.9       36/18ms
review fixtures: M6-T4e                      ok                 37.0    889.6     38.5     1.11     34.6       59/31ms
review fixtures: M6-T5                       ok                  4.9    650.1      4.6     none      4.6         6/3ms
review fixtures: M6-T6-act                   ok                 20.9    992.5     19.8     1.15     17.2       34/20ms
review fixtures: M6-T6                       ok (memoized)       0.0        -        -
review fixtures: M7-T1b                      ok                  1.7    640.3      1.5     none      1.5         2/1ms
review fixtures: M7-T8                       ok                 16.3    815.4     15.0     1.08     13.9       26/17ms
review fixtures: M8-F1                       ok (memoized)       0.0        -        -
review fixtures: M8-T1b                      ok (memoized)       0.0        -        -
review fixtures: M8-T3a                      ok                 11.6    715.2     10.2     1.08      9.4         9/4ms
review fixtures: M8-T3b                      ok (memoized)       0.0        -        -
review fixtures: M8-T3c                      ok                 11.8    715.5     11.4     1.08     10.5         9/4ms
review fixtures: M8-T5e                      ok (memoized)       0.0        -        -
review fixtures: M8-T5i                      ok (memoized)       0.0        -        -
review fixtures: M8-T5j                      ok (memoized)       0.0        -        -
review fixtures: M8-T5l                      ok (memoized)       0.0        -        -
review fixtures: M8-T5n                      ok (memoized)       0.0        -        -
review fixtures: M8-T5q                      ok (memoized)       0.0        -        -
review fixtures: M8-T5t                      ok                  2.7    643.1      2.6     1.10      2.3         3/0ms
review fixtures: M8-T5u                      ok (memoized)       0.0        -        -
review fixtures: M8-T7-r10                   ok                  1.4    640.6      1.5     none      1.5         2/1ms
review fixtures: M8-T7-r11                   ok (memoized)       0.0        -        -
review fixtures: M8-T7-r12                   ok                  2.4    643.2      2.1     1.10      1.9         3/0ms
review fixtures: M8-T7-r5                    ok (memoized)       0.0        -        -
review fixtures: M8-T7-r6                    ok (memoized)       0.0        -        -
review fixtures: M8-T7-r7                    ok                  0.1    638.4      0.1     none      0.1         0/0ms
review fixtures: M8-T7-r8                    ok                  0.0    638.5      0.0     none      0.0         0/0ms
review fixtures: M8-T7-r9                    ok                 88.9   1507.6     42.5     1.09     38.8     294/160ms
build of generated code                      ok                 67.3   1581.9     61.9
keys: the proof's reading of the reports     ok                  9.7    701.0      8.9
conformance --profile quick                  ok                  3.6   1512.0      3.7
determinism check (extract, lean twice, cmp) ok                 73.9   1301.4    122.0
near-miss quick (11 programs, all compilers) ok                  2.6    607.7      2.4
diff --profile quick, fixtures + generated   ok                 60.4   1514.3    104.6
evidence --all                               ok                 42.7   1453.7     84.0
coverage rule (achates coverage)             ok                  1.0   1792.9      0.9
licenses of the public fixtures (achates licenses check) ok                  3.9   1792.9      2.3
gradle child-JVM tests, alone (solo)         ok                115.1    597.3      0.9
review fixtures: M1-T4b                      ok (memoized)       0.0        -        -
review fixtures: M3-T2                       ok (memoized)       0.0        -        -
review fixtures: M5-cpubudget                ok (memoized)       0.0        -        -
review fixtures: M5-T10b                     ok                 76.9    480.1     25.4     none     25.4         0/0ms
review fixtures: M6-flake2-f1                ok (memoized)       0.0        -        -
review fixtures: M6-S1-f2                    ok (memoized)       0.0        -        -
gradle daemons                               accounting            -        -   1222.7
the gate's own shell                         accounting            -        -    353.9
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.5  cpu   0.8  factor 1.00
  at    218.1  took   1.6  cpu   0.9  factor 1.12
  at    239.8  took   2.2  cpu   0.9  factor 1.13
  at    262.1  took   1.3  cpu   0.9  factor 1.11
  at    283.5  took   1.7  cpu   0.9  factor 1.11
  at    305.2  took   1.7  cpu   0.9  factor 1.09
  at    327.0  took   1.9  cpu   0.9  factor 1.13
  at    349.0  took   1.4  cpu   0.9  factor 1.12
  at    370.5  took   1.8  cpu   0.9  factor 1.09
  at    392.6  took   1.5  cpu   0.9  factor 1.09
  at    414.1  took   1.2  cpu   0.8  factor 1.05
  at    435.4  took   1.0  cpu   0.8  factor 1.05
  at    456.5  took   1.0  cpu   0.8  factor 1.00
  at    477.5  took   1.0  cpu   0.8  factor 1.01
  at    498.6  took   1.2  cpu   0.9  factor 1.12
  at    519.8  took   1.2  cpu   0.9  factor 1.10
  at    541.1  took   1.7  cpu   0.9  factor 1.13
  at    562.9  took   1.7  cpu   0.9  factor 1.07
  at    584.6  took   1.2  cpu   0.9  factor 1.17
  at    605.9  took   1.2  cpu   0.9  factor 1.16
  at    627.1  took   1.0  cpu   0.9  factor 1.14
  at    648.2  took   1.3  cpu   0.9  factor 1.14
  at    669.6  took   1.1  cpu   0.9  factor 1.07
  at    690.8  took   1.0  cpu   0.9  factor 1.06
  at    711.9  took   1.0  cpu   0.8  factor 1.04
  at    733.0  took   1.2  cpu   0.9  factor 1.11
  at    754.2  took   1.1  cpu   0.9  factor 1.17
  at    775.4  took   1.2  cpu   0.9  factor 1.11
  at    796.7  took   1.1  cpu   0.9  factor 1.09
  at    817.9  took   1.1  cpu   0.9  factor 1.15
  at    839.0  took   1.1  cpu   0.9  factor 1.14
  at    860.1  took   1.0  cpu   0.9  factor 1.08
  at    881.2  took   1.2  cpu   0.9  factor 1.16
  at    902.5  took   0.9  cpu   0.8  factor 1.03
  at    923.5  took   1.5  cpu   0.9  factor 1.17
  at    945.0  took   1.3  cpu   0.9  factor 1.11
  at    966.4  took   1.2  cpu   0.9  factor 1.14
  at    987.7  took   1.0  cpu   0.9  factor 1.08
  at   1008.8  took   1.0  cpu   0.9  factor 1.09
  at   1029.8  took   1.1  cpu   0.9  factor 1.07
  at   1051.0  took   1.2  cpu   0.9  factor 1.17
  at   1072.3  took   1.6  cpu   0.9  factor 1.07
  at   1093.9  took   1.0  cpu   0.9  factor 1.08
  at   1115.0  took   1.1  cpu   0.9  factor 1.06
  at   1136.1  took   0.9  cpu   0.8  factor 1.06
  at   1157.1  took   1.1  cpu   0.9  factor 1.10
  at   1178.3  took   1.1  cpu   0.9  factor 1.09
  at   1199.4  took   0.5  cpu   0.8  factor 1.00
  at   1411.0  took   0.5  cpu   0.8  factor 1.00
total FAILED, over budget wall=1411.0 budget=600 limit=1800.0 C=4875.6 f=1.00 judged=4875.6 Q=4/1 S=2400.0 (wall over the budget)
```

## Before the gate

Reviewer, 2026-11-21, branch `C2-T1w` at `ade97738f` (product code `5d59677ed`); lane L, cores 8 to 11, container 16 GB.

**Result: one finding, F1, a fault of the branch. `review/M3-T18` stays red in `--deep`; nothing of the set changed.**

### The run

`bash tests/fixtures/review/M3-T18/run.sh --deep .`, whole, in the foreground: exit 1, 7,777 s of wall, 1-minute load 1.1 to 5.4 (log `build/c2t1w-m3t18/deep1.log`, 16,192 bytes, SHA-256 `ad69ee43f0f04e7a73eeef835aa1347d99d1a4891a8891394d4a4f653b7d6552`). Every entry printed (116 `java-patch`, 19 `lean-patch`). The result lines:

```
patches: 116 java-patch entries, 116 patches parsed, 0 failure(s)
checkpatches --self-test: ... 44 of 44 plants caught; 6 pins (5 not applicable, 0 harness error, 1 dump stop; ...); 0 failure(s)
FAIL own-statics-array-write-allowed: not `applies, compiles, changed <n>`: F3: document/java/document/DocStaticTwoStores.error:1: internal-error: document: java.lang.IllegalStateException at achates.own.fixpoint.ShapeFlow.refuseFrozenWrite: internal: the checker accepted a write to a static constant
FAIL own-statics-array-write-local-alias-missed: not `applies, compiles, changed <n>`: F3: document/java/document/DocStaticTwoStores.error:1: internal-error: document: java.lang.IllegalStateException at achates.own.fixpoint.ShapeFlow.refuseFrozenWrite: internal: the checker accepted a write to a static constant
FAIL own-statics-read-anchored-as-allocation: not `applies, compiles, changed <n>`: F3: document/java/document/DocStaticRead.error:1: internal-error: document: java.lang.IllegalStateException at achates.own.fixpoint.ShapeHeap.<init>: internal: document.DocStaticRead#copyRowThenWrite()[I reaches A(1), whose allocation the resolution does not show
checkpatches: 116 of 116 entries printed, 9 fail the check (5 not applicable, 4 other); 19 of 19 lean-patch entries printed, 0 not `applies, builds`; exit 1, 1 snapshot line(s) on standard error; 3 failure(s)
FAIL achates mutate --check-patches (tools/checkpatches.py)
dumps: 0 failure(s)
M3-T18 review set: 1 FAIL
```

The third entry is new to the record: the gate session stopped the run before it. The other 132 entries pass the set's rule (the six pins print their pinned lines; four entries carry an F2 note, each at a frame of `achates.emit`). Deep steps 2 and 3 (the dumps, the attribution table) pass. `bash tests/fixtures/review/M3-T18/run.sh .`: exit 0, `M3-T18 review set: all ok`.

### F1 — the checker's count holds the emitter's checks of the checker, so three plants of `own` end as F3 where `main` shows them

**The property** (decision "M5-F3b-guards"; `docs/mutation.md`, "For Java patches"): a plant in a component is stopped by another, unchanged component (F1, F2: a catch) or shows in what the planted component writes (a changed part). "F3, a root exception of the planted component, and F4 ... are harness errors, never catches", and "F3/F4 fail the patch check". Decision "M5-F3b-guards" names the stops this rule counts for the checker's plants: "the emitter's own check stopping the planted checker's output (`emit.Flow.refuseFrozenWrite`, `emit.Heap.<init>`)". C2-T1w's own entry says no rule of a result changes.

**What the branch does.** `achates.own.fixpoint` is the emitter's translation copied into the checker (`ShapeHeap` is `emit.Heap` line for line, `ShapeFlow` is `emit.Flow`, `ShapeTranslator` is `emit.Translator`), and the copy kept the emitter's checks of what the checker hands it. `OwnChecker.fixpointBlocks` runs the copy after the verdicts are made and before the manifest is returned (`FixpointCheck.counts` → `ShapeLayout.count`), for every document that holds a loop or a call cycle among its accepted methods; `ShapeLayout.layout` makes a `ShapeHeap` for every accepted method of such a document. So a wrong verdict of the planted checker now meets the emitter's check inside `own`, before any manifest: a root exception of the planted component.

| Plant (`mutation/catalog.toml`) | Input (fixture part) | Line that throws | On `main` |
|---|---|---|---|
| `own-statics-array-write-allowed` | `document/java/document/DocStaticTwoStores`, `DocStaticWhere` (2 parts) | `ShapeFlow.java:393`, `refuseFrozenWrite`, called from `defs`, line 350 | `applies, compiles, changed 6`; caught, `evidence:all`, oracle (`docs/runs/M6.md`, "M6-G4-r — R3 (b)") |
| `own-statics-array-write-local-alias-missed` | `document/java/document/DocStaticTwoStores` (1 part) | the same | `applies, compiles, changed 2`; caught, `evidence:all`, oracle (the same record) |
| `own-statics-read-anchored-as-allocation` | 45 of its 94 error parts, each a part with a loop or a call cycle: `document/java/document/DocStaticRead`, `DocStaticWhere`, `{javac,ecj}/java/spec/StaticTableRead`, `gen/{javac,ecj,kotlinc}/s1/c0000` to `c0004`, ... | `ShapeHeap.java:164`, the constructor | caught, `error`, at `achates.emit.Heap.<init>` (`docs/runs/C1-s4r-mutate-quick.md`, line 246); the other 49 parts still end there on the branch |

The document parts show it most plainly. A document fixture has no Lean package (`docs/fixture-format.md`, section 15), so on `main` the emitter never reads these parts: the plant's wrong `ACCEPTED` stands in the manifest and the header's `REJECT STATIC_ARRAY_WRITE` catches it. On the branch the checker throws while it counts the document (`DocStaticTwoStores#reassignCopyInLoop()V` holds a loop, so the document has a candidate) and writes no manifest.

**Why it is not a pin.** The set's rule has three kinds of pin (`expected/check-patches.tsv`): `not applicable` (changed 0, the test writer's gap), the harness error of an `internal-failure` part (decision "M5-F3b-f2, round 2": not catchable) and `dump stops`. None is an F3, and the judge's self-test plants "an F3 line" and "the pinned harness error as F3" as lines that must fail. A pin here would record three plants that `main` catches as not catchable: a weaker check. The effect is not the set's alone: the preflight of a mutation run "exits 2 for ... an F3/F4 part" (`docs/mutation.md`), so C2-T1l's `make deep` stops at these three, and its record would lose three catches.

**The same kind, every instance.** Any `throw` of `achates.own.fixpoint` that is the copy of an emitter check of the checker's output is an F3 for a plant of `own` that reaches it in a document with a candidate. The catalog reaches two today (the table). By reading, the others of the kind:
- `ShapeFlow.java:393` through its second caller, `callDefs` (line 385): a call that writes through a static root. `own-statics-pass-writer-allowed` (6 parts), `own-jdk-fill-summary-no-write` and `own-jdk-arraycopy-dst-write-missing` end at `emit.Flow.refuseFrozenWrite` on the branch (F2 notes of the run above): their parts reached the emitter, so the copy did not throw on them, and a fixture that puts such a call beside a loop would turn each into an F3.
- `ShapeHeap.java:103` ("writes ..., which is no reference parameter": the manifest's `writes`), `ShapeHeap.java:327` ("follows a path of ..., which has no variable": the resolution).
- `ShapeTranslator.java:1112` ("calls ..., which is not a method of the document": the closure of the accepted set).
- The two `ShapeException`s of `ShapeObjects.java:258` and `:274` ("no modeled superclass chain for throw", "no checked class flow"), which `ShapeLayout.count` turns into `OwnException.internal`: on `main` they are the emitter's `EmitException`, a reason-coded refusal (F1). No catalog entry reaches them today; the builder classifies them with the rest.
- Not of the kind: the name refusals (`ShapeNames`, `ShapeObjects.java:33`, `:38`). The checker's own naming check comes first: `achates check` on `p.Und#_sum(I)I` (a loop, the name starting with `_`) exits 2 with docs/naming.md's reason, no internal error.

**What the branch should do instead.** A state that the emitter's own check refuses as the checker's wrong output must not end the check inside `achates.own`. The count of such a document is not made; the checker returns the verdicts it had, and the emitter's unchanged check stops the document where it reads it, as on `main`. Nothing is written past the bound by this: the emitter's twin check throws on the same input before `Funs.lean`, and a block of two or more functions without the checker's counts is already the emitter's internal error (`BlockCounts.verify`, "the checker has no counts").

A repair that does this, run in scratch (not product code; the three kept mutant trees with it applied, their `own` jar rebuilt, `fixtures dump` run as the runner runs it on the run's shared fixtures):

```diff
diff --git frontend/own/src/main/java/achates/own/fixpoint/ShapeFlow.java frontend/own/src/main/java/achates/own/fixpoint/ShapeFlow.java
index 5daceec18..fa1da442a 100644
--- frontend/own/src/main/java/achates/own/fixpoint/ShapeFlow.java
+++ frontend/own/src/main/java/achates/own/fixpoint/ShapeFlow.java
@@ -392,3 +392,3 @@ final class ShapeFlow {
         if (root.root().frozen()) {
-            throw new IllegalStateException("internal: the checker accepted a write to a static constant");
+            throw new ShapeVerdict("internal: the checker accepted a write to a static constant");
         }
diff --git frontend/own/src/main/java/achates/own/fixpoint/ShapeHeap.java frontend/own/src/main/java/achates/own/fixpoint/ShapeHeap.java
index 145c13711..7ca5d7c15 100644
--- frontend/own/src/main/java/achates/own/fixpoint/ShapeHeap.java
+++ frontend/own/src/main/java/achates/own/fixpoint/ShapeHeap.java
@@ -102,3 +102,3 @@ final class ShapeHeap {
             if (k < 0 || !ShapeObjects.reference(method.ordinaryParams().get(k).type())) {
-                throw new IllegalStateException("internal: " + method.id() + " writes " + name + ", which is no reference parameter");
+                throw new ShapeVerdict("internal: " + method.id() + " writes " + name + ", which is no reference parameter");
             }
@@ -163,3 +163,3 @@ final class ShapeHeap {
             if (t == null) {
-                throw new IllegalStateException("internal: " + method.id() + " reaches " + r + ", whose allocation the resolution does not show");
+                throw new ShapeVerdict("internal: " + method.id() + " reaches " + r + ", whose allocation the resolution does not show");
             }
@@ -326,3 +326,3 @@ final class ShapeHeap {
             if (v == null) {
-                throw new IllegalStateException("internal: " + method.id() + " follows a path of " + path.root() + ", which has no variable");
+                throw new ShapeVerdict("internal: " + method.id() + " follows a path of " + path.root() + ", which has no variable");
             }
diff --git frontend/own/src/main/java/achates/own/fixpoint/ShapeLayout.java frontend/own/src/main/java/achates/own/fixpoint/ShapeLayout.java
index b852df2e4..88b9009d7 100644
--- frontend/own/src/main/java/achates/own/fixpoint/ShapeLayout.java
+++ frontend/own/src/main/java/achates/own/fixpoint/ShapeLayout.java
@@ -32,2 +32,4 @@ public final class ShapeLayout {
             return layout(doc, checked, candidates, mode);
+        } catch (ShapeVerdict e) {
+            return List.of();
         } catch (ShapeException e) {
diff --git frontend/own/src/main/java/achates/own/fixpoint/ShapeTranslator.java frontend/own/src/main/java/achates/own/fixpoint/ShapeTranslator.java
index eff1f6665..208f9e473 100644
--- frontend/own/src/main/java/achates/own/fixpoint/ShapeTranslator.java
+++ frontend/own/src/main/java/achates/own/fixpoint/ShapeTranslator.java
@@ -1111,3 +1111,3 @@ final class ShapeTranslator {
         if (callee == null) {
-            throw new IllegalStateException("internal: " + method.id() + " calls " + c.target() + ", which is not a method of the document");
+            throw new ShapeVerdict("internal: " + method.id() + " calls " + c.target() + ", which is not a method of the document");
         }
diff --git b/frontend/own/src/main/java/achates/own/fixpoint/ShapeVerdict.java b/frontend/own/src/main/java/achates/own/fixpoint/ShapeVerdict.java
new file mode 100644
index 000000000..402e6d397
--- /dev/null
+++ frontend/own/src/main/java/achates/own/fixpoint/ShapeVerdict.java
@@ -0,0 +1,11 @@
+package achates.own.fixpoint;
+
+/**
+ * The copy met a state that the emitter's own check refuses as the checker's wrong output (emit.Flow.refuseFrozenWrite,
+ * emit.Heap.<init>, emit.Translator.callee). The count is not made: the checker's verdict stands as it was, and the emitter's
+ * check, the unchanged component's, stops the document (decision "M5-F3b-guards": F2).
+ */
+final class ShapeVerdict extends RuntimeException {
+    private static final long serialVersionUID = 1L;
+    ShapeVerdict(String message) { super(message); }
+}
```

With it, against each kept mutant's dump of the run above:

| Plant | Dump before | Dump with the repair | Files that differ |
|---|---|---|---|
| `own-statics-array-write-allowed` | 2 error parts, both at `achates.own.fixpoint` | 0 error parts; `DocStaticTwoStores` and `DocStaticWhere` have their IR and manifest | those 2 parts only |
| `own-statics-array-write-local-alias-missed` | 1 error part, at `achates.own.fixpoint` | 0 error parts; `DocStaticTwoStores`'s manifest gives `reassignCopyInLoop`, `reassignCopyOnArm` and `reassignToOtherTable` `ACCEPTED` (header: `REJECT STATIC_ARRAY_WRITE`) | that 1 part only |
| `own-statics-read-anchored-as-allocation` | 94 error parts: 45 at `achates.own.fixpoint.ShapeHeap.<init>`, 49 at `achates.emit.Heap.<init>` | 92 error parts, all at `achates.emit.Heap.<init>`; `DocStaticRead` and `DocStaticWhere` have their IR and manifest | the 45 parts only (first line of 43 `.error` files, 2 parts written) |

Not run with the repair: the module tests of `frontend/own` and `frontend/emit`, the census, and the patch check itself (the builder's, after the code changes). Another design that gives the same lines is as good; what the set asks is that each of the three entries prints `applies, compiles, changed <n>` again, F2 notes allowed.

**The fixture.** `review/M3-T18` itself, unchanged: its `--deep` fails on the branch with the three lines above and passes once they are gone. One entry alone: `bin/achates mutate --check-patches --with-waiting --keep --only own-statics-array-write-local-alias-missed --scratch <a new directory outside the checkout> --root .`.

### Observations (they block nothing)

- The whole `--deep` run took 7,777 s here on four cores beside other lanes.
- Scratch of this step, not committed: `build/c2t1w-m3t18/` (`repair.py`, SHA-256 `b6111af47c36fdbc3762299b5171a09980e83b2c874663815e9993813fcefb9a`; `repair.sh`; `repair.patch`, the diff above; the three plants' kept error parts).

## Round 1 — rejected (2026-11-21, reviewer)

Reviewed `main...C2-T1w` at `47549fd69` (lane L, cores 8 to 11, container 16 GB; 1-minute load 0.2 to 1.1 during the runs). Read whole: decisions "C2-T1v" item 2, "C2-T1y" and "C2-T1z", the task's entry, `docs/ownership.md` section 7's row, paragraph and "Limits", `docs/naming.md`'s two paragraphs, `docs/fixture-format.md` 6.1's row, and the product diff (`frontend/own`, `frontend/emit`, `frontend/fixture`), the copied classes by their difference from the emitter's.

**The property.** The checker refuses with `FIXPOINT_BLOCK` every method with a function in a block whose J / J_MAX + N / N_MAX + Q / Q_MAX + P / P_MAX exceeds 1, and each method that reaches one through calls; every block it accepts builds at Lean's default count; taking a method out grows no block; the emitter checks every block it writes against the checker's counts and gives an internal error naming the block's first function, never a model; within the bound no verdict, golden or model changes.

**Three findings, numbered after the F1 of "Before the gate"** (repaired, and checked again here by `review/M3-T18`'s normal run). Each is a failing check of the new set `tests/fixtures/review/C2-T1w/`.

### F2 — `achates check` ends in an internal error where `main` writes the manifest: a class or field spelling that the emitter refuses, beside a loop or a call cycle

**What happens.** `ShapeLayout.count` turns the copy's `ShapeException` into `OwnException.internal`. The copy throws it for the emitter's name refusals, and two of them have no check in `own` before the layout: `ShapeObjects.java:33` (two classes of one Lean spelling) and `:38` (two fields of one class of one Lean spelling). `docs/naming.md` writes `sorry`, `axiom`, `implemented_by` and `unsafe` with a `_` after their second character, so `sorry` and `so_rry` are one spelling. A document that holds such a pair and any candidate (a loop or a call cycle among its accepted methods) gets no manifest.

| Program (the set's `probes/`) | `main` | The branch |
|---|---|---|
| `Fld.java`: fields `sorry` and `so_rry`, and a loop | `check` exit 0, 2 `ACCEPTED`; `lean` exit 2, `achates lean: Fld: two fields have the same Lean spelling` | `check` exit 1, `java.lang.IllegalStateException: internal: fixpoint layout: Fld: two fields have the same Lean spelling` and a stack trace; no manifest |
| `TwoCls.java` with `sorry/Cls.java` and `so_rry/Cls.java` | `check` exit 0, 2 `ACCEPTED`; `lean` exit 2, `sorry.Cls: two classes have the same Lean spelling` | `check` exit 1, `internal: fixpoint layout: sorry.Cls: two classes have the same Lean spelling` |
| `FldK.kt` (Kotlin twin, `@JvmField`) | `check` exit 0, 2 `ACCEPTED`; `lean` exit 2 | `check` exit 1, the same internal error |

`main`'s side is `main`'s `frontend/own` and `frontend/emit` sources compiled into a copy of the install (`git archive main`, `javac`; scratch, not committed). The documents are far within the bound (one block, score 0.003), so this is a verdict that changes within the bound, and `achates check`'s own exit rule (0 when the manifest is written, 2 for a name `docs/naming.md` refuses) is broken by a stack trace.

**Why it was missed before the gate.** It is mine. In "Before the gate" I wrote "Not of the kind: the name refusals (`ShapeNames`, `ShapeObjects.java:33`, `:38`). The checker's own naming check comes first", after testing one refusal only, a method name starting with `_`, which `FunctionNames` does refuse first. `own` has no check of class and field spellings. The builder's note ("the checker's prior naming check owns those refusals") and the test `ShapeVerdictTest.namingAndLayoutFailuresAreNotDeferred` follow my sentence.

**Every instance.** The six `ShapeException` throws: `ShapeObjects.java:33` and `:38` (reached, above); `ShapeNames.java:261`, `:264`, `:274` through `ShapeObjects.name` and `field` (a class or field name the emitter cannot write: not reached by my inputs, since the validator holds locals to `[A-Za-z_][A-Za-z0-9_]*` (V-NAME-1) and the lifter refuses a Kotlin field named `` `a b` ``; they take the same route if an input reaches them); `ShapeNames.java:330` (not called by the copy: the names come from the manifest). One catch decides all six.

**The repair** (run in scratch as a rebuilt `own` jar: the three documents get `main`'s manifest byte for byte and `lean` exits 2 with `main`'s line; the manifests of five other documents of this review are unchanged).
1. `frontend/own/src/main/java/achates/own/fixpoint/ShapeLayout.java`, in `count(Ir.Document, Checked, Set<String>, Recursion)`, replace

   ```java
           } catch (ShapeException e) {
               throw achates.own.OwnException.internal("internal: fixpoint layout: " + e.getMessage(), e);
           }
   ```
   with
   ```java
           } catch (ShapeException e) {
               // A class or field spelling that docs/naming.md refuses: the emitter refuses this same document with its
               // own reason before it writes Funs (emit.ObjectTypes, emit.LeanNames). No counts; the verdicts stand.
               return List.of();
           }
   ```
   Nothing is written past the bound by this: the emitter's twin refusal comes first (`new ObjectTypes` is `emitChecked`'s first line), and a block of two or more functions without counts is already `BlockCounts.verify`'s internal error.
2. `frontend/own/src/test/resources/catch-census.txt`, the line `achates/own/fixpoint/ShapeLayout.java count ShapeException`: its text becomes `preserved: a name the emitter refuses; discard the document counts, the verdicts stand and the unchanged emitter refuses the document (C2-T1w, review round 1, F2).`
3. `ShapeVerdictTest.namingAndLayoutFailuresAreNotDeferred`: its first assertion (an `OwnException` for the parameter `bad\nname`) becomes `assertEquals(List.of(), ShapeLayout.count(...))` with the same arguments; its second (the duplicate node's `IllegalStateException`) stays. `ShapeException`'s comment and `docs/notes/c2-t1w.md`'s two sentences ("naming and layout defects still fail", "stay internal") say what the code now does.

Not run with the repair: the module tests (the reviewer edits no product code).

**The fixture.** Part 4 of the set: `FAIL Fld (F2)` at the gate; `TwoCls` and `FldK` under `--deep`.

### F3 — a method the checker accepts whose `mutual` block does not build at the default count: a loop over 100 or more int locals

**What happens.** The four measures count a block's references, nodes and steps. They do not count the variables its functions carry. A loop's function and each of its join functions take every variable that is live in the loop, so a method with many locals has a block whose functions each have that many parameters, and the block's build cost grows with them far faster than N (which counts the arguments of each jump once).

`tools/gen_live.py <Class> L K rw`: one method, L int locals, a loop that reads all of them in one statement, adds 1 to each, then K statements `if ((i & m) == 0) va += vb; else va ^= c;`, and their sum returned. No division, no call, no array. Heartbeats are the larger of the elaboration's and the compiler's reading on the package build at the default count (`tools/measure.sh`, the note's method); the score is `tools/count.py`'s, which agrees with the checker on every refusal of this review.

| Program | Statements | n | Score | Verdict | Build at the default count |
|---|---:|---:|---:|---|---|
| `Live138x28` (L 138, K 28), Java | about 445 | 29 | 0.714 | `ACCEPTED` | **fails**: `(deterministic) timeout at whnf, maximum number of heartbeats (200000) has been reached` |
| the same in Kotlin (`tools/gen_live_kt.py`) | | 29 | 0.714 | `ACCEPTED` | **fails**, the same line |
| `Live100x42` (L 100, K 42) | about 345 | 43 | 0.880 | `ACCEPTED` | **fails**: `timeout at isDefEq` |
| L 138, K 20 | | 21 | 0.513 | `ACCEPTED` | 174,206 |
| L 100, K 34 | | 35 | 0.689 | `ACCEPTED` | 187,042 |
| L 64, K 56 | | 57 | 0.973 | `ACCEPTED` | 180,924 |
| L 64, K 40 | | 41 | 0.627 | `ACCEPTED` | 117,573 |
| L 48, K 56, three statements an arm | | 57 | 0.907 | `ACCEPTED` | 126,592 |
| L 32, K 62 | | 63 | 0.848 | `ACCEPTED` | 91,278 |
| L 138, K 20, the locals not read after the loop (result one int) | | 21 | 0.504 | `ACCEPTED` | 163,631 |
| the same, K 10 | | 11 | 0.273 | `ACCEPTED` | 82,157 |
| the same, K 1 | | 2 | 0.087 | `ACCEPTED` | 18,956 |
| L 138, K 20, the locals only read (no `+= 1`) | | 21 | 0.466 | `ACCEPTED` | 60,440 |
| the same, K 30 | | 31 | 0.721 | `ACCEPTED` | 100,469 |

So: at 138 locals the count is linear in the number of functions that carry them (about 8,000 a join when the loop also updates each local, about 4,000 when it only reads them); the result's width does not matter (163,631 against 174,206); and from about 100 locals an accepted block fails. When the block fails, `Funs` fails, so every other method of the document loses its model too, with no reason code: the case decision "C2-T1v" set out to end. Arity alone is cheap (a call cycle of 80 methods with 20 int parameters, score 0.764: 37,383; 60 methods with 40: 35,960).

**Size.** 138 locals is the most the operator's count of four libraries found in one method, and both failing programs are under 800 statements with no division, so the sizes are real ones. The shape is synthetic: its statements repeat, and no count over libraries shows a method with 100 locals each updated in one loop. I file it because the property is the task's own (accepted, so it builds), `docs/naming.md` says "This margin covers shapes outside that family", and the failure is the build's, not a slower proof. The operator's rule on repeated runs is the architect's to weigh in the route below.

**The repair is a decision, then a patch.** Decision "C2-T1z", item 2, "Its stops", gives the route for a shape that does not build: the task changes no constant, margin, set or rule and writes the stop for the architect.
1. builder-trusted: a section of `docs/notes/c2-t1w.md` with this table and the stop; no code.
2. The architect, one of:
   - **(a) the form counts the variables.** A measure of what each function carries (its parameters) with the functions that carry them and the steps of the function that binds them, its constant set as the other four are (its end at most 100,000 on the package build), with `tools/gen_live.py` at 138, 100 and 64 locals in the family (`rw`, `rwn`, `r`). The table's rows over 100,000 are then refused or the family's test steps a constant. The census is read again under it (its blocks' parameter counts are not in `census.json`).
   - **(b) the property is scoped.** The shape is recorded as a limit beside "Deferred", row 12, and `docs/naming.md`'s sentence and `docs/ownership.md`'s paragraph say that a block whose functions carry about 100 variables can fail to build with no reason code. Part 6 of the set then changes with the decision, by the reviewer.
3. The build of what is decided. This finding is closed when each of part 6's three programs is `REJECTED` with `FIXPOINT_BLOCK` alone or `ACCEPTED` with a model that builds, or when (b) is decided.

**The same sentence elsewhere.** `docs/naming.md`, "Why these constants": "all family shapes build below 100,000. This margin covers shapes outside that family." The second sentence is what the table refutes; under either route it is rewritten.

**The fixture.** Part 6 of the set: `FAIL Live138x28 (F3)` at the gate; `Live100x42` and `LiveK138x28` under `--deep`.

### F4 — a marker method with a reason of its own lacks `UNKNOWN_EXTERNAL` for a callee that left S\* through `FIXPOINT_BLOCK`

**What happens.** `docs/ownership.md` section 7: S\* "is computed again without it, and callers leave by `UNKNOWN_EXTERNAL`"; section 1: "Every reason the checker finds is in the entry". For a lifted marker record that is not accepted, `OwnChecker.run` lists its own reasons, its closure reasons against S\* and `UNSUPPORTED_TYPE`. `fixpointBlocks` keeps every entry that is neither accepted nor in S as it was, so such a marker method keeps closure reasons computed against the first S\*.

`Blk.kt` (`tools/gen_refuse.py`; `big` holds a block past the bound, `amb` is `REJECTED` with `AMBIGUOUS_PATH`):

| Method | Callee, and why it is outside S\* | Reasons on the branch |
|---|---|---|
| `aliasAmb$default` | `aliasAmb`: it calls `amb` | `UNSUPPORTED_TYPE[Ljava/lang/Object;]`, `AMBIGUOUS_PATH`, `UNKNOWN_EXTERNAL[BlkKt#aliasAmb([II[I)I]` (as on `main`) |
| `aliasBig$default` | `aliasBig`: it calls `big`, refused with `FIXPOINT_BLOCK` | `UNSUPPORTED_TYPE[Ljava/lang/Object;]`, `AMBIGUOUS_PATH` — **no `UNKNOWN_EXTERNAL[BlkKt#aliasBig([II[I)I]`** |

**Every instance.** The entries whose reasons depend on S\*: a method in S that is not accepted (recomputed, correct: `caller`, `pong`); an accepted marker method (recomputed, correct: `big$default` gains `UNKNOWN_EXTERNAL[BlkKt#big(II)I]`); a marker method with reasons of its own (kept: this finding); a method with reasons of its own that is no marker lists no closure reason on `main` either; the lifter's refusals are copied. One instance.

**The repair** (run in scratch: `aliasBig$default` gains the one reason, at the place `expected/blk.txt` has it, and the other 18 entries of the document and the manifests of five other documents are unchanged). In `OwnChecker.fixpointBlocks`, before `Set<String> survivors = new HashSet<>(accepted);`:

```java
        Set<String> markers = new HashSet<>();
        for (Ir.Method m : doc.methods()) {
            if (m instanceof Ir.Lifted l && l.marker().isPresent()) markers.add(l.id());
        }
```
and the condition that keeps an entry becomes

```java
            if (survivors.contains(e.id()) || !accepted.contains(e.id()) && !inS.contains(e.id()) && !markers.contains(e.id())) {
```
The branch below it already joins `closureReasons(scans.get(e.id()), survivors)`, the entry's reasons and the method's own in `Reasons.ORDER`; for a marker method whose callees all survive that is the entry it had. A `FixpointBlockTest` case of a marker method with a reason of its own, by the builder.

**The fixture.** Part 3 of the set: `FAIL Blk`, the line of `aliasBig$default` in `expected/blk.txt`.

### The set, and what it ran

`tests/fixtures/review/C2-T1w/` (`run.sh [--deep] [<repo root>]`; README; no marked file: each program is judged against the property by `run.sh`, and the verdict fixtures are C2-T1x's). On the branch at `47549fd69`:

| Command | Exit | Result |
|---|---:|---|
| `bash tests/fixtures/review/C2-T1w/run.sh .` | 1 | 14 `PASS`, 3 `FAIL`: `Blk` (F4), `Fld (F2)`, `Live138x28 (F3)`; `C2-T1w review set: 3 failure(s)`; 48.8 CPU s (14 of them the build that fails), 34 s |
| `bash tests/fixtures/review/C2-T1w/run.sh --deep .` | 1 | 21 `PASS`, 7 `FAIL`: `Blk` (F4); `Fld`, `TwoCls`, `FldK` (F2); `Live138x28`, `Live100x42`, `LiveK138x28` (F3); `C2-T1w review set: 7 failure(s)`; 121 CPU s, 89 s |

The set has no wall-clock assertion, so it needs no place in `TIMED_REVIEW_SETS`. Its `expected/ends.tsv` holds sizes bisected on this head: a change of the bound's form moves them, and the reviewer bisects again.

**The acceptance commands, run again here:**

| Command | Exit | Result |
|---|---:|---|
| `git diff --stat main...HEAD -- tests/fixtures/expected lean/ProofRegression` | 0 | empty |
| `./gradlew :frontend:own:test :frontend:emit:test :frontend:cli:installDist` | 0 | `BUILD SUCCESSFUL in 1m 28s` (tests up to date) |
| `bin/achates fixtures build --out build/fixtures` | 0 | `2280 built, 0 deferred part(s), 0 waiting part(s), 0 skipped compiler(s), 0 error(s), milestone M12` |
| `bin/achates coverage --milestone M12` | 0 | `802 of 802 met`, `coverage M12: ok` |
| `bash tests/fixtures/review/M3-T18/run.sh .` | 0 | `116 patches parsed`, `44 of 44 plants caught`, `M3-T18 review set: all ok` |

Not run again: `review/M3-T18 --deep` (the builder's record at the gate head, 7,458 s; since then only `ReasonCodes` and documents changed) and the impact grep's sets. The repairs change `frontend/own`, so the patch check and the impact sets run again after them.

### What I tried that did not break it

- **The comparison** (`tools/Within.java`, 38 cases): each end and one past it, the lines between (512 J + 512 N + Q + 8 P against 2^23, so one unit of Q or P decides), counts past the long type, a negative count, a block's Q of 2^63, and J, N, Q, P by their definitions. The constants are the decision's.
- **Eight kinds at the bound and one past it** (`tools/gen_end.py`, one document of sixteen programs): the first `ACCEPTED` and written, the second `REJECTED` with `FIXPOINT_BLOCK` alone, each detail equal to my own count of the block's text, and every `ACCEPTED` entry and written function byte for byte those of the branch without the refusal. Heartbeats at the bound: a cycle of 120 methods 64,042; 16 methods of 458 additions each 19,420; a loop of 1,986 pure steps 25,445; 216 divisions 43,751; 147 array loads 42,241; 242 mixed statements (addition, division, array load, shifts, array store, long arithmetic) 40,528; 105 divisions over twelve-operation dividends 27,861; a cycle of 60 methods with 13 divisions each (the J–P line) 60,004. The package of the eight builds at the default count.
- **The rule** (`Refuse.java`, 142 methods, and `Blk.kt`, 19): a block inside one method past the bound; its caller and that caller's caller; a method with one block within and one past the bound (refused once, for the second); a cycle of 130 methods with a caller outside (each member `FIXPOINT_BLOCK` alone, the caller `UNKNOWN_EXTERNAL`); a cycle within the bound one of whose members calls the refused method (both leave, the member with two `UNKNOWN_EXTERNAL` reasons); a cycle and a loop that nothing touches, unchanged and written; a lone recursive method of 230 divisions, `ACCEPTED` (as a loop it is past the bound) and building; in Kotlin a `$default` method whose callee is refused, one that itself holds the block (`FIXPOINT_BLOCK` then `UNSUPPORTED_TYPE`, its callers out, the method it guards still `ACCEPTED`), and one whose callee is untouched. The survivors' package builds.
- **Seven plants** of a lowered count (the nodes, Q, the binds, the references, loops not counted, a block's last function left out, the refusal taken out): each gives `internal: fixpoint block <a block's first function>` from the emitter, a non-zero exit and no `Funs.lean`.
- **The copy against the emitter.** `ShapeDoc`, `ShapeFlow`, `ShapeHeap`, `ShapeTranslator`, `ShapeNames`, `ShapeObjects` and `ShapeLayout` differ from the emitter's classes in names, exception types, the candidates' shortcut and the parts that write `Types` and `Consts`; the two word lists are byte-equal copies; `hasLoop` covers every kind of `Ir.Code` that holds code; the two text counters (`ShapeCounts`, `BlockCounts`) read lines the same way. The checker's stack (512 MB) is larger than the emitter's (256 MB).
- **Cycles with wide signatures and heap state:** 80 methods of 20 int parameters, 60 of 40, and 27 methods that each write eight arrays (score 0.978: 71,827).

### Observations (they block nothing)

- A lone recursive method of 600 divisions is `ACCEPTED` and its definition does not build (`timeout at LCNF simp`): "Deferred", row 12, as on `main`, and far past a real method's 64 divisions. A measurement.
- `FunctionNames.of(doc, accepted)` runs before the bound, so a document whose only name collision involves a method that the bound would refuse has no manifest, as on `main`. Cautious; no fixture.
- The emitter reads the four constants and `within` from the checker's code (the decision's design), so a plant that raises a constant there passes the emitter's check. `tools/Within.java` pins the four constants.
- The copy's other unchecked throws (36, on validated IR, the resources and the layout's own state) were reached by none of my inputs. `review/M3-T18 --deep` is the check for a plant of `own` that reaches one.
- `achates check` now runs the emitter's translation for every method with a loop or in a call cycle. Not measured.
- `mutation/catalog.toml` has no plant of the new rule; part 5 of the set holds seven.
- Scratch of this round, not committed: `build/rv1/` (the copy of the install with `main`'s `own` and `emit`, the probes' packages and readings).

## Before the round 2 gate

2026-11-21, reviewer, branch `C2-T1w` on `9f733254a` (lane L, cores 8 to 11, container 16 GB). The lane-T gate stopped in this review's own set, `tests/fixtures/review/C2-T1w` (`docs/notes/c2-t1w.md`, "Lane-T gate stop after round-one repair"). This step brings the set to decision "C2-T1za"'s form so that the gate can run. It is not round 2: the repairs of F2, F3 and F4 are not reviewed here beyond what the set's results show.

**No finding.** Every red result was the branch doing what decision "C2-T1za" asks.

### The run before the update

`bash tests/fixtures/review/C2-T1w/run.sh --deep .`, whole: exit 1, `C2-T1w review set: 5 failure(s)`, 15 PASS lines.

| Check | What it showed | Why it is the decision's form, not a fault |
|---|---|---|
| Part 1, the comparison | `tools/Within.java` did not compile: `within` takes five counts, `Function` eight fields | the fifth measure A (decision "C2-T1za", item 1) |
| Part 2, the ends | each of the eight "accepted" sizes refused; each detail has `A=` and a larger N and P than my four-measure count | N counts the whole text, so each end moved down; the decision says so ("The four ends under N counted whole") |
| Part 2, `Refuse`'s projection | 132 details differ from `expected/refuse.txt` | with the detail text apart the projection is byte for byte the pin: the same verdicts and reason codes |
| Part 3, `Blk`'s projection | 2 details differ from `expected/blk.txt` | the same |
| Part 3, the Kotlin details | the checker's detail against my four-measure count | my count, rewritten from `docs/ownership.md` section 7's rule, gives every detail the checker writes |

The other results passed: the three naming probes (F2), the seven plants, part 2's package build, and part 6, whose three programs are `REJECTED` with `FIXPOINT_BLOCK` alone (A 576,549, 456,187 and 576,549), as the decision says.

### What changed in the set

- `tools/count.py`: N_f counts each step and every token of the function's text (expressions, binding patterns with `_`, the signature's parameter names and types and result type); a_f, w_f and A = Σ a_f × max(a_f, w_f); the fifth term in the exact comparison. Written from `docs/ownership.md`, not from the checker's code. It gives every `FIXPOINT_BLOCK` detail of the two documents (13 refused blocks of part 2's, 2 of part 3's).
- `tools/judge.py`: the detail's six counts.
- `tools/Within.java`: 76 cases. The 38 earlier ones with A at 0; A's end (131,072) and one past it; A's lines with J, N, Q and P at the bound and one past on either side; all five at once; counts past the long type (A of 2^65 by a block's functions); a negative count in each place; A by its definition for functions whose result is narrower than, as wide as and wider than their parameters, and with no parameter; two functions of 256 parameters and 256 components at the end, one component more or one parameter more past it.
- `expected/ends.tsv`, bisected again on this head (`tools/bisect.sh`, new, not run by `run.sh`):

  | Kind | At round 1 | Now | The refused block's detail |
  |---|---|---|---|
  | jcycle | 120 / 121 | 117 / 118 | n=118, R=118, N=2360, Q=1888, P=9440, A=118 |
  | ncycle | 458 / 459 | 450 / 451 | n=16, R=16, N=15184, Q=1936, P=60736, A=144 |
  | qloop | 1986 / 1987 | 1817 / 1818 | n=2, R=3, N=9155, Q=3330629, P=45691, A=32 |
  | ploop | 216 / 217 | 194 / 195 | n=2, R=3, N=2210, Q=350468, P=864676, A=32 |
  | aloop | 147 / 148 | 136 / 137 | n=2, R=3, N=2131, Q=308029, P=875706, A=50 |
  | mix | 242 / 243 | 223 / 224 | n=2, R=3, N=2778, Q=320360, P=831164, A=98 |
  | bigexpr | 105 / 106 | 101 / 102 | n=2, R=3, N=3839, Q=97973, P=797983, A=32 |
  | jedge | 13 / 14 | 11 / 12 | n=60, R=60, N=9480, Q=100860, P=265440, A=240 |
  | acycle (new) | | 243 / 244 | n=2, R=2, N=1498, Q=32, P=5992, A=119072 |
  | wloop (new) | | 135 / 136 | n=9, R=17, N=4694, Q=31553, P=13076, A=90820 |

  `acycle` is A's end: a call cycle of two methods of 243 parameters (A 118,098, score 0.998) is accepted and written, 244 refused. `wloop` holds the function whose result is wider than its parameters: a loop whose eight joins' functions take 42 variables and give back 175 (176 one past). a_f × w_f decides its end: with a planted A = Σ a_f² the checker accepts 136 and the set fails ("the block E_wloop_136.run.loop0 is above the bound by my count … and no method is refused for it"), seen once by hand.
- `expected/refuse.txt` (132 details) and `expected/blk.txt` (2): the five-measure counts. No verdict or reason code changes.
- Part 5, four `--deep` plants on the decision's counts: a signature's tokens not counted, a binding pattern's tokens not counted, one parameter fewer, one result component fewer. Each gives the emitter's internal error naming a block's first function, and no model.
- Part 6 stands as written.

No input is reduced, no comparison is weaker, nothing is retried or skipped. `--deep` now builds ten blocks at the bound, where it built eight.

One red of my own on the way, repaired before the commit: the plant of one result component fewer first ran on `Blk.kt`'s document, whose one written block has a result of one component, so it planted nothing and a model was written. It now runs on part 2's document, where the emitter's internal error names `E_mix_223.run.loop0`.

### The runs after the update

| Command | Result | Wall | CPU |
|---|---|---|---|
| `bash tests/fixtures/review/C2-T1w/run.sh .` | exit 0, 19 PASS, `C2-T1w review set: all ok` | 19.9 s | 34 s |
| `bash tests/fixtures/review/C2-T1w/run.sh --deep .` | exit 0, 34 PASS, `C2-T1w review set: all ok` | 60.5 s | 95 s |

### For round 2

The set's checks all pass on the branch, so they say nothing against the repairs; round 2 still reads the repairs' diff, the decision's design items and the documents. Part 6's three details are not counted from a text (no model of them is written here); round 2 may count them with the writer.

### The set `M5-T1a` at the next gate (2026-11-21, reviewer, on `2bd83069e`)

The lane-T gate at `2772d7c98` stopped at `review fixtures: M5-T1a FAILED (1)` (`docs/notes/c2-t1w.md`, "Lane-T gate stop at M5-T1a"). **No finding:** the one red line is the branch doing what `plan/C2-tasks.md`'s entry and decision "C2-T1za" ask, in the way the set's own rule records.

- **The run before the repair, whole:** `bash tests/fixtures/review/M5-T1a/run.sh .` exit 1, `M5-T1a review: FAILED (1 FAIL, 164 ok of 165)` (6.8 s); `run.sh --deep .` exit 1, `FAILED (1 FAIL, 167 ok of 168)` (9.3 s). The one failing check in both: `the text: tools/Text1.java's output differs from expected/text1.txt`, at `text: fixture-format.md 6.1 rows: 22; of those codes without a row: []` (now 23).
- **Why it is no fault of the branch.** The set pins the number of rows of `docs/fixture-format.md` section 6.1, and the branch adds the row of `FIXPOINT_BLOCK`, as the task's entry asks. The row's evidence (`none`) is `docs/ownership.md` section 7's; `ReasonCodes.table()` of the install equals 6.1's 23 rows in order and in evidence kinds; the header parser decides sixteen headers with the code as 6.1 says (taken bare, with a detail and beside `UNKNOWN_EXTERNAL` with `none`; refused with every other kind, with a witness, twice, in lower case and misspelt). On `main`'s 6.1 the same probe fails (22 rows against 23).
- **The repair, by the set's rule** (its entries of M6-T3a-f2 and M12-T10a, the same form): `run.sh --update` moved `expected/text1.txt` at that line alone (22 to 23). The check is as exact as before. Power: with `main`'s `docs/fixture-format.md` in a scratch root the set fails at that line alone.
- **Every instance of the kind.** The 88 other sets that read `docs/fixture-format.md`, a reason table, `ReasonCodes` or a list of reason codes (the brief's grep), `run.sh .` one after another before any change: all exit 0 (980 s). Five of them hold a copy of 6.1 that refused the new code (M6-F4 `headers7.py`, M6-F1 `headers6.py`, M6-F1b `headers1b.py`, C1-S4 `headers4.py`, M3-T6 `results.py`). They were green only because no header names the code yet, and C2-T1x's fixtures will. Each gained the row, and a probe found each equal to 6.1 and deciding twelve headers as the parser does (before: four differ in each).
- **The runs after the repair, whole:** `M5-T1a` `run.sh .` exit 0, `ok (165 checks)`; `run.sh --deep .` exit 0, `ok (168 checks)`. `C1-S4`, `M3-T6`, `M6-F1` and `M6-F4`, `run.sh .` and `run.sh --deep .`, and `M6-F1b`, `run.sh .` (it has no `--deep`): all exit 0, `all ok`. The record is in `tests/fixtures/review/M5-T1a/README.md`, "C2-T1w, the set at the gate".
- **Observation (it blocks nothing).** The detail the checker writes for the code holds `, `, the separator of a header's `reason` list, so a header cannot list it (`bad-reason`); 6.1's row names no detail form, and a bare `FIXPOINT_BLOCK` takes any detail (3.2 rule 2). C2-T1x's fixtures name the code bare.

## Builder response to round 1

Review `main...C2-T1w` at gate head `b9c02c4e7`. The round 1 product repairs are in `frontend/own` and `frontend/emit` at `7f72a9bbe`. Review the [mutual-block bound in ownership §7](../ownership.md#7-reasons), its “Limits” text, and “Recursion and the order of definitions” in [naming](../naming.md). The branch also includes the builder’s reason table row in [fixture format §6.1](../fixture-format.md) and the reviewer’s set updates recorded above.

Decision C2-T1v item 2 sets the refusal and emitter check. C2-T1y and C2-T1z establish J, N, Q and P. C2-T1za extends N to signatures and binding patterns and adds A, the sum of each function’s parameter count times the larger of that count and its result width. The exact bound is `512J + 512N + Q + 8P + 64A ≤ 8,388,608`, with J_MAX = N_MAX = 16,384, Q_MAX = 8,388,608, P_MAX = 1,048,576 and A_MAX = 131,072. [Decisions](../decisions.md)

For F2, the shape count defers on a naming refusal so the checker can write the manifest and the emitter can report the name it cannot write. For F3, checker lowering counts the full signatures, binding patterns, parameter counts and result widths. The emitter checks the emitted text independently against those allowances. For F4, the checker adds closure reasons against final S* to lifted markers that have a reason of their own. The original package-build measurements target 100,000 heartbeats at the pinned default of 200,000. The C2-T1za measurements cover the adjusted ends and the five-measure family. The retained census reaches 0.601 at the approved constants and 0.909 after one step down of any one constant. [Package-build counter](../notes/c2-t1w.md#package-build-counter-and-inspected-lean-api), [design and repair](../notes/c2-t1w.md#resumed-by-decision-c2-t1za), [five-measure measurements](../notes/c2-t1za.md#4-n-and-p-counted-whole-the-four-ends)

### Round 2 acceptance

Product acceptance ran on `7f72a9bbe`. The gate session verified that the product, mutation inputs and M3-T18 set were unchanged since that checkpoint. `main` at `6cb6e2370` is already an ancestor. The byte check and impact inventory were checked again on the clean gate head. The detailed command lines, timings and results are recorded with the [repair acceptance](../notes/c2-t1w.md#acceptance-on-the-repaired-tree).

| Command | Exit | Summary |
|---|---:|---|
| `git diff --stat main...C2-T1w -- tests/fixtures/expected lean/ProofRegression` | 0 | Empty. |
| `./gradlew :frontend:own:test :frontend:emit:test :frontend:cli:installDist` | 0 | `BUILD SUCCESSFUL in 49s`. 499 own, 170 emit and 17 emit gate tests passed. |
| `bin/achates fixtures build --out build/fixtures` | 0 | 2,280 built, zero errors and no skipped compilers. |
| `bin/achates coverage --milestone M12` | 0 | 802 of 802 requirements met. `coverage M12: ok`. |
| `bin/achates check --out build/c2t1w/round1/cycle32/mf.json build/c2t1w/round1/cycle32/cycle.ir.json` | 0 | 32 of 32 methods accepted. |
| `achates.emit.Replay saved` | 0 | `PASS saved documents=1211 blocks=2075`. The saved Funs bytes match. |
| `achates.emit.Replay flow` | 0 | `PASS flow documents=12200 blocks=17770`. All four RandomFlow ranges completed. |
| `bash tests/fixtures/review/M3-T18/run.sh .` | 0 | 116 Java patches parsed, 44 of 44 judge plants caught. `M3-T18 review set: all ok`. |
| `bash tests/fixtures/review/M3-T18/run.sh --deep .` | 0 | 7,926.620 s. 116 Java and 19 Lean entries, six existing pins, zero new stale patches. Dumps and attribution passed. `M3-T18 review set: all ok`. |

All 19,845 replay blocks are within the five-measure bound. The checker covers the recorded n, R, N and Q. The emitter independently checked actual per-function s, b, N_f, a and w and the block totals against the checker’s allowances.

The whole M3-T18 deep run invokes `bin/achates mutate --check-patches --with-waiting --keep --scratch "$tmp/scratch" --root "$root"` with the default of all targets. The patch command exited 1 for the six entries the judge already pins. The judge reported `0 failure(s)`.

```sh
grep -lE 'mutual|partial_fixpoint|FixpointCheck|Funs\.lean|REJECTED' tests/fixtures/review/*/run.sh tests/fixtures/review/*/tools/*
```

The grep selected 155 files in 72 review sets. Its exit 2 comes from directory operands in `tools/*`. The repair acceptance lists each normal and offered deep command and its exit. The table includes M3-T18 separately. The only nonzero set results on the product checkpoint were the two C2-T1w runs, whose five-measure pin update passed both modes. The reviewer also reran the five sets whose reason table copies changed and M5-T1a. For each row below, the command is `bash tests/fixtures/review/<set>/run.sh .` or the same command with `--deep` before `.`.

| Set | Normal exit / wall s | Deep exit / wall s | Summary |
|---|---:|---:|---|
| C2-T1w | 0 / 19.9 | 0 / 60.5 | All ok, 19 and 34 PASS. |
| M5-T1a | 0 / 6.6 | 0 / 9.1 | Ok, 165 and 168 checks. |
| C1-S4 | 0 / 5.4 | 0 / 16.0 | All ok. |
| M3-T6 | 0 / 16.1 | 0 / 52.8 | All ok. |
| M6-F1 | 0 / 7.1 | 0 / 16.2 | All ok. |
| M6-F1b | 0 / 10.5 | | All ok in the offered mode. |
| M6-F4 | 0 / 11.9 | 0 / 24.2 | All ok. |

### Round 2 lane-T gate

The clean gate head was `b9c02c4e7` on 2026-11-21, with cores 0, 2, 4 and 6 and 16 GB. The command was

```sh
setsid -w make gate </dev/null >build/gate-5.log 2>&1
```

`make gate` exited 2 with `total FAILED, over budget`. All 225 steps passed, including 113 memoized results. No set exceeded its cap, and the wall-clock limit ended no step. The run took 916.1 s of wall time and 2,883.0 judged CPU seconds against a share of 2,400.0. The full run qualifies under the gate rule in `CLAUDE.md`.

The raw log is 3,746,431 bytes, SHA-256 `439f685abb71c019e8ac94da4b5a14edeff650980ac046bdd397c5304b7966af`.

```text
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
lake preflight (scripts/lake.sh --check)     ok                  0.0   1799.4      0.0
lake callers (scripts/lake.sh --census)      ok                  0.7   1799.4      1.1
content hash of the checkout                 ok                  0.9        -        -
install the achates command                  ok                  1.5   1797.0      1.7
achates fixtures lint                        ok                  0.3   1795.0      0.5
achates fixtures build                       ok                  1.1   1794.6      2.2
achates fixtures list                        ok                  0.5   1793.4      0.7
no forbidden keyword in AchatesExec, AchatesProof, ProofRegression ok                  0.6   1792.8      0.6
semantics sentence citations                 ok                  0.2   1792.1      0.1
deep verdict judge self-test                 ok                  1.1   1791.9      1.1
make check-promise                           ok                  0.0   1790.8      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1   1797.6      0.1
mutation runner self-test                    ok                 51.0   1791.9     56.3
gradle build                                 ok                603.1   1795.0      3.3
golden IR and Lean of the fixtures           ok                  2.3   1182.4      2.7
JDK/Kotlin model closure (49 roots)          ok                  2.0   1158.6      2.2
make check-roles                             ok                  0.9   1242.0      0.6
proofs                                       ok (memoized)       0.0        -        -
review fixtures: C1-codecache-f1             ok (memoized)       0.0        -        -
review fixtures: C1-N1                       ok (memoized)       0.0        -        -
review fixtures: C1-S2-f2                    ok (memoized)       0.0        -        -
review fixtures: C1-S4-f1                    ok                  8.2   1198.0      8.3     1.06      7.7        11/5ms
review fixtures: C1-S4                       ok                  7.7   1199.1      7.9     none      7.9        11/5ms
review fixtures: C1-S5-f1                    ok (memoized)       0.0        -        -
review fixtures: C2-T1k                      ok                 18.7   1313.3     17.0     1.10     15.4       23/10ms
review fixtures: C2-T1s                      ok (memoized)       0.0        -        -
review fixtures: C2-T1w                      ok                 39.4   1453.9     31.6     1.13     27.7      102/60ms
review fixtures: C2-T2c                      ok (memoized)       0.0        -        -
review fixtures: M0-T3b                      ok (memoized)       0.0        -        -
review fixtures: M0-T4                       ok (memoized)       0.0        -        -
review fixtures: M0-T5                       ok (memoized)       0.0        -        -
review fixtures: M0-T6                       ok (memoized)       0.0        -        -
review fixtures: M12-F1                      ok                  0.0   1111.2      0.0     none      0.0         0/0ms
review fixtures: M12-S3a                     ok                  7.6   1205.7      6.3     none      6.3         9/2ms
review fixtures: M12-S4                      ok                  2.8   1151.5      2.3     1.04      2.2         7/1ms
review fixtures: M12-S7                      ok                 22.2   1282.3     18.9     1.07     17.5       26/11ms
review fixtures: M12-T10b                    ok                  5.9   1174.5      6.0     1.05      5.7         9/5ms
review fixtures: M12-T2b                     ok                  3.9   1168.3      4.9     none      4.9         0/0ms
review fixtures: M12-T2d                     ok (memoized)       0.0        -        -
review fixtures: M12-T3                      ok                  7.6   1190.0      8.3     none      8.3         3/0ms
review fixtures: M12-T4c                     ok (memoized)       0.0        -        -
review fixtures: M12-T4                      ok (memoized)       0.0        -        -
review fixtures: M12-T5a                     ok (memoized)       0.0        -        -
review fixtures: M12-T5b                     ok (memoized)       0.0        -        -
review fixtures: M12-T5c                     ok (memoized)       0.0        -        -
review fixtures: M12-T5d                     ok                 24.7   1355.6     21.2     1.14     18.5       44/19ms
review fixtures: M12-T6a                     ok (memoized)       0.0        -        -
review fixtures: M12-T7a                     ok                 14.0   1250.9     13.8     none     13.8         8/2ms
review fixtures: M12-T7b                     ok                  7.1   1182.4      6.8     none      6.8         4/1ms
review fixtures: M12-T7c                     ok                 78.8   1533.0     35.7     1.16     30.6      178/89ms
review fixtures: M12-T7d                     ok                 19.3   1318.0     18.6     1.21     15.4        22/9ms
review fixtures: M12-T7e                     ok                 15.2   1273.7     14.1     none     14.1        16/7ms
review fixtures: M12-T7f                     ok                 20.3   1294.3     18.8     1.07     17.5       29/13ms
review fixtures: M12-T7g                     ok                 20.7   1334.1     19.6     1.21     16.2       23/10ms
review fixtures: M12-T7h                     ok                  9.2   1206.2      8.5     none      8.5        10/2ms
review fixtures: M12-T7i                     ok                 34.1   1438.3     25.5     1.17     21.7       61/30ms
review fixtures: M12-T7j                     ok                 17.5   1294.4     15.2     none     15.2       24/11ms
review fixtures: M12-T7k                     ok                 34.9   1369.3     30.5     1.06     28.7       57/22ms
review fixtures: M12-T7l                     ok                 55.0   1512.7     36.9     1.16     31.6      162/80ms
review fixtures: M12-T7m                     ok                 66.2   1579.6     24.2     1.06     22.8       69/27ms
review fixtures: M12-T9                      ok (memoized)       0.0        -        -
review fixtures: M1-S1                       ok                 20.2   1376.0     14.9     1.06     14.0       44/15ms
review fixtures: M1-S2                       ok (memoized)       0.0        -        -
review fixtures: M1-T1a                      ok (memoized)       0.0        -        -
review fixtures: M1-T1d                      ok (memoized)       0.0        -        -
review fixtures: M1-T2                       ok (memoized)       0.0        -        -
review fixtures: M1-T3                       ok (memoized)       0.0        -        -
review fixtures: M1-T6                       ok (memoized)       0.0        -        -
review fixtures: M2-S1                       ok                  7.2   1258.3     11.2     1.09     10.2        13/6ms
review fixtures: M2-T1a                      ok                  0.1   1191.7      0.1
review fixtures: M2-T1c                      ok (memoized)       0.0        -        -
review fixtures: M2-T1d                      ok                  0.3   1452.1      0.1
review fixtures: M2-T1e                      ok                  0.2   1513.2      0.1
review fixtures: M2-T2a                      ok (memoized)       0.0        -        -
review fixtures: M2-T2b                      ok (memoized)       0.0        -        -
review fixtures: M2-T3a                      ok (memoized)       0.0        -        -
review fixtures: M2-T3b                      ok (memoized)       0.0        -        -
review fixtures: M2-T6a                      ok                 16.3   1276.6     17.6     1.07     16.3        18/7ms
review fixtures: M3-D2spike                  ok                 26.0   1367.1     26.1     1.06     24.6       44/16ms
review fixtures: M3-R2                       ok (memoized)       0.0        -        -
review fixtures: M3-S1                       ok                  8.7   1222.8     11.7     none     11.7         7/2ms
review fixtures: M3-T11                      ok (memoized)       0.0        -        -
review fixtures: M3-T12                      ok                 38.9   1191.5     14.5     1.05     13.7        17/9ms
review fixtures: M3-T13a                     ok (memoized)       0.0        -        -
review fixtures: M3-T16b                     ok (memoized)       0.0        -        -
review fixtures: M3-T18                      ok                  0.2   1111.4      0.2     none      0.2         0/0ms
review fixtures: M3-T1a                      ok                 10.2   1110.6     19.9
review fixtures: M3-T1c                      ok (memoized)       0.0        -        -
review fixtures: M3-T3a                      ok                  0.1   1110.9      0.1
review fixtures: M3-T3b                      ok (memoized)       0.0        -        -
review fixtures: M3-T3c                      ok                 34.4   1152.4     32.5
review fixtures: M3-T4a                      ok (memoized)       0.0        -        -
review fixtures: M3-T6                       ok                 22.8   1341.0     23.6     1.14     20.5       28/13ms
review fixtures: M4-F2                       ok                  5.3   1112.2      5.8
review fixtures: M4-F4                       ok                 10.4   1227.0      9.2     none      9.2        11/4ms
review fixtures: M4                          ok                 11.5   1114.2     11.1
review fixtures: M4-T15a                     ok                  3.7   1116.1      3.5
review fixtures: M4-T15b                     ok                  4.9   1116.6      4.7
review fixtures: M4-T16b                     ok                  0.1   1116.8      0.1
review fixtures: M4-T16c                     ok                  8.4   1207.7      7.7     none      7.7        11/2ms
review fixtures: M4-T16d                     ok (memoized)       0.0        -        -
review fixtures: M4-T1a                      ok                  3.4   1117.8      3.3
review fixtures: M4-T1c                      ok                  4.3   1120.5      4.2
review fixtures: M4-T1d                      ok                 15.7   1147.1     15.5
review fixtures: M4-T1e                      ok                  5.0   1175.2      4.5     1.05      4.2         5/2ms
review fixtures: M4-T2a                      ok (memoized)       0.0        -        -
review fixtures: M4-T2b                      ok                 37.9   1148.6     35.2
review fixtures: M4-T3a                      ok (memoized)       0.0        -        -
review fixtures: M4-T3b                      ok                  2.9   1161.7      3.1     none      3.1         0/0ms
review fixtures: M4-T4a                      ok (memoized)       0.0        -        -
review fixtures: M4-T4b                      ok (memoized)       0.0        -        -
review fixtures: M4-T6                       ok                 10.5   1131.2     10.3
review fixtures: M4-T8e                      ok                 15.3   1132.3     14.0
review fixtures: M5-deeprow-f1               ok                 11.0   1231.0      9.5     none      9.5        10/3ms
review fixtures: M5-diffmemo                 ok (memoized)       0.0        -        -
review fixtures: M5-F3a                      ok                 17.6   1259.8     14.0     1.09     12.7       22/10ms
review fixtures: M5-F3b-f1                   ok                  5.2   1179.9      4.9     none      4.9         2/0ms
review fixtures: M5-F3b-f2                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b-f3                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b                      ok (memoized)       0.0        -        -
review fixtures: M5-F4                       ok                  8.1   1213.9      8.4     1.05      7.9         8/3ms
review fixtures: M5-t0warm                   ok                 11.0   1165.0      1.4     none      1.4         0/0ms
review fixtures: M5-T10a                     ok (memoized)       0.0        -        -
review fixtures: M5-T10b-port                ok (memoized)       0.0        -        -
review fixtures: M5-T1a                      ok                  9.4   1236.7      8.3     1.11      7.5        11/2ms
review fixtures: M5-T1b                      ok                  2.5   1164.3      3.2     none      3.2         0/0ms
review fixtures: M5-T1c                      ok (memoized)       0.0        -        -
review fixtures: M5-T1d-d3                   ok                  9.7   1240.9      9.3     1.11      8.4         9/2ms
review fixtures: M5-T1d                      ok (memoized)       0.0        -        -
review fixtures: M5-T1-f1                    ok (memoized)       0.0        -        -
review fixtures: M5-T1-f2                    ok (memoized)       0.0        -        -
review fixtures: M5-T2a                      ok (memoized)       0.0        -        -
review fixtures: M5-T2b                      ok                  6.4   1196.8      5.8     1.06      5.4        10/5ms
review fixtures: M5-T2c                      ok (memoized)       0.0        -        -
review fixtures: M5-T2d                      ok                  0.1   1132.6      0.1
review fixtures: M5-T2-f1                    ok (memoized)       0.0        -        -
review fixtures: M5-T7b                      ok                  0.0   1132.9      0.0     none      0.0         0/0ms
review fixtures: M5-T8-f1                    ok (memoized)       0.0        -        -
review fixtures: M6-F1b                      ok                 18.7   1330.7     18.0     1.21     14.9        17/7ms
review fixtures: M6-F1                       ok                 14.7   1260.1     13.1     1.09     11.9        19/9ms
review fixtures: M6-F2                       ok (memoized)       0.0        -        -
review fixtures: M6-F4                       ok                 22.3   1245.3     20.3     1.11     18.2        21/6ms
review fixtures: M6-F5                       ok (memoized)       0.0        -        -
review fixtures: M6-F6b                      ok (memoized)       0.0        -        -
review fixtures: M6-F6                       ok (memoized)       0.0        -        -
review fixtures: M6-F7                       ok (memoized)       0.0        -        -
review fixtures: M6-flake3-f1                ok (memoized)       0.0        -        -
review fixtures: M6-flake5                   ok (memoized)       0.0        -        -
review fixtures: M6-flake6                   ok (memoized)       0.0        -        -
review fixtures: M6-flake7                   ok (memoized)       0.0        -        -
review fixtures: M6-flake8                   ok (memoized)       0.0        -        -
review fixtures: M6-flake-f1                 ok (memoized)       0.0        -        -
review fixtures: M6-G3                       ok (memoized)       0.0        -        -
review fixtures: M6-G4-r                     ok (memoized)       0.0        -        -
review fixtures: M6-G4                       ok (memoized)       0.0        -        -
review fixtures: M6-G5                       ok                  7.0   1189.6      6.9     none      6.9         3/0ms
review fixtures: M6-G7                       ok (memoized)       0.0        -        -
review fixtures: M6-P1-f1-mw                 ok                  0.6   1133.6      0.5     none      0.5         1/0ms
review fixtures: M6-P1-f1-p7                 ok (memoized)       0.0        -        -
review fixtures: M6-P1-f1                    ok (memoized)       0.0        -        -
review fixtures: M6-r12-f1                   ok (memoized)       0.0        -        -
review fixtures: M6-S1-f3                    ok (memoized)       0.0        -        -
review fixtures: M6-S1-f4                    ok                 54.2   1191.2     31.2     1.04     30.0       36/15ms
review fixtures: M6-T1a                      ok (memoized)       0.0        -        -
review fixtures: M6-T1b                      ok (memoized)       0.0        -        -
review fixtures: M6-T1c                      ok (memoized)       0.0        -        -
review fixtures: M6-T1d                      ok (memoized)       0.0        -        -
review fixtures: M6-T1e                      ok (memoized)       0.0        -        -
review fixtures: M6-T2a                      ok (memoized)       0.0        -        -
review fixtures: M6-T2b                      ok (memoized)       0.0        -        -
review fixtures: M6-T2c                      ok (memoized)       0.0        -        -
review fixtures: M6-T2d-f1                   ok (memoized)       0.0        -        -
review fixtures: M6-T2d                      ok (memoized)       0.0        -        -
review fixtures: M6-T2f                      ok (memoized)       0.0        -        -
review fixtures: M6-T2g                      ok (memoized)       0.0        -        -
review fixtures: M6-T2h                      ok                  2.7   1153.8      2.5     none      2.5         2/0ms
review fixtures: M6-T3a                      ok                 16.0   1298.5     15.7     1.10     14.2        23/9ms
review fixtures: M6-T3b                      ok                 10.1   1216.4      9.7     1.05      9.2        10/3ms
review fixtures: M6-T4a                      ok (memoized)       0.0        -        -
review fixtures: M6-T4b-f1                   ok (memoized)       0.0        -        -
review fixtures: M6-T4b                      ok (memoized)       0.0        -        -
review fixtures: M6-T4c                      ok                 17.1   1311.7     15.2     1.10     13.7        21/9ms
review fixtures: M6-T4e                      ok                 36.8   1404.1     19.1     1.18     16.1      123/57ms
review fixtures: M6-T5                       ok                  4.9   1170.0      4.6     1.05      4.4         5/4ms
review fixtures: M6-T6-act                   ok (memoized)       0.0        -        -
review fixtures: M6-T6                       ok (memoized)       0.0        -        -
review fixtures: M7-T1b                      ok                  1.7   1149.1      1.5     1.04      1.4         3/1ms
review fixtures: M7-T8                       ok (memoized)       0.0        -        -
review fixtures: M8-F1                       ok (memoized)       0.0        -        -
review fixtures: M8-T1b                      ok (memoized)       0.0        -        -
review fixtures: M8-T3a                      ok (memoized)       0.0        -        -
review fixtures: M8-T3b                      ok (memoized)       0.0        -        -
review fixtures: M8-T3c                      ok (memoized)       0.0        -        -
review fixtures: M8-T5e                      ok (memoized)       0.0        -        -
review fixtures: M8-T5i                      ok (memoized)       0.0        -        -
review fixtures: M8-T5j                      ok (memoized)       0.0        -        -
review fixtures: M8-T5l                      ok (memoized)       0.0        -        -
review fixtures: M8-T5n                      ok (memoized)       0.0        -        -
review fixtures: M8-T5q                      ok (memoized)       0.0        -        -
review fixtures: M8-T5t                      ok                  2.6   1154.3      2.6     none      2.6         2/0ms
review fixtures: M8-T5u                      ok (memoized)       0.0        -        -
review fixtures: M8-T7-r10                   ok                  1.8   1151.0      1.6     1.04      1.5         4/0ms
review fixtures: M8-T7-r11                   ok (memoized)       0.0        -        -
review fixtures: M8-T7-r12                   ok                  2.0   1156.5      2.1     none      2.1         0/0ms
review fixtures: M8-T7-r5                    ok (memoized)       0.0        -        -
review fixtures: M8-T7-r6                    ok (memoized)       0.0        -        -
review fixtures: M8-T7-r7                    ok                  0.1   1133.8      0.1     none      0.1         0/0ms
review fixtures: M8-T7-r8                    ok                  0.0   1134.1      0.0     none      0.0         0/0ms
review fixtures: M8-T7-r9                    ok                 75.5   1451.6     44.4     1.13     39.0     216/116ms
build of generated code                      ok                 72.8   1579.6     62.3
keys: the proof's reading of the reports     ok                 11.8   1219.8      9.0
conformance --profile quick                  ok                  5.1   1457.5      3.8
determinism check (extract, lean twice, cmp) ok                 46.5   1579.6     20.8
near-miss quick (11 programs, all compilers) ok                  2.4   1136.8      2.3
diff --profile quick, fixtures + generated   ok                 68.0   1506.6    107.9
evidence --all                               ok                 45.0   1414.4     86.0
coverage rule (achates coverage)             ok                  0.9   1792.8      0.9
licenses of the public fixtures (achates licenses check) ok                  4.0   1792.8      2.3
gradle child-JVM tests, alone (solo)         ok                140.5   1095.5      0.9
review fixtures: M1-T4b                      ok (memoized)       0.0        -        -
review fixtures: M3-T2                       ok (memoized)       0.0        -        -
review fixtures: M5-cpubudget                ok (memoized)       0.0        -        -
review fixtures: M5-T10b                     ok                 52.2    952.9     22.9     none     22.9         0/0ms
review fixtures: M6-flake2-f1                ok (memoized)       0.0        -        -
review fixtures: M6-S1-f2                    ok (memoized)       0.0        -        -
gradle daemons                               accounting            -        -   1229.5
the gate's own shell                         accounting            -        -    276.4
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.5  cpu   0.8  factor 1.00
  at    220.4  took   1.6  cpu   0.9  factor 1.06
  at    242.1  took   1.6  cpu   0.9  factor 1.13
  at    263.8  took   1.4  cpu   0.9  factor 1.09
  at    285.3  took   1.8  cpu   1.0  factor 1.24
  at    307.2  took   2.1  cpu   0.9  factor 1.16
  at    329.3  took   2.0  cpu   1.0  factor 1.18
  at    351.4  took   1.8  cpu   0.9  factor 1.13
  at    373.3  took   1.1  cpu   0.9  factor 1.17
  at    394.5  took   1.9  cpu   1.0  factor 1.20
  at    416.5  took   1.7  cpu   1.0  factor 1.18
  at    438.2  took   1.2  cpu   0.9  factor 1.06
  at    459.5  took   1.2  cpu   0.9  factor 1.14
  at    480.8  took   1.2  cpu   1.0  factor 1.21
  at    502.0  took   1.1  cpu   0.9  factor 1.10
  at    523.1  took   1.2  cpu   0.9  factor 1.07
  at    544.4  took   1.8  cpu   0.9  factor 1.09
  at    566.3  took   1.1  cpu   0.9  factor 1.11
  at    587.5  took   1.1  cpu   0.8  factor 1.05
  at    608.6  took   1.0  cpu   0.9  factor 1.06
  at    629.7  took   0.9  cpu   0.8  factor 1.05
  at    650.6  took   1.0  cpu   0.8  factor 1.04
  at    671.7  took   1.0  cpu   0.8  factor 1.05
  at    692.7  took   1.1  cpu   0.8  factor 1.04
  at    916.1  took   0.5  cpu   0.8  factor 1.00
total FAILED, over budget wall=916.1 budget=600 limit=1800.0 C=2883.0 f=1.00 judged=2883.0 Q=4/1 S=2400.0 (wall over the budget)
```

## Round 2 — approved (2026-11-22, reviewer)

Reviewed `main...C2-T1w` at `588befaed` (lane L, cores 8 to 11, container 16 GB; 1-minute load 0.2 to 1.3 during the runs). Read whole: decision "C2-T1za"; `plan/C2-tasks.md`'s entry as amended; `docs/ownership.md` section 7's row, its three paragraphs and "Limits"; `docs/naming.md`'s two paragraphs; the repair's product diff (`7f72a9bbe`: `BlockCounts`, `FixpointCheck`, `OwnChecker`, `ShapeCounts`, `ShapeDoc`, `ShapeFn`, `ShapeLayout`, `ShapeTranslator`), its tests by name and the two census files; `docs/notes/c2-t1w.md`, "Resumed by decision C2-T1za". The product, `lean/`, `mutation/` and `scripts/` are unchanged since `7f72a9bbe`; the branch touches none of the paths the entry excludes.

**The property.** The checker refuses with `FIXPOINT_BLOCK` every method with a function in a block whose J / 16,384 + N / 16,384 + Q / 8,388,608 + P / 1,048,576 + A / 131,072 exceeds 1 (N every token of a function's text, A = Σ a_f × max(a_f, w_f)), and each method that reaches one through calls; every block it accepts builds at Lean's default count; taking a method out grows no block; the emitter checks every block it writes against the checker's counts and gives an internal error naming the block's first function, never a model; within the bound no verdict, golden or model changes.

**No finding.** Every check of the set passes on the branch, and nothing I built this round broke the property.

### Round 1's findings

| Finding | The repair on the branch | Checked by |
|---|---|---|
| F2 | `ShapeLayout.count` returns no counts on a `ShapeException`, as written; the census line and `ShapeVerdictTest.namingRefusalDefersAndDuplicateNodeStillFails` follow | Part 4: `Fld`, `TwoCls`, `FldK` get `main`'s manifest and `lean`'s exit 2. New this round, against the `main` twin (`main`'s `own` and `emit` in a copy of the install; `main`'s `frontend` is unchanged since round 1): a field named with U+20AC (`probes/EurF.java`: 2 `ACCEPTED`, `lean` exit 2 with the name's reason, both sides), a class so named (`UNSUPPORTED_TYPE`, both sides), a class type in a package so named (`UNSUPPORTED_TYPE`, both sides), the method's own class in such a package (`check` exit 2 with `FunctionNames`' line, both sides). `ShapeObjects.typeName`'s crash form was reached by none of them: the class is refused before the layout |
| F3 | Decision "C2-T1za", built: N_f counts the signature and the binding patterns, a_f is the function's binders, w_f its result's components (a join takes its function's), A in `within`; the emitter reads a, w and the tokens from its own text | Part 6: the three programs are `REJECTED` with `FIXPOINT_BLOCK` alone; their details equal `tools/count.py`'s count of the writer's text (counted this round, the item round 2 owed). Parts 1 and 2: 76 comparisons, ten ends. F3's family at its new ends builds (below) |
| F4 | The `markers` set and the condition, as written | Part 3, `expected/blk.txt` (`aliasBig$default` has the reason; `aliasAmb$default` and the other 17 entries are as they were); `FixpointBlockTest.markerWithItsOwnReasonAlsoReportsWhenItsCalleeLeaves` |

The documents: `docs/naming.md` has decision "C2-T1za"'s sentence word for word, the five constants and 0.601 "by the counts of its text"; `docs/ownership.md`'s row gives n, R, N, Q, P and A, and its rule paragraphs state N_f, a_f, w_f and A as `tools/count.py` (written from that text) counts them; `docs/fixture-format.md`'s row is unchanged. The tests the entry asks for are there by name (`FixpointBlockTest`: the five ends and one past, a block inside one method, a caller of a refused method, varying live locals, a result wider than its parameters, the marker; `BlockCountsTest`: the planted lower count, the signature and pattern tokens, the result width).

### What I tried that did not break it

All through the real pipeline (`achates extract`, `check`, `lean`, the package build at the default count). An end is the largest size the checker accepts, bisected; heartbeats are `tools/measure.sh`'s larger reading (elaboration or a compiler branch) of the block at that end. Every one of the 67 programs one past an end is `REJECTED`, and its detail is `tools/count.py`'s count of the writer's text.

| Shapes | Ends (accepted / refused) | Heartbeats at the end, at most |
|---|---|---:|
| A loop of one statement kind and one `if`/`else` (two functions), Java: field writes 81 / 82, field reads 178 / 179, a write and a read 79 / 80, `long` remainder and division 194 / 195, a call that writes an array 217 / 218 and the same as a statement 297 / 298, `new int[3]` 88 / 89, `int[][]` loads 61 / 62 and stores 50 / 51, narrowing casts 1766 / 1767, array length 204 / 205, array stores 128 / 129, `long[]` stores 128 / 129 and loads 136 / 137, `int` remainder 194 / 195, `long` shifts 1323 / 1324 | as listed | 49,991 |
| The same with JDK models: `Math.abs`, `Integer.bitCount`, `numberOfLeadingZeros` 339 / 340; `Math.max`, `Integer.divideUnsigned`, `remainderUnsigned`, `rotateLeft`, `Long.divideUnsigned` 316 / 317; `Arrays.fill` 194 / 195; `Arrays.copyOf` 95 / 96; `System.arraycopy` 128 / 129 | as listed | 45,643 |
| A loop of statements that each make a join (n grows): switches of four arms 53 / 54, conditional expressions 78 / 79, `&&`/`\|\|` conditions 27 / 28, null tests 79 / 80, `long` comparisons 77 / 78 | as listed | 44,499 |
| Joins that carry what they write: stores into `int[]` parameters 21 / 22 (n 23, A 55,223); fields of 20 and of 60 objects of 30 fields 24 / 25 and 21 / 22; `if` nested 27 / 28 deep over 40 locals; arms of a division, an array store, a field write and a `long` remainder over 30 locals 26 / 27 and over 8 locals 47 / 48; nested loops with `continue outer` and `break outer` over 30 locals 33 / 34; parameters of `int[][][]`, `long[]`, `long`, `int[][]`, `short[]`, `byte[][]`, `char[]`, `long[][]` 20 / 21; switches of 20 cases 18 / 19 and of 60 cases 5 / 6 | as listed | 55,625 |
| Call cycles whose parameters all vary: `int` parameters rotated, 120 of them 7 / 8 methods, 60: 23 / 24, 30: 55 / 56, 12: 93 / 94; each plus one, 60: 19 / 20, 30: 47 / 48; `int[]` parameters rotated and one written, 30: 22 / 23, 60: 12 / 13, 12: 48 / 49 | as listed | 59,267 |
| F3's family (`tools/gen_live.py`) at its new ends: `rw` 138 locals 3 / 4 branch statements, 100: 7 / 8, 64: 15 / 16, 20: 51 / 52; `rwn` 138: 3 / 4; `r` 138: 4 / 5 | as listed | 44,803 |
| Kotlin: `when` of four arms 53 / 54, `if` expressions 78 / 79, `@JvmField` writes 81 / 82, `UInt` and `ULong` division 316 / 317 (functions named `«run-jXDDuk8»`), `Int.mod` 120 / 121 | as listed | 42,442 |

So the costliest accepted block I could build counts 59,267, under the decision's target of 100,000 and far from the 200,000 at which a build fails. The Kotlin ends are those of their Java twins.

- **The checker's count against the emitter's text.** None of the documents above gave the emitter's internal error, so on each the checker's s, b, N_f, a, w and references are at least the emitter's own. Besides the kinds above: Kotlin inline lambdas (`repeat`, `let`, `also`), locals named `end`, `do` and `fuel`, a function named `` `run-it` ``, mangled names, heap parameters (`«#P1»`), outlines beside a loop (402 `if … throw` statements).
- **The plants** (part 5, eleven): each lowered count gives `internal: fixpoint block <a block's first function>` and no `Funs.lean`.
- **The rule** (parts 2 and 3): a block inside one method, callers and their callers, a method with a block on each side of the bound, a small cycle that calls a refused method, the `$default` methods, as at round 1; every `ACCEPTED` entry and written function byte for byte the writer's.

### The set, and what it ran

`tests/fixtures/review/C2-T1w/`, extended this round under `--deep` only (the gate's part is unchanged): part 7, twenty Java kinds (`expected/kinds.tsv`) and two Kotlin kinds (`expected/kinds-kotlin.tsv`) of the table above, by `tools/gen_kind.py`, judged as part 2's ends and built; part 4 gained `probes/EurF.java`. Power of part 7: with two sizes of the table shifted by one the judge fails.

| Command | Exit | Result |
|---|---:|---|
| `bash tests/fixtures/review/C2-T1w/run.sh .` (before and after the extension) | 0 | 19 `PASS`, `C2-T1w review set: all ok`; 20 s, 34 CPU s |
| `bash tests/fixtures/review/C2-T1w/run.sh --deep .` before the extension | 0 | 34 `PASS`, `C2-T1w review set: all ok`; 60 s |
| the same after it, twice | 0 | 61 `PASS`, `C2-T1w review set: all ok`; 159 s, about 220 CPU s |
| `git diff --stat main...HEAD -- tests/fixtures/expected lean/ProofRegression` | 0 | empty |
| `./gradlew :frontend:own:test :frontend:emit:test :frontend:cli:installDist` | 0 | `BUILD SUCCESSFUL` (up to date; the results on disk: 499 own, 170 emit and 17 emit gate tests, no failure) |
| `bin/achates fixtures build --out build/fixtures` | 0 | `2280 built, 0 deferred part(s), 0 waiting part(s), 0 skipped compiler(s), 0 error(s), milestone M12` |
| `bin/achates coverage --milestone M12` | 0 | `802 of 802 met`, `coverage M12: ok` |
| `bash tests/fixtures/review/M3-T18/run.sh .` | 0 | `116 patches parsed`, `44 of 44 plants caught`, `M3-T18 review set: all ok` |

Not run again: `review/M3-T18 --deep` and the impact grep's sets (the builder's record on `7f72a9bbe`, 7,926 s; the product is unchanged since), and `make gate` (the builder's at `b9c02c4e7`, over its budget only; the merge gate runs every step).

### Observations (they block nothing)

- **`docs/ownership.md`, section 7, the third paragraph** still says "recorded in `docs/notes/c2-t1w.md` and `docs/notes/c2-t1z.md`" and "module tests cover the four ends and one past". A's measurement is in `docs/notes/c2-t1za.md` and the tests cover five ends. The rule's text is right; these are two phrases about records. C2-T1x rewrites that paragraph's next clause ("Verdict fixtures are C2-T1x's task") and can take them with it: "… are recorded in `docs/notes/c2-t1w.md`, `docs/notes/c2-t1z.md` and `docs/notes/c2-t1za.md`" and "module tests cover the five ends and one past". I will not raise this as a finding later.
- **What the fifth measure costs in coverage** (the decision's "What it does not give", seen at its ends): a loop that updates 138 locals is refused from 4 `if`/`else` statements, 64 locals from 16, 20 locals from 52. The census holds no block that carries more than 15 parameters.
- **A join decides whether a loop is judged.** 402 `if (x == k) throw …` statements in a loop nest past the IR's depth of 64, the structurer outlines them, the loop's function is a lone definition and the method is `ACCEPTED` (it builds: 77,230, the costliest reading of this round, a lone definition's); at 403 the last `if`/`else` stays in the loop, the block has two functions and P 2,321,912 refuses it. Both are the rule as written ("A lone definition … is outside this rule"; "Deferred", row 12), far past a real method.
- Not probed, since other rules refuse them first: a Kotlin `when` or `is` chain over a sealed class in a loop (`INVOKEDYNAMIC`), Java `instanceof` (`UNSUPPORTED_INSN`), `Arrays.fill` with a range and `clone()` (`UNKNOWN_EXTERNAL`, `UNSUPPORTED_INSN`). The fuel form is not offered by `achates lean` and has module tests only.
- Scratch of this round, not committed: `build/rv2/` (the generators' first forms, the bisections, the packages and their readings).
