// Reviewer probe for M12-T7l (no fixture marker: a helper program, judged by tools/Fam7l.java).
// What the heap-shape monitor says must not depend on how a class is classified (by its name since M12-T7l, by the loaded
// class before): a mutable class (checker-owned) and an immutable one (a value), each written, returned as it came, and copied.
// Mon7lOuter holds an Inner7l (a name that shares no prefix with the file class) that no method body names: the harness builds
// both inside the call, as it builds any input object.
@file:JvmName("Mon7l")

package mon7l

class Mon7lCell(@JvmField var n: Int) { companion object { @JvmStatic fun gen(seed: Int): Mon7lCell = Mon7lCell(seed) } }
data class Mon7lVal(val x: Int) { companion object { @JvmStatic fun gen(seed: Int): Mon7lVal = Mon7lVal(seed) } }

fun poke(c: Mon7lCell): Int { c.n = c.n + 1; return c.n }
fun same(c: Mon7lCell): Mon7lCell = c
fun fresh(c: Mon7lCell): Mon7lCell = Mon7lCell(c.n + 1)
fun keep(v: Mon7lVal): Mon7lVal = v
fun twin(a: Mon7lCell, b: Mon7lCell): Int = a.n + b.n

class Inner7l(@JvmField var k: Int) { companion object { @JvmStatic fun gen(seed: Int): Inner7l = Inner7l(seed) } }
class Mon7lOuter(@JvmField var inner: Inner7l) { companion object { @JvmStatic fun gen(seed: Int): Mon7lOuter = Mon7lOuter(Inner7l(seed)) } }
fun count(o: Mon7lOuter): Int = 1
