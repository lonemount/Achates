package ownership

// Probes of the claims beside M6-F4's headers, compiled and judged through the CLI in a scratch root by run.sh, check 5 (this file
// is no fixture of the suite: run.sh writes its header there). Each is pinned in expected/probes.txt.

// OwnKtDelegation's comment: with a second implementer of the interface the forwarding call has two selections (L34 step 2),
// UNRESOLVED_DISPATCH in View2.at, and its caller is refused for the callee.
interface Src2 {
    fun at(i: Int): Int
}

class A2(@JvmField val w: IntArray) : Src2 {
    override fun at(i: Int): Int = w[i]
}

class View2(s: Src2) : Src2 by s

fun readView2(v: View2, i: Int): Int = v.at(i)

// OwnKtStdlibCall's comment: `a.copyOf()` is inlined to Arrays.copyOf, an admitted row of 7.2: accepted.
fun copied(a: IntArray): IntArray = a.copyOf()

// OwnKtTopLevelVar's "one keyword apart": with a non-zero initializer the private var is stored by <clinit>, a putstatic of a field
// that is not final, outside L38.3's grammar, so every read of the val in the same facade is CLINIT_SIDE_EFFECT.
private val lim = 100

private var tot = 5

fun capped2(n: Int): Int = if (n > lim) lim else n

fun peek2(): Int = tot

// OwnKtRequire: `check(c)` is the accept, but `check(c) { m }` builds its message with toString like `require`.
fun checkMsg(n: Int): Int {
    check(n > 0) { "negative" }
    return n
}

// OwnKtInitOrder: the same order written with property initializers: `size()` takes `this` before `w` is assigned (rule 2).
class Early2 {
    @JvmField val n: Int = size()
    @JvmField val w: IntArray = IntArray(4)

    fun size(): Int = 4
}
