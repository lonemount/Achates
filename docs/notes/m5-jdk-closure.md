# M5-T2d: the pinned-JDK closure listing

2026-10-09, builder, branch `M5-T2d`. Implements E1/E3 of
`plan/M5-tasks.md`; the link rule and model admission belong to M5-T2a.

## Command and format

`bin/achates jdk-closure` writes the canonical UTF-8 listing.
`bin/achates jdk-closure --check` renders again and compares the bytes of
`docs/jdk-model-closure.txt`. Exit 0 means equal; exit 1 is
`JDK_CLOSURE_MISMATCH`; exit 2 is `JDK_CLOSURE_UNRESOLVED` (a pin, read,
classification or resolution failure). `--listing` selects the comparison
file; `--versions` selects the version pins. Neither changes the root table.
No command changes the reviewed listing or admits a model.

The file is sorted lexicographically, has LF endings and a final LF. Each
line is one fact. `root NN owner#name(descriptor)` gives the sorted E1
table. The 16-digit hexadecimal mask in `method`, `initialize`, `native`,
`throwable` and `opaque` facts says which roots contain that fact: bit N
belongs to root N. Shared closures are stored once. `throwable` facts name
the allocating method and class, with `error=true|false`. `summary NN`
counts distinct methods/native methods, Error allocation sites collapsed
by (method, allocated class), and all `athrow`, `invokedynamic` and
`monitorenter` instructions in the root's distinct method bodies. `opaque`
counts distinct opaque boundaries collapsed by (method, reason).
The instruction totals do not collapse repeated instructions.

The header records runtime version, vendor, class count and a SHA-256 over
all sorted jrt class paths and their bytes (including module descriptors).
The command checks the exact version/build and vendor pin first. Temurin's
`-LTS` packaging suffix is allowed after the pinned version/build. The gate
key includes the checkout, tool versions and the bytes of `lib/modules`,
so a changed image under an unchanged version label cannot replay a pass.

## Closure rules and boundaries

The index reads every module under `jrt:/modules`, not a classpath jar or
an allowlist of packages. ASM reads declarations first and method bodies
on demand. Class readers have an LRU cache of 128 classes and construct
only the requested method body; the full header index and graph remain complete. Graph keys are shared between
edges. These bounds keep the real-image probe within Gradle's unchanged
512 MiB test heap; they do not bound the closure or remove an input.

All bytecode, including handler bodies and unreachable branches, is read.
Static calls and static field instructions initialize the *resolved*
declaring class. `new` initializes its class. Each root's declaring class
is also initialized. Classes include their superclass and recursively
enumerated interfaces that declare non-abstract, non-static methods,
including private instance methods; initializing an
interface does not initialize its parents. These triggers follow
[JVMS 5.5](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-5.html#jvms-5.5).

Resolution searches class declarations/superclasses and eligible
superinterfaces, with Object's public instance methods for an interface
reference. Constructors stay in their named class. Special superclass
calls select from the caller's direct superclass. Signature-polymorphic
MethodHandle/VarHandle calls resolve to their native varargs declaration.
The reference rules are [JVMS 5.4.3.2–5.4.3.4](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-5.html#jvms-5.4.3.2)
and [invokespecial](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-6.html#jvms-6.5.invokespecial).

Virtual/interface calls include the resolved declaration and declarations
on every image subtype, plus inherited implementations and interface
defaults of each receiver. Per-receiver selection skips private and static
shadows while searching the superclass chain (JVMS 5.4.6). A final/private/static resolved method has no
override expansion. Array receivers use Object's declaration. The
expansion is conservative: it does not use receiver values, branch
conditions, abstract-class instantiability, package access or
maximal-default specificity to prune otherwise eligible declarations.
Thus a fact establishes membership in this conservative closure, not a
witness that a particular execution reaches it. This can refuse a root
that a path-sensitive analysis would admit; it cannot be used to ignore a
reported blocker.

String constants also include the implicit `String.intern` invocation
specified by [JVMS 5.1](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-5.html#jvms-5.1),
including string-valued bootstrap arguments.

Native declarations terminate bytecode traversal and are listed explicitly.
Their implementations are not inspected. Dynamic call sites and dynamic
constants are marked `opaque`; bootstrap method handles and handle-valued
arguments are followed for all handle kinds. They do not establish a
complete dynamic target set. A dynamic site is already an E3 blocker;
native admission needs M5-T2a's reviewed reason. Reflection or dynamically
created code reached beyond such boundaries is not silently claimed
complete. Non-fixed virtual/interface calls through a non-final symbolic
owner also carry `opaque open-dispatch`: an image does not contain every
program subclass or hidden lambda receiver. Method-handle and method-type
constants carry `opaque method-handle-constant` and `method-type-constant`
for the pinned VM's resolution up-calls, as well as the known handle targets.
Methods with bytecode whose defining loader is non-boot carry
`opaque class-loader`, because resolving a reference can execute Java loader
code. The JDK image obtains that loader from its resolved module's
`Module.getClassLoader`; it need not load every image class to classify it.
Any ordinary unresolved bytecode edge stops the render.

For every `new` class (and conservatively constructor handles), the pinned
JVM loads it without initialization and performs both
`Throwable.class.isAssignableFrom` and `Error.class.isAssignableFrom`.
Some image modules, notably `jdk.hotspot.agent`, are unresolved in a
normal CLI process. The command reexecutes itself on the same JDK with
`--add-modules ALL-SYSTEM` when needed, preserving JVM arguments and
separating stderr from listing bytes. If system modules are still missing
after that one re-execution (for example, inherited `--limit-modules`),
it exits 2 with `JDK_CLOSURE_UNRESOLVED`. It executes no candidate method or
initializer. The incubator-module JVM warning goes only to stderr.

## Observations on the pinned image

The image is Temurin `21.0.12.1+1-LTS`, 27,777 non-module-descriptor classes,
SHA-256 `737a13c77f49f19769dc08843b8f44b77f4e102fa44adc7e74a2132fa4245ad0`.
The repaired round-2 listing has 448,135 facts / 76,373,091 bytes; its SHA-256 is
`55fd22159da391b44bf9648bcf5cf5a4207cf5f148198e77ea76c958caeb8e2a`.
All `method`, `initialize`, `native` and `throwable` facts equal the first
listing at `07298a28`. The added facts are opaque boundaries in Math/Arrays;
every fact and summary of the 11 small roots stays equal.

The Integer and Long roots each reach 6 or 8 methods: their root method, initialization paths and
the implicit string-constant intern call. Their natives include
`Class.getPrimitiveClass`, `Class.registerNatives` and `String.intern`.
System.arraycopy reaches
three methods and two natives (itself and System.registerNatives).

Math and Arrays reach 157,082 or 157,083 distinct methods, 1,348 natives,
2,841 Error allocation facts, 12,749 invokedynamic instructions and 2,414
monitorenter instructions. Both initializers call
`Class.desiredAssertionStatus`; whole-image virtual dispatch from that
code makes the conservative closure large. Math's own initializer also
calls `powerOfTwoD`, which contains `new AssertionError`.
These observations follow the pinned class bytes, inspected with
`javap -c -p java.lang.Math`, `java.lang.Integer`, `java.lang.Long` and
`java.util.Arrays`, rather than assumptions about JDK purity.

M5-T2a must apply E3 to these facts. Under the literal no-Error/no-dynamic
criterion, the Math and Arrays rows cannot be admitted from this listing.
The small closures still need reviewed native reasons. M5-T2d does not
change E3, the promise, a descriptor or a fixture verdict to make a row
pass. The reviewer and M5-T2a's step 0 assess these results.

## Verification probes

Module tests synthesize small graphs for every ordinary invocation kind,
superclass selection, inherited interface implementations, initialization
triggers and interface defaults, missing edges, native/dynamic boundaries,
Throwable/Error classification and strict reordered-byte comparison.
The gate-tagged real-image test adds the static JDK row
`MethodHandleStatics.newInternalError(String)` and requires the listing
to identify its `new InternalError` and the error's constructor.
The root was selected by inspecting its pinned bytecode with `javap`.
Run output and timings are recorded in `docs/runs/M5.md`.
