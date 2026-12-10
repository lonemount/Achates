# M4-T6 round 4: refuse a prewritten delegated constructor receiver

The person's answer of 2026-10-06 about 21:55 authorizes F4 alone after the
third rejection. Main was merged first at `5852e55c` (main `a63290b6`).
The reviewed example is `review/M4-T6/tools/objects/asm6/PreWrite.asm`;
no reviewer fixture or pin is edited.

`docs/ownership.md` section 4, Definite assignment, starts a constructor's
receiver as a default object. Inspection of `Weave` and `Probe.open` shows that
the entry probe observes the declared arguments before constructor delegation,
and can observe the receiver only at successful return. If an earlier
constructor wrote that receiver before `this(...)`, the delegated activation's
baseline therefore cannot account for the receiver's existing state. This
can falsely credit checks (1), (3) and (5) even on an innocent activation.

The repair takes the reviewer's conservative refusal. While visiting original
constructor instructions before ASM's `AdviceAdapter.onMethodEnter`, `Weave`
records a `putfield` naming the class being woven. If a subsequent
`invokespecial` names that class's `<init>` before entry, weaving fails with
`CONSTRUCTOR_PREWRITE`. This rejects the class through `MonitorRun`'s existing
failure path, before the witness can supply evidence. No check comparison or
attribution rule is relaxed. Tracking is conservative across the instruction
stream; it does not try to prove which path or receiver a field write uses.

Writes before `super(...)` stay within the same constructor's activation and
are supported. Writes after initialization do not set the flag, and ordinary
`this(...)` delegation remains supported. The guard also visits constructors
wrapped as fixture calls when a different constructor in their class is the
judged target, which is how the review's delegating caller reaches its target.

The independent Java unit regression generates original bytecode with ASM and
first instantiates its prewrite-before-this form on the JVM. Weaving that valid
class must refuse it. Two controls weave and instantiate a write before
`super(...)` and a write after `this(...)`, preserving the array's identity in
the constructed receiver. The unchanged reviewer suite exercises the actual
false credit for checks (1), (3) and (5), and its other constructor controls.

A scratch class-file-65 variant split a constructor before initialization:
one path called `super(...)` and then wrote the field, the other wrote the
field and called `this(...)`. The original class instantiated on the JVM;
the woven class failed JVM verification with a missing branch-target stack
map. `MonitorRun` catches verification errors through its existing
`Throwable` failure handling, so this variant cannot supply evidence. This
was a refusal check, not an extension of weaving support or a fixture edit.

The witness key hashes the evidence runner's code location through
`MonitorRun.codeClasses` and `EvidenceJudge`'s tool hash, so changing `Weave`
invalidates prior evidence results under the existing memo policy (PLAN 10.3).
Run results and timings are in `docs/runs/M4.md`, M4-T6 round 4.
