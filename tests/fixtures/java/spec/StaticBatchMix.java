// achates-fixture
// source: jvm-spec
// feature: StaticBatchMix
// compilers: javac, ecj
// milestone: M6
// covers: rule:statics
// method: readClean(I)I
// verdict: ACCEPT
// evidence: diff+monitor
// method: readPub(I)I
// verdict: REJECT
// reason: CLINIT_SIDE_EFFECT
// evidence: none
// method: readPriv(I)I
// verdict: REJECT
// reason: CLINIT_SIDE_EFFECT
// evidence: none
// method: BatchReader#peek(I)I
// verdict: REJECT
// reason: CLINIT_SIDE_EFFECT
// evidence: none
// method: readMix(II)I
// verdict: REJECT
// reason: CLINIT_SIDE_EFFECT, NULL_ELEMENTS
// evidence: none

package spec;

// One batch, three fields in a tangle (docs/ir-spec.md 2.7, "Sharing is refused": the extraction reads every static final field of D
// whose type the record allows, whoever reads which, and walks them with one identity map; a repeated array identity is
// `CLINIT_SIDE_EFFECT` at the reads of every field whose reachable arrays take part, a top-level null or null row is `NULL_ELEMENTS`
// at the reads of every field that reaches it, and "a field that reaches both has both reasons").
//   PUB    {4, 5, 6}.                              Its array is also PRIV's and MIX's row 0.
//   PRIV   private; `PRIV = PUB`.                  No method outside the class can read it. It is in the batch all the same.
//   MIX    `new int[2][]` with row 0 = PUB.        Row 1 is `null`: a null row, and a shared array.
//   CLEAN  {1, 2}.                                 Reaches nothing that another field reaches.
// So the read of PUB is refused for the sharing alone (`readPub`, and `peek` from another class of the file: the reader's access does
// not matter), the read of the private PRIV the same (`readPriv`), the read of MIX for both reasons (`readMix`), and CLEAN, which no
// walk attributes to the others, is accepted. The members that take part include a private one, so a reader that sees only PUB
// is refused because of a field that it cannot name. Kotlin cannot write the null row (`CATALOG.md`, notes of the M5-F2a files), so
// there is no twin.
public final class StaticBatchMix {
    static final int[] PUB = {4, 5, 6};
    private static final int[] PRIV;
    static final int[][] MIX = new int[2][];
    static final int[] CLEAN = {1, 2};

    static {
        PRIV = PUB;
        MIX[0] = PUB;
    }

    static int readPub(int i) { return PUB[i]; }

    static int readPriv(int i) { return PRIV[i]; }

    static int readMix(int r, int c) { return MIX[r][c]; }

    static int readClean(int i) { return CLEAN[i]; }
}

final class BatchReader {
    static int peek(int i) { return StaticBatchMix.PUB[i]; }
}
