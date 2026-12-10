// achates-fixture
// source: ownership-rule
// feature: OwnTypeLeafExtended
// compilers: kotlinc
// milestone: M4
// verdict: REJECT
// reason: UNSUPPORTED_TYPE:Lownership/Ctr;
// evidence: none
// covers: rule:type-classes
// method: useCtr
// method: setCtr
// method: Ctr#<init>(I)V
// method: Ctr#next()I

package ownership

// Twin of the Java file: an `open class` with a subclass in the same fixture, which no part names. A record names `Ctr` as the
// `super` of `Named` (docs/ir-spec.md 2.6, rule 4), so `Ctr` is no leaf class and is open in the sense of docs/ownership.md
// section 3, rule 3: every method whose types name it is `UNSUPPORTED_TYPE:Lownership/Ctr;`. The methods call nothing. This is the
// Kotlin entry that the M6 catalog planned as `OwnKtOpenClass`; an `open class` that nothing extends is `OwnTypeNonFinal`.
fun useCtr(c: Ctr): Int = c.n

fun setCtr(c: Ctr, v: Int) {
    c.n = v
}

open class Ctr(@JvmField var n: Int) {
    fun next(): Int {
        n = n + 1
        return n
    }
}

class Named(n: Int, @JvmField val tag: Int) : Ctr(n)
