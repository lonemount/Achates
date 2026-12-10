# M5-T2c F4: optional operand analysis in an already refused caller

2026-10-09, builder-trusted, continuing the uncommitted checkpoint at
`2d9f0b69`. Scope: `Lifter`, `TypeAnalysis`, module regressions and session
records. Diff range for the eventual reviewer: `main...M5-T2c`.
The person's latest instruction keeps the review document and all fixtures
unchanged. Round 3, the triage dry run and activation remain later steps.

## Rule and repair

Read PLAN sections 3, 4, 6, 7 and 8, and `docs/ir-spec.md` L12, 7.1 and
7.2 E2(3). A caller refused by scan/unreachable-code checks keeps its
reasons even on a class that does not verify. Its optional arraycopy
operand lookup supplies types only after the whole analysis and the
StackMapTable cross-check succeed. Failure means no type and hence
UNKNOWN_EXTERNAL at every affected arraycopy site. Scalar rows remain
independent of that lookup. This corrects the statement in
`m5-t2c-refused-callers.md` that every optional analysis failure inherits
L12's tool-failure rule. The ordinary analysis used by step 3 retains
that rule, including failures after an earlier, apparently typeable call.

`analyzeRefused` contains the analysis and cross-check in one failure
boundary. No partial result escapes. It returns no frames for LiftFailure,
RuntimeException, AssertionError, StackOverflowError or OutOfMemoryError.
The last two include ASM's recursive switch-default walk and allocations
based on max_locals/max_stack. Discarding an exhausted lookup grants no
model to the caller and keeps its existing reasons. Other VM errors and
resource failures outside this optional boundary still propagate.

The lifter records the attempted lookup independently of its result, so a
second site neither repeats a failed lookup nor recovers partial frames.
Completed step-3 frames are reused. Unreachable frames, short stacks,
unset values and unsupported descriptors supply no external link. The
six E2 array descriptors are compared directly; parsing an unsupported
array into an IR type is unnecessary. Both-null, mixed, nested and merged
Object operands remain unknown; a single null borrows the other type.

## Pinned source audit: finite progress and failures

Inspected the [ASM 9.10.1 analysis sources](https://repo.maven.apache.org/maven2/org/ow2/asm/asm-analysis/9.10.1/asm-analysis-9.10.1-sources.jar),
`Analyzer`, `Frame`, `Subroutine`, `SimpleVerifier`, `BasicInterpreter`
and `BasicVerifier`. The [published Analyzer API](https://asm.ow2.io/javadoc/org/objectweb/asm/tree/analysis/Analyzer.html)
now describes 9.11, so the termination and exception conclusions below
use the pinned sources, including their lack of 9.11's compute-limit API.
Also inspected [JVMS SE 21, 4.10.1.2](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-4.html#jvms-4.10.1.2)
and the project's `Verifier`, type merging, cross-check and World walks.

- Subroutine discovery marks an instruction before visiting successors;
  the visited array is shared by recursive switch-default walks. Each
  reachable instruction is expanded once. Pending JSRs come only from
  those instructions, and subroutine labels are memoized. Cycles and
  recursive JSR targets cannot add work indefinitely. Default switches
  can nevertheless exhaust the Java stack before traversal finishes.
- Dataflow queues an instruction only when its stored frame or subroutine
  metadata changes, and never queues it twice simultaneously. A frame's
  first stack height is fixed; a differing height throws. Each subsequent
  merge retains equal types, absorbs conflicting nonreferences into
  UNINITIALIZED, replaces null with a reference, or generalizes reference
  disagreements by the documented array/Object join. These changes cannot
  regain a more precise type. For any finite descriptor, reference chains
  have finite height: generalization erases a leaf or array level and does
  not increase dimension. Array creation/casts/field and call results use
  fixed descriptors; AALOAD removes a dimension; no operation constructs
  successively higher-dimensional types from an evolving operand.
- Subroutine localsUsed only gains true bits; its callers list only gains
  distinct JSR nodes with the same start. Both sets are finite. RET copies
  unused caller locals into the temporary currentFrame, then joins that
  frame into the stored successor; it does not overwrite stored frames
  with a narrower state. Therefore even malformed legacy subroutines
  finish at a fixed point or throw, rather than repeatedly restoring
  stored types/metadata. This argument concerns this interpreter, whose
  merges were inspected; the generic Analyzer API alone is insufficient.
- Type/array recursion strips a dimension. Hierarchy and throwable walks
  track visited class names. Cross-checking traverses the finite instruction
  and frame-entry lists. The interpreter overrides SimpleVerifier's two
  class-loading paths, merge and isSubTypeOf; its remaining newValue and
  array-element operations do not load input classes into the tool JVM.
- ASM reports malformed operand shapes, out-of-range locals, insufficient
  declared limits, incompatible stacks, fall-through and stray RET with
  AnalyzerException, RuntimeException or AssertionError. The ordinary
  wrapper converts these to LiftFailure; the optional wrapper discards
  that failure. Recursive StackOverflowError and allocation
  OutOfMemoryError can bypass ASM's exception handlers and are caught
  directly by the optional wrapper. Neither introduces a partial frame
  into subsequent linking. Parsed Code entries exclude abstract/native
  methods, so Analyzer's zero-length result for those is not a call frame.

This establishes termination, not a wall-time or memory bound for every
malformed class. No new timeout, capacity, input count, promise word or
acceptance rule is introduced.

## Adversarial module regressions

`RefusedCallAnalysisTest` checks failures from arraylength of an int,
empty-stack pop, category-2 dup, out-of-range local, undersized max_stack
and max_locals, fall-through and RET outside a subroutine; StackMapTable
disagreement after completed analysis; FLOAT and dead-code reasons; two
arraycopy sites before failure and an independent scalar row; a separate
valid class that is still lifted; and the unchanged tool failure for a
method not previously refused. Cyclic flow and legacy JSR/RET are positive
fixed-point controls. Assertions pin the exact ordered reason lists.
Two checkpoint expectations incorrectly put offset-bearing scan reasons
before earlier call reasons; they were corrected to section 7's ordering,
without changing a product comparison or a fixture.

The resource regressions now use isolated JVMs: 3,000 forward switch
defaults with a 256 KiB stack, and 1,000 NOPs/max_locals=65,535 with a
32 MiB heap. Each first proves that ordinary analysis throws the intended
resource error, then checks the optional analysis returns no frames, and
then checks both document/block entry points preserve refusals and a
separate good class still lifts. The checkpoint's permissive stack test
could pass without reaching resource exhaustion; the final tests require
both catches. Child execution is bounded by the existing ten-second test
budget, with an eight-second process wait and forced cleanup on failure.

## Validation

Focused module command:
`./gradlew :frontend:lift:test --tests achates.lift.RefusedCallAnalysisTest --tests achates.lift.JdkCallsTest --tests achates.lift.VerifierTest --console=plain`.
First run: 33 tests, two incorrect reason-order expectations above failed;
all resource regressions passed. After correcting those expectations:
33 tests pass, build 7 s. The 14 new regressions take 1.552 s and the
seven JdkCallsTest invocations take 1.635 s. Full foreground acceptance command:
`./gradlew :frontend:lift:test :frontend:own:test :frontend:emit:test :frontend:cli:installDist --console=plain`
passed in 138.660 s: lift 495, own 404, emit 111 tests, zero failures/errors;
the emitter's one gate test (35 Lean wrappers) also passes. CLI installed.

Unchanged `bash tests/fixtures/review/M5-T2c/run.sh .` passed in 24.912 s:
216 checks, F2 evidence 10/10, F4 section-9 evidence 3/3. No update mode.

Foreground T0, without waiting for load, attempt 1: budget-only cut at
60.0/60 s. Gradle and Lean passed; fixture building was cut, and fixture
list/goldens/smoke never completed. Immediate attempt 2: passed 39.2/60 s.
All 1690 IR documents/manifests and 8730 Lean files compare equal; all
2571 affected smoke methods / 131700 rows pass, zero mismatches/errors.


### T0 attempt 1

```text
tier t0: step                                result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  3.1        -        -
gradle test (excluding deep, gate)           ok                 52.2     54.5      0.8
install the achates command                  ok                  0.3      1.7      0.4
achates fixtures lint                        ok                  0.6      1.3      0.8
achates fixtures build (--affected)          OVER BUDGET         0.7      0.7      1.0
lake build AchatesExec                       ok                  0.1     56.8      0.0
total                                        FAILED, over budget     60.0     60.0
make: *** [Makefile:19: t0] Error 1
```

### T0 attempt 2

```text
tier t0: step                                result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.9        -        -
gradle test (excluding deep, gate)           ok (memoized)       0.0        -        -
install the achates command                  ok                  0.2     56.0      0.3
achates fixtures lint                        ok                  0.5     55.7      0.8
achates fixtures build (--affected)          ok                  2.2     55.1      3.7
achates fixtures list                        ok                  0.9     52.9      1.1
golden IR and Lean of the fixtures (--affected) ok                  9.9     51.9     20.7
lake build AchatesExec                       ok (memoized)       0.0        -        -
achates diff --affected --profile smoke      ok                 21.0     42.0     37.9
total                                        ok                 39.2     60.0
```

Repair checkpoint committed as `2875e31d`; its hook T0 passed 22.5/60 s.
Triage owns the copy into docs/runs/M5.md (outside this role's allowlist).

### Repair commit hook T0

```text
tier t0: step                                result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.8        -        -
gradle test (excluding deep, gate)           ok (memoized)       0.0        -        -
install the achates command                  ok                  0.2     56.1      0.3
achates fixtures lint                        ok                  0.5     55.9      0.8
achates fixtures build (--affected)          ok                  1.9     55.3      3.6
achates fixtures list                        ok                  0.8     53.3      1.1
golden IR and Lean of the fixtures (--affected) ok                  2.6     52.4      4.3
lake build AchatesExec                       ok                  0.1     58.1      0.0
achates diff --affected --profile smoke      ok                 12.0     49.7     23.3
total                                        ok                 22.5     60.0
```

## Remaining acceptance and one foreground gate

After the repair checkpoint, ran the remaining non-activation acceptance
commands without update mode:

| Command | Result | Wall seconds |
| --- | --- | ---: |
| `bin/achates fixtures lint` | 1160 valid files, zero errors; 336 waiting parts retained | 1.209 |
| `bin/achates fixtures golden` | 1690 IR documents, 1690 manifests, 8730 Lean files equal | 5.314 |
| `bin/achates evidence --all` | 1690 stored results equal; 10927/10927 methods pass; 8944 differential results read | 43.146 |

One foreground `make gate` on `2875e31d`: **FAILED only over budget,
605.7/600 s, make exit 2**. Every completed step passed and no completed
review set exceeded its CPU cap. The full Gradle build passed in 72.8 s;
determinism passed. The four budget cuts were the generated-code build,
review/M2-T6a, review/M4-T8e and review/M2-T2b. No failing assertion or
comparison appeared in the recorded gate output. The fixed budgets,
counts, caps, fixture visibility and review comparisons were unchanged.
The gate was not rerun, following the explicit budget-only rule.

No final row: full goldens, JDK closure, check-roles, quick conformance,
quick differential, near-miss quick, evidence and the review sets below.
Some may have been queued/running at cancellation; none is counted as a
passing gate step. Standalone acceptance already supplies full goldens
and evidence; the direct M5-T2c set passed before T0. `make check-roles`
passed once alone after the gate (the staged role check also passed before
the repair commit).

Review sets without a final gate row (52): M0-T3b, M0-T4, M0-T5, M0-T6, M1-S1, M1-S2, M1-T1a, M1-T1d, M1-T2, M1-T3, M1-T4b, M2-S1, M2-T1a, M2-T1c, M2-T1d, M2-T1e, M2-T2a, M2-T3a, M3-S1, M3-T11, M3-T16b, M3-T18, M3-T1a, M3-T1c, M3-T2, M3-T3a, M3-T6, M4, M4-F2, M4-F4, M4-T15a, M4-T15b, M4-T16b, M4-T16c, M4-T16d, M4-T1a, M4-T1c, M4-T1d, M4-T1e, M4-T2a, M4-T3a, M4-T3b, M4-T6, M5-F4, M5-T1-f2, M5-T1a, M5-T2a, M5-T2b, M5-T2c, M5-T2d, M5-diffmemo, M5-t0warm.

```text
tier gate: step                              result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.7        -        -
install the achates command                  ok                  0.2    597.6      0.3
achates fixtures lint                        ok                  0.6    595.9      0.8
achates fixtures build                       ok                  2.8    595.2      3.5
achates fixtures list                        ok                  1.2    592.3      1.2
no forbidden keyword in AchatesExec          ok                  0.0    591.1      0.0
mutation runner self-test                    ok                  3.0    591.0      4.7
make check-promise                           ok                  0.0    588.0      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1    598.1      0.0
review fixtures: M2-T6a                      OVER BUDGET        38.3     38.2     20.8
build of generated code                      OVER BUDGET       403.2    403.2     36.1
review fixtures: M4-T8e                      OVER BUDGET        30.0     29.9      1.8
review fixtures: M2-T2b                      OVER BUDGET        56.2     56.2     23.2
gradle build                                 ok                 72.8    595.9      0.7
review fixtures: M1-T6                       ok                 40.6    402.7     38.1     1.06     35.9         0/0ms
review fixtures: M2-T3b                      ok                 64.0    266.0     44.0     1.00     44.0         0/0ms
review fixtures: M3-D2spike                  ok                 88.4    354.6     40.4     1.06     37.9         0/0ms
review fixtures: M3-R2                       ok                117.5    217.9     54.0     1.00     54.0         0/0ms
review fixtures: M3-T12                      ok                145.1    201.6     18.5     1.00     18.5         0/0ms
review fixtures: M3-T13a                     ok                 57.1    275.3     24.4     1.05     23.1         0/0ms
review fixtures: M3-T3b                      ok                 55.1    158.5     37.7     1.00     37.6         0/0ms
review fixtures: M3-T3c                      ok                 85.8    361.9     34.5     1.06     32.4         0/0ms
review fixtures: M3-T4a                      ok                105.4    264.3     51.5     1.00     51.5         0/0ms
review fixtures: M4-T2b                      ok                 48.0    403.0     34.9     1.06     32.9         0/0ms
review fixtures: M4-T4a                      ok                 61.5    100.3     36.1     1.07     33.7         0/0ms
review fixtures: M4-T4b                      ok                 72.7    103.2     39.5     1.07     36.9         0/0ms
determinism check (extract, lean twice, cmp) ok                138.5    403.1    146.8
coverage rule (achates coverage)             ok                  2.4    591.1      1.6
licenses of the public fixtures (achates licenses check) ok                  5.7    591.1      4.3
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at    197.0  took   3.4  cpu   2.2  factor 1.11
  at    220.5  took   2.9  cpu   2.1  factor 1.06
  at    243.4  took   2.7  cpu   2.1  factor 1.06
  at    266.1  took   6.0  cpu   2.2  factor 1.11
  at    292.1  took   6.9  cpu   2.1  factor 1.09
  at    319.0  took   3.9  cpu   2.3  factor 1.15
  at    342.9  took   3.6  cpu   2.1  factor 1.05
  at    366.6  took   3.0  cpu   2.1  factor 1.05
  at    389.6  took   2.4  cpu   1.9  factor 1.00
  at    412.1  took   3.3  cpu   2.0  factor 1.03
  at    435.4  took   3.3  cpu   2.1  factor 1.05
  at    458.6  took   3.2  cpu   2.0  factor 1.00
  at    481.8  took   3.6  cpu   2.0  factor 1.02
  at    505.5  took   3.6  cpu   2.1  factor 1.07
  at    529.0  took   4.0  cpu   2.1  factor 1.07
  at    553.1  took   4.1  cpu   2.1  factor 1.08
  at    577.2  took   4.0  cpu   2.2  factor 1.10
  at    601.3  took   1.9  cpu   2.2  factor 1.10
total                                        FAILED, over budget    605.7    600.0
make: *** [Makefile:21: gate] Error 1
```

## Handoff and task status

F4's implementation, throwing/termination audit, module regressions and
unchanged review section 9 are complete and committed. The component
acceptance, active lint/goldens/evidence and required T0 pass. The one gate
counts under its budget-only rule; its missing rows remain for the next
review/merge gate. No review document, fixture, golden, evidence result,
waiting line, promise, limit or governance file changed in this repair.

M5-T2c is **in progress**, ready for the last reviewer round (round 3),
then the plan's separate triage dry run and activation. Moving the whole
task to Done would skip those prerequisites and the activation's golden/
evidence changes, which the person's latest scope forbids here. No
activation or `AFFECTED=1 make deep` was run: step-5 acceptance follows
those prerequisites. This note records the implements/review range in
place of editing the expressly frozen review document. The operator
must obtain the round-3 verdict and arrange the triage step next.
