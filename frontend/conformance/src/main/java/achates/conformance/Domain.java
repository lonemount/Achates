package achates.conformance;

import java.math.BigInteger;
import java.util.ArrayList;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Set;

/** The exhaustive domain of one operand (docs/conformance-format.md section 6). */
public final class Domain {
  private Domain() {}

  /** The most exhaustive rows one operation may have, immediates included. */
  public static final long MAX_ROWS = 1L << 17;

  private static final long[] SHIFT_COUNTS = {
    64, 65, 127, 128, 255, 256, -1, -2, -31, -32, -33, -63, -64, -65, Integer.MIN_VALUE, Integer.MAX_VALUE};

  /** A problem in a domain text. */
  public static final class DomainException extends Exception {
    private static final long serialVersionUID = 1L;
    private final String rule;

    DomainException(String rule, String message) {
      super(message);
      this.rule = rule;
    }

    public String rule() {
      return rule;
    }
  }

  /** {@link #parse(String, Ty, long[])} for an operand that has no edge list to name (the part {@code edge} is then an error). */
  public static long[] parse(String text, Ty type) throws DomainException {
    return parse(text, type, null);
  }

  /**
   * The values of {@code text} (parts separated by commas) for an operand of type {@code type}, in order, each once. {@code edge} is the
   * values of the operand's {@code edge.<k>} list (for an array type, the indexes of its pool): the part {@code edge} stands for all of them.
   */
  public static long[] parse(String text, Ty type, long[] edge) throws DomainException {
    Set<Long> values = new LinkedHashSet<>();
    BigInteger total = BigInteger.ZERO;
    for (String raw : text.split(",", -1)) {
      String part = raw.trim();
      if (part.isEmpty()) {
        throw new DomainException("bad-token", "empty part in the domain '" + text + "'");
      }
      long[] lohi = part.equals("edge") ? new long[] {0, Math.max(edge == null ? 0 : edge.length, 1) - 1} : bounds(part, type);
      if (part.equals("edge") && edge == null) {
        throw new DomainException("domain-type", "the part 'edge' needs the edge list of the operand");
      }
      BigInteger size = BigInteger.valueOf(lohi[1]).subtract(BigInteger.valueOf(lohi[0])).add(BigInteger.ONE);
      if (part.equals("shift-counts")) {
        size = BigInteger.valueOf(64 + SHIFT_COUNTS.length);
      }
      if (part.equals("edge")) {
        size = BigInteger.valueOf(edge.length);
      }
      total = total.add(size);
      if (total.compareTo(BigInteger.valueOf(MAX_ROWS)) > 0) {
        throw new DomainException("domain-size", "the domain has more than " + MAX_ROWS + " values");
      }
      List<Long> part2 = new ArrayList<>();
      if (part.equals("edge")) {
        for (long v : edge) {
          part2.add(v);
        }
      } else if (part.equals("shift-counts")) {
        for (long v = 0; v < 64; v++) {
          part2.add(v);
        }
        for (long v : SHIFT_COUNTS) {
          part2.add(v);
        }
      } else {
        for (long v = lohi[0]; ; v++) {
          part2.add(v);
          if (v == lohi[1]) {
            break;
          }
        }
      }
      for (long v : part2) {
        if (!values.add(v)) {
          throw new DomainException("duplicate-value", "the value " + v + " is in the domain '" + text + "' twice");
        }
      }
    }
    return values.stream().mapToLong(Long::longValue).toArray();
  }

  /** The inclusive bounds of a part; for {@code shift-counts} only the type is checked. */
  private static long[] bounds(String part, Ty type) throws DomainException {
    if (type.isArray()) {
      throw new DomainException("domain-type", "an array operand takes only the domain 'edge' (all of its edge arrays), not '" + part + "'");
    }
    if (type == Ty.BOOLEAN) {
      if (part.equals("bool")) {
        return new long[] {0, 1};
      }
      throw new DomainException("domain-type", "a boolean operand takes only the domain 'bool', not '" + part + "'");
    }
    long[] b =
        switch (part) {
          case "byte" -> new long[] {Byte.MIN_VALUE, Byte.MAX_VALUE};
          case "short" -> new long[] {Short.MIN_VALUE, Short.MAX_VALUE};
          case "char" -> new long[] {Character.MIN_VALUE, Character.MAX_VALUE};
          case "shift-counts" -> {
            if (type != Ty.INT && type != Ty.LONG) {
              throw new DomainException("domain-type", "'shift-counts' holds ints beyond the range of " + type.typeName());
            }
            yield new long[] {0, 63};
          }
          case "bool" -> throw new DomainException("domain-type", "'bool' is the domain of a boolean operand, not of " + type.typeName());
          default -> range(part, type);
        };
    if (b[0] < type.min() || b[1] > type.max()) {
      throw new DomainException("domain-type", "the part '" + part + "' has values outside the range of " + type.typeName());
    }
    return b;
  }

  static long[] range(String part, Ty type) throws DomainException {
    String[] ends = part.contains("..") ? part.split("\\.\\.", -1) : new String[] {part, part};
    if (ends.length != 2) {
      throw new DomainException("bad-token", "'" + part + "' is not a domain (byte, short, char, bool, shift-counts, <lo>..<hi> or <n>)");
    }
    long lo = endpoint(ends[0], part, type);
    long hi = endpoint(ends[1], part, type);
    if (lo > hi) {
      throw new DomainException("bad-token", "'" + part + "' is an empty range");
    }
    return new long[] {lo, hi};
  }

  private static long endpoint(String s, String part, Ty type) throws DomainException {
    if (!s.matches("0|-?[1-9][0-9]*")) {
      throw new DomainException("bad-token", "'" + part + "' is not a domain (byte, short, char, bool, shift-counts, <lo>..<hi> or <n>)");
    }
    BigInteger b = new BigInteger(s);
    if (b.compareTo(BigInteger.valueOf(type.min())) < 0 || b.compareTo(BigInteger.valueOf(type.max())) > 0) {
      throw new DomainException("out-of-range", s + " is outside the range of " + type.typeName());
    }
    return b.longValueExact();
  }
}
