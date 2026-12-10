// achates-fixture
// source: jvm-spec
// feature: StaticTableLong
// compilers: javac, ecj
// milestone: M5
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:statics

package spec;

// The same for `long[]`: the elements are `lconst_0`, `lconst_1` and `ldc2_w` of a `CONSTANT_Long` (L38.3), stored by `lastore`
// and loaded by `laload`. The values sit at the edges of `long` (`MIN`, `MAX`, a bit above 2^32, a negative number); `sum` adds
// them with wrap-around, so a model that read the elements as `int` or lost the carry would differ from the JVM.
public final class StaticTableLong {
    static final long[] TABLE = {1L << 40, -5L, 0L, Long.MAX_VALUE, Long.MIN_VALUE, 1L};

    static long sum(int n) {
        long s = 0;
        for (int i = 0; i < n; i++) {
            s += TABLE[i];
        }
        return s;
    }

    static long at(int i) {
        return TABLE[i];
    }

    static long maxOf() {
        long m = TABLE[0];
        for (int i = 1; i < TABLE.length; i++) {
            if (TABLE[i] > m) {
                m = TABLE[i];
            }
        }
        return m;
    }

    static int size() {
        return TABLE.length;
    }
}
