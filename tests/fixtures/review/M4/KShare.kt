// achates-fixture
// source: promoted:review-M4-R2
// feature: KShare
// compilers: kotlinc
// milestone: M4
// verdict: REJECT
// evidence: monitor
// witness: KShareDriver#run
// covers: rule:params-borrowed, rule:fresh-allocations, rule:call-sites
// method: shareField(Lreview/KSBox;Lreview/KSBox;)V
// reason: ALIAS_STORE
// method: alsoStore(Lreview/KSBox;[I)Lreview/KSBox;
// reason: ALIAS_STORE, ALIAS_RETURN
// method: KSBox#setW2([I)V
// reason: ALIAS_STORE
// method: KSCell#<init>(Lreview/KSBox;)V
// reason: ALIAS_STORE
// method: KSCtr#setW([I)V
// reason: ALIAS_STORE
// method: KSBox#getV()[I
// reason: ALIAS_RETURN
// method: KSCtr#getW()[I
// reason: ALIAS_RETURN
// method: KSCell#getB()Lreview/KSBox;
// reason: ALIAS_RETURN
// method: applyBuilder(Lreview/KSBox;)Lreview/KSBox;
// reason: ALIAS_RETURN
// method: selfFill(Lreview/KSBox;)V
// reason: ALIAS_ARGS
// method: tickSame(Lreview/KSCtr;)I
// reason: ALIAS_ARGS
package review

// Reviewer fixtures (M4-R2, kotlinc): the shapes that kotlinc writes for sharing. A `@JvmField` property stored from another
// object's property (a direct `putfield` of a `getfield`), `also { it.w = a }` (inlined: a store of one parameter into the field of
// another, which is then returned: ALIAS_STORE and ALIAS_RETURN), a setter written by hand with direct field access, the primary constructor of
// `class KSCell(val b: KSBox)` (`this.b = b`), a property setter of an `open` leaf class; the getters kotlinc writes for `var w:
// IntArray` and `val b: KSBox` (ALIAS_RETURN), `apply { x = 1 }` inlined into a function that returns its receiver, a parameter; a receiver passed with its own array to a
// method that writes the array, and a leaf class's method that writes through its parameter, called with the receiver
// (ALIAS_ARGS). The witness shows each to the monitor (checks 1, 3 and 5 of PLAN section 9.2).
class KSBox {
    @JvmField var x = 0
    @JvmField var w = IntArray(2)
    var v = IntArray(2)
    fun setW2(a: IntArray) { w = a }
    fun fill(a: IntArray) { x = 1; a[0] = 2 }
}

class KSCell(val b: KSBox)

open class KSCtr {
    @JvmField var n = 0
    var w = IntArray(2)
    open fun addFrom(o: KSCtr): Int { o.n = n + 1; return n }
}

fun shareField(a: KSBox, b: KSBox) { a.w = b.w }
fun alsoStore(b: KSBox, a: IntArray): KSBox = b.also { it.w = a }
fun applyBuilder(b: KSBox): KSBox = b.apply { x = 1 }
fun selfFill(b: KSBox) { b.fill(b.w) }
fun tickSame(c: KSCtr): Int = c.addFrom(c)

object KShareDriver {
    @JvmStatic fun run() {
        val a = KSBox(); val b = KSBox()
        shareField(a, b); b.w[0] = 7
        check(a.w[0] == 7) { "shareField" }
        val c = KSBox(); val arr = IntArray(2)
        val r1 = alsoStore(c, arr); arr[1] = 7
        check(r1.w[1] == 7 && c.w[1] == 7) { "alsoStore" }
        val d = KSBox(); val arr2 = IntArray(2)
        d.setW2(arr2); arr2[0] = 7
        check(d.w[0] == 7) { "setW2" }
        val e = KSBox(); val cell = KSCell(e); e.x = 7
        check(cell.b.x == 7) { "KSCell" }
        val f = KSCtr(); val arr3 = IntArray(2)
        f.w = arr3; arr3[0] = 7
        check(f.w[0] == 7) { "KSCtr.setW" }
        val g = KSBox(); val r2 = g.v; r2[0] = 7
        check(g.v[0] == 7) { "KSBox.getW" }
        val h = KSCtr(); val r3 = h.w; r3[0] = 7
        check(h.w[0] == 7) { "KSCtr.getW" }
        val r4 = cell.b; r4.x = 9
        check(e.x == 9) { "KSCell.getB" }
        val k = KSBox(); val r5 = applyBuilder(k); r5.x = 7
        check(k.x == 7) { "applyBuilder" }
        selfFill(KSBox())
        tickSame(KSCtr())
    }
}
