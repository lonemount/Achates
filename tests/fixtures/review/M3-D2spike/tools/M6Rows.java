import java.lang.invoke.MethodHandle;
import java.lang.invoke.MethodHandles;
import java.lang.invoke.MethodType;

/**
 * Review M3-D2spike, M6-T2b's reviewer step: where the values of tools/Compiled.lean's `#guard`s on the 14 M6 models come from.
 * Not run by run.sh (the guards are the pinned values; round 1's set compares the models with the JVM on many more inputs). Each line
 * calls the JVM row itself: the seven `java.lang.Integer`/`Long` rows directly, the seven Kotlin rows through method handles on the
 * pinned kotlin-stdlib (2.4.20, the CLI install's lib), so `UInt.constructor-impl` and the others are the library's code, not a copy.
 * `loop` is `w_loopUnsigned` statement for statement. Run, from the root, on the pinned JDK (Temurin 21):
 *   javac -d <out> tests/fixtures/review/M3-D2spike/tools/M6Rows.java
 *   java -cp <out>:frontend/cli/build/install/achates/lib/kotlin-stdlib-2.4.20.jar M6Rows
 * Its output at the step (2026-10-21) is the `#guard` values, each line `<row>(<args>) = <result>` or `= throw <class>`.
 */
public class M6Rows {
  static final MethodHandles.Lookup L = MethodHandles.publicLookup();

  static MethodHandle h(String c, String n, MethodType t) {
    try {
      return L.findStatic(Class.forName(c), n, t);
    } catch (ReflectiveOperationException e) {
      throw new IllegalStateException(c + "." + n, e);
    }
  }

  static final MethodType I_I = MethodType.methodType(int.class, int.class);
  static final MethodType II_I = MethodType.methodType(int.class, int.class, int.class);
  static final MethodType JJ_I = MethodType.methodType(int.class, long.class, long.class);
  static final MethodHandle UINT = h("kotlin.UInt", "constructor-impl", I_I);
  static final MethodHandle ULONG = h("kotlin.ULong", "constructor-impl", MethodType.methodType(long.class, long.class));
  static final MethodHandle UBYTE = h("kotlin.UByte", "constructor-impl", MethodType.methodType(byte.class, byte.class));
  static final MethodHandle USHORT = h("kotlin.UShort", "constructor-impl", MethodType.methodType(short.class, short.class));
  static final MethodHandle CMP = h("kotlin.jvm.internal.Intrinsics", "compare", II_I);
  static final MethodHandle UICMP = h("kotlin.UnsignedKt", "uintCompare", II_I);
  static final MethodHandle ULCMP = h("kotlin.UnsignedKt", "ulongCompare", JJ_I);

  interface Call {
    Object get() throws Throwable;
  }

  static void p(String what, Call c) {
    String v;
    try {
      v = String.valueOf(c.get());
    } catch (Throwable t) {
      v = "throw " + t.getClass().getName();
    }
    System.out.println(what + " = " + v);
  }

  static long loop(int i, long acc) throws Throwable {
    if (i >= 4) return acc;
    int u = (int) UINT.invokeExact(i * 1000000007);
    int q = Integer.divideUnsigned(u, i + 1);
    int r = Integer.remainderUnsigned(-u, 1000000007);
    int c = (int) UICMP.invokeExact(q, r);
    long w = Integer.toUnsignedLong(q + c);
    long v = (long) ULONG.invokeExact(w * -7046029254386353131L);
    long d = Long.divideUnsigned(v, (long) (i + 2));
    long m = Long.remainderUnsigned(-d, -1L);
    int k = Long.compareUnsigned(d, m);
    int s = (int) CMP.invokeExact(c, k);
    int t = (int) ULCMP.invokeExact(acc, m);
    byte b = (byte) UBYTE.invokeExact((byte) (s + t));
    short hh = (short) USHORT.invokeExact((short) (i * 1000000007));
    return loop(i + 1, ((acc ^ m) + (long) b) + (long) hh);
  }

  public static void main(String[] args) {
    int min = Integer.MIN_VALUE, max = Integer.MAX_VALUE;
    long lmin = Long.MIN_VALUE, lmax = Long.MAX_VALUE;
    p("Integer.divideUnsigned(-1, 2)", () -> Integer.divideUnsigned(-1, 2));
    p("Integer.divideUnsigned(MIN, -1)", () -> Integer.divideUnsigned(min, -1));
    p("Integer.divideUnsigned(7, 0)", () -> Integer.divideUnsigned(7, 0));
    p("Integer.remainderUnsigned(-1, 10)", () -> Integer.remainderUnsigned(-1, 10));
    p("Integer.remainderUnsigned(MIN, -1)", () -> Integer.remainderUnsigned(min, -1));
    p("Integer.remainderUnsigned(7, 0)", () -> Integer.remainderUnsigned(7, 0));
    p("Integer.compareUnsigned(-1, 1)", () -> Integer.compareUnsigned(-1, 1));
    p("Integer.compareUnsigned(0, MIN)", () -> Integer.compareUnsigned(0, min));
    p("Integer.compareUnsigned(5, 5)", () -> Integer.compareUnsigned(5, 5));
    p("Integer.toUnsignedLong(-1)", () -> Integer.toUnsignedLong(-1));
    p("Integer.toUnsignedLong(MIN)", () -> Integer.toUnsignedLong(min));
    p("Long.divideUnsigned(-1, 2)", () -> Long.divideUnsigned(-1L, 2L));
    p("Long.divideUnsigned(MIN, -1)", () -> Long.divideUnsigned(lmin, -1L));
    p("Long.divideUnsigned(7, 0)", () -> Long.divideUnsigned(7L, 0L));
    p("Long.remainderUnsigned(-1, 10)", () -> Long.remainderUnsigned(-1L, 10L));
    p("Long.remainderUnsigned(5, 0)", () -> Long.remainderUnsigned(5L, 0L));
    p("Long.compareUnsigned(-1, 0)", () -> Long.compareUnsigned(-1L, 0L));
    p("Long.compareUnsigned(MAX, MIN)", () -> Long.compareUnsigned(lmax, lmin));
    p("UInt.constructor-impl(-1)", () -> (int) UINT.invokeExact(-1));
    p("ULong.constructor-impl(MIN)", () -> (long) ULONG.invokeExact(lmin));
    p("UByte.constructor-impl(-128)", () -> (byte) UBYTE.invokeExact((byte) -128));
    p("UShort.constructor-impl(-1)", () -> (short) USHORT.invokeExact((short) -1));
    p("Intrinsics.compare(-1, 1)", () -> (int) CMP.invokeExact(-1, 1));
    p("Intrinsics.compare(MAX, MIN)", () -> (int) CMP.invokeExact(max, min));
    p("UnsignedKt.uintCompare(-1, 1)", () -> (int) UICMP.invokeExact(-1, 1));
    p("UnsignedKt.uintCompare(MAX, MIN)", () -> (int) UICMP.invokeExact(max, min));
    p("UnsignedKt.ulongCompare(MIN, MAX)", () -> (int) ULCMP.invokeExact(lmin, lmax));
    p("UnsignedKt.ulongCompare(0, -1)", () -> (int) ULCMP.invokeExact(0L, -1L));
    p("UnsignedKt.ulongCompare(9, 9)", () -> (int) ULCMP.invokeExact(9L, 9L));
    p("loop(0, 0)", () -> loop(0, 0L));
    p("loop(3, -1)", () -> loop(3, -1L));
  }
}
