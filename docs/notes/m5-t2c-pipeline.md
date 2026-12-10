# M5-T2c pipeline, steps 1 and 2

Scope: builder-trusted on M5-T2c from b9d9eabb. Waiting lines and task activation remain for steps 4 and 5.

## Inspected specifications

- [JVMS 21, 5.4.3.3 and 5.4.3.4](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-5.html#jvms-5.4.3.3): class-method resolution first checks the reference's class kind and then its exact name and descriptor. A Methodref to an interface, or InterfaceMethodref to a class, can fail independently of verification. E2 therefore checks invokestatic and Methodref; its approved public image rows supply access and resolution.
- [JVMS 21, invokestatic](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-6.html#jvms-6.5.invokestatic) and ir-spec 3.2.3: descriptor boundaries do not justify narrowing an arbitrary int argument before a call. The existing block-form range proof remains necessary for Z/B/S/C; the IR reader independently recomputes the greatest local invariant over all assignments, outlines and dead code included.
- [System.arraycopy API](https://docs.oracle.com/en/java/javase/21/docs/api/java.base/java/lang/System.html#arraycopy(java.lang.Object,int,java.lang.Object,int,int)): an equal source/destination identity has temporary-copy semantics. Ownership 5.2 admits only equal usable captured paths for that exception. Different paths still use the unchanged independence checks, including ordinary callers of lifted wrappers.
- [Files.newByteChannel](https://docs.oracle.com/en/java/javase/21/docs/api/java.base/java/nio/file/Files.html#newByteChannel(java.nio.file.Path,java.util.Set,java.nio.file.attribute.FileAttribute...)) and [CREATE_NEW](https://docs.oracle.com/en/java/javase/21/docs/api/java.base/java/nio/file/StandardOpenOption.html#CREATE_NEW): creation and the existence test are atomic. CREATE_NEW fails for an existing file or symbolic link, so it preserves a dangling link too; this avoids a prior exists-followed-by-write race. Other I/O failures propagate. The CLI builder step must use this preservation rule rather than its write-if-different policy.
- docs/jdk-model-closure.txt, ir-spec 7.2, ownership 5.2 and naming.md: 29 admitted rows, six range fills excluded; copyOf adds Math.min and System.arraycopy to its fixed body closure, and Long's two zero-count models add their corresponding Integer row. There is no application or initializer edge to infer in the pipeline.

## Implementation

JdkModels is the shared exact table of ids, descriptor types, runtime names, written parameter positions and fixed E3 dependencies. It grants no pattern-based admission. Each component prefers the document's method records over this table. The lifter uses original analysis frames to specialize arraycopy to one primitive array type, with a known null borrowing the other operand's type; no unique type leaves the call unknown. It stabilizes/materializes arguments, then adds array checks in parameter order.

The validator adds V-JDK-1/2 without introducing a schema node. Its guard walk includes nested assignments and outlines, and its range walk includes unreachable assignments. The checker treats rows as SCC terminals and substitutes fixed read/write shapes into the same caller effects as lifted methods. Only direct equal-path arraycopy bypasses the ordinary alias test. Fresh copyOf allocations use the existing allocation numbering and root resolution. Externals include fixed E3 dependencies and propagate through lifted cycles and dead calls; callees contain program targets only.

The emitter calls the sealed runtime definitions, converts proved narrow fill operands at the boundary, reads argument values before rebinding, and writes the sole destination back once. Imports are collected at translated model calls, in class-name order; there is no second IR traversal or extra import for a fixed E3 dependency. V-BODY-1 rejects statements after an unconditional return. A legal call after a guaranteed null failure still appears in generated text and needs its direct module, while its manifest retains the fixed body closure. No-JDK packages retain their existing five module texts. ExternalTemplate selects replaced absent keys from refused IR and rejected manifest reasons, sorts UTF-8 before code-point escaping, and emits only line comments. Emitted.writeTo uses CREATE_NEW for that file and preserves existing user copies, including dangling symlinks and earlier generated templates.

## Required other-role work

The production CLI writer frontend/cli/src/main/java/achates/cli/LeanPackage.java:write uses its own Map writer, not Emitted.writeTo. It currently overwrites a differing existing JdkExternal_Template.lean. The builder-trusted allowlist excludes frontend/cli. A builder step on this branch must implement the same CREATE_NEW/preserve rule in LeanPackage.write, test repeated CLI emission with a user file and an earlier generated file, and ensure roots/imports still exclude the template. This is a concrete remaining obligation, not a change to the promise or template selection.

Step 2's reviewer owns old pins and promoted review fixture headers in M2-T1a, M2-T1e, M2-T2b and M5-T2a. The test writer owns kotlin/spec/KtIntrinsicsCheckNotNull.kt's copyOfCall header (still REJECT UNKNOWN_EXTERNAL). The approved E2 model changes that method to ACCEPT; no builder edits its header. The UnsupMethodRef header covers the invokedynamic entry methods only; its synthetic/helper Math.abs model can change without changing those entry verdicts.

Constants have no IR node or static root in this starting tree. The JDK summaries expose every write, including zero-length calls, through the ordinary W substitution. T1d's future static-root integration must apply STATIC_ARRAY_WRITE there, transitively through wrapper W. No getstatic refusal is removed by this task; the source table itself cannot enter an accepted method yet. That cross-task check belongs to the dry run/activation once constants are available.

## Validation

Claim: make t0 passed 17.7/60 s after foreground Gradle warming; claim hook passed 15.3/60 s. A cold attempt exceeded only its 60 s budget with a passing Lean build. No budget changed.

Run outputs and final tables are recorded in m5-t2c-runs.md; triage must copy the T1 output to docs/runs/M5.md, which is outside builder-trusted's paths.
