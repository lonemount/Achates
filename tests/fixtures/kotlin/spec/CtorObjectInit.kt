// achates-fixture
// source: jvm-spec
// feature: CtorObjectInit
// compilers: kotlinc
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// method: Empty#<init>()V
// method: Duo#<init>(II)V
// method: Wide#<init>(JIZBSC)V
// method: emptyObject
// method: makeSum
// method: makeWide
// method: roundTrip

package spec

// Twin of the Java file: `java/lang/Object.<init>()V` on the receiver of a constructor does nothing (docs/ir-spec.md L33).
// `Empty` has no field; `Duo` and `Wide` have primary constructors whose parameters are their fields, so the constructor only
// stores them (and, for the parameters of a class type, kotlinc would test them for null: here there are none).
fun emptyObject(x: Int): Int {
    val e = Empty()
    return x + 1
}

fun makeSum(a: Int, b: Int): Int {
    val p = Duo(a, b)
    return p.x + p.y
}

fun makeWide(l: Long, i: Int, z: Boolean, b: Byte, s: Short, c: Char): Long {
    val w = Wide(l, i, z, b, s, c)
    return w.l + w.i + (if (w.z) 1 else 0) + w.b + w.s + w.c.code
}

fun roundTrip(a: Int, b: Int): Duo = Duo(b, a)

class Empty

class Duo(@JvmField var x: Int, @JvmField var y: Int)

class Wide(
    @JvmField var l: Long,
    @JvmField var i: Int,
    @JvmField var z: Boolean,
    @JvmField var b: Byte,
    @JvmField var s: Short,
    @JvmField var c: Char,
)
