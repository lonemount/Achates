// achates-fixture
// source: ownership-rule
// feature: OwnJdkConstPackage
// compilers: kotlinc
// milestone: M6
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:statics, rule:callee-models, rule:call-sites
// method: score(I)I
// method: load([I)V
// method: scaled(I)[I
// method: wipe([II)V
// method: viaHelper(I)I
// method: window([II)I
// method: mix(I)I

package ownership

// Twin of the Java file, in one facade class: Kotlin has no static field outside a file's top level, an `object` or a companion (and
// those two have an instance, which L38.2 refuses), so the "class of tables" and the helper are private top-level values and functions
// of the same file. Every call links to a row of docs/ir-spec.md 7.2 and every read of a table is a frozen constant.
private val W: IntArray = intArrayOf(-3, 8, -13, 21)
private val M: Array<IntArray> = arrayOf(intArrayOf(1, 2), intArrayOf(3, 4))

fun score(x: Int): Int = Math.abs(W[x and 3]) + Integer.bitCount(x)

fun load(dst: IntArray) {
    System.arraycopy(W, 0, dst, 0, W.size)
}

fun scaled(k: Int): IntArray {
    val c = java.util.Arrays.copyOf(W, W.size)
    for (i in 0 until c.size) {
        c[i] = Math.max(-100, Math.min(c[i] * k, 100))
    }
    return c
}

fun wipe(a: IntArray, v: Int) {
    java.util.Arrays.fill(a, Math.min(Math.abs(v), 50))
}

fun viaHelper(x: Int): Int = mix(x) + Integer.numberOfTrailingZeros(x)

fun window(a: IntArray, k: Int): Int {
    var s = 0
    for (i in 0 until a.size) {
        s += Math.min(a[i], k) * W[i and 3]
    }
    return s
}

fun mix(x: Int): Int = Math.max(M[x and 1][1], Math.abs(x) shr 1) xor W[(x shr 1) and 3]
