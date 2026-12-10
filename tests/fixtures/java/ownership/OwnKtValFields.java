// achates-fixture
// source: ownership-rule
// feature: OwnKtValFields
// compilers: javac, ecj
// milestone: M6
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:type-classes, rule:field-nonnull
// method: width
// method: Span#length()I
// method: Span#shifted(I)Lownership/Span;
// method: Span#getLo()I
// method: Counter#<init>(I)V
// method: Counter#bump(I)V
// method: Counter#first()I

package ownership;

// Java twin of the Kotlin file: `final` fields where Kotlin has `val`. `Span` is a final class with final scalar fields, a value
// class; `Counter` assigns its `final int[]` once, from a fresh array, in its constructor. Both are accepted for the reasons the
// Kotlin file gives. Java writes the getter by hand, where Kotlin's `val` makes it.
public final class OwnKtValFields {
    static int width(Span s) { return s.getHi() - s.getLo(); }
}

final class Span {
    private final int lo;
    private final int hi;

    Span(int lo, int hi) {
        this.lo = lo;
        this.hi = hi;
    }

    int getLo() { return lo; }

    int getHi() { return hi; }

    int length() { return hi - lo; }

    Span shifted(int d) { return new Span(lo + d, hi + d); }

    static Span gen(int seed) { return new Span(seed - 4, seed * 3); }
}

final class Counter {
    final int[] w;

    Counter(int n) { this.w = new int[(n & 7) + 1]; }

    void bump(int i) { w[0] = w[0] + i; }

    int first() { return w[0]; }

    static Counter gen(int seed) { return new Counter(seed); }
}
