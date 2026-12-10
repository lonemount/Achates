// achates-fixture
// source: ownership-rule
// feature: OwnDispatchPrivate
// compilers: kotlinc
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:dispatch
// method: run
// method: Cell#twice(I)I
// method: Cell#step(I)I

package ownership

// Twin of the Java file: a call of a private method is `exact` whatever the receiver's class (docs/ir-spec.md L34, step 2).
// `Cell` is final (Kotlin's default), so it is a type of the model, and the private method is judged on its own as well.
fun run(c: Cell, x: Int): Int = c.twice(x)

class Cell {
    @JvmField var base: Int = 0

    fun twice(x: Int): Int = step(x) + step(x + base)

    private fun step(y: Int): Int = y * 2
}
