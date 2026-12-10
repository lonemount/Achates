package achates.diff;

import achates.value.Datum;
import achates.value.Value;
import achates.value.ValueType;
import achates.verify.InputGenerator;
import achates.verify.Rng;
import achates.verify.ScalarType;
import java.util.ArrayList;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Set;

/**
 * The values of one array parameter (PLAN §9.2): edge values first, arrays of length 0, 1, a few small sizes and one larger size.
 * {@link #candidates} is the curated list, in the order the differential tries them; {@link #random} draws one more from a stream.
 * Both depend only on the type, the options and the stream, so two runs give the same arrays.
 *
 * <p>Every array they make satisfies the words of {@code docs/promise/assumptions.md} section 5 for the parameter: there is no {@code null}
 * array and no {@code null} row unless {@code nullable}, which a caller sets only for a parameter whose manifest lacks {@code nonnull(p)}.
 * The IR's {@code nullableRoot} flag instead permits only a null root, preserving non-null rows under {@code nonnull(p)}.
 * Every element lies in the element range when there is one, and every innermost length lies in the length range when there is one
 * (docs/fixture-format.md section 9.2).
 */
final class ArrayInputs {
  /** The lengths of an innermost array: 0, 1, a few small sizes and one larger size. */
  static final int[] LENGTHS = {0, 1, 2, 3, 5, 8, 17};

  /** The lengths of an array of arrays. */
  static final int[] OUTER_LENGTHS = {0, 1, 2, 3};

  /** How many rows of a nested array are tried: the candidates of the row type, spread evenly. */
  private static final int ROW_CHOICES = 6;

  /** A random array is {@code null}, where that is allowed, with this probability in percent. */
  private static final int NULL_PERCENT = 10;

  private final ValueType.Array type;
  private final boolean nullable;
  private final boolean nullableRoot;
  private final ScalarType base;
  private final long[] edges;
  private final DiffInputs.Range elements;
  private final int[] lengths;

  /**
   * @param elements the range of every element, or {@code null}
   * @param lengths the range of every innermost length, or {@code null}
   */
  ArrayInputs(ValueType.Array type, boolean nullable, DiffInputs.Range elements, DiffInputs.Range lengths) {
    this(type, nullable, false, elements, lengths);
  }

  ArrayInputs(ValueType.Array type, boolean nullable, boolean nullableRoot, DiffInputs.Range elements, DiffInputs.Range lengths) {
    this.type = type;
    this.nullable = nullable;
    this.nullableRoot = nullableRoot;
    this.base = ScalarType.ofDescriptor(type.base().descriptor().charAt(0));
    this.elements = elements;
    this.edges = elements == null ? base.edges() : DiffInputs.inside(base.edges(), elements);
    this.lengths = lengths == null ? LENGTHS : lengthsInside(lengths);
  }

  /** The lengths of {@link #LENGTHS} inside {@code r}, then {@code lo}, {@code hi} and the lengths next to them, each once, in ascending order. */
  private static int[] lengthsInside(DiffInputs.Range r) {
    Set<Integer> out = new java.util.TreeSet<>();
    for (int l : LENGTHS) {
      if (l >= r.lo() && l <= r.hi()) {
        out.add(l);
      }
    }
    for (long l : new long[] {r.lo(), r.lo() + 1, r.hi() - 1, r.hi()}) {
      if (l >= Math.max(0, r.lo()) && l <= r.hi()) {
        out.add((int) l);
      }
    }
    return out.stream().mapToInt(Integer::intValue).toArray();
  }

  /** The curated arrays, most important first; the first is {@code null} when the parameter may be null. */
  List<Datum> candidates() {
    Set<Datum> out = new LinkedHashSet<>();
    if (nullable || nullableRoot) {
      out.add(Datum.NULL);
    }
    out.addAll(candidates(type));
    return List.copyOf(out);
  }

  private List<Datum> candidates(ValueType.Array t) {
    Set<Datum> out = new LinkedHashSet<>();
    if (!(t.element() instanceof ValueType.Array row)) {
      for (int length : lengths) {
        for (int pattern = 0; pattern < 5; pattern++) {
          out.add(flat(length, pattern));
        }
      }
      return List.copyOf(out);
    }
    List<Datum> rows = spread(candidates(row), ROW_CHOICES);
    for (int length : OUTER_LENGTHS) {
      out.add(rowsOf(rows, length, 0));
      out.add(rowsOf(rows, length, 2));
      out.add(rowsOf(List.of(rows.get(rows.size() - 1)), length, 0));
      if (nullable && length > 0) {
        out.add(withNullRow(rowsOf(rows, length, 0)));
        out.add(new Datum.Arr(java.util.Collections.nCopies(length, Datum.NULL)));
      }
    }
    return List.copyOf(out);
  }

  /** {@code count} of the items, spread evenly over the list, the first and the last among them. */
  private static List<Datum> spread(List<Datum> items, int count) {
    Set<Datum> out = new LinkedHashSet<>();
    for (int i = 0; i < count; i++) {
      out.add(items.get(count == 1 ? 0 : (int) ((long) i * (items.size() - 1) / (count - 1))));
    }
    return List.copyOf(out);
  }

  private static Datum rowsOf(List<Datum> rows, int length, int offset) {
    List<Datum> out = new ArrayList<>(length);
    for (int i = 0; i < length; i++) {
      out.add(rows.get((i + offset) % rows.size()));
    }
    return new Datum.Arr(out);
  }

  private static Datum withNullRow(Datum rows) {
    List<Datum> out = new ArrayList<>(((Datum.Arr) rows).elements());
    out.set(0, Datum.NULL);
    return new Datum.Arr(out);
  }

  /**
   * An innermost array of {@code length} elements by one of five patterns: the first edge value throughout; the edge values in order; every
   * third edge value from the second; an ascending and a descending ramp folded into the element range.
   */
  private Datum flat(int length, int pattern) {
    long lo = elements != null ? Math.max(elements.lo(), base.min()) : base.min();
    long hi = elements != null ? Math.min(elements.hi(), base.max()) : base.max();
    List<Datum> out = new ArrayList<>(length);
    for (int i = 0; i < length; i++) {
      long v = switch (pattern) {
        case 0 -> edges[0];
        case 1 -> edges[i % edges.length];
        case 2 -> edges[(int) ((3L * i + 1) % edges.length)];
        case 3 -> InputGenerator.fold(i - length / 2, lo, hi);
        default -> InputGenerator.fold(length - i, lo, hi);
      };
      out.add(element(v));
    }
    return new Datum.Arr(out);
  }

  /** One random array of the type. */
  Datum random(Rng rng) {
    return random(type, rng, true);
  }

  private Datum random(ValueType.Array t, Rng rng, boolean root) {
    if ((nullable || (root && nullableRoot)) && rng.chance(NULL_PERCENT)) {
      return Datum.NULL;
    }
    boolean innermost = !(t.element() instanceof ValueType.Array);
    int length = innermost ? lengths[rng.nextInt(lengths.length)] : OUTER_LENGTHS[rng.nextInt(OUTER_LENGTHS.length)];
    List<Datum> out = new ArrayList<>(length);
    for (int i = 0; i < length; i++) {
      if (!innermost) {
        out.add(random((ValueType.Array) t.element(), rng, false));
        continue;
      }
      long v = rng.chance(50) ? edges[rng.nextInt(edges.length)] : base.uniform(rng);
      if (elements != null) {
        v = InputGenerator.fold(v, elements.lo(), elements.hi());
      }
      out.add(element(v));
    }
    return new Datum.Arr(out);
  }

  private Datum element(long v) {
    return switch (base) {
      case BOOLEAN -> new Value.Bool(v != 0);
      case LONG -> new Value.Long(v);
      default -> new Value.Int((int) v);
    };
  }
}
