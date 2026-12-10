// achates-fixture
// source: pitfall
// feature: PitObjDefensiveCopy
// compilers: kotlinc
// milestone: M4
// covers: pitfall:defensive-copy
// method: make
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:defensive-copy, rule:fresh-allocations
// method: Copied#<init>([I)V
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:defensive-copy, rule:fresh-allocations
// method: Copied#snapshot
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:defensive-copy, rule:fresh-allocations
// method: Kept#<init>([I)V
// verdict: REJECT
// reason: ALIAS_STORE
// evidence: monitor
// witness: PitObjDefensiveCopyDriver#run
// covers: pitfall:defensive-copy, rule:params-borrowed
// method: Kept#expose
// verdict: REJECT
// reason: ALIAS_RETURN
// evidence: monitor
// witness: PitObjDefensiveCopyDriver#run
// covers: pitfall:defensive-copy, rule:params-borrowed

package pitfall

// Twin of the Java file: `Copied` allocates its own array in `init` and moves it into the property, and `snapshot` returns a fresh
// array; `Kept` stores the constructor's array parameter in a property (`ALIAS_STORE`) and returns the property (`ALIAS_RETURN`).
// The Kotlin entry checks of the parameters (`Intrinsics.checkNotNullParameter`) are `check.nonnull`, no-ops on a parameter.
fun make(src: IntArray): Copied = Copied(src)

class Copied(src: IntArray) {
    @JvmField var w: IntArray

    init {
        val c = IntArray(src.size)
        var i = 0
        while (i < src.size) {
            c[i] = src[i]
            i++
        }
        w = c
    }

    fun snapshot(): IntArray {
        val c = IntArray(w.size)
        var i = 0
        while (i < w.size) {
            c[i] = w[i]
            i++
        }
        return c
    }

    companion object {
        @JvmStatic
        fun gen(seed: Int): Copied {
            val a = IntArray(seed and 3)
            var i = 0
            while (i < a.size) {
                a[i] = seed + i
                i++
            }
            return Copied(a)
        }
    }
}

class Kept(src: IntArray) {
    @JvmField var w: IntArray = src

    fun expose(): IntArray = w
}

object PitObjDefensiveCopyDriver {
    @JvmStatic
    fun run() {
        val a = IntArray(3)
        val k = Kept(a)
        a[0] = 7
        if (k.w[0] != 7) throw IllegalStateException("not shared")
        val out = k.expose()
        out[1] = 5
        if (k.w[1] != 5) throw IllegalStateException("not shared")
    }
}
