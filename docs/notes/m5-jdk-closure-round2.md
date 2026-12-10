# M5-T2d: round-1 closure findings

2026-10-09, builder, branch `M5-T2d`; rejection `0fddd9b3`.
The review fixtures are unchanged. Their JDI witnesses now pass all
35 checks, including the control and the deliberately incomplete listing.

The implementation repairs initialization and selection, and records the
other unfollowed paths as opaque boundaries without dropping known edges:

- F1: superinterface initialization counts private concrete instance
  methods. [JVMS 5.5](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-5.html#jvms-5.5)
  defines the trigger using non-abstract, non-static methods.
- F4: receiver selection skips private/static shadows and continues to
  the superclass, then considers the superinterfaces. Symbolic resolution
  remains separate. See [JVMS 5.4.5–5.4.6](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-5.html#jvms-5.4.6).
  The selection remains conservative about access and default specificity.
- F2: each caller gets `opaque open-dispatch` when neither the resolved
  method nor the symbolic owner fixes the receiver target. Enumeration of
  the image still supplies all known targets. The marker also applies
  when another caller has already populated the dispatch cache.
- F3: method-handle and method-type constants get opaque facts for the
  pinned VM's Java resolution up-calls. Known handle targets remain followed.
- F5: a non-boot method with bytecode gets `opaque class-loader`. For jrt,
  the owning module comes from the class file's `/modules/<module>/` path;
  its resolved boot-layer module supplies the loader through
  [Module.getClassLoader](https://docs.oracle.com/en/java/javase/21/docs/api/java.base/java/lang/Module.html#getClassLoader()).
  This avoids loading every class merely to classify its loader. A missing
  module fails the render. Synthetic test images ask the JVM without
  initialization; classes absent from that JVM carry an unknown-loader
  marker rather than being assumed to have the boot loader.

The real image adds 247,226 opaque facts: 188,009 open-dispatch,
41,635 class-loader, 12,492 method-handle-constant and 5,090
method-type-constant. Math/Arrays summaries have `opaque=256918`, including
the original 9,692 dynamic facts. The other facts compare equal to
`07298a28`; the 11 small roots also retain all their summaries. The new
listing has 448,135 lines / 76,373,091 bytes and SHA-256
`55fd22159da391b44bf9648bcf5cf5a4207cf5f148198e77ea76c958caeb8e2a`.
M5-T2a should read this repaired listing. Its Math/Arrays verdicts still
need E3, and its small roots still need reviewed native reasons.

Review note N3 is repaired too: only one all-system-module re-execution is
allowed. Inherited `--limit-modules=java.se` now exits 2 with
`JDK_CLOSURE_UNRESOLVED` instead of repeatedly spawning the same command.
N1 (the constructors of JVM-raised exceptions) and N2 (`athrow` of an Error
allocated elsewhere) remain questions for M5-T2a's rule, as the reviewer
assigned them; this repair does not change that rule or the promise.

The enlarged listing initially exhausted the real-image test's unchanged
512 MiB heap while facts were materialized. The renderer now releases
traversal-only edges/caches after propagation and encodes into one exact
UTF-8 byte array, avoiding several whole-listing string/array copies.
No closure, input count, budget or heap setting is reduced or raised.
Validation output and timings are in `docs/runs/M5.md`.
