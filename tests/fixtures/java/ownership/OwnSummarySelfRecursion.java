// achates-fixture
// source: ownership-rule
// feature: OwnSummarySelfRecursion
// compilers: javac, ecj
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:summaries
// method: fillRec
// bound: i in -3..40
// method: fillThis
// bound: i in -3..40

package ownership;

// A self-recursive writer: the call passes one array (`a`, or `this.w` through the receiver), so no two arguments overlap, and the
// summary of the method holds its own writes (docs/ownership.md section 5.1; section 11 example 16: `fillRec`). `fillThis` is the
// instance form, whose call is exact because the class is final.
public final class OwnSummarySelfRecursion {
    int[] w;

    OwnSummarySelfRecursion() { this.w = new int[4]; }

    static void fillRec(int[] a, int i) {
        if (i >= a.length) { return; }
        a[i] = i;
        fillRec(a, i + 1);
    }

    void fillThis(int i) {
        if (i >= this.w.length) { return; }
        this.w[i] = i;
        this.fillThis(i + 1);
    }
}
