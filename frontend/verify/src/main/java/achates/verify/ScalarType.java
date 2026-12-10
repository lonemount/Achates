package achates.verify;

import java.util.ArrayList;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Set;

/**
 * The scalar parameter types (docs/value-format.md section 3), with their input domains. A value is held as a
 * {@code long}; a boolean is 0 or 1. {@code byte}, {@code short} and {@code char} (M3) are the integers of their own range.
 */
public enum ScalarType {
  BOOLEAN("boolean", 0, 1),
  BYTE("byte", Byte.MIN_VALUE, Byte.MAX_VALUE),
  SHORT("short", Short.MIN_VALUE, Short.MAX_VALUE),
  CHAR("char", 0, 65535),
  INT("int", Integer.MIN_VALUE, Integer.MAX_VALUE),
  LONG("long", Long.MIN_VALUE, Long.MAX_VALUE);

  private final String typeName;
  private final long min;
  private final long max;

  ScalarType(String typeName, long min, long max) {
    this.typeName = typeName;
    this.min = min;
    this.max = max;
  }

  public String typeName() {
    return typeName;
  }

  public long min() {
    return min;
  }

  public long max() {
    return max;
  }

  /** The type of a descriptor character ({@code Z}, {@code B}, {@code S}, {@code C}, {@code I} or {@code J}). */
  public static ScalarType ofDescriptor(char c) {
    return switch (c) {
      case 'Z' -> BOOLEAN;
      case 'B' -> BYTE;
      case 'S' -> SHORT;
      case 'C' -> CHAR;
      case 'I' -> INT;
      case 'J' -> LONG;
      default -> throw new IllegalArgumentException("not a scalar descriptor: " + c);
    };
  }

  /**
   * The curated edge values of this type, most important first (PLAN §9.2): 0, ±1, ±2, MIN, MAX and their neighbours,
   * 31/32/33/63/64, then the powers of two and their neighbours. The order is the priority: a profile that cuts the list
   * keeps the front. No value is repeated.
   */
  public long[] edges() {
    if (this == BOOLEAN) {
      return new long[] {0, 1};
    }
    Set<Long> out = new LinkedHashSet<>();
    long[] core = {0, 1, -1, 2, -2, min, max, min + 1, max - 1, 31, 32, 33, 63, 64, -31, -32, -33, -63, -64};
    for (long v : core) {
      add(out, v);
    }
    int bits = switch (this) {
      case BYTE -> 8;
      case SHORT, CHAR -> 16;
      case INT -> 32;
      default -> 64;
    };
    // Powers of two, around the byte, short and word boundaries first, then the rest.
    List<Integer> ks = new ArrayList<>(List.of(7, 8, 15, 16, bits - 1, bits - 2, 3, 4, 5, 6, 10, 12, 20, 24));
    if (this == LONG) {
      ks.addAll(List.of(31, 32, 30, 33));
    }
    for (int k = 2; k < bits; k++) {
      if (!ks.contains(k)) {
        ks.add(k);
      }
    }
    for (int k : ks) {
      if (k >= bits) {
        continue;
      }
      long p = 1L << k;
      add(out, p);
      add(out, p - 1);
      add(out, p + 1);
      add(out, -p);
      add(out, -p - 1);
      add(out, -p + 1);
    }
    long[] result = new long[out.size()];
    int i = 0;
    for (long v : out) {
      result[i++] = v;
    }
    return result;
  }

  private void add(Set<Long> out, long v) {
    if (v >= min && v <= max) { // wraps for LONG neighbours of MIN/MAX: those are already in the core
      out.add(v);
    }
  }

  /** KU4's unsigned boundary patterns, as signed descriptor carriers; ordinary edges follow. */
  public long[] unsignedEdges() {
    if (this == BOOLEAN || this == CHAR) throw new IllegalArgumentException("not an unsigned carrier: " + this);
    Set<Long> out = new LinkedHashSet<>();
    // MIN is 2^(w-1), MAX is 2^(w-1)-1, and -1 is 2^w-1, by their bits.
    for (long v : new long[] {0, 1, max, min, -1, 2, max - 1, min + 1, -2}) out.add(v);
    for (long v : edges()) out.add(v);
    return out.stream().mapToLong(Long::longValue).toArray();
  }

  /** A uniform value of this type. */
  public long uniform(Rng rng) {
    return switch (this) {
      case BOOLEAN -> rng.nextInt(2);
      case BYTE -> (byte) rng.nextInt();
      case SHORT -> (short) rng.nextInt();
      case CHAR -> rng.nextInt() & 0xFFFF;
      case INT -> rng.nextInt();
      case LONG -> rng.nextLong();
    };
  }
}
