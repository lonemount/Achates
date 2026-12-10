// review probe (M5-deeprow-f1, round 2): run.sh puts the marker on line 1 in a scratch root
// source: promoted:review-M5-deeprow-f1
// feature: Wide
// compilers: javac
// milestone: M5
// verdict: ACCEPT
// evidence: diff+monitor
// method: crossZero([J)J
// bound: elem(a) in -1..9223372036854775807
// method: negZero([J)J
// bound: elem(a) in -9223372036854775808..0
// method: shifted([J)J
// bound: elem(a) in -1..9223372036854775806
// method: nearFullLo([J)J
// bound: elem(a) in -9223372036854775808..9223372036854775806
// method: nearFullHi([[J)J
// bound: elem(g) in -9223372036854775807..9223372036854775807
// method: threeQuarters([[[J)J
// bound: elem(c) in -4611686018427387904..9223372036854775807
// method: belowEdge([J)J
// bound: elem(a) in 0..9223372036854775806
// method: scalars(JJ)J
// bound: x in -1..9223372036854775807, y in -9223372036854775808..9223372036854775806
// method: mixed(J[J)J
// bound: #0 in -9223372036854775807..9223372036854775807, elem(#1) in -9223372036854775808..4611686018427387903

package review;

// M5-deeprow-f1's round-2 probes of the repair of F1 (InputGenerator.fold when hi - lo + 1 overflows a long). Ranges of more than 2^63
// values: crossing zero (crossZero, negZero: 2^63 + 1 values, a width that does not divide 2^64), 2^63 values off zero (shifted), all but
// one value (nearFullLo, nearFullHi in two dimensions), three quarters of the type (threeQuarters, three dimensions), and the widest range
// that does not overflow (belowEdge: 2^63 - 1 values, the signed path). The same fold on scalars (scalars) and on a scalar beside an
// array (mixed). probes/pins holds pins outside the ranges for crossZero and scalars. tools/ranges.txt is the reviewer's reading.
public class Wide {
    static long crossZero(long[] a) { long s = 0; for (long x : a) s ^= x; return s; }
    static long negZero(long[] a) { long s = 0; for (long x : a) s ^= x; return s; }
    static long shifted(long[] a) { long s = 0; for (long x : a) s ^= x; return s; }
    static long nearFullLo(long[] a) { long s = 0; for (long x : a) s ^= x; return s; }
    static long nearFullHi(long[][] g) { long s = 0; for (long[] r : g) if (r != null) for (long x : r) s ^= x; return s; }
    static long threeQuarters(long[][][] c) { return c.length; }
    static long belowEdge(long[] a) { long s = 0; for (long x : a) s ^= x; return s; }
    static long scalars(long x, long y) { return x ^ y; }
    static long mixed(long n, long[] a) { return n ^ a.length; }
}
