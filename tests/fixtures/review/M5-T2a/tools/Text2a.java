package review;

import java.math.BigInteger;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Random;

/**
 * Review M5-T2a, the text's round 1 (docs/reviews/M5-T2a.md, "The text, round 1"): a second reading of the builder-trusted text's
 * rules for the 29 admitted rows, compared with the pinned JDK. Not a judged fixture (no marker); run.sh runs it.
 *
 * <p>The <em>text model</em> of each row is written from the text alone, not from the JDK's source: docs/naming.md, "JDK models (M5;
 * M5-T2a)", its "Behaviour on the pinned JDK" paragraph (abs by wrapping negation; min and max by signed comparison; zero counts 32
 * and 64; bitCount over the fixed-width bits; rotations by the distance's low 5 or 6 bits, every bit kept; arraycopy's null tests
 * before its ranges, and its range rule in mathematical integers, a zero length still validating both positions; fill of every
 * element; copyOf's null test before its negative length, then a fresh array of exactly the length with the first min(old, new)
 * cells and zero padding); docs/ir-spec.md 7.2 ("every admitted exceptional outcome occurs before a write"; copyOf fresh at equal
 * length and at zero); and docs/ownership.md 5.2 (the summaries: arraycopy writes only dst[*], fill only a[*], copyOf nothing; the
 * equal-path arraycopy captures the source contents as a value before any destination write and writes the destination back
 * once). The scalars are computed bit by bit (abs with BigInteger), the arrays on value lists (long[]): no text model calls the row
 * that it reads.
 *
 * <p>The JVM side calls each row directly, from one typed static method per row and element type (the {@code jvm*} methods), so
 * that a JVM with C2 compiles exactly those methods, with HotSpot's intrinsics in them (step 0's N1; run.sh restricts C2 to them
 * with {@code -XX:CompileCommand=compileonly}). A case compares the text model's outcome (a value, or the exception class) and the
 * arguments after the call (so a write shows, and its absence) with the JVM's, and for copyOf whether the result is a fresh object.
 * One line per row (arraycopy: per element type, distinct arrays and one array) gives the number of cases, or the first three
 * disagreements.
 *
 * <p>Usage: {@code Text2a [--rounds N] [--plant <name>] | --plants}. {@code --rounds N} runs every case N times, so that the later
 * rounds run compiled code; a case that a later round answers otherwise is a disagreement. {@code --plant <name>} replaces one rule
 * of the text model by a wrong reading ({@link #PLANT_ROWS}); {@code --plants} runs each plant in turn and says whether it disagrees
 * on its line, which run.sh requires of every plant (the comparison sees each rule).
 */
public final class Text2a {
  static final String ARRAYCOPY = "java/lang/System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V";

  /** The planted wrong readings, each with the line it must disagree on. */
  static final Map<String, String> PLANT_ROWS = new LinkedHashMap<>();

  static {
    PLANT_ROWS.put("abs-saturates", "java/lang/Math#abs(I)I");                       // abs(MIN) = MAX, not MIN
    PLANT_ROWS.put("rotate-unmasked", "java/lang/Integer#rotateLeft(II)I");          // a distance outside 0 to 31 shifts bits out
    PLANT_ROWS.put("nlz-zero-31", "java/lang/Integer#numberOfLeadingZeros(I)I");     // numberOfLeadingZeros(0) = 31
    PLANT_ROWS.put("copy-in-place", ARRAYCOPY + " [I, one array as both: 5.2's equal path]"); // in place, without the saved source
    PLANT_ROWS.put("range-int-add", ARRAYCOPY + " [I, two arrays]");                 // srcPos + length <= srcLen in 32-bit arithmetic
    PLANT_ROWS.put("zero-len-unchecked", ARRAYCOPY + " [B, two arrays]");            // a zero length validates no position
    PLANT_ROWS.put("copyOf-shares", "java/util/Arrays#copyOf([II)[I");               // at equal length, the argument itself
    PLANT_ROWS.put("copyOf-negative-first", "java/util/Arrays#copyOf([ZI)[Z");       // the negative length before null
    PLANT_ROWS.put("fill-skips-last", "java/util/Arrays#fill([CC)V");                // the last element left
  }

  static final List<String> PLANTS = List.copyOf(PLANT_ROWS.keySet());

  static String plant = "";
  static int round;

  private Text2a() {}

  public static void main(String[] args) {
    int rounds = 1;
    for (int i = 0; i < args.length; i++) {
      switch (args[i]) {
        case "--rounds" -> rounds = Integer.parseInt(args[++i]);
        case "--plant" -> plant = args[++i];
        case "--plants" -> {
          plants();
          return;
        }
        default -> throw new IllegalArgumentException("unknown argument " + args[i]);
      }
    }
    if (!plant.isEmpty() && !PLANTS.contains(plant)) {
      throw new IllegalArgumentException("unknown plant " + plant + "; plants: " + PLANTS);
    }
    Map<String, Tally> t = run(rounds);
    int disagree = 0;
    for (Map.Entry<String, Tally> x : t.entrySet()) {
      Tally y = x.getValue();
      if (y.count == 0) {
        System.out.println(x.getKey() + ": the text model equals the JVM on " + y.cases / rounds + " cases");
      } else {
        disagree++;
        System.out.println(x.getKey() + ": DISAGREES on " + y.count + " of " + y.cases + " calls; first: " + String.join(" | ", y.first));
      }
    }
    System.out.println("lines: " + t.size() + "; lines that disagree: " + disagree + (plant.isEmpty() ? "" : " (plant " + plant + ")"));
  }

  static Map<String, Tally> run(int rounds) {
    Map<String, Tally> t = new LinkedHashMap<>();
    for (round = 1; round <= rounds; round++) {
      scalars(t);
      for (Elem e : ELEMS) {
        arraycopy(t, e);
      }
      for (Elem e : ELEMS) {
        fill(t, e);
      }
      for (Elem e : ELEMS) {
        copyOf(t, e);
      }
    }
    return t;
  }

  /** Each plant in turn, one round: is it seen on its line, and on how many lines does it disagree. */
  static void plants() {
    for (Map.Entry<String, String> p : PLANT_ROWS.entrySet()) {
      plant = p.getKey();
      Map<String, Tally> t = run(1);
      long lines = t.values().stream().filter(y -> y.count > 0).count();
      Tally own = t.get(p.getValue());
      System.out.println("plant " + plant + ": " + (own != null && own.count > 0 ? "seen on " : "NOT SEEN on ") + p.getValue()
          + (own == null ? " (no such line)" : " (" + own.count + " of " + own.cases + " cases)") + "; lines that disagree: " + lines);
    }
    plant = "";
  }

  /** The cases of one line, and its first three disagreements. */
  static final class Tally {
    int cases;
    int count;
    final List<String> first = new ArrayList<>();

    void same() {
      cases++;
    }

    void differ(String what) {
      cases++;
      count++;
      if (first.size() < 3) {
        first.add((round > 1 ? "round " + round + ": " : "") + what);
      }
    }
  }

  static Tally tally(Map<String, Tally> t, String row) {
    return t.computeIfAbsent(row, k -> new Tally());
  }

  // ======================================================================================== the scalar rows

  static final int[] EDGE_I = {0, 1, -1, 2, -2, 3, 31, 32, 33, 63, 64, 65, Integer.MIN_VALUE, Integer.MIN_VALUE + 1, Integer.MAX_VALUE,
      Integer.MAX_VALUE - 1, 0x55555555, 0xAAAAAAAA, 0x00010000, 0x0000FFFF, 0xFFFF0000, 0x12345678, 0x80000001, 0x7FFF8000};
  static final long[] EDGE_J = {0L, 1L, -1L, 2L, -2L, Long.MIN_VALUE, Long.MIN_VALUE + 1, Long.MAX_VALUE, Long.MAX_VALUE - 1,
      0x5555555555555555L, 0xAAAAAAAAAAAAAAAAL, 0x0000000100000000L, 0x00000000FFFFFFFFL, 0xFFFFFFFF00000000L, 0x123456789ABCDEF0L,
      0x8000000000000001L, 0x0000000080000000L, Integer.MIN_VALUE, Integer.MAX_VALUE};
  static final int[] DIST = {0, 1, 5, 31, 32, 33, 63, 64, 65, 127, 128, -1, -5, -31, -32, -33, -63, -64, -65, Integer.MIN_VALUE,
      Integer.MAX_VALUE, Integer.MIN_VALUE + 1};
  static final int[] XS = ints(11, 300);
  static final long[] LS = longs(12, 300);

  static int[] ints(long seed, int n) {
    Random r = new Random(seed);
    int[] out = Arrays.copyOf(EDGE_I, EDGE_I.length + n);
    for (int i = EDGE_I.length; i < out.length; i++) {
      out[i] = switch (i % 4) {
        case 0 -> r.nextInt();
        case 1 -> r.nextInt(200) - 100;
        case 2 -> 1 << r.nextInt(32);
        default -> -(1 << r.nextInt(32)) + r.nextInt(3) - 1;
      };
    }
    return out;
  }

  static long[] longs(long seed, int n) {
    Random r = new Random(seed);
    long[] out = Arrays.copyOf(EDGE_J, EDGE_J.length + n);
    for (int i = EDGE_J.length; i < out.length; i++) {
      out[i] = switch (i % 4) {
        case 0 -> r.nextLong();
        case 1 -> r.nextInt(200) - 100;
        case 2 -> 1L << r.nextInt(64);
        default -> -(1L << r.nextInt(64)) + r.nextInt(3) - 1;
      };
    }
    return out;
  }

  static void check(Tally t, String what, long text, long jvm) {
    if (text == jvm) {
      t.same();
    } else {
      t.differ(what + ": text " + text + ", JVM " + jvm);
    }
  }

  static void scalars(Map<String, Tally> t) {
    Tally absI = tally(t, "java/lang/Math#abs(I)I"), absJ = tally(t, "java/lang/Math#abs(J)J");
    Tally minI = tally(t, "java/lang/Math#min(II)I"), minJ = tally(t, "java/lang/Math#min(JJ)J");
    Tally maxI = tally(t, "java/lang/Math#max(II)I"), maxJ = tally(t, "java/lang/Math#max(JJ)J");
    Tally nlzI = tally(t, "java/lang/Integer#numberOfLeadingZeros(I)I"), ntzI = tally(t, "java/lang/Integer#numberOfTrailingZeros(I)I");
    Tally bcI = tally(t, "java/lang/Integer#bitCount(I)I");
    Tally rlI = tally(t, "java/lang/Integer#rotateLeft(II)I"), rrI = tally(t, "java/lang/Integer#rotateRight(II)I");
    Tally nlzJ = tally(t, "java/lang/Long#numberOfLeadingZeros(J)I"), ntzJ = tally(t, "java/lang/Long#numberOfTrailingZeros(J)I");
    Tally bcJ = tally(t, "java/lang/Long#bitCount(J)I");
    Tally rlJ = tally(t, "java/lang/Long#rotateLeft(JI)J"), rrJ = tally(t, "java/lang/Long#rotateRight(JI)J");
    for (int x : XS) {
      check(absI, "abs(" + x + ")", textAbs(x, 32), jvmAbsI(x));
      check(nlzI, "nlz(" + x + ")", textNlz(x, 32), jvmNlzI(x));
      check(ntzI, "ntz(" + x + ")", textNtz(x, 32), jvmNtzI(x));
      check(bcI, "bitCount(" + x + ")", textBitCount(x, 32), jvmBcI(x));
      for (int d : DIST) {
        check(rlI, "rotateLeft(" + x + ", " + d + ")", textRotate(x, d, 32, true), jvmRlI(x, d));
        check(rrI, "rotateRight(" + x + ", " + d + ")", textRotate(x, d, 32, false), jvmRrI(x, d));
      }
      for (int k = 0; k < XS.length; k += 5) {
        int y = XS[k];
        check(minI, "min(" + x + ", " + y + ")", textMin(x, y), jvmMinI(x, y));
        check(maxI, "max(" + x + ", " + y + ")", textMax(x, y), jvmMaxI(x, y));
      }
    }
    for (long x : LS) {
      check(absJ, "abs(" + x + ")", textAbs(x, 64), jvmAbsJ(x));
      check(nlzJ, "nlz(" + x + ")", textNlz(x, 64), jvmNlzJ(x));
      check(ntzJ, "ntz(" + x + ")", textNtz(x, 64), jvmNtzJ(x));
      check(bcJ, "bitCount(" + x + ")", textBitCount(x, 64), jvmBcJ(x));
      for (int d : DIST) {
        check(rlJ, "rotateLeft(" + x + ", " + d + ")", textRotate(x, d, 64, true), jvmRlJ(x, d));
        check(rrJ, "rotateRight(" + x + ", " + d + ")", textRotate(x, d, 64, false), jvmRrJ(x, d));
      }
      for (int k = 0; k < LS.length; k += 5) {
        long y = LS[k];
        check(minJ, "min(" + x + ", " + y + ")", textMin(x, y), jvmMinJ(x, y));
        check(maxJ, "max(" + x + ", " + y + ")", textMax(x, y), jvmMaxJ(x, y));
      }
    }
  }

  /** The low {@code w} bits of v as a signed integer of width w. */
  static long signed(BigInteger v, int w) {
    BigInteger m = v.mod(BigInteger.ONE.shiftLeft(w));
    return (m.testBit(w - 1) ? m.subtract(BigInteger.ONE.shiftLeft(w)) : m).longValue();
  }

  /** "abs uses signed values and wrapping negation: abs(MIN) = MIN at both widths". */
  static long textAbs(long x, int w) {
    if (plant.equals("abs-saturates") && x == (w == 32 ? Integer.MIN_VALUE : Long.MIN_VALUE)) {
      return w == 32 ? Integer.MAX_VALUE : Long.MAX_VALUE;
    }
    return x >= 0 ? x : signed(BigInteger.valueOf(x).negate(), w);
  }

  /** "min/max compare signed values and return the selected operand". */
  static long textMin(long a, long b) {
    return a <= b ? a : b;
  }

  static long textMax(long a, long b) {
    return a >= b ? a : b;
  }

  static boolean bit(long x, int i) {
    return ((x >>> i) & 1L) == 1L;
  }

  /** "Zero counts at zero are 32 for Integer and 64 for Long": the zero bits above the highest one of the w-bit pattern. */
  static int textNlz(long x, int w) {
    int n = 0;
    for (int i = w - 1; i >= 0 && !bit(x, i); i--) {
      n++;
    }
    return plant.equals("nlz-zero-31") && w == 32 && n == w ? w - 1 : n;
  }

  static int textNtz(long x, int w) {
    int n = 0;
    for (int i = 0; i < w && !bit(x, i); i++) {
      n++;
    }
    return n;
  }

  /** "bitCount counts the ones in the fixed-width representation; negative operands are not absolute values". */
  static int textBitCount(long x, int w) {
    int n = 0;
    for (int i = 0; i < w; i++) {
      n += bit(x, i) ? 1 : 0;
    }
    return n;
  }

  /** "Rotations use the distance's low 5 or 6 bits, including negative distances, and preserve every bit." */
  static long textRotate(long x, int d, int w, boolean left) {
    boolean unmasked = plant.equals("rotate-unmasked") && w == 32 && left;
    int r = unmasked ? d : d & (w - 1);
    long out = 0;
    for (int i = 0; i < w; i++) {
      if (bit(x, i)) {
        long to = left ? (long) i + r : (long) i - r;
        if (unmasked && (to < 0 || to >= w) && (r < 0 || r >= w)) {
          continue; // the wrong reading: a distance outside 0 to 31 shifts the bit out
        }
        out |= 1L << (int) (((to % w) + w) % w);
      }
    }
    return w == 32 ? (int) out : out;
  }

  // The JVM side: one direct call each (run.sh's C2 run compiles these, and nothing else of the class).
  static int jvmAbsI(int x) { return Math.abs(x); }
  static long jvmAbsJ(long x) { return Math.abs(x); }
  static int jvmMinI(int a, int b) { return Math.min(a, b); }
  static long jvmMinJ(long a, long b) { return Math.min(a, b); }
  static int jvmMaxI(int a, int b) { return Math.max(a, b); }
  static long jvmMaxJ(long a, long b) { return Math.max(a, b); }
  static int jvmNlzI(int x) { return Integer.numberOfLeadingZeros(x); }
  static int jvmNtzI(int x) { return Integer.numberOfTrailingZeros(x); }
  static int jvmBcI(int x) { return Integer.bitCount(x); }
  static int jvmRlI(int x, int d) { return Integer.rotateLeft(x, d); }
  static int jvmRrI(int x, int d) { return Integer.rotateRight(x, d); }
  static int jvmNlzJ(long x) { return Long.numberOfLeadingZeros(x); }
  static int jvmNtzJ(long x) { return Long.numberOfTrailingZeros(x); }
  static int jvmBcJ(long x) { return Long.bitCount(x); }
  static long jvmRlJ(long x, int d) { return Long.rotateLeft(x, d); }
  static long jvmRrJ(long x, int d) { return Long.rotateRight(x, d); }

  static void jvmAcI(int[] s, int sp, int[] d, int dp, int n) { System.arraycopy(s, sp, d, dp, n); }
  static void jvmAcJ(long[] s, int sp, long[] d, int dp, int n) { System.arraycopy(s, sp, d, dp, n); }
  static void jvmAcB(byte[] s, int sp, byte[] d, int dp, int n) { System.arraycopy(s, sp, d, dp, n); }
  static void jvmAcS(short[] s, int sp, short[] d, int dp, int n) { System.arraycopy(s, sp, d, dp, n); }
  static void jvmAcC(char[] s, int sp, char[] d, int dp, int n) { System.arraycopy(s, sp, d, dp, n); }
  static void jvmAcZ(boolean[] s, int sp, boolean[] d, int dp, int n) { System.arraycopy(s, sp, d, dp, n); }
  static void jvmFillI(int[] a, int v) { Arrays.fill(a, v); }
  static void jvmFillJ(long[] a, long v) { Arrays.fill(a, v); }
  static void jvmFillB(byte[] a, byte v) { Arrays.fill(a, v); }
  static void jvmFillS(short[] a, short v) { Arrays.fill(a, v); }
  static void jvmFillC(char[] a, char v) { Arrays.fill(a, v); }
  static void jvmFillZ(boolean[] a, boolean v) { Arrays.fill(a, v); }
  static int[] jvmCopyOfI(int[] a, int n) { return Arrays.copyOf(a, n); }
  static long[] jvmCopyOfJ(long[] a, int n) { return Arrays.copyOf(a, n); }
  static byte[] jvmCopyOfB(byte[] a, int n) { return Arrays.copyOf(a, n); }
  static short[] jvmCopyOfS(short[] a, int n) { return Arrays.copyOf(a, n); }
  static char[] jvmCopyOfC(char[] a, int n) { return Arrays.copyOf(a, n); }
  static boolean[] jvmCopyOfZ(boolean[] a, int n) { return Arrays.copyOf(a, n); }

  // ======================================================================================== the array rows

  /** One primitive element type: its arrays as value lists, and the JVM's calls on its typed arrays. */
  abstract static class Elem {
    final String desc;

    Elem(String desc) {
      this.desc = desc;
    }

    abstract Object make(long[] v);

    abstract long[] values(Object a);

    abstract long random(Random r);

    abstract void arraycopy(Object s, int sp, Object d, int dp, int n);

    abstract void fill(Object a, long v);

    abstract Object copyOf(Object a, int n);
  }

  static final List<Elem> ELEMS = List.of(
      new Elem("I") {
        Object make(long[] v) { int[] a = new int[v.length]; for (int i = 0; i < v.length; i++) a[i] = (int) v[i]; return a; }
        long[] values(Object a) { int[] x = (int[]) a; long[] v = new long[x.length]; for (int i = 0; i < x.length; i++) v[i] = x[i]; return v; }
        long random(Random r) { return r.nextInt(); }
        void arraycopy(Object s, int sp, Object d, int dp, int n) { jvmAcI((int[]) s, sp, (int[]) d, dp, n); }
        void fill(Object a, long v) { jvmFillI((int[]) a, (int) v); }
        Object copyOf(Object a, int n) { return jvmCopyOfI((int[]) a, n); }
      },
      new Elem("J") {
        Object make(long[] v) { return v.clone(); }
        long[] values(Object a) { return ((long[]) a).clone(); }
        long random(Random r) { return r.nextLong(); }
        void arraycopy(Object s, int sp, Object d, int dp, int n) { jvmAcJ((long[]) s, sp, (long[]) d, dp, n); }
        void fill(Object a, long v) { jvmFillJ((long[]) a, v); }
        Object copyOf(Object a, int n) { return jvmCopyOfJ((long[]) a, n); }
      },
      new Elem("B") {
        Object make(long[] v) { byte[] a = new byte[v.length]; for (int i = 0; i < v.length; i++) a[i] = (byte) v[i]; return a; }
        long[] values(Object a) { byte[] x = (byte[]) a; long[] v = new long[x.length]; for (int i = 0; i < x.length; i++) v[i] = x[i]; return v; }
        long random(Random r) { return (byte) r.nextInt(); }
        void arraycopy(Object s, int sp, Object d, int dp, int n) { jvmAcB((byte[]) s, sp, (byte[]) d, dp, n); }
        void fill(Object a, long v) { jvmFillB((byte[]) a, (byte) v); }
        Object copyOf(Object a, int n) { return jvmCopyOfB((byte[]) a, n); }
      },
      new Elem("S") {
        Object make(long[] v) { short[] a = new short[v.length]; for (int i = 0; i < v.length; i++) a[i] = (short) v[i]; return a; }
        long[] values(Object a) { short[] x = (short[]) a; long[] v = new long[x.length]; for (int i = 0; i < x.length; i++) v[i] = x[i]; return v; }
        long random(Random r) { return (short) r.nextInt(); }
        void arraycopy(Object s, int sp, Object d, int dp, int n) { jvmAcS((short[]) s, sp, (short[]) d, dp, n); }
        void fill(Object a, long v) { jvmFillS((short[]) a, (short) v); }
        Object copyOf(Object a, int n) { return jvmCopyOfS((short[]) a, n); }
      },
      new Elem("C") {
        Object make(long[] v) { char[] a = new char[v.length]; for (int i = 0; i < v.length; i++) a[i] = (char) v[i]; return a; }
        long[] values(Object a) { char[] x = (char[]) a; long[] v = new long[x.length]; for (int i = 0; i < x.length; i++) v[i] = x[i]; return v; }
        long random(Random r) { return (char) r.nextInt(); }
        void arraycopy(Object s, int sp, Object d, int dp, int n) { jvmAcC((char[]) s, sp, (char[]) d, dp, n); }
        void fill(Object a, long v) { jvmFillC((char[]) a, (char) v); }
        Object copyOf(Object a, int n) { return jvmCopyOfC((char[]) a, n); }
      },
      new Elem("Z") {
        Object make(long[] v) { boolean[] a = new boolean[v.length]; for (int i = 0; i < v.length; i++) a[i] = v[i] != 0; return a; }
        long[] values(Object a) { boolean[] x = (boolean[]) a; long[] v = new long[x.length]; for (int i = 0; i < x.length; i++) v[i] = x[i] ? 1 : 0; return v; }
        long random(Random r) { return r.nextBoolean() ? 1 : 0; }
        void arraycopy(Object s, int sp, Object d, int dp, int n) { jvmAcZ((boolean[]) s, sp, (boolean[]) d, dp, n); }
        void fill(Object a, long v) { jvmFillZ((boolean[]) a, v != 0); }
        Object copyOf(Object a, int n) { return jvmCopyOfZ((boolean[]) a, n); }
      });

  static final String OK = "ok";
  static final String NPE = "java.lang.NullPointerException";
  static final String AIOOBE = "java.lang.ArrayIndexOutOfBoundsException";
  static final String NASE = "java.lang.NegativeArraySizeException";

  static String show(long[] v) {
    return v == null ? "null" : Arrays.toString(v);
  }

  static long[] randomValues(Elem e, Random r, int len) {
    long[] v = new long[len];
    for (int i = 0; i < len; i++) {
      v[i] = e.random(r);
    }
    return v;
  }

  static final int[] LENS = {0, 1, 3, 5};

  /** Positions and lengths at the edges of arrays of length 0 to 5, and at the ends of int. */
  static final int[] POS = {-1, 0, 1, 2, 3, 4, 5, 6, Integer.MIN_VALUE, Integer.MAX_VALUE, Integer.MAX_VALUE - 1};

  /** The outcome of a text model or a JVM call, with the arguments after it. */
  static final class Out {
    String outcome;
    long[] a;
    long[] b;

    boolean same(Out o) {
      return outcome.equals(o.outcome) && Arrays.equals(a, o.a) && Arrays.equals(b, o.b);
    }

    @Override
    public String toString() {
      return outcome + "; after " + show(a) + (b == a ? "" : " " + show(b));
    }
  }

  /**
   * The text's arraycopy on values. "arraycopy tests source and destination nulls before ranges. Otherwise require length >= 0,
   * each position >= 0 and <= its array length, and length <= arrayLength - position for both arrays, using mathematical integers
   * after signed decoding. Failure is JExn.arrayIndexOutOfBoundsException ... Zero length still validates both positions. Success
   * copies a saved source slice into the destination". With {@code same} the source and the destination are one array, the equal
   * path of ownership 5.2: "Capture source contents as a value before any destination write, copy the selected source slice into the
   * destination value, and write back the destination once through that path."
   */
  static Out textArraycopy(long[] src, int sp, long[] dst, int dp, int n, boolean same) {
    Out c = new Out();
    c.a = src == null ? null : src.clone();
    c.b = same ? c.a : dst == null ? null : dst.clone();
    if (src == null || dst == null) {
      c.outcome = NPE;
      return c;
    }
    long s = sp, d = dp, len = n, sl = src.length, dl = c.b.length;
    boolean math = len >= 0 && s >= 0 && s <= sl && d >= 0 && d <= dl && len <= sl - s && len <= dl - d;
    boolean ok = switch (plant) {
      case "range-int-add" -> n >= 0 && sp >= 0 && dp >= 0 && sp + n <= sl && dp + n <= dl; // 32-bit sums
      case "zero-len-unchecked" -> n == 0 || math;
      default -> math;
    };
    if (!ok) {
      c.outcome = AIOOBE;
      return c;
    }
    c.outcome = OK;
    if (!math) {
      return c; // a plant let through a range that has no cells: the wrong reading copies nothing
    }
    if (plant.equals("copy-in-place")) {
      for (int i = 0; i < n; i++) {
        c.b[dp + i] = c.a[sp + i]; // reads what an earlier step wrote, when the source is the destination
      }
      return c;
    }
    long[] saved = Arrays.copyOfRange(c.a, sp, sp + n); // the source contents as a value, before any destination write
    for (int i = 0; i < n; i++) {
      c.b[dp + i] = saved[i];
    }
    return c;
  }

  static Out jvmArraycopy(Elem e, Object s, int sp, Object d, int dp, int n) {
    Out o = new Out();
    try {
      e.arraycopy(s, sp, d, dp, n);
      o.outcome = OK;
    } catch (RuntimeException x) {
      o.outcome = x.getClass().getName();
    }
    o.a = s == null ? null : e.values(s);
    o.b = s != null && s == d ? o.a : d == null ? null : e.values(d);
    return o;
  }

  static void compare(Tally t, Out text, Out jvm, String what) {
    if (text.same(jvm)) {
      t.same();
    } else {
      t.differ(what + ": text " + text + ", JVM " + jvm);
    }
  }

  static void arraycopy(Map<String, Tally> t, Elem e) {
    String row = ARRAYCOPY + " [" + e.desc;
    Tally two = tally(t, row + ", two arrays]");
    Tally one = tally(t, row + ", one array as both: 5.2's equal path]");
    Random r = new Random(21 + e.desc.charAt(0));
    for (int sl : LENS) {
      for (int dl : LENS) {
        long[] sv = randomValues(e, r, sl);
        long[] dv = randomValues(e, r, dl);
        for (int sp : POS) {
          for (int dp : POS) {
            for (int n : POS) {
              Out text = textArraycopy(sv, sp, dv, dp, n, false);
              Out jvm = jvmArraycopy(e, e.make(sv), sp, e.make(dv), dp, n);
              if (text.same(jvm)) {
                two.same();
              } else {
                two.differ("(" + show(sv) + ", " + sp + ", " + show(dv) + ", " + dp + ", " + n + "): text " + text + ", JVM " + jvm);
              }
            }
          }
        }
      }
      long[] v = randomValues(e, r, sl);
      for (int sp : POS) {
        for (int dp : POS) {
          for (int n : POS) {
            Out text = textArraycopy(v, sp, v, dp, n, true);
            Object a = e.make(v);
            Out jvm = jvmArraycopy(e, a, sp, a, dp, n);
            if (text.same(jvm)) {
              one.same();
            } else {
              one.differ("(a = " + show(v) + ", " + sp + ", a, " + dp + ", " + n + "): text " + text + ", JVM " + jvm);
            }
          }
        }
      }
    }
    // A null operand: the null tests come before the ranges, whatever the positions and the length, and for both nulls.
    long[] v = randomValues(e, r, 3);
    for (int sp : POS) {
      for (int n : POS) {
        for (int which = 0; which < 3; which++) {
          long[] sv = which == 1 ? v : null, dv = which == 0 ? v : null;
          Out text = textArraycopy(sv, sp, dv, -sp, n, false);
          Out jvm = jvmArraycopy(e, sv == null ? null : e.make(sv), sp, dv == null ? null : e.make(dv), -sp, n);
          compare(two, text, jvm, "(" + show(sv) + ", " + sp + ", " + show(dv) + ", " + (-sp) + ", " + n + ")");
        }
      }
    }
  }

  /** "Whole-array fill tests null, then replaces every element with its boundary-typed value ... It succeeds for an empty array." */
  static void fill(Map<String, Tally> t, Elem e) {
    Tally f = tally(t, "java/util/Arrays#fill([" + e.desc + e.desc + ")V");
    Random r = new Random(31 + e.desc.charAt(0));
    for (int len = 0; len <= 6; len++) {
      for (int k = 0; k < 12; k++) {
        long[] v = randomValues(e, r, len);
        long x = e.random(r);
        Out text = new Out();
        text.outcome = OK;
        text.a = v.clone();
        for (int i = 0; i < text.a.length - (plant.equals("fill-skips-last") ? 1 : 0); i++) {
          text.a[i] = x;
        }
        Object a = e.make(v);
        Out jvm = new Out();
        try {
          e.fill(a, x);
          jvm.outcome = OK;
        } catch (RuntimeException ex) {
          jvm.outcome = ex.getClass().getName();
        }
        jvm.a = e.values(a);
        compare(f, text, jvm, "(" + show(v) + ", " + x + ")");
      }
    }
    Out text = new Out();
    text.outcome = NPE;
    Out jvm = new Out();
    try {
      e.fill(null, e.random(r));
      jvm.outcome = OK;
    } catch (RuntimeException ex) {
      jvm.outcome = ex.getClass().getName();
    }
    compare(f, text, jvm, "(null, v)");
  }

  /**
   * "copyOf tests null before negative requested length, which gives JExn.negativeArraySizeException. Success allocates a fresh array
   * of exactly that length, copies the first min(oldLength, newLength) cells and pads with the element's zero (false for Z). Equal
   * length and zero still allocate a fresh footprint." A length over the VM's limit is no_oom's, and is not tried. {@code b} holds
   * the result, {@code a} the argument after the call (5.2: copyOf writes nothing), and the outcome says whether the result is fresh.
   */
  static void copyOf(Map<String, Tally> t, Elem e) {
    Tally c = tally(t, "java/util/Arrays#copyOf([" + e.desc + "I)[" + e.desc);
    Random r = new Random(41 + e.desc.charAt(0));
    int[] news = {Integer.MIN_VALUE, -2, -1, 0, 1, 2, 3, 4, 5, 6, 7, 9, 17};
    for (int len = 0; len <= 6; len++) {
      long[] v = randomValues(e, r, len);
      for (int n : news) {
        Out text = new Out();
        text.a = v.clone();
        if (n < 0) {
          text.outcome = NASE;
        } else {
          text.b = new long[n];
          for (int i = 0; i < Math.min(len, n); i++) {
            text.b[i] = v[i];
          }
          text.outcome = plant.equals("copyOf-shares") && n == len ? "ok, the argument itself" : "ok, fresh";
        }
        compare(c, text, jvmCopyOf(e, e.make(v), n), "(" + show(v) + ", " + n + ")");
      }
    }
    for (int n : news) {
      Out text = new Out();
      text.outcome = plant.equals("copyOf-negative-first") && n < 0 ? NASE : NPE;
      compare(c, text, jvmCopyOf(e, null, n), "(null, " + n + ")");
    }
  }

  static final List<Object> RESULTS = new ArrayList<>();

  static Out jvmCopyOf(Elem e, Object a, int n) {
    Out o = new Out();
    try {
      Object out = e.copyOf(a, n);
      boolean fresh = out != a;
      for (Object earlier : RESULTS) {
        fresh &= earlier != out;
      }
      if (RESULTS.size() < 64) {
        RESULTS.add(out);
      }
      o.outcome = fresh ? "ok, fresh" : out == a ? "ok, the argument itself" : "ok, an earlier result";
      o.b = e.values(out);
    } catch (RuntimeException x) {
      o.outcome = x.getClass().getName();
    }
    o.a = a == null ? null : e.values(a);
    return o;
  }
}
