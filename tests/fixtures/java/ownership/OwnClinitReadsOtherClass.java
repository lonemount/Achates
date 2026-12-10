// achates-fixture
// source: ownership-rule
// feature: OwnClinitReadsOtherClass
// compilers: javac, ecj
// milestone: M5
// verdict: REJECT
// reason: CLINIT_SIDE_EFFECT
// evidence: none
// covers: rule:statics
// method: read(I)I

package ownership;

// `<clinit>` reads a static of another class that is not a constant variable (`Other.seed` is not final, so javac cannot inline it):
// a `getstatic` that names a class other than D is outside L38.3's closed list. The reader of the table is judged.
public final class OwnClinitReadsOtherClass {
    static final int[] T = new int[2];

    static {
        T[0] = Other.seed;
        T[1] = 2;
    }

    static int read(int i) { return T[i]; }
}

final class Other {
    static int seed = 5;
}
