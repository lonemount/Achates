# M4-T15b: integrated object runner contracts

Builder, 2026-10-06. Resumed after the trusted classification step `f709d87b`;
merged main at `bc4f35c0` into this branch (`292f07df`) before implementation.
This completes the continuation in `harness-m4-t15b.md`. The earlier note's
"not connected" statements describe that earlier session.

`Ir.Lifted.hasReceiver` and docs/ir-spec.md 2.3 identify a receiver by parameter
count, never by the name `this`. `HarnessShapes` uses that count, class records
from the validated document, and the public classifier's answer. It retains
the complete class set until classification, including subclass records which
can make a non-final class OPEN. Codec layouts exclude OPEN classes. Fields
are kept in declaration order, even though the transport sorts layouts by
binary name. Ownership is supplied separately: class-file kind is not enough.

`MethodId` with a `RunShape` describes the inputs and effective return type:
ordinary instance receivers are input 0; constructors have no receiver input
and return the class type rather than V. Manifest writes on constructor `this`
are omitted from input/post indices, and declared parameters shift down one.
Scalar bounds shift up one only for ordinary instance calls. The JVM calls the
declared constructor through reflection, which performs its normal allocation
and JVM initialization; no internal allocator is used. The model runner's
default receiver belongs to M4-T4b and is first tested at M4-T2a activation.

The worker receives deterministic, sorted codec/ownership metadata before
preparing a target. Object candidates are made there by `ObjectInputs`, in the
target loader. Its exact-class traversal checks every field even after a null
field. Cycles, repeated owned paths, reuse of mutable state from an earlier
generated input, reused roots and state reachable from the input class's
statics are fixture errors before the target runs. VALUE fields may be shared.
The existing depth bound and profile counts are unchanged. Unsatisfiable
nonnull candidates are skipped; a method with no admissible object candidate
reports a harness error rather than silently passing zero object rows.

For each generated value the worker remembers its first seed. Each invocation
builds a fresh hook/default object from that seed and verifies that the value
still equals the line sent to the model. Explicit object values use a
no-argument constructor or `gen(0)` followed by field assignment; record values
use their declared canonical constructor. The field-value check after either
path refuses normalization or other materialization changes. The earlier Java
21 Field API inspection in `harness-m4-t15b.md` explains why record fields are
never written reflectively. Unknown or differing runtime classes, cycles and
over-deep outcomes are harness errors, never successful scalar outcomes.

The differential snapshots arrays, owned objects and values. Footprints track
only arrays and owned objects, with identity-based cycle/overlap detection.
Snapshot equality compares VALUE fields by their declared cells, without
calling user `equals`; replacement by an equal value is quiet. Statics remain
the initialized method owner's declared fields, as documented before this
task; unreadable statics now fail the harness. Check (5) stays independent of
the four differential rules and remains M4-T6's weaving integration.

`RunShape.wire` is both the worker protocol and the metadata memo dependency.
It carries instance mode, layouts, field order and owned names; its contents
are cached in the immutable object. JVM ground truth keys also carry all code
of jvmrun, value and verify (jar entries by content, without zip timestamps),
even when the monitor is off. Differential keys carry the same metadata and
code alongside their existing generated Lean/runtime, classpath, input,
profile, summary and timeout dependencies. Object pins decode with the same
class table as generated inputs and outcomes. No proof or trusted executable
code changed in this integration.

Acceptance and tier tables are in docs/runs/M4.md, "M4-T15b object runner
integration". The review remains requested in docs/reviews/M4-T15b.md and
covers `main...M4-T15b`, including the trusted API and these consumers.
