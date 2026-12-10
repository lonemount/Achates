// achates-fixture
// source: jvm-spec
// feature: SwitchOnNarrow
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor

package spec;

// A switch whose selector is a byte, a short or a char: the parameter is an int in the body (the JVM does not narrow it on
// entry), and the keys are the constants of the narrow type. Dense and sparse forms; the extreme keys of each type (-128, 127,
// 0 and 65535); a fall-through. Selectors outside the range of the type do not occur (`in_range`).
public final class SwitchOnNarrow {
    static int onCharSparse(char c) {
        switch (c) {
            case 'a': return 1;
            case 'z': return 2;
            case '\u0000': return 3;
            case '￿': return 4;
            default: return 0;
        }
    }
    static int onCharDense(char c) {
        switch (c) {
            case 'a': return 10;
            case 'b': return 11;
            case 'c': return 12;
            case 'd': return 13;
            default: return -1;
        }
    }
    static int onByteSparse(byte b) {
        switch (b) {
            case -128: return 1;
            case -1: return 2;
            case 0: return 3;
            case 127: return 4;
            default: return 0;
        }
    }
    static int onByteDense(byte b) {
        switch (b) {
            case -2: return 20;
            case -1: return 21;
            case 0: return 22;
            case 1: return 23;
            case 2: return 24;
            default: return -1;
        }
    }
    static int onShort(short s) {
        switch (s) {
            case -32768: return 1;
            case 0: return 2;
            case 255: return 3;
            case 32767: return 4;
            default: return 0;
        }
    }
    static int fallThrough(byte b) {
        int r = 0;
        switch (b) {
            case 1: r += 1;
            case 2: r += 2; break;
            case 3: r += 4;
            default: r += 8;
        }
        return r;
    }
}
