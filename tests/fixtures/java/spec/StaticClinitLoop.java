// achates-fixture
// source: jvm-spec
// feature: StaticClinitLoop
// compilers: javac, ecj
// milestone: M5
// verdict: REJECT
// reason: CLINIT_SIDE_EFFECT
// evidence: none
// covers: rule:statics

package spec;

// `<clinit>` fills the table with a loop. The arithmetic is modeled (`imul`), but docs/ir-spec.md L38.3 asks that every branch of
// an initializer go forward, and the loop's `goto` goes back: the initializer is outside the closed form, so every read of a
// constant of this class is `CLINIT_SIDE_EFFECT` (the reader carries the reason, not the initializer: fixture-format.md
// section 4). `LITERAL` has no loop of its own and is refused as well, since the grammar judges the whole `<clinit>` of the class
// and not one field.
public final class StaticClinitLoop {
    static final int[] SQUARES = new int[8];
    static final int[] LITERAL = {1, 2, 3};

    static {
        for (int i = 0; i < SQUARES.length; i++) {
            SQUARES[i] = i * i;
        }
    }

    static int square(int i) {
        return SQUARES[i];
    }

    static int literal(int i) {
        return LITERAL[i];
    }
}
