package review;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.function.Function;
import java.util.function.Supplier;

/**
 * Probe P5 of review M5-T2a step 0 (docs/reviews/M5-T2a.md): what each of E1's 35 rows does on the pinned JDK at its edges. Not a
 * judged fixture (no marker): it is the reference that M5-T2a's text and M5-T2b's models follow (standing condition 2, "Behaviour":
 * the same outcome, the same exception class, the same writes into what it is given).
 *
 * <p>Each line is one call: the row, its arguments, its outcome (a value, or "throws" and the class), the arguments after the call
 * (so a write shows, and so does its absence), and for a result array whether it is a fresh object (not one of the arguments, and
 * not the result of an earlier call). tools/Probe2a.java runs this class in three JVMs (interpreted, C1, C2 with every row warmed
 * past the compile threshold, so that the intrinsics of HotSpot run instead of the bytecode) and requires the three outputs to be
 * equal (P5); expected/rows.txt pins the output. With {@code --warm N} each call is repeated N times on fresh arguments and any
 * change of its line is reported as CHANGED.
 *
 * <p>What it shows, for the text: every exceptional outcome comes before any write (no row writes part of an array and then
 * throws, for the six primitive element types); a null array throws NullPointerException before any index or size check, so a
 * check.nonnull of each array operand before the call reproduces the JVM's order; System.arraycopy throws
 * ArrayIndexOutOfBoundsException (not IndexOutOfBoundsException) and ArrayStoreException for two different primitive element types;
 * Arrays.fill(a, from, to, v) checks from &gt; to (IllegalArgumentException) before from &lt; 0 and to &gt; length
 * (ArrayIndexOutOfBoundsException); Arrays.copyOf throws NegativeArraySizeException for a negative length and returns a fresh array
 * for every length, the same length included (the pinned JDK clones). A reference arraycopy that fails half way leaves a partial
 * write (the rows E2 does not link).
 */
public final class Rows {
  private static int warm = 1;
  private static final List<Object> RESULTS = new ArrayList<>();

  private Rows() {}

  public static void main(String[] args) {
    if (args.length == 2 && args[0].equals("--warm")) {
      warm = Integer.parseInt(args[1]);
    }
    ints();
    longs();
    maths();
    arraycopy();
    fills();
    fills4();
    copyOfs();
    oom();
  }

  // ---------------------------------------------------------------- the int and long rows

  private static final int[] INTS = {0, 1, -1, 2, Integer.MIN_VALUE, Integer.MAX_VALUE, 0x55555555, 0x00010000, 0x12345678};
  private static final long[] LONGS = {0L, 1L, -1L, Long.MIN_VALUE, Long.MAX_VALUE, 0x5555555555555555L, 0x0000000100000000L,
      0x123456789abcdef0L};
  private static final int[] DISTANCES = {0, 1, 31, 32, 33, 63, 64, 65, -1, -32, Integer.MIN_VALUE, Integer.MAX_VALUE};

  private static void ints() {
    for (int x : INTS) {
      call("java/lang/Integer#bitCount(I)I", "" + x, () -> new Object[] {x}, a -> Integer.bitCount((Integer) a[0]));
    }
    for (int x : INTS) {
      call("java/lang/Integer#numberOfLeadingZeros(I)I", "" + x, () -> new Object[] {x}, a -> Integer.numberOfLeadingZeros((Integer) a[0]));
    }
    for (int x : INTS) {
      call("java/lang/Integer#numberOfTrailingZeros(I)I", "" + x, () -> new Object[] {x}, a -> Integer.numberOfTrailingZeros((Integer) a[0]));
    }
    for (int x : new int[] {1, Integer.MIN_VALUE, 0x12345678}) {
      for (int d : DISTANCES) {
        call("java/lang/Integer#rotateLeft(II)I", x + ", " + d, () -> new Object[] {x, d}, a -> Integer.rotateLeft((Integer) a[0], (Integer) a[1]));
        call("java/lang/Integer#rotateRight(II)I", x + ", " + d, () -> new Object[] {x, d}, a -> Integer.rotateRight((Integer) a[0], (Integer) a[1]));
      }
    }
  }

  private static void longs() {
    for (long x : LONGS) {
      call("java/lang/Long#bitCount(J)I", "" + x, () -> new Object[] {x}, a -> Long.bitCount((Long) a[0]));
    }
    for (long x : LONGS) {
      call("java/lang/Long#numberOfLeadingZeros(J)I", "" + x, () -> new Object[] {x}, a -> Long.numberOfLeadingZeros((Long) a[0]));
    }
    for (long x : LONGS) {
      call("java/lang/Long#numberOfTrailingZeros(J)I", "" + x, () -> new Object[] {x}, a -> Long.numberOfTrailingZeros((Long) a[0]));
    }
    for (long x : new long[] {1L, Long.MIN_VALUE, 0x123456789abcdef0L}) {
      for (int d : DISTANCES) {
        call("java/lang/Long#rotateLeft(JI)J", x + ", " + d, () -> new Object[] {x, d}, a -> Long.rotateLeft((Long) a[0], (Integer) a[1]));
        call("java/lang/Long#rotateRight(JI)J", x + ", " + d, () -> new Object[] {x, d}, a -> Long.rotateRight((Long) a[0], (Integer) a[1]));
      }
    }
  }

  private static void maths() {
    for (int x : INTS) {
      call("java/lang/Math#abs(I)I", "" + x, () -> new Object[] {x}, a -> Math.abs((Integer) a[0]));
    }
    for (long x : LONGS) {
      call("java/lang/Math#abs(J)J", "" + x, () -> new Object[] {x}, a -> Math.abs((Long) a[0]));
    }
    int[] is = {Integer.MIN_VALUE, -1, 0, 1, Integer.MAX_VALUE};
    long[] ls = {Long.MIN_VALUE, -1L, 0L, 1L, Long.MAX_VALUE};
    for (int x : is) {
      for (int y : is) {
        call("java/lang/Math#min(II)I", x + ", " + y, () -> new Object[] {x, y}, a -> Math.min((Integer) a[0], (Integer) a[1]));
        call("java/lang/Math#max(II)I", x + ", " + y, () -> new Object[] {x, y}, a -> Math.max((Integer) a[0], (Integer) a[1]));
      }
    }
    for (long x : ls) {
      for (long y : ls) {
        call("java/lang/Math#min(JJ)J", x + ", " + y, () -> new Object[] {x, y}, a -> Math.min((Long) a[0], (Long) a[1]));
        call("java/lang/Math#max(JJ)J", x + ", " + y, () -> new Object[] {x, y}, a -> Math.max((Long) a[0], (Long) a[1]));
      }
    }
  }

  // ---------------------------------------------------------------- System.arraycopy

  private static final String COPY = "java/lang/System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V";

  /** One arraycopy over two fresh arrays a and b: src and dst name them ("a", "b", "null"), and "a" twice is one array. */
  private static void copy(String type, String src, int sp, String dst, int dp, int len) {
    call(COPY, src + ", " + sp + ", " + dst + ", " + dp + ", " + len + " (" + type + ")",
        () -> new Object[] {base(type, 1), base(type, 10)}, x -> {
          System.arraycopy(pick(src, x[0], x[1]), sp, pick(dst, x[0], x[1]), dp, len);
          return null;
        });
  }

  private static Object pick(String name, Object a, Object b) {
    return switch (name) {
      case "a" -> a;
      case "b" -> b;
      default -> null;
    };
  }

  private static void arraycopy() {
    String t = "[I";
    copy(t, "a", 0, "b", 0, 5);
    copy(t, "a", 0, "a", 1, 4);
    copy(t, "a", 1, "a", 0, 4);
    copy(t, "a", 2, "a", 2, 3);
    copy(t, "a", 5, "b", 5, 0);
    copy(t, "a", 6, "b", 0, 0);
    copy(t, "a", 0, "b", 6, 0);
    copy(t, "a", -1, "b", 0, 1);
    copy(t, "a", 0, "b", -1, 1);
    copy(t, "a", 0, "b", 0, -1);
    copy(t, "a", 1, "b", 0, Integer.MAX_VALUE);
    copy(t, "a", Integer.MAX_VALUE, "b", 0, 1);
    copy(t, "a", 4, "b", 0, 2);
    copy(t, "a", 0, "b", 4, 2);
    copy(t, "null", 0, "b", 0, 1);
    copy(t, "a", 0, "null", 0, 1);
    copy(t, "null", -1, "b", 0, 1);
    copy(t, "a", -1, "null", 0, 1);
    copy(t, "null", 0, "null", 0, -1);
    for (String u : List.of("[J", "[B", "[S", "[C", "[Z")) {
      copy(u, "a", 0, "a", 1, 4);
      copy(u, "a", 1, "a", 0, 4);
      copy(u, "a", 4, "b", 0, 2);
      copy(u, "null", 0, "b", 0, 1);
    }
    // Two different primitive element types, and an array of arrays: not linked by E2; the JVM's answer.
    call(COPY, "int[] into long[] (not linked)", () -> new Object[] {new int[] {1, 2}, new long[2]},
        x -> { System.arraycopy(x[0], 0, x[1], 0, 2); return null; });
    call(COPY, "boolean[] into byte[] (not linked)", () -> new Object[] {new boolean[] {true}, new byte[1]},
        x -> { System.arraycopy(x[0], 0, x[1], 0, 1); return null; });
    call(COPY, "int[] into int[][] (not linked)", () -> new Object[] {new int[] {1}, new int[1][]},
        x -> { System.arraycopy(x[0], 0, x[1], 0, 1); return null; });
    // A reference arraycopy fails half way and leaves a partial write: the reason E2 links only the six primitive types.
    call(COPY, "Object[]{1,\"x\",3} into Integer[3] (not linked)", () -> new Object[] {new Object[] {1, "x", 3}, new Integer[3]},
        x -> { System.arraycopy(x[0], 0, x[1], 0, 3); return null; });
  }

  // ---------------------------------------------------------------- Arrays.fill

  private static void fills() {
    for (String t : List.of("[I", "[J", "[B", "[S", "[C", "[Z")) {
      String row = "java/util/Arrays#fill(" + t + t.substring(1) + ")V";
      for (int n : new int[] {0, 3}) {
        call(row, "len " + n, () -> new Object[] {base(t, 1, n)}, x -> { fill2(t, x[0]); return null; });
      }
      call(row, "null", () -> new Object[] {null}, x -> { fill2(t, x[0]); return null; });
    }
  }

  private static void fill2(String t, Object a) {
    switch (t) {
      case "[I" -> Arrays.fill((int[]) a, -7);
      case "[J" -> Arrays.fill((long[]) a, -7L);
      case "[B" -> Arrays.fill((byte[]) a, (byte) -128);
      case "[S" -> Arrays.fill((short[]) a, Short.MIN_VALUE);
      case "[C" -> Arrays.fill((char[]) a, Character.MAX_VALUE);
      default -> Arrays.fill((boolean[]) a, true);
    }
  }

  private static void fills4() {
    int[][] ranges = {{0, 3}, {1, 2}, {1, 1}, {3, 3}, {0, 0}, {2, 1}, {5, 3}, {-1, 0}, {-2, -1}, {0, 4}, {4, 4},
        {Integer.MIN_VALUE, Integer.MAX_VALUE}, {Integer.MAX_VALUE, Integer.MIN_VALUE}};
    for (String t : List.of("[I", "[J", "[B", "[S", "[C", "[Z")) {
      String row = "java/util/Arrays#fill(" + t + "II" + t.substring(1) + ")V";
      for (int[] r : ranges) {
        call(row, "len 3, " + r[0] + ", " + r[1], () -> new Object[] {base(t, 1, 3)}, x -> { fill4(t, x[0], r[0], r[1]); return null; });
      }
      call(row, "null, 0, 1", () -> new Object[] {null}, x -> { fill4(t, x[0], 0, 1); return null; });
      call(row, "null, 2, 1", () -> new Object[] {null}, x -> { fill4(t, x[0], 2, 1); return null; });
    }
  }

  private static void fill4(String t, Object a, int from, int to) {
    switch (t) {
      case "[I" -> Arrays.fill((int[]) a, from, to, -7);
      case "[J" -> Arrays.fill((long[]) a, from, to, -7L);
      case "[B" -> Arrays.fill((byte[]) a, from, to, (byte) -128);
      case "[S" -> Arrays.fill((short[]) a, from, to, Short.MIN_VALUE);
      case "[C" -> Arrays.fill((char[]) a, from, to, Character.MAX_VALUE);
      default -> Arrays.fill((boolean[]) a, from, to, true);
    }
  }

  // ---------------------------------------------------------------- Arrays.copyOf

  private static void copyOfs() {
    for (String t : List.of("[I", "[J", "[B", "[S", "[C", "[Z")) {
      String row = "java/util/Arrays#copyOf(" + t + "I)" + t;
      for (int n : new int[] {5, 1, 3, 0, -1, Integer.MIN_VALUE}) {
        call(row, "len 3, " + n, () -> new Object[] {base(t, 1, 3)}, x -> copyOf(t, x[0], n));
      }
      call(row, "len 0, 0", () -> new Object[] {base(t, 1, 0)}, x -> copyOf(t, x[0], 0));
      call(row, "null, 1", () -> new Object[] {null}, x -> copyOf(t, x[0], 1));
      call(row, "null, -1", () -> new Object[] {null}, x -> copyOf(t, x[0], -1));
    }
  }

  private static Object copyOf(String t, Object a, int n) {
    return switch (t) {
      case "[I" -> Arrays.copyOf((int[]) a, n);
      case "[J" -> Arrays.copyOf((long[]) a, n);
      case "[B" -> Arrays.copyOf((byte[]) a, n);
      case "[S" -> Arrays.copyOf((short[]) a, n);
      case "[C" -> Arrays.copyOf((char[]) a, n);
      default -> Arrays.copyOf((boolean[]) a, n);
    };
  }

  /** A length beyond HotSpot's largest array: OutOfMemoryError whatever the heap (no_oom's word, not the heap's limit). */
  private static void oom() {
    int saved = warm;
    warm = 1;
    call("java/util/Arrays#copyOf([II)[I", "len 3, 2147483647", () -> new Object[] {base("[I", 1, 3)}, x -> copyOf("[I", x[0], Integer.MAX_VALUE));
    warm = saved;
  }

  // ---------------------------------------------------------------- the driver

  private static Object base(String type, int start) {
    return base(type, start, 5);
  }

  /** A fresh array of the type with the values start, start + 1, ... (booleans alternate, starting true). */
  private static Object base(String type, int start, int n) {
    switch (type) {
      case "[I": { int[] a = new int[n]; for (int i = 0; i < n; i++) a[i] = start + i; return a; }
      case "[J": { long[] a = new long[n]; for (int i = 0; i < n; i++) a[i] = start + i; return a; }
      case "[B": { byte[] a = new byte[n]; for (int i = 0; i < n; i++) a[i] = (byte) (start + i); return a; }
      case "[S": { short[] a = new short[n]; for (int i = 0; i < n; i++) a[i] = (short) (start + i); return a; }
      case "[C": { char[] a = new char[n]; for (int i = 0; i < n; i++) a[i] = (char) ('a' + start + i); return a; }
      default: { boolean[] a = new boolean[n]; for (int i = 0; i < n; i++) a[i] = (start + i) % 2 == 1; return a; }
    }
  }

  private static void call(String row, String in, Supplier<Object[]> args, Function<Object[], Object> f) {
    String first = null;
    for (int i = 0; i < warm; i++) {
      Object[] a = args.get();
      String line;
      try {
        Object r = f.apply(a);
        line = "-> " + render(r) + fresh(r, a);
      } catch (OutOfMemoryError e) {
        line = "throws " + e.getClass().getName() + " (\"" + e.getMessage() + "\")";
      } catch (RuntimeException e) {
        line = "throws " + e.getClass().getName();
      }
      line += "; after: " + renderArgs(a);
      if (first == null) {
        first = line;
      } else if (!line.equals(first)) {
        System.out.println(row + " (" + in + ") CHANGED at call " + i + ": " + line);
        first = line;
      }
    }
    System.out.println(row + " (" + in + ") " + first);
  }

  private static String fresh(Object r, Object[] a) {
    if (r == null || !r.getClass().isArray()) {
      return "";
    }
    for (Object x : a) {
      if (x == r) {
        return " (an argument, not fresh)";
      }
    }
    for (Object x : RESULTS) {
      if (x == r) {
        return " (an earlier result, not fresh)";
      }
    }
    if (RESULTS.size() < 64) {
      RESULTS.add(r);
    }
    return " (fresh)";
  }

  private static String renderArgs(Object[] a) {
    StringBuilder s = new StringBuilder();
    for (Object x : a) {
      if (x == null || x.getClass().isArray()) {
        s.append(s.length() == 0 ? "" : " ").append(render(x));
      }
    }
    return s.length() == 0 ? "no array" : s.toString();
  }

  private static String render(Object r) {
    if (r == null) {
      return "null";
    }
    if (r instanceof int[] x) return "[I" + Arrays.toString(x);
    if (r instanceof long[] x) return "[J" + Arrays.toString(x);
    if (r instanceof byte[] x) return "[B" + Arrays.toString(x);
    if (r instanceof short[] x) return "[S" + Arrays.toString(x);
    if (r instanceof char[] x) {
      // as numbers: a char array that copyOf grows holds U+0000, which is no text
      int[] n = new int[x.length];
      for (int i = 0; i < x.length; i++) n[i] = x[i];
      return "[C" + Arrays.toString(n);
    }
    if (r instanceof boolean[] x) return "[Z" + Arrays.toString(x);
    if (r instanceof Object[] x) return x.getClass().getComponentType().getSimpleName() + Arrays.deepToString(x);
    return r.toString();
  }
}
