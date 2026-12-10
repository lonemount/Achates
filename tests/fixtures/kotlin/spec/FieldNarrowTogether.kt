// achates-fixture
// source: jvm-spec
// feature: FieldNarrowTogether
// compilers: kotlinc
// milestone: M5
// verdict: ACCEPT
// evidence: diff+monitor

package spec

// Twin of the Java file: 65535 stored and loaded through a `Byte`, a `Short`, a `Char` and a `Boolean` field of one object (JVMS 6.5
// `putfield`, `getfield`; docs/ir-spec.md L32).
fun store65535(n: Narrow) {
    n.b = 65535.toByte()
    n.s = 65535.toShort()
    n.c = 65535.toChar()
    n.z = 65535 != 0
}

fun storeAny(n: Narrow, v: Int) {
    n.b = v.toByte()
    n.s = v.toShort()
    n.c = v.toChar()
    n.z = (v and 1) != 0
}

fun load(n: Narrow): Int = (((n.b * 31 + n.s) * 31 + n.c.code) * 31) + (if (n.z) 1 else 0)

fun roundTrip(n: Narrow, v: Int): Int {
    store65535(n)
    val a = load(n)
    storeAny(n, v)
    return a * 7 + load(n)
}

class Narrow {
    @JvmField var b: Byte = 0
    @JvmField var s: Short = 0
    @JvmField var c: Char = '\u0000'
    @JvmField var z: Boolean = false
}
