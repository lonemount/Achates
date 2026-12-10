package achates.structure;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertInstanceOf;
import static org.junit.jupiter.api.Assertions.assertTrue;

import achates.ir.Ir;
import achates.lift.BlockForm;
import java.util.ArrayList;
import java.util.List;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.ValueSource;

/**
 * Array programs through {@code javac} and {@code ecj}, the lifter's block form and the structurer ({@link ArrayChecks}): every method
 * of the class is lifted, and agrees with the JVM on {@code null}, empty, short and aliased arrays and on the edge values of the
 * other parameters, as to its result, the exception it throws, and the contents that it leaves in its arguments. The shapes are the ones
 * that the rules L22 to L29 are about: element reads and writes of each element type, compound assignments (which javac writes with
 * {@code dup2}, {@code dup_x2} and {@code dup2_x2}), nulls in every position, rows of arrays of arrays, allocation with a negative or
 * zero count, and narrow types at the boundary.
 */
@Tag("fast")
class ArraysPipelineTest {
    static final String SOURCE = """
            package p;
            public class Arr {
                static int sum(int[] a) { int s = 0; for (int i = 0; i < a.length; i++) s += a[i]; return s; }
                static int sumEach(int[] a) { int s = 0; for (int x : a) s += x; return s; }
                static long lsum(long[] a) { long s = 0; for (long x : a) s += x; return s; }
                static void fill(int[] a, int v) { for (int i = 0; i < a.length; i++) a[i] = v; }
                static void fillRange(long[] a, long v, int lo, int hi) { for (int i = lo; i < hi; i++) a[i] = v; }
                static int first(int[] a) { return a[0]; }
                static int at(int[] a, int i) { return a[i]; }
                static void put(byte[] a, int i, int v) { a[i] = (byte) v; }
                static void putRaw(boolean[] a, int i, boolean v) { a[i] = v; }
                static char readChar(char[] a, int i) { return a[i]; }
                static short readShort(short[] a, int i) { return a[i]; }
                static byte readByte(byte[] a, int i) { return a[i]; }
                static boolean readFlag(boolean[] a, int i) { return a[i]; }
                static int widenBytes(byte[] a) { return a[0] + a[1]; }
                static int newLen(int n) { int[] a = new int[n]; return a.length; }
                static int newSum(int n, int v) { int[] a = new int[n]; for (int i = 0; i < n; i++) a[i] = v + i; int s = 0; for (int x : a) s += x; return s; }
                static int grid(int n, int m) { int[][] g = new int[n][m]; for (int i = 0; i < n; i++) for (int j = 0; j < m; j++) g[i][j] = i * m + j; return g[n - 1][m - 1]; }
                static int cube(int a, int b, int c) { long[][][] t = new long[a][b][c]; return t.length; }
                static int rows(int[][] g) { int s = 0; for (int[] r : g) for (int x : r) s += x; return s; }
                static int rowLen(int[][] g, int i) { return g[i].length; }
                static int cell(int[][] g, int i, int j) { return g[i][j]; }
                static void setCell(int[][] g, int i, int j, int v) { g[i][j] = v; }
                static int nullCheck(int[] a) { return a == null ? -1 : a.length; }
                static int nullLocal(int c) { int[] a = null; if (c > 0) a = new int[c]; return a == null ? 0 : a.length; }
                static int nullRow(int[][] g, int i) { int[] r = g[i]; return r == null ? -1 : r.length; }
                static int swap(int[] a, int i, int j) { int t = a[i]; a[i] = a[j]; a[j] = t; return t; }
                static int aliasRows(int[][] g) { g[0] = g[1]; g[0][0] = 5; return g[1][0]; }
                static int aliasTwo(int[] a, int[] b) { a[0] = 1; b[0] = 2; return a[0]; }
                static int[] copy(int[] a) { int[] b = new int[a.length]; for (int i = 0; i < a.length; i++) b[i] = a[i]; return b; }
                static int[] retNull(boolean c) { return c ? null : new int[2]; }
                static int[] retParam(int[] a) { return a; }
                static int compound(int[] a, int i) { a[i] += 3; a[i]++; ++a[i]; a[i] <<= 2; return a[i]; }
                static long lcompound(long[] a, int i) { a[i] += 3; a[i]--; return a[i]++; }
                static int bcompound(byte[] a, int i) { a[i] += 100; a[i] *= 3; a[i]++; return a[i]; }
                static int scompound(short[] a, int i) { a[i] += 30000; a[i] -= 1; return a[i]--; }
                static int ccompound(char[] a, int i) { a[i] += 40000; a[i]++; return a[i]; }
                static int chain(char[] a, int i) { a[i] = a[i + 1] = 'x'; return a[i]; }
                static int valueOfStore(int[] a, int i, int v) { return a[i] = v; }
                static long valueOfLongStore(long[] a, int i, long v) { return a[i] = v; }
                static int rowStore(int[][] g, int[] r) { return (g[0] = r).length; }
                static int postIndex(int[] a, int i) { return a[i++] + a[i++] * a[i]; }
                static int order(int[] a, int[] b, int i) { return a[i] + b[i]; }
                static int divIdx(int[] a, int i, int j) { return a[i / j]; }
                static int divVal(int[] a, int i, int j) { a[i] = i / j; return a[i]; }
                static int flip(boolean[] f, int i) { f[i] = !f[i]; return f[i] ? 1 : 0; }
                static int ternary(boolean c, int[] a, int[] b, int i) { return (c ? a : b)[i]; }
                static int lenJoin(boolean c, int[] a, int[] b) { return (c ? a : b).length; }
                static int switchArr(int[] a, int k) { switch (k) { case 0: return a[0]; case 1: a[0]++; return a[0]; case 7: return a.length; default: return -1; } }
                static int paramAssign(int[] a, int[] b) { a = b; return a.length; }
                static int deep(int[][][] c) { return c[0][0][0]; }
                static int byteIndex(byte b, int[] a) { return a[b]; }
                static int charIndex(char c, int[] a) { return a[c]; }
                static boolean flagOf(int[] a) { return a != null && a.length > 1; }
                static byte byteOf(int x) { return (byte) x; }
                static short shortOf(int x) { return (short) x; }
                static char charOf(int x) { return (char) x; }
                static byte byteSum(byte a, byte b) { return (byte) (a + b); }
                static char charAdd(char c, int d) { return (char) (c + d); }
                static short shortParam(short s) { return s; }
                static void setFirst(int[] a) { a[0] = 1; }
                static void earlyReturn(int[] a, int i) { if (i < 0) return; a[i] = 1; }
                static void nothing() { }
                static int loopNull(int[] a, int n) { int s = 0; for (int i = 0; i < n && i < 4; i++) { if (a == null) break; s += a.length; } return s; }
                static int whileIdx(int[] a, int x) { int i = 0; while (i < a.length && a[i] != x) i++; return i; }
                static int bubble(int[] a) { int n = a.length; int w = 0; for (int i = 0; i < n; i++) for (int j = 0; j + 1 < n - i; j++) if (a[j] > a[j + 1]) { int t = a[j]; a[j] = a[j + 1]; a[j + 1] = t; w++; } return w; }
                static int mixed(int[] a, long[] b, int i) { a[i] = (int) b[i]; b[i] = a[i]; return a.length + b.length; }
                static int newThenUse(int n) { int[] a = new int[n]; a[0] = n; return a[0]; }
                static int newTwo(int n, int m) { int[][] g = new int[n][m]; return g.length * 100 + (n > 0 ? g[0].length : -1); }
                static int unusedAlloc(int n) { int[] u = new int[n]; return n; }
                static int dropRead(int[] a, int i) { int t = a[i]; return 7; }
                static int lenOnly(int[] a) { return a.length; }
                static int doubleLen(int[] a, int[] b) { return a.length + b.length; }
                static int lenAfterAssign(int[] a, int[] b) { int n = a.length + (a = b).length; return n; }
                static int boolSum(boolean[] f) { int s = 0; for (boolean x : f) if (x) s++; return s; }
                static int lengthIndex(int[] a) { return a[a.length - 1]; }
                static int castInts(int x) { int a = (byte) x; int b = (short) x; int c = (char) x; return a * 3 + b * 5 + c * 7; }
                static int castOrder(int x) { return (byte) (x + 200) + (char) (x - 1) + (short) (x * 300); }
                static int castLoad(byte[] a, int i) { return (byte) (a[i] + 100); }
                static int castStore(short[] a, int i, int v) { a[i] = (short) (v + 40000); return a[i] + (char) a[i]; }
            }
            """;

    private static List<String> ids(Pipeline.Built built) throws Exception {
        return Checks.ids(built.classes(), "p.Arr");
    }

    private static void everyMethodAgrees(String compiler, int cap) throws Exception {
        Pipeline.Built built = Pipeline.Built.compile(compiler, "Arr.java", SOURCE);
        int methods = 0;
        for (String id : ids(built)) {
            assertTrue(ArrayChecks.sameAsJvm(built, id, cap) != null, id + " is refused");
            methods++;
        }
        assertEquals(79, methods, compiler);
    }

    @ParameterizedTest
    @ValueSource(strings = {"javac", "ecj"})
    void everyMethodAgreesWithTheJvm(String compiler) throws Exception {
        everyMethodAgrees(compiler, 90);
    }

    /** The deep tier: 3,000 argument tuples for each method. */
    @Tag("deep")
    @ParameterizedTest
    @ValueSource(strings = {"javac", "ecj"})
    void everyMethodAgreesWithTheJvmOnManyMoreInputs(String compiler) throws Exception {
        everyMethodAgrees(compiler, 3000);
    }

    @Test
    void theNarrowReturnsAreWrittenWithTheConversionOfL7() throws Exception {
        Pipeline.Built built = Pipeline.Built.javac(Compile.java("p.Arr", SOURCE));
        Ir.Lifted m = Pipeline.structured(built, "p.Arr#byteOf(I)B");
        assertEquals(1, m.code().size());
        assertEquals(new Ir.Conv(Ir.ConvOp.toByte, new Ir.Conv(Ir.ConvOp.i2b, new Ir.Load(new Ir.LocalPlace("x")))), assertInstanceOf(Ir.Return.class, m.code().get(0)).value(),
                "(byte) x returned from a method of type byte is toByte(i2b(x)): L9 forbids dropping the cast, L7 narrows what is returned");
        BlockForm.Lifted form = Pipeline.block(built, "p.Arr#shortParam(S)S");
        assertEquals(2, form.blocks().size(), "the entry block of the copy (L14) and the block of the code");
    }
}
