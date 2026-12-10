// achates-fixture
// source: jvm-spec
// feature: Mixed
// compilers: javac
// milestone: M1
// verdict: ACCEPT
// evidence: diff+monitor
// method: now(I)I
// method: later(I)I
// milestone: M2

package spec;

public final class Mixed {
    static int now(int x) { return x; }
    static int later(int x) { return x + 1; }
}
