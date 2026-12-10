// achates-fixture
// source: ownership-rule
// feature: OwnKtValNonNull
// compilers: kotlinc
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:field-nonnull
// method: <init>(I)V
// method: len()I
// method: first()I

package ownership

// A Kotlin `val w: IntArray` that the primary constructor assigns: every path of the constructor gives the field a fresh
// array before anything reads it (docs/ownership.md section 6, `field-nonnull`: "`val w: IntArray` assigned in the primary
// constructor is the accept"). The two instance methods read it. The size is masked so that no generated `n` asks for a huge array.
class OwnKtValNonNull(n: Int) {
    @JvmField val w: IntArray = IntArray((n and 7) + 1)

    fun len(): Int = w.size

    fun first(): Int = w[0]

    companion object {
        @JvmStatic
        fun gen(seed: Int): OwnKtValNonNull = OwnKtValNonNull(seed)
    }
}
