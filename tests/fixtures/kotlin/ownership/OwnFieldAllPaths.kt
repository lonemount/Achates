// achates-fixture
// source: ownership-rule
// feature: OwnFieldAllPaths
// compilers: kotlinc
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:field-nonnull
// method: Buf#<init>(IZ)V
// method: Buf#<init>(I)V
// method: Hold#<init>(II)V
// method: make
// method: total

package ownership

// Twin of the Java file: every constructor path gives every field of an array or class type a non-null value before any read.
// `Buf` has two secondary constructors (no primary one): the first assigns `w` in both arms of an `if`, the second is `this(...)`.
// `Hold` assigns its array and its value-class object in property initializers, which are part of the constructor. `@JvmField`
// makes each field a plain public field. The sizes are masked so that no generated `n` asks for a huge array.
fun make(n: Int, big: Boolean): Buf = Buf(n, big)

fun total(h: Hold): Int = h.w.size + h.p.x + h.p.y + h.n

class Pt(@JvmField val x: Int, @JvmField val y: Int)

class Buf {
    @JvmField val w: IntArray
    @JvmField var n: Int

    constructor(n: Int, big: Boolean) {
        if (big) {
            w = IntArray((n and 7) + 1)
        } else {
            w = IntArray(2)
        }
        this.n = n
    }

    constructor(n: Int) : this(n, n > 0)

    companion object {
        @JvmStatic
        fun gen(seed: Int): Buf = Buf(seed, seed % 2 == 0)
    }
}

class Hold(a: Int, b: Int) {
    @JvmField val w: IntArray = IntArray((a and 3) + 1)
    @JvmField val p: Pt = Pt(a, b)
    @JvmField var n: Int = a + b

    companion object {
        @JvmStatic
        fun gen(seed: Int): Hold = Hold(seed, seed * 2)
    }
}
