// achates-fixture
// source: jvm-spec
// feature: UnsupStringOps
// compilers: kotlinc
// milestone: M4
// verdict: REJECT
// evidence: none
// method: len
// reason: UNSUPPORTED_TYPE:Ljava/lang/String;, UNKNOWN_EXTERNAL:java.lang.String#length()I
// method: at
// reason: UNSUPPORTED_TYPE:Ljava/lang/String;, UNKNOWN_EXTERNAL:java.lang.String#charAt(I)C
// method: same
// reason: UNSUPPORTED_TYPE:Ljava/lang/String;, UNKNOWN_EXTERNAL:java.lang.String#equals(Ljava/lang/Object;)Z

package spec

// Twin of the Java file: `s.length`, `s[i]` and `a.equals(b)` on `String` are calls of `java.lang.String.length()`, `charAt(I)` and
// `equals(Object)`, platform callees with no model. (`a == b` would be a call of `Intrinsics.areEqual`.)
fun len(s: String): Int = s.length

fun at(s: String, i: Int): Int = s[i].code

fun same(a: String, b: String): Boolean = a.equals(b)
