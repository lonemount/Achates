// achates-fixture
// source: jvm-spec
// feature: StaticClinitThrows
// compilers: kotlinc
// milestone: M5
// verdict: REJECT
// reason: CLINIT_SIDE_EFFECT
// evidence: none
// covers: rule:statics

package spec

// Twin of the Java file, for the index error: the facade's `<clinit>` reads index 2 of an array of two (`iaload`), which is in the
// closed form of docs/ir-spec.md L38.3 (straight-line code, `getstatic` of its own fields), and throws when extraction runs it.
// Any failure to initialize D is `CLINIT_SIDE_EFFECT` (L38.4), so the reads of T are refused though T itself is fine. The division
// by zero has no twin: a facade is one class, and Java's second class is the second case.
private val T: IntArray = IntArray(2)
private val V: Int = T[2]

fun at(i: Int): Int = T[i]

fun v(): Int = V
