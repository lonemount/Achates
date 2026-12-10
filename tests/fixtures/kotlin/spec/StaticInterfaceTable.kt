// achates-fixture
// source: jvm-spec
// feature: StaticInterfaceTable
// compilers: kotlinc
// milestone: M5
// verdict: REJECT
// reason: CLINIT_SIDE_EFFECT
// evidence: none
// covers: rule:statics

package spec

// Twin of the Java file. A table declared in an interface companion with `@JvmField` is a `public static final` field of the
// interface itself, set by its `<clinit>`. The read names the interface (`Table.DATA`), so it is linked (docs/ir-spec.md L38.1),
// and L38.2 asks that D be a class and not an interface: `CLINIT_SIDE_EFFECT`.
interface Table {
    companion object {
        @JvmField
        val DATA: IntArray = intArrayOf(10, 20, 30)
    }
}

fun sum(n: Int): Int {
    var s = 0
    for (i in 0 until n) {
        s += Table.DATA[i]
    }
    return s
}

fun at(i: Int): Int = Table.DATA[i]
