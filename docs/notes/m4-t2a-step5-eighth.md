# M4-T2a step-5 activation, eighth attempt

2026-10-08 UTC, builder-trusted, activation baseline `e1da6fbd`.
A17/A18 are repaired and committed before activation; the required
single standalone FixtureTreeTest passes (79.118 s), then T0 passes
44.5/60 s and the normal commit hook passes 5.6/60 s. See
`m4-t2a-a18.md` and its exact result JSON. No fixture, comparison,
bound, limit or sample count changed.

## Main and activation inventory

The conflict-free merge-tree check and `git merge main` find main
already merged (`d9594d82`, at `28e634ee`). No new merge commit is
needed. Foreground T0 after the check passes 5.5/60 s (5.540 s wall).
The person reserved the whole machine, 4 CPUs and 10 GB; cgroup
cpu.max is 400000 100000, memory.max is 10737418240. No subagent,
background shell command, JVM option, limit or profile change.

The saved baseline has 7,936 expected files. Provisional Done lines
for M4-T1c and M4-T2a and removal of exactly 258 ten-task waiting
lines activate 1,274 parts, 417 compiler/fixture pairs and 2,201
entries: 144 javac, 144 ECJ, 122 kotlinc and seven assembler pairs.
No previously active pair changes its selected entries. The waiting
heading, first comment, M4-R2 line and all 22 lines also naming
M4-T16e stay; only their 151 parts remain waiting.

All 3,336 additions are audited: 417 IR documents, 417 manifests,
2,085 Lean modules and 417 evidence results. All 7,936 original
hashes match. Expected-file porcelain lists only new files. Each
pair has all eight outputs; every manifest's IR digest matches;
evidence ids, header verdicts and manifest status agree. Every new
file is byte-equal to reviewer scratch `build/rv2a5/root/`.
New evidence kinds: 1,659 diff+monitor, 353 none, 132 monitor,
29 shared-vs-copied and 28 static-write, all pass.

Read every new IR, manifest and evidence result through the audit,
and every Lean byte through the scratch comparison. Also inspected
FieldOps' constructor, narrow-field stores and writeback;
OwnArgsDisjoint's borrowed paths and callee writeback;
NamesOverloadArray's descriptor suffixes; OwnIdentityHashCode's
paired identity evidence; and CallStatic's Boolean call conversion.
They follow IR 3.2.3/3.3, L19/L30-L39/7.1, ownership 3/5.1/6,
and naming's M4 calls and overload sections. No disagreement found.

## Foreground acceptance and timings

T1/T2 output belongs here for triage to transfer to docs/runs/M4.md,
which is outside builder-trusted's path allowlist.

| Command | Result | Wall seconds |
|---|---|---:|
| ./gradlew :frontend:lift:test :frontend:structure:test --console=plain | pass | 40.256 |
| bin/achates fixtures build --out build/fixtures | pass | 1.831 |
| bin/achates fixtures golden --update | pass | 2.593 |
| bin/achates evidence --all --update | pass | 23.795 |
| bin/achates fixtures golden | pass | 2.468 |
| bin/achates evidence --all | pass | 23.863 |
| bin/achates fixtures lint | pass | 0.582 |

Full acceptance compares 1,409 IR documents and manifests, 7,045 Lean
modules, and 1,409 evidence files: all equal. Evidence: 9,866 methods
pass, zero pending or failing. Lint: 965 valid, 151 permitted waiting
parts, zero errors.

## One foreground gate

`make gate` runs once: pass, 231.9/600 s (231.982 s command wall).
Every row green; no failure, cap overrun, cancellation or budget
overrun. Quick differential: 9,862 methods in 1,124 units,
2,083,650 rows, zero mismatches/not-modeled/errors; all memoized.
Evidence: 9,866 pass, zero pending/fail, all 1,409 saved results equal.
No standalone follow-up or repeated gate is needed.

```text
tier gate: step                              result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.4        -        -
install the achates command                  ok                  0.2    598.0      0.3
achates fixtures lint                        ok                  0.5    597.1      0.7
achates fixtures build                       ok                  1.4    596.6      2.8
achates fixtures list                        ok                  0.6    595.1      0.9
no forbidden keyword in AchatesExec          ok                  0.0    594.4      0.0
mutation runner self-test                    ok                  1.7    594.4      4.5
make check-promise                           ok                  0.0    592.6      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1    598.5      0.0
gradle build                                 ok                  1.1    597.1      0.7
golden IR and Lean of the fixtures           ok                  4.2    377.2      3.5
make check-roles                             ok                 10.9    382.2      5.8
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
review fixtures: M1-T6                       ok                 48.2    476.4     37.2     1.05     35.4        24/7ms
review fixtures: M2-S1                       ok (memoized)       0.0        -        -
review fixtures: M2-T1a                      ok (memoized)       0.0        -        -
review fixtures: M2-T1c                      ok (memoized)       0.0        -        -
review fixtures: M2-T1d                      ok (memoized)       0.0        -        -
review fixtures: M2-T1e                      ok                 23.1    518.3     25.7     1.04     24.6         8/2ms
review fixtures: M2-T2a                      ok                 22.3    494.9     22.2     1.04     21.2         1/0ms
review fixtures: M2-T2b                      ok                 41.6    518.3     30.1     1.04     28.8         9/2ms
review fixtures: M2-T3a                      ok (memoized)       0.0        -        -
review fixtures: M2-T3b                      ok (memoized)       0.0        -        -
review fixtures: M2-T6a                      ok (memoized)       0.0        -        -
review fixtures: M3-D2spike                  ok (memoized)       0.0        -        -
review fixtures: M3-R2                       ok (memoized)       0.0        -        -
review fixtures: M3-S1                       ok (memoized)       0.0        -        -
review fixtures: M3-T11                      ok (memoized)       0.0        -        -
review fixtures: M3-T12                      ok                 62.2    467.0     17.5     1.05     16.5        29/9ms
review fixtures: M3-T13a                     ok                 47.8    420.4     21.8     1.06     20.4       23/10ms
review fixtures: M3-T16b                     ok (memoized)       0.0        -        -
review fixtures: M3-T18                      ok (memoized)       0.0        -        -
review fixtures: M3-T1a                      ok (memoized)       0.0        -        -
review fixtures: M3-T1c                      ok                 27.1    404.5     26.5     1.06     24.8        17/7ms
review fixtures: M3-T3a                      ok (memoized)       0.0        -        -
review fixtures: M3-T3b                      ok                 45.5    427.9     37.7     1.05     35.6        18/8ms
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
review fixtures: M4-T3a                      ok                 45.5    466.2     25.6     1.05     24.2        27/8ms
review fixtures: M4-T4a                      ok (memoized)       0.0        -        -
review fixtures: M4-T4b                      ok (memoized)       0.0        -        -
review fixtures: M4-T6                       ok (memoized)       0.0        -        -
review fixtures: M4-T8e                      ok (memoized)       0.0        -        -
build of generated code                      ok                 51.2    518.4     58.4
conformance --profile quick                  ok                  6.0    472.4      6.6
determinism check (extract, lean twice, cmp) ok                 51.0    518.2     29.0
diff --profile quick, fixtures + generated   ok                 46.3    467.0     86.6
evidence --all                               ok                 48.7    420.5     83.0
coverage rule (achates coverage)             ok                  1.3    594.4      1.4
licenses of the public fixtures (achates licenses check) ok                  0.3    594.4      0.3
review fixtures: M1-T4b                      ok (memoized)       0.0        -        -
review fixtures: M3-T2                       ok (memoized)       0.0        -        -
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at     81.6  took   2.1  cpu   2.1  factor 1.04
  at    103.7  took   2.3  cpu   2.1  factor 1.04
  at    126.0  took   3.2  cpu   2.1  factor 1.05
  at    149.2  took   3.1  cpu   2.1  factor 1.06
  at    172.4  took   3.0  cpu   2.1  factor 1.05
  at    195.4  took   3.6  cpu   2.1  factor 1.06
  at    219.0  took   2.9  cpu   2.1  factor 1.08
total                                        ok                231.9    600.0
```

## Required affected deep: every required row green

`AFFECTED=1 make deep` runs once in the foreground, command wall
**4,021.875 s**, tier table 4,021.8 s. The fresh gate portion passes
without any failure, cap overrun, budget overrun or cancellation.
All required affected rows pass:

| Required row | Result | Row seconds |
|---|---|---:|
| gradle deepTest (affected since main) | 83 tests, zero failures/errors/skips | 2,233.4 |
| conformance --profile deep --affected | zero affected operations of 91 | 0.4 |
| diff --profile deep --affected | 3,201 methods / 300 units / 14,392,369 rows, zero mismatches/not-modeled/errors, all fresh | 1,597.4 |

| Module | Tests | Failures | Errors | Skips |
|---|---:|---:|---:|---:|
| cli | 7 | 0 | 0 | 0 |
| emit | 8 | 0 | 0 | 0 |
| lift | 4 | 0 | 0 | 0 |
| own | 3 | 0 | 0 | 0 |
| structure | 61 | 0 | 0 | 0 |

FixtureTreeTest also passes inside the complete structure suite,
76.014 s test time, with the same 2,209 parts, 577,389 completed runs,
111 bounded inconclusive and zero findings. The one standalone
pre-activation command remains exactly one standalone run. No tier,
module, method or test retry occurs.

The structure worker reports a non-fatal code-cache warning at
1,454.063 s (49,152 KB cache, 49,148 KB used, compiler disabled).
No JVM option or other limit is changed; all its tests pass.

**Scale exclusion, not a passing whole deep tier.** Step 5.6 assigns
the 9,999-program scale generator to the person. The existing ignored
task CLI wrapper, via gen-step's documented `ACHATES_CLI` override,
delegates every other call unchanged. At that one out-of-scope call
it reports `NOT RUN` and exits 125 before launching Achates. Thus the
raw tier table honestly has `FAILED (125)` on the scale row and a
FAILED total, and make exits 2. That row is the explicit scope
exclusion, not a checked mismatch or an owner finding. No scale
program is generated or compared. All rows that step 5.6 requires
are green. No freshness flag is cleared; no completed check is
retried or declared green by the wrapper.

Inspected docs/testing.md section 7, `Profile` and `DiffCommand`:
the existing deep profile includes quick, uses the constant minimum
5,000 random inputs per method and varied seeds, and puts every
profile field into its cache key. This run uses that unchanged profile
and the command's affected selection. No input-count override, bound,
comparison or profile change is made.

```text
tier deep: step                              result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.4        -        -
install the achates command                  ok                  0.2     none      0.5
achates fixtures lint                        ok                  0.5     none      1.5
achates fixtures build                       ok                  1.8     none      5.8
achates fixtures list                        ok                  0.8     none      2.5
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
conformance --profile quick                  ok                  5.2     none      8.6
determinism check (extract, lean twice, cmp) ok                102.8     none    192.0
diff --profile quick, fixtures + generated   ok                 33.1     none     94.7
evidence --all                               ok                 68.8     none     99.3
coverage rule (achates coverage)             ok (memoized)       0.0        -        -
licenses of the public fixtures (achates licenses check) ok (memoized)       0.0        -        -
review fixtures: M1-T4b                      ok (memoized)       0.0        -        -
review fixtures: M3-T2                       ok (memoized)       0.0        -        -
gradle deepTest (affected since main)        ok               2233.4     none      3.9
conformance --profile deep --affected        ok                  0.4     none      1.0
diff --profile deep --affected               ok               1597.4     none   5500.9
generator at scale (9999 programs, fresh seed) FAILED (125)        0.0     none      0.0
review fixtures, left-out paths and --deep   skipped (AFFECTED)        -        -        -
near-miss suite                              skipped (M4)          -        -        -
mutation analysis                            skipped (M5)          -        -        -
real-world corpora                           skipped (M7)          -        -        -
proof regression (make proofs)               skipped (M8)          -        -        -
total                                        FAILED           4021.8     none
```

## Activation and review handoff

Re-audited after deep: all 3,336 additions still match reviewer scratch;
all 7,936 original expected files retain their hashes. No disallowed
red row or output change is found. The 258 waiting removals and the
final Done lines of M4-T1c and M4-T2a are therefore retained. Completed
task progress lines move out of Tasks in progress; their prior session
records remain in this branch's notes and review history.

The activation commit follows step 5.7, with normal role/T0 hooks.
Round 2 is requested in docs/reviews/M4-T2a.md after that commit, for
`main...M4-T2a`, the activation files and the A17/A18 prerequisite.
The scale run remains the person's; M4-R2 and M4-T16e waiting lines
stay. No push.

## Activation commit checks

Foreground make t0 passes **29.0/60 s**, 29.109 s command wall.
The normal staged-role and pre-commit T0 hooks run at the activation
commit; no hook bypass.

```text
tier t0: step                                result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.4        -        -
gradle test (excluding deep, gate)           ok                 12.8     57.9      0.7
install the achates command                  ok                  0.2     44.6      0.3
achates fixtures lint                        ok                  0.4     44.3      0.7
achates fixtures build (--affected)          ok                  3.5     43.9      4.5
achates fixtures list                        ok                  0.6     40.3      0.9
golden IR and Lean of the fixtures (--affected) ok                  3.5     39.6      4.5
lake build AchatesExec                       ok                  0.1     58.5      0.0
achates diff --affected --profile smoke      ok                  4.9     36.0      6.8
total                                        ok                 29.0     60.0
```

Activation committed at **bddadedf**. Normal pre-commit T0 passes
**15.6/60 s**; command wall including hooks and commit is 28.524 s.
The staged-role check passes. No hook bypass.

Review-record foreground T0 passes **5.5/60 s** (5.617 s wall);
make check-roles passes (17.1 s wall). The review-record commit
uses the normal staged-role and T0 hooks. No push.
