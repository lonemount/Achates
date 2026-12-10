// Probe of review M5-T1a, the text's round 2 (docs/reviews/M5-T1a.md, "The text, round 2"): a null row and a shared row in one
// batch. Not a judged fixture (no marker; the set waits for the constants tasks).
//
// javac writes the initializer as constant pushes, newarray, iastore, anewarray, putstatic, and for the static block getstatic A,
// iconst_0, getstatic X, aastore: in L38.3's grammar, with no aconst_null (the null rows are the ones the allocation leaves). The
// batch is the four fields, whatever the run reads. ir-spec.md 2.7, round 2: a repeated array identity is CLINIT_SIDE_EFFECT at the
// reads of every field that reaches it (X is A's row: X and A); a null row is NULL_ELEMENTS at the reads of every field that reaches
// it (A and C); a field that reaches both has both; Y reaches neither and is in, with any entries.
package review;

final class NullShare {
  static final int[] X = {1};
  static final int[][] A = new int[2][];
  static final int[][] C = new int[1][];
  static final int[] Y = {2};

  static {
    A[0] = X;
  }

  static int f() {
    return X[0];
  }

  static int g() {
    return A.length;
  }

  static int h() {
    return C.length;
  }

  static int k() {
    return Y[0];
  }
}
