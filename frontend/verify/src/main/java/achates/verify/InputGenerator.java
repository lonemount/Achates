package achates.verify;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Set;

/**
 * The type-directed input generator (PLAN §9.2, §10.2), used by {@code diff} and by conformance.
 *
 * <p>For a parameter list it gives rows of values: the curated edge rows first, then (quick and deep) the exhaustive
 * small domain when there is one, then seeded random rows. A row is a {@code long[]} with one value per parameter; a
 * boolean is 0 or 1. The rows depend only on the parameter types, the profile and the seed, so two runs give the same
 * rows in the same order.
 *
 * <p>The mix of a random row (docs/conformance-format.md section 7): each coordinate is, with equal probability, a value
 * drawn from the edge list of its parameter or a uniform value of its type. Random rows are never counted against the
 * {@linkplain Profile#maxCuratedPerTarget() curated bound} of the smoke set.
 */
public final class InputGenerator {
  private InputGenerator() {}

  /** An exhaustive domain is used when its row count is at most this (one {@code byte} parameter and one boolean). */
  public static final int MAX_EXHAUSTIVE_ROWS = 512;

  /** The rows of {@code profile} for a target with parameters {@code types}, drawing random rows with {@code seed}. */
  public static List<long[]> rows(List<ScalarType> types, Profile profile, long seed) {
    long[][] edges = new long[types.size()][];
    for (int k = 0; k < edges.length; k++) {
      edges[k] = types.get(k).edges();
    }
    return rows(types, edges, profile, seed, profile.randomPerMethod());
  }

  /**
   * The rows for a target whose edge lists are given (an operation's case file lists its own, docs/conformance-format.md
   * section 5), with {@code random} random rows when the profile has random rows at all.
   */
  public static List<long[]> rows(List<ScalarType> types, long[][] edges, Profile profile, long seed, int random) {
    if (types.size() != edges.length) {
      throw new IllegalArgumentException("one edge list per parameter: " + types.size() + " types, " + edges.length + " lists");
    }
    Set<Row> out = new LinkedHashSet<>();
    for (long[] r : curated(edges, profile.maxCuratedPerTarget())) {
      out.add(new Row(r));
    }
    if (profile.exhaustiveSmallDomains()) {
      for (long[] r : exhaustive(types)) {
        out.add(new Row(r));
      }
    }
    if (random > 0) {
      out.addAll(randomRows(types, edges, random, seed).stream().map(Row::new).toList());
    }
    List<long[]> result = new ArrayList<>(out.size());
    for (Row r : out) {
      result.add(r.values);
    }
    return result;
  }

  /**
   * The curated rows: the edge diagonals of docs/conformance-format.md section 5. Diagonal {@code d} holds the rows
   * {@code (L0[i mod |L0|], L1[(i+d) mod |L1|], L2[(i+2d) mod |L2|], …)} for {@code i = 0 … n-1}, where {@code n} is the
   * length of the longest list. At most {@code limit} rows; a parameterless target has the one empty row.
   */
  public static List<long[]> curated(long[][] edges, int limit) {
    if (edges.length == 0) {
      return List.of(new long[0]);
    }
    int n = 0;
    for (long[] l : edges) {
      if (l.length == 0) {
        throw new IllegalArgumentException("an edge list is empty");
      }
      n = Math.max(n, l.length);
    }
    Set<Row> out = new LinkedHashSet<>();
    for (int d = 0; d < n && out.size() < limit; d++) {
      for (int i = 0; i < n && out.size() < limit; i++) {
        long[] row = new long[edges.length];
        for (int k = 0; k < edges.length; k++) {
          row[k] = edges[k][(int) (((long) i + (long) k * d) % edges[k].length)];
        }
        out.add(new Row(row));
      }
    }
    List<long[]> result = new ArrayList<>();
    for (Row r : out) {
      result.add(r.values);
    }
    return result;
  }

  /**
   * Every combination of the small domains (a boolean: both values; a byte: all of them; a short, an int or a long: every {@code byte}; a
   * char: 0 to 255), when there are at most {@link #MAX_EXHAUSTIVE_ROWS} of them and the target has a parameter; otherwise no rows.
   */
  public static List<long[]> exhaustive(List<ScalarType> types) {
    if (types.isEmpty()) {
      return List.of();
    }
    long total = 1;
    for (ScalarType t : types) {
      total *= t == ScalarType.BOOLEAN ? 2 : 256;
      if (total > MAX_EXHAUSTIVE_ROWS) {
        return List.of();
      }
    }
    List<long[]> out = new ArrayList<>();
    long[] row = new long[types.size()];
    for (long idx = 0; idx < total; idx++) {
      long rest = idx;
      for (int k = types.size() - 1; k >= 0; k--) {
        boolean bool = types.get(k) == ScalarType.BOOLEAN;
        long size = bool ? 2 : 256;
        long digit = rest % size;
        rest /= size;
        row[k] = bool ? digit : types.get(k) == ScalarType.CHAR ? digit : digit - 128;
      }
      out.add(row.clone());
    }
    return out;
  }

  /** {@code count} random rows, each coordinate from its edge list or uniform with equal probability. */
  public static List<long[]> randomRows(List<ScalarType> types, long[][] edges, int count, long seed) {
    return randomRows(types, edges, null, count, seed);
  }

  /**
   * As above, with a range for some coordinates: {@code ranges[k]} is {@code {lo, hi}} for a coordinate whose every value lies in {@code lo..hi}, or
   * {@code null}; the array itself may be {@code null}. A uniform value is folded into the range ({@link #fold}); the edge list of a bounded coordinate
   * must already lie inside it. The random stream is the same as without ranges.
   */
  public static List<long[]> randomRows(List<ScalarType> types, long[][] edges, long[][] ranges, int count, long seed) {
    Rng rng = new Rng(seed);
    List<long[]> out = new ArrayList<>(count);
    for (int i = 0; i < count; i++) {
      long[] row = new long[types.size()];
      for (int k = 0; k < row.length; k++) {
        row[k] = rng.chance(50) ? edges[k][rng.nextInt(edges[k].length)] : types.get(k).uniform(rng);
        if (ranges != null && ranges[k] != null) {
          row[k] = fold(row[k], ranges[k][0], ranges[k][1]);
        }
      }
      out.add(row);
    }
    return out;
  }

  /** {@code v} if it lies in {@code lo..hi}, else the value of the range that {@code v} is congruent to modulo its width. */
  public static long fold(long v, long lo, long hi) {
    if (v >= lo && v <= hi) {
      return v;
    }
    // Widths of at least 2^63 overflow signed long; the whole range returned above.
    long width = hi - lo + 1;
    return width > 0 ? lo + Math.floorMod(v - lo, width) : lo + Long.remainderUnsigned(v - lo, width);
  }

  /** The seed of one target's random stream: equal for equal ({@code base}, {@code targetId}), different between targets. */
  public static long seedFor(long base, String targetId) {
    return Rng.forStream(base, targetId).nextLong();
  }

  /** A row with value equality, to drop repeated rows. */
  private record Row(long[] values) {
    @Override
    public boolean equals(Object o) {
      return o instanceof Row r && Arrays.equals(values, r.values);
    }

    @Override
    public int hashCode() {
      return Arrays.hashCode(values);
    }
  }
}
