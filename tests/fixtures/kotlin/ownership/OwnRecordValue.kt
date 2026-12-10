// achates-fixture
// source: ownership-rule
// feature: OwnRecordValue
// compilers: kotlinc
// milestone: M6
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:records, rule:type-classes
// method: make
// method: shift
// method: sum
// method: Pnt#<init>(II)V
// method: Pnt#x()I
// method: Pnt#y()I

package ownership

// Twin of the Java file, with a Kotlin `@JvmRecord data class`: the class file is a record (its `super` is `java.lang.Record`),
// so it is a value class on the same terms (docs/ownership.md section 3, rule 1), its constructor calls `Record.<init>` (L33)
// and its accessors `x()` and `y()` are plain `getfield` methods. Nothing here calls the generated `equals`, `hashCode` or
// `toString`. A `@JvmRecord` class needs `-jvm-target 16` or later; the fixture flags give 21.
fun make(a: Int, b: Int): Pnt = Pnt(a, b)

fun shift(p: Pnt, d: Int): Pnt = Pnt(p.x + d, p.y)

fun sum(p: Pnt): Int = p.x + p.y

@JvmRecord
data class Pnt(val x: Int, val y: Int) {
    companion object {
        @JvmStatic
        fun gen(seed: Int): Pnt = Pnt(seed + 2, seed * 7)
    }
}
