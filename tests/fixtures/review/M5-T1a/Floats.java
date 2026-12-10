// Probe of review M5-T1a, the text's round 2 (docs/reviews/M5-T1a.md, "The text, round 2"): T-N4, a static final of a float type.
// Not a judged fixture (no marker; the set waits for the constants tasks).
//
// ir-spec.md L38.2, round 2: F, D or an array with either leaf is FLOAT:<descriptor> at the read, as L32 gives it for a field, and
// L38.2 comes before the grammar. So f's read of FA is FLOAT:[F (beside f's own float instructions), while g's read of IA passes
// L38.2 and is refused by the grammar (fconst_1 and fastore in the initializer): CLINIT_SIDE_EFFECT.
package review;

final class Floats {
  static final float[] FA = {1f};
  static final int[] IA = {1};

  static float f() {
    return FA[0];
  }

  static int g() {
    return IA[0];
  }
}
