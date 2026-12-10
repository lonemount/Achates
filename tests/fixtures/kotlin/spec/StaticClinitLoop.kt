// achates-fixture
// source: jvm-spec
// feature: StaticClinitLoop
// compilers: kotlinc
// milestone: M5
// verdict: REJECT
// reason: CLINIT_SIDE_EFFECT
// evidence: none
// covers: rule:statics

package spec

// Twin of the Java file: the facade's `<clinit>` fills SQUARES with a loop (`IntArray(8) { it * it }`, whose initializer kotlinc
// inlines as a `for` over the indices), and the loop's branch goes back. docs/ir-spec.md L38.3 asks that every branch of an
// initializer go forward, so every read of a constant of the facade is `CLINIT_SIDE_EFFECT`, LITERAL's included.
private val SQUARES = IntArray(8) { it * it }
private val LITERAL = intArrayOf(1, 2, 3)

fun square(i: Int): Int = SQUARES[i]

fun literal(i: Int): Int = LITERAL[i]
