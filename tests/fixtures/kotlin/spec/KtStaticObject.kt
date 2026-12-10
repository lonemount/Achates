// achates-fixture
// source: jvm-spec
// feature: KtStaticObject
// compilers: kotlinc
// milestone: M5
// verdict: REJECT
// reason: CLINIT_SIDE_EFFECT
// evidence: none
// covers: rule:statics
// method: KtStaticObjectKt#at(I)I
// method: KtStaticObjectKt#size()I

package spec

// A `@JvmField` property of an `object` is a `public static final` field of the object's class, which kotlinc sets in the class's
// `<clinit>` after it has built the single instance: `new KtStaticObject` and `putstatic INSTANCE`. A `new`, a call and a static
// field of an object type are outside the closed list of docs/ir-spec.md L38.3, so the reads of TABLE (in the facade function `at`)
// are `CLINIT_SIDE_EFFECT`.
object KtStaticObject {
    @JvmField
    val TABLE: IntArray = intArrayOf(1, 2, 3, 4)
}

fun at(i: Int): Int = KtStaticObject.TABLE[i]

fun size(): Int = KtStaticObject.TABLE.size
