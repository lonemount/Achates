# M4-T1f: fields and legacy boolean stores

Read on 2026-10-06: PLAN D10, sections 9.2 and 10.3; `plan/M4-tasks.md`
M4-T1e, M4-T1f and M4-F7; `docs/naming.md` "Fields (M4)";
`docs/reviews/M4-T1e.md`; decision "M4-S2", item 3;
the [JVMS 21 field instruction](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-6.html#jvms-6.5.putfield)
and [boolean array store](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-6.html#jvms-6.5.bastore).

The specification describes boolean field narrowing by the low bit. For byte,
short and char fields, the pinned HotSpot's low-bit behavior is the standing
condition already recorded by D10 and M4-T1e. Java casts before assigning such
a field would conceal this behavior, so the oracle loads the input int directly
before `putfield`. The null receiver's exception is an outcome of its own.

## Fixed holders and observations

The ten stems are exactly M4-T1e's names. Each case uses a boolean presence axis
and an initial field value of its boundary type, followed by a stack int for
a store. ASM builds a single-field holder; its constructor initializes a valid
boundary value. The run selects that holder or null and executes the access.
The model uses `FieldBox` and passes its projection/update to the operation.
A store reads the updated field back through the matching load on both sides.
No conversion in the runner implements the operation's narrowing.

This choice uses the existing scalar format and row generator. It avoids a
second object schema inside conformance: full objects, frame preservation,
long fields and reference fields remain covered by the differential and
M4-T1e's review. The generic field operation is instantiated at an int field.
Exception classes, constructors and `Object.<init>` have no runtime operation;
decision "M4-S2", item 3 assigns them no conformance stem.

## Class-file versions

`Instruction.write` builds every `zastore` program three times, as classes
`Conf`, `Conf49` and `Conf50`, with major versions 65, 49 and 50. `JvmBatch`
invokes all three on fresh copies of the same decoded input. It writes an
outcome only after their canonical lines agree. A disagreement names its row
and version on stderr and exits 1, so the batch runner records a crash/error
and the harness stores neither a comparison pass nor JVM ground truth.
There is no optional switch that could leave D10's check out of a profile.

The bytecode test checks both old class versions and their `bastore`, and a
plant replacing only version 49's store with three pops fails the batch.
Existing store tests exercise repeated fresh arrays, noncanonical boolean
ints (2, 3, -1), bounds failures and null references.

## Memoization and format

No memo-key exception is needed: `Harness` hashes the loaded conformance code,
value codec and ASM for both keys; the comparison also hashes the runtime and
every source under `lean/Conformance`. Case bytes, ordered rows, profile,
seed, JDK and Lean version remain inputs. Changing the legacy versions or a
field wrapper therefore invalidates the corresponding results. The smoke
harness executes all ten operations twice and requires the second results
to be cached with the original timings.

`achates-conformance/0.1` stays the version: only operation names are added,
with existing types, keys and token rules. An old reader refuses the new
names as `unknown-op`; it cannot misread their rows. Independent files in
`conformance/cases` are M4-F7's; the builder's smoke cases live only in the
module's test resources. The allocation sentence now qualifies the model's
precheck of all counts; the following allocation-limit paragraph still
requires small JVM allocations.
