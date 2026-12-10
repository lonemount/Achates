// achates-fixture
// source: ownership-rule
// feature: OwnKtDataCopyArray
// compilers: javac, ecj
// milestone: M6
// covers: rule:params-borrowed, rule:callee-models
// method: <init>([I)V
// verdict: REJECT
// reason: ALIAS_STORE
// evidence: monitor
// witness: OwnKtDataCopyArrayDriver#run
// method: copy([I)Lownership/OwnKtDataCopyArray;
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL
// evidence: none
// method: withArray
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL
// evidence: none
// method: dup
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL
// evidence: none

package ownership;

// Java twin of the Kotlin file, by hand: a final class whose constructor keeps its array parameter in a field, a `copy` that
// passes an array to that constructor, and `dup`, the copy with the old array (`b.copy(b.w)`, which Kotlin's `b.copy()` means).
// The constructor shares the caller's array: `ALIAS_STORE`; the two callers have no model for it: `UNKNOWN_EXTERNAL`.
public final class OwnKtDataCopyArray {
    final int[] w;

    OwnKtDataCopyArray(int[] w) { this.w = w; }

    OwnKtDataCopyArray copy(int[] w) { return new OwnKtDataCopyArray(w); }

    static OwnKtDataCopyArray withArray(OwnKtDataCopyArray b, int[] a) { return b.copy(a); }

    static OwnKtDataCopyArray dup(OwnKtDataCopyArray b) { return b.copy(b.w); }
}

final class OwnKtDataCopyArrayDriver {
    static void run() {
        int[] a = new int[3];
        OwnKtDataCopyArray b = new OwnKtDataCopyArray(a);
        a[0] = 5;
        if (b.w[0] != 5) { throw new IllegalStateException("not shared"); }
        OwnKtDataCopyArray c = b.copy(b.w);
        c.w[1] = 6;
        if (b.w[1] != 6) { throw new IllegalStateException("copy does not share"); }
    }
}
