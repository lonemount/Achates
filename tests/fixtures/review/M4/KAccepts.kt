// achates-fixture
// source: promoted:review-M4-R2
// feature: KAccepts
// compilers: kotlinc
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// method: tick(Lreview/KACtr;)I
// method: tickTwice(Lreview/KACtr;)I
// method: sumInto(Lreview/KACtr;Lreview/KACtr;)I
// method: frameK(Lreview/KAFrame;)I
// method: copyInto(Lreview/KAHold;Lreview/KAPt;)V
// method: shifted(Lreview/KAPt;)I
// method: components(Lreview/KAPt;)I
// method: withHolder(Lreview/KAHold;Lreview/KAPt;)I
// method: safeCall(Lreview/KABox;)I
// method: bang(Lreview/KABox;)I
// method: alsoFresh([I)Lreview/KABox;
// method: defaultArg(Lreview/KABox;)I
// method: fillLoop(Lreview/KABox;I)I
// bound: n in 0..6
// method: KACtr#<init>()V
// method: KACtr#next()I
// method: KAPt#<init>(ILreview/KAHold;J)V
// method: KAFrame#<init>()V
package review

// Reviewer fixtures (M4-R2, kotlinc): the accepts. An `open class` that nothing extends is a leaf class: a call of its `open`
// method is `cha`, of a non-open method `exact`, and every method that names it lists `closed_world` (pinned by the set's
// manifest pins, which no header field can carry); a property of the leaf class in a final class (`frameK` names it through the
// field type); a data class is a value class (`copy`, `componentN`, a secondary constructor that stores `this` after the
// fields); `?.`, `?:` on a scalar and `!!` on a parameter (dead arms of a non-null parameter); `also` on a fresh object with a
// scalar write; a default argument's forwarder is not judged (its `Object` parameter), the function itself is; and a loop over
// a `@JvmField` array.
open class KACtr {
    @JvmField var n = 0
    @JvmField var w = IntArray(2)
    open fun next(): Int { n += 1; return n }
    fun twice(): Int = next() + next()
    open fun addFrom(o: KACtr): Int { n = o.n + 1; return n }
}

class KAFrame { @JvmField var c = KACtr(); @JvmField var k = 0 }
data class KAPt(val x: Int, val y: Int) {
    constructor() : this(0, 0)
    companion object { @JvmStatic fun gen(seed: Int): KAPt = KAPt(seed, seed * 3) }
    constructor(x: Int, h: KAHold, z: Long) : this(x, x + 1) { h.p = this }
    fun shiftX(d: Int): KAPt = KAPt(x + d, y)
}
class KAHold { @JvmField var p = KAPt(0, 0); @JvmField var n = 0
    companion object { @JvmStatic fun gen(seed: Int): KAHold { val h = KAHold(); h.p = KAPt(seed + 2, seed); h.n = seed; return h } } }
class KABox { @JvmField var w = IntArray(2); @JvmField var x = 0 }

fun tick(c: KACtr): Int = c.next()
fun tickTwice(c: KACtr): Int = c.twice()
fun sumInto(a: KACtr, b: KACtr): Int = a.addFrom(b)
fun frameK(f: KAFrame): Int = f.k
fun copyInto(h: KAHold, p: KAPt) { h.p = p; h.n = p.x }
fun shifted(p: KAPt): Int = p.shiftX(1).x
fun components(p: KAPt): Int { val (a, b) = p; return a + b }
fun withHolder(h: KAHold, p: KAPt): Int { val q = KAPt(p.x, h, 0L); return h.p.y + q.x }
fun safeCall(b: KABox?): Int = b?.x ?: 0
fun bang(b: KABox?): Int = b!!.x
fun alsoFresh(a: IntArray): KABox = KABox().also { it.x = a.size }
fun defaultArg(b: KABox = KABox()): Int = b.x
fun fillLoop(b: KABox, n: Int): Int { var s = 0; for (i in 0 until n) { b.w[i and 1] = i; s += b.w[0] }; return s }
