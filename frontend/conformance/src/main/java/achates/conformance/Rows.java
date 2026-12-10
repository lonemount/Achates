package achates.conformance;

import achates.value.Datum;
import achates.value.ValueType;
import achates.verify.InputGenerator;
import achates.verify.Profile;
import achates.verify.Rng;
import achates.verify.ScalarType;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;

/**
 * The rows that a profile runs for one case file (docs/conformance-format.md section 7): the smoke set, then for {@code quick}
 * and {@code deep} the exhaustive domains, then the random rows. A row is a {@code long[]} over the axes of the operation: the
 * operands, then the immediate. The rows depend only on the case file, the profile and the seed, so the same inputs give
 * the same rows in the same order; a row that an earlier part already has is dropped.
 */
public final class Rows {
  private Rows() {}

  /** The seed of a run that does not give one. */
  public static final long DEFAULT_SEED = 20260930L;

  /** The random rows are drawn in chunks of this many, each from a seed of its own. */
  public static final int CHUNK = 1000;

  /** How many rows each part of {@link #of} contributed, after dropping repeats. */
  public record Counts(int curated, int exhaustive, int random) {
    public int total() {
      return curated + exhaustive + random;
    }
  }

  /** The rows of one run, and the arrays that the rows of an array axis index: the pool of the case file and the random arrays drawn after it. */
  public record RowSet(List<long[]> rows, Counts counts, List<List<Datum>> pools) {}

  /** The rows of {@code profile} for {@code file}. */
  public static RowSet of(CaseFile file, Profile profile, long seed) {
    List<List<Datum>> pools = new ArrayList<>();
    for (List<Datum> pool : file.pools()) {
      pools.add(new ArrayList<>(pool));
    }
    List<Map<Datum, Integer>> indexes = indexPools(pools);
    Set<Row> seen = new LinkedHashSet<>();
    for (long[] r : file.smokeRows(profile.maxCuratedPerTarget())) {
      seen.add(new Row(r));
    }
    int curated = seen.size();
    if (profile.exhaustiveSmallDomains()) {
      for (long[] r : file.exhaustiveRows()) {
        seen.add(new Row(r));
      }
    }
    int exhaustive = seen.size() - curated;
    int before = seen.size();
    int wanted = profile.randomPerOperation();
    String name = file.op().name();
    // A draw that repeats a row (an edge value paired with an edge value, often) does not count: draw on, but for at most
    // three times as many rows as wanted, since an operation with a tiny domain (ofBool) has no more rows to find.
    int drawn = 0;
    for (int chunk = 0; seen.size() - before < wanted && drawn < 3 * wanted; chunk++) {
      // a fixed-seed profile draws from one seed; deep draws chunk by chunk, each with a seed of its own
      int n = profile.fixedSeed() ? 3 * wanted - drawn : Math.min(CHUNK, 3 * wanted - drawn);
      long chunkSeed = InputGenerator.seedFor(seed + chunk, name);
      for (long[] r : random(file, n, chunkSeed, pools, indexes)) {
        if (seen.size() - before >= wanted) {
          break;
        }
        seen.add(new Row(r));
      }
      drawn += n;
    }
    int random = seen.size() - before;
    List<long[]> rows = new ArrayList<>(seen.size());
    for (Row r : seen) {
      rows.add(r.values);
    }
    return new RowSet(rows, new Counts(curated, exhaustive, random), pools);
  }

  /**
   * {@code count} random rows: each operand from its edge list or uniformly over its type with equal probability
   * ({@link InputGenerator#randomRows}); the immediate, when there is one, uniformly from its list. For an operation with an array
   * operand see {@link #random(CaseFile, int, long, List)}.
   */
  static List<long[]> random(CaseFile file, int count, long seed) {
    return random(file, count, seed, new ArrayList<>(file.pools()));
  }

  /**
   * As above, and an operand of an array type is, with equal probability, an edge array or a random one ({@link #randomArray}); a random
   * array is added to {@code pools} (once, however often it is drawn) and the row holds its index. The uniform draw of a scalar operand
   * that has a {@code uniform.<k>} range is folded into it. An operation with scalar operands and no range draws as
   * {@link InputGenerator#randomRows} does, so that its rows do not depend on the code for arrays.
   */
  static List<long[]> random(CaseFile file, int count, long seed, List<List<Datum>> pools) {
    return random(file, count, seed, pools, indexPools(pools));
  }

  // The list owns order; the index keeps the first position, just as List.indexOf does.
  private static List<Map<Datum, Integer>> indexPools(List<List<Datum>> pools) {
    List<Map<Datum, Integer>> indexes = new ArrayList<>(pools.size());
    for (List<Datum> pool : pools) {
      Map<Datum, Integer> index = new HashMap<>();
      for (int i = 0; i < pool.size(); i++) {
        index.putIfAbsent(pool.get(i), i);
      }
      indexes.add(index);
    }
    return indexes;
  }

  private static List<long[]> random(CaseFile file, int count, long seed, List<List<Datum>> pools,
      List<Map<Datum, Integer>> indexes) {
    Op op = file.op();
    int k = op.operands().size();
    List<long[]> operands;
    if (op.hasArrayOperand() || file.uniform().stream().anyMatch(r -> r != null)) {
      operands = randomGeneral(file, count, seed, pools, indexes);
    } else {
      List<ScalarType> types = new ArrayList<>();
      long[][] edges = new long[k][];
      for (int a = 0; a < k; a++) {
        types.add(scalar(op.operands().get(a)));
        edges[a] = file.lists().get(a);
      }
      operands = InputGenerator.randomRows(types, edges, count, seed);
    }
    if (op.immediate() == null) {
      return operands;
    }
    long[] imm = file.lists().get(k);
    Rng rng = new Rng(seed ^ 0x5DEECE66DL);
    List<long[]> rows = new ArrayList<>(count);
    for (long[] r : operands) {
      long[] full = Arrays.copyOf(r, k + 1);
      full[k] = imm[rng.nextInt(imm.length)];
      rows.add(full);
    }
    return rows;
  }

  private static List<long[]> randomGeneral(CaseFile file, int count, long seed, List<List<Datum>> pools,
      List<Map<Datum, Integer>> indexes) {
    Op op = file.op();
    int k = op.operands().size();
    Rng rng = new Rng(seed);
    List<long[]> out = new ArrayList<>(count);
    for (int i = 0; i < count; i++) {
      long[] row = new long[k];
      for (int a = 0; a < k; a++) {
        long[] edge = file.lists().get(a);
        Ty type = op.operands().get(a);
        if (rng.chance(50)) {
          row[a] = edge[rng.nextInt(edge.length)];
        } else if (type.isArray()) {
          Datum d = randomArray(rng, (ValueType.Array) type.valueType());
          List<Datum> pool = pools.get(a);
          Map<Datum, Integer> index = indexes.get(a);
          Integer at = index.get(d);
          if (at == null) {
            at = pool.size();
            pool.add(d);
            index.put(d, at);
          }
          row[a] = at;
        } else {
          row[a] = scalar(type).uniform(rng);
          long[] range = file.uniform().get(a);
          if (range != null) {
            row[a] = InputGenerator.fold(row[a], range[0], range[1]);
          }
        }
      }
      out.add(row);
    }
    return out;
  }

  /** The longest array that a random draw makes, in its outermost dimension: random arrays are short so that an index lands on both sides of the end. */
  static final int MAX_RANDOM_LENGTH = 6;

  /**
   * A random array of {@code type}: null one time in ten, else a length of 0 to {@link #MAX_RANDOM_LENGTH}, each element an edge value of
   * the element type or a uniform one with equal probability, and, for a nested array, rows of the same kind (the inner dimensions at most 3 long).
   */
  static Datum randomArray(Rng rng, ValueType.Array type) {
    if (rng.chance(10)) {
      return Datum.NULL;
    }
    return randomLive(rng, type, MAX_RANDOM_LENGTH);
  }

  private static Datum randomLive(Rng rng, ValueType.Array type, int longest) {
    int n = rng.nextInt(longest + 1);
    List<Datum> elements = new ArrayList<>(n);
    for (int e = 0; e < n; e++) {
      if (type.element() instanceof ValueType.Array inner) {
        elements.add(rng.chance(10) ? Datum.NULL : randomLive(rng, inner, 3));
      } else {
        ScalarType scalar = ScalarType.ofDescriptor(type.element().descriptor().charAt(0));
        long v = rng.chance(50) ? rng.pick(boxed(scalar.edges())) : scalar.uniform(rng);
        elements.add(switch (scalar) {
          case BOOLEAN -> new achates.value.Value.Bool(v != 0);
          case LONG -> new achates.value.Value.Long(v);
          default -> new achates.value.Value.Int((int) v);
        });
      }
    }
    return new Datum.Arr(elements);
  }

  private static List<Long> boxed(long[] values) {
    return java.util.Arrays.stream(values).boxed().toList();
  }

  private static ScalarType scalar(Ty t) {
    return ScalarType.ofDescriptor(t.valueType().descriptor().charAt(0));
  }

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
