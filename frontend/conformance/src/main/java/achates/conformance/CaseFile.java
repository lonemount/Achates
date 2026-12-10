package achates.conformance;

import achates.verify.Profile;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashSet;
import java.util.List;
import java.util.Set;

/**
 * A valid case file. Rows are {@code long[]} over the axes of the operation: the operands, then the immediate
 * (docs/conformance-format.md section 3); a boolean is 0 or 1.
 *
 * <p>An axis of an array type holds its values in a <em>pool</em> ({@code pools.get(axis)}, each array once): the edge arrays first, then
 * the arrays that only a corner row names. In {@code lists}, {@code domains} and {@code rows} such an axis holds indexes into its pool
 * (so {@code lists.get(axis)} is {@code 0 … n-1} for the {@code n} edge arrays); {@link Rows} adds the random arrays to a copy of the pool.
 *
 * @param lists per axis, its values in priority order: {@code edge.<k>} per operand, then the immediate's list
 * @param domains per operand, its exhaustive domain; empty when the file has none
 * @param rows the explicit corner rows, in file order
 * @param pools per axis, the arrays of an axis of an array type (in the order above); an empty list for a scalar axis
 * @param uniform per operand, {@code {lo, hi}} that the uniform part of its random draws is folded into, or {@code null}
 */
public record CaseFile(String file, Op op, List<long[]> lists, List<long[]> domains, List<long[]> rows, List<List<achates.value.Datum>> pools,
    List<long[]> uniform) {

  /**
   * The smoke set (section 5): every corner row, then the edge diagonals, at most {@code cap} rows, each row once.
   */
  public List<long[]> smokeRows(int cap) {
    List<long[]> out = new ArrayList<>();
    Set<String> seen = new HashSet<>();
    for (long[] r : rows) {
      if (seen.add(Arrays.toString(r))) {
        out.add(r);
      }
    }
    int n = lists.stream().mapToInt(a -> a.length).max().orElse(0);
    for (int d = 0; d < n && out.size() < cap; d++) {
      for (int i = 0; i < n && out.size() < cap; i++) {
        long[] r = new long[lists.size()];
        for (int a = 0; a < r.length; a++) {
          long[] list = lists.get(a);
          r[a] = list[(int) (((long) i + (long) a * d) % list.length)];
        }
        if (seen.add(Arrays.toString(r))) {
          out.add(r);
        }
      }
    }
    return out;
  }

  /** {@link #smokeRows(int)} with the cap of the smoke profile. */
  public List<long[]> smokeRows() {
    return smokeRows(Profile.SMOKE.maxCuratedPerTarget());
  }

  /** The number of exhaustive rows (section 6); 0 when the file has no domains. */
  public long exhaustiveCount() {
    if (domains.isEmpty()) {
      return 0;
    }
    long n = 1;
    for (long[] d : domains) {
      n *= d.length;
    }
    if (op.immediate() != null) {
      n *= lists.get(lists.size() - 1).length;
    }
    return n;
  }

  /** The exhaustive rows in the order of section 6: operands by cross product (first slowest), then the immediate values. */
  public List<long[]> exhaustiveRows() {
    List<long[]> out = new ArrayList<>();
    if (domains.isEmpty()) {
      return out;
    }
    long[] imm = op.immediate() == null ? new long[] {0} : lists.get(lists.size() - 1);
    int k = domains.size();
    int[] idx = new int[k];
    boolean done = false;
    while (!done) {
      for (long m : imm) {
        long[] r = new long[lists.size()];
        for (int a = 0; a < k; a++) {
          r[a] = domains.get(a)[idx[a]];
        }
        if (op.immediate() != null) {
          r[k] = m;
        }
        out.add(r);
      }
      int a = k - 1;
      while (a >= 0 && ++idx[a] == domains.get(a).length) {
        idx[a--] = 0;
      }
      done = a < 0;
    }
    return out;
  }
}
