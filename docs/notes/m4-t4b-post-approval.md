# M4-T4b post-approval integration (2026-10-07)

## Why the test counts one more method

The merge `322aa84d` brings in M4-T16d (`a6fe35c2`), which accepts leaf classes
and propagates `closed_world`. `SpecExamples.loadM4()` reads six source/document
pairs directly from `docs/ir-spec.md` section 11; it never reads verdict fixtures.
M4-F5b, M4-F7 and M4-F9 therefore do not add methods to this test.

Inspected `docs/ir-spec.md` section 11's `m4-leaf` example and
`docs/ownership.md` sections 3 and 8: `Lone` is non-final, non-abstract,
extends Object and has no analysed subclass, so `readLone` is accepted under
`closed_world`. `Sub` extends `Base`, so `readBase` remains rejected.
The example already existed before the merge; the checker's leaf rule changes
which of its methods is accepted, not the source/document count.

`docs/notes/m4-t4b-merge-integration.patch` recorded this exact change during
the previous session's aborted merge. It was omitted from the actual merge.
Applied that patch unchanged to `ObjectsRunTest`: 8 object methods + 5 dispatch
methods + 3 throws + 7 descriptor-call methods + 1 leaf method = 24, with
6 JVM comparisons each = 144. Explicit assertions require `readLone`'s
`closed_world` and `readBase`'s refusal. No production code, fixture,
golden, promise or comparison rule changes.

## Foreground validation

`./gradlew :frontend:emit:test :frontend:own:test --console=plain` passes
in 73.1 s wall (Gradle: 1m 12s): 106 emitter and 388 ownership tests,
zero failures/errors/skips. The updated `ObjectsRunTest` executes
24 methods / 144 JVM rows and checks both leaf outcomes.
The remaining acceptance and gate results are below.
Run tables are kept here because `docs/runs/**` is outside the
builder-trusted allowlist.

The first foreground `make t0` exceeded only its Gradle slice, with no test
failure reported: total 60.9/60 s; Gradle OVER BUDGET 58.3 s; runtime build ok.
The failed step is completed separately without changing budgets or inputs,
then T0 is retried at low host load as CLAUDE.md permits.

```
tier t0: step                                result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.1        -        -
gradle test (excluding deep, gate)           OVER BUDGET        58.3     58.3      0.0
lake build AchatesExec                       ok                  0.1     58.8      0.0
total                                        FAILED, over budget     60.9     60.0
make: *** [Makefile:19: t0] Error 1
```

The same Gradle step completes standalone in 67.9 s wall, exit 0:
`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`.
No budget, input count, test or runtime code was altered.

Foreground T0 retry passes at one-minute host load 3.29: **7.3/60 s**.
Only the module test and documentation changed, so affected fixture and
smoke selection report no changed results.

```
tier t0: step                                result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.2        -        -
gradle test (excluding deep, gate)           ok                  0.9     58.1      0.7
install the achates command                  ok                  0.2     56.8      0.3
achates fixtures lint                        ok                  0.7     56.5      0.9
achates fixtures build (--affected)          ok                  0.7     55.7      0.9
achates fixtures list                        ok                  0.9     54.9      1.1
golden IR and Lean of the fixtures (--affected) ok                  0.7     54.0      0.9
lake build AchatesExec                       ok                  0.1     58.7      0.0
achates diff --affected --profile smoke      ok                  0.4     53.2      0.5
total                                        ok                  7.3     60.0
```

`bin/achates fixtures golden` passes in 16.4 s wall: all 992 IR documents,
992 manifests and 4,960 Lean modules equal; no missing or changed goldens.

`make gate` runs once in the foreground, logged to
`build/gate-logs/m4-t4b-post-approval-gate.log` (ignored build output).

## Gate result

One foreground `make gate` after main merge `322aa84d`: **budget-only failure,
603.4/600 s**, exit 2. Every completed step passed; no assertion failure or
CPU-cap failure. In particular, the previously red Gradle build passes (2.3 s),
all 8,169 quick differential methods pass (1,777,166 rows; zero mismatches,
errors or unmodeled methods; no results memoized), and the M4-T4a, M4-T2b,
M3-T4a and M3-D2spike reviews pass. Sampled host one-minute load rose from
about 3 to 28; the full probe/throttling readings are in the table.
This counts as the task gate under CLAUDE.md's budget-only rule; not rerun.
The operator's merge gate must still complete green.

Cut by their remaining slices: M2-T3b, M3-T6, M2-T1d, M3-T12 and M3-T3c.
The gate golden check, role check, quick conformance and evidence did not
produce completion rows; the separate golden acceptance above passed.
The following 35 review sets have no completion row (M4-T4b included):

M0-T3b, M0-T4, M0-T5, M0-T6, M1-S1, M1-S2, M1-T1a, M1-T1d, M1-T2, M1-T3, M1-T4b, M2-S1, M2-T1a, M2-T1c, M2-T1e, M2-T2a, M2-T2b, M2-T3a, M2-T6a, M3-S1, M3-T11, M3-T18, M3-T1a, M3-T1c, M3-T2, M3-T3a, M4-T15a, M4-T16b, M4-T16c, M4-T16d, M4-T1a, M4-T1d, M4-T1e, M4-T3a, M4-T4b.

```
tier gate: step                              result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.4        -        -
install the achates command                  ok                  0.3    597.8      0.4
achates fixtures lint                        ok                  1.4    596.7      1.0
achates fixtures build                       ok                  2.2    595.1      2.5
achates fixtures list                        ok                  1.5    592.8      1.2
no forbidden keyword in AchatesExec          ok                  0.0    591.2      0.0
mutation runner self-test                    ok                  3.9    591.2      3.4
make check-promise                           ok                  0.0    587.2      0.0
lake build AchatesExec AchatesProof conformance ok                  0.2    598.4      0.0
review fixtures: M2-T3b                      OVER BUDGET         4.1      4.1      0.0
review fixtures: M3-T6                       OVER BUDGET        42.3     42.1     14.0
review fixtures: M2-T1d                      OVER BUDGET        50.9     50.7     29.0
gradle build                                 ok                  2.3    596.7      0.8
review fixtures: M1-T6                       ok                 87.1    129.7     36.1     1.00     36.1   534/44435ms
review fixtures: M3-D2spike                  ok                114.7    244.8     40.8     1.00     40.8   573/43322ms
review fixtures: M3-R2                       ok                149.1    498.2     39.1     1.00     39.1   366/30885ms
review fixtures: M3-T12                      OVER BUDGET       119.4    119.0     15.2
review fixtures: M3-T13a                     ok                113.8    348.2     20.9     1.00     20.9   637/78641ms
review fixtures: M3-T16b                     ok                 89.8     94.0     29.8     1.00     29.8   539/44882ms
review fixtures: M3-T3b                      ok                 86.6    180.8     37.2     1.00     37.2   448/36841ms
review fixtures: M3-T3c                      OVER BUDGET         0.0      0.0      0.0
review fixtures: M3-T4a                      ok                203.8    384.9     46.0     1.00     46.0  978/102656ms
review fixtures: M4-T2b                      ok                114.6    234.0     33.5     1.00     33.5   551/41759ms
review fixtures: M4-T4a                      ok                112.3    497.5     36.0     1.00     36.0   296/25531ms
build of generated code                      ok                 69.1    498.5     22.3
determinism check (extract, lean twice, cmp) ok                252.6    498.4     86.3
diff --profile quick, fixtures + generated   ok                377.0    428.5    121.9
coverage rule (achates coverage)             ok                  2.9    591.3      1.6
licenses of the public fixtures (achates licenses check) ok                  0.6    591.3      0.3
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at    101.8  took   5.7  cpu   1.9  factor 1.00
  at    127.9  took   7.2  cpu   2.0  factor 1.00
  at    155.2  took  13.1  cpu   2.2  factor 1.11
  at    188.5  took   8.1  cpu   1.9  factor 1.00
  at    216.6  took   8.9  cpu   2.0  factor 1.01
  at    246.1  took   4.6  cpu   1.9  factor 1.00
  at    270.9  took   9.9  cpu   2.1  factor 1.04
  at    300.8  took  10.8  cpu   1.9  factor 1.00
  at    331.6  took   9.0  cpu   1.9  factor 1.00
  at    360.7  took   6.0  cpu   2.2  factor 1.10
  at    386.7  took   5.2  cpu   1.9  factor 1.00
  at    411.9  took   4.5  cpu   1.9  factor 1.00
  at    436.4  took  10.7  cpu   2.2  factor 1.14
  at    467.1  took   6.1  cpu   1.9  factor 1.00
  at    493.3  took   6.5  cpu   2.0  factor 1.01
  at    519.8  took   4.6  cpu   1.9  factor 1.00
  at    544.4  took   4.5  cpu   2.0  factor 1.00
  at    568.9  took   5.3  cpu   1.9  factor 1.00
  at    594.2  took   5.0  cpu   2.0  factor 1.00
total                                        FAILED, over budget    603.4    600.0
make: *** [Makefile:21: gate] Error 1
```

No new deep invocation for this post-approval module-test correction.
The earlier affected-deep attempt and its unfinished scope remain recorded in
`docs/notes/m4-t4b-emitter.md`; generator at scale was not run by this task.
The only code diff from `322aa84d` is the prepared `ObjectsRunTest` patch.
The existing round-1 approval remains in place, with the requested annotation.

The staged builder-trusted path check and standalone `make check-roles` pass.

## Final commit checks

After the status update, the required foreground T0 again exceeds only the
Gradle time slice: total 60.5/60 s, no test failure reported. The same Gradle
command is completed in the gate's Gradle environment before another T0
retry; limits, inputs and source files are unchanged.

```
tier t0: step                                result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.4        -        -
gradle test (excluding deep, gate)           OVER BUDGET        57.8     57.7      0.0
lake build AchatesExec                       ok                  0.2     58.5      0.0
total                                        FAILED, over budget     60.5     60.0
make: *** [Makefile:19: t0] Error 1
```

The unchanged Gradle command completes successfully in 84.6 s wall in
the gate's Gradle environment. One-minute host load fell to 7.88 before
the final T0 retry.

Final foreground `make t0` retry: **ok, 6.5/60 s**, exit 0.

```
tier t0: step                                result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.2        -        -
gradle test (excluding deep, gate)           ok                  0.8     58.2      0.7
install the achates command                  ok                  0.2     56.9      0.3
achates fixtures lint                        ok                  0.6     56.6      0.8
achates fixtures build (--affected)          ok                  0.6     56.0      0.9
achates fixtures list                        ok                  0.7     55.3      1.0
golden IR and Lean of the fixtures (--affected) ok                  0.6     54.6      0.9
lake build AchatesExec                       ok                  0.1     58.7      0.0
achates diff --affected --profile smoke      ok                  0.3     53.9      0.5
total                                        ok                  6.5     60.0
```
