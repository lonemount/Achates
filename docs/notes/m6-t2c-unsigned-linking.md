# M6-T2c: J-row linking and unsigned boundaries

Builder-trusted, 2026-10-22, lane L1 (CPUs 8,10, Q2/1). Base:
`9463f3b80` (main). Claim: `47c78b9f9`.

## Scope and sources

The first-parent history of main contains the four prerequisites: runtime
`0b85f44a9`, nullable lifter `9463f3b80`, closure listing `4cf7bbbab`, and
class-path checks `84b6139d4`. The only U waiting lines are the four review
sets; none of the planned U fixture files exists. This session implements
the code step, before the reviewer step, triage dry run and activation.
There is no lane-L gate or deep run.

Read: PLAN sections 3, 4, 6, 7 and 8; docs/ir-spec.md 2.3 (KU4), 4,
7.2 (E2, KU2–KU5), 10g; docs/ownership.md 3, 5.2, 5.3 and 8;
docs/naming.md, “Unsigned boundaries and external rows (M6)”; the reviewed
root/method facts of docs/jdk-model-closure.txt.

The Java 21 reference was inspected for the actual call contract:
[JVMS 5.4.3.3](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-5.html#jvms-5.4.3.3)
resolves a class and then its exact member signature, with access checks.
[JVMS 6.5, invokestatic](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-6.html#jvms-6.5.invokestatic)
requires a static target, consumes descriptor-ordered arguments, and can
initialize its declaring class. This supports retaining E2's exact owner,
descriptor, opcode and reference-kind checks, and the existing initialization
assumption. It supplies no unsigned interpretation for an ordinary instruction.

## Implementation

JdkModels is the shared admitted-row table used by the lifter, validator,
checker and emitter. Its existing E2 consumers already implement scalar
links and fallible calls. Add exactly J's seven rows, with the names and
signatures of naming.md. Keep the original 29 entries in their original
order; append the J rows. No existing member is removed or renamed.
The unsigned flag application was already implemented in the merged nullable
lifter through MetadataFacts.widen and KotlinFlags. This change tests KU4's
remaining cases without adding another metadata-to-flag function.

Only admitted model rows in an E3 body closure belong in externals
(ownership 5.2):

| Direct J row | Additional admitted externals |
| --- | --- |
| Integer.divideUnsigned, Integer.remainderUnsigned | Integer.toUnsignedLong(I)J |
| Integer.compareUnsigned, Integer.toUnsignedLong | none |
| Long.divideUnsigned, Long.remainderUnsigned, Long.compareUnsigned | none |

The signed Integer.compare and Long.compare edges of the two comparison
closures are unlisted, so remain unknown as direct calls. The seven K rows
remain inactive; in particular this task gives no model to an unsigned-array
accessor. No runtime definition, promise word or comparison rule changes.

## Module coverage

- IR: exact seven J signatures, models, result widths, empty writes and
  admitted closures; signed helpers and all seven K rows absent; divide by
  zero needs no preceding divisor guard; a recorded refusal has precedence.
- Lifter: javac and ECJ callers of all seven rows, descriptor argument order,
  discarded result, no JDK body record or added checks; real kotlinc UInt
  division/comparison and ULong remainder; inactive K constructor, narrow
  comparison, range helper and unsigned-array call; wrong reference kind,
  descriptor or owner and an unlisted helper; a refused caller retains the
  scan's reason order.
- KU4: exact classifier/carrier pairs, all wrong carriers, dispatch versus
  extension receiver and wide-slot positions, typealias, return-only name,
  all four field/accessor widths, array and nullable box, companion field,
  static bridge, unmatched primary constructor and default method. Comparing
  signedBits and J-row block bodies without metadata pins unchanged operations.
- Ownership: all seven direct calls and lifted wrappers have empty reads and
  writes, value results, no updated parameter, exact transitive externals,
  and only program methods in callees.
- Emitter: the existing every-row wrapper test now includes the seven scalar
  rows (42 wrappers, formerly 35), checks exact model names and direct module
  imports. Every original wrapper remains.

The planned U source fixtures (`KtUnsigned*`, `JdkUnsignedInt`,
`JdkUnsignedLong`, `PitUnsignedHelper`) are still missing test-writer files;
module tests supply cases here, with no fixture/header edit by this role.

## Reviewer step before round 1

Reproducible search:

```
git grep -n -E 'UNKNOWN_EXTERNAL.*(Unsigned|UByte|UShort|UInt|ULong|divideUnsigned|remainderUnsigned|compareUnsigned|toUnsignedLong)|UByteArray.*getSize-impl' -- tests/fixtures/review
```

The pin-bearing sets found are:

- review/M3-T1a: Intrinsics.kt's `ub-*([B)I` header and its stored IR name
  UByteArray.getSize-impl([B)I. It stays unknown by ownership 5.3 / KU1.
- review/M6-T2a: expected/probes.txt has the unsigned calls. In particular
  `divI-feOb9K0(II)I` names Integer.divideUnsigned, which now links; the K
  constructors, Intrinsics.compare, UnsignedKt.uintCompare and array accessor
  retain their unknown status. run.sh compares these probes with the pin.

The independently maintained M5 tables in review/M1-S1/tools/Reemit.java,
review/M3-T3c/tools/Manifests3c.java and review/M5-T2c/tools/Review2c.java
name 29 rows. Their original members are retained. The reviewer should read
whether any newly exercised J target requires their extension; this builder
changes no reviewer tool or pin. review/M6-T2a's pin update is expected work
for that role, not a product fixture verdict to edit here.

## Verification

Initial item-11 foreground root Gradle command: PASS, W260.691 s, no
MutationNativeTraceTest stop. Initial explicit T0: PASS, W8.4 s,
judged9.6/120 CPU s; claim hook T0: PASS, W6.6 s, judged7.8/120 CPU s.

Module acceptance:
`./gradlew -q :frontend:lift:test :frontend:kotlin:test :frontend:ir:test :frontend:own:test :frontend:emit:test`
PASS, W77.377 s. Results: lift 810, kotlin 10, IR 184, ownership 474,
emitter 130; 1,608 tests, zero failures/errors. The first attempt had a test
compile error (FieldRecord.type is already a String); corrected before this
passing run. The earlier focused JdkCallsTest/UnsignedCallsTest run passed.

`bin/achates fixtures build --out build/fixtures`: PASS, W2.207 s,
2,118 built, zero errors/deferred/waiting/skipped compilers; 1,923 compiles
from the store, zero fresh compiles. The initial invocation without --out
was a usage error, corrected to the required explicit output directory.

All 103 mutation/patches/*.patch files pass git apply --check both on the
initial tree and after the code/test changes. No context refresh or altered
minus-line handoff is needed.

`bin/achates fixtures golden`: PASS, W14.643 s; 2,031/2,031 IR
and 2,031/2,031 manifests equal, 10,451/10,451 Lean modules equal in
2,031 packages; zero missing or failures. No golden changed, so there is
no golden diff to reconcile with a header. Review pins above are left for
the reviewer step.

R6 `bin/achates mutate --check-planting --one-per-path --tier quick`:
PASS, exit 0, W232.986 s; shell-reported CPU U328.651/S38.665 s.
Snapshot: `9091be7e642d9be938feb4baa13fd70bf53e32b1139ac67b341f9c33aeb665fd`.
All eight planting paths pass; this checks planting, not a catalog kill-rate
record (no suite controls or kept mutation verdicts).

```text
mutation-snapshot	9091be7e642d9be938feb4baa13fd70bf53e32b1139ac67b341f9c33aeb665fd
planting rt-ishl-mask6 (replace-def, runtime)
planting rt-ishl-mask6                            ok: step=apply/build/suite:smoke status=caught:  (8.3 s)
planting ir-break-outer (ir-rewrite, structure)
planting ir-break-outer                           ok: step=rewrite/diff:smoke status=caught: 89 (45.2 s)
planting lean-exit-tag-swap (lean-rewrite, emit)
planting lean-exit-tag-swap                       ok: step=rewrite/diff:smoke status=caught: 9 (37.1 s)
planting lift-drop-check-index (java-patch, lift)
planting lift-drop-check-index                    ok: step=apply/compile/dump status=survived: applies, compiles, changed 693 (14.0 s)
planting own-off-alias-store-params-borrowed (java-patch, own)
planting own-off-alias-store-params-borrowed      ok: step=apply/compile/dump status=survived: applies, compiles, changed 17 (18.6 s)
planting emit-tuple-drop-this (java-patch, emit)
planting emit-tuple-drop-this                     ok: step=apply/compile/dump status=survived: applies, compiles, changed 117 (18.6 s)
planting rt-jdk-abs-i-saturate (replace-def, jdk)
planting rt-jdk-abs-i-saturate                    ok: step=apply/build/suite:smoke status=caught:  (8.4 s)
planting ir-reader-long-const-wraps-32 (java-patch, ir)
planting ir-reader-long-const-wraps-32            ok: step=apply/compile/dump status=survived: applies, compiles, changed 141 (18.5 s)
```

The handoff leaves all U waiting lines intact, keeps the task under Tasks
in progress, and requests the reviewer step before round 1. The gate,
dry run, activation and affected deep have not run in this session.
Final item-11/T0 results follow below.

Final required foreground item-11 command after the STATUS edit:
`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist` PASS,
exit 0, W201.950 s, no MutationNativeTraceTest stop.

Final explicit `make t0`: PASS, exit 0, total ok, W21.3/180 s,
C31.5/f1.00 = judged31.5/120 CPU s, Q2/1. Every step finished ok,
including the affected fixture/golden checks and smoke differential;
no cap/limit end, retry or native-trace stop. The hook runs T0 again
when the handoff commit is created; no bypass is used.
