// achates-fixture
// source: ownership-rule
// feature: OwnKtValFields
// compilers: kotlinc
// milestone: M6
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:type-classes, rule:field-nonnull
// method: width
// method: Span#length()I
// method: Span#shifted(I)Lownership/Span;
// method: Span#getLo()I
// method: Counter#<init>(I)V
// method: Counter#bump(I)V
// method: Counter#first()I

package ownership

// Kotlin's own style: `val` properties only. `Span` is a final class whose properties are `val` scalars, so its fields are final
// scalars and it is a value class (docs/ownership.md section 3, rule 1). A property without `@JvmField` is a private field and a
// getter; inside the class kotlinc reads the field itself, and outside it calls the getter (`width`), a final method of a final
// class (`dispatch: exact`). `Counter` holds a `val` array that its constructor builds fresh: the field is assigned on the only
// path before any read (rule `field-nonnull`), and `bump` writes an element of it in place. The getter of that array is not a
// part here (`OwnKtGetterArray` is the file about it). The hooks `gen` are for the inputs (docs/fixture-format.md 9.1).
fun width(s: Span): Int = s.hi - s.lo

class Span(val lo: Int, val hi: Int) {
    fun length(): Int = hi - lo

    fun shifted(d: Int): Span = Span(lo + d, hi + d)

    companion object {
        @JvmStatic
        fun gen(seed: Int): Span = Span(seed - 4, seed * 3)
    }
}

class Counter(n: Int) {
    val w: IntArray = IntArray((n and 7) + 1)

    fun bump(i: Int) {
        w[0] = w[0] + i
    }

    fun first(): Int = w[0]

    companion object {
        @JvmStatic
        fun gen(seed: Int): Counter = Counter(seed)
    }
}
