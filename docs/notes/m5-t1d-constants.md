# M5-T1d: constants lifter, steps 1 and 2

Scope: `plan/M5-tasks.md`, M5-T1d steps 1 and 2; no activation, reviewer fixtures, promise change, or affected deep run in this session. Started from `d6656346`, claimed at `32d1fb89`, then merged the approved heads of M5-T1b and M5-T1c in the operator-authorized order. Their affected deep checks remain their own M5-T8-dependent acceptance.

## APIs and specification inspected

- [JVMS 21 §5.4.3.2](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-5.html#jvms-5.4.3.2): field resolution matches both name and descriptor, and can search interfaces/superclasses. L38.1 deliberately uses only a field declared by the reference owner and the strict access rules of L19. It never consults a nest host or a supertype for that decision.
- [JVMS 21 §6.5, multianewarray](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-6.html#jvms-6.5.multianewarray): each count is popped; a zero count prevents allocation of subsequent dimensions; fewer dimensions than the descriptor are legal. The extraction grammar therefore counts allocated *elements*, not counts or leaf elements: sum of prefix products in natural numbers. Negative counts fail even after zero. Partial allocation is checked subsequently for null reference elements.
- [JDK 21 Lookup.findStaticGetter](https://docs.oracle.com/en/java/javase/21/docs/api/java.base/java/lang/invoke/MethodHandles.Lookup.html#findStaticGetter(java.lang.Class,java.lang.String,java.lang.Class)): the lookup receives the declaring class, field name, and exact field type. It requires a static field and initializes its declaring class on invocation. The implementation does not enumerate reflective fields, so an unused class-typed field cannot force a class-path load. A failed lookup of any batch field rejects the entire batch.
- [JDK 21 Thread constructors](https://docs.oracle.com/en/java/javase/21/docs/api/java.base/java/lang/Thread.html): the five-argument constructor can suppress inherited thread locals. Stack size is a platform-dependent request, so the before-use largest-frame measurement checks that the pinned JVM supplies the required capacity; `join` publishes the worker result. The worker explicitly uses the platform context loader.
- [ASM ClassReader.getItem](https://javadoc.io/static/org.ow2.asm/asm/9.7/org/objectweb/asm/ClassReader.html#getItem(int)): the returned offset is one byte past the constant-pool tag. `Code` reads the tag at `item - 1`; an absent entry is a tool failure.
- Existing `Code` and its notes (`docs/notes/ir-offsets.md`): ASM normalizes `wide`, short local instructions, both wide ldc encodings and wide goto. D3 consequently reads the actual opcode and raw pool tag alongside the existing offset/ASM cross-check, rather than inferring the encoding from a tree node's payload.
- L38.4 and `docs/notes/m5-t1a-text.md`: loader isolation is separate from L12, the thread has 8 MiB stack, there is no wall timeout, every actual JVM input argument must fit the closed list, and VM failures are tool failures with the reading method's id.

## Implementation

`ConstantGrammar` checks every method named `<clinit>` and every real instruction, including unreachable code. It requires code and no handlers, forward branch/switch targets, the exact closed instruction grammar, raw ldc opcode/tag correspondence, no wide instruction, constant adjacent nonnegative allocation counts, no entry into the count sequence or allocation, and each initializer's natural-number element sum at most 1024. It neither runs nor models an initializer.

`ExtractedConstants` makes the L38 decisions in their specified order. A run owns one cache per declaring class. Each successful D3/name candidate triggers the fixed batch of all static final fields with supported descriptors, in UTF-8 triple order. Major 50 is refused before definition, for every minor version. Neither other refusal reasons of the method nor later closure/structuring/pruning change the batch.

`ConstantExtraction` uses a loader with precisely one program definition (D) and the platform loader as parent, then starts a fresh 8 MiB thread without inherited thread locals. It initializes D, resolves each getter by name and descriptor, reads all batch fields, and walks them there. Ordinary load/verify/init/read failures reject the batch with CLINIT_SIDE_EFFECT. VM failures are found through wrappers and become LiftFailure; interrupted waiting also becomes LiftFailure, preserving the interrupt. Before first use, it checks the expanded JVM input arguments, L12's verifier measurements, and a generated initializer whose declared max_stack and max_locals are 65535 on the same thread/loader/getter path.

`ConstantValues` constructs an identity graph once, retaining child edges and root incoming edges. Each field's reachability is traversed without shared-graph expansion; a repeated identity attributes CLINIT_SIDE_EFFECT to every reaching root, and a null root or reachable null element attributes NULL_ELEMENTS. Both reasons survive when both occur. Only successful trees are rendered, iteratively, in index-order postorder, at exact descriptor widths. Equal content with different identity is accepted. Invalid/unwritable/unused fields still participate in batch checks.

The translator writes `assign(t, load static(key))` at the getstatic instruction, including a dropped result, with the instruction's source line and the key's access type. Only constants actually read by final lifted bodies/outlines survive into the document. The existing checker handles S(F), writes through calls, returns, and extracted_constants; no ownership or promise vocabulary changed.

## Module tests

The focused rule tests exercise ordered D1/D2 decisions, descriptors, non-final fields, class clauses, writer scan, fixed-batch/pruning, scalar widths, postorder, distinct identity, null-plus-sharing attribution, unwritable/unrequested sharing participants, 255-dimensional shared graphs, N and N+1, prefix products beyond 64 bits, zero prefixes, constant-count placement, forward targets, every excluded instruction family, raw pool tags/ldc encodings, getter failures, throwing initialization, major 50 minors, fresh thread state, wrapper VM errors and interrupted waiting.

`ConstantProbes` copies **program generators only**, not the second verdict reader, from `review/M5-T1a/tools/Probe5.java`. Test resources copy the design's program listings into this module. `ConstantDesignTest` pins their final L38/2.7 results, including the text-round AliasPair fixed-batch question. CF1/CF2/CF4 programs belong to M5-T1-f2 and are explicitly excluded from D1 test groups. New/generated and modern/inference-verifier differences, private/nestmate access, malformed third nest hosts, unusual field names and narrow ConstantValue values are covered.

`ConstantEnvironmentTest` launches real JVMs for Agent5 by -Xruninstrument (and observes its rewrite to 5), boot-classpath additions, module path/add-modules, unknown properties, verifier options, JAVA_TOOL_OPTIONS, @argfile and VMOptionsFile with a custom system loader. Each reaches the actual before-use check and must fail as a tool, with the reading method's id. A clean child extracts one constant. Separate interpreted and compiled loader probes use the original round-2 chains (1420 interfaces and 1560 superclasses), refuse unavailable supertypes, and extract the format's largest frame at caller depths 0 and 1000; LinkAsm demonstrates that the platform-parent loader cannot use the tool's own ASM classes.

## Runs and golden changes

`docs/runs/**` is not in builder-trusted's allowlist; triage should copy this T1 record to `docs/runs/M5.md`.

- Claim T0: PASS, wall 70.5 s, C = 37.5 s, f = 1.00, Q = 4, share = 240 s. Hook PASS, 16.2 s.
- Approved dependency merges: M5-T1b at `b0a442ee`, then M5-T1c at `ab45b45e`.
- `./gradlew :frontend:lift:compileJava`: PASS, 7 s.
- Focused ConstantsTest first run: 11 tests, one test error (the getter-failure probe used `<init>` rather than `<clinit>`). Corrected the probe; no production or comparison rule was relaxed.
- Focused ConstantsTest + ConstantDesignTest: PASS, 7 s.
- Full lifter suite first preparation: a test main method needed `throws Throwable`; corrected the declaration. Next run found the old mutable-counter expectation missing its read-site reason and a new bootstrap probe with too old a class-file version; corrected those tests.
- Final `./gradlew :frontend:lift:test :frontend:cli:installDist --console=plain`: PASS, 2m 22s. 489 fast tests and 8 gate tests (497 total), zero failures, errors or skips. Gate tests include real environment failures and original hierarchy/frame programs under interpreted and compiled JVMs.
- `bin/achates fixtures build --out build/fixtures`: PASS, 1690 built, 417 waiting parts, 0 errors. All 1628 compilations restored from the store. Initial golden attempt found missing build outputs; no goldens were written on that attempt.
- `bin/achates fixtures golden --update`: PASS, wall 95.32 s, user 48.15 s, sys 3.99 s. 1690 documents, 1690 manifests, 8450 Lean modules; 258 files changed.

### Step-2 golden list (one implementation/golden commit)

Exactly 86 units changed, each in IR, manifest and `Funs.lean` (258 paths). All 93 changed method records remain refused. Every IR delta is confined to `refused`; every Lean delta is confined to refusal comments. No executable Lean text, lifted method, class record, constant record, verdict fixture or waiting golden changed.

The removed reasons all are `UNSUPPORTED_INSN:getstatic` at the same read offsets/lines. For 79 methods they become `MUTABLE_STATIC` (non-final fields, including public JPF counters); for 6 methods they become `CLINIT_SIDE_EFFECT` (assertion-dependent initialization / effectful holder); for 8 methods the successful final table read contributes no reason and `STATIC_ARRAY_WRITE` remains. No independent reason changed.

Below are all changed unit paths relative to `tests/fixtures/expected/ir/`. Each names its same-stem manifest and Lean package's `Funs.lean` as well:

```text

ecj/java/ownership/OwnMutableStaticCounter.ir.json
ecj/java/ownership/OwnStaticArrayWrite.ir.json
ecj/java/ownership/OwnStaticArrayWriteLocal.ir.json
ecj/java/ownership/OwnStaticArrayWriteNested.ir.json
ecj/java/spec/UnsupAssert.ir.json
ecj/public/jpf-regression/ExGenSymExeFalse/ExGenSymExeFalse.ir.json
ecj/public/jpf-regression/ExGenSymExeTrue/ExGenSymExeTrue.ir.json
ecj/public/jpf-regression/ExSymExe10False/ExSymExe10False.ir.json
ecj/public/jpf-regression/ExSymExe10True/ExSymExe10True.ir.json
ecj/public/jpf-regression/ExSymExe11False/ExSymExe11False.ir.json
ecj/public/jpf-regression/ExSymExe11True/ExSymExe11True.ir.json
ecj/public/jpf-regression/ExSymExe12False/ExSymExe12False.ir.json
ecj/public/jpf-regression/ExSymExe12True/ExSymExe12True.ir.json
ecj/public/jpf-regression/ExSymExe13False/ExSymExe13False.ir.json
ecj/public/jpf-regression/ExSymExe13True/ExSymExe13True.ir.json
ecj/public/jpf-regression/ExSymExe14False/ExSymExe14False.ir.json
ecj/public/jpf-regression/ExSymExe14True/ExSymExe14True.ir.json
ecj/public/jpf-regression/ExSymExe15False/ExSymExe15False.ir.json
ecj/public/jpf-regression/ExSymExe15True/ExSymExe15True.ir.json
ecj/public/jpf-regression/ExSymExe16False/ExSymExe16False.ir.json
ecj/public/jpf-regression/ExSymExe16True/ExSymExe16True.ir.json
ecj/public/jpf-regression/ExSymExe17False/ExSymExe17False.ir.json
ecj/public/jpf-regression/ExSymExe17True/ExSymExe17True.ir.json
ecj/public/jpf-regression/ExSymExe18False/ExSymExe18False.ir.json
ecj/public/jpf-regression/ExSymExe18True/ExSymExe18True.ir.json
ecj/public/jpf-regression/ExSymExe19False/ExSymExe19False.ir.json
ecj/public/jpf-regression/ExSymExe19True/ExSymExe19True.ir.json
ecj/public/jpf-regression/ExSymExe20False/ExSymExe20False.ir.json
ecj/public/jpf-regression/ExSymExe20True/ExSymExe20True.ir.json
ecj/public/jpf-regression/ExSymExe21False/ExSymExe21False.ir.json
ecj/public/jpf-regression/ExSymExe21True/ExSymExe21True.ir.json
ecj/public/jpf-regression/ExSymExe9False/ExSymExe9False.ir.json
ecj/public/jpf-regression/ExSymExe9True/ExSymExe9True.ir.json
ecj/public/jpf-regression/ExSymExeArraysFalse/ExSymExeArraysFalse.ir.json
ecj/public/jpf-regression/ExSymExeArraysTrue/ExSymExeArraysTrue.ir.json
ecj/public/jpf-regression/ExSymExeGetStaticFalse/ExSymExeGetStaticFalse.ir.json
ecj/public/jpf-regression/ExSymExeGetStaticTrue/ExSymExeGetStaticTrue.ir.json
ecj/public/jpf-regression/ExSymExeTestClassFieldsFalse/ExSymExeTestClassFieldsFalse.ir.json
ecj/public/jpf-regression/ExSymExeTestClassFieldsTrue/ExSymExeTestClassFieldsTrue.ir.json
ecj/review/M4-T1c/FieldRules.ir.json
ecj/review/M4-T1c/Statics.ir.json
javac/java/ownership/OwnMutableStaticCounter.ir.json
javac/java/ownership/OwnStaticArrayWrite.ir.json
javac/java/ownership/OwnStaticArrayWriteLocal.ir.json
javac/java/ownership/OwnStaticArrayWriteNested.ir.json
javac/java/spec/UnsupAssert.ir.json
javac/public/jpf-regression/ExGenSymExeFalse/ExGenSymExeFalse.ir.json
javac/public/jpf-regression/ExGenSymExeTrue/ExGenSymExeTrue.ir.json
javac/public/jpf-regression/ExSymExe10False/ExSymExe10False.ir.json
javac/public/jpf-regression/ExSymExe10True/ExSymExe10True.ir.json
javac/public/jpf-regression/ExSymExe11False/ExSymExe11False.ir.json
javac/public/jpf-regression/ExSymExe11True/ExSymExe11True.ir.json
javac/public/jpf-regression/ExSymExe12False/ExSymExe12False.ir.json
javac/public/jpf-regression/ExSymExe12True/ExSymExe12True.ir.json
javac/public/jpf-regression/ExSymExe13False/ExSymExe13False.ir.json
javac/public/jpf-regression/ExSymExe13True/ExSymExe13True.ir.json
javac/public/jpf-regression/ExSymExe14False/ExSymExe14False.ir.json
javac/public/jpf-regression/ExSymExe14True/ExSymExe14True.ir.json
javac/public/jpf-regression/ExSymExe15False/ExSymExe15False.ir.json
javac/public/jpf-regression/ExSymExe15True/ExSymExe15True.ir.json
javac/public/jpf-regression/ExSymExe16False/ExSymExe16False.ir.json
javac/public/jpf-regression/ExSymExe16True/ExSymExe16True.ir.json
javac/public/jpf-regression/ExSymExe17False/ExSymExe17False.ir.json
javac/public/jpf-regression/ExSymExe17True/ExSymExe17True.ir.json
javac/public/jpf-regression/ExSymExe18False/ExSymExe18False.ir.json
javac/public/jpf-regression/ExSymExe18True/ExSymExe18True.ir.json
javac/public/jpf-regression/ExSymExe19False/ExSymExe19False.ir.json
javac/public/jpf-regression/ExSymExe19True/ExSymExe19True.ir.json
javac/public/jpf-regression/ExSymExe20False/ExSymExe20False.ir.json
javac/public/jpf-regression/ExSymExe20True/ExSymExe20True.ir.json
javac/public/jpf-regression/ExSymExe21False/ExSymExe21False.ir.json
javac/public/jpf-regression/ExSymExe21True/ExSymExe21True.ir.json
javac/public/jpf-regression/ExSymExe9False/ExSymExe9False.ir.json
javac/public/jpf-regression/ExSymExe9True/ExSymExe9True.ir.json
javac/public/jpf-regression/ExSymExeArraysFalse/ExSymExeArraysFalse.ir.json
javac/public/jpf-regression/ExSymExeArraysTrue/ExSymExeArraysTrue.ir.json
javac/public/jpf-regression/ExSymExeGetStaticFalse/ExSymExeGetStaticFalse.ir.json
javac/public/jpf-regression/ExSymExeGetStaticTrue/ExSymExeGetStaticTrue.ir.json
javac/public/jpf-regression/ExSymExeTestClassFieldsFalse/ExSymExeTestClassFieldsFalse.ir.json
javac/public/jpf-regression/ExSymExeTestClassFieldsTrue/ExSymExeTestClassFieldsTrue.ir.json
javac/review/M4-T1c/FieldRules.ir.json
javac/review/M4-T1c/Statics.ir.json
kotlinc/kotlin/ownership/OwnMutableStaticCounter.ir.json
kotlinc/kotlin/ownership/OwnStaticArrayWrite.ir.json
kotlinc/kotlin/ownership/OwnStaticArrayWriteLocal.ir.json
kotlinc/kotlin/ownership/OwnStaticArrayWriteNested.ir.json
```

The final gate and review handoff are recorded below.

### Spec example carried to L38

The full fast-module preparation failed only at `ObjectsExamplesTest`: `m4-refused` still expected the old generic getstatic refusal for its non-final counter/table. Derived its three read reasons from approved L38.2 (`MUTABLE_STATIC`, flags first), updated that one JSON example and its explanatory sentence, and regenerated the IR module's valid/invalid example resources. The source, bytecode offsets, comparisons and all other reasons remain unchanged. This is the same planned refusal transition as step 2's goldens, not a relaxation or promise change.

- Example/resource regeneration: `./gradlew -q -Pachates.t0=true :frontend:ir:test -Pregenerate :frontend:structure:test`, PASS. IR 159 tests and structure 306 tests, zero failures. Changed exactly the one valid resource and its three existing invalid derivatives.
- `bin/achates fixtures lint`: PASS, 1209 fixture files, 1209 valid, 0 errors, 417 waiting parts.

- Golden comparison after regeneration: PASS, wall 41.27 s, user 9.42 s, sys 0.92 s; all 1690 IR documents, 1690 manifests and 8450 Lean modules equal, zero missing/failures.

- Final normal fast-module preparation (`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`): PASS. It reran the modules affected by the spec and generated example-resource changes; all tests pass, including normal (non-regeneration) comparisons. Host load reached 49–52; no limits or counts changed.

### Implementation T0

One foreground `make t0`: PASS. Affected smoke: 2573 methods in 17 units; see exact output/table below. Host load rose above 60; no budget or wall limit was changed.

```text
tier t0: step                                result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  7.5        -        -
gradle test (excluding deep, gate)           ok                  5.1    160.6      0.7
install the achates command                  ok                  1.4    153.0      0.5
achates fixtures lint                        ok                  2.3    151.5      0.9
achates fixtures build (--affected)          ok                  9.0    149.2      4.0
achates fixtures list                        ok                  1.5    140.1      1.3
golden IR and Lean of the fixtures (--affected) ok                  9.7    138.5      4.4
lake build AchatesExec                       ok                  0.3    164.8      0.0
achates diff --affected --profile smoke      ok                123.3    128.6     46.6
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at      0.6  took   6.6  cpu   1.9  factor 1.00
total ok wall=177.3 budget=60 limit=180.0 C=66.3 f=1.00 judged=66.0 Q=4/1 S=240.0 (wall over the budget)
```


### Implementation commit and final gate

Implementation and the complete step-2 golden list were committed together at `823a46c6` (parent `ab45b45e`). Its foreground commit hook T0 passed:

```text
total ok wall=79.5 budget=60 limit=180.0 C=41.2 f=1.09 judged=37.6 Q=4/1 S=240.0 (wall over the budget)
```

Immediately before the single final foreground `make gate`, main was `c6e77bce` (`Merge M5-T8`); neither `Merge M5-T1b` nor `Merge M5-T1c` was present. The user-authorized conditional main merge therefore did not apply. The gate ran on `823a46c6`, without changes during the run.

Gate: **FAILED (make exit 2)** at `review/M1-S1`, 11 failures from the old static-read reason/scope rules. This is a semantic check failure, not a budget-only result: wall 1203.2 s, limit 1800 s, C/f 2006.8 s, Q 4, share 2400 s. The host's observed 1-minute load ranged roughly 60–103 during the review pool. No completed review set exceeded its CPU cap. It was not rerun.

Passed: full Gradle build, full Lean build (66 jobs), generated-package build (see gate output below), determinism (1690 IR documents, 1690 manifests, 8645 package files, all identical), quick differential (11509 methods in 1189 units, 2368665 rows, 11509 pass, zero errors/mismatches; 11507 memoized), and every other completed check in the table. The failure cancelled `review/M3-T12`, `M4-T16d`, `M4-T4a`, and `M4-T8e`. No final row for goldens, JDK closure, check-roles, quick conformance, evidence, near-miss, or the review sets listed below; their results are unreported, not inferred. The standalone golden comparison and lint already passed as recorded above.

Review sets without a final row: M0-T3b, M0-T4, M0-T5, M0-T6, M1-S2, M1-T1a, M1-T1d, M1-T2, M1-T3, M1-T4b, M1-T6, M2-S1, M2-T1c, M2-T1d, M2-T1e, M2-T2a, M2-T3a, M2-T6a, M3-S1, M3-T11, M3-T13a, M3-T16b, M3-T18, M3-T1a, M3-T1c, M3-T2, M3-T3a, M3-T3c, M3-T6, M4, M4-F2, M4-F4, M4-T15a, M4-T15b, M4-T16b, M4-T16c, M4-T1a, M4-T1c, M4-T1d, M4-T1e, M4-T2a, M4-T2b, M4-T3a, M4-T6, M5-F3a, M5-F4, M5-T1-f2, M5-T1a, M5-T1b, M5-T1c, M5-T2a, M5-T2b, M5-T2d, M5-T7b, M5-cpubudget, M5-diffmemo.

```text
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  5.9        -        -
install the achates command                  ok                  3.9   1779.6      0.4
achates fixtures lint                        ok                 14.6   1761.7      1.0
achates fixtures build                       ok                 51.8   1747.1      4.1
achates fixtures list                        ok                  8.0   1694.9      1.3
no forbidden keyword in AchatesExec          ok                  0.0   1686.6      0.0
mutation runner self-test                    ok                  9.4   1686.5      4.7
make check-promise                           ok                  0.0   1677.0      0.0
lake build AchatesExec AchatesProof conformance ok                121.4   1787.4     55.3
review fixtures: M1-S1                       FAILED (1)        104.6    727.6     30.5
gradle build                                 ok                232.9   1761.7      1.0
review fixtures: M2-T1a                      ok                 54.2    759.2     31.8     1.00     31.8         0/0ms
review fixtures: M2-T2b                      ok                 76.2   1333.5     31.5     1.00     31.5         0/0ms
review fixtures: M2-T3b                      ok                137.2    901.5     49.9     1.01     49.2         0/0ms
review fixtures: M3-D2spike                  ok                111.2    891.1     45.6     1.07     42.6         0/0ms
review fixtures: M3-R2                       ok                185.4   1076.8     49.8     1.00     49.8         0/0ms
review fixtures: M3-T12                      cancelled             -        -        -
review fixtures: M3-T3b                      ok                 60.5    763.9     39.2     1.00     39.2         0/0ms
review fixtures: M3-T4a                      ok                223.9   1256.7     53.3     1.03     51.5         0/0ms
review fixtures: M4-T16d                     cancelled             -        -        -
review fixtures: M4-T3b                      ok                 19.8    779.6      7.7     1.04      7.4         0/0ms
review fixtures: M4-T4a                      cancelled             -        -        -
review fixtures: M4-T4b                      ok                130.4   1032.5     41.6     1.00     41.6         0/0ms
review fixtures: M4-T8e                      cancelled             -        -        -
review fixtures: M5-t0warm                   ok                 19.2   1333.9      2.8     1.00      2.8         0/0ms
build of generated code                      ok                480.7   1334.8    374.4
determinism check (extract, lean twice, cmp) ok                256.6   1334.2    144.7
diff --profile quick, fixtures + generated   ok                126.1    853.8    142.6
coverage rule (achates coverage)             ok                  7.9   1686.7      1.7
licenses of the public fixtures (achates licenses check) ok                 17.3   1686.6      4.4
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at      0.3  took   6.1  cpu   1.9  factor 1.00
  at    466.1  took   3.1  cpu   1.8  factor 1.00
  at    489.3  took   4.1  cpu   1.8  factor 1.00
  at    513.5  took   5.1  cpu   1.9  factor 1.00
  at    538.6  took   6.8  cpu   2.0  factor 1.08
  at    565.5  took   6.3  cpu   1.9  factor 1.04
  at    591.9  took   6.5  cpu   2.0  factor 1.04
  at    618.5  took  11.2  cpu   2.0  factor 1.05
  at    649.8  took  10.4  cpu   2.0  factor 1.06
  at    680.2  took   8.4  cpu   1.9  factor 1.04
  at    708.7  took   7.1  cpu   2.0  factor 1.06
  at    735.9  took   6.3  cpu   1.9  factor 1.04
  at    762.2  took   5.9  cpu   1.9  factor 1.03
  at    788.2  took   5.5  cpu   1.9  factor 1.03
  at    813.7  took   6.5  cpu   2.0  factor 1.09
  at    840.4  took   5.8  cpu   1.9  factor 1.02
  at    866.2  took   7.9  cpu   1.8  factor 1.00
  at    894.2  took  11.4  cpu   1.9  factor 1.01
  at    925.6  took   4.0  cpu   2.0  factor 1.08
  at    949.7  took   5.8  cpu   2.0  factor 1.08
  at    975.5  took   6.3  cpu   2.1  factor 1.10
  at   1001.9  took   4.9  cpu   2.0  factor 1.07
  at   1026.9  took   5.2  cpu   1.9  factor 1.04
  at   1052.2  took   6.3  cpu   2.0  factor 1.08
  at   1078.5  took   3.5  cpu   1.9  factor 1.00
  at   1102.1  took   8.6  cpu   1.9  factor 1.03
  at   1130.9  took   7.7  cpu   1.9  factor 1.04
  at   1158.6  took   9.3  cpu   1.8  factor 1.00
  at   1188.0  took   4.8  cpu   1.8  factor 1.00
total FAILED wall=1203.2 budget=600 limit=1800.0 C=2006.8 f=1.00 judged=2006.8 Q=4/1 S=2400.0 (wall over the budget)
```

### Exact reviewer handoff

M5-T1d step 2 names the reviewer-owned sets that pin the old refusal; the gate adds `review/M1-S1` and its `review/M1-T1a/tools/Canon.java` dependency. `Goldens.java` still excludes getstatic from its later-milestone instruction scope; `Relift` retains the M1 generic refusal; `Canon` still validates the eight M1 reason codes. L38.2 prescribes MUTABLE_STATIC for these non-final fields, and L38.3 prescribes CLINIT_SIDE_EFFECT for UnsupAssert's effectful initializer. The golden deltas preserve every independent reason and offset. The planned reviewer step must update these readings from the text, retaining its comparisons and planted-fault checks. No reviewer fixture was edited by this builder.

```text
FAIL java/ownership/OwnMutableStaticCounter.java: ownership.OwnMutableStaticCounter#inc()V: refused, but the golden's M1 reasons [] are not the spec's [{"code":"UNSUPPORTED_INSN","detail":"getstatic","at":0,"line":23}]
FAIL java/ownership/OwnStaticArrayWrite.java: ownership.OwnStaticArrayWrite#bump(I)V: refused, but the golden's M1 reasons [] are not the spec's [{"code":"UNSUPPORTED_INSN","detail":"getstatic","at":0,"line":24},{"code":"UNSUPPORTED_INSN","detail":"getstatic","at":4,"line":24}]
FAIL java/ownership/OwnStaticArrayWrite.java: ownership.OwnStaticArrayWrite#write(II)V: refused, but the golden's M1 reasons [] are not the spec's [{"code":"UNSUPPORTED_INSN","detail":"getstatic","at":0,"line":22}]
FAIL java/ownership/OwnStaticArrayWriteLocal.java: ownership.OwnStaticArrayWriteLocal#viaLocal(I)V: refused, but the golden's M1 reasons [] are not the spec's [{"code":"UNSUPPORTED_INSN","detail":"getstatic","at":0,"line":21}]
FAIL java/ownership/OwnStaticArrayWriteNested.java: ownership.OwnStaticArrayWriteNested#write(III)V: refused, but the golden's M1 reasons [] are not the spec's [{"code":"UNSUPPORTED_INSN","detail":"getstatic","at":0,"line":20}]
FAIL java/spec/UnsupAssert.java: spec.UnsupAssert#check(I)I: refused, but the golden's M1 reasons [{"code":"CLINIT_SIDE_EFFECT","at":0,"line":19}] are not the spec's [{"code":"UNSUPPORTED_INSN","detail":"getstatic","at":0,"line":19}]
FAIL review/M4-T1c/FieldRules.java: review.FieldRules#viaStatic()I: the golden's record differs from the spec's at line 5:
FAIL review/M4-T1c/FieldRules.java: V-RSN-3 review.FieldRules#viaStatic()I /methods/0/refused/0/code: not one of the eight codes of section 7: MUTABLE_STATIC
FAIL review/M4-T1c/Statics.java: review.Statics#notDerived(Lreview/Cell;)V: refused, but the golden's M1 reasons [] are not the spec's [{"code":"UNSUPPORTED_INSN","detail":"getstatic","at":0,"line":42}]
FAIL review/M4-T1c/Statics.java: review.Statics#viaCast(Z)V: refused, but the golden's M1 reasons [] are not the spec's [{"code":"UNSUPPORTED_INSN","detail":"getstatic","at":0,"line":36}]
FAIL review/M4-T1c/Statics.java: review.Statics#writes(ZLreview/Cell;)V: refused, but the golden's M1 reasons [] are not the spec's [{"code":"UNSUPPORTED_INSN","detail":"getstatic","at":4,"line":28},{"code":"UNSUPPORTED_INSN","detail":"getstatic","at":17,"line":30},{"code":"UNSUPPORTED_INSN","detail":"getstatic","at":28,"line":31},{"code":"UNSUPPORTED_INSN","detail":"getstatic","at":40,"line":32}]
```

Continue with the planned reviewer step before round 1: `review/M2-T1c`, `M3-T3a`, `M4`, `M4-T1c`, plus `M1-S1`/`M1-T1a` from this gate, and any further consumers it finds. Check changed sets individually; do not repeat this completed whole gate. Round 1, triage's scratch dry run, activation goldens/evidence, constants waiting-line removal and affected deep remain later steps. The 9999-program scale step is NOT RUN. The scoped Done entry records only the user's authorized steps 1 and 2 and permits the review handoff; it is not the plan's activation result. Constants waiting entries remain in place.


### Handoff T0

One foreground `make t0`: PASS (54.8 s wall, C/f 13.9/240 CPU s). Only notes, review request and STATUS changed since HEAD; zero affected fixtures/differentials, lint still confirms 417 waiting parts. No limits or counts changed.

```text
tier t0: step                                result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  6.1        -        -
gradle test (excluding deep, gate)           ok                  8.4    159.1      0.7
install the achates command                  ok                  1.9    147.2      0.4
achates fixtures lint                        ok                  2.5    145.1      0.9
achates fixtures build (--affected)          ok                  4.7    142.5      1.1
achates fixtures list                        ok                  5.1    137.7      1.2
golden IR and Lean of the fixtures (--affected) ok                  2.9    132.4      1.1
lake build AchatesExec                       ok                  0.3    165.8      0.0
achates diff --affected --profile smoke      ok                  2.4    129.2      0.7
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at      0.2  took   7.5  cpu   1.7  factor 1.00
total ok wall=54.8 budget=60 limit=180.0 C=13.9 f=1.00 judged=13.9 Q=4/1 S=240.0
```
