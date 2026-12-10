// Control of review M5-T1a step 0 (docs/reviews/M5-T1a.md): tables as javac writes them, in the form. Not a judged fixture (no
// marker). run.sh checks that the second reading of D2 and D3 (tools/Probe5.java) admits this class, that D4's extraction gives
// what the JVM reads, and that the counts it reports are javac's: `new long[3][4]` is `iconst_3, iconst_4, multianewarray [[J 2`
// (sum of counts 7, elements allocated 3 + 12 = 15), and the nested `byte[][]` literal is `anewarray` with two `newarray` rows.
// So the reading under test says "in the form" for real initializers, not only "out" for the probes.
// Round 2 (the redesign, docs/reviews/M5-T1a.md "Step 0, round 2"): in for N >= 29, the elements created; extracted {3,1,4}.
package review;

final class Baseline {
  static final int[] T = {3, 1, 4};
  static final long[][] G = new long[3][4];
  static final boolean[] Z = {true, false, true};
  static final char[] C = {'a', (char) 65535};
  static final byte[][] B = {{-128, 127}, {}};
  static final short[] S = {-32768, 32767};

  static int f() {
    return T[0] + (int) G[2][3] + (Z[2] ? 1 : 0) + C[1] + B[0][0] + S[0];
  }
}
