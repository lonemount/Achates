package achates.lift;

import java.nio.file.Path;
import java.util.List;

/**
 * SCRATCH, M3-T1a (second reading): deep expressions (L13) in every position that builds a node from popped entries, and entries of
 * more than 256 nodes under a dup (L3). {@code Lift2Deep}: both pipelines, the documents compared, mine run against the JVM.
 */
final class Lift2Deep {
    static String neg(int depth, String leaf) {
        return "-(".repeat(depth - 1) + leaf + ")".repeat(depth - 1);
    }

    static String bal(int d, String leaf) {
        return d == 0 ? leaf : "(" + bal(d - 1, leaf) + " + " + bal(d - 1, leaf) + ")";
    }

    static String source(int n) {
        String e = neg(n, "x");
        String le = neg(n, "y");
        String xors = "b" + " ^ true".repeat(n - 1);
        StringBuilder sb = new StringBuilder("package p;\npublic class A {\n");
        String[] ms = {
            "static int g1(int a) { return a + 1; }",
            "static int g2(int a, int b) { return a - b; }",
            "static int binL(int x) { return " + e + " + x; }",
            "static int binR(int x) { return x + " + e + "; }",
            "static int binLR(int x) { return " + e + " + " + e + "; }",
            "static int divN(int x, int d) { return " + e + " / d; }",
            "static int divD(int x, int d) { return d / " + e + "; }",
            "static int remLR(int x) { return " + e + " % " + e + "; }",
            "static long ldivD(long y, int x) { return y / " + le + "; }",
            "static long ldivN(long y, int x) { return " + le + " % y; }",
            "static int cmpL(int x) { if (" + e + " < x) return 1; return 0; }",
            "static int cmpR(int x) { if (x < " + e + ") return 1; return 0; }",
            "static int cmpLR(int x) { if (" + e + " < " + e + ") return 1; return 0; }",
            "static int cmpZ(int x) { if (" + e + " != 0) return 1; return 0; }",
            "static int whileCmp(int x) { int r = 0; while (" + e + " < 3 && r < 5) { r++; x++; } return r; }",
            "static int sw(int x) { switch (" + e + ") { case 1: return 1; case 7: return 2; default: return 0; } }",
            "static int lc(long y, int x) { return " + le + " < y ? 1 : 0; }",
            "static int lc2(long y, int x) { return y < " + le + " ? 1 : 0; }",
            "static int lc3(long y, int x) { return " + le + " < " + le + " ? 1 : 0; }",
            "static byte rb(int x) { return (byte) " + e + "; }",
            "static byte rb2(int x) { return (byte) (" + e + "); }",
            "static short rs(int x) { return (short) " + e + "; }",
            "static char rc(int x) { return (char) " + e + "; }",
            "static boolean rz(boolean b) { return " + xors + "; }",
            "static int cast1(int x) { return (byte) " + e + " + (short) " + e + " + (char) " + e + "; }",
            "static int callA(int x) { return g1(" + e + "); }",
            "static int callB(int x) { return g2(" + e + ", " + e + "); }",
            "static int callC(int x) { return g2(x, " + e + ") + g2(" + e + ", x); }",
            "static int callD(int x) { g1(" + e + "); return x; }",
            "static int newa(int x) { return new int[" + e + "].length; }",
            "static int[][] newm(int x) { return new int[" + e + "][" + e + "]; }",
            "static int[][][] newm3(int x) { return new int[" + e + "][2][" + e + "]; }",
            "static int idx(int[] a, int x) { return a[" + e + "]; }",
            "static void st(int[] a, int x) { a[" + e + "] = " + e + "; }",
            "static void stl(long[] a, int x, long y) { a[" + e + "] = " + le + "; }",
            "static void stc(char[] a, int x) { a[" + e + "] = (char) " + e + "; }",
            "static int shl(int x) { return x << " + e + "; }",
            "static int shr(int x) { return " + e + " >>> x; }",
            "static long sh2(long y, int x) { return y << " + e + "; }",
            "static long sh3(long y, int x) { return " + le + " >> x; }",
            "static int tern(int x) { return x > 0 ? " + e + " : ~" + e + "; }",
            "static int tern2(int x, int[] a) { return a[x > 0 ? " + e + " : 1]; }",
            "static int dupBig(int x) { int y, z; y = z = " + bal(8, "x") + "; return y + z; }",
            "static int dupBig2(int x) { int y; y = (x = " + bal(8, "x") + ") + x; return y; }",
            "static void dupIdx(int[] a, int x) { a[" + bal(8, "x") + "] += 1; }",
            "static void dupIdx2(int[] a, int x) { a[" + bal(8, "x") + "]++; }",
            "static int dupX2(int[] a, int x) { int b; a[0] = b = " + bal(8, "x") + "; return b; }",
            "static long dupL(long y) { long z; long r = z = " + bal(8, "y").replace("+", "+") + "; return r + z; }",
            "static long dupLx(long[] a, long y) { long z; a[1] = z = " + bal(8, "y") + "; return z; }",
            "static int dupBigSmall(int x) { int y, z; y = z = " + bal(7, "x") + "; return y + z; }",
            "static int dupBigEdge(int x) { int y, z; y = z = " + bal(8, "x").substring(0, 0) + bal(7, "x") + "; return y + z; }",
            "static int dupAlen7(int[] a) { int y, z; y = z = " + bal(7, "a.length") + "; return y + z; }",
            "static int dupAlen6(int[] a) { int y, z; y = z = " + bal(6, "a.length") + "; return y + z; }",
            "static int dupAlen5(int[] a) { int y, z; y = z = " + bal(5, "a.length") + "; return y + z; }",
            "static int dupEdge256(int x) { int y, z; y = z = -" + bal(7, "x") + "; return y + z; }",
            "static int dupEdge257(int x) { int y, z; y = z = -(-" + bal(7, "x") + "); return y + z; }",
            "static int dupEdge255(int x) { int y, z; y = z = " + bal(7, "x") + "; return y + z; }",
            "static int dupEdge259(int x) { int y, z; y = z = " + bal(7, "x") + " + x; return y + z; }",
            "static int dupConv(int x) { int y, z; y = z = (byte) " + bal(7, "x") + "; return y + z; }",
            "static int dupConv2(int x) { int y, z; y = z = (byte) (short) " + bal(7, "x") + "; return y + z; }",
            "static long dupLongConv(int x) { long y, z; y = z = (long) " + bal(7, "x") + "; return y + z; }",
            "static int arr2(int[][] m, int x) { return m[" + e + "][" + e + "]; }",
            "static void arr3(int[][] m, int x) { m[" + e + "][" + e + "] += " + e + "; }",
            "static int len(int[] a, int x) { return a.length + " + e + "; }",
        };
        for (String m : ms) {
            sb.append("    ").append(m).append("\n");
        }
        return sb.append("}\n").toString();
    }

    public static void main(String[] args) throws Exception {
        Lift2Run.Stats st = new Lift2Run.Stats();
        int[] ns = {1, 2, 61, 62, 63, 64, 65, 66, 67, 126, 127, 128, 129, 130};
        if (args.length > 0) {
            ns = new int[args.length];
            for (int i = 0; i < args.length; i++) {
                ns[i] = Integer.parseInt(args[i]);
            }
        }
        for (int n : ns) {
            st.programs++;
            String src = source(n);
            Path dir;
            try {
                dir = Proto.compile("p.A", src);
            } catch (java.io.IOException e) {
                System.out.println("n=" + n + " does not compile: " + e.getMessage().lines().limit(3).map(l -> l.length() > 160 ? l.substring(0, 160) : l).toList());
                continue;
            }
            Lift2Run.run("deep n=" + n, dir, List.of("p.A"), "javac", n, 40, st, true);
        }
        Lift2Run.summary(st);
    }
}
