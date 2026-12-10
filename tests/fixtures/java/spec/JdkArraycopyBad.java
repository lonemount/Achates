// achates-fixture
// source: jvm-spec
// feature: JdkArraycopyBad
// compilers: javac, ecj
// milestone: M5
// verdict: ACCEPT
// evidence: diff+monitor

package spec;

// `System.arraycopy` calls that fail. The model is total (docs/ir-spec.md 7.2): a bad range is the exception
// `ArrayIndexOutOfBoundsException` of the pinned JDK (docs/naming.md "Behaviour on the pinned JDK"; the API text says
// `IndexOutOfBoundsException`, the pinned class is its subclass and the one compared), a null array is `NullPointerException`
// and is tested before any range, and every failure happens before the first write. Each method below throws on every input
// except where it says otherwise. Negative source position, negative destination position, negative length, a position past
// the end, a range past the end of either array, positions and lengths whose 32-bit sum overflows (`Integer.MAX_VALUE + 2`
// is negative as an `int`, and must still be an error), `Integer.MIN_VALUE` as a position, and the zero-length copies, which
// still validate both positions (`zeroLenBadSrc` throws, a zero-length copy at the end does not). `nullSrc` and `nullDst` pass a
// `null` of the other operand's type (docs/ir-spec.md 7.2 E2 item 3); `nullBeforeRange` has a range that is wrong in every
// way as well as a null, and the exception is the null's. `copyAny` takes everything from the caller.
public final class JdkArraycopyBad {
    static void copyAny(int[] a, int sp, int[] b, int dp, int n) { System.arraycopy(a, sp, b, dp, n); }
    static void negSrcPos(int[] a, int[] b) { System.arraycopy(a, -1, b, 0, 1); }
    static void negDstPos(int[] a, int[] b) { System.arraycopy(a, 0, b, -1, 1); }
    static void negLength(int[] a, int[] b) { System.arraycopy(a, 0, b, 0, -1); }
    static void srcPastEnd(int[] a, int[] b) { System.arraycopy(a, a.length, b, 0, 1); }
    static void dstPastEnd(int[] a, int[] b) { System.arraycopy(a, 0, b, b.length, 1); }
    static void srcTooShort(int[] a, int[] b) { System.arraycopy(a, 0, b, 0, a.length + 1); }
    static void dstTooShort(int[] a, int[] b) { System.arraycopy(a, 0, b, 0, b.length + 1); }
    static void sumOverflowSrc(int[] a, int[] b) { System.arraycopy(a, Integer.MAX_VALUE, b, 0, 2); }
    static void sumOverflowDst(int[] a, int[] b) { System.arraycopy(a, 0, b, Integer.MAX_VALUE, 2); }
    static void lengthMax(int[] a, int[] b) { System.arraycopy(a, 1, b, 1, Integer.MAX_VALUE); }
    static void positionMin(int[] a, int[] b) { System.arraycopy(a, Integer.MIN_VALUE, b, 0, 0); }
    static void zeroLenBadSrc(int[] a, int[] b) { System.arraycopy(a, -1, b, 0, 0); }
    static void zeroLenBadDst(int[] a, int[] b) { System.arraycopy(a, 0, b, b.length + 1, 0); }
    static void zeroLenBeyond(long[] a, long[] b) { System.arraycopy(a, a.length + 1, b, 0, 0); }
    static void nullSrc(int[] b) {
        int[] a = null;
        System.arraycopy(a, 0, b, 0, 1);
    }
    static void nullDst(long[] a) { System.arraycopy(a, 0, null, 0, 1); }
    static void nullBeforeRange(byte[] b) {
        byte[] a = null;
        System.arraycopy(a, -1, b, -1, -1);
    }
    static void badBytes(byte[] a, byte[] b) { System.arraycopy(a, 0, b, 1, b.length); }
}
