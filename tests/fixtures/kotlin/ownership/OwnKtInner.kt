// achates-fixture
// source: ownership-rule
// feature: OwnKtInner
// compilers: kotlinc
// milestone: M6
// covers: rule:params-borrowed, rule:type-classes
// method: Pt#make
// verdict: ACCEPT
// evidence: diff+monitor
// method: Pt$In#<init>(Lownership/Pt;I)V
// verdict: ACCEPT
// evidence: diff+monitor
// method: Pt#viaInner
// verdict: ACCEPT
// evidence: diff+monitor
// method: OwnKtInner$In#<init>(Lownership/OwnKtInner;I)V
// verdict: REJECT
// reason: ALIAS_STORE
// evidence: monitor
// witness: OwnKtInnerDriver#run
// method: OwnKtInner#make
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL
// evidence: none
// method: OwnKtInner#viaInner
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL
// evidence: none

package ownership

// An `inner class` keeps its outer object in a synthetic field `this$0`, which its constructor stores from a parameter. When the
// outer class has only `final` scalar fields (`Pt`) it is a value class, so is the inner class, and the store is a copy
// (docs/ownership.md section 3, rule 1; `params-borrowed`: "an object of a value class is a value"). When the outer class holds
// an array (`OwnKtInner`) it is an owned class: `In`'s constructor stores a parameter into a field, `ALIAS_STORE`, and the
// callers `make` and `viaInner`, whose callee is refused, are `UNKNOWN_EXTERNAL`. The readers `In.get` only read through the
// field; an inner class cannot declare a `gen` hook (no companion), so they are no parts: `viaInner` builds the inner object
// itself and reads it. Both outer classes have `gen` hooks for the differential run (docs/fixture-format.md 9.1).
class OwnKtInner(@JvmField val w: IntArray) {
    inner class In(@JvmField val k: Int) {
        fun get(): Int = w[k]
    }

    fun make(k: Int): In = In(k)

    fun viaInner(k: Int): Int = In(k).get()

    companion object {
        @JvmStatic
        fun gen(seed: Int): OwnKtInner = OwnKtInner(IntArray(4) { it + seed })
    }
}

class Pt(@JvmField val x: Int) {
    inner class In(@JvmField val k: Int) {
        fun get(): Int = x + k
    }

    fun make(k: Int): In = In(k)

    fun viaInner(k: Int): Int = In(k).get()

    companion object {
        @JvmStatic
        fun gen(seed: Int): Pt = Pt(seed * 3)
    }
}

object OwnKtInnerDriver {
    @JvmStatic
    fun run() {
        val o = OwnKtInner(intArrayOf(1, 2, 3))
        val i = o.In(1)
        o.w[1] = 9
        if (i.get() != 9) throw IllegalStateException("not shared")
    }
}
