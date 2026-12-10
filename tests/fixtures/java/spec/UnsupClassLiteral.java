// achates-fixture
// source: jvm-spec
// feature: UnsupClassLiteral
// compilers: javac, ecj
// milestone: M2
// verdict: REJECT
// reason: UNSUPPORTED_INSN:ldc, IDENTITY
// evidence: shared-vs-copied
// witness: UnsupClassLiteralDriver#run
package spec;

// A class literal is an `ldc` of a CONSTANT_Class (JVMS 6.5 `ldc`), which docs/ir-spec.md 7 refuses. It is the receiver of `hashCode()`, so it
// is not dead code (ECJ drops a literal only stored in an unused local). `Class` declares no `hashCode`: the call resolves (JVMS 5.4.3.3) to
// `Object.hashCode()I`, `IDENTITY` (L37, no `UNKNOWN_EXTERNAL`). The witness compares the identity hashes of an array passed twice and a copy.
public final class UnsupClassLiteral {
    static int classHash(int x) {
        return x + String.class.hashCode();
    }
    static long classHashLong(long x) {
        return x + Integer.class.hashCode();
    }
}

final class UnsupClassLiteralDriver {
    static int run(boolean shared) {
        int[] x = new int[] { 1, 2, 3 };
        int[] y = shared ? x : x.clone();
        int h = UnsupClassLiteral.classHash(0) + (int) UnsupClassLiteral.classHashLong(0L);
        return System.identityHashCode(x) == System.identityHashCode(y)
            && h == UnsupClassLiteral.classHash(0) + (int) UnsupClassLiteral.classHashLong(0L) ? 1 : 0;
    }
}
