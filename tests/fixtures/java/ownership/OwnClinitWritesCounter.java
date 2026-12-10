// achates-fixture
// source: ownership-rule
// feature: OwnClinitWritesCounter
// compilers: javac, ecj
// milestone: M5
// verdict: REJECT
// reason: CLINIT_SIDE_EFFECT
// evidence: none
// covers: rule:statics
// method: read(I)I

package ownership;

// `<clinit>` increments a static counter of its own class that is not final. L38.3 allows a `getstatic` or `putstatic` of D's own
// field only when the field is static final of a type of 2.7; `count` is not final, so the initializer is outside the list. The
// reader reads the table only, never `count`, so no `MUTABLE_STATIC` comes with it.
public final class OwnClinitWritesCounter {
    static int count;
    static final int[] T = new int[2];

    static {
        count++;
        T[0] = count;
        T[1] = 2;
    }

    static int read(int i) { return T[i]; }
}
