// achates-fixture
// source: jvm-spec
// feature: Implicit
// compilers: javac, ecj
// milestone: M1
// verdict: ACCEPT
// evidence: diff+monitor
// bound: len(a) in 1..8

package spec;

public final class Implicit {
    Implicit() {}
    static int first(int[] a) { return a[0]; }
    static int second(int[] a) { return a[1]; }
    static int lam(int[] a) { Runnable r = () -> {}; return 0; }
    static { }
}
