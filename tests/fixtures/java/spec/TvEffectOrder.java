// achates-fixture
// source: jvm-spec
// feature: TvEffectOrder
// compilers: javac, ecj
// milestone: M12
// verdict: ACCEPT
// evidence: diff+monitor
// covers: corner:tv-effect-order

package spec;

// Translation validation (M12-F1): the order of effects of docs/ir-spec.md section 5. A call in an argument position that writes a field another
// argument reads (the arguments run left to right, rule 5), a store before a throw (rule 2), a check.nonnull of `this` (rule 3: never removed),
// two checks of different classes in one expression (rule 1: the first in bytecode order throws), and an array read whose index is bad while the
// array is null in the other method (rule 8: the null check comes first).
public final class TvEffectOrder {
    static int sum(int a, int b) { return a * 10 + b; }
    static int bump(Counter c) {
        c.n += 1;
        return c.n;
    }
    static int argsRead(Counter c) { return sum(bump(c), c.n); }
    static int argsReadReversed(Counter c) { return sum(c.n, bump(c)); }
    static int argsTwice(Counter c) { return sum(bump(c), bump(c)); }
    static int storeThenThrow(Counter c, int d) {
        c.n = 5;
        int q = 10 / d;
        c.n = q;
        return q;
    }
    static int storeThenIndex(Counter c, int[] a, int i) {
        c.n = a[0];
        c.n = a[i];
        return c.n;
    }
    static int divThenIndex(int[] a, int i, int d) { return a[i] / d; }
    static int indexThenDiv(int[] a, int i, int d) { return d / a[i]; }
    static int nullThenIndex(int[] a, int i, boolean z) {
        int[] t = z ? null : a;
        return t[i];
    }
    static int nullThenField(Counter c, boolean z) {
        Counter t = z ? null : c;
        return t.n;
    }
    static int sizeThenNull(int n, boolean z) {
        int[] t = z ? null : new int[n >> 26];
        return t.length;
    }
    static void thisCheck(Counter c) { c.touch(); }
    static int divInArg(Counter c, int a, int b) { return sum(bump(c), a / b); }
}

final class Counter {
    int n;

    int touch() { return n; }

    static Counter gen(int seed) {
        Counter c = new Counter();
        c.n = seed - 2;
        return c;
    }
}
