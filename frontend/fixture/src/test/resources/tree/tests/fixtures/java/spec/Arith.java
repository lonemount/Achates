// achates-fixture
// source: jvm-spec
// feature: Arith
// compilers: javac
// milestone: M1
// verdict: ACCEPT
// evidence: diff+monitor
// method: add(II)I
// method: mul(II)I
// bound: a in -1000..1000, #1 in 0..100

package spec;

public final class Arith {
    static int add(int a, int b) { return a + b; }
    static int mul(int a, int b) { return a * b; }
    static int helper(int a) { return a; }
}
