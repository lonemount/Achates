# M5-T2c round-1 repairs: refused callers (F2) and evidence (B1)

2026-10-09, builder-trusted, starting at `7a076369` after the builder's
F1/F3/B3 repair `24a73a22` and the test writer's B2 header correction.
Scope: F2 in `frontend/lift`, its module tests, and B1's four stored
evidence files. `docs/reviews/M5-T2c.md` and fixture verdicts are unchanged.

## Rule and inspected APIs

`docs/ir-spec.md` section 7 separates the scan, unreachable-code refusal,
the block/type rows, and the callee judgement. Section 7.1 applies the
callee judgement to every method, refused or lifted. E2 in section 7.2
requires arraycopy's two operands to have one supported primitive-array
analysis type; a known null takes its type from the other operand. The
exception for refused callers belongs to L19(d)'s narrow-argument proof,
and does not remove E2's operand-type test.

The lifter now obtains the existing `TypeAnalysis` frames and StackMapTable
cross-check lazily when an admitted arraycopy site needs them. A separate
frame variable keeps this lookup local to the external link judgement.
It does not run step 3's type rows or translate a refused method, and it
does not change its scan/unreachable reasons. Repeated arraycopy sites use
one analysis. Analysis failures retain L12's tool-failure behavior; no
partial frames or descriptor-based guess supplies an external link.

Inspected [JVMS SE 21, 4.10.1.2](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-4.html#jvms-4.10.1.2):
primitive-array subtyping requires identical element types; null is
assignable to array types. Thus byte and boolean arrays remain distinct.
Inspected the pinned [ASM 9.10.1 sources](https://repo.maven.apache.org/maven2/org/ow2/asm/asm-analysis/9.10.1/asm-analysis-9.10.1-sources.jar),
`Analyzer.analyze` and `getFrames`, after consulting the
[published Analyzer API](https://asm.ow2.io/javadoc/org/objectweb/asm/tree/analysis/Analyzer.html)
(currently 9.11). Successful analysis returns instruction-list-indexed
frames, including labels, and null frames for unreachable instructions.
Consequently a reachable call before dead code can link, whereas a dead
arraycopy site supplies no unique operand type and remains unknown.

## Module coverage

`JdkCallsTest` compiles synchronized, float and handler callers under javac
and ECJ, and checks that admitted int-array copies retain only their own
refusal codes. Null source, null destination and primitive row operands
exercise analysis types rather than the Object parameters of arraycopy.
Mixed element types, nested arrays, both-null and Object-merged operands
keep MONITOR plus UNKNOWN_EXTERNAL. Version-49 assembler cases pin a
reachable copy followed by dead code, an unreachable copy, and an
InterfaceMethodref control. The existing tests still judge analysed JDK
calls, reference-kind failures and raw narrow arguments.

## B1: stored evidence refreshed last

After F2's module/reviewer checks and the already committed B2 correction,
built just the four named fixtures (1.588 s, four builds, no error), then
ran `bin/achates evidence --update` on those same four paths (5.883 s).
All 58 methods pass, with 51 differential results read. Exactly four
evidence files change, and exactly seven method entries within them:

| Stored result | Changed methods | Why |
|---|---|---|
| `javac/review/M2-T1a/Calls2` | `viaJdk(I)I`, `viaVia(I)I`, `cyc1(I)I`, `cyc2(I)I` | E2 admits Math.max and Math.abs. The wrapper and the mutually recursive pair then satisfy 7.1's closure. They are ACCEPTED, with passing diff+monitor evidence. |
| `assembler/review/M2-T1e/IrreducibleCaller` | `intCallee(I)I` | Math.abs links by E2. Only its UNKNOWN_EXTERNAL is removed; IRREDUCIBLE_CFG still rejects the method. |
| `kotlinc/review/M2-T2b/Nops` | `usesMaxOf(II)I` | Kotlin's maxOf calls the admitted Math.max row; ACCEPTED with passing diff+monitor evidence. |
| `kotlinc/kotlin/spec/KtIntrinsicsCheckNotNull` | `copyOfCall([I)I` | Arrays.copyOf([II)[I links by E2, as the B2 header now says; ACCEPTED with passing diff+monitor evidence. |

Read the complete evidence diff. No other method entry changes. This
refresh records the previously approved E2 behavior, not a new acceptance
rule from F2. A repeat on these paths without `--update` compares the four
stored results and passes.

## Validation

- `./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`: passed.
  Lift: 481 tests, no failures/errors; IR: 156; ownership: 404; emitter:
  111. `JdkCallsTest`: seven invocations pass, 2.725 s test time.
- `bash tests/fixtures/review/M5-T2c/run.sh .`: passed all 215 checks,
  33.995 s wall / 23.252 s user+system CPU. F2's CLI evidence check:
  10 judged methods, 10 pass, no pending/failing method. F1's two template
  preservation probes and all other unchanged checks pass.
- Scoped B1 update and comparison (comparison 2.491 s): 58 judged methods, 58 pass, no
  pending/failing method, 51 differential results read on each invocation.
- Foreground T0: passed 47.4/60 s after the budget-only cut and unchanged
  foreground warming recorded below. Role-path and whitespace checks pass.

This is the requested round-1 repair, with no new review request or gate
invocation. The existing gate records and rejected round-1 review remain
intact. Reviewer round 2 (including B3's mutation changed-lines pin), the
planned dry run and activation remain later steps of M5-T2c. No promise,
waiting line, fixture verdict, budget or input count changes.

### First foreground T0: budget-only cut

`make t0`, foreground, 61.0/60 s, make exit 2. Every completed step passes.
Host 1-minute load rose from 12.49 before the run to 22.66 after it. The
golden comparison was cut at the budget, and the affected smoke comparison
never started. No failing test or golden comparison was reported.

```text
tier t0: step                                result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  6.4        -        -
gradle test (excluding deep, gate)           ok                 10.6     45.6      0.8
install the achates command                  ok                  2.8     32.3      0.4
achates fixtures lint                        ok                  2.2     29.4      0.9
achates fixtures build (--affected)          ok                 19.4     27.2      3.9
achates fixtures list                        ok                  6.7      7.7      1.2
golden IR and Lean of the fixtures (--affected) OVER BUDGET         1.4      0.9      0.2
lake build AchatesExec                       ok                  0.4     53.1      0.0
total                                        FAILED, over budget     61.0     60.0
```

CLAUDE.md's T0 budget-only rule permits a retry after the host's load falls.
Before that retry, the unchanged affected golden comparison completed
alone in the foreground: 345.266 s wall / 57.075 s user+system CPU under
host load around 28 to 35. All 1,690 IR documents, 1,690 manifests and
8,730 Lean files equal the stored goldens; nothing is updated. The exact
unstarted T0 smoke command is then completed alone in the foreground:
`bin/achates diff --method all --affected --profile smoke`. No input,
comparison, file visibility or budget is adjusted.

That smoke invocation passes in 208.996 s wall / 64.011 s user+system
CPU: 2,571 methods in 15 units, all pass, 131,700 rows, zero mismatches,
failures, unmodeled methods or errors; 2,571 comparisons memoized. Its
selection is exactly T0's (2,571 of 11,515 methods), with no count/profile
override. Host 1-minute load is 26.75 at completion; waiting for it to
fall precedes the T0 retry.

### Final foreground T0

Waited for the 1-minute host load to fall from the mid-30s to 14.39, then
ran the same `make t0` in the foreground: passed, exit 0, 47.4/60 s.
Goldens remain equal (1,690 IR/manifest pairs and 8,730 Lean files), and
all 2,571 smoke methods / 131,700 rows pass with zero mismatches/errors.

```text
tier t0: step                                result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  2.8        -        -
gradle test (excluding deep, gate)           ok (memoized)       0.0        -        -
install the achates command                  ok                  0.5     53.7      0.4
achates fixtures lint                        ok                  1.1     53.1      0.8
achates fixtures build (--affected)          ok                  5.7     51.9      4.0
achates fixtures list                        ok                  1.7     46.2      1.3
golden IR and Lean of the fixtures (--affected) ok                  5.9     44.4      4.6
lake build AchatesExec                       ok                  0.2     57.0      0.0
achates diff --affected --profile smoke      ok                 25.3     38.4     25.7
total                                        ok                 47.4     60.0
```
