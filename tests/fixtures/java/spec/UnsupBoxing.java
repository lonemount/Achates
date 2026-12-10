// achates-fixture
// source: jvm-spec
// feature: UnsupBoxing
// compilers: javac, ecj
// milestone: M4
// verdict: REJECT
// evidence: none
// method: box
// reason: UNSUPPORTED_TYPE:Ljava/lang/Integer;, UNKNOWN_EXTERNAL:java.lang.Integer#valueOf(I)Ljava/lang/Integer;
// method: unbox
// reason: UNSUPPORTED_TYPE:Ljava/lang/Integer;, UNKNOWN_EXTERNAL:java.lang.Integer#intValue()I

package spec;

// Boxing and unboxing of an `int`: javac and ECJ write `Integer.valueOf(I)` for the first and `Integer.intValue()` for the second.
// `Integer` is no object class, so the result of `box` and the parameter of `unbox` are `UNSUPPORTED_TYPE:Ljava/lang/Integer;`
// (docs/ir-spec.md section 7), and each call is a platform callee with no model, `UNKNOWN_EXTERNAL` with its id (7.1).
public final class UnsupBoxing {
    static Integer box(int x) { return x; }
    static int unbox(Integer v) { return v; }
}
