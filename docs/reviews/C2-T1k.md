status: approved (round 1)

# C2-T1k — manifest ids of skipped rows

The validation check now applies its id character guard immediately after it
skips a `REJECTED` row, before it admits any other status. The reader tests
cover accepted-id refusal, a skipped rejected id across all control ranges,
duplicate rejected-id refusal with `?` rendering, and unknown-status refusal.

Range: `main...C2-T1k`. Gate head: `dd9e93988`; base/main: `bd267e1d5`.
The session began with a clean tree; `git rev-list --left-right --count
HEAD...main` returned `8 0`, so no merge or merge-dependent acceptance rerun
was needed.

Paths in the review:

- `lean/AchatesProof/TvCheck/Input.lean`
- `lean/AchatesProof/TvCheck/InputTests.lean`
- `docs/naming.md`
- `frontend/lift/src/test/java/achates/lift/LibraryExceptionsTest.java`
- `frontend/lift/src/test/java/achates/lift/RefusedCallAnalysisTest.java`
- `docs/notes/c2-t1k.md`, `STATUS.md`, `docs/reviews/C2-T1k.md`

Implements `docs/naming.md`, "Kernel replay in the validation check
(M12-T9)", specifically the manifest-id paragraph, and decision "C2-T1i",
items 1 and 2 (`docs/decisions.md`). The naming sentence is the decision's
item 2(c) verbatim, with line wrapping. The acceptance and impact evidence
below is from the completed sessions recorded in `docs/notes/c2-t1k.md`;
the trusted implementation is `128ca2863` throughout those runs.

## Acceptance

| Command | Exit | Summary lines |
|---|---:|---|
| `bash scripts/tv-check.sh --self-test` | 0 | `tv-check replay self-test: ok (17 package variants, N-level plants and suite sets)`; `tv-check self-test: ok (22 plants and 22 honest forms)` |
| `bin/achates fixtures build --out build/fixtures` | 0 | `2280 built, 0 deferred part(s), 0 waiting part(s), 0 skipped compiler(s), 0 error(s), milestone M12` |
| `bash scripts/tv-build.sh --fixtures '*/spec/UnsupNelDetail*'` | 0 | `tv-build summary`: `packages / accepted methods / theorems built / failures / memoized` = `4 / 0 / 0 / 0 / 0`; no later-phase refusal (369.66 s wall). |
| `bin/achates mutate --targets tvcheck --check-patches --with-waiting` | 0 | 19 distinct catalog ids, each exactly `applies, builds` (2458.55 s wall). |
| `bash scripts/lake.sh build conformance` | 0 | `Build completed successfully (64 jobs).` |

Logs: `build/C2-T1k/{self-test,fixtures-build,four-packages,patches,conformance}.log`.
The patch-id census agrees with the 19 ids printed by
`python3 tests/fixtures/review/M3-T18/tools/checkpatches.py --lean-patch-ids .`.

## Impact sets

The required search was repeated on gate head `dd9e93988`:

```sh
grep -lE 'tv-check|tv-build|TvCheck' tests/fixtures/review/*/run.sh tests/fixtures/review/*/tools/*
```

It finds the same ten sets (22 matching files). Its exit 2 is from directory
operands supplied by the literal tools glob; the matching-file list is
complete. Evidence: `build/C2-T1k/gate-2-impact-{paths.txt,grep.err}`.
Each command is `bash tests/fixtures/review/<set>/<form>`:

| Set | Form | Exit | Result line |
|---|---|---:|---|
| C2-T2c | `run.sh .` | 0 | `C2-T2c review set: all ok` |
| C2-T2c | `run.sh --deep .` | 0 | `C2-T2c review set: all ok` |
| M12-T6a | `run.sh .` | 0 | `M12-T6a review: ok (8 plants)` |
| M12-T7b | `run.sh .` | 0 | `M12-T7b review: ok` |
| M12-T7b | `run.sh --deep .` | 0 | `M12-T7b review: ok` |
| M12-T7c | `run.sh .` | 0 | `M12-T7c review: ok` |
| M12-T7c | `run.sh --deep .` | 0 | `M12-T7c review: ok` |
| M12-T7d | `run.sh .` | 0 | `M12-T7d review: ok` |
| M12-T7d | `run.sh --deep .` | 0 | `M12-T7d review: ok` |
| M12-T7e | `run.sh .` | 0 | `M12-T7e review: ok` |
| M12-T7e | `run.sh --deep .` | 0 | `M12-T7e review: ok` |
| M12-T7g | `run.sh .` | 0 | `M12-T7g review: ok` |
| M12-T7g | `run.sh --deep .` | 0 | `M12-T7g review: ok` |
| M12-T7h | `run.sh .` | 0 | `M12-T7h review: all checks passed` |
| M12-T7h | `run.sh --deep .` | 0 | `M12-T7h review: all checks passed` |
| M12-T9 | `run.sh .` | 0 | `M12-T9 review: all checks passed` |
| M12-T9 | `run.sh --deep .` | 0 | `M12-T9 review: all checks passed` |
| M3-T18 | `run.sh .` | 0 | `M3-T18 review set: all ok` |
| M3-T18 | `run.sh --deep .` | 0 | `M3-T18 review set: all ok` |

`M12-T6a` has no deep form. All 19 commands finished with exit 0.
Logs: `build/C2-T1k/impact/<set>-<mode>.log`, except the completed M3-T18
deep run is `impact/m3-t18-deep.log`; the earlier incomplete uppercase log
does not count. Per-command wall/user/system timings are in
`docs/notes/c2-t1k.md`'s impact table.

Additional result lines:

```text
tvpatches: 19 lean-patch entries, 19 files in mutation/patches/tvcheck, 19 patches as pinned; 0 failure(s)
checkpatches: 116 of 116 entries printed, 6 fail the check (5 not applicable, 1 other); 19 of 19 lean-patch entries printed, 0 not `applies, builds`; exit 1, 1 snapshot line(s) on standard error; 0 failure(s)
dumps: 0 failure(s)
M3-T18 review set: all ok
```

The M3-T18 runner's exit 1 is judged against its pinned Java-patch results;
the review set exits 0. C2-T2c deep ran every one of the 19 patches through
all 28 witnesses, with every verdict as pinned. M12-T7c deep includes the
honest proof-suite copy (nine models, 54 validated). M12-T9 deep reports
zero differences across 342 files and 59,074 constants.

## C2-T1f follow-up folded into this review

Commit `dd9e93988` adds exactly these two lines, each under the class's
existing `@Tag("fast")`:

```diff
frontend/lift/src/test/java/achates/lift/LibraryExceptionsTest.java
+@Tag("solo")
frontend/lift/src/test/java/achates/lift/RefusedCallAnalysisTest.java
+@Tag("solo")
```

It closes and removes the C2-T1f entry under STATUS.md's "Blockers": the
trusted builder was to tag LibraryExceptionsTest (30 s child image-query
wait) and RefusedCallAnalysisTest (8 s child-JVM wait, `@Timeout(10)`),
letting the gate's existing source-based split run them alone. The full
removed entry is in `git show dd9e93988 -- STATUS.md`; the rationale is
`docs/notes/c2-t1f.md`, "For the trusted builder".

The first gate on `c6f4a15cc` stopped at RefusedCallAnalysisTest, before
these tags: `:frontend:lift:test`, `869 tests completed, 1 failed`,
`[1] stack`, 8.049 s, `the refused caller did not finish ==> expected:
<true> but was: <false>` at line 339. Its command was
`setsid -w make gate </dev/null >build/gate-1.log 2>&1; echo rc=$?`
(exit 2); it cancelled proofs, review/M12-T7c and generated-code build. It was a real failure, recorded
in `docs/notes/c2-t1k.md`, "Gate session — 2026-11-19 (blocked before review)";
the operator then folded C2-T1f's repair into this task.

Follow-up acceptance:

```sh
./gradlew :frontend:lift:test --tests achates.lift.LibraryExceptionsTest --tests achates.lift.RefusedCallAnalysisTest
make t0
```

Both exit 0. Targeted summary: `BUILD SUCCESSFUL in 48s`, 23 tests
(5 LibraryExceptionsTest, 18 RefusedCallAnalysisTest), zero failures,
errors or skips. T0: `total ok wall=95.7 budget=60 limit=180.0 C=78.2
f=1.00 judged=78.2 Q=4/1 S=240.0 (wall over the budget)`.
Logs: `build/C2-T1k/solo-targeted.log`, `build/C2-T1k/solo-t0.log`.

## Gate after the follow-up

Foreground command, without a terminal:

```sh
setsid -w make gate </dev/null >build/gate-2.log 2>&1; echo rc=$?
```

Returned **2** at the **1,800 s wall-clock limit**. This gate **counts under
CLAUDE.md's busy-host rule**: every completed step is ok; no test failed and
no review set exceeded its cap. The limit ended `build of generated code`
while its package builders were still progressing on the busy host. It is
not an over-budget-only completion, and it is not rerun.

The table has 215 rows: 212 ok
(89 memoized), one `OVER LIMIT`, and two
`not started`. `diff --profile quick, fixtures + generated` and
`evidence --all` did not start. The post-pool child-JVM solo step was not
reached and has no row in this table. The earlier targeted validation of
both newly tagged classes remains the recorded test of the folded change.
The merge gate must finish its steps under CLAUDE.md's separate merge rule.

Progress evidence: at 2026-11-19 08:23:06 UTC, generated-code's persistent
`xargs` worker had three new package builders and three Lake/Lean children
(PIDs 535158/535465, 535366/535434, 535448/535469). These had just started
while earlier package workers had completed. `scripts/build-generated.sh`
219–246 captures the whole parallel `xargs` result before printing its
summary; its empty step output was therefore not evidence of a stall.
Other review sets also completed and changed throughout the last minutes.
Observations: `build/C2-T1k/gate-2-progress.tsv` and
`build/C2-T1k/gate-2-generated-processes.txt`. Observed 1-minute host loads
included 16.22 during the run and 14.10 at the limit; the operator's untimed
run used other host cores.

Result lines:

```text
gradle build                                 ok                763.4   1794.4      4.0
proofs                                       ok               1211.7   1568.7    712.7
check-proof-statements: ok (12 statements, 12 witnesses, 4 templates in the doc; 54 ACCEPTED manifest entries audited, 54 Sem.tv theorems)
proofs: ok
total FAILED, wall-clock limit wall=1800.4 limit=1800 C=6725.3 f=1.06 judged=6338.6 Q=4/1 S=2400.0 tier=gate host-load=14.10
```

Full gate table (Q=4/1, S=2400 CPU s):

```text
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
lake preflight (scripts/lake.sh --check)     ok                  0.0   1799.0      0.0
lake callers (scripts/lake.sh --census)      ok                  0.8   1799.0      1.2
content hash of the checkout                 ok                  1.0        -        -
install the achates command                  ok                  1.6   1796.5      1.7
achates fixtures lint                        ok                  0.4   1794.4      0.6
achates fixtures build                       ok                  1.9   1793.9      2.8
achates fixtures list                        ok                  0.5   1791.9      0.8
no forbidden keyword in AchatesExec, AchatesProof, ProofRegression ok                  0.7   1791.3      0.6
semantics sentence citations                 ok                  0.2   1790.5      0.1
deep verdict judge self-test                 ok                  1.4   1790.2      1.2
make check-promise                           ok                  0.0   1788.8      0.0
lake build AchatesExec AchatesProof conformance ok                  0.2   1797.1      0.2
mutation runner self-test                    ok                 53.1   1790.3     59.2
gradle build                                 ok                763.4   1794.4      4.0
coverage rule (achates coverage)             ok                  1.0   1791.3      1.0
licenses of the public fixtures (achates licenses check) ok                  4.9   1791.3      2.4
build of generated code                      OVER LIMIT       1568.8   1568.8     34.6
keys: the proof's reading of the reports     ok (memoized)       0.0        -        -
golden IR and Lean of the fixtures           ok                  4.3     51.4      3.0
JDK/Kotlin model closure (49 roots)          ok                  4.7     37.5      2.4
make check-roles                             ok                  0.4    157.3      0.1
proofs                                       ok               1211.7   1568.7    712.7
review fixtures: M8-T7-r9                    ok                 82.0   1171.1     48.6     1.22     39.8             -
review fixtures: M8-T7-r8                    ok                  0.1     26.5      0.0     none      0.0             -
review fixtures: M8-T7-r7                    ok                  0.1     26.3      0.1     none      0.1             -
review fixtures: M8-T7-r6                    ok (memoized)       0.0        -        -
review fixtures: M8-T7-r5                    ok                107.8   1568.7     50.7     1.20     42.1             -
review fixtures: M8-T7-r12                   ok                  7.5     34.1      2.8     none      2.8             -
review fixtures: M8-T7-r11                   ok (memoized)       0.0        -        -
review fixtures: M8-T7-r10                   ok                  2.4     27.3      1.8     none      1.8             -
review fixtures: M8-T5u                      ok                 13.7    156.8      7.0     1.31      5.4             -
review fixtures: M8-T5t                      ok (memoized)       0.0        -        -
review fixtures: M8-T5q                      ok                  7.5     49.1      4.0     none      4.0             -
review fixtures: M8-T5n                      ok (memoized)       0.0        -        -
review fixtures: M8-T5l                      ok                  4.5     38.9      2.4     1.25      1.9             -
review fixtures: M8-T5j                      ok                 10.0     78.7      5.4     none      5.4             -
review fixtures: M8-T5i                      ok                  7.4     56.9      3.8     none      3.8             -
review fixtures: M8-T5e                      ok                 17.3    134.6      8.9     1.35      6.5             -
review fixtures: M8-T3c                      ok                 27.7    133.4     15.9     1.31     12.1             -
review fixtures: M8-T3b                      ok                 18.1     75.3     10.3     1.25      8.2             -
review fixtures: M8-T3a                      ok                 27.2    121.2     14.5     1.31     11.0             -
review fixtures: M8-T1b                      ok                 24.9    105.5     12.9     1.31      9.8             -
review fixtures: M8-F1                       ok (memoized)       0.0        -        -
review fixtures: M7-T8                       ok (memoized)       0.0        -        -
review fixtures: M7-T1b                      ok (memoized)       0.0        -        -
review fixtures: M6-T6                       ok (memoized)       0.0        -        -
review fixtures: M6-T6-act                   ok (memoized)       0.0        -        -
review fixtures: M6-T5                       ok (memoized)       0.0        -        -
review fixtures: M6-T4e                      ok                 76.4    333.8     44.5     1.17     37.7             -
review fixtures: M6-T4c                      ok                 48.0    256.9     31.0     1.24     24.9             -
review fixtures: M6-T4b                      ok                 58.0    681.2     42.5     1.20     35.2             -
review fixtures: M6-T4b-f1                   ok                 32.0    279.4     25.2     1.17     21.4             -
review fixtures: M6-T4a                      ok                 27.1    208.6     16.1     1.37     11.7             -
review fixtures: M6-T3b                      ok (memoized)       0.0        -        -
review fixtures: M6-T3a                      ok                 27.6    233.3     17.2     1.24     13.8             -
review fixtures: M6-T2h                      ok (memoized)       0.0        -        -
review fixtures: M6-T2g                      ok (memoized)       0.0        -        -
review fixtures: M6-T2f                      ok                 48.5    670.2     30.3     1.20     25.1             -
review fixtures: M6-T2d                      ok (memoized)       0.0        -        -
review fixtures: M6-T2d-f1                   ok (memoized)       0.0        -        -
review fixtures: M6-T2c                      ok                 31.6    352.7     22.7     1.29     17.6             -
review fixtures: M6-T2b                      ok                 26.3    147.8     14.1     1.35     10.4             -
review fixtures: M6-T2a                      ok (memoized)       0.0        -        -
review fixtures: M6-T1e                      ok                 19.7    117.1     13.4     1.31     10.2             -
review fixtures: M6-T1d                      ok                 44.9    621.4     27.3     1.12     24.3             -
review fixtures: M6-T1c                      ok (memoized)       0.0        -        -
review fixtures: M6-T1b                      ok (memoized)       0.0        -        -
review fixtures: M6-T1a                      ok (memoized)       0.0        -        -
review fixtures: M6-S1-f3                    ok (memoized)       0.0        -        -
review fixtures: M6-r12-f1                   ok (memoized)       0.0        -        -
review fixtures: M6-P1-f1                    ok (memoized)       0.0        -        -
review fixtures: M6-P1-f1-p7                 ok (memoized)       0.0        -        -
review fixtures: M6-P1-f1-mw                 ok (memoized)       0.0        -        -
review fixtures: M6-G7                       ok (memoized)       0.0        -        -
review fixtures: M6-G5                       ok (memoized)       0.0        -        -
review fixtures: M6-G4                       ok (memoized)       0.0        -        -
review fixtures: M6-G4-r                     ok (memoized)       0.0        -        -
review fixtures: M6-G3                       ok (memoized)       0.0        -        -
review fixtures: M6-flake-f1                 ok (memoized)       0.0        -        -
review fixtures: M6-flake7                   ok (memoized)       0.0        -        -
review fixtures: M6-flake5                   ok (memoized)       0.0        -        -
review fixtures: M6-flake3-f1                ok (memoized)       0.0        -        -
review fixtures: M6-F7                       ok (memoized)       0.0        -        -
review fixtures: M6-F6                       ok (memoized)       0.0        -        -
review fixtures: M6-F6b                      ok (memoized)       0.0        -        -
review fixtures: M6-F5                       ok (memoized)       0.0        -        -
review fixtures: M6-F4                       ok (memoized)       0.0        -        -
review fixtures: M6-F2                       ok (memoized)       0.0        -        -
review fixtures: M6-F1                       ok (memoized)       0.0        -        -
review fixtures: M6-F1b                      ok (memoized)       0.0        -        -
review fixtures: M5-T8-f1                    ok (memoized)       0.0        -        -
review fixtures: M5-T7b                      ok                  0.1     26.0      0.0     none      0.0             -
review fixtures: M5-T2-f1                    ok (memoized)       0.0        -        -
review fixtures: M5-T2d                      ok                  0.2     25.9      0.1
review fixtures: M5-T2c                      ok                 61.9    603.8     37.0     1.12     32.9             -
review fixtures: M5-T2b                      ok                 15.2    175.8      7.3     1.27      5.7             -
review fixtures: M5-T2a                      ok                 36.3    370.7     25.7     1.29     19.9             -
review fixtures: M5-T1-f2                    ok (memoized)       0.0        -        -
review fixtures: M5-T1-f1                    ok (memoized)       0.0        -        -
review fixtures: M5-T1d                      ok (memoized)       0.0        -        -
review fixtures: M5-T1d-d3                   ok (memoized)       0.0        -        -
review fixtures: M5-T1c                      ok                 29.3    205.4     17.3     1.37     12.6             -
review fixtures: M5-T1b                      ok (memoized)       0.0        -        -
review fixtures: M5-T1a                      ok                 18.3     97.2      9.9     1.33      7.4             -
review fixtures: M5-T10b-port                ok (memoized)       0.0        -        -
review fixtures: M5-T10a                     ok (memoized)       0.0        -        -
review fixtures: M5-F4                       ok (memoized)       0.0        -        -
review fixtures: M5-F3b                      ok (memoized)       0.0        -        -
review fixtures: M5-F3b-f3                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b-f2                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b-f1                   ok (memoized)       0.0        -        -
review fixtures: M5-F3a                      ok (memoized)       0.0        -        -
review fixtures: M5-diffmemo                 ok (memoized)       0.0        -        -
review fixtures: M5-deeprow-f1               ok (memoized)       0.0        -        -
review fixtures: M4-T8e                      ok                  0.4     25.5      0.1
review fixtures: M4-T6                       ok                  0.4     25.4      0.2
review fixtures: M4-T4b                      ok                 51.7    575.9     31.5     1.20     26.1             -
review fixtures: M4-T4a                      ok                 39.3    319.8     29.0     1.27     22.8             -
review fixtures: M4-T3b                      ok (memoized)       0.0        -        -
review fixtures: M4-T3a                      ok (memoized)       0.0        -        -
review fixtures: M4-T2b                      ok                  0.2     24.8      0.1
review fixtures: M4-T2a                      ok (memoized)       0.0        -        -
review fixtures: M4-T1e                      ok                  9.1     46.9      5.3     1.25      4.2             -
review fixtures: M4-T1d                      ok                  0.2     24.8      0.1
review fixtures: M4-T1c                      ok                  0.2     24.7      0.1
review fixtures: M4-T1a                      ok                  0.3     24.4      0.1
review fixtures: M4-T16d                     ok (memoized)       0.0        -        -
review fixtures: M4-T16c                     ok (memoized)       0.0        -        -
review fixtures: M4-T16b                     ok                  0.4     24.3      0.1
review fixtures: M4-T15b                     ok                  0.3     24.2      0.1
review fixtures: M4-T15a                     ok                  0.2     23.8      0.1
review fixtures: M4                          ok                  0.3     23.8      0.2
review fixtures: M4-F4                       ok (memoized)       0.0        -        -
review fixtures: M4-F2                       ok                  0.4     23.7      0.2
review fixtures: M3-T6                       ok (memoized)       0.0        -        -
review fixtures: M3-T4a                      ok                 72.4   1243.8     35.4     1.15     30.8             -
review fixtures: M3-T3c                      ok                  5.2     32.7      1.9
review fixtures: M3-T18                      ok (memoized)       0.0        -        -
review fixtures: M3-T16b                     ok                 26.2    795.1     15.2     1.23     12.3             -
review fixtures: M3-T13a                     ok                 67.8    907.8     35.1     1.20     29.1             -
review fixtures: M3-T11                      ok                 26.6    174.6     13.2     1.27     10.3             -
review fixtures: M3-S1                       ok                 19.2     72.7     14.6     1.25     11.6             -
review fixtures: M3-D2spike                  ok                 45.9    418.4     31.3     1.11     28.1             -
review fixtures: M2-T6a                      ok (memoized)       0.0        -        -
review fixtures: M2-T3b                      ok                 59.3   1309.0     27.0     1.06     25.4             -
review fixtures: M2-T3a                      ok                 21.7    768.6     12.2     1.29      9.4             -
review fixtures: M2-T1e                      ok                  0.3   1249.4      0.1
review fixtures: M2-T1d                      ok                  0.2   1244.3      0.1
review fixtures: M2-S1                       ok (memoized)       0.0        -        -
review fixtures: M1-T3                       ok                 13.9    622.1      7.6     1.30      5.9             -
review fixtures: M1-T1d                      ok (memoized)       0.0        -        -
review fixtures: M1-T1a                      ok (memoized)       0.0        -        -
review fixtures: M1-S2                       ok (memoized)       0.0        -        -
review fixtures: M1-S1                       ok (memoized)       0.0        -        -
review fixtures: M12-T9                      ok (memoized)       0.0        -        -
review fixtures: M12-T7m                     ok                 72.3   1460.6     26.7     1.12     23.7             -
review fixtures: M12-T7l                     ok                 54.5   1050.6     39.8     1.16     34.2             -
review fixtures: M12-T7k                     ok                 64.9    746.5     36.8     1.30     28.2             -
review fixtures: M12-T7j                     ok                 35.3    210.0     18.5     1.37     13.5             -
review fixtures: M12-T7i                     ok                 55.8    485.2     30.3     1.27     23.7             -
review fixtures: M12-T7h                     ok                 20.9     93.8     11.6     1.33      8.7             -
review fixtures: M12-T7g                     ok                 47.4    418.3     25.3     1.11     22.8             -
review fixtures: M12-T7f                     ok                 28.4    298.6     21.4     1.27     16.8             -
review fixtures: M12-T7e                     ok                 31.2    541.7     18.5     1.32     13.9             -
review fixtures: M12-T7d                     ok                 36.2    269.8     21.1     1.17     17.9             -
review fixtures: M12-T7c                     ok                 78.1   1387.6     38.5     1.09     35.2             -
review fixtures: M12-T7b                     ok                 14.2     53.2      8.5     1.25      6.8             -
review fixtures: M12-T7a                     ok                 25.6    160.4     16.7     1.31     12.7             -
review fixtures: M12-T6a                     ok                 76.0    821.0     39.5     1.23     32.0             -
review fixtures: M12-T5d                     ok                 47.5    466.2     25.8     1.27     20.2             -
review fixtures: M12-T5c                     ok                 32.4    334.0     22.1     1.33     16.6             -
review fixtures: M12-T5b                     ok                 36.9    247.3     18.7     1.24     15.0             -
review fixtures: M12-T5a                     ok                 32.4    366.8     23.9     1.29     18.5             -
review fixtures: M12-T4                      ok                 60.0    744.6     39.0     1.30     29.9             -
review fixtures: M12-T4c                     ok                 43.8    510.2     31.9     1.28     24.9             -
review fixtures: M12-T3                      ok                 16.7     68.3     10.3     1.25      8.2             -
review fixtures: M12-T2b                     ok (memoized)       0.0        -        -
review fixtures: M12-T10b                    ok (memoized)       0.0        -        -
review fixtures: M12-S7                      ok                 38.3    523.9     22.3     1.28     17.4             -
review fixtures: M12-S4                      ok                  5.8     32.6      2.6     none      2.6             -
review fixtures: M12-S3a                     ok (memoized)       0.0        -        -
review fixtures: M12-F1                      ok (memoized)       0.0        -        -
review fixtures: M0-T6                       ok                 33.6   1084.7     13.3     1.28     10.4             -
review fixtures: M0-T5                       ok                 17.3    838.6     10.2     none     10.2             -
review fixtures: M0-T4                       ok                  9.1    142.7      5.7     none      5.7             -
review fixtures: M0-T3b                      ok                  4.8     80.4      2.7     none      2.7             -
review fixtures: C2-T2c                      ok                  0.1     23.4      0.0     none      0.0             -
review fixtures: C1-S5-f1                    ok (memoized)       0.0        -        -
review fixtures: C1-S4                       ok (memoized)       0.0        -        -
review fixtures: C1-S4-f1                    ok (memoized)       0.0        -        -
review fixtures: C1-S2-f2                    ok (memoized)       0.0        -        -
review fixtures: C1-N1                       ok (memoized)       0.0        -        -
review fixtures: C1-codecache-f1             ok (memoized)       0.0        -        -
conformance --profile quick                  ok                  4.4   1248.9      3.8
determinism check (extract, lean twice, cmp) ok                 44.5    839.9     23.5
near-miss quick (11 programs, all compilers) ok                  1.4     23.3      1.0
review fixtures: M6-S1-f4                    ok                 85.8    924.6     35.7     1.20     29.6             -
review fixtures: M6-flake8                   ok (memoized)       0.0        -        -
review fixtures: M6-flake6                   ok (memoized)       0.0        -        -
review fixtures: M5-t0warm                   ok                  8.2     41.3      1.6     1.25      1.3             -
review fixtures: M3-T3b                      ok (memoized)       0.0        -        -
review fixtures: M3-T3a                      ok                  0.2     22.9      0.1
review fixtures: M3-T1c                      ok (memoized)       0.0        -        -
review fixtures: M3-T1a                      ok                  0.3     22.8      0.1
review fixtures: M3-T12                      ok                 67.6    975.7     16.2     1.18     13.7             -
review fixtures: M3-R2                       ok (memoized)       0.0        -        -
review fixtures: M2-T2b                      ok                 51.7   1027.6     25.5     1.25     20.3             -
review fixtures: M2-T2a                      ok                 27.9    952.8     13.2     1.18     11.2             -
review fixtures: M2-T1c                      ok                 10.4    429.2      8.2     none      8.2             -
review fixtures: M2-T1a                      ok                  0.5    995.8      0.1
review fixtures: M1-T6                       ok                 41.7    994.8     28.4     1.25     22.6             -
review fixtures: M1-T2                       ok                 10.0    684.2     11.4     none     11.4             -
review fixtures: M12-T2d                     ok                 23.6    181.1     19.4     1.27     15.2             -
diff --profile quick, fixtures + generated   not started           -        -        -
evidence --all                               not started           -        -        -
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
total FAILED, wall-clock limit wall=1800.4 limit=1800 C=6725.3 f=1.06 judged=6338.6 Q=4/1 S=2400.0 tier=gate host-load=14.10
```

Raw log: `build/gate-2.log`, 330,972 bytes, SHA-256
`f7f4d09b92d5fce025714fbd0ef7e050f460fcb825cf18e0c523baa1ed2d56ea`. The raw log remains
under `build/`. All tier processes ended before this session continued.
`HEAD...main` is still `8 0` after the gate; no merge is needed.

Pre-commit `make t0`: **exit 0**, all steps ok
(`build/C2-T1k/review-t0.log`):

```text
total ok wall=6.7 budget=60 limit=180.0 C=8.7 f=1.23 judged=7.1 Q=4/1 S=240.0
```

Commit through the normal hook as `C2: tvcheck: request the review`.

## Review, round 1 (reviewer, 2026-11-19): approved

Head `03fb4c5a3`, range `main...C2-T1k` (merge base `bd267e1d5`), lane S1 (cores 12 to 15, this container 16 GB).
Read: decision "C2-T1i" items 1 and 2 with their reasons (`docs/decisions.md`), `plan/C2-tasks.md` "## C2-T1k",
`docs/naming.md` "Kernel replay in the validation check (M12-T9)", `docs/promise/soundness.md` 6.1's row of the validation
check, `docs/promise/proof-templates.md` section 5 (the generated theorem), `docs/ir-spec.md` 2.2 (what a method's name may
hold), the whole of `Input.lean`, `Json.lean` and `Main.lean`, the parts of `Check.lean` and `Stages.lean` that take the
reader's methods, `InputTests.lean`'s reader block, and the diff of every path the request lists.

**The property.** The validation check reads a manifest as the spec says, and accepts a theorem only for a method it reads.
A row it reads (`ACCEPTED`, or any status that is neither `ACCEPTED` nor `REJECTED`) with a character of U+0000 to U+001F,
U+007F to U+009F, U+2028 or U+2029 in its id still refuses at `input.schema`; a row whose status is exactly `REJECTED` is
skipped whatever its id and yields no method; the duplicate test, the forms of the refusal lines and every other test of the
reader are unchanged.

**Verdict: approved, no finding.** The diff is what the decision's item 2 states, and nothing more: in `Input.lean` one line
moves (the character test, from before the duplicate test to directly after the `REJECTED` skip, before `manifest.status`);
`InputTests.lean` gives the old case its `"status": "ACCEPTED"` and adds the three cases of item 2 (b) in the same block;
`docs/naming.md` holds item 2 (c)'s sentence word for word (checked by program: `main`'s section with the old sentence
replaced by the decision's text is the branch's section, whitespace apart); the two test classes each gain one
`@Tag("solo")` line. No path of `docs/promise/`, no golden, no fixture and no `assumes` word is touched. Every fixture I filed
passes on the branch.

### Fixtures filed: `tests/fixtures/review/C2-T1k/` (its `README.md` has the tables)

- **Part 1, the reader, 218 cases** (`tools/cases.py`, `tools/ReadProbe.lean`, `expected/reader.tsv`). The probe calls the
  check's own `readJson` and `readMethods` on generated manifests; each line is judged against the line the spec gives,
  computed from the decision's order of tests and never read from the check. The cases: one character at each edge of the
  three ranges and just outside them (U+0000, 0009, 000A, 000D, 001F against 0020; 007E against 007F, 0080, 0085, 009F
  against 00A0; 2027 against 2028, 2029 against 202A; FFFD; U+1D465) in an `ACCEPTED`, a `REJECTED`, an unknown-status and
  a status-less row and in a `REJECTED` row beside a clean accepted one; the character first, last and beyond `shown`'s cut
  at 300; a `REJECTED` and another row sharing an id or differing only by such a character (or by it against a literal
  `?`), in every order of the three kinds of status; which row a refusal names after a skipped row; 18 statuses spelled near
  `REJECTED` or `ACCEPTED` (case, a space before or after, a line break, U+0000, U+0085, a zero-width space, a byte order
  mark, a Cyrillic and a full-width letter, a prefix, a longer word, the empty string), a status that is no string, `status`
  or `id` twice in a row, a row with no status, a `REJECTED` row with no id or an id that is no string; one id in two JSON
  spellings. Result: `reader: 218 cases (64 read, 154 refused), 0 differ`.
- **20 planted readers** (`cases.py`, `PLANTS`): the reader's text with one change, compiled as a module of its own and
  put under the same probe; each is shown by the cases named for it. Among them `old-order` (`main`'s reader: 47 cases
  differ), `no-guard` (74), `guard-after-status`, `skip-before-duplicate`, `rejected-id-not-kept`,
  `duplicate-by-shown-id`, four ways of skipping a status that is not exactly `REJECTED`, the test over a part of the id,
  and each edge of the three ranges moved by one. So the cases are not vacuous at any edge the property names.
- **The check's own self-test against the plants** (`--deep`): its reader block passes on the unplanted copy and fails on
  each of the five plants that item 2 (b)'s cases are about (`old-order`, `no-guard`, `guard-after-status`,
  `skip-before-duplicate`, `rejected-id-not-kept`). The builder's cases have teeth where the decision asked for them.
- **Part 2, end to end, 23 cases** (`tools/packages.py`, `inputs/mixed.ir.json`): the honest package that
  `achates check` and `achates lean` write for a document with one accepted method and one rejected method whose name holds
  U+0085 (the four fixtures' shape with an accepted method beside it; `main`'s check refused it at `input.schema`), under
  the check's own command line. It validates (`ok⇥rv.Plant#value(I)I`, `1 accepted, 1 validated, 0 uncovered`), and so do
  the tool's packages with U+0080, U+009F, U+2028 or U+2029 in the rejected method's name. With the accepted row marked
  `REJECTED` and the theorem still in the package: refused, `theorem.extra`. With ten more `REJECTED` rows (ids with a
  line break, a tab, U+0000, U+007F, U+009F, U+2028, U+2029, U+0085 alone, the accepted id plus a line break, and an id
  that spells an `ok` line and a summary line), or with one whose id is the accepted id plus U+0085: validated, the same
  two lines on standard output. A `REJECTED` row sharing the accepted id:
  `manifest.duplicate`, one line. The line-spelling id twice: one line, `?` for each such character, nothing on standard
  output. The U+0085 row with the status `REJECTED ` (a space after), `UNKNOWN`, `ACCEPTED` or none: `input.schema`. Two
  hand-made edge packages whose theorem `achates_tv` proves: the accepted id with U+009F is refused at `input.schema` with
  nothing on standard output; with U+00A0, the next character, it validates under the id's exact bytes; the U+009F package
  with its row marked `REJECTED` is refused at `theorem.extra`, and under the honest manifest of the clean id at
  `statement.term`. So no manifest I could build makes the check accept a theorem for a row it skips, or for an id it should
  refuse.

Set runs on `03fb4c5a3`, alone on the lane: `bash tests/fixtures/review/C2-T1k/run.sh .` exit 0, `C2-T1k review: ok` (24.8 s
wall, 30.2 CPU s: 22.4 user, 7.8 system; the cap is 60); `run.sh --deep .` exit 0, 52 `PASS`, 0 `FAIL`,
`C2-T1k review: ok` (3 min 4 s). `scripts/lake.sh --census`: `census ok`; `bin/achates fixtures lint`: `1543 valid, 0 error(s)`.
No timed assertion, so the set needs no entry in `TIMED_REVIEW_SETS`.

### What I tried that did not break it

- **A theorem accepted for a method the check does not read.** A `REJECTED` row never enters the array the `ok` and
  `uncovered` lines come from (`edge-…-rejected`, `rejected-only`); its theorem, if the package holds one, is refused as
  extra, with a clean id and with U+009F in it. A `REJECTED` row gives its `lean` name to no test of an accepted row
  (`rejected-lean-not-counted`).
- **A row read that should be skipped, or skipped that should be read.** Only the exact string skips: 18 near spellings
  each refuse at `manifest.status` with a clean id and at `input.schema` with the character; `"status"` written with JSON
  escapes is the same string and skips; `status` twice in one row is refused by the strict parser (`input.json`), escaped
  key included.
- **A refusal line that names the wrong method.** After a skipped row with the character, the `input.schema` detail and the
  `manifest.status` method are those of the row the reader refuses (`names-…`). A duplicate's method field is the
  duplicated id with `?` for each such character, uncut at 400 characters (`long-late-duplicate`). Every refusal is one
  line of four fields; an id that spells result lines cannot put a line on either stream (`injection-twice`,
  `rejected-forms`).
- **False duplicates.** Two `REJECTED` ids that differ only in such a character, or one of them against a literal `?`, are
  never a duplicate (`twin-…`); the planted reader that compares shown ids is caught by them.
- **JSON spellings.** A raw line break or tab inside a string is a parse refusal (`input.json`). An escaped surrogate pair
  decodes to its character (two astral ids stay distinct). An escaped unpaired surrogate decodes to U+FFFD in Lean's
  parser, so two such ids would collide; `achates validate-ir` refuses a document with one (`V-SYN-1 … a string holds an
  unpaired surrogate`), an id is a string of scalar values (`docs/ir-spec.md` 2.2), and the manifest writer spells
  non-ASCII raw (14 golden ids, no escape in any golden id), so no honest manifest reaches it. Not in the set: the reader's
  code for it is unchanged.
- **The later phases** (the decision's item 2 (h)): none refuses the honest packages; the document's writer term with
  U+0080, U+0085, U+009F, U+2028 or U+2029 in a rejected method's id equals the package's `Ir.doc`.
- **The two `@Tag("solo")` lines.** `./gradlew -q --no-configuration-cache --no-parallel --init-script
  scripts/gradle-gate.init.gradle -Pachates.solo=only :frontend:lift:test -x :frontend:cli:installDist`: exit 0, and the
  module's results are exactly `LibraryExceptionsTest` (5 tests) and `RefusedCallAnalysisTest` (18 tests), no failure, no
  skip, nothing in `gateTest`. With `-Pachates.solo=defer` and `--tests` naming the two: `No tests found for given
  includes`, so the pool leaves both out. Neither class has another tag but `fast`; 21 files carry the tag and
  `solo_classes` reads 21. Each test still runs once, in the step of its own.

### The entry's acceptance commands, run again by me on `03fb4c5a3`

| Command | Exit | Result |
|---|---:|---|
| `bash scripts/tv-check.sh --self-test` | 0 | `tv-check replay self-test: ok (17 package variants, N-level plants and suite sets)`; `tv-check self-test: ok (22 plants and 22 honest forms)`; 705.7 s wall |
| `bin/achates fixtures build --out build/fixtures` | 0 | `2280 built, 0 deferred part(s), 0 waiting part(s), 0 skipped compiler(s), 0 error(s), milestone M12` |
| `bash scripts/tv-build.sh --fixtures '*/spec/UnsupNelDetail*'` | 0 | summary `4 / 0 / 0 / 0 / 0`; each of the four package logs holds `tv-check: 0 accepted, 0 validated, 0 uncovered` and no refusal; 367 s |
| `bin/achates mutate --targets tvcheck --check-patches --with-waiting` | 0 | 19 ids, each `applies, builds`; 2,369 s |
| `bash scripts/lake.sh build conformance` | 0 | `Build completed successfully (64 jobs).` |

The impact rule's grep on this head finds the same ten sets (and now this review's own). Each `bash
tests/fixtures/review/<set>/<form>`, one at a time:

| Set | Form | Exit | Result line |
|---|---|---:|---|
| C2-T2c | `run.sh .` | 0 | `C2-T2c review set: all ok` |
| M12-T6a | `run.sh .` | 0 | `M12-T6a review: ok (8 plants)` |
| M12-T7b | `run.sh .` | 0 | `M12-T7b review: ok` |
| M12-T7c | `run.sh .` | 0 | `M12-T7c review: ok` |
| M12-T7d | `run.sh .` | 0 | `M12-T7d review: ok` |
| M12-T7e | `run.sh .` | 0 | `M12-T7e review: ok` |
| M12-T7g | `run.sh .` | 0 | `M12-T7g review: ok` |
| M12-T7h | `run.sh .` | 0 | `M12-T7h review: all checks passed` |
| M12-T9 | `run.sh .` | 0 | `M12-T9 review: all checks passed` |
| M3-T18 | `run.sh .` | 0 | `M3-T18 review set: all ok` |
| M12-T7b | `run.sh --deep .` | 0 | `M12-T7b review: ok` (430 s) |
| M12-T7d | `run.sh --deep .` | 0 | `M12-T7d review: ok` (297 s) |
| M12-T7g | `run.sh --deep .` | 0 | `M12-T7g review: ok` (458 s) |
| M12-T7h | `run.sh --deep .` | 0 | `M12-T7h review: all checks passed` (124 s) |
| C2-T2c | `CASES=tvcheck-digest-not-compared run.sh --deep .` | 0 | `ok   tvcheck-digest-not-compared: 28 witnesses, 3 moved by the plant as its entry's bug says, 25 as the control`; `C2-T2c review set: all ok` (494 s) |

**Not run again by me:** the deep forms of C2-T2c over all 19 patches, M12-T7c, M12-T7e, M12-T9 and M3-T18 (8.9 hours in
the builder's table). The builder's lines for them stand on the same trusted files (`git diff 128ca2863 HEAD -- lean/` is
empty). What they could show of this change I ran: all 19 patches apply and build on this head, and the one patch of
`Input.lean` moves its 3 witnesses and no other. C2-T1l's whole deep runs every one of them again on the merged tree. No
`make gate` by me (the merge gate runs every step).

### Observations (none blocks; none asks for a change on this branch)

- **O1. Which rule a read row gets when a skipped row holds its id.** `[REJECTED x, ACCEPTED x]` and
  `[REJECTED x, UNKNOWN x]` with such a character in `x` refuse at `manifest.duplicate` (method field `?`), not at
  `input.schema`: the duplicate test comes first, as item 1 orders it. The naming sentence read alone names
  `input.schema` for such a row; its next clause covers the duplicate. The package is refused either way. Pinned:
  `same-rejected-accepted`, `same-rejected-unknown`.
- **O2. A duplicate's method field can spell another row's id.** `[REJECTED a<U+0085>b, ACCEPTED a?b, REJECTED
  a<U+0085>b]` refuses as `refused⇥a?b⇥manifest.duplicate⇥…`, and `a?b` is the accepted row's literal id. This is item
  2 (c)'s own sentence ("a refusal's method field shows each of those characters as `?`"); the whole package is refused, no
  `ok` or `uncovered` line is written, and a manifest the tool writes has no duplicate. Before this change a refusal of
  the reader always carried a manifest id unchanged in its method field; a reader of refusal lines should not look the
  field up. Pinned:
  `names-duplicate-of-mark`.
- **O3. What the check's own self-test does not show.** Of my plants it misses `duplicate-by-shown-id`, the three status
  plants `skip-by-prefix`, `skip-any-case` and `skip-trimmed`, `guard-first-300`, and five of the eight range edges. Item
  2 (b) fixes the self-test's cases and item 2 (f) adds no catalog entry, so this is no finding; this set shows each of
  them. If a catalog entry for the id rule is ever wanted, `no-guard` and `skip-by-prefix` are its models.
- **O4. The accepted-row test is reachable only by a manifest the tool did not write.** `achates check` gives no manifest
  to a document whose accepted method's name holds a character outside ASCII 0x21 to 0x7E and Unicode letters and digits
  (exit 2, "the emitter does not write into a Lean name"), so no tool-written manifest has such an id in an `ACCEPTED`
  row. The test is the check's own guard against a hand-made one, and the edge packages show it holds there.
- **O5. The request's gate.** It ended at the 1,800 s limit in `build of generated code` on a host at load 14, with
  `diff --profile quick` and `evidence --all` not started and the solo step not reached. Under `CLAUDE.md`'s rule it
  counts and is not rerun; the merge gate must finish every step. I ran the solo split for the module by hand (above).
- **O6. `main` moved after the request** (`HEAD...main` is `9 7` at the end of this review): `Merge C2-T1j` and
  `Merge C2-T1m`, which touch `STATUS.md`, `docs/decisions.md` (additions only), `docs/runs/C2.md`, `plan/C2-tasks.md` and
  `plan/C2.md`. No path of this review; C2-T1k's entry and decision "C2-T1i" are unchanged there (the new entries name
  C2-T1k as a task they stand beside or after). Both add a line directly under "Done this milestone", so I put this task's
  line below C2-T1d's: `git merge-file` of this `STATUS.md` with `main`'s gives no conflict.
- **O7. A note for whoever edits the set's tools:** the Python sources spell every invisible character as a `\u` escape;
  `inputs/mixed.ir.json` holds U+0085 raw, as the IR writer spells it.
