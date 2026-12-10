// achates-fixture
// source: jvm-spec
// feature: UnsupStringSwitch
// compilers: kotlinc
// milestone: M4
// verdict: REJECT
// reason: UNSUPPORTED_TYPE:Ljava/lang/String;, UNSUPPORTED_INSN:ldc, UNKNOWN_EXTERNAL
// evidence: none

package spec

// Twin of the Java file: a `when` on a `String` with constant labels. kotlinc switches on `s.hashCode()` and compares with
// `Intrinsics.areEqual`; the labels are `ldc` of a `String` outside the places that L29 and L35 take, and the callees of the
// platform have no model.
fun code(s: String): Int =
    when (s) {
        "a" -> 1
        "b" -> 2
        else -> 0
    }
