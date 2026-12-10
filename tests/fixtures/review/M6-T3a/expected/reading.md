# The design's verdict for each probe (reviewer, round 1, by hand from KD1 to KD4)

"take" means the design lifts the method or admits the initializer, "refuse" that one of its rules (or an M4/M5 rule it keeps)
refuses it. The "today" column is the product's verdict in `expected/verdicts.txt` (before M6-T3b); the "JVM" column is the pinned
outcome in `expected/probes.txt`. The text (M6-T3a) names the codes; M6-T3b's reviewer step checks its verdicts against this table.

## Companions (KD2), on the outer class's `<clinit>`

| Class (`kt/Probe3a.kt`, `kt/Probe3b.kt`) | Design | Today | JVM (fresh loader) | Why |
|---|---|---|---|---|
| `K1` (`const val`, `val x`, `@JvmField val arr`, functions) | take, once F1 is repaired | `CLINIT_SIDE_EFFECT` | `b`: ok with D and D$Companion; `a`: `NoClassDefFoundError` with D alone | the production, then D3's opcodes; the stdlib is never loaded |
| `K1b`, `K10` (`@JvmStatic`), `K14` (an instance `init`), `K9` (a function with defaults) | take | `CLINIT_SIDE_EFFECT` | ok | the production and scalar stores only; `@JvmStatic` and `init {}` of the instance add nothing to `<clinit>` |
| `K12` (`y = x + 1`), `K13` (`arr`, then `z = arr.size`), `K4` (`init { arr[0] = 7 }`) | take | `CLINIT_SIDE_EFFECT` | ok: `y=2`, `z=2`, `arr=[7, 0, 0]` | a companion's `init` block and property initializers compile into D's `<clinit>` with D3's opcodes |
| `K16` (a loop in `init`) | refuse | `CLINIT_SIDE_EFFECT` | ok `sum=3` | D3: a backward branch (`goto ->14`) |
| `K2` (`companion object Factory`) | refuse as written (N1) | `CLINIT_SIDE_EFFECT` | `d`: ok | the same shape with `K2$Factory` and `K2.Factory`: the literal names refuse it |
| `K3` (`: java.io.Serializable`), `Cmp` (`: Comparator<Int>`) | take as written (N4) | `CLINIT_SIDE_EFFECT` | `c`: ok | KD2 has no "no superinterface" clause; a platform interface loads from the parent |
| `K3b` (`: Marker3a`, analysed) | refuse (by the amended loader, F1) | `CLINIT_SIDE_EFFECT` | `c`: `NoClassDefFoundError: review/Marker3a` | the loader defines only D and D$Companion |
| `K8` (`private companion object`) | take | `CLINIT_SIDE_EFFECT` | ok | `K8$Companion` is package-private final; the same production |
| `K5` (`var`), `K6` (`lateinit var`) | refuse | `MUTABLE_STATIC`; `UNSUPPORTED_TYPE`+`MUTABLE_STATIC` | ok | D3: `putstatic` of a non-final field (`K5.v`); `K6.s` is public static non-final |
| `K7` (`val x = compute()`), `K11` (a getter), `K15` (`val s = "str"`), `Lz` (`by lazy`) | refuse | `CLINIT_SIDE_EFFECT`; `UNSUPPORTED_TYPE`; `UNSUPPORTED_TYPE`; `UNSUPPORTED_TYPE` | ok (`K7`) | D3: a call; a `String` static (`ldc` of a String); `invokedynamic` and `LazyKt.lazy` |
| `O` (a Kotlin `object`), `E` (an enum with a companion), `IC` (an interface's companion) | refuse | `CLINIT_SIDE_EFFECT` | – | `new O` of its own class; `new E`, calls; `IC` is an interface (D2) and `IC$Companion` has fields and its own `<clinit>` (`$$INSTANCE`) |
| `K1` at v65 with `K1$Companion` at v50, frames stripped | taken by KD2's list as written (F2); should be refused | – | `e`: ok (fail-over); v51 stripped: `VerifyError` | D4's version rule names D only |

## Default arguments (KD3), the callee

| Method | Design | Today | JVM | Why |
|---|---|---|---|---|
| `Probe3aKt.dflt$default`, `g$default`, `h$default`, `ext$default`, `many$default`, `ld$default` | take the marker (the rest by today's rules: `ld$default` stays `FLOAT`) | `UNSUPPORTED_TYPE:Ljava/lang/Object;` | `dflt$default(…,null)=3`, with `new Object()`, `"s"`, `int[0]`: 3 | synthetic, static, `$default`, last `Object`, never loaded |
| `F.f$default`, `O.f$default`, `K9$Companion.f$default`, `Ov.f$default` (`@JvmOverloads`) | take the marker; `O` and `K9$Companion` stay refused by their receiver's type | `UNSUPPORTED_TYPE:Ljava/lang/Object;` | – | a final class's member |
| `Op.f$default` (open), `Ab.f$default` (abstract), `I3a.f$default` (interface), `I3a$DefaultImpls.f$default` | refuse: no marker | `UNSUPPORTED_TYPE:Ljava/lang/Object;` (+ `UNRESOLVED_DISPATCH` for `Op`) | `Op.f$default(o,0,1,new Object())` throws `UnsupportedOperationException` | `aload 3; ifnull` tests the marker; `DefaultImpls` forwards it (`aload 3`) |
| `P.copy$default`, `Q.copy$default`, `D2.copy$default`, `N.copy$default` | take the marker | `UNSUPPORTED_TYPE:Ljava/lang/Object;` | `P.copy$default(P(1,2),0,3,2,null)=P(0,2)`, the same with `new Object()` | the receiver is a value class; the mask is an `int` |
| `R.copy$default` | take the marker; refused by `R.<init>` (`ALIAS_STORE`) | `UNSUPPORTED_TYPE:Ljava/lang/Object;` | – | KD1: the array field's constructor stores a parameter |
| `C3a.<init>(IIIMarker)`, `C3a.<init>(JIMarker)`, `D2.<init>(IIIMarker)`, `Ex.<init>(String,I,Marker)` | take the marker (`Ex` stays refused: a `String` parameter, an exception class) | `UNSUPPORTED_TYPE:Lkotlin/jvm/internal/DefaultConstructorMarker;` | `C3a.<init>(1,0,2,null).b=2` | `<init>`, synthetic, last `DefaultConstructorMarker`, never loaded; the body delegates to `this(…)`, which the lifter takes today (`C3a.<init>(J)V` accepted) |
| `K1$Companion.<init>(Marker)` and the 19 other marker constructors | take the marker (N8) | `UNSUPPORTED_TYPE:Lkotlin/jvm/internal/DefaultConstructorMarker;` | `K1$Companion.<init>(null)`: an instance | the same form with no other parameter |

## The callers (KD3), today `UNKNOWN_EXTERNAL` of the callee

Every call of a `$default` method or a marker constructor on record pushes `aconst_null` immediately before the call (22 sites
in `== call sites`); the one `aload 3` is `I3a$DefaultImpls.f$default` forwarding its own marker (not taken). N2 proposes the
closed form "the argument is `aconst_null`".

## Data classes (KD1) and the generated methods (KD4)

| Method | Design | Today | Why |
|---|---|---|---|
| `P.<init>(II)`, `P.copy(II)`, `P.component1/2`, `Probe3aKt.comp`, `copyAll`, `D2.<init>(II)` | take | accepted | ordinary methods of a value class (KD1) |
| `R.<init>([I)`, `R.copy([I)` | refuse | `ALIAS_STORE`; `UNKNOWN_EXTERNAL` | a constructor stores a parameter's array (KD1's last sentence) |
| `P.equals(Object)`, `eqP` | refuse | `UNSUPPORTED_TYPE:Ljava/lang/Object;`, `UNSUPPORTED_INSN:instanceof`; `Intrinsics.areEqual` | KD4's `Object` parameter |
| `P.toString()`, `tsP` | refuse | `UNSUPPORTED_TYPE:Ljava/lang/String;`, `INVOKEDYNAMIC` | KD4's `String` result and `invokedynamic` |
| `P.hashCode()`, `V.hashCode()`, `S.hashCode()` | refused by none of KD4's codes (F3) | `UNKNOWN_EXTERNAL:java.lang.Integer#hashCode(I)I` | `getfield; invokestatic Integer.hashCode(I)I; bipush 31; imul; …; iadd` |
| `Q.hashCode()` | F3 | `UNKNOWN_EXTERNAL:java.lang.Long#hashCode(J)I`, `Boolean#hashCode(Z)I` | the same with the `Long` and `Boolean` rows |
| `R.hashCode()` | F3 (the array row) | `UNKNOWN_EXTERNAL:java.util.Arrays#hashCode([I)I` | |
| `N.hashCode()`, `hcN` | F3 | `UNKNOWN_EXTERNAL:review.P#hashCode()I` | follows `P.hashCode` |

## Reads of a companion from another class (KD2's last bullet)

| Reader | Design | Today | Why |
|---|---|---|---|
| `Reader.c()` (`K1b.C`, `const val`) | take | accepted | inlined `iconst_5` |
| `Reader.arr()` (`K1b.arr`, `@JvmField`) | take, once F1 is repaired | `CLINIT_SIDE_EFFECT` | `getstatic K1b.arr` |
| `Reader.x()` (`K1b.x`, a `val`) | refuse | `UNSUPPORTED_TYPE:Lreview/K1b$Companion;` | `getstatic K1b.Companion; invokevirtual K1b$Companion.getX()`: a read of a static of object type |
| `Reader.icx()`, `ica()` (`IC`'s companion) | refuse | `UNSUPPORTED_TYPE:Lreview/IC$Companion;` | the same through an interface's companion |

# Round 2: the redesign (decision "M6-T3a, the redesign"), read on the new probes (reviewer, by hand)

The redesign note's section 2 reads round 1's probes; the rows below are the new ones of `kt/Probe3c.kt` and the loader rows `g` to
`k`. "Design" is the redesigned KD1 to KD4; "today" is `expected/verdicts.txt`; "JVM" is `expected/probes.txt`.

## KD2: the class C beyond its two constructors (`loader g` to `k`)

| Probe | Design | Today | JVM (fresh loader of D and C) | Why |
|---|---|---|---|---|
| `K17` (`fun mk(c): Base3 = if (c) S3(1) else S3(2)`), `K20` (`fun mk(): Base3 = S3(1)`), `K21` (`Any`, `listOf`, a template), `K18` (`fun mk(): P3`) | take | `CLINIT_SIDE_EFFECT` | `g`: ok; `P3` never loaded; at 49 and 51 alike | kotlinc writes `checkcast` before every `areturn` and at every merge, so the type checker compares names and loads no unit class |
| `K20$Companion.mk()` with its `checkcast` removed (javac's shape) | refuse: `CLINIT_SIDE_EFFECT` | – | `g`: `NoClassDefFoundError: review/Base3` | the verifier must load `Base3` and `S3` to decide the `areturn`; the loader defines neither (coverage, as the design says) |
| `K19` (`try { throw Ex3() } catch (e: Ex3)`), `K23` (`throw Ex3()`) | refuse: `CLINIT_SIDE_EFFECT` | the same | `g`: `NoClassDefFoundError: review/Ex3` | a catch type and the operand of `athrow` are checked against `Throwable`: the one load kotlinc's shapes need |
| `K22` (`throw IllegalStateException`), `K24` (`catch (e: IllegalStateException)`) | take | `CLINIT_SIDE_EFFECT` | `g`: ok | a platform exception loads from the parent |
| `K18` with C renamed `jdk/internal/misc/Unsafe` | the text must say: the literal reading (N(D) answered from the bytes before delegating) takes it; a parent-first loader refuses it | – | `h`: N(D)-first ok `x=18`; parent-first `IllegalAccessError` (java.base does not export the package) | N10 of round 2: the two readings of "C is defined when the JVM first asks" |
| `K18` with C renamed `java/lang/Companion3a` | refuse (the JDK's answer) | – | `h`: `SecurityException: Prohibited package name` under either reading | |
| `K18$Companion` with `PermittedSubclasses` | refuse (the JVM's answer) | – | `i`: `ClassFormatError` (final class) | |
| `K18$Companion` with `NestHost review/Zzz` (undefined); with a `Record` attribute | take | – | `i`: ok, ok | a nest host is resolved lazily; a `Record` attribute under `Object` is ignored |
| `K18$Companion.<init>(Marker)` private, no nest; private with `NestHost K18` and D's `NestMembers`; `ACC_SYNCHRONIZED` | refuse (the JVM's answer); take; refuse (the JVM's answer) | – | `j`: `IllegalAccessError`; ok; `ClassFormatError` | the grammar reads C's instructions, not its flags; the nest check loads D, already defined |
| `K18b` (a copy of `K18`) naming `K18$Companion` too | take, each D in its own loader | – | `k`: ok, ok | |

## KD3: the new forms and the call (`kt/Probe3c.kt`, `marker, round 2`)

| Probe | Design | Today | Why |
|---|---|---|---|
| `Pv#pf$default` (a private function's), `Probe3cKt#vf$default` (`vararg` + a default), `Pv#<init>(IILMarker;)V` | marker methods: the entry `REJECTED`, a callee in S | `UNSUPPORTED_TYPE` of the marker | synthetic, never-loaded marker (54 KD3 markers in the set) |
| `Pv#callPf`, `Probe3cKt#callVf`, `callPv` | take | `UNKNOWN_EXTERNAL` of the marker method | `aconst_null` before each call |
| `Caller3c.effect` (ASM: `aaload` of an empty array in the marker's place) | refuse the call (not `aconst_null`) | – (not an entry) | the JVM throws `ArrayIndexOutOfBoundsException` where a model that dropped the argument returns 3; `plain` returns 3 |

## KD4: by class kind (`kt/Probe3c.kt`)

| Probe | Design | Today | Why |
|---|---|---|---|
| `H#hashCode()I` (final class, `bipush 7`), `Probe3cKt#hh` | **refuse** (KD4's code; its caller `UNKNOWN_EXTERNAL`) | **`ACCEPTED`, `ACCEPTED`** | the first lifted override on any pin: M6-T3b's re-pin moves these two lines |
| `H#equals`, `H#toString` | refuse (the lifter's types first) | `UNSUPPORTED_TYPE` | |
| `Probe3cKt#hashCode()I` (a top-level function), `hstatic` | take | `ACCEPTED` | static: not an override |
| `HO#hashCode` (`super.hashCode()`), `hho`; `hh0` (`H0` overrides nothing) | refuse, as today | `IDENTITY`; `UNKNOWN_EXTERNAL`; `IDENTITY` | `Object`'s own method is L37's |
| `HB#hashCode` (open), `HS#hashCode` (`super.hashCode() + 1`), `HAC#hashCode` (an abstract override's), `hhb`, `hhs`, `hha` | refuse (KD4 once lifted; today's codes first) | `UNSUPPORTED_TYPE` of the open receiver; `UNRESOLVED_DISPATCH` | |
| `W#equals-impl0(II)Z`, `Probe3cKt#eqW` (a `@JvmInline value class`'s `==`) | take, as today (outside KD4: static, another name) | `ACCEPTED`, `ACCEPTED` | N13 of round 2 |
| `W#hashCode-impl(I)I`, `hcW`, `W#hashCode()I` | as today; `W#hashCode()I` KD4 once its row exists | `UNKNOWN_EXTERNAL:Integer.hashCode` | |

# The text, round 1 (`e36a506f`), read on the text's own example (reviewer, by hand)

| Probe (`tools/Probe3a.java`, `example10e`) | Text | Today | JVM | Why |
|---|---|---|---|---|
| `p.A#d$default(ILjava/lang/Object;)I` (synthetic, static, `iload_0; ireturn`) | a marker method (L40): lifted with `kind: "marker"`, in S*, its entry `REJECTED` with `UNSUPPORTED_TYPE:Ljava/lang/Object;` and no `at`; function `p.A.«d$default» (x : JInt) : JResult JInt` ("Names", rule 2; the text says `p.A.d_default`: F2) | `UNSUPPORTED_TYPE:Ljava/lang/Object;` (the lifter's) | `use(5) = 5`, `use(-7) = -7` | slot 1 is named by no instruction |
| `p.A#use(I)I` (`iload_0; aconst_null; invokestatic; ireturn`) | take: `aconst_null` immediately before an invocation that is no branch target; the call's `args` omit the marker (10e's example) | `UNKNOWN_EXTERNAL:p.A#d$default(ILjava/lang/Object;)I` | the same | M6-T3b's re-pin moves this line |
| `p.B#d$default(I)I` (no marker), `p.B#use(I)I` | as today: an ordinary static with a `$` in its name | `ACCEPTED`, `lean=p.B.«d$default»`; `ACCEPTED`, `lean=p.B.use` | the same | the pin of what the product names a `$` component |
