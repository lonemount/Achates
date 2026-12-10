// Probe of review M5-T1a, the text's round 1 (docs/reviews/M5-T1a.md, "The text, round 1"): two fields that name one array. Not
// a judged fixture (no marker; the set waits for the constants tasks).
//
// javac writes the initializer as constant pushes, newarray, iastore and putstatic A, then getstatic A and putstatic B: in L38.3's
// grammar. A and B are one array. Round 1's ir-spec.md 2.7 refused sharing only among "candidate fields", the fields that the run's
// own reads name: so whether f was refused depended on whether g or h was in the same run (finding T1). Round 2's 2.7 reads every
// static final of D of a 2.7 type, whatever the entries, and names this class: "AliasPair's A and B are refused even with just
// entry f". tools/Text1.java reads the text and runs each entry set; run.sh checks that f's verdict is the same in each, and the
// text's. NoAliasPair is the control (the check's power): A and B are two arrays of equal values, and f is in in every run.
package review;

final class AliasPair {
  static final int[] A = {1, 2};
  static final int[] B = A;

  static int f(int i) {
    return A[i];
  }

  static int g(int i) {
    return B[i];
  }

  static float h(int i) {
    return B[i] * 0.5f;
  }
}

final class NoAliasPair {
  static final int[] A = {1, 2};
  static final int[] B = {1, 2};

  static int f(int i) {
    return A[i];
  }

  static int g(int i) {
    return B[i];
  }

  static float h(int i) {
    return B[i] * 0.5f;
  }
}
