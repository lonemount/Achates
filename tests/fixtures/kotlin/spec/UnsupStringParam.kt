// achates-fixture
// source: jvm-spec
// feature: UnsupStringParam
// compilers: kotlinc
// milestone: M4
// verdict: REJECT
// reason: UNSUPPORTED_TYPE:Ljava/lang/String;
// evidence: none

package spec

// Twin of the Java file: a `String` as a parameter or a result, with no call on it. kotlinc starts a function with a `String`
// parameter by `Intrinsics.checkNotNullParameter`, which is `check.nonnull` for the lifter (docs/ir-spec.md L29) and adds no reason.
fun same(s: String): String = s

fun ignore(s: String, x: Int): Int = x

fun none(x: Int): String? = null
