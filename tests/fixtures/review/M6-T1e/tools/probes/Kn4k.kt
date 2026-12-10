// Reviewer probe of review/M6-T1e, round 1 (no fixture marker): KN4 with the flags of 5.0 set as KN1 to KN3 have the lifter write them
// for this file's `T?` slots (tools/flags.txt): a nullable field read, tested, cleared, re-read; a conditional move; a nullable parameter,
// result and call argument. Verdicts derived in README.md and pinned in expected/verdicts.txt; `run.sh --deep` runs the accepted ones
// against the JVM.
package review

class Cell {
    @JvmField var v: IntArray? = null
}

fun staleAfterClear(c: Cell): Int {
    val x = c.v
    if (x != null) {
        c.v = null
        return x[0]
    }
    return -1
}

fun moveCond(c: Cell, k: Int): Int {
    val t: IntArray? = if (k > 0) IntArray(2) else null
    c.v = t
    if (t != null) {
        t[0] = 5
        return c.v!![0]
    }
    return if (c.v == null) 0 else 1
}

fun nullParam(a: IntArray?, b: IntArray): Int {
    val x = a
    if (x != null) {
        x[0] = 1
        return a!![0] + b[0]
    }
    return b.size
}

fun retMaybe(k: Int): IntArray? = if (k > 0) IntArray(k) else null

fun useRet(k: Int): Int {
    val r = retMaybe(k)
    return if (r == null) -1 else r.size
}

fun fill(a: IntArray?, k: Int) {
    if (a != null) a[0] = k
}

fun passMaybe(a: IntArray?, k: Int): Int {
    fill(a, k)
    return if (a == null) -1 else a[0]
}

fun loopField(c: Cell, n: Int): Int {
    var s = 0
    for (i in 0 until n) {
        val x = c.v
        if (x != null) {
            s += x[0]
        } else {
            val t = IntArray(1)
            t[0] = i + 1
            c.v = t
        }
    }
    return s
}

fun lazyLoop(n: Int): Int {
    var t: IntArray? = null
    for (i in 0 until n) {
        if (t == null) t = IntArray(1)
        t[0] = t[0] + i
    }
    return if (t == null) -1 else t[0]
}

fun clearInCallee(c: Cell) {
    c.v = null
}

fun staleByCall(c: Cell): Int {
    val x = c.v
    if (x != null) {
        clearInCallee(c)
        return x[0]
    }
    return -1
}

fun keepAcrossOther(c: Cell, d: IntArray): Int {
    val x = c.v
    if (x != null) {
        d[0] = 3
        val y = c.v
        return y!![0] + x[0]
    }
    return d[0]
}
