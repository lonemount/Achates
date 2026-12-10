// achates-fixture
// source: tricky-source
// feature: KtObjectSingleton
// compilers: kotlinc
// milestone: M6
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:companion, rule:statics
// method: viaTwice
// method: viaStep
// method: Counters#bump(I)I
// method: Counters#twice(I)I
// method: viaBump
// verdict: REJECT
// reason: UNSUPPORTED_TYPE:Ltricky/Counters;
// evidence: none
// covers: tricky:companion, rule:statics
// method: viaBase
// verdict: REJECT
// reason: UNSUPPORTED_TYPE:Ltricky/Counters;, UNKNOWN_EXTERNAL:tricky.Counters#withBase(I)I
// evidence: none
// covers: tricky:companion, rule:statics
// method: Counters#withBase(I)I
// verdict: REJECT
// reason: CLINIT_SIDE_EFFECT
// evidence: none
// covers: tricky:companion, rule:statics

package tricky

// A Kotlin `object` is a final class with a `public static final INSTANCE`, built by its own `<clinit>`: `new Counters; dup; invokespecial
// Counters.<init>()V; putstatic INSTANCE`, then the object's properties (`base` is a *static* field, not an instance field, so the
// object has no instance state). The grammar of docs/ir-spec.md L38.3 has no `new` of D and no call but the companion production, whose
// constructor takes a `DefaultConstructorMarker`; it does not admit this. So:
//  - `viaBump`, `viaBase`: the call `Counters.f(x)` is `getstatic INSTANCE; invokevirtual`, and a read of the static `INSTANCE` is of a
//    field of an object type: `UNSUPPORTED_TYPE:Ltricky/Counters;` (L38.2, the type is decided before the class clauses). `viaBase`
//    also calls `withBase`, which has no model (below), hence `UNKNOWN_EXTERNAL` at the call (step 4).
//  - `Counters#withBase` reads the private static `base`, an int whose initializer is in `<clinit>` beside `new`: the closed list fails,
//    `CLINIT_SIDE_EFFECT` at that read. (`bump` reads no static: `STEP` is a `const val`, inlined.)
//  - ACCEPT: `bump` and `twice` (methods of a final class with no instance field, a value class), and the callers that reach no
//    `INSTANCE`: `viaTwice` (a `@JvmStatic` function of an object is a static method, and kotlinc calls it with `invokestatic`) and
//    `viaStep` (inlined `const val`).

object Counters {
    const val STEP = 2
    private val base = 7

    fun bump(x: Int): Int = x + STEP

    fun withBase(x: Int): Int = x + base

    @JvmStatic
    fun twice(x: Int): Int = x * 2
}

fun viaBump(x: Int): Int = Counters.bump(x)

fun viaBase(x: Int): Int = Counters.withBase(x)

fun viaTwice(x: Int): Int = Counters.twice(x)

fun viaStep(x: Int): Int = x + Counters.STEP
