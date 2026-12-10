// achates-fixture
// source: jvm-spec
// feature: ThrowConditional
// compilers: javac, ecj
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// method: checkedStore
// method: divide
// method: clamp
// method: scan
// method: Counter#add(I)V
// method: Counter#addChecked(I)I

package spec;

// Throw under a condition, return otherwise, with the check before a write: the guard that throws comes first, so a
// failing call changes nothing (and the state after a throw is not compared anyway, docs/promise/same-behavior.md 3.2).
// `checkedStore` has two guards of different classes and then writes an element of a parameter's array; `divide` throws
// an `ArithmeticException` of its own before the JVM's own divide-by-zero check would; `clamp` throws on a bad range;
// `scan` throws from inside a loop; `Counter.add` guards a write to a field of `this`.
public final class ThrowConditional {
    static int checkedStore(int[] a, int i, int v) {
        if (i < 0) throw new IllegalArgumentException("negative index");
        if (i >= a.length) throw new ArrayIndexOutOfBoundsException();
        a[i] = v;
        return a[i];
    }
    static int divide(int a, int b) {
        if (b == 0) throw new ArithmeticException("zero");
        return a / b;
    }
    static int clamp(int x, int lo, int hi) {
        if (lo > hi) throw new IllegalArgumentException();
        if (x < lo) return lo;
        if (x > hi) return hi;
        return x;
    }
    static void scan(int[] a) {
        for (int i = 0; i < a.length; i++) {
            if (a[i] < 0) throw new IllegalStateException();
        }
    }
}

final class Counter {
    int n;
    void add(int d) {
        if (d < 0) throw new IllegalArgumentException("negative");
        this.n += d;
    }
    int addChecked(int d) {
        if (this.n > 1000) throw new UnsupportedOperationException();
        this.n += d;
        return this.n;
    }
}
