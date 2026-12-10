// achates-fixture
// source: jvm-spec
// feature: ConstInt
// compilers: javac, ecj
// milestone: M1
// verdict: ACCEPT
// evidence: diff+monitor

package spec;

// iconst_m1 .. iconst_5, bipush (-128, 127, 6, -2), sipush (-32768, 32767, 128, -129) and ldc of an int (32768, -32769,
// 65536, MIN, MAX, 0xCAFEBABE, and MAX + 1 folded by the compiler to MIN). One method per constant.
public final class ConstInt {
    static int cMinus1() { return -1; }
    static int cZero() { return 0; }
    static int cOne() { return 1; }
    static int cTwo() { return 2; }
    static int cThree() { return 3; }
    static int cFour() { return 4; }
    static int cFive() { return 5; }
    static int cSix() { return 6; }
    static int cMinus2() { return -2; }
    static int cMinus128() { return -128; }
    static int cPlus127() { return 127; }
    static int cPlus128() { return 128; }
    static int cMinus129() { return -129; }
    static int cPlus32767() { return 32767; }
    static int cMinus32768() { return -32768; }
    static int cPlus32768() { return 32768; }
    static int cMinus32769() { return -32769; }
    static int cPlus65536() { return 65536; }
    static int cMax() { return 2147483647; }
    static int cMin() { return -2147483648; }
    static int cHex() { return 0xCAFEBABE; }
    static int cFolded() { return 2147483647 + 1; }

    // A constant used as an operand, not only as the returned value.
    static int addBig(int x) { return x + 100000; }
    static int subSmall(int x) { return x - 6; }
    static int mulMinusOne(int x) { return x * -1; }
    static int xorMin(int x) { return x ^ -2147483648; }
}
