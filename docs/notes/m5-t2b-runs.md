# M5-T2b validation record

Builder-trusted, 2026-10-09, branch M5-T2b; base `f744d511`, implementation
`82eeb563`. Triage should copy the T1 record to `docs/runs/M5.md`: that path is
outside builder-trusted's allowlist (`agents/paths.toml`; docs/runs/README.md).
No count, profile, cap, time budget, fixture or comparison changed.

## Acceptance and implementation checks

- `env -C lean lake build AchatesExec AchatesProof conformance`: exit 0,
  66 jobs, 127.421 s wall / 48.999 user + 8.518 system CPU seconds. Includes
  the 116-operation sealed scan, seven kernel probes, 134 compiled edge guards,
  and four range/length theorems. Gate rebuilt Sealed successfully too.
- `./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`: exit 0,
  359.046 s wall. CLI 251 tests, emitter 106, conformance 90, zero errors or
  failures. Shell child CPU excludes the daemon and is not used as test CPU.
- `bin/achates fixtures build --affected --out build/fixtures`: exit 0,
  14.028 s wall; 1664 variants built, zero errors, 1610 compiles retrieved from
  the memo store, zero newly compiled. The first smoke invocation stopped
  before any comparison because this fresh worktree had no fixture outputs;
  an intervening build invocation missing `--out` exited 2 before building.
- `bin/achates diff --method all --affected --profile smoke`: exit 0,
  160.678 s wall / 90.427 user + 13.710 system CPU seconds; 138 selected methods
  in 19 units, 138 pass, 7608 rows, zero mismatches/errors, zero comparison hits.
  The current affected selector chooses this subset; whole-runtime keys still
  invalidate the full gate's comparisons and package-build results.
- Two scratch copies of Sealed with plain Jdk.ScanProbe definitions (`plain`
  and `plain_def`) exit 1 with all six expected sealing diagnostics.
- Keyword scan, staged role-path check and whitespace check pass. No golden
  changes. New JDK conformance operations and independent cases/fixtures remain
  M5-T3 and M5-F1a/F1b/F1c.

## T0

The claim's first cold T0 ended only over budget (65.5/60 s); Gradle and Lake
were cancelled, with no semantic failure reported. After foreground warming and
waiting for lower load, claim T0 passed 17.1/60 s and its hook passed 21.9/60 s
(`7c281fb8`). Implementation T0 passed 35.5/60 s; its hook passed 37.7/60 s.
Both implementation runs pass the same 138 comparisons and 7608 rows with 138
comparison hits. A handoff T0 passes 13.6/60 s with no method affected since the
implementation commit. Final handoff T0 passes 11.6/60 s. Exact implementation tables:

```text
tier t0: step                                result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  3.0        -        -
gradle test (excluding deep, gate)           ok                  2.4     54.6      0.7
install the achates command                  ok                  0.4     50.7      0.4
achates fixtures lint                        ok                  1.0     50.2      0.8
achates fixtures build (--affected)          ok                  5.0     49.1      4.0
achates fixtures list                        ok                  1.5     44.1      1.2
golden IR and Lean of the fixtures (--affected) ok                  1.7     42.5      1.1
lake build AchatesExec                       ok                  0.2     56.8      0.0
achates diff --affected --profile smoke      ok                 15.8     40.7      9.9
total                                        ok                 35.5     60.0

tier t0: step                                result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  2.4        -        -
gradle test (excluding deep, gate)           ok (memoized)       0.0        -        -
install the achates command                  ok                  0.6     54.6      0.4
achates fixtures lint                        ok                  1.1     53.9      0.8
achates fixtures build (--affected)          ok                  6.4     52.8      3.9
achates fixtures list                        ok                  2.0     46.3      1.2
golden IR and Lean of the fixtures (--affected) ok                  1.7     44.2      1.1
lake build AchatesExec                       ok (memoized)       0.0        -        -
achates diff --affected --profile smoke      ok                 19.8     42.5     10.0
total                                        ok                 37.7     60.0

```

## One foreground gate on 82eeb563

`make gate`: exit 2, **failed, 436.5/600 s**; this is not a budget-only failure.
The command was waited for and has not been rerun. Its first failing set is
`review/M3-D2spike`, 111.2 s wall / 39.8 CPU seconds, below its 60 CPU cap.
The Lean acceptance build, full Gradle build, fixture build, coverage, license,
keyword, mutation self-test and promise checks that completed passed.

The set passed its 13 gate shapes, then `tools/Library.lean` failed before
printing its sealed-name list:

```text
tests/fixtures/review/M3-D2spike/tools/Library.lean:201:0: error: maximum recursion depth has been reached
FAIL tools/Library.lean
FAIL fewer than 87 sealed operations listed (0)
```

The empty list causes the downstream field/name/compiled/power checks to fail;
it is not evidence that the operations disappeared. Source inspection also
finds line 139's explicit Java-only holder predicate, which refuses all required
Jdk holders once normalization can complete. Both are a reviewer-step finding.
The required new namespaces, four companions and compiler substitutions follow
naming's approved JDK table. No production rule or fixture was changed to pass
this older set.

Exact table (including all recorded cancellations):

```text
tier gate: step                              result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  3.1        -        -
install the achates command                  ok                  1.4    595.2      0.4
achates fixtures lint                        ok                  3.5    590.7      0.9
achates fixtures build                       ok                 15.8    587.1      3.9
achates fixtures list                        ok                  2.9    571.2      1.2
no forbidden keyword in AchatesExec          ok                  0.0    568.0      0.0
mutation runner self-test                    ok                 11.1    567.8      4.1
make check-promise                           ok                  0.2    556.6      0.0
lake build AchatesExec AchatesProof conformance ok                 23.8    596.7      9.3
review fixtures: M3-D2spike                  FAILED (1)        111.2    289.0     39.8
gradle build                                 ok                185.0    590.8      0.9
review fixtures: M3-T12                      cancelled             -        -        -
build of generated code                      cancelled             -        -        -
determinism check (extract, lean twice, cmp) cancelled             -        -        -
coverage rule (achates coverage)             ok                  8.4    568.2      1.6
licenses of the public fixtures (achates licenses check) ok                 16.2    568.0      4.4
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at    310.8  took   8.0  cpu   2.0  factor 1.02
  at    338.8  took   4.6  cpu   2.0  factor 1.03
  at    363.4  took   5.8  cpu   2.1  factor 1.06
  at    389.3  took   9.2  cpu   2.1  factor 1.06
  at    418.5  took   7.7  cpu   2.0  factor 1.03
total                                        FAILED            436.5    600.0
make: *** [Makefile:21: gate] Error 1
```

Cancelled: M3-T12, build of generated code, determinism. The gate did not report
other review sets, goldens, JDK closure, quick conformance, quick differential,
roles, evidence or near-miss quick as completed; do not read an unreported step
as passed. The full differential/package rerun required by M5-T2b remains pending.

## Stop and continuation

Implementation is committed. M5-T2b stays under Tasks in progress; no Done line
or waiting line changes. `docs/reviews/M5-T2b.md` requests the reviewer step to
bring M3-D2spike's library driver to the JDK model namespaces before round 1.
After the reviewer resolves the driver finding, continue from 82eeb563: run the
changed set, complete the remaining gate checks, run the one required affected
deep tier, record its table, move M5-T2b to Done, and request the normal review.

`AFFECTED=1 make deep` was not started: it begins with the known failing review
set and would repeat that failure. The scale generator is not run (Every task's
rule excludes it from task sessions). No long command remains running.

## Continuation after round-1 approval (2026-10-09)

On `afc0c8de`, with implementation `82eeb563` unchanged and the reviewer step
and round 1 approved. Four CPUs (`cpu.max`: `400000 100000`), priority
(`cpu.weight`: `532`). No production, fixture, golden, promise, profile, input
count, comparison, CPU cap or tier budget changed in this continuation.

The remaining acceptance command was started exactly once as one foreground
command; its same shell was awaited until completion. No detached tier or
separate wait shell was started:

```bash
set -o pipefail
AFFECTED=1 ACHATES_CLI="$PWD/build/m5-t2b-deep/task-cli" make deep 2>&1 | tee build/m5-t2b-deep/deep.log
```

The ignored task CLI delegates every invocation to `bin/achates` except the
exact default scale launch (`diff --method all --profile quick --no-fixtures
--generated 9999 --gen-seed <seed> --gen-chunk 25`). That launch prints `NOT RUN`
and exits 125 before launching Achates, using gen-step's documented
`ACHATES_CLI` override as in `m4-t2a-step5-fifth.md`; the completed activation
record `m4-t2a-step5-eighth.md` documents the same raw exit-125 outcome.

**All executed gate and affected deep checks pass.** The raw tier is not
reported as a passing whole deep tier: its authorized scale exclusion produces
`FAILED (125)` and make exits 2. Tier time is **5,617.2 s**, command wall
**5,617.581 s**. No other red row, cancellation, budget failure or review cap
failure exists. No tier or completed check was repeated.

The whole-check gate portion closes the old reviewer-driver blocker and the
pending full-runtime reruns:

- Lean build passes all 66 jobs, including Sealed and the JDK proofs.
- `review/M3-D2spike` passes (155.2 s, 40.0 CPU s, 39.6 judged);
  `review/M5-T2b` passes (68.2 s, 12.3 CPU s, 11.6 judged).
- Generated-code build: 1,176 packages, 104 recorded passes, 1,072 built without
  warnings; each executable lists its registry and the fixpoint plants pass.
- Quick conformance passes; the fresh 35-root JDK closure equals its listing.
- Quick differential: 11,414 methods in 1,164 units, all pass; 2,346,688 rows,
  zero mismatches, errors, timeouts or not-modeled methods; zero memoized comparisons.
- Goldens: 1,664 IR documents, 1,664 manifests and 8,320 Lean modules equal.
  Evidence: 1,664 results equal, 10,773 methods pass, zero pending/failures.
  Coverage: 725/729, with four permitted M5 requirements listed as pending.
  All roles, promise, keyword, determinism, licenses and remaining reviews pass.

Affected Gradle deep tests pass (1,993.4 s). The table's Gradle CPU column counts
shell children and excludes its daemon; it is not the tests' total CPU. The
completed JUnit reports give:

| Module | Tests | Skipped | Failures | Errors |
|---|---:|---:|---:|---:|
| cli | 7 | 0 | 0 | 0 |
| conformance | 5 | 0 | 0 | 0 |
| coverage | 0 (no deep tests) | 0 | 0 | 0 |
| diff | 0 (no deep tests) | 0 | 0 | 0 |
| emit | 8 | 0 | 0 | 0 |
| own | 3 | 0 | 0 | 0 |

All 72 scale-flow rows build, with no kernel failure or timeout. The emitter's
random-flow timing output is copied unchanged:

```text
seed	mode	methods	wall seconds	CPU seconds	load (1, 5, 15 min)
0xF10	FIXPOINT	52	60.9	24.5	35.19 30.56 26.24
0xF11	FUEL	409	413.4	186.2	27.86 25.90 26.62
0xF11	FIXPOINT	409	261.7	204.6	12.77 20.04 24.09
```

Deep conformance selects 0 of the 91 existing operations; new JDK conformance
operations remain M5-T3. Deep differential: 2,709 methods in 34 units, all pass;
12,251,284 rows, zero mismatches/errors/timeouts/not-modeled methods, zero
memoized comparisons. The initial inventory lacked generated units; the quick
portion creates seed-1 units, which the later deep selector includes.

`AFFECTED_SINCE` was the command's default `main`. Its reference advanced from
`8699805fc68958bfa8dd5295fc65824628c15545` at launch to
`76f18d98b8a4f7fcdd35b8e4e75df1d5e33010cb` at the end (M5-T1-f2 merged during the run).
No main checkout was changed and no merge was made into this branch. The
reported selections are the command's actual selections; the whole-runtime
quick rerun and package-build inventory remain complete.

### Exact affected-deep table

The complete table, probe readings and raw total are copied unchanged:

```text
tier deep: step                              result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.9        -        -
install the achates command                  ok                  0.6     none      0.5
achates fixtures lint                        ok                  1.3     none      1.5
achates fixtures build                       ok                  6.2     none      7.9
achates fixtures list                        ok                  2.6     none      2.7
no forbidden keyword in AchatesExec          ok                  0.0     none      0.0
mutation runner self-test                    ok                  6.4     none      4.5
make check-promise                           ok                  0.1     none      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1     none      0.0
gradle build                                 ok (memoized)       0.0        -        -
golden IR and Lean of the fixtures           ok                  8.3     none     10.2
JDK model closure (35 roots)                 ok                  2.2     none      1.3
make check-roles                             ok                  0.7     none      0.2
review fixtures: M0-T3b                      ok                  7.5     none      3.5     none      3.5         0/0ms
review fixtures: M0-T4                       ok                 18.3     none      9.1     1.05      8.7         0/0ms
review fixtures: M0-T5                       ok                 96.8     none     22.4     1.02     21.9         0/0ms
review fixtures: M0-T6                       ok                 71.5     none     24.1     1.02     23.5         0/0ms
review fixtures: M1-S1                       ok                 69.6     none     29.7     1.00     29.7         0/0ms
review fixtures: M1-S2                       ok (memoized)       0.0        -        -
review fixtures: M1-T1a                      ok (memoized)       0.0        -        -
review fixtures: M1-T1d                      ok (memoized)       0.0        -        -
review fixtures: M1-T2                       ok (memoized)       0.0        -        -
review fixtures: M1-T3                       ok                 33.7     none     12.7     1.12     11.3         0/0ms
review fixtures: M1-T6                       ok                113.5     none     38.5     1.00     38.5         0/0ms
review fixtures: M2-S1                       ok                 21.6     none     18.2     1.12     16.2         0/0ms
review fixtures: M2-T1a                      ok (memoized)       0.0        -        -
review fixtures: M2-T1c                      ok (memoized)       0.0        -        -
review fixtures: M2-T1d                      ok (memoized)       0.0        -        -
review fixtures: M2-T1e                      ok (memoized)       0.0        -        -
review fixtures: M2-T2a                      ok (memoized)       0.0        -        -
review fixtures: M2-T2b                      ok (memoized)       0.0        -        -
review fixtures: M2-T3a                      ok                 78.0     none     17.1     1.06     16.1         0/0ms
review fixtures: M2-T3b                      ok                136.5     none     45.4     1.03     44.0         0/0ms
review fixtures: M2-T6a                      ok                 54.4     none     26.1     1.04     25.1         0/0ms
review fixtures: M3-D2spike                  ok                155.2     none     40.0     1.00     39.6         0/0ms
review fixtures: M3-R2                       ok (memoized)       0.0        -        -
review fixtures: M3-S1                       ok                 31.0     none     20.4     1.03     19.8         0/0ms
review fixtures: M3-T11                      ok                 49.3     none     18.8     1.02     18.4         0/0ms
review fixtures: M3-T12                      ok                101.4     none     29.0     1.00     29.0         0/0ms
review fixtures: M3-T13a                     ok                 80.2     none     24.5     1.00     24.5         0/0ms
review fixtures: M3-T16b                     ok                154.1     none     32.1     1.00     31.8         0/0ms
review fixtures: M3-T18                      ok                  0.3     none      0.1     none      0.1         0/0ms
review fixtures: M3-T1a                      ok (memoized)       0.0        -        -
review fixtures: M3-T1c                      ok                 43.2     none     26.5     1.02     25.8         0/0ms
review fixtures: M3-T3a                      ok (memoized)       0.0        -        -
review fixtures: M3-T3b                      ok                 83.7     none     37.9     1.00     37.9         0/0ms
review fixtures: M3-T3c                      ok                 77.7     none     33.6     1.00     33.6         0/0ms
review fixtures: M3-T4a                      ok                208.9     none     50.1     1.00     50.1         0/0ms
review fixtures: M3-T6                       ok                 45.6     none     24.9     1.04     23.8         0/0ms
review fixtures: M4-F2                       ok (memoized)       0.0        -        -
review fixtures: M4-F4                       ok                 26.2     none     12.1     1.13     10.6         0/0ms
review fixtures: M4                          ok (memoized)       0.0        -        -
review fixtures: M4-T15a                     ok (memoized)       0.0        -        -
review fixtures: M4-T15b                     ok (memoized)       0.0        -        -
review fixtures: M4-T16b                     ok (memoized)       0.0        -        -
review fixtures: M4-T16c                     ok (memoized)       0.0        -        -
review fixtures: M4-T16d                     ok (memoized)       0.0        -        -
review fixtures: M4-T1a                      ok (memoized)       0.0        -        -
review fixtures: M4-T1c                      ok (memoized)       0.0        -        -
review fixtures: M4-T1d                      ok (memoized)       0.0        -        -
review fixtures: M4-T1e                      ok                 18.0     none      9.7     1.05      9.2         0/0ms
review fixtures: M4-T2a                      ok (memoized)       0.0        -        -
review fixtures: M4-T2b                      ok (memoized)       0.0        -        -
review fixtures: M4-T3a                      ok                 58.1     none     25.2     1.00     25.2         0/0ms
review fixtures: M4-T3b                      ok                 17.4     none      9.4     1.13      8.3         0/0ms
review fixtures: M4-T4a                      ok                 70.3     none     36.4     1.02     35.7         0/0ms
review fixtures: M4-T4b                      ok                 85.9     none     39.1     1.02     38.4         0/0ms
review fixtures: M4-T6                       ok (memoized)       0.0        -        -
review fixtures: M4-T8e                      ok (memoized)       0.0        -        -
review fixtures: M5-diffmemo                 ok (memoized)       0.0        -        -
review fixtures: M5-t0warm                   ok                 19.9     none      4.6     1.05      4.3         0/0ms
review fixtures: M5-T2a                      ok                 67.4     none     34.2     1.04     32.8         0/0ms
review fixtures: M5-T2b                      ok                 68.2     none     12.3     1.06     11.6         0/0ms
review fixtures: M5-T2d                      ok (memoized)       0.0        -        -
build of generated code                      ok               2482.3     none   4025.5
conformance --profile quick                  ok                 31.6     none     39.6
determinism check (extract, lean twice, cmp) ok                369.7     none    262.4
near-miss quick (11 programs, all compilers) ok                  2.8     none      2.8
diff --profile quick, fixtures + generated   ok                295.3     none    621.0
evidence --all                               ok                 55.2     none    110.4
coverage rule (achates coverage)             ok                  6.4     none      4.6
licenses of the public fixtures (achates licenses check) ok                  9.3     none      5.4
review fixtures: M1-T4b                      ok                102.5     none     37.1     none     37.1         0/0ms
review fixtures: M3-T2                       ok                 27.1     none     10.4     none     10.4         0/0ms
gradle deepTest (affected since main)        ok               1993.4     none      4.2
conformance --profile deep --affected        ok                  1.2     none      1.3
diff --profile deep --affected               ok                414.2     none    952.4
generator at scale (9999 programs, fresh seed) FAILED (125)        0.0     none      0.0
review fixtures, left-out paths and --deep   skipped (AFFECTED)        -        -        -
mutation analysis                            skipped (M5)          -        -        -
real-world corpora                           skipped (M7)          -        -        -
proof regression (make proofs)               skipped (M8)          -        -        -
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at    253.9  took   3.9  cpu   2.1  factor 1.07
  at    277.8  took   4.2  cpu   2.0  factor 1.03
  at    302.0  took   4.6  cpu   2.1  factor 1.06
  at    326.7  took   6.5  cpu   1.9  factor 1.00
  at    353.2  took   7.6  cpu   2.1  factor 1.04
  at    380.9  took   6.9  cpu   2.0  factor 1.04
  at    407.8  took   4.4  cpu   2.1  factor 1.04
  at    432.3  took   4.5  cpu   2.0  factor 1.00
  at    456.8  took  11.1  cpu   2.2  factor 1.12
  at    488.0  took  10.9  cpu   2.2  factor 1.13
  at    518.8  took  14.5  cpu   2.3  factor 1.14
  at    553.4  took  19.6  cpu   2.1  factor 1.08
  at    593.0  took  12.8  cpu   2.1  factor 1.06
  at    625.8  took   4.1  cpu   2.0  factor 1.03
  at    649.9  took   4.0  cpu   2.1  factor 1.05
  at    673.8  took   3.7  cpu   1.9  factor 1.00
  at    697.6  took   3.8  cpu   2.1  factor 1.08
  at    721.4  took   3.7  cpu   2.1  factor 1.06
  at    745.1  took   4.7  cpu   2.0  factor 1.02
  at    769.9  took   2.9  cpu   1.9  factor 1.00
  at    792.8  took   3.4  cpu   2.1  factor 1.07
  at    816.3  took   3.8  cpu   2.1  factor 1.05
  at    840.0  took   4.1  cpu   2.0  factor 1.04
  at    864.2  took   3.2  cpu   2.0  factor 1.02
  at    887.4  took   3.8  cpu   2.1  factor 1.07
  at    911.2  took   4.0  cpu   2.2  factor 1.11
  at    935.3  took   4.5  cpu   2.1  factor 1.04
  at    959.8  took   4.0  cpu   2.0  factor 1.02
  at    984.2  took  10.7  cpu   2.1  factor 1.07
  at   1015.1  took  12.8  cpu   2.1  factor 1.06
  at   1047.9  took   4.9  cpu   2.2  factor 1.12
  at   1072.9  took   4.8  cpu   2.2  factor 1.13
  at   1097.6  took   4.0  cpu   2.1  factor 1.05
  at   1121.6  took   2.0  cpu   2.0  factor 1.00
  at   1143.5  took   2.2  cpu   2.1  factor 1.04
  at   1165.8  took   2.0  cpu   2.1  factor 1.08
  at   1187.8  took   2.1  cpu   2.1  factor 1.07
  at   1209.9  took   2.5  cpu   2.0  factor 1.03
  at   1232.3  took   2.9  cpu   2.1  factor 1.07
  at   1255.2  took   1.9  cpu   2.0  factor 1.02
  at   1277.1  took   2.3  cpu   2.1  factor 1.05
  at   1299.4  took   3.4  cpu   1.9  factor 1.00
  at   1322.8  took   4.3  cpu   2.1  factor 1.04
  at   1347.1  took   2.9  cpu   2.0  factor 1.04
  at   1370.1  took   2.9  cpu   2.0  factor 1.03
  at   1393.0  took   3.2  cpu   2.1  factor 1.04
  at   1416.2  took   3.5  cpu   2.1  factor 1.06
  at   1439.8  took   3.2  cpu   2.1  factor 1.08
  at   1463.0  took   6.0  cpu   2.1  factor 1.08
  at   1489.1  took   4.2  cpu   2.1  factor 1.04
  at   1513.3  took   3.7  cpu   2.0  factor 1.00
  at   1537.0  took   3.1  cpu   2.1  factor 1.05
  at   1560.1  took   4.0  cpu   2.0  factor 1.00
  at   1584.1  took   4.5  cpu   2.1  factor 1.05
  at   1608.6  took   4.4  cpu   2.1  factor 1.08
  at   1632.9  took   3.0  cpu   2.1  factor 1.07
  at   1656.0  took   3.5  cpu   2.2  factor 1.10
  at   1679.5  took   2.8  cpu   2.0  factor 1.01
  at   1702.3  took   4.2  cpu   2.1  factor 1.07
  at   1726.5  took   2.6  cpu   2.0  factor 1.02
  at   1749.2  took   2.4  cpu   2.1  factor 1.05
  at   1771.6  took   2.9  cpu   2.1  factor 1.05
  at   1794.6  took   2.8  cpu   2.2  factor 1.10
  at   1817.3  took   2.7  cpu   2.1  factor 1.08
  at   1840.1  took   2.9  cpu   2.0  factor 1.02
  at   1863.0  took   2.6  cpu   2.1  factor 1.06
  at   1885.6  took   2.2  cpu   2.1  factor 1.09
  at   1907.7  took   2.9  cpu   2.1  factor 1.06
  at   1930.6  took   1.8  cpu   2.0  factor 1.01
  at   1952.4  took   3.0  cpu   2.3  factor 1.16
  at   1975.4  took   2.5  cpu   2.1  factor 1.06
  at   1997.9  took   3.2  cpu   2.1  factor 1.07
  at   2021.1  took   3.6  cpu   2.2  factor 1.12
  at   2044.7  took   2.6  cpu   1.9  factor 1.00
  at   2067.3  took   4.2  cpu   2.1  factor 1.08
  at   2091.5  took   2.9  cpu   2.1  factor 1.06
  at   2114.3  took   2.9  cpu   2.0  factor 1.00
  at   2137.3  took   3.6  cpu   2.0  factor 1.02
  at   2160.8  took   3.5  cpu   1.9  factor 1.00
  at   2184.3  took   2.6  cpu   2.1  factor 1.04
  at   2207.0  took   3.1  cpu   2.1  factor 1.05
  at   2230.1  took   3.4  cpu   2.2  factor 1.14
  at   2253.5  took   2.7  cpu   1.9  factor 1.00
  at   2276.2  took   3.0  cpu   2.1  factor 1.07
  at   2299.2  took   2.5  cpu   1.9  factor 1.00
  at   2321.6  took   3.8  cpu   2.0  factor 1.03
  at   2345.6  took   3.8  cpu   2.1  factor 1.08
  at   2369.3  took   3.7  cpu   2.0  factor 1.03
  at   2393.1  took   5.3  cpu   2.1  factor 1.05
  at   2418.7  took   4.4  cpu   2.1  factor 1.04
  at   2443.1  took   4.5  cpu   2.1  factor 1.08
  at   2467.8  took  10.4  cpu   2.3  factor 1.17
  at   2498.3  took  15.3  cpu   2.2  factor 1.10
  at   2533.6  took   7.8  cpu   2.2  factor 1.11
  at   2561.5  took   9.4  cpu   2.3  factor 1.15
  at   2591.1  took   4.5  cpu   2.1  factor 1.06
  at   2615.6  took  11.2  cpu   2.1  factor 1.08
  at   2646.9  took   3.7  cpu   2.1  factor 1.06
  at   2670.5  took   2.7  cpu   2.0  factor 1.02
  at   2693.2  took   3.0  cpu   2.1  factor 1.09
  at   2716.2  took   3.7  cpu   2.1  factor 1.06
  at   2739.9  took   3.5  cpu   2.2  factor 1.10
  at   2763.4  took   3.5  cpu   2.1  factor 1.09
  at   2786.9  took   3.9  cpu   2.1  factor 1.06
  at   2810.8  took   2.8  cpu   2.1  factor 1.05
  at   2833.6  took   3.0  cpu   2.1  factor 1.07
  at   2856.6  took   2.8  cpu   2.0  factor 1.00
  at   2879.4  took   2.6  cpu   2.1  factor 1.06
  at   2902.0  took   5.0  cpu   2.2  factor 1.14
  at   2927.0  took   3.6  cpu   2.3  factor 1.14
  at   2950.6  took   2.8  cpu   2.2  factor 1.12
  at   2973.4  took   3.2  cpu   2.2  factor 1.12
  at   2996.6  took   3.4  cpu   2.2  factor 1.10
  at   3020.0  took   2.5  cpu   2.0  factor 1.01
  at   3042.5  took   3.5  cpu   2.2  factor 1.13
  at   3066.0  took   3.1  cpu   2.3  factor 1.15
total                                        FAILED           5617.2     none
make: *** [Makefile:23: deep] Error 1
```

### Unstarted near-miss step, once

The runner's failure latch stops the near-miss step after the intentional
exit-125 exclusion. To leave only the scale generator excluded, the unstarted
step was run exactly once in the foreground, with the runner's unchanged
50-program count, fresh seed and output path:

```bash
bin/achates near-miss --seed "$(date -u +%s)" --count 50 --out build/near-miss-deep
```

Exit 0, **72.691 s** command wall; seed **1791555390**. Raw output:

```text
near-miss: seed 1791555390, 50 programs, all compilers; extract/check only
near-miss javac valid: 915 accepted, 0 intended rejections
near-miss javac mutated: 865 accepted, 50 intended rejections
near-miss ecj valid: 915 accepted, 0 intended rejections
near-miss ecj mutated: 865 accepted, 50 intended rejections
near-miss kotlinc valid: 915 accepted, 0 intended rejections
near-miss kotlinc mutated: 865 accepted, 50 intended rejections
near-miss: seed 1791555390, 50 programs, 150 exact-code rejections, 5340 accepted controls/support methods, 0 memoized compiler variants; 0 failures
```

Every required check is now green. The scale generator is NOT RUN, as required
for task sessions; affected mode's optional review/left-out checks and the
not-yet-active mutation, corpus and proof-regression steps retain their printed
skip rows. No other active check remains unrun. The earlier Lean acceptance and
single `make gate` record above are retained; the deep command's whole-check
portion resolves that gate's blocker and cancelled/unreported checks. There is
no standalone gate or tier retry in this continuation.

M5-T2b moves to Done. All waiting lines remain for M5-T2c's activation. The
approved `docs/reviews/M5-T2b.md` stays byte for byte unchanged (SHA-256
`7e33754f06f6b793520189b36ac84666f56d0fe25064a289d71c1281ae817072`).
Triage should copy this T1/T2 record to `docs/runs/M5.md`, outside
builder-trusted's allowlist. The operator's merge gate must be green.

### Completion T0

Foreground `make t0`: exit 0, **16.2/60 s**, command wall **16.877 s**.
All steps pass; this continuation changes only STATUS and these notes, so the
HEAD-based affected smoke has no newly changed method. The normal role and
T0 commit hooks remain enabled. Exact output:

```text
tier t0: step                                result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  3.1        -        -
gradle test (excluding deep, gate)           ok                  2.2     54.5      0.7
install the achates command                  ok                  0.5     51.3      0.4
achates fixtures lint                        ok                  1.0     50.7      0.8
achates fixtures build (--affected)          ok                  1.1     49.6      1.0
achates fixtures list                        ok                  1.4     48.5      1.1
golden IR and Lean of the fixtures (--affected) ok                  1.4     47.0      1.0
lake build AchatesExec                       ok                  0.1     56.7      0.0
achates diff --affected --profile smoke      ok                  1.0     45.3      0.7
total                                        ok                 16.2     60.0
```
