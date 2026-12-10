// achates-fixture
// source: jvm-spec
// feature: KtStaticCompanion
// compilers: kotlinc
// milestone: M5
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:statics
// method: KtStaticCompanionKt#at(I)I
// method: KtStaticCompanionKt#size()I

package spec

// A `@JvmField` property of a companion object is a `public static final` field of the outer class, which kotlinc sets in the outer
// class's `<clinit>` after it has built the companion: `new C; dup; aconst_null; invokespecial C.<init>(DefaultConstructorMarker)V;
// putstatic Companion` for C = `KtStaticCompanion$Companion` (final, under `Object`, no field, two constructors): the companion
// production of docs/ir-spec.md L38.3 (KD2), then the array row. D and C extract under L38.4, and the reads of TABLE in `at` and `size`
// name the outer class (L38.1): accepted. Before M6 they were `CLINIT_SIDE_EFFECT`; a read of `Companion` itself would be `UNSUPPORTED_TYPE:LC;`.
class KtStaticCompanion {
    companion object {
        @JvmField
        val TABLE: IntArray = intArrayOf(1, 2, 3, 4)
    }
}

fun at(i: Int): Int = KtStaticCompanion.TABLE[i]

fun size(): Int = KtStaticCompanion.TABLE.size
