// achates-fixture
// source: jvm-spec
// feature: CallInterfaceSingle
// compilers: kotlinc
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:dispatch
// method: sizeOf
// method: sumSizes
// method: viaNew
// method: bumpIt
// method: Impl#<init>(I)V
// method: Impl#size()I
// method: Impl#bump(I)V
// method: ignoreIface
// verdict: REJECT
// reason: UNSUPPORTED_TYPE:Lspec/Sized;
// evidence: none
// covers: rule:type-classes

package spec

// Twin of the Java file: `invokeinterface` of an interface that exactly one analysed class implements (`dispatch: cha`,
// `closed_world`), and an interface as a parameter type, which the checker refuses (an interface is an open class). kotlinc writes a
// `checkcast` to `Sized` for `val s: Sized = b`, which Java does not; the cast cannot throw (`Impl` implements `Sized`), so the
// lifter writes no step for it (docs/ir-spec.md L36).
fun sizeOf(b: Impl): Int {
    val s: Sized = b
    return s.size()
}

fun sumSizes(a: Impl, b: Impl): Int {
    val x: Sized = a
    val y: Sized = b
    return x.size() + y.size()
}

fun viaNew(n: Int): Int {
    val s: Sized = Impl(n)
    return s.size()
}

fun bumpIt(b: Impl, d: Int): Int {
    val s: Sized = b
    s.bump(d)
    return b.size()
}

fun ignoreIface(s: Sized, x: Int): Int = x + 1

interface Sized {
    fun size(): Int

    fun bump(d: Int)
}

class Impl(@JvmField var n: Int) : Sized {
    override fun size(): Int = n

    override fun bump(d: Int) {
        n += d
    }

    companion object {
        @JvmStatic
        fun gen(seed: Int): Impl = Impl(seed * 2 - 1)
    }
}
