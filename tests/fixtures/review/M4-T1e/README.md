# Review fixtures: M4-T1e (the field operations, and exceptions in the runtime)

The diff under review (`docs/reviews/M4-T1e.md`): `lean/AchatesExec/Java/Field.lean`, ten `sealed def`s in `Java` (`getfield`,
`putfield` and the `Z`, `B`, `S`, `C` variants of each, over `Option C` with a projection `f : C → α` or an update
`set : C → α → C`), `Java/Exn.lean`'s text (an application exception class is `JExn.sub` of its superclass's value), the proofs
`AchatesProof/{Field,Exn}.lean` and the pin 87 of `AchatesProof/Sealed.lean`. The sealed set itself is judged by
`tests/fixtures/review/M3-D2spike/`, which this review extended to the ten operations (its README, "The M4-T1e extension").

**The property.** Each operation computes what JVMS 6.5 gives `getfield` and `putfield` on the pinned JVM: a `null` receiver throws
`NullPointerException` and nothing else, after the value has been evaluated; a store into a `boolean`, `byte`, `short` or `char` field
keeps the low bit, the low 8 or the low 16 bits of the `int` (D10; standing condition 1 of `docs/promise/assumptions.md`), at every
class-file version and in every execution mode, and a read sign-extends a `byte` and a `short` and zero-extends a `char`; an `int`, a
`long` and a reference are stored and read as they are; a store leaves the other fields alone; a new object's fields are zero; a thrown
application exception class is `JExn.sub` of its superclass's value, whose chain is the JDK's and whose name the value format prints.

`run.sh [--deep] [<repo root>]`: the gate runs it without `--deep` (about 10 CPU s alone); `make deep` runs it with `--deep` (the
JVM's three execution modes and four plants in copies of `lean/`, about 35 CPU s).

| file | what |
|---|---|
| `cases.txt` | 840 cases that both tools answer: 28 values through a field of each of the six types (`Z`, `B`, `S`, `C`, `I`, `J`) at each of the class-file versions 49, 50, 52 and 65 (672 round trips: the `int` goes into the field as it is, which javac never lets happen); 8 exhaustive sums over -70000..70000 (the four narrow types at versions 49 and 65); the zeros of a new object (`fresh`); the frame (`frame`: a store into one field leaves the others alone, each read widens as its type says); two stores (`twice`); the null receiver on a read and a write, with the IR's `check.nonnull` as a step and bare (`getNull`, `getNullBare`, `putNull`, `putNullBare`); the value evaluated before the receiver is tested (`putOrder v`: `x.fI = 1 / v` with `x` null is `ArithmeticException` at 0 and `NullPointerException` elsewhere); a field of an array type written through and read back (`arrField`), a field of a class type (`nested`), the null array and object fields of a new object (`arrNull`, `nestedNull`); four application exception classes thrown (`throwApp`: `p.A$MyExn` under `RuntimeException`, `p.A$1` under it, `p.E` under `Exception`, `p.F` under `IllegalStateException`); the superclass chains of those four and of the twelve predefined classes (`chain`, against `Class.getSuperclass()`); the value format's line for a throw of eight class names (`encode`: the bridge's `encodeOutcome` against a second reading of `docs/value-format.md` section 7; `$` and a digit after it pass, a non-ASCII letter, a doubled dot, a leading digit and a slash are `bad-class-name`); and the 15 methods of `FieldOps.asm` (`fx`, 105 calls) |
| `tools/Probe.java` | the pinned JVM's answers: hand-made bytecode (ASM). The class with the fields is assembled at the four class-file versions (`X49` to `X65`, straight-line round trips; the other probes in `X65` with computed frames), `Y` for the object field, the four exception classes with trivial constructors (`()V`, `(String)V`). `chain` walks `getSuperclass()`; `encode` implements the grammar of value-format section 7; `fx` loads the assembled fixture's classes through a `URLClassLoader` under `-Xverify:all` and calls its static methods |
| `tools/Runtime.lean` | the same cases through `lean/AchatesExec`, each probe written as the emitter will write the IR (`docs/ir-spec.md` L31 to L33; `docs/naming.md`, "Fields (M4)"): `some` of a structure at its zeros for `new`, `Java.checkNonnull` as a step before each access, the operation of the field's type with `fun c => c.w` or `fun c v => { c with w := v }`, a write rebinding the object to `some` of its result, a row read from a field written through and stored back; a `Bare` probe leaves the IR's check out, so the operation's own null test answers. A throw is `JResult.throw (JExn.sub "<name>" <superclass's value>)`; `chain` prints `cls :: supers`; `encode` prints `Bridge.encodeOutcome (.throw cls)` without its leading members. `rtB49` is `rtB`: the version is the JVM's question |
| `FieldOps.asm` | the judged fixture (`milestone: M4`, `ACCEPT`, `diff+monitor`; under the waiting entry of `STATUS.md` for this directory, so the harness judges it when the M4 pipeline is in): `review.FieldOps`, a final class with a field of each type and a primitive-array field (an owned class, `docs/ownership.md` section 3), and 15 static methods in the shapes above: `byteRt`, `shortRt`, `charRt`, `boolRt`, `intRt`, `longRt`, `frame`, `twice`, `fresh`, `getNull`, `putNull`, `putOrder`, `arrField`, `throwIt` (throws `review.FieldOps$MyExn`, a trivial subclass of `RuntimeException`, for a negative argument), `throwAnon` (throws `review.FieldOps$1`, a trivial subclass of `$MyExn`: a `$1` name through the value format). Its constructor stores `new int[0]` into `fA` (M4-T2a step 5, below), so `fresh` is 1000 where the probe's `X` gives 1100. `run.sh` lints its header, assembles it with `achates fixtures build --with-waiting`, loads the three classes under the JVM's verifier and calls the 15 methods on 105 cases, which the runtime must answer the same way (the fixture's verdict, read a second time, before the harness reads it) |

`--deep` (`make deep`): the JVM's answers are the same in the interpreter (`-Xint`), with C1 and by default (C2); and four plants in
copies of `lean/` (`Field.lean` changed, the copy rebuilt: a `byte` read zero-extending, the `boolean` store's `& 1` replaced by
`!= 0`, a `char` store keeping 15 bits, the null test of a read throwing `ArithmeticException`) are each caught by check 1 (128, 120,
106 and 2 lines differ from the JVM).

## What was found (round 1, 2026-10-06)

- **The narrowing of a `byte`, `short` and `char` field does not depend on the class-file version or the execution mode** on the pinned
  JVM: the 672 round trips and the 8 sums are equal at versions 49, 50, 52 and 65, in `-Xint`, C1 and C2. The JVMS names the narrowing
  of a `boolean` field only; the other three rest on standing condition 1, and this set is the record for the versions a class file
  of the subset can have (the assembler's range is 45..65; a class file older than 50 has no frames, and the lifter's analysis does not
  read them).
- **The value format and a non-ASCII class name.** `docs/ir-spec.md` 2.2 lets a class name hold any Unicode scalar value outside a
  short list, so `class Ä extends RuntimeException` is an analysed class and a modeled exception class, and the emitter will write
  `JExn.sub "p.Ä" …` for it; `Bridge.isClassName` (ASCII only, `docs/value-format.md` section 7) refuses it, and the bridge writes
  `{"fail":"bad-class-name"}`, which the comparator treats as a mismatch to investigate and never as a pass (`encode p.Ä` pins both
  readings). Sound, but `docs/naming.md` "Exceptions" says `cls` "is what `Bridge.isClassName` accepts", which is not so for such a
  name; recorded in `docs/reviews/M4-T1e.md` for the architect (the JVM runner writes the same `fail` line, so the differential
  reports the method rather than passing it).
- No disagreement between the runtime and the JVM on any case; no planted fault survives.

## M4-T2a step 5, the retry's stop (2026-10-08)

The activation judged `FieldOps.asm` for the first time: its constructor was `aload_0; invokespecial Object.<init>; return`, which
leaves the field `fA [I` unset at the return. That is `NULLABLE_FIELD` (`docs/ownership.md` section 4, definite assignment, rule 3),
and each of the ten methods that call it is `UNKNOWN_EXTERNAL:review.FieldOps#<init>()V` (section 8, "Callees"): the header's
`ACCEPT` was wrong, and the checker right. The constructor now stores `new int[0]` into `fA` (a move of a fresh array into a field of
the receiver: `fA` joins `DA`), so the class is built as an owned class should be and the 15 methods keep their differential, which
is what the fixture is for. `fresh` reads `fA` as not null (1000, pinned in `run.sh` as `fx fresh => 1000`, and `tools/Runtime.lean`
answers it with `fxFresh`); the null array field of a new object stays a case of check 1 on the probe's class `X` (`fresh`,
`arrNull`), which has no constructor.
