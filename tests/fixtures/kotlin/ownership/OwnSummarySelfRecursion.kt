// achates-fixture
// source: ownership-rule
// feature: OwnSummarySelfRecursion
// compilers: kotlinc
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:summaries
// method: OwnSummarySelfRecursionKt#fillRec
// bound: i in -3..40
// method: fillThis
// bound: i in -3..40

package ownership

// Twin of the Java file: a self-recursive writer. The call passes one array (`a`, or `this.w` through the receiver), so no two
// arguments overlap; `fillThis` is the instance form, whose call is exact because the class is final.
class OwnSummarySelfRecursion {
    @JvmField var w: IntArray = IntArray(4)

    fun fillThis(i: Int) {
        if (i >= this.w.size) {
            return
        }
        this.w[i] = i
        this.fillThis(i + 1)
    }
}

fun fillRec(a: IntArray, i: Int) {
    if (i >= a.size) {
        return
    }
    a[i] = i
    fillRec(a, i + 1)
}
