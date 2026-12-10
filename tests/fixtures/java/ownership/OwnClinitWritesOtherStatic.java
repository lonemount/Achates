// achates-fixture
// source: ownership-rule
// feature: OwnClinitWritesOtherStatic
// compilers: javac, ecj
// milestone: M5
// verdict: REJECT
// reason: CLINIT_SIDE_EFFECT
// evidence: none
// covers: rule:statics
// method: read(I)I

package ownership;

// `<clinit>` writes a static field of another class (`Sink.hits`): a `putstatic` that names a class other than D is outside L38.3's
// closed list, which allows only D's own static final fields of the types of section 2.7. The reader of the table is judged.
public final class OwnClinitWritesOtherStatic {
    static final int[] T = new int[2];

    static {
        Sink.hits = 7;
        T[0] = 1;
        T[1] = 2;
    }

    static int read(int i) { return T[i]; }
}

final class Sink {
    static int hits;
}
