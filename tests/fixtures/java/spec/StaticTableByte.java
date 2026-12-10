// achates-fixture
// source: jvm-spec
// feature: StaticTableByte
// compilers: javac, ecj
// milestone: M5
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:statics, pitfall:signed-bytes

package spec;

// A `static final byte[]` with elements on both sides of zero: `baload` sign-extends, so `at` of the element -56 (the cast
// `(byte) 200`) is -56 and not 200, and `unsigned` masks it with 0xFF to 200. The recorded constant holds the signed values
// (docs/ir-spec.md 2.7: `B` is -128...127), and the model must give back what `baload` gives.
public final class StaticTableByte {
    static final byte[] TABLE = {-128, 127, -1, 0, 100, (byte) 200};

    static int at(int i) {
        return TABLE[i];
    }

    static byte atByte(int i) {
        return TABLE[i];
    }

    static int unsigned(int i) {
        return TABLE[i] & 0xFF;
    }

    static int sum() {
        int s = 0;
        for (int i = 0; i < TABLE.length; i++) {
            s += TABLE[i];
        }
        return s;
    }
}
