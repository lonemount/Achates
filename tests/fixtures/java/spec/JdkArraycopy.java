// achates-fixture
// source: jvm-spec
// feature: JdkArraycopy
// compilers: javac, ecj
// milestone: M5
// verdict: ACCEPT
// evidence: diff+monitor

package spec;

// `System.arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V` on two distinct arrays of the same primitive type (docs/ir-spec.md
// 7.2 E2: both operands have one of the six types `[I`, `[J`, `[B`, `[S`, `[C`, `[Z`; docs/naming.md `Jdk.System.arraycopy` and the
// six conformance operations). `copyI` ... `copyZ` take every position and the length from the caller, so the harness's edge values
// reach the successes (positions and length 0 or 1) and the failures (negative, `MAX`, `MIN`: JVMS has no say, the pinned JDK
// throws `ArrayIndexOutOfBoundsException`, docs/naming.md "Behaviour on the pinned JDK"). The other methods fix the range:
// `copyHead` (one element, so an empty array throws), `copyAll` (the shorter length, through `Math.min`), `copyZeroAtEnd` (length 0
// at the position equal to each array's length is valid: a position may equal the length), `copyTail`, `copyFresh` (the
// destination is a new array of the caller's own) and `copyThenRead`, which reads what the copy wrote.
public final class JdkArraycopy {
    static void copyI(int[] src, int sp, int[] dst, int dp, int n) { System.arraycopy(src, sp, dst, dp, n); }
    static void copyJ(long[] src, int sp, long[] dst, int dp, int n) { System.arraycopy(src, sp, dst, dp, n); }
    static void copyB(byte[] src, int sp, byte[] dst, int dp, int n) { System.arraycopy(src, sp, dst, dp, n); }
    static void copyS(short[] src, int sp, short[] dst, int dp, int n) { System.arraycopy(src, sp, dst, dp, n); }
    static void copyC(char[] src, int sp, char[] dst, int dp, int n) { System.arraycopy(src, sp, dst, dp, n); }
    static void copyZ(boolean[] src, int sp, boolean[] dst, int dp, int n) { System.arraycopy(src, sp, dst, dp, n); }
    static void copyHead(int[] src, int[] dst) { System.arraycopy(src, 0, dst, 0, 1); }
    static int copyAll(int[] src, int[] dst) {
        int n = Math.min(src.length, dst.length);
        System.arraycopy(src, 0, dst, 0, n);
        return n;
    }
    static void copyZeroAtEnd(int[] src, int[] dst) { System.arraycopy(src, src.length, dst, dst.length, 0); }
    static void copyTail(long[] src, long[] dst) { System.arraycopy(src, src.length - 1, dst, dst.length - 1, 1); }
    static int[] copyFresh(int[] src) {
        int[] t = new int[src.length];
        System.arraycopy(src, 0, t, 0, src.length);
        return t;
    }
    static int copyThenRead(byte[] src, byte[] dst, int n) {
        System.arraycopy(src, 0, dst, 0, n);
        return dst[0] + dst.length;
    }
}
