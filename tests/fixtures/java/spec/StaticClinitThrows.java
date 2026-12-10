// achates-fixture
// source: jvm-spec
// feature: StaticClinitThrows
// compilers: javac, ecj
// milestone: M5
// verdict: REJECT
// reason: CLINIT_SIDE_EFFECT
// evidence: none
// covers: rule:statics
// method: at(I)I
// method: StaticClinitThrowsDiv#value()I
// method: StaticClinitThrowsDiv#at(I)I

package spec;

// An initializer whose computation throws. Both are in the closed form of docs/ir-spec.md L38.3 (straight-line, `iastore`,
// `idiv`), so the grammar passes, and extraction then runs the initializer: it throws, the class does not initialize, and L38.4
// makes any failure to initialize or read D `CLINIT_SIDE_EFFECT` at the reads of its constants. In `StaticClinitThrows` the store
// goes to index 2 of an array of two (`ArrayIndexOutOfBoundsException`); in `StaticClinitThrowsDiv` the divisor is a local that
// holds 0 (`ArithmeticException`). On the JVM a call of either reader raises `ExceptionInInitializerError` first and
// `NoClassDefFoundError` after, which no model of the reader shows.
public final class StaticClinitThrows {
    static final int[] T = new int[2];

    static {
        T[2] = 1;
    }

    static int at(int i) {
        return T[i];
    }
}

final class StaticClinitThrowsDiv {
    static final int[] U = {1, 2};
    static final int Q;

    static {
        int z = U[0] - 1;
        Q = 10 / z;
    }

    static int value() {
        return Q;
    }

    static int at(int i) {
        return U[i];
    }
}
