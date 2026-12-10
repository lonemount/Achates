// achates-fixture
// source: jvm-spec
// feature: UnsupStringConcat
// compilers: javac, ecj
// milestone: M2
// verdict: REJECT
// reason: INVOKEDYNAMIC, UNKNOWN_EXTERNAL
// evidence: none

package spec;

// String concatenation is an `invokedynamic` of `StringConcatFactory.makeConcatWithConstants` since Java 9 (`--release 21`): INVOKEDYNAMIC.
// The result is used by `length()`, an `invokevirtual` of `String`, translated from M4 (L34); a platform callee with no model (L34 step 3,
// 7.1): `UNKNOWN_EXTERNAL:java.lang.String#length()I`. (A result stored in a local and dropped is `astore` under javac, `pop` under ECJ.)
public final class UnsupStringConcat {
    static int concatInt(int x) {
        return ("n=" + x).length();
    }
    static int concatLong(long a, int b) {
        return (a + ":" + b).length();
    }
}
