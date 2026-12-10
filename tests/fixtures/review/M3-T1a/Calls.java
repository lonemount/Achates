// achates-fixture
// source: promoted:review-M3-T1a
// feature: Calls
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// method: fill([II)V
// method: mk(I)[I
// bound: n in -3..40
// method: byteArg(B)I
// method: flag(Z)I
// method: plain(I)I
// method: caller5([I)I
// method: caller1([I)I
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// method: caller2(I)I
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// bound: n in -3..40
// method: caller3(I)I
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// method: caller4(I)I
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// method: caller6([I)I
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
package review;

// Reviewer fixture (M3-T1a, "where to push" 5: L19 and 7.1). In M3 a callee with an array, a narrow type or `void` in its descriptor had no
// model for a call (`caller1` to `caller3`, `caller6`: `UNKNOWN_EXTERNAL`; `caller4`'s `Z`: `UNSUPPORTED_INSN:invokestatic`). M4's L19 links
// them all (M4-T2a step 3): `(byte) x` and `x > 0` are in range by 3.2.3 (rules 2 and 1 through a stack variable), so the `milestone: M4` parts accept.
public class Calls {
    static void fill(int[] a, int v) {
        for (int i = 0; i < a.length; i++) {
            a[i] = v;
        }
    }

    static int[] mk(int n) {
        return new int[n];
    }

    static int byteArg(byte b) {
        return b + 1;
    }

    static int flag(boolean z) {
        return z ? 1 : 0;
    }

    static int plain(int x) {
        return x + 1;
    }

    public static int caller1(int[] a) {
        fill(a, 1);
        return a[0];
    }

    public static int caller2(int n) {
        return mk(n).length;
    }

    public static int caller3(int x) {
        return byteArg((byte) x);
    }

    public static int caller4(int x) {
        return flag(x > 0);
    }

    public static int caller5(int[] a) {
        return plain(a[0]);
    }

    public static int caller6(int[] a) {
        return plain(a.length) + plain(caller5(a));
    }
}
