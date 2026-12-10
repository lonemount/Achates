// achates-fixture
// source: jvm-spec
// feature: ObjNewGet
// compilers: kotlinc
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// method: roundTrip
// method: make
// method: viaParam
// method: twoObjects
// method: Item#get()I
// method: Item#<init>(I)V

package spec

// Twin of the Java file: `new`, `invokespecial <init>`, `getfield` on a final class with one int field (docs/ir-spec.md
// L31 to L33). A Kotlin class is final unless it says `open`. The hook `gen` is in the companion object, as docs/fixture-format.md
// 9.1 says; it is no entry and judged by no part.
fun roundTrip(v: Int): Int {
    val o = Item(v)
    return o.v
}

fun make(v: Int): Item = Item(v)

fun viaParam(o: Item): Int = o.v + 1

fun twoObjects(a: Int, b: Int): Int {
    val p = Item(a)
    val q = Item(b)
    return p.v - q.v
}

class Item(@JvmField var v: Int) {
    fun get(): Int = v

    companion object {
        @JvmStatic
        fun gen(seed: Int): Item = Item(seed * 7 - 3)
    }
}
