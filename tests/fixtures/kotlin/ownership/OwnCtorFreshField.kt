// achates-fixture
// source: ownership-rule
// feature: OwnCtorFreshField
// compilers: kotlinc
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:fresh-allocations, rule:field-nonnull
// method: <init>(I)V
// bound: n in -3..40
// method: <init>(II)V
// bound: n in -3..40
// method: <init>(IZ)V
// method: <init>(Lownership/Box;)V

package ownership

// Twin of the Java file: constructors that allocate their own array. Secondary constructors with no primary one, so each assigns
// `w` before it returns; `(IZ)V` delegates with `this(x, 1)`; the last copies a parameter's array into a fresh one.
class OwnCtorFreshField {
    @JvmField var x: Int = 0
    @JvmField var w: IntArray

    constructor(n: Int) {
        this.w = IntArray(n)
    }

    constructor(x: Int, n: Int) {
        this.x = x
        this.w = IntArray(n)
    }

    constructor(x: Int, f: Boolean) : this(x, 1)

    constructor(b: Box) {
        this.x = b.x
        this.w = IntArray(b.w.size)
        var i = 0
        while (i < b.w.size) {
            this.w[i] = b.w[i]
            i++
        }
    }
}

class Box {
    @JvmField var x: Int = 0
    @JvmField var w: IntArray = IntArray(4)
}
