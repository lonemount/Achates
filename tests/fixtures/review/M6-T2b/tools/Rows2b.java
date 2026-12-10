import java.io.IOException;
import java.io.PrintStream;
import java.lang.invoke.MethodHandle;
import java.lang.invoke.MethodHandles;
import java.lang.invoke.MethodType;
import java.math.BigInteger;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.SplittableRandom;

/**
 * Review M6-T2b: the pinned JVM's answers for the fourteen unsigned external rows of docs/ir-spec.md 7.2 (KU1), whose Lean models
 * are docs/naming.md's table "Unsigned boundaries and external rows (M6)". Each case names the row by the table's conformance op.
 * <pre>
 *   java Rows2b cases &lt;seed&gt; &lt;perOp&gt;   the cases, one a line: "&lt;op&gt; &lt;a&gt; [&lt;b&gt;]", signed decimals at the descriptor's width
 *   java Rows2b run &lt;cases&gt; [warm]      each case on this JVM: "&lt;case&gt; =&gt; ok &lt;v&gt;" or "=&gt; throws &lt;class&gt; &lt; &lt;superclass&gt; &lt; ..."
 *   java Rows2b where                     the code source of each Kotlin row's class (the jar on the class path)
 * </pre>
 * Cases: every pair of a list of edge values at each width (zero, one, the sign bit and its neighbours, all ones, the 2^32 boundary of
 * a long, alternating bits), each edge value against itself and its neighbours (the quotient-1 and remainder-0 corners of an unsigned
 * divisor with its high bit set), every single bit and its neighbours alone, then random cases: uniform, small, mixed with edges, and
 * exact divisions {@code a = q * b + r} with {@code r < b} unsigned. The narrow constructors take every byte and every short.
 * The values are printed as the JVM's signed carriers (value-format's spellings); a result is printed at the row's result width.
 * The seven Java rows are called directly, as javac writes them; {@code Intrinsics.compare} and the two {@code UnsignedKt} rows by
 * {@code invokestatic} too (javac reads the pinned jar's class files); the four {@code constructor-impl} rows, whose names javac
 * cannot write, through constant method handles (C2 inlines them). The warm mode runs each call site 20000 times first.
 */
public class Rows2b {
  public static void main(String[] args) throws Throwable {
    PrintStream out = new PrintStream(new java.io.FileOutputStream(java.io.FileDescriptor.out), false, StandardCharsets.UTF_8);
    switch (args[0]) {
      case "cases" -> cases(out, Long.parseLong(args[1]), Integer.parseInt(args[2]));
      case "run" -> run(out, Files.readAllLines(Path.of(args[1]), StandardCharsets.UTF_8), args.length > 2 && args[2].equals("warm"));
      case "where" -> {
        for (Class<?> c : new Class<?>[] {Class.forName("kotlin.UInt"), Class.forName("kotlin.ULong"), Class.forName("kotlin.UByte"),
            Class.forName("kotlin.UShort"), kotlin.jvm.internal.Intrinsics.class, kotlin.UnsignedKt.class}) {
          out.println("where " + c.getName() + " " + c.getProtectionDomain().getCodeSource().getLocation().getPath());
        }
      }
      default -> throw new IllegalArgumentException(args[0]);
    }
    out.flush();
  }

  // ---------------------------------------------------------------- the cases

  static final String[] INT2 = {"jdk_integer_divide_unsigned", "jdk_integer_remainder_unsigned", "jdk_integer_compare_unsigned",
      "kotlin_intrinsics_compare_i", "kotlin_uint_compare"};
  static final String[] LONG2 = {"jdk_long_divide_unsigned", "jdk_long_remainder_unsigned", "jdk_long_compare_unsigned",
      "kotlin_ulong_compare"};

  static long[] intPairs() {
    return new long[] {0, 1, 2, 3, 7, 10, 0x7f, 0x80, 0xff, 0x100, 0x7fff, 0x8000, 0xffff, 0x10000, 0x3fffffff, 0x40000000, 0x55555555,
        0x7ffffffe, 0x7fffffff, 0x80000000L, 0x80000001L, 0x80000002L, 0xaaaaaaaaL, 0xbfffffffL, 0xc0000000L, 0xffff0000L, 0xfffffffdL,
        0xfffffffeL, 0xffffffffL};
  }

  static long[] longPairs() {
    return new long[] {0, 1, 2, 3, 7, 10, 0x7fffffffL, 0x80000000L, 0xffffffffL, 0x100000000L, 0x100000001L, 0x1ffffffffL,
        0x3fffffffffffffffL, 0x4000000000000000L, 0x5555555555555555L, 0x7ffffffffffffffeL, Long.MAX_VALUE, Long.MIN_VALUE,
        Long.MIN_VALUE + 1, Long.MIN_VALUE + 2, 0xaaaaaaaaaaaaaaaaL, 0xbfffffffffffffffL, 0xc000000000000000L, 0xffffffff00000000L,
        0xffffffff80000000L, 0xfffffffeffffffffL, -3, -2, -1};
  }

  /** Every single bit of the width, with its neighbours, its negation and its complement, and the pair list. */
  static List<Long> singles(int w, long[] pairs) {
    LinkedHashSet<Long> s = new LinkedHashSet<>();
    for (long p : pairs) s.add(wrap(w, p));
    for (int k = 0; k < w; k++) {
      long b = 1L << k;
      for (long v : new long[] {b, b - 1, b + 1, -b, ~b}) s.add(wrap(w, v));
    }
    return new ArrayList<>(s);
  }

  static long wrap(int w, long v) {
    return switch (w) {
      case 8 -> (byte) v;
      case 16 -> (short) v;
      case 32 -> (int) v;
      default -> v;
    };
  }

  static BigInteger u(int w, long v) {
    BigInteger b = BigInteger.valueOf(v);
    return b.signum() < 0 ? b.add(BigInteger.ONE.shiftLeft(w)) : b;
  }

  static long draw(SplittableRandom r, int w, List<Long> edges) {
    return switch (r.nextInt(6)) {
      case 0, 1 -> wrap(w, r.nextLong());
      case 2 -> wrap(w, r.nextLong(-300, 301));
      case 3 -> edges.get(r.nextInt(edges.size()));
      case 4 -> wrap(w, edges.get(r.nextInt(edges.size())) + r.nextLong(-3, 4));
      default -> wrap(w, r.nextLong() >>> r.nextInt(w));   // a random magnitude
    };
  }

  static void cases(PrintStream out, long seed, int perOp) {
    SplittableRandom r = new SplittableRandom(seed);
    binary(out, r, 32, INT2, intPairs(), perOp);
    binary(out, r, 64, LONG2, longPairs(), perOp);
    List<Long> ie = singles(32, intPairs()), je = singles(64, longPairs());
    for (String op : new String[] {"jdk_integer_to_unsigned_long", "kotlin_uint_constructor"}) {
      for (long a : ie) out.println(op + " " + a);
      for (int k = 0; k < perOp; k++) out.println(op + " " + draw(r, 32, ie));
    }
    for (long a : je) out.println("kotlin_ulong_constructor " + a);
    for (int k = 0; k < perOp; k++) out.println("kotlin_ulong_constructor " + draw(r, 64, je));
    for (int a = Byte.MIN_VALUE; a <= Byte.MAX_VALUE; a++) out.println("kotlin_ubyte_constructor " + a);
    for (int a = Short.MIN_VALUE; a <= Short.MAX_VALUE; a++) out.println("kotlin_ushort_constructor " + a);
  }

  static void binary(PrintStream out, SplittableRandom r, int w, String[] ops, long[] pairs, int perOp) {
    List<Long> edges = singles(w, pairs);
    BigInteger mod = BigInteger.ONE.shiftLeft(w);
    for (String op : ops) {
      LinkedHashSet<String> cs = new LinkedHashSet<>();
      for (long a : pairs) for (long b : pairs) cs.add(wrap(w, a) + " " + wrap(w, b));
      for (long x : edges) {
        for (long d = -2; d <= 2; d++) { cs.add(x + " " + wrap(w, x + d)); cs.add(wrap(w, x + d) + " " + x); }
      }
      for (int k = 0; k < perOp; k++) {
        long a, b;
        switch (k % 4) {
          case 0 -> { a = wrap(w, r.nextLong()); b = wrap(w, r.nextLong()); }
          case 1, 2 -> { a = draw(r, w, edges); b = draw(r, w, edges); }
          default -> {   // an exact unsigned division a = q * b + r, r < b, without wrapping
            b = draw(r, w, edges);
            BigInteger ub = u(w, b);
            if (ub.signum() == 0) { a = draw(r, w, edges); break; }
            BigInteger qmax = mod.subtract(BigInteger.ONE).divide(ub);
            BigInteger q = new BigInteger(qmax.bitLength() + 1, new java.util.Random(r.nextLong())).mod(qmax.add(BigInteger.ONE));
            BigInteger rem = new BigInteger(ub.bitLength() + 1, new java.util.Random(r.nextLong())).mod(ub);
            BigInteger ua = q.multiply(ub).add(rem);
            if (ua.compareTo(mod) >= 0) ua = q.subtract(BigInteger.ONE).max(BigInteger.ZERO).multiply(ub).add(rem);
            a = wrap(w, ua.longValue());
          }
        }
        cs.add(a + " " + b);
      }
      for (String c : cs) out.println(op + " " + c);
    }
  }

  // ---------------------------------------------------------------- the JVM's answers

  static void run(PrintStream out, List<String> lines, boolean warm) throws Throwable {
    if (warm) warm();
    StringBuilder b = new StringBuilder(1 << 20);
    for (String line : lines) {
      if (line.isEmpty()) continue;
      b.append(line).append(" => ").append(answer(line.split(" "))).append('\n');
      if (b.length() > (1 << 20)) { out.print(b); b.setLength(0); }
    }
    out.print(b);
  }

  static final java.util.Set<String> OPS = java.util.Set.of("jdk_integer_divide_unsigned", "jdk_integer_remainder_unsigned",
      "jdk_integer_compare_unsigned", "jdk_integer_to_unsigned_long", "jdk_long_divide_unsigned", "jdk_long_remainder_unsigned",
      "jdk_long_compare_unsigned", "kotlin_uint_constructor", "kotlin_ulong_constructor", "kotlin_ubyte_constructor",
      "kotlin_ushort_constructor", "kotlin_intrinsics_compare_i", "kotlin_uint_compare", "kotlin_ulong_compare");

  static String answer(String[] w) throws Throwable {
    if (!OPS.contains(w[0]) || w.length != (w[0].endsWith("constructor") || w[0].endsWith("to_unsigned_long") ? 2 : 3)) {
      throw new IllegalArgumentException("not a case: " + String.join(" ", w));
    }
    for (int k = 1; k < w.length; k++) {
      if (!w[k].matches("-?[0-9]+")) throw new IllegalArgumentException("not a case: " + String.join(" ", w));
    }
    try {
      return switch (w[0]) {
        case "jdk_integer_divide_unsigned" -> "ok " + iDivU(i(w[1]), i(w[2]));
        case "jdk_integer_remainder_unsigned" -> "ok " + iRemU(i(w[1]), i(w[2]));
        case "jdk_integer_compare_unsigned" -> "ok " + iCmpU(i(w[1]), i(w[2]));
        case "jdk_integer_to_unsigned_long" -> "ok " + iToUL(i(w[1]));
        case "jdk_long_divide_unsigned" -> "ok " + jDivU(j(w[1]), j(w[2]));
        case "jdk_long_remainder_unsigned" -> "ok " + jRemU(j(w[1]), j(w[2]));
        case "jdk_long_compare_unsigned" -> "ok " + jCmpU(j(w[1]), j(w[2]));
        case "kotlin_uint_constructor" -> "ok " + uint(i(w[1]));
        case "kotlin_ulong_constructor" -> "ok " + ulong(j(w[1]));
        case "kotlin_ubyte_constructor" -> "ok " + ubyte(Byte.parseByte(w[1]));
        case "kotlin_ushort_constructor" -> "ok " + ushort(Short.parseShort(w[1]));
        case "kotlin_intrinsics_compare_i" -> "ok " + cmpI(i(w[1]), i(w[2]));
        case "kotlin_uint_compare" -> "ok " + uintCmp(i(w[1]), i(w[2]));
        case "kotlin_ulong_compare" -> "ok " + ulongCmp(j(w[1]), j(w[2]));
        default -> throw new IllegalArgumentException(w[0]);
      };
    } catch (NumberFormatException e) {
      throw new IllegalArgumentException("not a case: " + String.join(" ", w), e);
    } catch (RuntimeException e) {
      StringBuilder b = new StringBuilder("throws ").append(e.getClass().getName());
      for (Class<?> c = e.getClass().getSuperclass(); c != null; c = c.getSuperclass()) b.append(" < ").append(c.getName());
      return b.toString();
    }
  }

  static int i(String s) { return Integer.parseInt(s); }
  static long j(String s) { return Long.parseLong(s); }

  /** Each call site 20000 times, so that the JIT compiles it (C2 alone under -XX:-TieredCompilation -Xbatch). */
  static void warm() throws Throwable {
    SplittableRandom r = new SplittableRandom(7);
    long sink = 0;
    for (int k = 0; k < 20000; k++) {
      int a = r.nextInt(), b = (k % 97 == 0) ? 0 : r.nextInt();
      long x = r.nextLong(), y = (k % 89 == 0) ? 0 : r.nextLong();
      try { sink += iDivU(a, b); } catch (ArithmeticException e) { sink++; }
      try { sink += iRemU(a, b); } catch (ArithmeticException e) { sink++; }
      try { sink += jDivU(x, y); } catch (ArithmeticException e) { sink++; }
      try { sink += jRemU(x, y); } catch (ArithmeticException e) { sink++; }
      sink += iCmpU(a, b) + iToUL(a) + jCmpU(x, y) + uint(a) + ulong(x) + ubyte((byte) a) + ushort((short) a) + cmpI(a, b)
          + uintCmp(a, b) + ulongCmp(x, y);
    }
    if (sink == 42) System.err.print("");
  }

  // one call site per row: the methods the JIT compiles in the warm mode
  static int iDivU(int a, int b) { return Integer.divideUnsigned(a, b); }
  static int iRemU(int a, int b) { return Integer.remainderUnsigned(a, b); }
  static int iCmpU(int a, int b) { return Integer.compareUnsigned(a, b); }
  static long iToUL(int a) { return Integer.toUnsignedLong(a); }
  static long jDivU(long a, long b) { return Long.divideUnsigned(a, b); }
  static long jRemU(long a, long b) { return Long.remainderUnsigned(a, b); }
  static int jCmpU(long a, long b) { return Long.compareUnsigned(a, b); }
  static int cmpI(int a, int b) { return kotlin.jvm.internal.Intrinsics.compare(a, b); }
  static int uintCmp(int a, int b) { return kotlin.UnsignedKt.uintCompare(a, b); }
  static int ulongCmp(long a, long b) { return kotlin.UnsignedKt.ulongCompare(a, b); }

  static final MethodHandle UINT = h("kotlin.UInt", MethodType.methodType(int.class, int.class));
  static final MethodHandle ULONG = h("kotlin.ULong", MethodType.methodType(long.class, long.class));
  static final MethodHandle UBYTE = h("kotlin.UByte", MethodType.methodType(byte.class, byte.class));
  static final MethodHandle USHORT = h("kotlin.UShort", MethodType.methodType(short.class, short.class));

  static MethodHandle h(String c, MethodType t) {
    try {
      return MethodHandles.publicLookup().findStatic(Class.forName(c), "constructor-impl", t);
    } catch (ReflectiveOperationException e) {
      throw new IllegalStateException(c, e);
    }
  }

  static int uint(int a) throws Throwable { return (int) UINT.invokeExact(a); }
  static long ulong(long a) throws Throwable { return (long) ULONG.invokeExact(a); }
  static byte ubyte(byte a) throws Throwable { return (byte) UBYTE.invokeExact(a); }
  static short ushort(short a) throws Throwable { return (short) USHORT.invokeExact(a); }
}
