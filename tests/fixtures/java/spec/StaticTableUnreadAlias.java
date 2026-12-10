// achates-fixture
// source: jvm-spec
// feature: StaticTableUnreadAlias
// compilers: javac, ecj
// milestone: M5
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:statics
// method: cAt(I)I
// method: aAt(I)I
// verdict: REJECT
// reason: CLINIT_SIDE_EFFECT
// evidence: none

package spec;

// Extraction reads every static final field of the class in one batch, whatever methods ask for (docs/ir-spec.md 2.7: "extraction
// reads every static final field D declares whose type 2.7 allows ... regardless of the requested entries"; the example `AliasPair`'s
// A and B "are refused even with just entry f"). Here B names the same array as A (`B = A`) and no method reads B. The only reader
// of the pair is `aAt`, which reads A, and the sharing is still found, so `aAt` is `CLINIT_SIDE_EFFECT`. C is a third field with
// an array of its own, reached by nothing else, so `cAt` is accepted: the refusal is at the reads of every field whose arrays take
// part in the sharing, and C's do not.
public final class StaticTableUnreadAlias {
    static final int[] A;
    static final int[] B;
    static final int[] C = {3, 1, 4};

    static {
        A = new int[] {7, 7};
        B = A;
    }

    static int aAt(int i) {
        return A[i];
    }

    static int cAt(int i) {
        return C[i];
    }
}
