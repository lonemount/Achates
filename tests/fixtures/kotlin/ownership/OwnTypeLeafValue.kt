// achates-fixture
// source: ownership-rule
// feature: OwnTypeLeafValue
// compilers: kotlinc
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:type-classes
// method: next
// method: same
// method: mix
// method: put
// method: Tag#<init>(IJ)V
// method: Tag#weight()J
// method: Tag#shifted(I)Lownership/Tag;

package ownership

// Twin of the Java file: an `open class` whose properties are all `val` with `@JvmField` has `final` scalar fields and nothing
// extends it, so it is a leaf class and a value class (docs/ownership.md section 3, rule 1). It is a parameter, a result (built, and
// handed back as it came), the `this` of its instance methods and the object of its constructor. `put` stores one value into two
// holders; `Slot` is final.
fun next(t: Tag): Tag = Tag(t.kind + 1, t.id * 2L)

fun same(t: Tag): Tag = t

fun mix(a: Tag, b: Tag): Long = a.kind * b.id + b.kind - a.id

fun put(w: Slot, v: Slot, p: Tag) {
    w.tag = p
    v.tag = p
}

open class Tag(@JvmField val kind: Int, @JvmField val id: Long) {
    fun weight(): Long = kind + id

    fun shifted(d: Int): Tag = Tag(kind + d, id)

    companion object {
        @JvmStatic
        fun gen(seed: Int): Tag = Tag(seed - 3, seed * 5L)
    }
}

class Slot(@JvmField var tag: Tag, @JvmField var n: Int) {
    companion object {
        @JvmStatic
        fun gen(seed: Int): Slot = Slot(Tag.gen(seed), seed)
    }
}
