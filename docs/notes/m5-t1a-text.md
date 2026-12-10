# M5-T1a: constants text after step 0, round 6

Builder-trusted, 2026-10-09, branch M5-T1a, starting at `c21d594f` after `64f91b0f`. No merge of main. This text implements the fifth redesign of "Task 1: the design" in `plan/M5-tasks.md`. It merges after M5-T1-f2, whose class-file reader rules it cites. Runtime and fixture verdicts are unchanged; M5-T1b/c implement the consumers and M5-T1d activates extraction.

## 1. Sources inspected and the words they establish

- [JVMS 21, 4.10.1](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-4.html#jvms-4.10.1): optional verification fail-over applies only at 50.0. R6-N1's measured 50.1 fail-over is HotSpot leniency, not that option. `ir-spec.md` L38.4 therefore refuses **major 50, every minor**. M5-T1-f1 must keep that distinction for L12 too; the optional promise wording about a verifier choice at 50.0 cannot cover 50.1 and above.
- [JVMS 21, 5.4.3.2 and 5.4.4](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-5.html#jvms-5.4.3.2): the field is identified by name and descriptor; access can resolve a nest host. L38.1 cites L19's strict access check, with the reference naming D, and reads no nest attribute or superclass. R6-N2's cost belongs there: on modern JDK output, 10 of 143 in-form table reads need nestmates, even though none of the architect's other measured populations did. No coverage widening is made here.
- [JVMS 21, 5.5](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-5.html#jvms-5.5): initialization sets ConstantValue scalars, initializes the superclass and the relevant superinterfaces, and includes the assertion-loader query before the initializer. D2 leaves only Object; D3 can observe no assertion answer. The round-6 correction is retained: the query's possible effect was established by the spec/API reading, not a measurement that HotSpot actually makes it.
- [JVMS 21, multianewarray](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-6.html#jvms-6.5.multianewarray): component counts contribute products at every allocated dimension, and a zero count creates no later dimensions. L38.3 counts the exact prefix-product sum. A partial allocation can fit the grammar but produce null rows, which the value walk refuses.
- [RuntimeMXBean.getInputArguments](https://docs.oracle.com/en/java/javase/21/docs/api/java.management/java/lang/management/RuntimeMXBean.html#getInputArguments()): it excludes main arguments and may draw from command-line, environment and configuration inputs. The specific pinned HotSpot expansion of options files is round 4's measurement; this note measures the ordinary launchers below.
- [MethodHandles.Lookup.findStaticGetter](https://docs.oracle.com/en/java/javase/21/docs/api/java.base/java/lang/invoke/MethodHandles.Lookup.html#findStaticGetter(java.lang.Class,java.lang.String,java.lang.Class)): lookup takes both field name and field type. L38.4 uses a private lookup in D and no enumeration of unrelated fields.
- [Lean reference, subtypes](https://lean-lang.org/doc/reference/latest/Basic-Types/Subtypes/), and the pinned `lean/AchatesExec/Java/Array.lean`: JArray is a list with a length proof, erased at runtime. Finite literals are ordinary definitions; only their list length is proved with kernel `decide`. There is no runtime operation to seal.

## 2. Choices left to the text

The plan assigns the reason codes, IR record, sharing decision, N and naming to M5-T1a. The four new extraction codes are `CONSTANT_VERSION`, `CONSTANT_NAME`, `CONSTANT_ALIAS` and `CLINIT_SIDE_EFFECT`; null uses `NULL_ELEMENTS`. All are at the reading getstatic with no detail; VM failures are tool failures. L38.5 orders the checks.

The optional `constants` member uses field triples and flat postorder array nodes. This avoids deeper JSON nesting and permits validating references before traversal. Each node is written once. Shared rows or candidate fields sharing an array are refused, not expanded. A batch uses one fresh D-only loader/thread for all candidate fields of D so cross-field identity is actually visible. Only constants referenced by lifted methods survive into the document.

Ownership adds read-only S(F) roots and keeps all reference stores, returns and direct/callee writes from those roots refused. A read-only helper is permitted only if its transitive closure reads **no reference-valued static**, a deliberately conservative guard for unshared(p), point 2. The approved constant assumption fixes values, not a separately promised identity relation between different tables after an outside writer before entry. No new promise word or same-behavior rule is needed. A helper with no static reference reads and no write to the frozen argument cannot observe sharing by mutation; the existing borrowing rules prevent its reference escaping. This is the read-only call argument already used for overlapping arguments in ownership 5.1.

The raw IR keeps static slots in the ordinary heap: repeated loads see the same object and a store through a reference changes it. The frozen value is the **ownership model** after those stores have been ruled out; the constants record does not silently remove raw IR aliasing.

The constants namespace is `«#constants»`, with three separate UTF-8 hex components in each name. Thus every D5 name has an injective ASCII spelling, including supplementary characters that the ordinary method-name whitelist excludes. A package without a constant keeps its existing source byte for byte. `Naming.lean` was elaborated successfully with a supplementary Deseret letter, the same field name at two descriptors, and an emoji name, using this exact hex encoding and rooted references.

## 3. N = 1024: Lean cost and extraction memory

Each probe below was run once with `lake env lean <file>` from `lean/`, on the pinned Lean 4.34.1, with ordinary heartbeats and only `maxRecDepth 16384`, the existing Funs setting. Files and raw JSON measurements are in `docs/notes/m5-t1a-text/`. No budget or input count was raised.

| Probe | Value at the bound | Result | Wall s | CPU s | Peak RSS upper bound KiB |
|---|---|---|---:|---:|---:|
| BoundInt | 1024 maximal positive JInt literals, length by decide | exit 0 | 1.579 | 0.984 | 665948 |
| BoundLong | 1024 maximal positive JLong literals, length by decide | exit 0 | 1.210 | 0.973 | 665948 |
| BoundRows | 1024 separately constructed empty rows inline, all length proofs | exit 0 | 14.743 | 13.634 | 730520 |
| BoundNodes | the emitted form: 1024 empty node definitions, parent references each once | exit 0 | 5.874 | 4.332 | 738756 |

`resource.getrusage(RUSAGE_CHILDREN)` measures CPU and RSS. For the first three, RSS is the running high-water mark of the Python measurement process's children, so the second row is an upper bound, not an independent exact maximum. BoundNodes used a fresh measurement process. Inline BoundRows is intentionally more costly than the named-node form the text chooses. These measurements are elaboration plus kernel checking, not a generated package's C compilation or a gate budget prediction.

The longest initializer has at most 65535 code bytes. An allocation plus its constant push occupies at least three, so 21845 outer allocation instructions is a conservative bound. At N = 1024, at most 22869 arrays can be created, including empty arrays. With a conservative 32-byte header and 8-byte element slots, the array storage bound is 740000 bytes, before input-size metadata and the identity map. `Memory.java` actually allocated 22868 empty long arrays and one long[1024] under `-Xmx512m`, successfully; `java-memory.txt` records the 518979584-byte heap limit. The raw arrays use well below 1 MiB, far inside that smallest measured test-worker heap. Class metadata, field descriptors and candidates remain bounded by D's bytes; no claim is made that an arbitrarily huge class file must fit a fixed heap. A residual VM allocation failure stops the tool, as L12's does.

The six initializers in the recorded corpus allocate at most eight elements, so this fixed N loses none of them. The bound is an acceptance limit, not time-based extraction fuel. The maximum-frame and D-only loader measurements are the earlier redesign notes and the reviewer's rounds; they are not rerun here.

## 4. Actual launcher input arguments

`Launch.java` prints RuntimeMXBean arguments then delegates to the real CLI main. A scratch JAVA_HOME wrapper appends only that measurement class to the class path and substitutes its delegating main; it changes no JVM input option. The installed CLI start script was run in its plain form, with the gate's short-JVM JAVA_OPTS, and with the reviewers' representative processor/stack/heap and inputs/steps options. Results are `cli-inputs.txt`:

- Plain CLI: no input argument; max heap 1879048192 bytes.
- Gate CLI: `-XX:TieredStopAtLevel=1`, `-XX:+UseSerialGC`, `-XX:-UsePerfData`; max heap 1816461312 bytes.
- Representative reviewer CLI: `-XX:ActiveProcessorCount=1`, `-Xss64m`, `-Xmx3000m`, `-Dinputs=1`, `-Dsteps=1`; max heap 3040870400 bytes.

The task's prior launcher reading also names Xss256m and Xmx3500m; the same explicit quantity forms cover them. Their numeric values cannot add platform classes or load program code.

`InputArgumentsTest.java` and `inputs.gradle` are measurement sources **under notes**, not product tests. The init script adds that source directory to the selected workers and runs only that probe. The lift worker ran once (20 s Gradle invocation), then the structure/own/emit/cli workers once together (8 s). These are actual RuntimeMXBean readings, not inferred from Gradle's settings; `lift-inputs.txt` and `worker-inputs.txt` keep them. The ordinary acceptance and gate do not use the init script.

All workers use the three short-JVM options, `-Xmx512m`, UTF-8, country US, language en, empty variant, assertions enabled, the Gradle tmpdir property and the module's named path properties. The measured names are written one by one in L38.4: spec; lift's two review paths; structure's two review paths; ownership, reserved names and golden IR; emitter's m2 and Lean paths and its regenerate flag; CLI's Lean path. Structure deepTest's `achates.repo` is added from its declared PathProperties provider. Values of these application properties do not configure a JVM class loader or platform module. No property-prefix wildcard is permitted. A future launcher with another option fails until its form has been inspected and added in a trusted change.

## 5. Acceptance and gate

Acceptance: `./gradlew :frontend:ir:test :frontend:own:test :frontend:emit:test --console=plain`, exit 0, **192.076 s wall**, `BUILD SUCCESSFUL in 3m 11s`; 97 tasks, 5 executed, 2 from cache, 90 up-to-date. The record shapes in 2.7 also parse as JSON, the new naming probe builds, and `git diff --check` is clean. One `make gate`, foreground and waited for: **exit 2, FAILED only over budget, 625.1/600 s** (wrapper wall 625.247 s). Every completed step is ok; no set was over a CPU cap. Host load (1 minute) was 22.01 at start and 25.42 at end, with observed samples above 32 during the run. By AGENTS.md and decision "M2-over-budget", this counts and is **not rerun**. The operator's merge gate must be green.

The budget cut `build of generated code` and `review fixtures: M2-T3b`, recorded as OVER BUDGET with zero elapsed. No row was reached for the goldens, check-roles, determinism, quick conformance/differential, evidence, near-miss checks, or the remaining review sets. The first trial's runtime and proof build and Gradle build passed; this does not claim that the unrun steps passed.

```text
tier gate: step                              result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                 12.5        -        -
install the achates command                  ok                  8.3    571.8      0.4
achates fixtures lint                        ok                 16.7    534.7      0.8
achates fixtures build                       ok                 73.7    517.9      4.1
achates fixtures list                        ok                 29.7    444.2      1.2
no forbidden keyword in AchatesExec          ok                  0.7    413.5      0.0
mutation runner self-test                    ok                 36.3    411.8      3.8
make check-promise                           ok                  0.4    375.4      0.0
lake build AchatesExec AchatesProof conformance ok                213.5    587.1     51.6
build of generated code                      OVER BUDGET         0.0      0.0      0.0
gradle build                                 ok                479.2    534.7      1.1
review fixtures: M2-T3b                      OVER BUDGET         0.0      0.0      0.0
coverage rule (achates coverage)             ok                 33.4    413.9      1.6
licenses of the public fixtures (achates licenses check) ok                 46.0    413.6      4.2
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at    614.1  took   5.6  cpu   2.0  factor 1.00
total                                        FAILED, over budget    625.1    600.0
```

The builder-trusted allowlist supplies `docs/notes/**` for this run record, not `docs/runs/**`. `make check-roles` and the staged builder-trusted path check passed. The first `make t0` at load 20.52 was cut only at its budget (62.2/60 s): Gradle OVER BUDGET, Lean ok. Per AGENTS.md, that is not an unrelated task failure. The same foreground Gradle command, `./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`, then passed in 191.805 s, completing its cold work without changing tests, files for the hook, counts or budgets. Once the 1-minute load dropped below 8, `make t0` passed, **10.1/60 s, exit 0**, wrapper 10.143 s, load 6.23 at start and 5.89 at end. The hook must run it again before this commit is accepted.

```text
tier t0: step                                result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  2.0        -        -
gradle test (excluding deep, gate)           ok                  1.2     56.5      0.7
install the achates command                  ok                  0.3     54.6      0.3
achates fixtures lint                        ok                  0.7     54.3      0.8
achates fixtures build (--affected)          ok                  0.9     53.5      1.0
achates fixtures list                        ok                  1.0     52.6      1.2
golden IR and Lean of the fixtures (--affected) ok                  0.8     51.6      1.0
lake build AchatesExec                       ok                  0.1     57.9      0.0
achates diff --affected --profile smoke      ok                  0.5     50.7      0.6
total                                        ok                 10.1     60.0
```

Commit `d062e9ac` accepted the text and review request: its pre-commit hook ran `make t0` and passed, **10.7/60 s**. This verification note is committed separately; its hook must pass too.
