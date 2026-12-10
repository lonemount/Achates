// achates-fixture
// source: jvm-spec
// feature: StaticTableScalar
// compilers: javac, ecj
// milestone: M5
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:statics, pitfall:signed-bytes

package spec;

// A `static final` field of each scalar type, none of them a constant variable: each is a blank final assigned in a static
// block, so javac and ECJ keep the `getstatic` at every read instead of inlining the value. The initializer is `iconst`/`bipush`/
// `sipush`/`ldc`/`ldc2_w` and `putstatic` (docs/ir-spec.md L38.3). The record of a scalar holds its value at the descriptor's
// width (2.7): `B` -100, `S` -30000, `C` 65000 (a `char` above 32767, so a sign extension would show), `Z` 1, `I`, `J`. The
// methods return the field as it is, and `mixed` adds them so that the widths meet.
public final class StaticTableScalar {
    static final boolean Z;
    static final byte B;
    static final short S;
    static final char C;
    static final int I;
    static final long J;

    static {
        Z = true;
        B = -100;
        S = -30000;
        C = 65000;
        I = 123456789;
        J = -(1L << 40) - 3;
    }

    static boolean z() {
        return Z;
    }

    static byte b() {
        return B;
    }

    static short s() {
        return S;
    }

    static char c() {
        return C;
    }

    static int i() {
        return I;
    }

    static long j() {
        return J;
    }

    static long mixed() {
        return B + S + C + I + J + (Z ? 1 : 0);
    }

    static int widened() {
        return B * 1000 + S;
    }
}
