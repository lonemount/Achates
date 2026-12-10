package achates.lift;

import static org.objectweb.asm.Opcodes.*;

import java.io.IOException;
import java.net.URI;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import javax.tools.JavaCompiler;
import javax.tools.JavaFileObject;
import javax.tools.SimpleJavaFileObject;
import javax.tools.ToolProvider;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.Label;
import org.objectweb.asm.MethodVisitor;
import org.objectweb.asm.Type;

/**
 * SCRATCH, M3-T1a (second reading): targeted cases for the places where the text of sections 2.5, 6 and 7 can be read two ways,
 * each run through both pipelines (the documents compared byte for byte). {@code Lift2Cases [java|asm|all] [name-filter]}.
 */
final class Lift2Cases {
    static Path compile(String source, String gflag) throws IOException {
        Path dir = Files.createTempDirectory("lift2-classes");
        JavaCompiler jc = ToolProvider.getSystemJavaCompiler();
        JavaFileObject fo = new SimpleJavaFileObject(URI.create("string:///p/A.java"), JavaFileObject.Kind.SOURCE) {
            @Override
            public CharSequence getCharContent(boolean ignore) {
                return source;
            }
        };
        var out = new java.io.StringWriter();
        boolean ok = jc.getTask(out, null, null, List.of(gflag, "--release", "21", "-d", dir.toString(), "-proc:none"), null, List.of(fo)).call();
        if (!ok) {
            throw new IOException("javac failed:\n" + out + "\n" + source);
        }
        return dir;
    }

    // ------------------------------------------------------------------ sources

    static String neg(int n, String leaf) {
        return "-(".repeat(n) + leaf + ")".repeat(n);
    }

    static String deepNull(int n) {
        String e = neg(n, "x");
        StringBuilder sb = new StringBuilder("package p;\npublic class A {\n");
        String[] types = {"int", "long", "byte", "short", "char", "boolean"};
        for (String t : types) {
            String idx = t.equals("boolean") ? "x" : e;
            String v = switch (t) {
                case "long" -> "(long) 1";
                case "boolean" -> "true";
                default -> "(" + t + ") 1";
            };
            sb.append("    static ").append(t).append(" rd_").append(t).append("(int x) { ").append(t).append("[] a = null; return a[").append(idx).append("]; }\n");
            sb.append("    static void wr_").append(t).append("(int x) { ").append(t).append("[] a = null; a[").append(idx).append("] = ").append(v).append("; }\n");
            sb.append("    static int len_").append(t).append("(int x) { ").append(t).append("[] a = null; return a.length + ").append(e).append("; }\n");
        }
        sb.append("    static int[][] mk(int x) { return new int[").append(e).append("][").append(e).append("]; }\n");
        sb.append("    static int rows(int x) { int[][] m = null; return m[").append(e).append("][x]; }\n");
        sb.append("}\n");
        return sb.toString();
    }

    static final String NAMES = """
        package p;
        public class A {
            static long dup1(int a, long b) {
                long r = 0;
                { int x = a; r += x; }
                { long x = b; r += x; }
                { int[] x = new int[3]; r += x.length; }
                { long[] x = new long[2]; r += x.length; }
                { int[] x = null; r += (x == null) ? 1 : 2; }
                return r;
            }
            static int dup2(int[] a, int b) {
                int t1 = b;
                int t2 = t1++ + t1;
                int s0 = t2;
                int s1 = s0++ + s0;
                int p0 = 1, p1 = 2, l1 = 3, l2 = 4, l3 = 5;
                int[] t3 = a;
                t3[t1 & 1] = t3[s1 & 1] + p0 + p1 + l1 + l2 + l3;
                return t1 + s1 + t3.length;
            }
            static int dup3(int a, int b) {
                int s0 = a > b ? a : b;
                int s1 = s0 > 0 ? s0 : -s0;
                int x = (a > 0 ? 1 : 2) + (b > 0 ? s0 : s1);
                return x + (s0 > 1 ? s1++ : s1--) + s1;
            }
            static int dup4(int p1, int p0) {
                int p2 = p1 + p0;
                int t1 = p2;
                for (int l0 = 0; l0 < p1; l0++) { t1 += l0; int t2 = t1; t1 = t2 + 1; }
                return t1;
            }
            static int dup5(boolean b, byte c, short s, char ch) {
                boolean b_1 = !b;
                int c_1 = c + s + ch;
                return b_1 ? c_1 : -c_1;
            }
        }
        """;

    static final String CALLS = """
        package p;
        public class A {
            static int g1(int a) { return a + 1; }
            static long g2(long a, int b) { return a + b; }
            static void v1(int[] a) { a[0] = 1; }
            static int[] mk(int n) { return new int[n]; }
            static short sh(int a) { return (short) a; }
            static byte by(int a) { return (byte) a; }
            static char ch(int a) { return (char) a; }
            static boolean bz(boolean b) { return !b; }
            static boolean pz(int a) { return a > 0; }
            static int callsAll(int a, int[] arr) {
                int r = g1(a); r += (int) g2(a, a); v1(arr); int[] q = mk(a); 
                return r + q.length;
            }
            static int zcall(int a) { return bz(a > 0) ? 1 : 0; }
            static int zres(int a) { return pz(a) ? 1 : 0; }
            static int viaCycle(int a) { return a <= 0 ? 0 : viaCycle(a - 1) + 1; }
            static int ignored(int a) { g1(a); g2(a, 1); pz(a); return 0; }
            static float fl(int a) { return a; }
            static int callFl(int a) { fl(a); return a; }
            static double dd(int a) { return a; }
            static int callDd(int a) { dd(a); return 1; }
            static String str(int a) { return "x"; }
            static int callStr(int a) { str(a); return a; }
            static int nested(int a) { return g1(g1(g1(a))) + (int) g2(g1(a), g1(a)); }
            static int cond(int a) { return g1(a > 0 ? a : -a); }
            static int loopCall(int n) { int r = 0; for (int i = 0; i < n; i++) { r += g1(i); g1(r); } return r; }
            static int callArr(int[] a) { v1(a); v1(null); int[] b = mk(3); v1(b); return b.length + mk(2).length; }
            static int callMath(int a) { return Math.abs(a) + Math.max(a, 2); }
            static int callVoidNull(int a) { v1(null); return a; }
            static long callArgs(long a, int b) { return g2(a, b) + g2(g2(a, b), b); }
            static void sink(int a) { }
            static int callSink(int a) { sink(a); sink(g1(a)); return a; }
        }
        """;

    static final String NARROWCALLS = """
        package p;
        public class A {
            static short sh(int a) { return (short) a; }
            static int useSh(int a) { return sh(a) + 1; }
        }
        """;

    static final String CLASSRESULTS = """
        package p;
        public class A {
            static String str(int a) { return "x"; }
            static int callStr2(int a) { String s = str(a); return a; }
        }
        """;

    static final String CLASSRESULTS3 = """
        package p;
        public class A {
            static String str(int a) { return "x"; }
            static int callStr3(int a) { String s = str(a); String t = a > 0 ? s : str(1); return a; }
        }
        """;

    static final String KITCHEN = """
        package p;
        public class A {
            static int init1(int x) { int[] a = {1, 2, x, 4}; return a[2] + a.length; }
            static long init2(long y) { long[] a = {y, 2L, -y}; return a[0] + a[2]; }
            static int init3() { byte[] b = {1, -2, 3}; char[] c = {'a', 'b'}; short[] s = {5, 6}; boolean[] z = {true, false, true}; return b[1] + c[0] + s[1] + (z[2] ? 1 : 0); }
            static int init4(int x) { int[][] m = {{1, 2}, {3, x}}; return m[1][1]; }
            static int init5(int x) { int[][] m = new int[2][]; m[0] = new int[]{1}; m[1] = new int[x]; return m[0][0]; }
            static int nestedIdx(int[] a, int i) { return a[a[i & 1] & 1]; }
            static void postInc(int[] a, int i) { a[i++] = a[--i] + a[i++]; }
            static int compound(byte[] b, char[] c, short[] s, boolean[] z, int i) { b[i] += 3; b[i]++; --b[i]; c[i] *= 2; c[i] >>= 1; s[i] <<= 2; s[i] -= 7; z[i] ^= true; z[i] &= i > 0; z[i] |= i < 3; return b[i] + c[i] + s[i]; }
            static long lcompound(long[] a, int i, long v) { a[i] += v; a[i] <<= 3; a[i] >>>= 1; a[i]--; return a[i]++ + ++a[i]; }
            static int chain(int[] a, int[] b, int[] c, int i) { return a[i] = b[i] = c[i] = i * 2; }
            static int chain2(int x, int y, int z) { return x = y = z = x + y; }
            static int tern(int[] a, boolean f, int i) { return (f ? a : null) == null ? 0 : a[i]; }
            static int tern2(int[] a, int[] b, boolean f) { return (f ? a : b).length; }
            static int tern3(int[] a, int[] b, boolean f, int i) { (f ? a : b)[i] = 3; return a[0]; }
            static int sw(int x) { switch (x) { case 1: case 2: return 5; case 5: x++; case 9: x += 2; break; case 10000: return 1; default: x--; } return x; }
            static int sw2(char c) { switch (c) { case 'a': return 1; case 'b': return 2; default: return 0; } }
            static int sw3(int x) { int r = 0; switch (x & 3) { case 0: r = 1; break; case 1: r = 2; break; case 2: r = 3; break; case 3: r = 4; } return r; }
            static int loops(int[] a) { int s = 0; outer: for (int i = 0; i < a.length; i++) { for (int j = i; j < a.length; j++) { if (a[j] == 0) continue outer; if (a[j] < 0) break outer; s += a[j]; } } return s; }
            static int whileTrue(int[] a) { int i = 0; while (true) { if (a[i] == 0) break; i++; } return i; }
            static int doWhile2(int[] a) { int i = 0; do { i++; if (i > 5) break; } while (a[i] != 0); return i; }
            static boolean and(int[] a, int[] b) { return a != null && b != null && a.length == b.length; }
            static boolean or(int[] a, int[] b) { return a == null || b == null || a.length != b.length; }
            static boolean notn(int[] a) { return !(a == null); }
            static int cmp(int a, long b) { return (a > b ? 1 : 0) + (b >= a ? 2 : 0) + (a != b ? 4 : 0); }
            static long mix(int a, long b, byte c, short d, char e) { return a + b + c + d + e; }
            static int shifts(int a, long b) { return (a << 33) + (int) (b >> 65) + (a >>> 2) + (int) (b << a); }
            static int negs(int a) { return -a + ~a + (a ^ -1); }
            static long cast(int a, long b) { return (byte) a + (short) b + (char) a + (int) b + (long) a; }
            static boolean bools(boolean a, boolean b, int c) { boolean x = a & b; x |= a ^ b; x &= !a; return x == (c > 0); }
            static int arrLenLoop(int[][] m) { int s = 0; for (int[] row : m) for (int v : row) s += v; return s; }
            static int[] ret1(int n) { return new int[n]; }
            static int[][] ret2(int a, int b) { return new int[a][b]; }
            static int[][][] ret3(int a) { return new int[a][a][a]; }
            static void swap(int[] a, int i, int j) { int t = a[i]; a[i] = a[j]; a[j] = t; }
            static int rec(int n) { return n <= 0 ? 0 : n + rec(n - 1); }
            static int ev(int n) { return n == 0 ? 1 : od(n - 1); }
            static int od(int n) { return n == 0 ? 0 : ev(n - 1); }
            static void vcall(int[] a) { swap(a, 0, 1); }
            static int icall(int a) { return rec(a) + ev(a) + od(a); }
            static int nullTests(int[] a, int[] b) { int r = 0; if (a == null) r++; if (b != null) r += 2; if (a == b) r += 4; return r; }
            static int nullTests2(int[] a) { return a == null ? -1 : a.length; }
            static boolean isNull(int[] a) { return a == null; }
            static int[] orElse(int[] a, int[] b) { return a != null ? a : b; }
            static int whileNull(int[][] m) { int i = 0; while (i < m.length && m[i] != null) i++; return i; }
            static long arrLong(long[][] m, int i, int j) { return m[i][j] + m[j][i]; }
            static void clearRows(int[][] m) { for (int i = 0; i < m.length; i++) m[i] = null; }
            static void rowsCopy(int[][] m, int[] r) { m[0] = r; m[1] = m[0]; m[2] = null; m[3] = new int[2]; }
            static int condInc(int[] a, int i) { return a[i] > 0 ? a[i]++ : --a[i]; }
            static int bigConst(int[] a) { a[0] = 0x7fffffff; a[1] = -2147483648; a[2] = 32768; a[3] = -32769; a[4] = 127; a[5] = 128; return a[2]; }
            static long bigLong(long[] a) { a[0] = 0x7fffffffffffffffL; a[1] = 4294967296L; a[2] = -1L; a[3] = 1; return a[0]; }
            static int ifs(int x, int y) { if (x > 0) { if (y > 0) return 1; else return 2; } else if (y < 0) return 3; return 4; }
            static int ifs2(int x, int y, int z) { return x > 0 && y > 0 || z > 0 ? x : y > z ? y : z; }
        }
        """;

    static final String MANY = """
        package p;
        public class A {
            static int many(float f, Object o, String s) {
                synchronized (o) {
                    try { int x = (int) f; Object q = new Object(); } catch (Exception e) { }
                }
                return s.length() + o.hashCode();
            }
            static Object[] anews(int n) { Object[] a = new String[n]; int[][] b = new int[n][]; return a; }
            static int[][][] fewer(int n) { return new int[n][n][]; }
            static String[][] strs(int n) { return new String[n][n]; }
            static float[] fl(int n) { return new float[n]; }
            static double[][] dbl(int n) { return new double[n][n]; }
            static int sw(int a, String s) { switch (s) { case "a": return 1; case "b": return a; default: return 0; } }
            static int ind(int a) { Runnable r = () -> {}; return a; }
            static int cast(Object o) { return ((int[]) o).length; }
            static int instance(Object o) { return o instanceof int[] ? 1 : 0; }
            static long fl2(float a, double b) { return (long) (a + b); }
            static void thr(int a) { throw new RuntimeException(); }
            static int cmpa(int[] a, int[] b) { return a == b ? 1 : 2; }
            static boolean isn(int[] a) { return a == null; }
            static int merge(int[] a, long[] b, boolean c) { Object o = c ? a : b; Object p = o; return 1; }
            static void merge2(int[] a, long[] b, boolean c) { Object o = c ? a : b; }
            static int merge3(int[] a, int[][] b, boolean c) { Object o = c ? a : b; Object p = o; return o == p ? 1 : 0; }
            static void objs(Object o) { }
            static void nulls() { int[][] m = null; Object x = m; }
            static int nullrow() { int[][] m = null; return m[0].length; }
            static void nullrow2() { int[][] m = null; m[0] = null; }
            static void nullrow3(int[][] m) { m = null; m[0] = new int[1]; }
        }
        """;

    static final String ARRS = """
        package p;
        public class A {
            static int tern(int[] a, long[] b, boolean c) { int[] t = c ? a : null; return t == null ? 0 : t[0]; }
            static int tern2(boolean c) { int[] t = c ? null : new int[2]; return t == null ? 0 : t.length; }
            static int tern3(boolean c, boolean d) { int[] t = c ? (d ? null : new int[1]) : null; return t == null ? 0 : 1; }
            static int[] tern4(boolean c, int[] a) { return c ? a : null; }
            static int[][] tern5(boolean c, int[][] a) { int[][] r = c ? a : null; if (r != null) r[0] = null; return r; }
            static int reuse(int[] a, long[] b) { int[] x = a; x[0] = 1; long[] y = b; y[0] = 2; x = null; return y.length; }
            static int reuse2(int[] a, boolean c) { int[] x = a; if (c) x = null; return x == null ? 1 : x.length; }
            static int reuse3(int[] a, boolean c) { int[] x = null; if (c) x = a; return x == null ? 1 : x.length; }
            static int reuse4(int[] a, long[] b, boolean c) { int[] x = a; long[] y = b; int s = 0; if (c) { x = null; } else { y = null; } return s; }
            static int sw(int k, int[] a) {
                int r = 0;
                switch (k) { case 1: r += a[0]; case 2: r += 2; break; case 100: r += 5; break; case -3: r--; default: r += a.length; }
                switch (k + 1) { case 1: case 2: case 3: r++; break; case 4: r += 2; }
                return r;
            }
            static int shorts(short[] a, char[] b, byte[] c, boolean[] d) { return a[0] + b[0] + c[0] + (d[0] ? 1 : 0); }
            static void stores(short[] a, char[] b, byte[] c, boolean[] d, int v) { a[0] = (short) v; b[0] = (char) v; c[0] = (byte) v; d[0] = (v & 1) != 0; a[1] += v; b[1] += v; c[1] += v; d[1] |= v > 0; }
            static long wide(long[] a, int i, long v) { a[i] = v; a[i + 1] += v; return a[i]++ + --a[i]; }
            static int chain(int[] a, int[] b, int i) { return a[i] = b[i] = i; }
            static long chain2(long[] a, long[] b, int i) { return a[i] = b[i] = i; }
            static int ret(int x) { return x; }
            static byte rb(int x) { return (byte) x; }
            static short rs(int x) { return (short) (x * 3); }
            static char rc(int x) { return (char) (x - 1); }
            static boolean rz(int x) { return x > 3; }
            static void rv(int x) { if (x > 0) return; x++; }
            static boolean rz2(boolean a, boolean b) { return a ^ b; }
            static int[][] grid(int n, int m) { int[][] g = new int[n][m]; g[0][0] = n; return g; }
            static int[][][] grid3(int n) { return new int[n][2][3]; }
            static long[][] rows(int n) { long[][] g = new long[2][n]; g[1][0] = 5; return g; }
            static int loopEnter(int[] a) { int s = 0; for (int i = 0; i < a.length; i++) { if (a[i] < 0) continue; if (a[i] > 100) break; s += a[i]; } return s; }
            static int dowhile(int[] a, int n) { int i = 0; do { a[i % a.length]++; i += 3; } while (i < n); return i; }
            static int labeled(int[][] m) { int s = 0; outer: for (int i = 0; i < m.length; i++) { for (int j = 0; j < m[i].length; j++) { if (m[i][j] < 0) break outer; if (m[i][j] == 0) continue outer; s += m[i][j]; } } return s; }
            static int nested(int n) { int[] a = new int[n]; int[] b = a; b[0] = 1; int[] c = n > 3 ? a : b; return c[0]; }
        }
        """;

    // ------------------------------------------------------------------ assembled cases

    static final class Asm {
        final ClassWriter cw;

        Asm() {
            cw = new ClassWriter(ClassWriter.COMPUTE_FRAMES | ClassWriter.COMPUTE_MAXS) {
                @Override
                protected String getCommonSuperClass(String a, String b) {
                    return "java/lang/Object";
                }
            };
            cw.visit(V21, ACC_PUBLIC, "p/A", null, "java/lang/Object", null);
        }

        MethodVisitor m(String name, String desc) {
            MethodVisitor mv = cw.visitMethod(ACC_PUBLIC | ACC_STATIC, name, desc, null, null);
            mv.visitCode();
            return mv;
        }

        void end(MethodVisitor mv) {
            mv.visitMaxs(0, 0);
            mv.visitEnd();
        }

        Path done() throws IOException {
            cw.visitEnd();
            Path dir = Files.createTempDirectory("lift2-asm");
            Files.createDirectories(dir.resolve("p"));
            Files.write(dir.resolve("p/A.class"), cw.toByteArray());
            return dir;
        }
    }

    static final String INTR = "kotlin/jvm/internal/Intrinsics";

    static Path asmIntrinsics() throws IOException {
        Asm a = new Asm();
        MethodVisitor mv;
        // (a) null entry given to checkNotNullParameter
        mv = a.m("nullParam", "()I");
        mv.visitInsn(ACONST_NULL);
        mv.visitLdcInsn("p");
        mv.visitMethodInsn(INVOKESTATIC, INTR, "checkNotNullParameter", "(Ljava/lang/Object;Ljava/lang/String;)V", false);
        mv.visitInsn(ICONST_0);
        mv.visitInsn(IRETURN);
        a.end(mv);
        // (b) null entry given to checkNotNull
        mv = a.m("nullNn", "()I");
        mv.visitInsn(ACONST_NULL);
        mv.visitMethodInsn(INVOKESTATIC, INTR, "checkNotNull", "(Ljava/lang/Object;)V", false);
        mv.visitInsn(ICONST_0);
        mv.visitInsn(IRETURN);
        a.end(mv);
        // (c) dup of a null entry, then the platform-type check, then the null is used as an int[]
        mv = a.m("nullExpr", "()I");
        mv.visitInsn(ACONST_NULL);
        mv.visitInsn(DUP);
        mv.visitLdcInsn("f()");
        mv.visitMethodInsn(INVOKESTATIC, INTR, "checkNotNullExpressionValue", "(Ljava/lang/Object;Ljava/lang/String;)V", false);
        mv.visitInsn(ARRAYLENGTH);
        mv.visitInsn(IRETURN);
        a.end(mv);
        // (d) the three on an array parameter, and the array used afterwards
        mv = a.m("arrParams", "([I[J)I");
        mv.visitVarInsn(ALOAD, 0);
        mv.visitLdcInsn("a");
        mv.visitMethodInsn(INVOKESTATIC, INTR, "checkNotNullParameter", "(Ljava/lang/Object;Ljava/lang/String;)V", false);
        mv.visitVarInsn(ALOAD, 1);
        mv.visitLdcInsn("b");
        mv.visitMethodInsn(INVOKESTATIC, INTR, "checkNotNullParameter", "(Ljava/lang/Object;Ljava/lang/String;)V", false);
        mv.visitVarInsn(ALOAD, 0);
        mv.visitInsn(DUP);
        mv.visitMethodInsn(INVOKESTATIC, INTR, "checkNotNull", "(Ljava/lang/Object;)V", false);
        mv.visitInsn(ARRAYLENGTH);
        mv.visitInsn(IRETURN);
        a.end(mv);
        // (e) an ldc of a String before a call of the same name with another descriptor: an ordinary call, and the ldc is refused or not
        mv = a.m("otherDesc", "()I");
        mv.visitLdcInsn("x");
        mv.visitLdcInsn("y");
        mv.visitMethodInsn(INVOKESTATIC, INTR, "checkNotNullParameter", "(Ljava/lang/String;Ljava/lang/String;)V", false);
        mv.visitInsn(ICONST_0);
        mv.visitInsn(IRETURN);
        a.end(mv);
        // (f) a nop between the ldc and the call
        mv = a.m("nopBetween", "([I)I");
        mv.visitVarInsn(ALOAD, 0);
        mv.visitLdcInsn("x");
        mv.visitInsn(NOP);
        mv.visitMethodInsn(INVOKESTATIC, INTR, "checkNotNullParameter", "(Ljava/lang/Object;Ljava/lang/String;)V", false);
        mv.visitInsn(ICONST_0);
        mv.visitInsn(IRETURN);
        a.end(mv);
        // (g) the call is a jump target: the ldc and the call are in two blocks
        mv = a.m("leaderCall", "([II)I");
        Label l = new Label();
        mv.visitVarInsn(ALOAD, 0);
        mv.visitVarInsn(ILOAD, 1);
        mv.visitLdcInsn("x");
        mv.visitJumpInsn(IFEQ, l);
        mv.visitInsn(ICONST_0);
        mv.visitInsn(IRETURN);
        mv.visitLabel(l);
        mv.visitMethodInsn(INVOKESTATIC, INTR, "checkNotNullParameter", "(Ljava/lang/Object;Ljava/lang/String;)V", false);
        mv.visitInsn(ICONST_1);
        mv.visitInsn(IRETURN);
        a.end(mv);
        // (h) a text constant that nothing takes
        mv = a.m("lonelyLdc", "()I");
        mv.visitLdcInsn("x");
        mv.visitInsn(POP);
        mv.visitInsn(ICONST_0);
        mv.visitInsn(IRETURN);
        a.end(mv);
        // (i) checkNotNull on a null entry that came through a join with an int[]
        mv = a.m("joinNull", "(I[I)I");
        Label e1 = new Label(), j = new Label();
        mv.visitVarInsn(ILOAD, 0);
        mv.visitJumpInsn(IFEQ, e1);
        mv.visitVarInsn(ALOAD, 1);
        mv.visitJumpInsn(GOTO, j);
        mv.visitLabel(e1);
        mv.visitInsn(ACONST_NULL);
        mv.visitLabel(j);
        mv.visitMethodInsn(INVOKESTATIC, INTR, "checkNotNull", "(Ljava/lang/Object;)V", false);
        mv.visitInsn(ICONST_0);
        mv.visitInsn(IRETURN);
        a.end(mv);
        // (j) two null entries, a dup_x1 under an int
        mv = a.m("dupNull", "(I)I");
        mv.visitInsn(ACONST_NULL);
        mv.visitVarInsn(ILOAD, 0);
        mv.visitInsn(DUP_X1);
        mv.visitInsn(POP);
        mv.visitInsn(SWAP);
        mv.visitInsn(POP);
        mv.visitInsn(ARRAYLENGTH);
        mv.visitInsn(IRETURN);
        a.end(mv);
        return a.done();
    }

    static Path asmCalls() throws IOException {
        Asm a = new Asm();
        MethodVisitor mv;
        mv = a.m("g", "(I)I");
        mv.visitVarInsn(ILOAD, 0);
        mv.visitInsn(IRETURN);
        a.end(mv);
        mv = a.m("lg", "(J)J");
        mv.visitVarInsn(LLOAD, 0);
        mv.visitInsn(LRETURN);
        a.end(mv);
        // nop between the call and the pop
        mv = a.m("nopPop", "(I)I");
        mv.visitVarInsn(ILOAD, 0);
        mv.visitMethodInsn(INVOKESTATIC, "p/A", "g", "(I)I", false);
        mv.visitInsn(NOP);
        mv.visitInsn(POP);
        mv.visitInsn(ICONST_1);
        mv.visitInsn(IRETURN);
        a.end(mv);
        // the pop is a jump target
        mv = a.m("leaderPop", "(I)I");
        Label l = new Label();
        mv.visitVarInsn(ILOAD, 0);
        mv.visitVarInsn(ILOAD, 0);
        mv.visitJumpInsn(IFEQ, l);
        mv.visitMethodInsn(INVOKESTATIC, "p/A", "g", "(I)I", false);
        mv.visitLabel(l);
        mv.visitInsn(POP);
        mv.visitInsn(ICONST_1);
        mv.visitInsn(IRETURN);
        a.end(mv);
        // pop2 after an int call (the call keeps its temporary) and pop after a long call (not a pop)
        mv = a.m("pop2Int", "(I)I");
        mv.visitVarInsn(ILOAD, 0);
        mv.visitVarInsn(ILOAD, 0);
        mv.visitMethodInsn(INVOKESTATIC, "p/A", "g", "(I)I", false);
        mv.visitInsn(POP2);
        mv.visitInsn(ICONST_1);
        mv.visitInsn(IRETURN);
        a.end(mv);
        mv = a.m("popLong", "(J)I");
        mv.visitVarInsn(LLOAD, 0);
        mv.visitMethodInsn(INVOKESTATIC, "p/A", "lg", "(J)J", false);
        mv.visitInsn(POP2);
        mv.visitInsn(ICONST_1);
        mv.visitInsn(IRETURN);
        a.end(mv);
        // a call whose result is duplicated and popped once
        mv = a.m("dupCall", "(I)I");
        mv.visitVarInsn(ILOAD, 0);
        mv.visitMethodInsn(INVOKESTATIC, "p/A", "g", "(I)I", false);
        mv.visitInsn(DUP);
        mv.visitInsn(POP);
        mv.visitInsn(IRETURN);
        a.end(mv);
        // a call with a null array and an int array to a callee that has no model
        mv = a.m("fill", "([II)V");
        mv.visitInsn(RETURN);
        a.end(mv);
        mv = a.m("callFill", "([I)I");
        mv.visitInsn(ACONST_NULL);
        mv.visitInsn(ICONST_1);
        mv.visitMethodInsn(INVOKESTATIC, "p/A", "fill", "([II)V", false);
        mv.visitVarInsn(ALOAD, 0);
        mv.visitInsn(ICONST_2);
        mv.visitMethodInsn(INVOKESTATIC, "p/A", "fill", "([II)V", false);
        mv.visitInsn(ICONST_0);
        mv.visitInsn(IRETURN);
        a.end(mv);
        // a call to a callee of a missing class, an <init>, and an unlinked private method of another class
        mv = a.m("outside", "(I)I");
        mv.visitVarInsn(ILOAD, 0);
        mv.visitMethodInsn(INVOKESTATIC, "java/lang/Math", "abs", "(I)I", false);
        mv.visitInsn(IRETURN);
        a.end(mv);
        mv = a.m("initCall", "(I)I");
        mv.visitVarInsn(ILOAD, 0);
        mv.visitMethodInsn(INVOKESTATIC, "p/A", "<init>", "(I)I", false);
        mv.visitInsn(IRETURN);
        a.end(mv);
        mv = a.m("itfCall", "(I)I");
        mv.visitVarInsn(ILOAD, 0);
        mv.visitMethodInsn(INVOKESTATIC, "p/A", "g", "(I)I", true);
        mv.visitInsn(IRETURN);
        a.end(mv);
        return a.done();
    }

    /** A double result (two words, one entry: L19) under the stack instructions; the callee has no model. One class for each, as the author's lifter stops at the first. */
    static List<Path> asmDoubles() throws IOException {
        List<Path> out = new ArrayList<>();
        String[] names = {"dupD", "nopPop2D", "popDtwice", "dx", "pop2Single"};
        for (String nm : names) {
            Asm a = new Asm();
            MethodVisitor mv = a.m("dd", "(I)D");
            mv.visitVarInsn(ILOAD, 0);
            mv.visitInsn(I2D);
            mv.visitInsn(DRETURN);
            a.end(mv);
            mv = a.m(nm, "(I)I");
            mv.visitVarInsn(ILOAD, 0);
            mv.visitMethodInsn(INVOKESTATIC, "p/A", "dd", "(I)D", false);
            switch (nm) {
                case "dupD" -> {
                    mv.visitInsn(DUP2);
                    mv.visitInsn(POP2);
                    mv.visitInsn(POP2);
                }
                case "nopPop2D" -> {
                    mv.visitInsn(NOP);
                    mv.visitInsn(POP2);
                }
                case "popDtwice" -> {
                    mv.visitVarInsn(ILOAD, 0);
                    mv.visitMethodInsn(INVOKESTATIC, "p/A", "dd", "(I)D", false);
                    mv.visitInsn(POP2);
                    mv.visitInsn(POP2);
                }
                case "dx" -> {
                    mv.visitVarInsn(ILOAD, 0);
                    mv.visitInsn(DUP_X2);
                    mv.visitInsn(POP);
                    mv.visitInsn(POP2);
                    mv.visitInsn(POP);
                }
                default -> mv.visitInsn(POP2);
            }
            mv.visitInsn(ICONST_0);
            mv.visitInsn(IRETURN);
            a.end(mv);
            out.add(a.done());
        }
        return out;
    }

    /** Callees whose ids do not fit 2.2, or are named <init> or <clinit>, or take a boolean; and a callee of a class that is not in the run. */
    static Path asmBadCalls() throws IOException {
        Asm a = new Asm();
        String[][] cs = {{"p/A", "my method", "(I)I"}, {"p/A", "a#b", "(I)I"}, {"p/A", "<init>", "(I)I"}, {"p/A", "<clinit>", "(I)I"}, {"p/A", "<init>", "(I)V"},
            {"p/A", "z", "(Z)I"}, {"p/A", "z2", "(IZ)I"}, {"q/B", "f", "(I)I"}, {"q/B", "my method", "(I)I"}, {"p/Q x", "f", "(I)I"}, {"p/A", "zz", "(I)Z"}};
        int k = 0;
        for (String[] c : cs) {
            MethodVisitor mv = a.m("c" + k++, "(I)I");
            int n = Type.getArgumentTypes(c[2]).length;
            for (int i = 0; i < n; i++) {
                mv.visitVarInsn(ILOAD, 0);
            }
            mv.visitMethodInsn(INVOKESTATIC, c[0], c[1], c[2], false);
            if (c[2].endsWith("V")) {
                mv.visitInsn(ICONST_0);
            }
            if (c[2].endsWith("Z")) {
                // a boolean result is an int
            }
            mv.visitInsn(IRETURN);
            a.end(mv);
        }
        // callees that exist
        MethodVisitor mv = a.m("my method", "(I)I");
        mv.visitVarInsn(ILOAD, 0);
        mv.visitInsn(IRETURN);
        a.end(mv);
        mv = a.m("z", "(Z)I");
        mv.visitVarInsn(ILOAD, 0);
        mv.visitInsn(IRETURN);
        a.end(mv);
        mv = a.m("z2", "(IZ)I");
        mv.visitVarInsn(ILOAD, 0);
        mv.visitInsn(IRETURN);
        a.end(mv);
        mv = a.m("zz", "(I)Z");
        mv.visitVarInsn(ILOAD, 0);
        mv.visitInsn(IRETURN);
        a.end(mv);
        return a.done();
    }

    /** Several classes in two packages: the access rules of the strict link of L19 (a)-(c). */
    static Path asmLinking(List<String> classNames) throws IOException {
        Path dir = Files.createTempDirectory("lift2-link");
        String[][] classes = {{"p/B", "pub"}, {"q/C", "pub"}, {"q/D", "pkg"}, {"p/E", "pkg"}, {"p/I", "itf"}};
        for (String[] c : classes) {
            ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_FRAMES | ClassWriter.COMPUTE_MAXS);
            int acc = c[1].equals("pub") ? ACC_PUBLIC : c[1].equals("itf") ? ACC_PUBLIC | ACC_INTERFACE | ACC_ABSTRACT : 0;
            cw.visit(V21, acc, c[0], null, "java/lang/Object", null);
            int[] flags = {ACC_PUBLIC, 0, ACC_PROTECTED, ACC_PRIVATE};
            String[] names = {"pub", "pkg", "prot", "priv"};
            for (int k = 0; k < 4; k++) {
                if (c[1].equals("itf") && k > 0) {
                    continue; // interface static methods are public or private
                }
                MethodVisitor mv = cw.visitMethod(flags[k] | ACC_STATIC, names[k], "(I)I", null, null);
                mv.visitCode();
                mv.visitVarInsn(ILOAD, 0);
                mv.visitInsn(IRETURN);
                mv.visitMaxs(0, 0);
                mv.visitEnd();
            }
            // an instance method, an abstract one, and a native one (not static with code)
            if (!c[1].equals("itf")) {
                MethodVisitor mv = cw.visitMethod(ACC_PUBLIC, "inst", "(I)I", null, null);
                mv.visitCode();
                mv.visitVarInsn(ILOAD, 1);
                mv.visitInsn(IRETURN);
                mv.visitMaxs(0, 0);
                mv.visitEnd();
                mv = cw.visitMethod(ACC_PUBLIC | ACC_STATIC | ACC_NATIVE, "nat", "(I)I", null, null);
                mv.visitEnd();
            }
            cw.visitEnd();
            Files.createDirectories(dir.resolve(c[0]).getParent());
            Files.write(dir.resolve(c[0] + ".class"), cw.toByteArray());
            classNames.add(c[0].replace('/', '.'));
        }
        // the caller
        ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_FRAMES | ClassWriter.COMPUTE_MAXS);
        cw.visit(V21, ACC_PUBLIC, "p/A", null, "java/lang/Object", null);
        String[] owners = {"p/B", "q/C", "q/D", "p/E", "p/A"};
        String[] names = {"pub", "pkg", "prot", "priv", "inst", "nat", "missing"};
        for (String o : owners) {
            for (String n : names) {
                MethodVisitor mv = cw.visitMethod(ACC_PUBLIC | ACC_STATIC, "call_" + o.replace('/', '_') + "_" + n, "(I)I", null, null);
                mv.visitCode();
                mv.visitVarInsn(ILOAD, 0);
                mv.visitMethodInsn(INVOKESTATIC, o, n, "(I)I", false);
                mv.visitInsn(IRETURN);
                mv.visitMaxs(0, 0);
                mv.visitEnd();
            }
        }
        for (boolean itf : new boolean[] {true, false}) {
            for (String o : new String[] {"p/I", "p/B"}) {
                MethodVisitor mv = cw.visitMethod(ACC_PUBLIC | ACC_STATIC, "callItf_" + o.replace('/', '_') + "_" + itf, "(I)I", null, null);
                mv.visitCode();
                mv.visitVarInsn(ILOAD, 0);
                mv.visitMethodInsn(INVOKESTATIC, o, "pub", "(I)I", itf);
                mv.visitInsn(IRETURN);
                mv.visitMaxs(0, 0);
                mv.visitEnd();
            }
        }
        // own methods that are callable
        for (String n : new String[] {"pub", "pkg", "prot", "priv"}) {
            int[] fl = {ACC_PUBLIC, 0, ACC_PROTECTED, ACC_PRIVATE};
            int f = fl[java.util.List.of("pub", "pkg", "prot", "priv").indexOf(n)];
            MethodVisitor mv = cw.visitMethod(f | ACC_STATIC, n, "(I)I", null, null);
            mv.visitCode();
            mv.visitVarInsn(ILOAD, 0);
            mv.visitInsn(IRETURN);
            mv.visitMaxs(0, 0);
            mv.visitEnd();
        }
        MethodVisitor mv = cw.visitMethod(ACC_PUBLIC, "inst", "(I)I", null, null);
        mv.visitCode();
        mv.visitVarInsn(ILOAD, 1);
        mv.visitInsn(IRETURN);
        mv.visitMaxs(0, 0);
        mv.visitEnd();
        mv = cw.visitMethod(ACC_PUBLIC | ACC_STATIC | ACC_NATIVE, "nat", "(I)I", null, null);
        mv.visitEnd();
        cw.visitEnd();
        Files.createDirectories(dir.resolve("p"));
        Files.write(dir.resolve("p/A.class"), cw.toByteArray());
        classNames.add("p.A");
        return dir;
    }

    static Path asmMulti() throws IOException {
        Asm a = new Asm();
        String[][] cases = {
            {"fewerInt", "[[I", "1"}, {"strs2", "[[Ljava/lang/String;", "2"}, {"fl2", "[[F", "2"}, {"strs1", "[[Ljava/lang/String;", "1"}, {"fl1", "[[F", "1"},
            {"one", "[I", "1"}, {"three", "[[[I", "3"}, {"threeFor2", "[[[I", "2"}, {"dbl3", "[[[D", "3"}, {"objs3", "[[[Ljava/lang/Object;", "3"}};
        for (String[] c : cases) {
            MethodVisitor mv = a.m(c[0], "(I)" + c[1]);
            int dims = Integer.parseInt(c[2]);
            for (int i = 0; i < dims; i++) {
                mv.visitVarInsn(ILOAD, 0);
            }
            mv.visitMultiANewArrayInsn(c[1], dims);
            mv.visitInsn(ARETURN);
            a.end(mv);
        }
        return a.done();
    }

    /** Two entries of more than 256 nodes under a dup2, a dup_x1 and the like. */
    static Path asmBig() throws IOException {
        Asm a = new Asm();
        for (String form : new String[] {"dup", "dup_x1", "dup_x2", "dup2", "dup2_x1", "dup2_x2", "dup2L", "dup2_x1L", "dup2_x2L", "dup2_x2LL"}) {
            MethodVisitor mv = a.m("f_" + form, "(IIJ)J");
            switch (form) {
                case "dup" -> {
                    big(mv, 0, 300);
                    mv.visitInsn(DUP);
                    mv.visitInsn(IADD);
                    mv.visitInsn(I2L);
                }
                case "dup_x1" -> {
                    big(mv, 0, 10);
                    big(mv, 1, 300);
                    mv.visitInsn(DUP_X1);
                    mv.visitInsn(IADD);
                    mv.visitInsn(IADD);
                    mv.visitInsn(I2L);
                }
                case "dup_x2" -> {
                    big(mv, 0, 2);
                    big(mv, 0, 3);
                    big(mv, 1, 300);
                    mv.visitInsn(DUP_X2);
                    mv.visitInsn(IADD);
                    mv.visitInsn(IADD);
                    mv.visitInsn(IADD);
                    mv.visitInsn(I2L);
                }
                case "dup2" -> {
                    big(mv, 0, 300);
                    big(mv, 1, 300);
                    mv.visitInsn(DUP2);
                    mv.visitInsn(IADD);
                    mv.visitInsn(IADD);
                    mv.visitInsn(IADD);
                    mv.visitInsn(I2L);
                }
                case "dup2_x1" -> {
                    big(mv, 0, 2);
                    big(mv, 0, 300);
                    big(mv, 1, 300);
                    mv.visitInsn(DUP2_X1);
                    mv.visitInsn(IADD);
                    mv.visitInsn(IADD);
                    mv.visitInsn(IADD);
                    mv.visitInsn(IADD);
                    mv.visitInsn(I2L);
                }
                case "dup2_x2" -> {
                    big(mv, 0, 2);
                    big(mv, 0, 3);
                    big(mv, 0, 300);
                    big(mv, 1, 300);
                    mv.visitInsn(DUP2_X2);
                    mv.visitInsn(IADD);
                    mv.visitInsn(IADD);
                    mv.visitInsn(IADD);
                    mv.visitInsn(IADD);
                    mv.visitInsn(IADD);
                    mv.visitInsn(I2L);
                }
                case "dup2L" -> {
                    bigL(mv, 2, 300);
                    mv.visitInsn(DUP2);
                    mv.visitInsn(LADD);
                }
                case "dup2_x1L" -> {
                    big(mv, 0, 2);
                    bigL(mv, 2, 300);
                    mv.visitInsn(DUP2_X1);
                    mv.visitVarInsn(LSTORE, 4);
                    mv.visitInsn(I2L);
                    mv.visitInsn(LADD);
                    mv.visitVarInsn(LLOAD, 4);
                    mv.visitInsn(LADD);
                }
                case "dup2_x2L" -> {
                    big(mv, 0, 2);
                    big(mv, 0, 3);
                    bigL(mv, 2, 300);
                    mv.visitInsn(DUP2_X2);
                    mv.visitVarInsn(LSTORE, 4);
                    mv.visitInsn(IADD);
                    mv.visitInsn(I2L);
                    mv.visitVarInsn(LLOAD, 4);
                    mv.visitInsn(LADD);
                    mv.visitVarInsn(LLOAD, 2);
                    mv.visitInsn(LADD);
                }
                default -> {
                    bigL(mv, 2, 3);
                    bigL(mv, 2, 300);
                    mv.visitInsn(DUP2_X2);
                    mv.visitInsn(LADD);
                    mv.visitInsn(LADD);
                }
            }
            mv.visitInsn(LRETURN);
            a.end(mv);
        }
        return a.done();
    }

    static void big(MethodVisitor mv, int slot, int n) {
        mv.visitVarInsn(ILOAD, slot);
        for (int i = 0; i < n; i++) {
            mv.visitInsn(ICONST_1);
            mv.visitInsn(IADD);
        }
    }

    static void bigL(MethodVisitor mv, int slot, int n) {
        mv.visitVarInsn(LLOAD, slot);
        for (int i = 0; i < n; i++) {
            mv.visitInsn(LCONST_1);
            mv.visitInsn(LADD);
        }
    }

    static List<Path> asmNames() throws IOException {
        List<Path> out = new ArrayList<>();
        Asm a = new Asm();
        MethodVisitor mv;
        // LoadBeforeStore: the loads of slots 2 and 1 come before their lowest-offset stores; both have the LocalVariableTable name x
        mv = a.m("lbs", "(I)I");
        Label start = new Label(), body = new Label(), init = new Label(), after1 = new Label(), after2 = new Label(), end = new Label();
        mv.visitLabel(start);
        mv.visitJumpInsn(GOTO, init);
        mv.visitLabel(body);
        mv.visitVarInsn(ILOAD, 2);
        mv.visitVarInsn(ILOAD, 1);
        mv.visitInsn(IADD);
        mv.visitVarInsn(ILOAD, 0);
        mv.visitInsn(IADD);
        mv.visitInsn(IRETURN);
        mv.visitLabel(init);
        mv.visitInsn(ICONST_1);
        mv.visitVarInsn(ISTORE, 1);
        mv.visitLabel(after1);
        mv.visitInsn(ICONST_2);
        mv.visitVarInsn(ISTORE, 2);
        mv.visitLabel(after2);
        mv.visitJumpInsn(GOTO, body);
        mv.visitLabel(end);
        mv.visitLocalVariable("a", "I", null, start, end, 0);
        mv.visitLocalVariable("x", "I", null, after1, end, 1);
        mv.visitLocalVariable("x", "I", null, after2, end, 2);
        a.end(mv);
        out.add(a.done());
        a = new Asm();
        // the minimal LoadBeforeStore: goto init; body: iload 1; ireturn; init: iconst_1; istore 1; goto body
        mv = a.m("lbsMin", "(I)I");
        Label mb = new Label(), mi = new Label();
        mv.visitJumpInsn(GOTO, mi);
        mv.visitLabel(mb);
        mv.visitVarInsn(ILOAD, 1);
        mv.visitInsn(IRETURN);
        mv.visitLabel(mi);
        mv.visitInsn(ICONST_1);
        mv.visitVarInsn(ISTORE, 1);
        mv.visitJumpInsn(GOTO, mb);
        a.end(mv);
        out.add(a.done());
        a = new Asm();
        // the same with arrays: slots 1 ([I) and 2 ([J)
        mv = a.m("lbsArr", "([I[J)I");
        Label start2 = new Label(), body2 = new Label(), init2 = new Label(), af1 = new Label(), af2 = new Label(), end2 = new Label();
        mv.visitLabel(start2);
        mv.visitJumpInsn(GOTO, init2);
        mv.visitLabel(body2);
        mv.visitVarInsn(ALOAD, 3);
        mv.visitInsn(ARRAYLENGTH);
        mv.visitVarInsn(ALOAD, 2);
        mv.visitInsn(ARRAYLENGTH);
        mv.visitInsn(IADD);
        mv.visitInsn(IRETURN);
        mv.visitLabel(init2);
        mv.visitVarInsn(ALOAD, 0);
        mv.visitVarInsn(ASTORE, 2);
        mv.visitLabel(af1);
        mv.visitVarInsn(ALOAD, 1);
        mv.visitVarInsn(ASTORE, 3);
        mv.visitLabel(af2);
        mv.visitJumpInsn(GOTO, body2);
        mv.visitLabel(end2);
        mv.visitLocalVariable("a", "[I", null, start2, end2, 0);
        mv.visitLocalVariable("b", "[J", null, start2, end2, 1);
        mv.visitLocalVariable("x", "[I", null, af1, end2, 2);
        mv.visitLocalVariable("x", "[J", null, af2, end2, 3);
        a.end(mv);
        out.add(a.done());
        a = new Asm();
        // the LocalVariableTable entry starts after the second store, not the first: the first one decides (no entry: l1)
        mv = a.m("laterEntry", "(I)I");
        Label s0 = new Label(), s1 = new Label(), s2 = new Label(), e0 = new Label();
        mv.visitLabel(s0);
        mv.visitInsn(ICONST_1);
        mv.visitVarInsn(ISTORE, 1);
        mv.visitInsn(ICONST_2);
        mv.visitVarInsn(ISTORE, 1);
        mv.visitLabel(s1);
        mv.visitVarInsn(ILOAD, 1);
        mv.visitInsn(IRETURN);
        mv.visitLabel(e0);
        mv.visitLocalVariable("q", "I", null, s1, e0, 1);
        a.end(mv);
        // a parameter slot reused for another type: an int parameter 0 overwritten by an array; the LocalVariableTable names the param and the array
        mv = a.m("slotReuse", "(II)I");
        Label r0 = new Label(), r1 = new Label(), r2 = new Label();
        mv.visitLabel(r0);
        mv.visitInsn(ICONST_3);
        mv.visitIntInsn(NEWARRAY, T_INT);
        mv.visitVarInsn(ASTORE, 0);
        mv.visitLabel(r1);
        mv.visitVarInsn(ALOAD, 0);
        mv.visitInsn(ARRAYLENGTH);
        mv.visitVarInsn(ILOAD, 1);
        mv.visitInsn(IADD);
        mv.visitInsn(IRETURN);
        mv.visitLabel(r2);
        mv.visitLocalVariable("n", "I", null, r0, r1, 0);
        mv.visitLocalVariable("arr", "[I", null, r1, r2, 0);
        mv.visitLocalVariable("m", "I", null, r0, r2, 1);
        a.end(mv);
        out.add(a.done());
        return out;
    }

    static Path asmRows() throws IOException {
        Asm a = new Asm();
        MethodVisitor mv;
        // another reference at an aload and in a stack entry
        mv = a.m("other", "(I[I[J)I");
        Label e = new Label(), j = new Label();
        mv.visitVarInsn(ILOAD, 0);
        mv.visitJumpInsn(IFEQ, e);
        mv.visitVarInsn(ALOAD, 1);
        mv.visitJumpInsn(GOTO, j);
        mv.visitLabel(e);
        mv.visitVarInsn(ALOAD, 2);
        mv.visitLabel(j);
        mv.visitVarInsn(ASTORE, 3);
        mv.visitVarInsn(ALOAD, 3);
        mv.visitInsn(POP);
        mv.visitInsn(ICONST_0);
        mv.visitInsn(IRETURN);
        a.end(mv);
        // aaload and aastore of a null; astore of null into a slot with two array types
        mv = a.m("nullRows", "([I[J)I");
        mv.visitInsn(ACONST_NULL);
        mv.visitInsn(ICONST_0);
        mv.visitInsn(AALOAD);
        mv.visitInsn(POP);
        mv.visitInsn(ACONST_NULL);
        mv.visitInsn(ICONST_0);
        mv.visitInsn(ACONST_NULL);
        mv.visitInsn(AASTORE);
        mv.visitVarInsn(ALOAD, 0);
        mv.visitVarInsn(ASTORE, 2);
        mv.visitVarInsn(ALOAD, 2);
        mv.visitInsn(POP);
        mv.visitVarInsn(ALOAD, 1);
        mv.visitVarInsn(ASTORE, 2);
        mv.visitVarInsn(ALOAD, 2);
        mv.visitInsn(POP);
        mv.visitInsn(ACONST_NULL);
        mv.visitVarInsn(ASTORE, 2);
        mv.visitInsn(ICONST_0);
        mv.visitInsn(IRETURN);
        a.end(mv);
        // null stores into slots that never hold an array, into one array type, and the param slot
        mv = a.m("nullStores", "([I)I");
        mv.visitInsn(ACONST_NULL);
        mv.visitVarInsn(ASTORE, 1);
        mv.visitVarInsn(ALOAD, 1);
        mv.visitInsn(POP);
        mv.visitInsn(ACONST_NULL);
        mv.visitVarInsn(ASTORE, 0);
        mv.visitVarInsn(ALOAD, 0);
        mv.visitInsn(ARRAYLENGTH);
        mv.visitInsn(IRETURN);
        a.end(mv);
        // a null in a flush: one successor gives [I, the other nothing (an int[] and a null merge)
        mv = a.m("nullFlush", "(I[I)I");
        Label l1 = new Label(), l2 = new Label();
        mv.visitInsn(ACONST_NULL);
        mv.visitVarInsn(ILOAD, 0);
        mv.visitJumpInsn(IFEQ, l1);
        mv.visitVarInsn(ASTORE, 2);
        mv.visitVarInsn(ALOAD, 2);
        mv.visitInsn(ARRAYLENGTH);
        mv.visitInsn(IRETURN);
        mv.visitLabel(l1);
        mv.visitInsn(POP);
        mv.visitInsn(ICONST_1);
        mv.visitInsn(IRETURN);
        mv.visitLabel(l2);
        a.end(mv);
        return a.done();
    }

    static Path asmIrreducible() throws IOException {
        Asm a = new Asm();
        MethodVisitor mv = a.m("irr", "(I)I");
        Label la = new Label(), lb = new Label(), lend = new Label(), t1 = new Label(), t2 = new Label();
        mv.visitInsn(ICONST_0);
        mv.visitVarInsn(ISTORE, 1);
        mv.visitVarInsn(ILOAD, 0);
        mv.visitJumpInsn(IFEQ, lb);
        mv.visitLabel(la);
        mv.visitIincInsn(1, 1);
        mv.visitVarInsn(ILOAD, 1);
        mv.visitIntInsn(BIPUSH, 10);
        mv.visitJumpInsn(IF_ICMPGE, lend);
        mv.visitJumpInsn(GOTO, t1);
        mv.visitLabel(t1);
        mv.visitJumpInsn(GOTO, lb);
        mv.visitLabel(lb);
        mv.visitIincInsn(1, 2);
        mv.visitVarInsn(ILOAD, 1);
        mv.visitIntInsn(BIPUSH, 10);
        mv.visitJumpInsn(IF_ICMPGE, lend);
        mv.visitJumpInsn(GOTO, t2);
        mv.visitLabel(t2);
        mv.visitJumpInsn(GOTO, la);
        mv.visitLabel(lend);
        mv.visitVarInsn(ILOAD, 1);
        mv.visitInsn(IRETURN);
        a.end(mv);
        // irreducible with a stack entry carried across and an empty block that threading drops
        mv = a.m("irr2", "(II)I");
        Label a1 = new Label(), b1 = new Label(), end1 = new Label();
        mv.visitVarInsn(ILOAD, 1);
        mv.visitVarInsn(ILOAD, 0);
        mv.visitJumpInsn(IFEQ, b1);
        mv.visitLabel(a1);
        mv.visitInsn(ICONST_1);
        mv.visitInsn(IADD);
        mv.visitInsn(DUP);
        mv.visitIntInsn(BIPUSH, 50);
        mv.visitJumpInsn(IF_ICMPGE, end1);
        mv.visitLabel(b1);
        mv.visitInsn(ICONST_2);
        mv.visitInsn(IADD);
        mv.visitInsn(DUP);
        mv.visitIntInsn(BIPUSH, 60);
        mv.visitJumpInsn(IF_ICMPLT, a1);
        mv.visitLabel(end1);
        mv.visitInsn(IRETURN);
        a.end(mv);
        return a.done();
    }

    /** Shapes the verifier accepts and the text of L22 to L26 does not cover (aastore of a value that is not of the element type, ...). */
    static Path asmHoles() throws IOException {
        Asm a = new Asm();
        MethodVisitor mv;
        // aastore of a long[] into an int[][]: HotSpot verifies it (any reference goes into an array of references) and throws ArrayStoreException
        mv = a.m("storeWrongRow", "([[I[J)V");
        mv.visitVarInsn(ALOAD, 0);
        mv.visitInsn(ICONST_0);
        mv.visitVarInsn(ALOAD, 1);
        mv.visitInsn(AASTORE);
        mv.visitInsn(RETURN);
        a.end(mv);
        // the same with a null (always fine)
        mv = a.m("storeNullRow", "([[I)V");
        mv.visitVarInsn(ALOAD, 0);
        mv.visitInsn(ICONST_0);
        mv.visitInsn(ACONST_NULL);
        mv.visitInsn(AASTORE);
        mv.visitInsn(RETURN);
        a.end(mv);
        // aastore of an int[] (the element type of int[][][] is int[][]): wrong dimension
        mv = a.m("storeWrongDim", "([[[I[I)V");
        mv.visitVarInsn(ALOAD, 0);
        mv.visitInsn(ICONST_0);
        mv.visitVarInsn(ALOAD, 1);
        mv.visitInsn(AASTORE);
        mv.visitInsn(RETURN);
        a.end(mv);
        // baload on a boolean[] and bastore on a byte[] through the other instruction (same instruction, different array: fine); bastore into null
        mv = a.m("bstore", "([B[ZI)I");
        mv.visitVarInsn(ALOAD, 0);
        mv.visitVarInsn(ILOAD, 2);
        mv.visitInsn(ICONST_5);
        mv.visitInsn(BASTORE);
        mv.visitVarInsn(ALOAD, 1);
        mv.visitVarInsn(ILOAD, 2);
        mv.visitInsn(ICONST_3);
        mv.visitInsn(BASTORE);
        mv.visitVarInsn(ALOAD, 1);
        mv.visitVarInsn(ILOAD, 2);
        mv.visitInsn(BALOAD);
        mv.visitInsn(IRETURN);
        a.end(mv);
        return a.done();
    }

    /** One null on the stack at the end of a block whose two successors give [J and [I for it (L15): the stack is empty before and after. */
    static void flushStructure(MethodVisitor mv) {
        Label p = new Label(), q = new Label(), l1 = new Label(), l2 = new Label(), end = new Label();
        mv.visitVarInsn(ILOAD, 0);
        mv.visitJumpInsn(IFEQ, p);
        mv.visitInsn(ACONST_NULL);
        mv.visitVarInsn(ILOAD, 1);
        mv.visitJumpInsn(IFEQ, l1);
        mv.visitLabel(l2);
        mv.visitVarInsn(ASTORE, 4);
        mv.visitJumpInsn(GOTO, end);
        mv.visitLabel(p);
        mv.visitVarInsn(ILOAD, 1);
        mv.visitJumpInsn(IFEQ, q);
        mv.visitVarInsn(ALOAD, 3);
        mv.visitJumpInsn(GOTO, l1);
        mv.visitLabel(q);
        mv.visitVarInsn(ALOAD, 2);
        mv.visitJumpInsn(GOTO, l2);
        mv.visitLabel(l1);
        mv.visitVarInsn(ASTORE, 5);
        mv.visitLabel(end);
    }

    static Path asmFlush() throws IOException {
        Asm a = new Asm();
        MethodVisitor mv;
        mv = a.m("one", "(II[I[J)I");
        flushStructure(mv);
        mv.visitInsn(ICONST_0);
        mv.visitInsn(IRETURN);
        a.end(mv);
        mv = a.m("two", "(II[I[J)I");
        flushStructure(mv);
        flushStructure(mv);
        mv.visitInsn(ICONST_0);
        mv.visitInsn(IRETURN);
        a.end(mv);
        mv = a.m("onePlusAaload", "(II[I[J)I");
        mv.visitInsn(ACONST_NULL);
        mv.visitInsn(ICONST_0);
        mv.visitInsn(AALOAD);
        mv.visitInsn(POP);
        flushStructure(mv);
        mv.visitInsn(ICONST_0);
        mv.visitInsn(IRETURN);
        a.end(mv);
        return a.done();
    }

    static Path asmDead() throws IOException {
        Asm a = new Asm();
        MethodVisitor mv = a.m("dead", "(I)I");
        Label l = new Label();
        mv.visitVarInsn(ILOAD, 0);
        mv.visitInsn(IRETURN);
        mv.visitLabel(l);
        mv.visitInsn(NOP);
        mv.visitInsn(NOP);
        mv.visitInsn(ICONST_1);
        mv.visitInsn(IRETURN);
        a.end(mv);
        // dead code, reached by nothing, that has also a refused instruction: only the refused instruction is reported (step 2 is silent)
        mv = a.m("dead2", "(I)I");
        mv.visitInsn(ICONST_0);
        mv.visitInsn(IRETURN);
        mv.visitInsn(NOP);
        mv.visitInsn(ICONST_1);
        mv.visitInsn(IRETURN);
        a.end(mv);
        return a.done();
    }

    // ------------------------------------------------------------------ main

    static void java(String label, String src, String gflag, Lift2Run.Stats st) throws Exception {
        Path dir = compile(src, gflag);
        Lift2Run.run(label + " [" + gflag + "]", dir, List.of("p.A"), "javac", 1, 60, st, true);
    }

    public static void main(String[] args) throws Exception {
        String which = args.length > 0 ? args[0] : "all";
        Lift2Run.Stats st = new Lift2Run.Stats();
        if (which.equals("java") || which.equals("all")) {
            String[][] srcs = {{"names", NAMES}, {"calls", CALLS}, {"many", MANY}, {"arrs", ARRS}, {"narrowcalls", NARROWCALLS}, {"classresults", CLASSRESULTS}, {"classresults3", CLASSRESULTS3}, {"kitchen", KITCHEN}};
            for (String[] s : srcs) {
                for (String g : new String[] {"-g", "-g:none", "-g:lines"}) {
                    st.programs++;
                    java(s[0], s[1], g, st);
                }
            }
            if (System.getProperty("ecj") != null || System.getenv("ECJ_JAR") != null) {
                for (String[] s : new String[][] {{"kitchen", KITCHEN}, {"arrs", ARRS}, {"names", NAMES}, {"many", MANY}}) {
                    st.programs++;
                    Path dir = Ecj.compile("p.A", s[1]);
                    Lift2Run.run(s[0] + " [ecj]", dir, List.of("p.A"), "ecj", 1, 60, st, true);
                }
            }
            for (int n : new int[] {10, 62, 63, 64}) {
                st.programs++;
                java("deepNull" + n, deepNull(n), "-g", st);
            }
        }
        if (which.equals("asm") || which.equals("all")) {
            Object[][] cases = {{"intrinsics", asmIntrinsics()}, {"calls", asmCalls()}, {"badcalls", asmBadCalls()}, {"multi", asmMulti()}, {"big", asmBig()}, {"rows", asmRows()},
                {"irreducible", asmIrreducible()}, {"dead", asmDead()}, {"holes", asmHoles()}, {"flush", asmFlush()}};
            for (Object[] c : cases) {
                st.programs++;
                System.out.println("asm " + c[0]);
                Lift2Run.run("asm " + c[0], (Path) c[1], List.of("p.A"), "assembler", 1, 30, st, true);
            }
            List<String> cls = new ArrayList<>();
            Path ldir = asmLinking(cls);
            st.programs++;
            System.out.println("asm linking " + cls);
            Lift2Run.run("asm linking", ldir, cls, "assembler", 1, 30, st, true);
            int dk = 0;
            for (Path p : asmDoubles()) {
                st.programs++;
                Lift2Run.run("asm doubles" + dk++, p, List.of("p.A"), "assembler", 1, 30, st, true);
            }
            int k = 0;
            for (Path p : asmNames()) {
                st.programs++;
                Lift2Run.run("asm names" + k++, p, List.of("p.A"), "assembler", 1, 30, st, true);
            }
        }
        Lift2Run.summary(st);
    }
}
