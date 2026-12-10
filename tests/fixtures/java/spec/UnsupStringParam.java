// achates-fixture
// source: jvm-spec
// feature: UnsupStringParam
// compilers: javac, ecj
// milestone: M4
// verdict: REJECT
// reason: UNSUPPORTED_TYPE:Ljava/lang/String;
// evidence: none

package spec;

// A `String` as a parameter or a result, with no call on it: `String` is no object class, so the method is refused for its
// type alone (docs/ir-spec.md section 7, the second row; the descriptor is `Ljava/lang/String;`). `same` returns its parameter,
// `ignore` takes one beside an `int` and never reads it, `none` only returns `null` as a `String`.
public final class UnsupStringParam {
    static String same(String s) { return s; }
    static int ignore(String s, int x) { return x; }
    static String none(int x) { return null; }
}
