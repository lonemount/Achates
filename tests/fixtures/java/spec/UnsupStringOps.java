// achates-fixture
// source: jvm-spec
// feature: UnsupStringOps
// compilers: javac, ecj
// milestone: M4
// verdict: REJECT
// evidence: none
// method: len
// reason: UNSUPPORTED_TYPE:Ljava/lang/String;, UNKNOWN_EXTERNAL:java.lang.String#length()I
// method: at
// reason: UNSUPPORTED_TYPE:Ljava/lang/String;, UNKNOWN_EXTERNAL:java.lang.String#charAt(I)C
// method: same
// reason: UNSUPPORTED_TYPE:Ljava/lang/String;, UNKNOWN_EXTERNAL:java.lang.String#equals(Ljava/lang/Object;)Z

package spec;

// `String.length()`, `charAt(int)` and `equals(Object)`. `String` is no object class, so the parameter is
// `UNSUPPORTED_TYPE:Ljava/lang/String;`, and each method of the class is a platform callee with no model, `UNKNOWN_EXTERNAL`
// with its id (docs/ir-spec.md section 7, 7.1). The three methods of the JDK are M5's library models; none is modeled in M4.
public final class UnsupStringOps {
    static int len(String s) { return s.length(); }
    static int at(String s, int i) { return s.charAt(i); }
    static boolean same(String a, String b) { return a.equals(b); }
}
