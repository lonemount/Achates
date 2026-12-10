// achates-fixture
// source: ownership-rule
// feature: OwnKtSafeCallField
// compilers: kotlinc
// milestone: M6
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:nonnull-params
// method: lenParam
// method: lenField

package ownership

class Holder {
    @JvmField var w: IntArray? = null

    companion object {
        @JvmStatic
        fun gen(seed: Int): Holder {
            val h = Holder()
            h.w = IntArray((seed and 3) + 1)
            return h
        }
    }
}

fun lenParam(a: IntArray?): Int = a?.size ?: 0

fun lenField(h: Holder): Int = h.w?.size ?: 0
