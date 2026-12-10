// achates-fixture
// source: ownership-rule
// feature: OwnKtDataClassCopy
// compilers: javac, ecj
// milestone: M6
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:type-classes
// method: moveRight
// method: swapped
// method: sumParts
// method: Seg#copy(II)Lownership/Seg;
// method: Seg#component1()I
// method: Seg#component2()I

package ownership;

// Java twin of the Kotlin file, written by hand: a final class of two final scalar fields (a value class) with the members that
// kotlinc generates for a `data class`: `component1`, `component2` and `copy`, which makes a new object with its constructor.
// Java has no destructuring, so `swapped` reads the components itself. Accepted, as the Kotlin file is. The Kotlin file's
// `copy$default` (the marker of default arguments) has no Java form.
public final class OwnKtDataClassCopy {
    static Seg moveRight(Seg p, int d) { return p.copy(p.component1() + d, p.component2()); }

    static Seg swapped(Seg p) {
        int a = p.component1();
        int b = p.component2();
        return new Seg(b, a);
    }

    static int sumParts(Seg p) { return p.component1() + p.component2(); }
}

final class Seg {
    private final int lo;
    private final int hi;

    Seg(int lo, int hi) {
        this.lo = lo;
        this.hi = hi;
    }

    int component1() { return lo; }

    int component2() { return hi; }

    Seg copy(int lo, int hi) { return new Seg(lo, hi); }

    static Seg gen(int seed) { return new Seg(seed - 3, seed * 5); }
}
