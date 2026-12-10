// achates-fixture
// source: jvm-spec
// feature: UnsupStringConcat
// compilers: kotlinc
// milestone: M2
// verdict: REJECT
// reason: INVOKEDYNAMIC, UNKNOWN_EXTERNAL
// evidence: none

package spec

// Twin of the Java file: a `+` on a `String` (or a string template) is an `invokedynamic` of `makeConcatWithConstants` (`-jvm-target 21`). The result is used by `length`, an `invokevirtual`
// of `String`, a platform class: from M4 it is translated (L34) and its callee has no model (L34 step 3, 7.1), `UNKNOWN_EXTERNAL:java.lang.String#length()I`, beside the `INVOKEDYNAMIC`.
fun concatInt(x: Int): Int = ("n=" + x).length
fun concatLong(a: Long, b: Int): Int = ("" + a + ":" + b).length
