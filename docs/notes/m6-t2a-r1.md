# M6-T2a, the architect's redesign after step 0's round 1: the evidence (2026-10-13)

Decision "M6-T2a-r1" and `plan/M6-tasks.md`, "Task 2: the design" (as redesigned) cite this note as "r1 note, section n". It holds what the redesign measured: the construct list (section 1), the class of finding F1 and its members (section 2), the pinned standard library's names (section 3), the cost of P2k on record (section 4), the reviewer's set read by the redesigned form (section 5), and the promise's reading (section 6). Nothing here is a rule: the rules are M6-T2a's text, after round 2 of step 0.

**Where it ran.** The architect's container, lane L2 (`--cpus=2`), 1-minute load 0.2 to 0.7. Probes of seconds under `build/m6-t2a-r1/` and then `build/m6-t2a-r1-probe/`; no store, no tier, no gate, no review set, no `bin/achates` run.

**The command.** From the repository root, `docs/notes/m6-t2a-r1/probe.sh > docs/notes/m6-t2a-r1/probe.txt` (about 10 s wall, 16 CPU s). It ran once in `env -i HOME=/tmp PATH=/opt/java/openjdk/bin:/usr/bin:/bin`, and `probe.txt` is that run's output. The files beside it: `Calls.java` (platform calls by method, grouped), `Refs.java` (the jar's packages and the names its class files hold), `Loops.kt` and `Add.kt` (kotlinc probes), `src/` (two unit classes in packages of the standard library, and the two drivers). The reviewer's set is read from its pin, `tests/fixtures/review/M6-T2a/expected/probes.txt`, at `25eea7f7`.

## 1. The construct list, measured (F2)

**The list** (KU1, closed): `plan/M6.md`'s test-writer list (arithmetic with wraparound, unsigned division and remainder, comparison, the conversions among `UByte`, `UShort`, `UInt`, `ULong` and the signed integer types, shifts, the bitwise operations and `inv`), at each width and across widths, with literals and the `MIN_VALUE`/`MAX_VALUE` constants, and the ranges and loops that F2 names: `in` and `!in` over `..`, `..<`, `until` and `downTo`, a `when` with `in` arms, `for` over those ranges, a `while` on `<`, `repeat`.

**What the pinned kotlinc writes for it** (`probe.txt`, section 1: 1a is the set's 243 shapes, 1b is `Loops.kt`'s 16 functions). Every platform `invokestatic` of a function of the list is one of fourteen descriptors:

| Part | Descriptor | Written for |
|---|---|---|
| J | `java/lang/Integer.compareUnsigned(II)I`, `java/lang/Long.compareUnsigned(JJ)I` | `<`, `<=`, `>`, `>=`, `compareTo` of `UInt` and `ULong`, and of mixed widths after widening; a `while` on `<` |
| J | `java/lang/Integer.divideUnsigned(II)I`, `remainderUnsigned(II)I`; `java/lang/Long.divideUnsigned(JJ)J`, `remainderUnsigned(JJ)J` | `/`, `%`, `floorDiv`, `mod` at every width (the narrow ones widened first) |
| J | `java/lang/Integer.toUnsignedLong(I)J` | nothing of the list: kotlinc writes `i2l; ldc2_w 4294967295; land`. The set's one site (`toUL`) is a Kotlin call of the Java method by name (N2) |
| K | `kotlin/UInt.constructor-impl(I)I`, `kotlin/ULong.constructor-impl(J)J`, `kotlin/UByte.constructor-impl(B)B`, `kotlin/UShort.constructor-impl(S)S` | every value of an unsigned type that the bytecode computes: arithmetic, shifts, the bitwise operations, a conversion to an unsigned type, a narrow operand widened for a mixed-width operation (`iand 255`), a loop's counter |
| K | `kotlin/jvm/internal/Intrinsics.compare(II)I` | every comparison of `UByte` and `UShort` (`iand 255`/`65535` on both operands first): 7 sites |
| K | `kotlin/UnsignedKt.uintCompare(II)I`, `kotlin/UnsignedKt.ulongCompare(JJ)I` | every range test (`in`, `!in`, `when`'s `in`) and every `for` bound over `..`, `..<`, `until`, `downTo`, a reversed literal range |

Same-width `/`, `%` and comparisons of `UInt` and `ULong` write a J row and nothing else (`divI`, `remI`, `ltI`, `cmpL`, `cmpLong`, …): the quotient is returned as it is, with no constructor. Equality (`if_icmpne`, `lcmp`), the conversions to a signed type, and the constants write no call.

**Not in the list, and what each writes** (none is a row; every one stays `UNKNOWN_EXTERNAL`): `step` (`kotlin/internal/UProgressionUtilKt.getProgressionLastElement-Nkh28Cs(III)I`, `stepI`); `takeHighestOneBit`, `takeLowestOneBit` (`Integer.highestOneBit`, `Long.lowestOneBit`); `maxOf`, `minOf` (`UComparisonsKt`), `coerceAtLeast`, `coerceIn` (`URangesKt`); the unsigned arrays (`UIntArray`, `UByteArray`, `ULongArray` members); text (`toString-impl`, `Integer.toUnsignedString`, `UStringsKt`); `hashCode`, `==` against `Any` (`hashCode-impl`, `equals-impl`); boxing (`box-impl`, `unbox-impl`, `Comparable.compareTo`, `List.get`); `Double` and `Float` (`UnsignedKt.uintToDouble`, `doubleToUInt`, …). `countOneBits`, `rotateLeft`, `rotateRight`, `countLeadingZeroBits`, `countTrailingZeroBits` call M5's rows; a rotation's result then calls a constructor (K).

**What no construct writes:** `Intrinsics.compare(JJ)I` (it is `ulongCompare`'s callee, an edge of its closure), and eighteen of `UnsignedKt`'s twenty methods (`probe.txt`, 3c): `uintDivide-J1ME1BU`, `uintRemainder-J1ME1BU`, `ulongDivide-eb3DHEI`, `ulongRemainder-eb3DHEI` (kotlinc writes the JDK's at `-jvm-target 21`), the eight `Float`/`Double`/`Long` conversions (six private), the four `toString` helpers (three private).

## 2. F1's class, and its members

**The class.** A name that a model trusts resolves, at run time, to bytes that the unit or the class path supplies. A model *trusts* a name when the code it stands for resolves it: by the constant pool, by the verifier while linking, by a class initializer, by reflection on a string. For `java.*` the JVM closes the class: the application loader delegates to its parents first and `defineClass` refuses the name (P2). For the standard library nothing does: its jar sits on the application class path, beside the unit, and the first element that holds a name wins.

**Three members**, each with the unit's class before the jar (the order of `Compilers.classPath`) and the pinned JVM:
- *A K row's closure* (the set's `shadow`): a unit class `kotlin.jvm.internal.Intrinsics` runs inside `UnsignedKt.uintCompare`; `inR(5)` is `false`, `loopU(4)` is `0`.
- *L29, on `main` today* (`probe.txt`, 2a): a unit class `kotlin.KotlinNullPointerException` that is not a `Throwable`. `Intrinsics.checkNotNullParameter` on a non-null array throws `VerifyError`: linking `Intrinsics` verifies `throwNpe`, which loads that name. Today's lifter reads `Intrinsics` from the jar (a platform class, so L29's `check.nonnull` applies) and the other class from the unit (an analysed class), and the model passes the check. The execution is outside A only by standing condition 2's "Behaviour" bullet. With the jar first, the call returns.
- *A K row's own class* (2b): a unit class `kotlin.UInt$Companion`. `add(1u, 2u)`, whose only platform call is `UInt.constructor-impl(I)I` (a closure of the root alone), initializes `kotlin.UInt`, whose `<clinit>` builds its companion; the unit's constructor runs inside the activation. With the jar first, it does not.

**What follows for the repairs that round 1 offered.**
- *(i) rows whose closure edges resolve in the image only* closes the edges, not the class: the third member has no edge, and the second is no row.
- *(ii) the class-path index stops a run that holds such a class* is a choke point for every member, and it is P2k (KU3) with one bound: the packages of the jar, read from the jar (section 3), and only in a run whose class path holds the pinned jar (section 4).
- *(iii) a promise sentence* is not needed for F1.

## 3. The pinned jar: its packages, and the names its class files hold

`probe.txt`, sections 0 and 3:
- `kotlin-stdlib-2.4.20.jar`, SHA-256 `2226de46…884e25f`: 995 class entries, 994 at the root and `META-INF/versions/9/module-info.class`. The manifest says `Multi-Release: true`, and no class but `module-info` has a versioned entry, so the JVM loads every class from its root entry, as the lifter reads it. No `Sealed` attribute.
- **47 packages**, all `kotlin` or under it (section 3's list). The jar has no class in the unnamed package.
- **By the constant pool and the descriptors** (`CONSTANT_Class`; `NameAndType`, `MethodType` and member descriptors): no class outside the jar and the image, and no missing class of the jar's packages.
- **By strings:** 65 dotted constants name a class of one of the jar's packages that the jar lacks: type names for display (`kotlin.Int`, `kotlin.collections.MutableList`, in `ClassReference$Companion` and `TypeIntrinsics`). Fourteen more lie outside its packages and the image: twelve display names (`kotlin.Int.Companion`, …) and two class names that reflection loads: `android.os.Build$VERSION` (in `JDK7PlatformImplementations$ReflectSdkVersion` and `JDK8PlatformImplementations$ReflectSdkVersion`) and `kotlin.reflect.jvm.internal.ReflectionFactoryImpl` (kotlin-reflect's, in `kotlin.jvm.internal.Reflection`).
- **The classes the models rely on** (3b): `kotlin.UInt`, `ULong`, `UByte` and `UShort` each have a `<clinit>` that builds its companion through the companion's synthetic marker constructor; the four companions, `UnsignedKt`, `Intrinsics` and `NoWhenBranchMatchedException` have none. None holds an `ldc` of a string or a class. A K row's closure is in E3's G (no string, no reflection). So no K row, no L29 call and KS4's class reach either reflection target.

So, in a run where no analysed class lies in one of the 47 packages, every name that a K row, L29 or KS4 trusts is the jar's class or the image's, whatever the order of the class path: P2 for the standard library.

## 4. P2k's cost on record

**Every place on record that defines a class in a package of the jar** (a search of the sources for `package kotlin…`, assembler `.class kotlin/…` and ASM `visit(…, "kotlin/…")`, on `main` at `9ad4c4a1` and at the heads of every M6 branch: `M6-F1` `1fa17634`, `M6-F2` `03ab940f`, `M6-F4` `3d975ba3`, `M6-F5` `934da4d0`, `M6-T1a` `b51376e3`, `M6-T3a` `933bdb71`, `M6-T4a` `b1f3e705`, `M6-T5` `c4f6270d`):

| Where | The class | The class path of its run | P2k |
|---|---|---|---|
| `review/M3-T1c/Refusals.asm` | `kotlin/jvm/internal/Intrinsics` | the assembler's directory alone (`Judge.java`: `List.of(dir)` for every compiler but kotlinc) | asks nothing: no platform element |
| `review/M4-T2a/tools/Scenarios.java`, K1 | `kotlin/jvm/internal/Intrinsics` | the scenario's directory alone (`Review2a.lift(List.of(k), …)`) | asks nothing |
| `review/M5-T2a/Template.asm`, the user-class path | `kotlin/ranges/RangesKt___RangesKt` | `kt-caller:kt-user`, with no jar (the other two paths hold no such class) | asks nothing |
| `review/M6-T2a/java/kotlin/jvm/internal/Intrinsics.java` | `kotlin/jvm/internal/Intrinsics` | the unit and the pinned jar (`shadow`, `achates`) | **stops the run**: its purpose |

No fixture of `tests/fixtures/{java,kotlin,public}` and no conformance case defines one, and the pinned kotlinc writes none without `-Xallow-kotlin-package`. So P2k changes no golden and no verdict on record, and one review set's lines (the reviewer's own, brought to it by M6-T2c's reviewer step).

**Beyond the record.** A run stops whose class path holds the pinned jar and also: a second standard library of another version; a `kotlin-stdlib-jdk7` or `-jdk8` of 1.7 or older (their packages, `kotlin.internal.jdk8` and the like, are packages of the pinned jar); a jar that shades the standard library. Each is a run in which the program may execute other bytes under the names the models trust. Two common dependencies hold none of the 47 packages (3d): `kotlin-reflect` 1.6.10 (62 packages) and `kotlinx-coroutines-core-jvm` 1.8.0 (15). M7 runs its libraries with the pinned library as the platform (`plan/M7.md`, "Dependencies").

## 5. The reviewer's set, read by the redesigned form

The set's functions (`kt/Unsigned2a.kt`), by section 1's groups; `Loops.kt`'s in brackets. "Taken" means that every platform call is a linked row; every other rule still judges the method, and the verdicts are the text's.

| Group | Functions | Under promise v2 (J alone) | From promise v4 and M6-T2f (J and K) |
|---|---|---|---|
| No platform call | `eqI`, `neI`, `eqL`, `eqB`; the 16 conversions to a signed type (`b2B` … `l2L`); `maxC`, `minC`, `maxCL`, `litL`, `litB`, `litS`, `maxB`, `mulWrap`, `whenI`; `F`'s and `G`'s accessors; `K.D`'s and `K2`'s accessors; `wrap`, `unwrap`, `id`, `callDflt`, `dflt$default`, `len`, `arrOf`; `nulB` | no row needed | the same |
| J only | `ltI`, `leI`, `gtI`, `geI`, `cmpI`, `uIntCmpRaw`, `divI`, `fdivI`, `divZero`, `remI`, `modI`, `ltL`, `cmpL`, `divL`, `fdivL`, `divRaw`, `remL`, `modL`, `toUL` [`cmpLong`]; M5's `bits`, `trail`, `lead` | taken | taken |
| K: a constructor | `addI`, `subI`, `mulI`, `incI`, `decI`, `negU`, `addL`, `subL`, `mulL`, `addB`, `subB`, `mulB`, `addS`, `addIB`, `addBI`, `addIL`; `b2s`, `b2i`, `b2l`, `s2b`, `s2i`, `s2l`, `i2b`, `i2s`, `i2l`, `l2b`, `l2s`, `l2i`, `B2b` … `L2l` (16), `C2i`; `shlI`, `shrI`, `shlL`, `shrL`, `sh`; `andI` … `invS` (14); `F.sum`, `K.get`, `K2$Companion.sf`, `alias`, `retOnly`, `retB`, `retL`, `dflt`, `sumArr`, `twice`, `ext`, `fieldRead` [`repeatU`, `neg`] | `UNKNOWN_EXTERNAL` (the constructor) | taken |
| K with J | `ltIB`, `ltBI`, `loopW`, `noUcmp`, `absDiff`; `divB`, `fdivB`, `divS`, `divIB`, `divSB`, `noU`, `noUB`; `remB`, `remS`, `modB`, `modIB`, `modS`, `modLS`; `ltIL`, `ltLI`, `ltLB`, `cmpIL`; `divBL`, `divLB`, `divIL`; `remLI`, `noUL`; `rot`, `rotR` (M5's rotations) [`whileI`] | `UNKNOWN_EXTERNAL` | taken |
| K: `Intrinsics.compare(II)I` | `ltB`, `cmpB`, `ltS`, `cmpS`, `ltBS`, `cmpBS` [`ushr`] | `UNKNOWN_EXTERNAL` | taken |
| K: `uintCompare`, `ulongCompare` | `inR`, `inU`, `inL`, `inB`, `loopU`, `loopD` [`closedI`, `rangeUntilI`, `revI`, `inS`, `ubyteLoop`, `untilL`, `downL`, `notInI`, `whenRange`, `inLvar`] | `UNKNOWN_EXTERNAL` | taken |
| No row | `high`, `low`; `maxI`, `minL`, `coerce`, `coerceIn` [`stepI`]; `toD`, `toF`, `fromD`, `fromDL`; `str`, `strR`, `parse`; `hc`, `eqAny`; `cmpIface`, `boxed`, `nul`, `lst`; `arrGet`, `arrSize`, `arrSet`, `arrB`, `arrL`, `arrSum`, `arrIdx`, `arrNew`; `Meters`' `toString-impl`, `hashCode-impl`, `equals-impl0` | `UNKNOWN_EXTERNAL` | `UNKNOWN_EXTERNAL` |
| P2k | `shadow`, and `achates` with the shadow class: the unit's `kotlin.jvm.internal.Intrinsics` and the pinned jar | today: as the set pins | the run stops with the class's name (M6-T2c on); without the jar, as today |

`nulB`'s parameter is a `kotlin.UByte?` (`Lkotlin/UByte;`): it makes no call, and its type is refused as today. `wrap` and `unwrap` take and give a `Meters`, whose JVM type is its `int`; KN2's table gives a member with a value-class position no fact (M6-T1a's redesign, N8), so neither gets the flag.

## 6. The promise (A1)

Promise v2's words for code that Achates did not read, as approved (`APPROVED.lock`, 2026-10-06):
- `soundness.md` section 5: "An *external* is a method whose code Achates does not read and whose model is a JDK model of `AchatesExec` (PLAN §8, "JDK models"; from M5)"; "A method whose activation would call a method that has neither a lifted model nor a JDK model is refused with `UNKNOWN_EXTERNAL` (PLAN §7). The one exception is a Kotlin intrinsic that the checker treats as a no-op … So every name in an accepted method's `externals` has a JDK model"; "On the JVM side, an external runs the JDK's own code"; "Standing condition 2 … requires each external to behave as it does on the pinned JDK".
- `assumptions.md` section 3, standing condition 2: "In v0.1 there are two kinds of such method: the externals (from M5), JDK methods with a JDK model …: the reference is the JDK of `[java]`; the Kotlin intrinsics that the checker treats as no-ops (from M3) …". `nonnull(p)` names the intrinsics: `checkNotNullParameter`, `checkNotNull`, `checkNotNullExpressionValue`.
- PLAN §8, "JDK models (M5, M6)", names for Kotlin's unsigned types the JDK's `divideUnsigned`, `remainderUnsigned`, `compareUnsigned` and `toUnsignedLong`. `plan/M6.md`'s task 2 adds "Kotlin's `UnsignedKt` helpers".

A K row is a model of a method of the pinned standard library: not a JDK model, and not one of the three no-op intrinsics. An accepted method that calls one would break the sentence "every name in an accepted method's `externals` has a JDK model". So the K rows need a promise change; the J rows do not. Decision "M3-S4", item 6 read the same question for an *analysed* method of the platform and routed it to the person; M4 chose the refusal. KS4's constructor of `kotlin.NoWhenBranchMatchedException` is the same case (an activation calls a method of the standard library that has no JDK model): follow-up M6-T2a-f1.
