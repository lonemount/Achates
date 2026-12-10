import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStreamReader;
import java.io.PrintStream;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.SplittableRandom;

/**
 * Review M5-T2b: the pinned JVM's answers for the 29 JDK models of {@code lean/AchatesExec/Jdk}
 * ({@code docs/naming.md}, "JDK models (M5)"; {@code docs/ir-spec.md} 7.2), with
 * {@code System.arraycopy} at its six element types.
 *
 * <pre>
 *   java Jdk2b cases &lt;seed&gt; &lt;random cases per op&gt; &lt;keep %&gt;
 *                                                       the cases, one a line, on stdout (edge values first); keep: the
 *                                                       percentage of arraycopy's grid of edge positions and counts that
 *                                                       is written (100 under --deep; every legal one-array call of an
 *                                                       array of at most 3 elements is always written)
 *   java Jdk2b run &lt;cases file&gt; [warm]                  each case on this JVM: "&lt;case&gt; =&gt; &lt;answer&gt;"; warm: each call
 *                                                       site runs 20000 times first, so the JIT compiles it
 * </pre>
 *
 * A case is {@code <op> <args>}: ints and longs in signed decimal, a {@code char} as its code, a {@code boolean} as
 * {@code true}/{@code false}, an array as {@code [e,e,...]}, {@code null}, and for arraycopy's destination {@code same}: the
 * source array itself (one array, the equal-path call of ownership 5.2). An answer is {@code ok <value>}, {@code ok <array>}
 * (arraycopy: the destination after the call; fill: the array after it; copyOf: the result) or {@code throws <class> <
 * <superclass> < ...} up to {@code java.lang.Object}, the chain {@code JExn} records. {@code run} also checks two claims
 * of IR 7.2 and ownership 5.2 on this JVM and prints them as {@code check} lines: every exception of arraycopy, fill and
 * copyOf leaves every argument array as it was (the exception comes before any write), and copyOf's result is a new array
 * at every length, the same length and zero included. A {@code check} line that does not end in {@code ok} is a failure.
 */
public final class Jdk2b {
  private Jdk2b() {}

  static final String[] TYPES = {"i", "j", "b", "s", "c", "z"};

  public static void main(String[] args) throws IOException {
    PrintStream out = new PrintStream(System.out, false, StandardCharsets.UTF_8);
    switch (args[0]) {
      case "cases" -> cases(out, Long.parseLong(args[1]), Integer.parseInt(args[2]), Integer.parseInt(args[3]));
      case "run" -> run(out, Files.readAllLines(Path.of(args[1]), StandardCharsets.UTF_8), args.length > 2 && args[2].equals("warm"));
      default -> throw new IllegalArgumentException(args[0]);
    }
    out.flush();
  }

  // ---------------------------------------------------------------- the cases

  static final int[] EDGE_I = {0, 1, -1, 2, -2, 3, 5, 7, 31, 32, 33, 63, 64, 65, 127, 128, 255, 256, 32767, 32768, 65535, 65536,
      Integer.MIN_VALUE, Integer.MAX_VALUE, Integer.MIN_VALUE + 1, Integer.MAX_VALUE - 1, 0x55555555, 0xAAAAAAAA, 0x80000001,
      0x7FFFFFFE, 0x0F0F0F0F, 0xF0F0F0F0, 0x00010000, 0xFFFF0000, 1000000007, -1000000007, 0x12345678};
  static final long[] EDGE_J = {0L, 1L, -1L, 2L, -2L, 31L, 32L, 63L, 64L, 65L, Long.MIN_VALUE, Long.MAX_VALUE, Long.MIN_VALUE + 1,
      Long.MAX_VALUE - 1, 0x5555555555555555L, 0xAAAAAAAAAAAAAAAAL, 0x8000000000000001L, 0x00000000FFFFFFFFL, 0xFFFFFFFF00000000L,
      0x0000000100000000L, 0x0000000080000000L, Integer.MIN_VALUE, Integer.MAX_VALUE, 0x123456789ABCDEF0L, 1000000000000L};
  static final int[] DIST = {0, 1, 2, 31, 32, 33, 63, 64, 65, 127, 128, -1, -2, -31, -32, -33, -63, -64, -65, Integer.MIN_VALUE,
      Integer.MAX_VALUE, Integer.MIN_VALUE + 1, 1000000007};

  static void cases(PrintStream out, long seed, int perOp, int keep) {
    SplittableRandom r = new SplittableRandom(seed);
    List<String> l = new ArrayList<>();
    // the scalar models: every edge value (pairs of edges for min/max, value x distance for the rotations), then random ones
    for (int a : EDGE_I) { l.add("abs_i " + a); l.add("integer_nlz " + a); l.add("integer_ntz " + a); l.add("integer_bitcount " + a); }
    for (long a : EDGE_J) { l.add("abs_j " + a); l.add("long_nlz " + a); l.add("long_ntz " + a); l.add("long_bitcount " + a); }
    for (int k = 0; k < 64; k++) { long x = 1L << k; l.add("long_nlz " + x); l.add("long_ntz " + x); l.add("long_bitcount " + x); l.add("long_nlz " + (x - 1)); l.add("long_ntz " + (-x)); }
    for (int k = 0; k < 32; k++) { int x = 1 << k; l.add("integer_nlz " + x); l.add("integer_ntz " + x); l.add("integer_bitcount " + x); l.add("integer_nlz " + (x - 1)); l.add("integer_ntz " + (-x)); }
    for (int a : EDGE_I) for (int b : EDGE_I) if (r.nextInt(4) == 0 || a == b) { l.add("min_i " + a + " " + b); l.add("max_i " + a + " " + b); }
    for (long a : EDGE_J) for (long b : EDGE_J) if (r.nextInt(3) == 0 || a == b) { l.add("min_j " + a + " " + b); l.add("max_j " + a + " " + b); }
    for (int d : DIST) {
      for (int a : new int[] {1, 0x80000001, 0x12345678, -1, 0, Integer.MIN_VALUE}) { l.add("integer_rotl " + a + " " + d); l.add("integer_rotr " + a + " " + d); }
      for (long a : new long[] {1L, 0x8000000000000001L, 0x123456789ABCDEF0L, -1L, 0L, Long.MIN_VALUE, 0x00000000FFFFFFFFL}) { l.add("long_rotl " + a + " " + d); l.add("long_rotr " + a + " " + d); }
    }
    for (int k = 0; k < perOp; k++) {
      int a = r.nextInt(), b = r.nextInt(), d = r.nextInt(5) == 0 ? r.nextInt() : r.nextInt(-200, 200);
      long x = r.nextLong(), y = r.nextLong();
      l.add("abs_i " + a); l.add("abs_j " + x); l.add("min_i " + a + " " + b); l.add("max_i " + a + " " + b);
      l.add("min_j " + x + " " + y); l.add("max_j " + x + " " + y);
      l.add("integer_nlz " + (a >>> r.nextInt(32))); l.add("integer_ntz " + (a << r.nextInt(32))); l.add("integer_bitcount " + a);
      l.add("long_nlz " + (x >>> r.nextInt(64))); l.add("long_ntz " + (x << r.nextInt(64))); l.add("long_bitcount " + x);
      l.add("integer_rotl " + a + " " + d); l.add("integer_rotr " + a + " " + d); l.add("long_rotl " + x + " " + d); l.add("long_rotr " + x + " " + d);
    }
    // the array models, at each of the six element types
    for (String t : TYPES) {
      // arraycopy: lengths 0 to 5 for both arrays, positions and counts at and around the edges, nulls, the one-array call
      int[] lens = {0, 1, 2, 3, 5};
      for (int sl : lens) for (int dl : lens) {
        int[] pos = {-1, 0, 1, Math.max(0, sl - 1), sl, sl + 1, Integer.MIN_VALUE, Integer.MAX_VALUE};
        int[] dps = {-1, 0, 1, Math.max(0, dl - 1), dl, dl + 1, Integer.MIN_VALUE, Integer.MAX_VALUE};
        int[] ns = {-1, 0, 1, 2, Math.min(sl, dl), Math.max(sl, dl), Integer.MIN_VALUE, Integer.MAX_VALUE, Integer.MAX_VALUE - 1};
        for (int sp : pos) for (int dp : dps) for (int n : ns) {
          if (r.nextInt(100) >= keep) continue;
          if (r.nextInt(12) != 0 && !(sp >= 0 && dp >= 0 && n >= 0 && sp <= sl && dp <= dl && n <= sl && n <= dl)) continue;
          if (r.nextInt(3) != 0 && (sp < 0 || dp < 0 || n < 0)) continue;
          l.add("arraycopy_" + t + " " + array(r, t, sl) + " " + sp + " " + array(r, t, dl) + " " + dp + " " + n);
        }
        if (sl == dl) {   // one array: every legal (sp, dp, n), and illegal ones around them
          for (int sp = -1; sp <= sl + 1; sp++) for (int dp = -1; dp <= sl + 1; dp++) for (int n = -1; n <= sl + 1; n++) {
            boolean legal = sp >= 0 && dp >= 0 && n >= 0 && sp + n <= sl && dp + n <= sl;
            if (!(legal && sl <= 3) && r.nextInt(100) >= keep) continue;
            if (legal || r.nextInt(4) == 0) l.add("arraycopy_" + t + " " + array(r, t, sl) + " " + sp + " same " + dp + " " + n);
          }
          l.add("arraycopy_" + t + " " + array(r, t, sl) + " 1 same 0 " + Integer.MAX_VALUE);
          l.add("arraycopy_" + t + " " + array(r, t, sl) + " " + Integer.MAX_VALUE + " same 1 1");
        }
      }
      for (String src : new String[] {"null", array(r, t, 2)}) for (String dst : new String[] {"null", array(r, t, 2)}) {
        if (!src.equals("null") && !dst.equals("null")) continue;
        for (int[] spn : new int[][] {{0, 0, 0}, {-1, -1, -1}, {5, 5, 5}, {0, 0, Integer.MIN_VALUE}, {Integer.MAX_VALUE, 0, 1}}) {
          l.add("arraycopy_" + t + " " + src + " " + spn[0] + " " + dst + " " + spn[1] + " " + spn[2]);
        }
      }
      for (int k = 0; k < perOp; k++) {
        int sl = r.nextInt(9), dl = r.nextInt(9);
        int sp = r.nextInt(-2, sl + 3), dp = r.nextInt(-2, dl + 3), n = r.nextInt(-2, Math.max(sl, dl) + 3);
        l.add("arraycopy_" + t + " " + array(r, t, sl) + " " + sp + " " + (r.nextInt(3) == 0 ? "same" : array(r, t, dl)) + " " + dp + " " + n);
      }
      // fill: the empty array, null, the edge values of the element type, random arrays
      l.add("fill_" + t + " null " + value(r, t, true));
      l.add("fill_" + t + " [] " + value(r, t, true));
      for (int k = 0; k < 12; k++) l.add("fill_" + t + " " + array(r, t, k % 7) + " " + value(r, t, k < 8));
      for (int k = 0; k < perOp / 4; k++) l.add("fill_" + t + " " + array(r, t, r.nextInt(9)) + " " + value(r, t, false));
      // copyOf: null before a negative length, every length around the old one, MIN, never a length the VM cannot allocate
      for (int n : new int[] {-1, Integer.MIN_VALUE, 0, 3}) l.add("copyOf_" + t + " null " + n);
      for (int len = 0; len <= 5; len++) {
        for (int n : new int[] {-1, -2, Integer.MIN_VALUE, 0, 1, Math.max(0, len - 1), len, len + 1, len + 2, len + 9}) l.add("copyOf_" + t + " " + array(r, t, len) + " " + n);
      }
      for (int k = 0; k < perOp / 4; k++) l.add("copyOf_" + t + " " + array(r, t, r.nextInt(9)) + " " + r.nextInt(-3, 13));
    }
    for (String s : l) out.println(s);
  }

  static String array(SplittableRandom r, String t, int n) {
    StringBuilder b = new StringBuilder("[");
    for (int i = 0; i < n; i++) { if (i > 0) b.append(','); b.append(value(r, t, r.nextInt(3) == 0)); }
    return b.append(']').toString();
  }

  static String value(SplittableRandom r, String t, boolean edge) {
    return switch (t) {
      case "i" -> String.valueOf(edge ? EDGE_I[r.nextInt(EDGE_I.length)] : r.nextInt());
      case "j" -> String.valueOf(edge ? EDGE_J[r.nextInt(EDGE_J.length)] : r.nextLong());
      case "b" -> String.valueOf(edge ? new byte[] {0, 1, -1, 127, -128}[r.nextInt(5)] : (byte) r.nextInt());
      case "s" -> String.valueOf(edge ? new short[] {0, 1, -1, 32767, -32768}[r.nextInt(5)] : (short) r.nextInt());
      case "c" -> String.valueOf((int) (edge ? new char[] {0, 1, 0x7FFF, 0x8000, 0xFFFF}[r.nextInt(5)] : (char) r.nextInt()));
      case "z" -> String.valueOf(r.nextBoolean());
      default -> throw new IllegalArgumentException(t);
    };
  }

  // ---------------------------------------------------------------- the JVM's answers

  static int exceptionsBeforeWrites, writesChecked, freshCopies, staleCopies, untouched;

  static void run(PrintStream out, List<String> lines, boolean warm) {
    if (warm) warm();
    for (String line : lines) {
      if (line.isEmpty()) continue;
      out.println(line + " => " + answer(line.split(" ")));
    }
    out.println("check every exception of arraycopy, fill and copyOf leaves the argument arrays as they were (" + exceptionsBeforeWrites
        + " exceptions): " + (exceptionsBeforeWrites > 0 && untouched == exceptionsBeforeWrites ? "ok" : "FAILED (" + untouched + " untouched)"));
    out.println("check copyOf's result is a new array at every length (" + (freshCopies + staleCopies) + " results): "
        + (freshCopies > 0 && staleCopies == 0 ? "ok" : "FAILED (" + staleCopies + " not new)"));
  }

  /** Each call site of {@link #call} 20000 times with arguments in range, so that the JIT compiles it (C1, then C2). */
  static void warm() {
    SplittableRandom r = new SplittableRandom(7);
    long sink = 0;
    int[] ia = new int[8]; long[] ja = new long[8]; byte[] ba = new byte[8]; short[] sa = new short[8]; char[] ca = new char[8]; boolean[] za = new boolean[8];
    for (int k = 0; k < 20000; k++) {
      int a = r.nextInt(), b = r.nextInt(); long x = r.nextLong(), y = r.nextLong();
      sink += mathAbsI(a) + mathAbsJ(x) + mathMinI(a, b) + mathMinJ(x, y) + mathMaxI(a, b) + mathMaxJ(x, y);
      sink += intNlz(a) + intNtz(a) + intBitCount(a) + intRotl(a, b) + intRotr(a, b);
      sink += longNlz(x) + longNtz(x) + longBitCount(x) + longRotl(x, b) + longRotr(x, b);
      int p = r.nextInt(4), q = r.nextInt(4), n = r.nextInt(5);
      copyI(ia, p, ia, q, n); copyJ(ja, p, ja, q, n); copyB(ba, p, ba, q, n); copyS(sa, p, sa, q, n); copyC(ca, p, ca, q, n); copyZ(za, p, za, q, n);
      fillI(ia, a); fillJ(ja, x); fillB(ba, (byte) a); fillS(sa, (short) a); fillC(ca, (char) a); fillZ(za, (a & 1) == 0);
      sink += copyOfI(ia, n + 6).length + copyOfJ(ja, n + 6).length + copyOfB(ba, n + 6).length + copyOfS(sa, n + 6).length
          + copyOfC(ca, n + 6).length + copyOfZ(za, n + 6).length;
    }
    if (sink == 42) System.err.print("");
  }

  // one call site per model: the methods the JIT compiles in the warm mode
  static int mathAbsI(int a) { return Math.abs(a); }
  static long mathAbsJ(long a) { return Math.abs(a); }
  static int mathMinI(int a, int b) { return Math.min(a, b); }
  static long mathMinJ(long a, long b) { return Math.min(a, b); }
  static int mathMaxI(int a, int b) { return Math.max(a, b); }
  static long mathMaxJ(long a, long b) { return Math.max(a, b); }
  static int intNlz(int a) { return Integer.numberOfLeadingZeros(a); }
  static int intNtz(int a) { return Integer.numberOfTrailingZeros(a); }
  static int intBitCount(int a) { return Integer.bitCount(a); }
  static int intRotl(int a, int d) { return Integer.rotateLeft(a, d); }
  static int intRotr(int a, int d) { return Integer.rotateRight(a, d); }
  static int longNlz(long a) { return Long.numberOfLeadingZeros(a); }
  static int longNtz(long a) { return Long.numberOfTrailingZeros(a); }
  static int longBitCount(long a) { return Long.bitCount(a); }
  static long longRotl(long a, int d) { return Long.rotateLeft(a, d); }
  static long longRotr(long a, int d) { return Long.rotateRight(a, d); }
  static void copyI(int[] s, int sp, int[] d, int dp, int n) { System.arraycopy(s, sp, d, dp, n); }
  static void copyJ(long[] s, int sp, long[] d, int dp, int n) { System.arraycopy(s, sp, d, dp, n); }
  static void copyB(byte[] s, int sp, byte[] d, int dp, int n) { System.arraycopy(s, sp, d, dp, n); }
  static void copyS(short[] s, int sp, short[] d, int dp, int n) { System.arraycopy(s, sp, d, dp, n); }
  static void copyC(char[] s, int sp, char[] d, int dp, int n) { System.arraycopy(s, sp, d, dp, n); }
  static void copyZ(boolean[] s, int sp, boolean[] d, int dp, int n) { System.arraycopy(s, sp, d, dp, n); }
  static void fillI(int[] a, int v) { Arrays.fill(a, v); }
  static void fillJ(long[] a, long v) { Arrays.fill(a, v); }
  static void fillB(byte[] a, byte v) { Arrays.fill(a, v); }
  static void fillS(short[] a, short v) { Arrays.fill(a, v); }
  static void fillC(char[] a, char v) { Arrays.fill(a, v); }
  static void fillZ(boolean[] a, boolean v) { Arrays.fill(a, v); }
  static int[] copyOfI(int[] a, int n) { return Arrays.copyOf(a, n); }
  static long[] copyOfJ(long[] a, int n) { return Arrays.copyOf(a, n); }
  static byte[] copyOfB(byte[] a, int n) { return Arrays.copyOf(a, n); }
  static short[] copyOfS(short[] a, int n) { return Arrays.copyOf(a, n); }
  static char[] copyOfC(char[] a, int n) { return Arrays.copyOf(a, n); }
  static boolean[] copyOfZ(boolean[] a, int n) { return Arrays.copyOf(a, n); }

  static String answer(String[] w) {
    String op = w[0];
    try {
      switch (op) {
        case "abs_i": return "ok " + mathAbsI(i(w[1]));
        case "abs_j": return "ok " + mathAbsJ(j(w[1]));
        case "min_i": return "ok " + mathMinI(i(w[1]), i(w[2]));
        case "min_j": return "ok " + mathMinJ(j(w[1]), j(w[2]));
        case "max_i": return "ok " + mathMaxI(i(w[1]), i(w[2]));
        case "max_j": return "ok " + mathMaxJ(j(w[1]), j(w[2]));
        case "integer_nlz": return "ok " + intNlz(i(w[1]));
        case "integer_ntz": return "ok " + intNtz(i(w[1]));
        case "integer_bitcount": return "ok " + intBitCount(i(w[1]));
        case "integer_rotl": return "ok " + intRotl(i(w[1]), i(w[2]));
        case "integer_rotr": return "ok " + intRotr(i(w[1]), i(w[2]));
        case "long_nlz": return "ok " + longNlz(j(w[1]));
        case "long_ntz": return "ok " + longNtz(j(w[1]));
        case "long_bitcount": return "ok " + longBitCount(j(w[1]));
        case "long_rotl": return "ok " + longRotl(j(w[1]), i(w[2]));
        case "long_rotr": return "ok " + longRotr(j(w[1]), i(w[2]));
        default: break;
      }
    } catch (Throwable t) {
      return "scalar model threw " + t;
    }
    String t = op.substring(op.indexOf('_') + 1);
    String kind = op.substring(0, op.indexOf('_'));
    Object a = parse(t, w[1]);
    Object d = kind.equals("arraycopy") ? (w[3].equals("same") ? a : parse(t, w[3])) : null;
    String before = show(a) + " " + show(d);
    try {
      switch (kind) {
        case "arraycopy": {
          int sp = i(w[2]), dp = i(w[4]), n = i(w[5]);
          switch (t) {
            case "i" -> copyI((int[]) a, sp, (int[]) d, dp, n);
            case "j" -> copyJ((long[]) a, sp, (long[]) d, dp, n);
            case "b" -> copyB((byte[]) a, sp, (byte[]) d, dp, n);
            case "s" -> copyS((short[]) a, sp, (short[]) d, dp, n);
            case "c" -> copyC((char[]) a, sp, (char[]) d, dp, n);
            default -> copyZ((boolean[]) a, sp, (boolean[]) d, dp, n);
          }
          return "ok " + show(d);
        }
        case "fill": {
          switch (t) {
            case "i" -> fillI((int[]) a, i(w[2]));
            case "j" -> fillJ((long[]) a, j(w[2]));
            case "b" -> fillB((byte[]) a, (byte) i(w[2]));
            case "s" -> fillS((short[]) a, (short) i(w[2]));
            case "c" -> fillC((char[]) a, (char) i(w[2]));
            default -> fillZ((boolean[]) a, Boolean.parseBoolean(w[2]));
          }
          return "ok " + show(a);
        }
        case "copyOf": {
          int n = i(w[2]);
          Object c = switch (t) {
            case "i" -> copyOfI((int[]) a, n);
            case "j" -> copyOfJ((long[]) a, n);
            case "b" -> copyOfB((byte[]) a, n);
            case "s" -> copyOfS((short[]) a, n);
            case "c" -> copyOfC((char[]) a, n);
            default -> copyOfZ((boolean[]) a, n);
          };
          if (c != a && c != null) freshCopies++; else staleCopies++;
          return "ok " + show(c);
        }
        default: throw new IllegalArgumentException(op);
      }
    } catch (RuntimeException e) {
      exceptionsBeforeWrites++;
      if ((show(a) + " " + show(d)).equals(before)) untouched++;
      StringBuilder b = new StringBuilder("throws ").append(e.getClass().getName());
      for (Class<?> c = e.getClass().getSuperclass(); c != null; c = c.getSuperclass()) b.append(" < ").append(c.getName());
      return b.toString();
    }
  }

  static int i(String s) { return Integer.parseInt(s); }
  static long j(String s) { return Long.parseLong(s); }

  static Object parse(String t, String s) {
    if (s.equals("null")) return null;
    String body = s.substring(1, s.length() - 1);
    String[] e = body.isEmpty() ? new String[0] : body.split(",");
    switch (t) {
      case "i": { int[] a = new int[e.length]; for (int k = 0; k < e.length; k++) a[k] = Integer.parseInt(e[k]); return a; }
      case "j": { long[] a = new long[e.length]; for (int k = 0; k < e.length; k++) a[k] = Long.parseLong(e[k]); return a; }
      case "b": { byte[] a = new byte[e.length]; for (int k = 0; k < e.length; k++) a[k] = Byte.parseByte(e[k]); return a; }
      case "s": { short[] a = new short[e.length]; for (int k = 0; k < e.length; k++) a[k] = Short.parseShort(e[k]); return a; }
      case "c": { char[] a = new char[e.length]; for (int k = 0; k < e.length; k++) a[k] = (char) Integer.parseInt(e[k]); return a; }
      default: { boolean[] a = new boolean[e.length]; for (int k = 0; k < e.length; k++) a[k] = Boolean.parseBoolean(e[k]); return a; }
    }
  }

  static String show(Object a) {
    if (a == null) return "null";
    StringBuilder b = new StringBuilder("[");
    int n = java.lang.reflect.Array.getLength(a);
    for (int k = 0; k < n; k++) {
      if (k > 0) b.append(',');
      Object e = java.lang.reflect.Array.get(a, k);
      b.append(e instanceof Character c ? String.valueOf((int) c) : String.valueOf(e));
    }
    return b.append(']').toString();
  }
}
