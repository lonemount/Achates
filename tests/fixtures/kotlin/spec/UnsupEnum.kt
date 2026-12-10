// achates-fixture
// source: jvm-spec
// feature: UnsupEnum
// compilers: kotlinc
// milestone: M5
// verdict: REJECT
// reason: UNSUPPORTED_TYPE
// evidence: none

package spec

// Twin of the Java file: an `enum class` constant is a `public static final` field whose type is the enum class itself, not a type
// of docs/ir-spec.md 2.7, so the read is `UNSUPPORTED_TYPE:<the field's descriptor>` (L38.2) and the result type of each function
// is the same code with the same descriptor.
enum class Dir {
    UP, DOWN
}

fun first(): Dir = Dir.UP

fun second(): Dir = Dir.DOWN
