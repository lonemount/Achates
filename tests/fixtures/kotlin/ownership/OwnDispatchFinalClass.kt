// achates-fixture
// source: ownership-rule
// feature: OwnDispatchFinalClass
// compilers: kotlinc
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:dispatch
// method: run
// method: Counter#bump(I)I

package ownership

// Twin of the Java file: a call on an object of a final class. A Kotlin class is final unless it says `open`, so `invokevirtual
// Counter.bump` runs `bump` on every execution and the call is `exact` (docs/ir-spec.md L34, step 2).
fun run(c: Counter, d: Int): Int = c.bump(d) + c.bump(d)

class Counter {
    @JvmField var n: Int = 0

    fun bump(d: Int): Int {
        n += d
        return n
    }
}
