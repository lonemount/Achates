package ownership

// Probes of the claims beside M6-F2's group-none headers, compiled and judged through the CLI in a scratch root by run.sh,
// check 5 (this file is no fixture of the suite: run.sh writes its header there). Each is pinned in expected/probes.txt.

// OwnKtCtorPropParam's comment, "the way to be accepted is a copy": the property built from a copy of the parameter.
class CopyCells(cells: IntArray) {
    val cells: IntArray = cells.copyOf()
}

// OwnKtGetterArray, with the getter written to return a copy: the result is fresh (Arrays.copyOf, E2's row).
class CopyView(n: Int) {
    private val w: IntArray = IntArray((n and 7) + 1)
    val view: IntArray
        get() = w.copyOf()
}

// OwnKtVarProperty, with a setter that copies: setW is accepted, getW is still ALIAS_RETURN.
class CopySet {
    var w: IntArray = IntArray(4)
        set(v) {
            field = v.copyOf()
        }
}

// A `private set` with the default accessor: kotlinc writes no setter, and a method of the class that stores a fresh array is
// accepted; the getter is still ALIAS_RETURN.
class PrivSet {
    var w: IntArray = IntArray(4)
        private set

    fun reset(n: Int) {
        w = IntArray((n and 7) + 1)
    }
}

// `@JvmField` removes the getter, not the constructor's store: <init> is ALIAS_STORE, and a reader through the field is accepted.
class Exposed(@JvmField val cells: IntArray)

fun firstOf(e: Exposed): Int = e.cells[0]

// Two constructor properties stored on one line: two stores, one reason (ownership.md section 7: reasons are a set).
class TwoCells(val a: IntArray, val b: IntArray)

// A caller of the idiom's constructor: the callee is outside S* (ALIAS_STORE), so the caller is UNKNOWN_EXTERNAL for it.
fun makeTwo(n: Int): TwoCells = TwoCells(IntArray((n and 7) + 1), IntArray(2))

// OwnExnThrowNonFresh.kt with a predefined exception class as the parameter's type: still a class that is not an object class.
fun rethrowIse(e: IllegalStateException) {
    throw e
}

// ... with a nullable parameter and a test: no L29 call, the same type row.
fun rethrowOrZero(e: RuntimeException?, n: Int): Int {
    if (e != null) throw e
    return n
}

// The fresh throw that the rule accepts (`exceptions`), beside the two above.
fun throwFresh(n: Int): Int {
    if (n < 0) throw IllegalStateException()
    return n
}
