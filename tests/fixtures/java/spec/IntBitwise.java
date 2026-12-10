// achates-fixture
// source: jvm-spec
// feature: IntBitwise
// compilers: javac, ecj
// milestone: M1
// verdict: ACCEPT
// evidence: diff+monitor

package spec;

// iand, ior, ixor on int, and ~x (javac emits ixor with -1). Constant masks include one with the sign bit set.
public final class IntBitwise {
    static int and(int a, int b) { return a & b; }
    static int or(int a, int b) { return a | b; }
    static int xor(int a, int b) { return a ^ b; }
    static int not(int a) { return ~a; }
    static int andNot(int a, int b) { return a & ~b; }
    static int maskLow(int a) { return a & 0xFF; }
    static int maskSign(int a) { return a & 0x80000000; }
    static int setBit(int a) { return a | 0x40000000; }
    static int mixed(int a, int b, int c) { return (a & b) | (~a & c) ^ (b | c); }
}
