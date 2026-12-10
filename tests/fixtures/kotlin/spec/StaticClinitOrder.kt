// achates-fixture
// source: jvm-spec
// feature: StaticClinitOrder
// compilers: kotlinc
// milestone: M5
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:statics

package spec

// Twin of the Java file: two top-level properties, the second computed from the first in the facade's `<clinit>`, in the order of
// the declarations. BASE is read out of a one-element array so that it is not a compile-time constant (kotlinc inlines those), and
// TABLE reads it by `getstatic` after BASE is written: the closed form of docs/ir-spec.md L38.3 allows both. Extraction reads
// BASE = 10 and TABLE = {10, 11, 20}.
private val BASE: Int = intArrayOf(10)[0]
private val TABLE: IntArray = intArrayOf(BASE, BASE + 1, BASE * 2)

fun base(): Int = BASE

fun at(i: Int): Int = TABLE[i]

fun sumPlusBase(): Int = TABLE[0] + TABLE[1] + TABLE[2] + BASE
