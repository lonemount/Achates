package achates.diff;

import achates.value.Datum;
import achates.value.Value;
import achates.value.ValueCodec;
import achates.value.ValueType;
import achates.verify.InputGenerator;
import achates.verify.Profile;
import achates.verify.Rng;
import achates.verify.ScalarType;
import java.util.ArrayList;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Set;

/**
 * The input lines of one method under a profile (PLAN §10.2): the pinned regression inputs, then the edge values
 * (the curated diagonals of {@link InputGenerator}), then, for {@code quick} and {@code deep}, the exhaustive small domain,
 * then seeded random rows. The lines are canonical ({@code docs/value-format.md} section 9); a row that an earlier part has is
 * dropped. The lines depend only on the parameter types and flags, input options and candidates, the pins, the profile, the seed and the method id.
 */
public final class DiffInputs {
  private DiffInputs() {}

  /** Random rows are drawn in chunks of this many, each from a seed of its own, by a profile that does not fix the seed. */
  public static final int CHUNK = 1000;

  /** The range {@code lo..hi} that a header's {@code bound} (docs/fixture-format.md section 9.2) puts on one parameter. */
  public record Range(long lo, long hi) {
    public Range {
      if (lo > hi) {
        throw new IllegalArgumentException("empty range " + lo + ".." + hi);
      }
    }

    /** The smallest range that holds both. */
    public Range hull(Range other) {
      return new Range(Math.min(lo, other.lo), Math.max(hi, other.hi));
    }
  }

  /**
   * What the inputs of the array parameters of a method depend on besides their types (docs/value-format.md section 12).
   *
   * @param lengths {@code lengths.get(k)} is the range of the innermost lengths of parameter {@code k} (the header's {@code len(p)} bound), or {@code null}
   *     for none; a list shorter than the parameters leaves the rest unbounded
   * @param nullable the parameters whose array, and whose rows if it is nested, may be {@code null}: the ones whose manifest has no {@code nonnull(p)}.
   *     Every other array parameter gets no {@code null} (docs/promise/assumptions.md section 5)
   */
  public record ArrayOptions(List<Range> lengths, Set<Integer> nullable) {
    public static final ArrayOptions NONE = new ArrayOptions(List.of(), Set.of());

    public ArrayOptions {
      lengths = java.util.Collections.unmodifiableList(new ArrayList<>(lengths));   // List.copyOf rejects the null entries
      nullable = Set.copyOf(nullable);
    }
  }

  /** The input lines of {@code methodId}, whose parameters are {@code params}. */
  public static List<String> lines(String methodId, List<ValueType> params, Profile profile, long seed, List<String> pins) {
    return lines(methodId, params, profile, seed, pins, List.of());
  }

  /**
   * As above, with the bounds of a fixture's header: {@code ranges.get(k)} is the range of parameter {@code k}, or {@code null} for none; a list shorter
   * than the parameters leaves the rest unbounded. Every generated value of a bounded parameter lies in its range: the edge values of the type inside
   * it, plus {@code lo}, {@code hi} and the values next to them; the exhaustive rows and the random rows that stay inside it; a uniform value folded
   * into it. The pins are not bounded: they are inputs that once failed (section 9.2).
   */
  public static List<String> lines(String methodId, List<ValueType> params, Profile profile, long seed, List<String> pins, List<Range> ranges) {
    return lines(methodId, params, profile, seed, pins, ranges, ArrayOptions.NONE);
  }

  /**
   * As above, with the options of the array parameters. A range of an array parameter bounds its elements. The rows of a method with an array
   * parameter are the curated diagonals over the candidates of {@link ArrayInputs} (no exhaustive part), then seeded random rows.
   */
  public static List<String> lines(String methodId, List<ValueType> params, Profile profile, long seed, List<String> pins, List<Range> ranges,
      ArrayOptions arrays) {
    return lines(methodId, params, profile, seed, pins, ranges, arrays, java.util.Map.of());
  }

  public static List<String> lines(String methodId, List<ValueType> params, Profile profile, long seed, List<String> pins, List<Range> ranges,
      ArrayOptions arrays, java.util.Map<Integer, List<Datum>> objects) {
    return lines(methodId, params, profile, seed, pins, ranges, arrays, objects, Set.of(), Set.of());
  }

  /** IR flags: nullable applies only to each root; unsigned selects edge bits, never a different codec range. */
  public static List<String> lines(String methodId, List<ValueType> params, Profile profile, long seed, List<String> pins, List<Range> ranges,
      ArrayOptions arrays, java.util.Map<Integer, List<Datum>> objects, Set<Integer> nullable, Set<Integer> unsigned) {
    if (params.stream().anyMatch(t -> t instanceof ValueType.Array || t instanceof ValueType.Obj)) {
      return arrayLines(methodId, params, profile, seed, pins, ranges, arrays, objects, nullable, unsigned);
    }
    List<ScalarType> types = new ArrayList<>();
    long[][] edges = new long[params.size()][];
    long[][] bounds = new long[params.size()][];
    for (int k = 0; k < params.size(); k++) {
      ScalarType t = ScalarType.ofDescriptor(params.get(k).descriptor().charAt(0));
      types.add(t);
      edges[k] = unsigned.contains(k) ? t.unsignedEdges() : t.edges();
      Range r = k < ranges.size() ? ranges.get(k) : null;
      if (r != null) {
        bounds[k] = new long[] {r.lo(), r.hi()};
        edges[k] = inside(edges[k], r);
      }
    }
    Set<String> seen = new LinkedHashSet<>(pins);
    for (long[] r : InputGenerator.curated(edges, profile.maxCuratedPerTarget())) {
      seen.add(line(types, r));
    }
    if (profile.exhaustiveSmallDomains()) {
      for (long[] r : InputGenerator.exhaustive(types)) {
        if (within(r, bounds)) {
          seen.add(line(types, r));
        }
      }
    }
    int wanted = profile.randomPerMethod();
    int before = seen.size();
    int drawn = 0;
    // A draw that repeats a row does not count: draw on, but for at most three times as many rows as wanted, since a method
    // with a tiny domain has no more rows to find.
    for (int chunk = 0; seen.size() - before < wanted && drawn < 3 * wanted; chunk++) {
      int n = profile.fixedSeed() ? 3 * wanted - drawn : Math.min(CHUNK, 3 * wanted - drawn);
      long chunkSeed = InputGenerator.seedFor(seed + chunk, methodId);
      for (long[] r : InputGenerator.randomRows(types, edges, bounds, n, chunkSeed)) {
        if (seen.size() - before >= wanted) {
          break;
        }
        seen.add(line(types, r));
      }
      drawn += n;
    }
    return List.copyOf(seen);
  }

  /** The lines of a method that has an array parameter: scalars as in {@link #lines}, each array parameter as an index into its candidates. */
  private static List<String> arrayLines(String methodId, List<ValueType> params, Profile profile, long seed, List<String> pins, List<Range> ranges,
      ArrayOptions arrays, java.util.Map<Integer, List<Datum>> objects, Set<Integer> nullable, Set<Integer> unsigned) {
    int n = params.size();
    ScalarType[] scalars = new ScalarType[n];
    ArrayInputs[] gens = new ArrayInputs[n];
    List<List<Datum>> candidates = new ArrayList<>(java.util.Collections.nCopies(n, (List<Datum>) null));
    long[][] edges = new long[n][];
    long[][] bounds = new long[n][];
    for (int k = 0; k < n; k++) {
      Range r = k < ranges.size() ? ranges.get(k) : null;
      if (params.get(k) instanceof ValueType.Obj) {
        List<Datum> choices = objects.get(k);
        if (nullable.contains(k)) {
          var withNull = new LinkedHashSet<Datum>();
          withNull.add(Datum.NULL);
          if (choices != null) withNull.addAll(choices);
          choices = List.copyOf(withNull);
        }
        if (choices == null || choices.isEmpty()) throw new IllegalArgumentException("no object inputs satisfy the assumptions for parameter " + k);
        candidates.set(k, choices);
        edges[k] = java.util.stream.LongStream.range(0, choices.size()).toArray();
      } else if (params.get(k) instanceof ValueType.Array a) {
        Range len = k < arrays.lengths().size() ? arrays.lengths().get(k) : null;
        gens[k] = new ArrayInputs(a, arrays.nullable().contains(k), nullable.contains(k), r, len);
        candidates.set(k, gens[k].candidates());
        edges[k] = new long[candidates.get(k).size()];
        for (int j = 0; j < edges[k].length; j++) {
          edges[k][j] = j;
        }
      } else {
        scalars[k] = ScalarType.ofDescriptor(params.get(k).descriptor().charAt(0));
        edges[k] = unsigned.contains(k) ? scalars[k].unsignedEdges() : scalars[k].edges();
        if (r != null) {
          bounds[k] = new long[] {r.lo(), r.hi()};
          edges[k] = inside(edges[k], r);
        }
      }
    }
    Set<String> seen = new LinkedHashSet<>(pins);
    for (long[] row : InputGenerator.curated(edges, profile.maxCuratedPerTarget())) {
      List<Datum> args = new ArrayList<>(n);
      for (int k = 0; k < n; k++) {
        args.add(candidates.get(k) != null ? candidates.get(k).get((int) row[k]) : scalar(scalars[k], row[k]));
      }
      seen.add(ValueCodec.encodeInput(args));
    }
    int wanted = profile.randomPerMethod();
    int before = seen.size();
    int drawn = 0;
    for (int chunk = 0; seen.size() - before < wanted && drawn < 3 * wanted; chunk++) {
      int count = profile.fixedSeed() ? 3 * wanted - drawn : Math.min(CHUNK, 3 * wanted - drawn);
      Rng rng = new Rng(InputGenerator.seedFor(seed + chunk, methodId));
      for (int i = 0; i < count && seen.size() - before < wanted; i++) {
        List<Datum> args = new ArrayList<>(n);
        for (int k = 0; k < n; k++) {
          if (params.get(k) instanceof ValueType.Obj) {
            args.add(candidates.get(k).get(rng.nextInt(candidates.get(k).size())));
          } else if (gens[k] != null) {
            args.add(rng.chance(50) ? candidates.get(k).get(rng.nextInt(candidates.get(k).size())) : gens[k].random(rng));
          } else {
            long v = rng.chance(50) ? edges[k][rng.nextInt(edges[k].length)] : scalars[k].uniform(rng);
            args.add(scalar(scalars[k], bounds[k] == null ? v : InputGenerator.fold(v, bounds[k][0], bounds[k][1])));
          }
        }
        seen.add(ValueCodec.encodeInput(args));
      }
      drawn += count;
    }
    return List.copyOf(seen);
  }

  private static Value scalar(ScalarType type, long v) {
    return switch (type) {
      case BOOLEAN -> new Value.Bool(v != 0);
      case BYTE, SHORT, CHAR, INT -> new Value.Int((int) v);
      case LONG -> new Value.Long(v);
    };
  }

  /** The canonical input line of one row. */
  static String line(List<ScalarType> types, long[] row) {
    List<Value> args = new ArrayList<>(row.length);
    for (int k = 0; k < row.length; k++) {
      args.add(switch (types.get(k)) {
        case BOOLEAN -> new Value.Bool(row[k] != 0);
        case BYTE, SHORT, CHAR, INT -> new Value.Int((int) row[k]);
        case LONG -> new Value.Long(row[k]);
      });
    }
    return ValueCodec.encodeInput(args);
  }

  /** The edge values that lie in {@code r}, then {@code lo}, {@code lo + 1}, {@code hi - 1} and {@code hi}, each once. */
  static long[] inside(long[] edges, Range r) {
    Set<Long> out = new LinkedHashSet<>();
    for (long e : edges) {
      if (e >= r.lo() && e <= r.hi()) {
        out.add(e);
      }
    }
    out.add(r.lo());
    out.add(r.hi());
    if (r.lo() < r.hi()) {
      out.add(r.lo() + 1);
      out.add(r.hi() - 1);
    }
    return out.stream().mapToLong(Long::longValue).toArray();
  }

  private static boolean within(long[] row, long[][] bounds) {
    for (int k = 0; k < row.length; k++) {
      if (bounds[k] != null && (row[k] < bounds[k][0] || row[k] > bounds[k][1])) {
        return false;
      }
    }
    return true;
  }
}
