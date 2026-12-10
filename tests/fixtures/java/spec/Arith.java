// achates-fixture
// source: jvm-spec
// feature: Arith
// compilers: javac, ecj
// milestone: M1
// verdict: ACCEPT
// evidence: diff+monitor

package spec;

// iadd, isub, imul, ineg on int, one method each, with wrap-around at the ends of the range. The id spec.Arith#add(II)I is the
// one the acceptance line of plan/M1.md names.
public final class Arith {
    static int add(int a, int b) { return a + b; }
    static int sub(int a, int b) { return a - b; }
    static int mul(int a, int b) { return a * b; }
    static int neg(int a) { return -a; }
}
