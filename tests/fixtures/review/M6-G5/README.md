# Review set M6-G5

The reviewer's set for M6-G5 (`docs/reviews/M6-G5.md`): the listing's optional `itf` on `invokestatic` and `invokespecial`
(`docs/fixture-format.md` section 7), the fixture `tests/fixtures/java/spec/JdkItfMethodref.asm` and its goldens, and the catalog
entry `lift-jdk-link-interface-methodref`. No file here has the fixture marker: `run.sh` writes headers on copies of the probes in
scratch roots and judges them there (`achates evidence --root`), so nothing enters the fixture pipeline of the checkout.

## The property

1. `itf` makes the method reference a `CONSTANT_InterfaceMethodref` (tag 11, JVMS 4.4.2) on `invokestatic` and `invokespecial` in a
   class of major version 52 or later (JVMS 4.9.1), whatever the owner; below 52, or on any other instruction, it is a listing error
   at its line and no class of the listing is written; a listing without it assembles to the bytes it did before.
2. What it makes expressible, a method of a class named through an `InterfaceMethodref`, fails resolution with
   `IncompatibleClassChangeError` (JVMS 5.4.3.4), so no such call has a model: the lifter refuses each with the reasons the text gives
   (L19 (a), L33, L34 (a), L35 and L35 (b), 7.2 E2 item 2; L29 by soundness, O1), and lifts each Methodref control.

## Files

| File | What |
|---|---|
| `run.sh` | checks 1 to 6, and 7 with `--deep` (the header says what each does) |
| `reads` | `cli`, the scratch roots' copies, the fixture, and for `--deep` the lifter sources the plants copy and the catalog's patch |
| `probes/ItfCalls.asm` | 33 static methods of `spec/ItfCalls` and 8 helper classes: every call form `itf` reaches, each beside its Methodref control |
| `probes/Majors.asm` | `itf` on both instructions at majors 52, 58, 65 beside a class of 51 without it; tags only |
| `probes/errors.txt` | ten listings that section 7 makes errors (major 51 and 45, `invokevirtual`, `invokeinterface`, `getstatic`, twice, upper case, out of place, an `invokedynamic` argument, a later class at 51) |
| `tools/tags6g.py` | a class-file reader from JVMS chapter 4 (not ASM): majors, invoke instructions and their constant tags against the listing; plants `tag`, `version`, `drop` |
| `tools/Jvm6g.java` | runs `expected/calls.txt` on the pinned JVM in a fresh loader (platform parent; the probes and the Kotlin standard library) |
| `tools/Plant6g.java`, `tools/plants.txt` | `--deep`: eight wrong lifters, each without one InterfaceMethodref test, lift the probes in one JVM; the last is the catalog's patch |
| `expected/records.txt` | the 54 records of `achates extract --closure` (ItfCalls and its callees; JdkItfMethodref's seven methods), derived from the text first |
| `expected/manifest.txt` | `achates check` on both documents |
| `expected/errors.txt` | the ten error lines of `achates fixtures build` |
| `expected/calls.txt`, `expected/jvm.txt` | the JVM's calls and verdicts: 23 `IncompatibleClassChangeError`s (`nnItf` with and without `null`), 18 controls |
| `expected/plants.txt` | the control's records and the 27 that the plants change (26 at the review; `nn2Itf` under `intrinsics` since `fbc5b7ee6`) |

## The records (check 4), from the text

Each `itf` call names a class (every owner here is one), so (a) of L19's link fails and the callee has no model for the call.

| Method | Call | Rule | Record |
|---|---|---|---|
| `ownItf` | `invokestatic spec/ItfCalls id` | L19 (a) | `UNKNOWN_EXTERNAL:spec.ItfCalls#id(I)I` at the call |
| `absJItf`, `rotItf`, `fillItf`, `copyOfItf` | four E1 rows `JdkItfMethodref` does not hold (`Math.abs(J)J`, `Long.rotateLeft`, `Arrays.fill([II)V`, `Arrays.copyOf([II)[I`) | 7.2 E2 item 2 | `UNKNOWN_EXTERNAL:<row id>` |
| `nnItf` | `Intrinsics.checkNotNull(Object)` | L29, O1 | `UNKNOWN_EXTERNAL:<callee id>`; the JVM throws for `null` too, so `check.nonnull` would be wrong both ways |
| `paramItf`, `exprItf`, `nn2Itf` | the `ldc` + Intrinsics forms | L29's text entry needs one of the four calls; O1 | `UNSUPPORTED_INSN:ldc` and `UNKNOWN_EXTERNAL:<callee id>` (the two-argument row was not lifted on the reviewed branch, so `nn2Itf`'s plant changed nothing; since `fbc5b7ee6`, M6, `Calls` takes `checkNotNull` with the text descriptor too, and the `intrinsics` plant lifts `nn2Itf` as it lifts the other three: `expected/plants.txt` line 71, M12-S4) |
| `newItf`, `thisItf` | `invokespecial` of an analysed `<init>`, `this(...)` | L33 (linked as L19) | `UNKNOWN_EXTERNAL:<init id>` |
| `privItf`, `superItf` | a private method, `super.m()` | L34 (a) | the callee `callPrivItf`, `viaItf` refused `UNKNOWN_EXTERNAL`, so the caller is (7.1) |
| `objItf`, `recItf` | `Object.<init>()V`, `Record.<init>()V` | L33's first bullet | the constructor refused `UNKNOWN_EXTERNAL:java.lang.Object#<init>()V` (`Record`), so the caller is |
| `throwItf`, `throwMsgItf` | `IllegalStateException.<init>()V`, `(String)V` | L35 | `UNKNOWN_EXTERNAL:<init id>`, and the uninitialized entry's `athrow` is `UNSUPPORTED_INSN:athrow` |
| `throwOwnItf` | `ItfExn`, whose constructor calls `RuntimeException.<init>` with `itf` | L35 (b), L31 | `ItfExn` is not modeled: `UNSUPPORTED_TYPE:Lspec/ItfExn;` at the `new`, `UNKNOWN_EXTERNAL` at its constructor |

Every `*Ref` control is lifted. `superRef` is rejected by the checker (`UNSUPPORTED_TYPE:Lspec/ItfSub;`: a class with an analysed
superclass is not a type), which is not this set's question; its lifted record is.

## Observations (no finding)

- **O1, for the architect: L29 says nothing about the reference kind.** Read literally, "The `invokestatic` of one of the four
  signatures ... writes `check.nonnull(a)` ... and no `UNKNOWN_EXTERNAL`" covers `nnItf`, whose call the JVM never runs
  (`IncompatibleClassChangeError` for `null` and non-null alike, `expected/jvm.txt`). The lifter is right (it requires a Methodref,
  `Calls.java`, and the `intrinsics` plant shows the pins catch the literal reading); L33 and L35 say it in words, L29 does not, and
  nor does its text-entry sentence (for the exception constructor the lifter keeps the `ldc` a text entry with `itf`; for the
  Intrinsics calls it does not).
- **O2:** no catalog mutant targets the other six InterfaceMethodref tests of the lifter (tools/plants.txt); this set's `--deep`
  plants do. A builder could add them as `java-patch` entries.

**M12-S4 (reviewer, 2026-11-12; the operator's word of 2026-11-11 for the reviewer's comparisons, pins, judges and power checks).** `expected/plants.txt` has one line more, `intrinsics spec.ItfCalls#nn2Itf([I)I LIFTED`: since `fbc5b7ee6` (M6) the lifter takes `Intrinsics.checkNotNull` with the text descriptor, so the `intrinsics` plant lifts `nn2Itf` as it lifts the other three (the table above said the row was not yet lifted).
