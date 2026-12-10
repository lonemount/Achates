# M4-T2a step-5 activation, seventh attempt

2026-10-08 UTC, builder-trusted, baseline `85cb1dbb` on M4-T2a.
A16 is closed by reviewer `7ae5ced3` / `85cb1dbb`; A14/A15 remain
closed. The person reserved the whole machine: 4 CPUs / 10 GB,
`cpu.max = 400000 100000`, `memory.max = 10737418240`.
No subagent, background shell command, limit, comparison, input count,
JVM setting, fixture or product edit. All long commands ran in the
foreground through the same synchronous log wrapper as the sixth attempt.

## Main and activation inventory

`git merge-tree --write-tree HEAD main` is conflict-free and
`git merge main` reports already up to date. Main `d9594d82` was
merged at `28e634ee`; no new main merge or merge commit was needed.
Saved the baseline STATUS and all 7,936 expected-file SHA-256 hashes
in ignored `build/m4-t2a-s5-seventh/`, then claimed the continuation.

Inserted provisional Done lines for M4-T1c and M4-T2a. Removed exactly
258 waiting lines whose task-list column names exactly the ten
pipeline tasks, plus the obsolete M4-plan comment. Kept the waiting
heading and first comment, M4-R2 line, and all 22 lines also naming
M4-T16e. Inventories before and after agree with the sixth attempt:
1,274 newly active parts, 417 new compiler/fixture pairs, 2,201 entries;
144 javac, 144 ECJ, 122 kotlinc and seven assembler pairs. No previously
active pair changes its selected entries.

Generated 3,336 additions: 417 IR documents, 417 manifests, 2,085 Lean
modules and 417 evidence results. All 7,936 existing outputs retain
their hashes, and expected-file porcelain lists only additions.
Read every new IR, manifest and result through the audit, every Lean
byte, and compared all 3,336 files byte for byte with reviewer scratch
`build/rv2a5/root/`: all equal. Every pair has all eight outputs, the
manifest's IR digest is correct, and selected evidence ids and
manifest/header verdicts match. All 2,201 new evidence checks pass:
1,659 diff+monitor, 353 none, 132 monitor, 29 shared-vs-copied,
28 static-write.

Also inspected FieldOps' constructor and field writeback,
OwnArgsDisjoint's borrowed footprints and callee writeback,
NamesOverloadArray's array descriptor suffixes, and
OwnIdentityHashCode's shared/copied witness. These follow IR
L19/L30-L39/7.1 and 2.6, ownership sections 3/5.1/6, and naming's
M4 calls and overload names. No product/fixture disagreement is found.

## Foreground acceptance and timings

T1/T2 output and timings are recorded here for triage to transfer to
`docs/runs/M4.md`, outside builder-trusted's path allowlist.

| Command | Result | Wall seconds |
|---|---|---:|
| ./gradlew :frontend:lift:test :frontend:structure:test --console=plain | lift/structure acceptance pass | 43.203 |
| bin/achates fixtures build --out build/fixtures | 1,409 pairs; zero errors | 1.888 |
| bin/achates fixtures golden --update | 2,919 new goldens; existing unchanged | 2.561 |
| bin/achates evidence --all --update | 9,866 pass; 417 new results | 23.447 |
| bin/achates fixtures golden | 1,409 IR/manifests and 7,045 Lean modules equal | 2.523 |
| bin/achates evidence --all | 1,409 results equal; 9,866 pass, zero pending/fail | 23.935 |
| bin/achates fixtures lint | 965 valid; 151 permitted waiting parts; zero errors | 0.587 |

All 151 waiting parts are under paths naming M4-R2 or M4-T16e.
Full golden/evidence/lint acceptance passes before the gate.

## One foreground gate: green

`make gate` once exits 0: **292.6/600 s**, command wall 292.631 s.
Every row is ok or a recorded pass; no red, OVER CAP, budget overrun,
cancellation or unreported review set. M1-S1 passes at 29.0 raw CPU s /
factor 1.02 = **28.3 judged**, throttle 16 periods / 6 ms, under its
unchanged 60-second cap. A16 remains closed.

Runtime/proofs/conformance, Gradle, generated-code build, every review
set, goldens, roles, quick conformance, determinism, quick differential,
evidence, coverage and licenses pass. Quick differential:
9,862 methods / 1,124 units / 2,083,650 rows, zero mismatches,
not-modeled methods or errors; all memoized. Evidence: 9,866 pass,
zero pending/fail, all 1,409 saved results equal. Nothing is run alone
or retried after this green gate.

```text
tier gate: step                              result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.4        -        -
install the achates command                  ok                  0.2    598.0      0.3
achates fixtures lint                        ok                  0.5    597.1      0.7
achates fixtures build                       ok                  1.5    596.6      2.9
achates fixtures list                        ok                  0.6    595.0      0.9
no forbidden keyword in AchatesExec          ok                  0.0    594.3      0.0
mutation runner self-test                    ok                  1.6    594.3      4.3
make check-promise                           ok                  0.0    592.6      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1    598.5      0.0
gradle build                                 ok                  1.5    597.2      0.7
golden IR and Lean of the fixtures           ok                  2.7    360.5      3.4
make check-roles                             ok                 12.3    371.6      5.5
review fixtures: M0-T3b                      ok (memoized)       0.0        -        -
review fixtures: M0-T4                       ok (memoized)       0.0        -        -
review fixtures: M0-T5                       ok (memoized)       0.0        -        -
review fixtures: M0-T6                       ok (memoized)       0.0        -        -
review fixtures: M1-S1                       ok                 39.4    495.0     29.0     1.02     28.3        16/6ms
review fixtures: M1-S2                       ok                 13.3    386.5     14.7     1.05     13.9        10/3ms
review fixtures: M1-T1a                      ok                 23.0    518.3     23.3     1.05     22.0         5/2ms
review fixtures: M1-T1d                      ok                 23.2    518.4     21.6     1.05     20.4         5/2ms
review fixtures: M1-T2                       ok (memoized)       0.0        -        -
review fixtures: M1-T3                       ok (memoized)       0.0        -        -
review fixtures: M1-T6                       ok (memoized)       0.0        -        -
review fixtures: M2-S1                       ok                 12.0    372.8     17.6     none     17.6         3/1ms
review fixtures: M2-T1a                      ok (memoized)       0.0        -        -
review fixtures: M2-T1c                      ok (memoized)       0.0        -        -
review fixtures: M2-T1d                      ok (memoized)       0.0        -        -
review fixtures: M2-T1e                      ok (memoized)       0.0        -        -
review fixtures: M2-T2a                      ok (memoized)       0.0        -        -
review fixtures: M2-T2b                      ok (memoized)       0.0        -        -
review fixtures: M2-T3a                      ok (memoized)       0.0        -        -
review fixtures: M2-T3b                      ok (memoized)       0.0        -        -
review fixtures: M2-T6a                      ok                 27.4    420.9     25.1     1.04     23.9         9/5ms
review fixtures: M3-D2spike                  ok                 44.0    430.7     36.4     1.04     34.7        13/7ms
review fixtures: M3-R2                       ok (memoized)       0.0        -        -
review fixtures: M3-S1                       ok                 18.1    373.1     19.5     none     19.5         4/1ms
review fixtures: M3-T11                      ok (memoized)       0.0        -        -
review fixtures: M3-T12                      ok                 58.3    489.1     17.6     1.08     16.2        20/6ms
review fixtures: M3-T13a                     ok (memoized)       0.0        -        -
review fixtures: M3-T16b                     ok (memoized)       0.0        -        -
review fixtures: M3-T18                      ok                  0.1    357.6      0.0     none      0.0         0/0ms
review fixtures: M3-T1a                      ok (memoized)       0.0        -        -
review fixtures: M3-T1c                      ok                 20.3    393.4     25.6     1.05     24.2        11/3ms
review fixtures: M3-T3a                      ok (memoized)       0.0        -        -
review fixtures: M3-T3b                      ok                 34.7    406.6     36.6     1.04     34.9        17/7ms
review fixtures: M3-T3c                      ok                 48.7    455.3     31.7     1.10     28.7        13/4ms
review fixtures: M3-T4a                      ok (memoized)       0.0        -        -
review fixtures: M3-T6                       ok                 27.5    425.0     24.0     1.04     22.9         7/3ms
review fixtures: M4-T15a                     ok (memoized)       0.0        -        -
review fixtures: M4-T15b                     ok (memoized)       0.0        -        -
review fixtures: M4-T16b                     ok (memoized)       0.0        -        -
review fixtures: M4-T16c                     ok (memoized)       0.0        -        -
review fixtures: M4-T16d                     ok (memoized)       0.0        -        -
review fixtures: M4-T1a                      ok (memoized)       0.0        -        -
review fixtures: M4-T1c                      ok (memoized)       0.0        -        -
review fixtures: M4-T1d                      ok (memoized)       0.0        -        -
review fixtures: M4-T1e                      ok (memoized)       0.0        -        -
review fixtures: M4-T2a                      ok (memoized)       0.0        -        -
review fixtures: M4-T2b                      ok (memoized)       0.0        -        -
review fixtures: M4-T3a                      ok                 41.8    467.1     25.4     1.10     23.0        14/4ms
review fixtures: M4-T4a                      ok (memoized)       0.0        -        -
review fixtures: M4-T4b                      ok                 51.0    518.4     38.5     1.02     37.6        17/7ms
review fixtures: M4-T6                       ok (memoized)       0.0        -        -
review fixtures: M4-T8e                      ok (memoized)       0.0        -        -
build of generated code                      ok                 51.9    518.5     59.3
conformance --profile quick                  ok                  5.6    495.0      6.5
determinism check (extract, lean twice, cmp) ok                 87.7    397.3    116.7
diff --profile quick, fixtures + generated   ok                 45.1    466.3     86.1
evidence --all                               ok                 50.0    359.2     85.7
coverage rule (achates coverage)             ok                  1.3    594.3      1.4
licenses of the public fixtures (achates licenses check) ok                  0.3    594.3      0.3
review fixtures: M1-T4b                      ok (memoized)       0.0        -        -
review fixtures: M3-T2                       ok (memoized)       0.0        -        -
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at     81.5  took   3.5  cpu   2.1  factor 1.05
  at    105.0  took   2.3  cpu   2.0  factor 1.02
  at    127.3  took   2.9  cpu   2.1  factor 1.08
  at    150.3  took   3.2  cpu   2.2  factor 1.10
  at    173.5  took   3.3  cpu   2.2  factor 1.12
  at    196.8  took   3.2  cpu   2.1  factor 1.04
  at    220.0  took   3.3  cpu   2.1  factor 1.05
  at    243.3  took   1.7  cpu   2.0  factor 1.02
  at    265.0  took   4.8  cpu   2.1  factor 1.07
total                                        ok                292.6    600.0
```

## Affected deep: disallowed failure and mandatory stop

`AFFECTED=1 make deep` runs once, foreground, with only the explicitly
excluded scale generator protected by the existing ignored task CLI
wrapper through gen-step's documented `ACHATES_CLI` override.
The wrapper is not reached, so it skips no check in this attempt.
No freshness flag is cleared. Deep's fresh gate portion passes:
determinism, quick conformance/differential and evidence rerun, while
unchanged keyed steps reuse their recorded passes.

Affected Gradle modules are CLI, emit, lift, own and structure.
The tier exits 2 after **2,527.4 s** (command wall 2,527.474 s).
Its sole red row is `gradle deepTest (affected since main)`:
**FAILED (1), 2,335.3 s**. Gradle identifies
`:frontend:structure:deepTest`, 61 tests completed / one failed.
Across all five modules: 83 tests, 82 pass, one failure, zero errors
or skips. This is not an allowed waiting-state check; step 5.6 stops.
No whole tier, module, test or set is retried.

| Module | Tests | Failures | Errors | Skips |
|---|---:|---:|---:|---:|
| cli | 7 | 0 | 0 | 0 |
| emit | 8 | 0 | 0 | 0 |
| lift | 4 | 0 | 0 | 0 |
| own | 3 | 0 | 0 | 0 |
| structure | 61 | 1 | 0 | 0 |

**A17, owner builder-trusted, module test `FixtureTreeTest`.** Exact test:
`everyFixtureOfTheJavaAndKotlinTreesIsLiftedAndStructuredAsItsHeaderSays`.
Exact assertion (full stack and JUnit inventory in the companion JSON):

```text
java/ownership/OwnAmbigTernary.java resolves ==> expected: <[]> but was: <[tests/fixtures/java/ownership/OwnAmbigTernary.java:1: no-primary-class: the build has no class 'ownership.OwnAmbigTernary']>
```

At `FixtureTreeTest.java:311`, before any verdict comparison or IR/JVM
interpretation. `OwnAmbigTernary` is an M4-only file, with three
AMBIGUOUS_PATH reject parts and `none` evidence. Its real activation
build, goldens and evidence pass under javac and ECJ.

**API and contract reading (no repair or diagnostic rerun).**
`docs/fixture-format.md` 3.1 makes a fixture active at a milestone only
when some part is at that milestone or earlier. `--with-waiting`
removes task waiting, not milestone deferral. Inspected:

- `FixtureSet.load(..., true)`: loads all files and clears awaits;
- `Fixture.active(current)`: still requires a part at or before current;
- `FixtureBuild.build`: skips inactive fixtures before making compile jobs;
- `Resolver.resolve`: asks for the primary class before filtering parts.

`FixtureTreeTest` declares `MILESTONE = 3` and builds at M3 (line 299).
It then iterates every loaded fixture (line 303), including M4-only
files that its own build deferred, and resolves before the part filter
(line 313). The first deferred fixture therefore has no class to
resolve. This is a test selection/build mismatch, not a contradictory
fixture verdict or an observed translation error. `withWaiting=true`
also shows from source that this selection mistake is independent of
the provisional Done/waiting edits; no pre-activation test run is claimed.

The owner step is on this branch in `frontend/structure` module tests:
make resolution match the test's declared build scope, preserving
all applicable part, reason and JVM comparisons and the fixed bounds.
No fixture/header, rule, interpreter limit, sample count or milestone
budget may be changed to clear it. Further failures after this first
assertion are unknown; the stopped test reaches no later fixture.
No product or test repair is made in this activation session.

The structurer worker also reports a non-fatal JVM code-cache warning
at 1,619.027 s: 49,152 KB cache, 49,133 KB used, compiler disabled.
No JVM setting is changed. The failing FixtureTreeTest assertion occurs
much earlier (JUnit timestamp 06:46:31 UTC, 0.655 s); the warning is
not the reported reason for the failed test.

```text
tier deep: step                              result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.4        -        -
install the achates command                  ok                  0.2     none      0.5
achates fixtures lint                        ok                  0.5     none      1.5
achates fixtures build                       ok                  1.8     none      5.9
achates fixtures list                        ok                  0.9     none      2.5
no forbidden keyword in AchatesExec          ok                  0.0     none      0.0
mutation runner self-test                    ok (memoized)       0.0        -        -
make check-promise                           ok                  0.0     none      0.0
lake build AchatesExec AchatesProof conformance ok (memoized)       0.0        -        -
gradle build                                 ok (memoized)       0.0        -        -
golden IR and Lean of the fixtures           ok (memoized)       0.0        -        -
make check-roles                             ok (memoized)       0.0        -        -
review fixtures: M0-T3b                      ok (memoized)       0.0        -        -
review fixtures: M0-T4                       ok (memoized)       0.0        -        -
review fixtures: M0-T5                       ok (memoized)       0.0        -        -
review fixtures: M0-T6                       ok (memoized)       0.0        -        -
review fixtures: M1-S1                       ok (memoized)       0.0        -        -
review fixtures: M1-S2                       ok (memoized)       0.0        -        -
review fixtures: M1-T1a                      ok (memoized)       0.0        -        -
review fixtures: M1-T1d                      ok (memoized)       0.0        -        -
review fixtures: M1-T2                       ok (memoized)       0.0        -        -
review fixtures: M1-T3                       ok (memoized)       0.0        -        -
review fixtures: M1-T6                       ok (memoized)       0.0        -        -
review fixtures: M2-S1                       ok (memoized)       0.0        -        -
review fixtures: M2-T1a                      ok (memoized)       0.0        -        -
review fixtures: M2-T1c                      ok (memoized)       0.0        -        -
review fixtures: M2-T1d                      ok (memoized)       0.0        -        -
review fixtures: M2-T1e                      ok (memoized)       0.0        -        -
review fixtures: M2-T2a                      ok (memoized)       0.0        -        -
review fixtures: M2-T2b                      ok (memoized)       0.0        -        -
review fixtures: M2-T3a                      ok (memoized)       0.0        -        -
review fixtures: M2-T3b                      ok (memoized)       0.0        -        -
review fixtures: M2-T6a                      ok (memoized)       0.0        -        -
review fixtures: M3-D2spike                  ok (memoized)       0.0        -        -
review fixtures: M3-R2                       ok (memoized)       0.0        -        -
review fixtures: M3-S1                       ok (memoized)       0.0        -        -
review fixtures: M3-T11                      ok (memoized)       0.0        -        -
review fixtures: M3-T12                      ok (memoized)       0.0        -        -
review fixtures: M3-T13a                     ok (memoized)       0.0        -        -
review fixtures: M3-T16b                     ok (memoized)       0.0        -        -
review fixtures: M3-T18                      ok (memoized)       0.0        -        -
review fixtures: M3-T1a                      ok (memoized)       0.0        -        -
review fixtures: M3-T1c                      ok (memoized)       0.0        -        -
review fixtures: M3-T3a                      ok (memoized)       0.0        -        -
review fixtures: M3-T3b                      ok (memoized)       0.0        -        -
review fixtures: M3-T3c                      ok (memoized)       0.0        -        -
review fixtures: M3-T4a                      ok (memoized)       0.0        -        -
review fixtures: M3-T6                       ok (memoized)       0.0        -        -
review fixtures: M4-T15a                     ok (memoized)       0.0        -        -
review fixtures: M4-T15b                     ok (memoized)       0.0        -        -
review fixtures: M4-T16b                     ok (memoized)       0.0        -        -
review fixtures: M4-T16c                     ok (memoized)       0.0        -        -
review fixtures: M4-T16d                     ok (memoized)       0.0        -        -
review fixtures: M4-T1a                      ok (memoized)       0.0        -        -
review fixtures: M4-T1c                      ok (memoized)       0.0        -        -
review fixtures: M4-T1d                      ok (memoized)       0.0        -        -
review fixtures: M4-T1e                      ok (memoized)       0.0        -        -
review fixtures: M4-T2a                      ok (memoized)       0.0        -        -
review fixtures: M4-T2b                      ok (memoized)       0.0        -        -
review fixtures: M4-T3a                      ok (memoized)       0.0        -        -
review fixtures: M4-T4a                      ok (memoized)       0.0        -        -
review fixtures: M4-T4b                      ok (memoized)       0.0        -        -
review fixtures: M4-T6                       ok (memoized)       0.0        -        -
review fixtures: M4-T8e                      ok (memoized)       0.0        -        -
build of generated code                      ok (memoized)       0.0        -        -
conformance --profile quick                  ok                  5.3     none      9.0
determinism check (extract, lean twice, cmp) ok                102.6     none    193.5
diff --profile quick, fixtures + generated   ok                 33.4     none     94.8
evidence --all                               ok                 69.2     none     97.8
coverage rule (achates coverage)             ok (memoized)       0.0        -        -
licenses of the public fixtures (achates licenses check) ok (memoized)       0.0        -        -
review fixtures: M1-T4b                      ok (memoized)       0.0        -        -
review fixtures: M3-T2                       ok (memoized)       0.0        -        -
gradle deepTest (affected since main)        FAILED (1)       2335.3     none      4.0
review fixtures, left-out paths and --deep   skipped (AFFECTED)        -        -        -
near-miss suite                              skipped (M4)          -        -        -
mutation analysis                            skipped (M5)          -        -        -
real-world corpora                           skipped (M7)          -        -        -
proof regression (make proofs)               skipped (M8)          -        -        -
total                                        FAILED           2527.4     none
```

Deep conformance, deep differential and the 9,999-program scale
generator are **not started**. The scale generator belongs to the
person's M4-genrun1/M4-genrun2 task. Deep's optional reviewer `--deep`
parts are not selected in affected mode. No unstarted result is
claimed green.

## Restoration and continuation

Saved activation STATUS and the additions' exact hashes. Re-audited
all outputs after the failure: all 3,336 additions still equal reviewer
scratch and all 7,936 original hashes hold. Deleted only those exact
additions and restored every provisional Done/waiting edit. Original
STATUS restored byte for byte before adding the findings/handoff.
Expected-file diff and porcelain are empty; all 7,936 existing outputs
remain unchanged. No activation output, Done line or waiting removal
is committed.

M4-T2a remains in Tasks in progress at step 5.6. A17 is filed under
Findings with owner builder-trusted; review file requests that owner
step, not an activation round-2 approval. After the owner closes A17,
continue step 5 from its main check. Activation, final Done lines,
required affected deep and the round-2 request remain. This session
commits only STATUS, this note, the exact finding JSON and the review
prerequisite handoff. No push.

Restored acceptance and final checks follow below.

## Restored acceptance and final commit checks

| Command | Result | Wall seconds |
|---|---|---:|
| bin/achates fixtures golden | 992 IR/manifests, 4,960 Lean modules equal | 2.195 |
| bin/achates evidence --all | 992 results equal; 7,665 pass, zero pending/fail | 4.95 |
| bin/achates fixtures lint | 965 valid; original 1,425 waiting parts restored; zero errors | 0.734 |
| make t0 | all steps pass; 5.5/60 s | 5.575 |

Final foreground T0 table:

```text
tier t0: step                                result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.1        -        -
gradle test (excluding deep, gate)           ok (memoized)       0.0        -        -
install the achates command                  ok                  0.2     57.9      0.3
achates fixtures lint                        ok                  0.6     57.7      0.9
achates fixtures build (--affected)          ok                  0.6     57.0      0.9
achates fixtures list                        ok                  0.7     56.4      1.0
golden IR and Lean of the fixtures (--affected) ok                  0.6     55.6      0.9
lake build AchatesExec                       ok                  0.1     58.8      0.0
achates diff --affected --profile smoke      ok                  0.3     54.9      0.5
total                                        ok                  5.5     60.0
```

The findings/handoff commit uses the normal staged-role and T0 hooks.
No bypass and no push.

`make check-roles` passes (4.412 s); staged diff has no whitespace errors.
