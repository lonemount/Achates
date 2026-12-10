// achates-fixture
// source: ownership-rule
// feature: OwnKtGetterArray
// compilers: kotlinc
// milestone: M6
// verdict: REJECT
// reason: ALIAS_RETURN
// evidence: monitor
// witness: OwnKtGetterArrayDriver#run
// covers: rule:params-borrowed
// method: getCells()[I

package ownership

// The getter that kotlinc writes for `val cells: IntArray` returns the field itself. `return this.cells` is a part of `this`
// returned from a method, so the caller and the object hold one array: `ALIAS_RETURN` (docs/ownership.md section 6,
// `params-borrowed`: "`return this.w` a part of `this`"). The constructor builds the array fresh and is accepted, and a `val` is
// never reassigned, but the property's getter is part of the class all the same.
class OwnKtGetterArray(n: Int) {
    val cells: IntArray = IntArray((n and 7) + 1)
}

object OwnKtGetterArrayDriver {
    @JvmStatic
    fun run() {
        val b = OwnKtGetterArray(3)
        val c = b.cells
        c[0] = 9
        if (b.cells[0] != 9) throw IllegalStateException("not shared")
    }
}
