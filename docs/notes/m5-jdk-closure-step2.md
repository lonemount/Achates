# M5-T2d step 2: the redesigned E3

Builder, 2026-10-09, base `48453c40`. The controlling design and its step-0
round 2 are on branch `M5-T2a`: `plan/M5-tasks.md`, “Task 2: the design” and
“M5-T2d”, `docs/notes/m5-t2a-redesign.md`, and `docs/reviews/M5-T2a.md`.
That round reports no finding against the redesign. This implementation
supersedes step 1, including its round-3 repairs, by that explicit design.
The old listings and reviews remain in git history.

## Reader and closure

`frontend/jdkclosure` remains the untrusted module, exposed as
`achates jdk-closure`. `JdkImage` reads class files through `jrt:/packages`
and `jrt:/modules`, lazily. Its image fingerprint hashes the entire
`java.home/lib/modules` file, the same bytes retained by the gate key.
It does not define classes or execute any method. The whole-image header
index, receiver expansion, JVM allocation/Throwable classification,
finalizer up-call, string interning, handles, dynamic bootstrap edges,
and initialization-code traversal have been deleted. The CLI's
ALL-SYSTEM subprocess has gone too.

Only accessible static Methodref calls join a closure. Resolution checks
the symbolic class first, searches declarations in it and its superclasses,
then checks the resolved member. A missing class or method, a Methodref to
an interface, or inaccessible class/member stops rendering with
`JDK_CLOSURE_UNRESOLVED`. An InterfaceMethodref instruction and a resolved
instance target are outside G. Private access includes validated reciprocal
nest metadata; protected static access includes subclasses. Cross-module
access requires a resolved readable module and an exported package;
unresolved cross-module access stops rather than assuming permission.
All 35 E1 closures stay within `java.base`.

[JVMS 21, method resolution and access control](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-5.html#jvms-5.4.3.3)
was inspected for the interface check, superclass search, access checks and
reciprocal nest requirements. Static methods of superinterfaces are not
inherited candidates. The implementation never models virtual selection.

Every instruction is checked, including unreachable instructions and code
after the first blocked instruction. Every valid static edge is followed,
even inside a blocked or synchronized method. There is no pruning of
throwing paths. An unresolvable edge after a blocked instruction still
stops the render. The first failure reported within a method is its method
condition (no code, synchronization, handler, native), or its first outside
instruction. Only the exact native `System.arraycopy` is exempt.

## Choices made explicit for step-0 notes

- R2-N1: the grammar is read through pinned ASM. Short and `wide` locals,
  `goto_w`, and the three `ldc` encodings use ASM's normalized instruction.
  Indices are **one-based instruction ordinals**; labels, frames and line
  numbers do not count. Unit tests round-trip raw wide bytecode and goto_w.
- R2-N2: only `Integer` and `Long` literal constants pass. A
  `ConstantDynamic` of type I or J is refused before its bootstrap is read.
- R2-N3: Methodref-to-interface and hidden-class plants stop the render;
  an instance target blocks at its invokestatic instruction.
- R2-N4: validated nestmates pass. An invalid or missing nest host stops.
- R2-N5: backward branches are allowed, without running them. G is not
  a termination checker; the trusted row models/text must justify their
  totality as the step-0 note asks.
- R2-N6: clone and checkcast allow any array dimension with a Z/B/S/C/I/J
  leaf. Reference leaves, F/D leaves and an InterfaceMethodref clone do not
  pass. A clone is a separate fact, not an edge into `Object.clone`.
- R2-N7: static edges are followed through blocked methods. Initialization
  facts name the **declaring class**, its superclasses and recursively
  enumerated interfaces declaring concrete instance methods, including
  private ones. These are metadata, with no `<clinit>` body in the closure.

[JLS 21, array members](https://docs.oracle.com/javase/specs/jls/se21/html/jls-10.html#jls-10.7)
was inspected for clone's array type and shallow copy behavior. G admits
nested primitive arrays; a later row with them needs its own summary.
[JVMS 21, initialization](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-5.html#jvms-5.5)
was inspected for declaring-class initialization and superclass/default
interface metadata. Initializer outcomes belong to `clinit_ok` as the
redesign requires, and are not judged here.

## Canonical listing

`docs/jdk-model-closure.txt` uses `achates-jdk-closure/2`. All facts are
lexicographically sorted UTF-8, one per LF-terminated line. The two-digit
row index names the sorted E1 table; facts are expanded per row rather
than shared under root masks:

- `root <row> <id> class-flags=0x.... method-flags=0x....`;
- `method <row> <id> in-G`, `System.arraycopy`, or
  `outside-G <method condition | instruction=N opcode operands>`;
- `clone <row> <caller> instruction=N <array>#clone()Ljava/lang/Object;`;
- `initialize <row> <class>`;
- `verdict <row> admitted|blocked`.

Format, runtime version, vendor and whole-image SHA-256 are facts too.
`ListingCheck` still compares bytes directly, without normalizing or
sorting the committed file. The gate step and its lib/modules key stay.
The added asm-util dependency supplies only opcode names for diagnostics.

## Validation and hand-off

The module tests cover each G clause, the required outside-G plants,
numeric dynamic constants, access, static resolution, validated nests,
initialization metadata, edges after a blocker, exact native/clone rules,
raw wide forms, canonical ordering and a reordered-file mismatch.
The gate-tagged JDK tests check the real InternalError allocation plant and
all 35 pinned rows (29 admitted, six blocked at rangeCheck's instruction 4).
The CLI test checks that java.se-only boot-layer resolution does not require
an ALL-SYSTEM re-execution to read E1's class files.

The existing `review/M5-T2d` set checks step 1's expanded closure and old
fact format. It must be brought to this redesign by the reviewer, as the
planned step requires; the builder cannot edit it. The next reviewer step
should compare every row with the independent raw `Probe2a.java --g` on
M5-T2a and the architect's `GClosure.java`. Its old standalone classpath
also needs asm-util if it invokes the new renderer's diagnostic paths.
Acceptance output and the single gate table are in `docs/runs/M5.md`.
No trusted path, fixture, promise, model, budget or input profile changes.

The independent comparisons used M5-T2a at
`35495b7ba2dc5d8249155245ed7763c8083c8c16`, without changing or importing
its fixtures into this checkout. Reproduce after installing the CLI:

```sh
mkdir -p /tmp/m5t2d-step2-probes
git show 35495b7b:tests/fixtures/review/M5-T2a/tools/Probe2a.java > /tmp/m5t2d-step2-probes/Probe2a.java
git show 35495b7b:docs/notes/m5-t2a-redesign/GClosure.java > /tmp/m5t2d-step2-probes/GClosure.java
java -cp 'frontend/cli/build/install/achates/lib/*' /tmp/m5t2d-step2-probes/Probe2a.java --g > /tmp/m5t2d-step2-probes/raw.txt
java -cp 'frontend/cli/build/install/achates/lib/*' /tmp/m5t2d-step2-probes/GClosure.java > /tmp/m5t2d-step2-probes/asm.txt
java docs/notes/m5-jdk-closure-step2/Compare.java docs/jdk-model-closure.txt /tmp/m5t2d-step2-probes/raw.txt /tmp/m5t2d-step2-probes/asm.txt
```

The comparator compares the raw reader's method sets, each method's verdict
and first outside instruction, clone types, initializer classes (including
its separately printed superclasses), and each row's verdict. It also
compares the ASM measurement's method sets and method verdicts. All
**35 of 35** rows agree in both comparisons. This compares independent
readings; it does not ask either probe to parse the new format.
