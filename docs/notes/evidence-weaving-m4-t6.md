# M4-T6: JVM probes and constructor exception attribution

The APIs inspected were ASM 9.10.1's `AdviceAdapter`/`GeneratorAdapter`, `ClassWriter`, the local `HeapMonitor.callEntry` API from M4-T15b, and `OwnChecker.classify`/`TypeClasses.kind`.

`AdviceAdapter` distinguishes the initializing `invokespecial` on uninitialized `this` from construction of another object, so its `onMethodEnter` supplies the first safe point for a constructor exception-handler range. The activation entry itself is inserted at `visitCode`, with declared arguments only. That preserves constructor delegation argument evaluation and nested `this(...)` attribution. Injection uses the adapter's underlying visitor: `GeneratorAdapter` helpers already do so, and passing injected calls back through `AdviceAdapter` would incorrectly simulate their stack alongside original bytecode.

`ClassWriter.COMPUTE_FRAMES` needs the original hierarchy. The weaving loader uses a separate platform-parent URL loader for that query and loads classes with initialization disabled. This avoids defining the partially woven class while computing its own frames, and preserves actual common superclasses at branches.

A constructor cannot catch exceptions across the initialization call using one handler that treats `this` as initialized. Each fixture handler instead invokes `Probe.unwind` before its body; it closes the still-open constructor tokens with a thrown result before any catch-body writes. A normal return with unmatched tokens fails the run. Tests include delegation argument failure with a static write and failure without a write followed by a catch-body array write.

`HeapMonitor.callEntry` judges changes only to cells of objects shared by call arguments. It takes a set of runtime `Class` objects whose names come from `OwnChecker.classify` on the full document. The CLI includes both owned and immutable value names in the witness key, as well as the compiled fixture class set used for weaving and static snapshots. An instance receiver is argument zero; a constructor's fresh receiver is only its successful result.

The static snapshot records values in deterministic class/field order with identity-numbered back references. This terminates cycles without invoking fixture `equals`, `hashCode` or `toString`. Paired result comparison handles primitive scalars and arrays by value; NaNs use the same canonical bit comparison as Java boxed/array equality.
