# M5-T2c round 4, step 4a: no analysis of a refused method

Builder-trusted, 2026-10-10, from `49800d18`. Scope is step 4a of
`plan/M5-tasks.md`, "Round 4", and decision "M5-T2c, the person's fourth
round and the closed form". M5-T2c remains under Tasks in progress. The
reviewer's step 4b, triage's dry run and the activation remain later steps.

## Implementation and text

Deleted `TypeAnalysis.analyzeRefused` and the attempted/result state of the
lazy lookup in `Lifter.candidates`. E2(3) reads only the completed,
cross-checked frames that step 3 supplies. When steps 1 or 2 refuse a caller,
there are no frames and every arraycopy site is unlinked, whatever its
operands. Section 7.1 adds UNKNOWN_EXTERNAL beside the caller's own reasons.
Scalar rows, whole-array fill and copyOf still need no analysis type.

The remaining E2(3) test is unchanged: the original instruction's stack
has at least five entries, a known null takes the other operand's type,
and the six one-dimensional primitive-array descriptors are compared
directly, with boolean and byte distinct. A type-row refusal retains
step 3's frames for this test. An unrefused method's failed analysis still
fails the tool under L12.

Inserted the two paragraphs specified by step 4a verbatim in L12's "The
verifier comes first" and section 7.2, E2 item 3. No promise word changes.

Step 4b2, builder-trusted, 2026-10-10: the final paragraphs in `docs/ir-spec.md` are now step 4b2's edits (a) to (c), word for word: L12 names L1's analysis and L38's separate flow (unchanged, routed to M5-T2-f1), N13 names the rule that a refused method is refused whether or not its class verifies, and E2 3 says "is not given the analysis (L12)"; no code, golden, fixture or test changes.

Moved the refused-caller tests from `JdkCallsTest` into
`RefusedCallAnalysisTest`, keeping the admitted JDK calls in `JdkCallsTest`.
The refused regressions now require UNKNOWN_EXTERNAL at every arraycopy:
MONITOR, FLOAT, EXCEPTION_HANDLER, reachable and unreachable calls in dead
code, cyclic flow, jsr/ret, malformed code and a StackMapTable disagreement.
The latter is also confirmed to be a class that HotSpot does not verify.
Every existing refusal remains; scalar calls in refused methods still link.
The two controls pin a step-3 IDENTITY refusal with two linked int-array
copies and an unrefused caller whose invalid analysis fails the run.

The resource tests retain the isolated JVMs and existing input sizes:
3,000 chained switch defaults on a 256 KiB stack; max_locals 65,535 with
1,000 nops on a 32 MiB heap. Each child first requires the intended
StackOverflowError or OutOfMemoryError from analysing that same method.
It then lifts the refused caller successfully. The parent compares the
complete canonical document bytes with its default-size JVM's document,
including both arraycopy reasons and the separately refused scalar method.
Both paths also preserve a lifted method in a separate valid class.

## API and pinned implementation inspected

Read the [ASM Analyzer API](https://asm.ow2.io/javadoc/org/objectweb/asm/tree/analysis/Analyzer.html)
and [JVMS SE 21 section 4.10](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-4.html#jvms-4.10).
Analyzer's returned array describes the state before each instruction,
including labels; unreachable instructions have null frames. Its declared
stack and local limits must be correct. These facts explain why E2(3)
indexes through Code's instruction-list map and checks the frame and stack
before reading operands. No frame is obtained from a failed analysis.

The published API is currently ASM 9.11. For the resource mechanisms,
inspected the pinned 9.10.1 jar using `javap -p -c`: Analyzer.analyze calls
findSubroutines at bytecode offset 226; findSubroutine recurses at switch
defaults (tableswitch offset 204, lookupswitch offset 300), and installs a
copy of Subroutine at each newly visited instruction. Subroutine's copy
constructor clones its localsUsed boolean array. Thus the existing switch
and wide-local inputs exercise the intended stack and heap errors even
before value analysis. The test deliberately invokes analysis only to
establish the attack; the product no longer invokes it on those callers.

## Earlier notes superseded

`m5-t2c-refused-callers.md`'s Rule and inspected APIs and Module coverage descriptions of
the lazy lookup, its operand types in scan-refused callers and the removed
UNKNOWN_EXTERNAL reasons are superseded by this closed form. Its B1
evidence refresh and historical run records remain historical facts.

`m5-t2c-f4-audit.md`'s Rule and repair describes the deleted optional
analysis boundary and its conversion of failures into no types; it is
superseded. Its Pinned source audit is historical: the optional wrapper,
failure swallowing and the legacy-subroutine analysis it discusses no
longer run in the product. In particular, termination there was no bound
on the superlinear work of N10. The historical validation tables are kept.
Step-3 resource dependence (N11) remains M5-T2-f1's separate scope.

## Validation

No fixture, golden or stored evidence result moved. The comparisons below
ran without `--update`. No gate, deep tier, review request or Done line is
part of this step. Wall times are recorded for the standalone commands;
Gradle's daemon CPU is not represented by the shell's client timing.

| Command | Result | Wall seconds |
|---|---|---:|
| `./gradlew :frontend:lift:test --console=plain` | 496 tests pass; RefusedCallAnalysisTest 18/18, JdkCallsTest 4/4 | 67.700 |
| `bin/achates fixtures lint` | 1,215 files valid, 0 errors; 462 waiting parts retained | 5.987 |
| `bin/achates fixtures golden` | 1,690 IR documents, 1,690 manifests and 8,730 Lean modules all equal | 23.150 |
| `bin/achates evidence --all` | 10,927/10,927 methods pass; all 1,690 stored results equal; 8,944 differential results read | 84.468 |
| `bash tests/fixtures/review/M5-T2c/run.sh .` | Expected exit 1: 216 ok, six failed checks only in sections 8 and 10 | 31.996 |

The initial lift-test run (78.845 s) had two failures in the rewritten
test's expectations, under javac and ECJ: the float caller has the float
descriptor and both float instructions as separate FLOAT reasons. The
expectations now pin all three plus UNKNOWN_EXTERNAL in bytecode order,
and the handler reason follows the call by offset. All other tests on
that run passed, including the resource tests and both step-3 controls.
The final full run also confirms HotSpot rejects the StackMapTable case.

The unchanged review set has exactly these failed checks, as step 4a
expects; every other check passes, including section 9's 3/3 evidence:

- Section 8: F2's aggregate evidence assertion, 10 judged, 3 pass and 7
  fail. The seven refused arraycopy callers now also have UNKNOWN_EXTERNAL.
  Its scalar/fill controls keep their own reasons alone and pass.
- Section 10: DeepDefaults under the set's JVM, `-Xint` and `-Xss16m`,
  and WideLocals under `-Xmx512m`: each old assertion expects MONITOR alone;
  each actual record has MONITOR and UNKNOWN_EXTERNAL for arraycopy.
- Section 10: WideLocals under `-Xmx64m` has the same two reasons. The
  old assertion accepts only no document or MONITOR alone, so it fails.
  DeepDefaults's full-document byte comparison across the three options
  passes unchanged.

These are old assertions that step 4b brings to the new text. No review
fixture, header, set script or review document was edited here.

### First foreground T0: every step ok, only over its CPU budget

`make t0` exited 2 with wall 160.0 s within the unchanged 180 s wall limit,
but judged CPU 249.2 s / 120 s share (two container CPUs, factor 1.00).
Every step finished and passed; the smoke differential passed all 2,571
methods / 131,700 rows, with no mismatch, failure or error. The repository
fast test step ran cold (119.0 s wall). Host 1-minute load was 11.59 while
that step ran and fell to 7.73 before the fixture and smoke steps.
CLAUDE.md's T0 budget-only rule requires a passing retry after the host's
1-minute load is low; no budget, resource limit, input or comparison changes.

```text
tier t0: step                                result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  2.3        -        -
gradle test (excluding deep, gate)           ok                119.0    173.4      0.9
install the achates command                  ok                  0.4     53.6      0.4
achates fixtures lint                        ok                  0.6     53.2      0.8
achates fixtures build (--affected)          ok                  2.5     52.5      3.6
achates fixtures list                        ok                  0.9     50.0      1.1
golden IR and Lean of the fixtures (--affected) ok                  3.2     49.0      4.3
lake build AchatesExec                       ok                  0.2    175.5      0.0
achates diff --affected --profile smoke      ok                 25.4     45.8     30.1
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=200000 100000
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at      0.0  took   2.0  cpu   1.9  factor 1.00
  at    160.0  took   1.7  cpu   1.8  factor 1.00
total FAILED, over budget wall=160.0 budget=60 limit=180.0 C=249.2 f=1.00 judged=249.2 Q=200000/100000 S=120.0 (wall over the budget)
```


### Final foreground T0

Waited while the 1-minute load fell to 2.51, then ran the same `make t0`
in the foreground: exit 0, wall 27.9 s, judged CPU 38.4 s / 120 s share,
factor 1.00. The fast tests are memoized from the successful cold run;
all fixture comparisons and all 2,571 smoke methods / 131,700 rows still
pass. Nothing was hidden, moved, updated or omitted for either T0 run.
The role-path and whitespace checks also pass before the commit.

```text
tier t0: step                                result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  2.0        -        -
gradle test (excluding deep, gate)           ok (memoized)       0.0        -        -
install the achates command                  ok                  0.2    174.4      0.3
achates fixtures lint                        ok                  0.6    174.1      0.8
achates fixtures build (--affected)          ok                  2.2    173.4      3.6
achates fixtures list                        ok                  0.9    171.1      1.1
golden IR and Lean of the fixtures (--affected) ok                  3.2    170.2      4.4
lake build AchatesExec                       ok                  0.1    176.6      0.0
achates diff --affected --profile smoke      ok                 14.6    166.9     22.2
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=200000 100000
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at      0.0  took   1.2  cpu   1.7  factor 1.00
total ok wall=27.9 budget=60 limit=180.0 C=38.4 f=1.00 judged=38.4 Q=200000/100000 S=120.0
```
