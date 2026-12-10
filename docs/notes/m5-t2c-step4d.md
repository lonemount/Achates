# M5-T2c round 4, step 4d: activation and acceptance

Builder-trusted, 2026-10-10, from green dry run `b49bebd0`. Scope: `plan/M5-tasks.md`, M5-T2c, Round 4, step 4d. No merge of main: M5-T1d is in its dry run, not its activation. The 4-core host is shared with that dry run.

## Activation

Removed exactly the 60 waiting entries below and added the task's activation Done line. Constants entries remain pending. Foreground commands ran in order, without a detached process.

| Command | Result | Wall s | Child CPU s |
|---|---|---:|---:|
| `bin/achates fixtures build --out build/fixtures` | 1785 built; 126 constants waiting parts; no errors | 9.879 | 8.611 |
| `bin/achates fixtures golden --update` | 1785 IR documents/manifests, 9237 modules; 697 writes | 10.833 | 10.552 |
| `bin/achates evidence --all --update` | 11891/11891 pass; 9748 differential results read | 88.710 | 128.247 |

SHA-256 before/after audit: all 13,800 existing expected files are byte-identical; exactly **792 new files: 95 IR, 95 manifests, 507 Lean modules and 95 evidence results**. Rewriting identical text is not a golden change. The dry-run record's “352 files” is inconsistent with its own 697 golden writes and this audited file inventory; the functional outcomes match its 1785/9237/11891 counts and its no-existing-change result. The correct activation delta is recorded here; no test or comparison failed. No fixture, verdict, comparison, input count, budget, cap, CPU share or limit changed.

Standalone child CPU excludes existing Gradle daemons; tier totals below use tier accounting. Launch/end load: 34.04 / 52.71; intermediate loads 36.92, 37.58. Logs and exact new-file list: ignored `build/m5-t2c-step4d/`. An initial timing-wrapper launch failed before any command ran (`/usr/bin/time` absent); the wrapper uses Python monotonic time and child resource counters.

Foreground activation T0: **PASS**, W 60.9 s (within fixed 180 s limit), C/f 49.6 / 240 CPU s share, Q 4, factor 1.00. Golden checks: all 95/95 IR, 95/95 manifests and 507/507 Lean equal; no smoke method affected since HEAD. The commit hook also runs T0 normally.

Activated paths:

- `tests/fixtures/review/M5-T2a/`
- `tests/fixtures/review/M5-T2b/`
- `tests/fixtures/review/M5-T2c/`
- `tests/fixtures/java/spec/JdkArraycopy.java`
- `tests/fixtures/kotlin/spec/JdkArraycopy.kt`
- `tests/fixtures/java/spec/JdkArraycopyOverlap.java`
- `tests/fixtures/kotlin/spec/JdkArraycopyOverlap.kt`
- `tests/fixtures/java/spec/JdkArraycopyBad.java`
- `tests/fixtures/kotlin/spec/JdkArraycopyBad.kt`
- `tests/fixtures/java/spec/JdkMathAbs.java`
- `tests/fixtures/kotlin/spec/JdkMathAbs.kt`
- `tests/fixtures/java/spec/JdkMathMinMax.java`
- `tests/fixtures/kotlin/spec/JdkMathMinMax.kt`
- `tests/fixtures/java/spec/JdkIntNlz.java`
- `tests/fixtures/kotlin/spec/JdkIntNlz.kt`
- `tests/fixtures/java/spec/JdkIntNtz.java`
- `tests/fixtures/kotlin/spec/JdkIntNtz.kt`
- `tests/fixtures/java/spec/JdkIntBitCount.java`
- `tests/fixtures/kotlin/spec/JdkIntBitCount.kt`
- `tests/fixtures/java/spec/JdkIntRotate.java`
- `tests/fixtures/kotlin/spec/JdkIntRotate.kt`
- `tests/fixtures/java/spec/JdkLongNlz.java`
- `tests/fixtures/kotlin/spec/JdkLongNlz.kt`
- `tests/fixtures/java/spec/JdkLongNtz.java`
- `tests/fixtures/kotlin/spec/JdkLongNtz.kt`
- `tests/fixtures/java/spec/JdkLongBitCount.java`
- `tests/fixtures/kotlin/spec/JdkLongBitCount.kt`
- `tests/fixtures/java/spec/JdkLongRotate.java`
- `tests/fixtures/kotlin/spec/JdkLongRotate.kt`
- `tests/fixtures/java/spec/JdkArraysFill.java`
- `tests/fixtures/kotlin/spec/JdkArraysFill.kt`
- `tests/fixtures/java/spec/JdkArraysCopyOf.java`
- `tests/fixtures/kotlin/spec/JdkArraysCopyOf.kt`
- `tests/fixtures/java/spec/JdkArraycopyRows.java`
- `tests/fixtures/kotlin/spec/JdkArraycopyRows.kt`
- `tests/fixtures/java/spec/JdkArraycopyMixed.java`
- `tests/fixtures/kotlin/spec/JdkArraycopyMixed.kt`
- `tests/fixtures/java/spec/JdkUnlisted.java`
- `tests/fixtures/kotlin/spec/JdkUnlisted.kt`
- `tests/fixtures/java/spec/JdkLookalike.java`
- `tests/fixtures/kotlin/spec/JdkLookalike.kt`
- `tests/fixtures/java/spec/JdkNarrowArgs.java`
- `tests/fixtures/kotlin/spec/JdkNarrowArgs.kt`
- `tests/fixtures/java/spec/JdkNarrowArgsRaw.asm`
- `tests/fixtures/java/spec/UnsupReflection.java`
- `tests/fixtures/kotlin/spec/UnsupReflection.kt`
- `tests/fixtures/java/spec/UnsupThread.java`
- `tests/fixtures/kotlin/spec/UnsupThread.kt`
- `tests/fixtures/java/ownership/OwnExternalUnknown.java`
- `tests/fixtures/kotlin/ownership/OwnExternalUnknown.kt`
- `tests/fixtures/java/ownership/OwnExternalUnknownTwo.java`
- `tests/fixtures/kotlin/ownership/OwnExternalUnknownTwo.kt`
- `tests/fixtures/java/ownership/OwnExternalModeled.java`
- `tests/fixtures/kotlin/ownership/OwnExternalModeled.kt`
- `tests/fixtures/java/ownership/OwnExternalArraycopyAlias.java`
- `tests/fixtures/kotlin/ownership/OwnExternalArraycopyAlias.kt`
- `tests/fixtures/java/pitfall/PitAbsMin.java`
- `tests/fixtures/kotlin/pitfall/PitAbsMin.kt`
- `tests/fixtures/java/pitfall/PitFloorDivMod.java`
- `tests/fixtures/kotlin/pitfall/PitFloorDivMod.kt`

## Step-5 acceptance and final request

Activation commit: `41f05f21` (`M5: jdk: activate the round 4 fixtures`), normal hook T0 **PASS**: W 26.8 s, C/f 17.0 / 240 CPU s share, factor 1.00. Step-5 acceptance passed after that commit:

| Command | Result | Wall s |
|---|---|---:|
| `./gradlew :frontend:lift:test :frontend:own:test :frontend:emit:test --console=plain` | BUILD SUCCESSFUL (up-to-date component tasks) | 22.072 |
| `bin/achates fixtures lint` | 1215 valid; 126 constants waiting parts; zero errors | 3.008 |
| `bin/achates fixtures golden` | 1785/1785 IR and manifests, 9237/9237 Lean equal; zero missing/failures | 10.241 |
| `bin/achates evidence --all` | 11891/11891 pass; all 1785 stored results equal, zero stale/missing | 66.148 |

**Mandatory stop: the one foreground gate is red at review/M2-T6a.** No gate rerun, affected deep, fresh-seed near-miss or round-4 request is made. The deepTest XML audit is **NOT RUN**, since the deep tier was not launched. Ordinary component test reports do not establish deep acceptance. The activation commit is retained, but the provisional Done line is removed and M5-T2c is under Tasks in progress. Its 60 waiting entries remain removed, so the new files stay active and judged; no failing fixture is hidden. The review document retains `status: rejected (three rounds)` until a later authorized request.

## Gate failure and reviewer handoff

One foreground shell invocation of `make gate`, awaited in the same tool call through exit, with no detached process or separate wait shell. UTC 06:31:35 to 06:54:49; enclosing wall 1394.009 s. Tier **FAILED**, W 1389.7 s (within unchanged 1800 s limit), C/f 2578.9 / 2400 CPU s share, Q 4, f 1.00, exit 2. It is both over its CPU share and a real comparison failure: **not** a budget-only or busy-host exception. Observed 1-minute host load 23.89–52.71 during activation/gate observations, gate launch 36.67 and end 29.21; the M5-T1d dry run shared the host. No budget/share/cap/limit changed.

The gate's full quick differential passes: **12319/12319 methods, 2511830 rows, zero mismatches, errors or timeouts**. Generated packages, full Gradle/Lean builds, determinism, quick conformance, coverage, licenses, and evidence pass. 27 review-set rows pass; M2-T6a fails, and M4-T16d is cancelled by fail-fast. There is no over-cap review row. The remaining unreported checks have no completed result; M5-T2c's own set was not reached in this gate.

M2-T6a command exit 1: 66.3 s wall, 28.1 child CPU s. The judge reports **1577 goldens judged, 84 missing (listed), zero JVM runs, two failures**. Both failures concern `review/M5-T2c/JdkRefusedCallers.java`, under javac and ECJ, at `review.JdkRefusedCallers#floatFill([IF)I`:

- Second reader: `UNKNOWN_EXTERNAL:java.util.Arrays#fill([II)V` at bytecode offset 6.
- Trusted golden: `FLOAT:F` with no offset, `FLOAT:fload` at 1, `FLOAT:f2i` at 2; no UNKNOWN_EXTERNAL.
- The reviewer's fixture header says FLOAT alone. Its comment derives this control from E2 1 and 2 and L19 (a) to (c): fill and Math.abs link without an analysis type in a FLOAT caller.

Read-only trace: `tests/fixtures/review/M2-T6a/tools/M2Goldens.java` lines 322–325 calls `Linked.second`; `tests/fixtures/review/M2-T1e/tools/Linked.java` line 209 asks `Blocks.satisfied`; `tests/fixtures/review/M2-T1d/tools/Blocks.java` lines 513–538 satisfies only E2_SCALAR. Its comment delegates array rows to M3's record selection (`Linked.m3Ids`). This refused FLOAT control reaches the scalar-only reading and its fill is reported unknown. This is a finding for the **reviewer**, to derive from `docs/ir-spec.md` 7.1, 7.2 E2 and the closed form, and bring its independent reading to the text while preserving strict comparisons. No fixture, golden, reader, comparison or trusted source is changed to resolve it here. No passing result is claimed for M2-T6a.

The dry run ran only the three named M5-T2 review sets alone; it did not run this global golden reader over the activated golden tree. Its green result did not clear this failure. The operator's explicit stop applies. After the reviewer resolves the finding, continuation still requires deep and its per-module JUnit XML audit, acceptance/gate as the operator authorizes, final Done and round-4 request.

Full final gate table (the supervisor completed normally):

```text
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  3.1        -        -
install the achates command                  ok                  0.6   1793.1      0.4
achates fixtures lint                        ok                  1.7   1789.3      0.8
achates fixtures build                       ok                 10.1   1787.5      4.1
achates fixtures list                        ok                  3.1   1777.3      1.2
no forbidden keyword in AchatesExec          ok                  0.0   1774.0      0.0
mutation runner self-test                    ok                  7.4   1774.0      5.0
make check-promise                           ok                  0.1   1766.5      0.0
lake build AchatesExec AchatesProof conformance ok                  0.2   1794.2      0.0
review fixtures: M2-T6a                      FAILED (1)         66.3    484.5     28.1
gradle build                                 ok                160.9   1789.3      0.8
review fixtures: M0-T5                       ok                 51.4    528.9     22.9     1.00     22.9         0/0ms
review fixtures: M1-S1                       ok                130.5   1324.4     32.3     1.00     32.3         0/0ms
review fixtures: M1-T1a                      ok                 40.6    525.5     24.4     1.00     24.4         0/0ms
review fixtures: M1-T1d                      ok                 48.5    552.0     23.3     1.00     23.3         0/0ms
review fixtures: M1-T6                       ok                101.0    833.6     38.3     1.00     38.3         0/0ms
review fixtures: M2-T1a                      ok                 76.4    941.0     33.1     1.00     33.1         0/0ms
review fixtures: M2-T1d                      ok                 58.4    732.0     32.7     1.00     32.7         0/0ms
review fixtures: M2-T1e                      ok                 47.8    780.1     27.5     1.00     27.5         0/0ms
review fixtures: M2-T2a                      ok                 47.2    735.3     22.7     1.00     22.7         0/0ms
review fixtures: M2-T2b                      ok                 93.5   1164.2     31.6     1.00     31.6         0/0ms
review fixtures: M2-T3b                      ok                 98.2    878.5     44.6     1.00     44.6         0/0ms
review fixtures: M3-D2spike                  ok                 99.4   1424.7     40.3     1.00     40.3         0/0ms
review fixtures: M3-R2                       ok                222.1   1164.0     58.6     1.00     58.6         0/0ms
review fixtures: M3-T11                      ok                 66.5    673.0     19.7     1.00     19.7         0/0ms
review fixtures: M3-T12                      ok                259.7   1424.2     19.5     1.00     19.5         0/0ms
review fixtures: M3-T13a                     ok                 88.5    732.4     25.2     1.00     25.2         0/0ms
review fixtures: M3-T3b                      ok                 69.7    599.2     39.2     1.00     39.1         0/0ms
review fixtures: M3-T3c                      ok                111.4    863.7     35.7     1.00     35.7         0/0ms
review fixtures: M3-T4a                      ok                184.7   1193.5     53.0     1.00     53.0         0/0ms
review fixtures: M4-T16d                     cancelled             -        -        -
review fixtures: M4-T1d                      ok                 48.1    503.3     21.7     1.00     21.7         0/0ms
review fixtures: M4-T2b                      ok                129.1   1008.3     35.4     1.00     35.4         0/0ms
review fixtures: M4-T3a                      ok                 80.4    606.0     26.0     1.00     26.0         0/0ms
review fixtures: M4-T4a                      ok                 88.6    688.0     36.4     1.00     36.4         0/0ms
review fixtures: M4-T4b                      ok                113.9   1070.1     39.9     1.00     39.9         0/0ms
review fixtures: M4-T8e                      ok                121.1    955.0     30.7     1.00     30.7         0/0ms
review fixtures: M5-F3a                      ok                 59.0    477.2     22.7     1.00     22.7         0/0ms
review fixtures: M5-T2a                      ok                 91.1    643.4     32.0     1.00     32.0         0/0ms
build of generated code                      ok                815.5   1425.5    640.4
conformance --profile quick                  ok                 16.4    751.9      7.3
determinism check (extract, lean twice, cmp) ok                260.2   1425.0    160.5
diff --profile quick, fixtures + generated   ok                113.3    609.7    141.8
evidence --all                               ok                 82.1    496.1    112.8
coverage rule (achates coverage)             ok                  5.1   1774.1      1.7
licenses of the public fixtures (achates licenses check) ok                 10.8   1774.0      4.3
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at      0.0  took   2.4  cpu   1.9  factor 1.01
  at    375.2  took   3.6  cpu   1.8  factor 1.00
  at    398.8  took   3.8  cpu   1.8  factor 1.00
  at    422.8  took   7.6  cpu   1.8  factor 1.00
  at    450.4  took   6.6  cpu   1.8  factor 1.00
  at    477.1  took   5.6  cpu   1.8  factor 1.00
  at    502.9  took   5.2  cpu   1.8  factor 1.00
  at    528.1  took   8.5  cpu   1.9  factor 1.01
  at    556.7  took   6.6  cpu   2.0  factor 1.05
  at    583.4  took   7.6  cpu   1.8  factor 1.00
  at    611.0  took   4.9  cpu   1.9  factor 1.00
  at    636.0  took   4.9  cpu   1.9  factor 1.00
  at    661.0  took   5.4  cpu   1.8  factor 1.00
  at    686.4  took   5.3  cpu   1.7  factor 1.00
  at    712.0  took   5.5  cpu   1.8  factor 1.00
  at    737.6  took   5.6  cpu   1.9  factor 1.00
  at    763.3  took   5.8  cpu   1.8  factor 1.00
  at    789.2  took   6.3  cpu   1.8  factor 1.00
  at    815.6  took   6.0  cpu   1.8  factor 1.00
  at    841.7  took   7.8  cpu   1.8  factor 1.00
  at    869.6  took   5.0  cpu   1.8  factor 1.00
  at    894.7  took   5.1  cpu   1.8  factor 1.00
  at    920.0  took   5.3  cpu   1.8  factor 1.00
  at    945.3  took   6.4  cpu   1.8  factor 1.00
  at    971.9  took   6.6  cpu   1.9  factor 1.00
  at    998.5  took   6.2  cpu   1.8  factor 1.00
  at   1024.8  took   6.0  cpu   1.8  factor 1.00
  at   1050.9  took   6.6  cpu   1.8  factor 1.00
  at   1077.6  took   7.4  cpu   1.8  factor 1.00
  at   1105.0  took   5.5  cpu   1.9  factor 1.00
  at   1130.6  took   4.4  cpu   1.8  factor 1.00
  at   1155.1  took   5.1  cpu   1.8  factor 1.00
  at   1180.3  took   4.6  cpu   1.9  factor 1.01
  at   1205.1  took   5.4  cpu   1.9  factor 1.00
  at   1230.6  took   5.5  cpu   1.9  factor 1.01
  at   1256.1  took   3.8  cpu   1.9  factor 1.00
  at   1280.0  took   4.4  cpu   1.9  factor 1.02
  at   1304.5  took   3.9  cpu   1.7  factor 1.00
  at   1328.5  took   5.1  cpu   1.9  factor 1.02
  at   1353.7  took   5.2  cpu   1.9  factor 1.00
  at   1379.0  took   4.1  cpu   1.8  factor 1.00
  at   1389.7  took   1.7  cpu   1.8  factor 1.00
total FAILED wall=1389.7 budget=600 limit=1800.0 C=2578.9 f=1.00 judged=2578.9 Q=4/1 S=2400.0 (wall over the budget)
```


T1 output and the T2 NOT RUN result are also prepared as an apply-ready append to `docs/runs/M5.md` in `docs/notes/m5-t2c-step4d-runs-record.patch`; `docs/runs/**` belongs to triage and is outside builder-trusted's allowlist. No role or hook is overridden.

## Final commit check

Foreground `make t0` **PASS**: W 15.6 s, C/f 12.0 / 240 CPU s share, Q 4, f 1.00, exit 0. The stop record changes only STATUS, this note and the prepared triage patch. Repository role-path and whitespace checks pass; the runs patch passes `git apply --check`. The normal commit hook runs T0 again. No review request, task Done, gate rerun or deep claim is made.

```text
tier t0: step                                result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  2.4        -        -
gradle test (excluding deep, gate)           ok (memoized)       0.0        -        -
install the achates command                  ok                  0.5    171.5      0.4
achates fixtures lint                        ok                  1.0    171.0      0.9
achates fixtures build (--affected)          ok                  1.3    170.0      1.1
achates fixtures list                        ok                  1.4    168.5      1.3
golden IR and Lean of the fixtures (--affected) ok                  1.2    167.1      1.1
lake build AchatesExec                       ok                  0.2    174.8      0.0
achates diff --affected --profile smoke      ok                  0.8    165.8      0.7
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at      0.0  took   2.0  cpu   1.8  factor 1.00
total ok wall=15.6 budget=60 limit=180.0 C=12.0 f=1.00 judged=12.0 Q=4/1 S=240.0

```
