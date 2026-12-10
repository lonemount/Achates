// achates-fixture
// source: tricky-source
// feature: KtCompanion
// compilers: kotlinc
// milestone: M6
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:companion, rule:statics
// method: viaConst
// method: viaLong
// method: viaField
// method: Counter$Companion#twice(I)I
// method: Counter$Companion#inc(I)I
// method: Counter$Companion#capped(J)J
// method: Counter$Companion#getBASE()I
// method: viaFun
// verdict: REJECT
// reason: UNSUPPORTED_TYPE:Ltricky/Counter$Companion;
// evidence: none
// covers: tricky:companion, rule:statics
// method: viaStatic
// verdict: REJECT
// reason: UNSUPPORTED_TYPE:Ltricky/Counter$Companion;
// evidence: none
// covers: tricky:companion, rule:statics
// method: viaVal
// verdict: REJECT
// reason: UNSUPPORTED_TYPE:Ltricky/Counter$Companion;
// evidence: none
// covers: tricky:companion, rule:statics
// method: viaCapped
// verdict: REJECT
// reason: UNSUPPORTED_TYPE:Ltricky/Counter$Companion;
// evidence: none
// covers: tricky:companion, rule:statics
// method: Counter#inc(I)I
// verdict: REJECT
// reason: UNSUPPORTED_TYPE:Ltricky/Counter$Companion;
// evidence: none
// covers: tricky:companion, rule:statics

package tricky

// A Kotlin companion object is a final class `Counter$Companion` with no field, and the outer class holds it in `public static final
// Companion`, which the outer `<clinit>` sets with `new C; dup; aconst_null; invokespecial C.<init>(DefaultConstructorMarker)V; putstatic
// Companion`: the closed production of docs/ir-spec.md L38.3 (KD2). Because the production is in the grammar, the outer class's other
// constants are extracted (`SCALE`, a `@JvmField`; `BASE`, read through the synthetic accessor `access$getBASE$cp`), but a *read of
// `Companion` itself* is `getstatic` of a field of an object type, and L38.2 (and the paragraph after the production) say it stays
// `UNSUPPORTED_TYPE:LC;` "including a companion getter call through it or an `@JvmStatic` wrapper". So:
//  - ACCEPT: `viaConst`, `viaLong` (a `const val` is inlined at the use site: no field is read), `viaField` (a read of an extracted
//    `@JvmField` constant), and the companion's own methods, whose `this` is a value class with no field (`twice`, `inc`, `capped`,
//    and `getBASE`, which calls the accessor that reads the extracted private constant `BASE`, a read of the class's own private
//    field, L19 (c)).
//  - REJECT `UNSUPPORTED_TYPE:Ltricky/Counter$Companion;`: every caller that goes through the `Companion` field: `viaFun`, `viaStatic`
//    (kotlinc calls `Companion.inc` even for a `@JvmStatic` function), `viaVal`, `viaCapped`, and the static forwarder `Counter#inc`.
//    The companion's methods are in the callee closure (the callee has a model), so the type is the only reason.

class Counter {
    companion object {
        const val STEP = 3
        const val LIMIT = 100L
        val BASE = 10
        @JvmField val SCALE = 4

        fun twice(x: Int): Int = x * 2

        @JvmStatic
        fun inc(x: Int): Int = x + STEP

        fun capped(x: Long): Long = if (x > LIMIT) LIMIT else x
    }
}

fun viaConst(x: Int): Int = x + Counter.STEP

fun viaLong(x: Long): Long = x + Counter.LIMIT

fun viaField(x: Int): Int = x * Counter.SCALE

fun viaFun(x: Int): Int = Counter.twice(x)

fun viaStatic(x: Int): Int = Counter.inc(x)

fun viaVal(): Int = Counter.BASE

fun viaCapped(x: Long): Long = Counter.capped(x)
