package achates.lift;

import achates.ir.Ir;
import achates.ir.IrWriter;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.net.URLClassLoader;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

/**
 * M6-flake8 review, round 1: review/M3-T1c's {@code Judge.jvmFirst} against the pinned JVM. Compiled with the M3-T1a kit
 * (docs/notes/ir-spec-check-m3/src) and review/M3-T1c's tools/Judge.java, in the kit's package. One class of multianewarray
 * shapes is compiled by javac and lifted by the product (as Judge lifts a file); then, for every count vector of a small pool:
 * <ul>
 * <li>C1 the charged document's outcome is the plain document's (the kit's interpreter, no bound on allocation);</li>
 * <li>C2 when a later count is negative, what the charged run allocates (the kit's {@code allocated}) is the element count of
 *     {@link #hotspot}, the reading of HotSpot's {@code ObjArrayKlass::multi_allocate}; otherwise it is the plain run's;</li>
 * <li>C3 under the kit's bound (2^22), the charged run is a model skip exactly when that count is over the bound;</li>
 * <li>C4 the JVM's own allocation before the NegativeArraySizeException, read with {@code getCurrentThreadAllocatedBytes} around the
 *     call (less a calibration call that throws at the first count), is the bytes of {@link #hotspot}'s arrays; and the calls of six
 *     counts are measured in one code: on C2 all in C2's code (run.sh forces its compilation in the warm-up), elsewhere none, read
 *     from the calibration (M6-flake8-f1: C2's code first stores more than five counts in an {@code int[]}, which the interpreter
 *     and C1 do not, so a calibration and a measured call in different codes differ by that array);</li>
 * <li>C5 the charge adds no problem for the product's documents (every site is rule 8's shape), and the product lifts every shape;</li>
 * <li>C6 when no later count is negative the charge costs one statement of the run per execution of the site (the request's words).</li>
 * </ul>
 * {@code Charge8 <mode>} prints one line per failed check (the first 40) and a last line {@code charge8 <mode>: <n> checks, <f> failed}.
 * Mode {@code model} runs C1 to C3, C5 and C6 (the product's lifter and the kit's interpreter); any other mode, a label of the JVM
 * flags run.sh gives (c1, c2, interp), runs C4 alone on that JVM (the product's lifter runs its own verifier, which takes the flags of a
 * known JVM only, so it is not run there, and takes no -D of ours). {@code CHARGE8_MAXK=N} in the environment keeps the shapes of at most N counts.
 */
final class Charge8 {
    /** The shapes: an id stem, the leaf, the number of counts, and the body. Every count is a parameter, except where noted. */
    static final String SRC = """
        package review;
        public class Mk8 {
            public static long[][] m2J(int a, int b) { return new long[a][b]; }
            public static int[][][] m3I(int a, int b, int c) { return new int[a][b][c]; }
            public static byte[][][][] m4B(int a, int b, int c, int d) { return new byte[a][b][c][d]; }
            public static long[][][][][] m5J(int a, int b, int c, int d, int e) { return new long[a][b][c][d][e]; }
            public static boolean[][][][][][] m6Z(int a, int b, int c, int d, int e, int f) { return new boolean[a][b][c][d][e][f]; }
            // a count that is an expression of the others (the OR of the charge reads it as the check does)
            public static int[][][] m3expr(int a, int b, int c) { return new int[a][b - c][c | b]; }
            // two sites, the second in an arm, and the result dropped at the first (L2: the allocation is kept)
            public static int twoSites(int a, int b, int c) {
                int[][] g = new int[a][b];
                if (c > 0) { long[][][] h = new long[c][a][b]; return h.length + g.length; }
                return g.length;
            }
            // a site in a loop: the charge runs on every turn
            public static int inLoop(int a, int b, int n) {
                int s = 0;
                for (int i = 0; i < (n & 15); i++) { int[][] g = new int[a][b - i]; s += g.length; }
                return s;
            }
            // a site in a callee of a lifted method: the bound is the top-level run's
            public static int caller(int a, int b, int c) { int[] pre = new int[c & 1023]; return pre.length + m2I(a, b); }
            static int m2I(int a, int b) { int[][] g = new int[a][b]; return g.length; }
            // the JVM side of C4: the bytes this thread allocates in one call of a shape that throws
            public static long bytes(int k, int[] c) {
                com.sun.management.ThreadMXBean mx = (com.sun.management.ThreadMXBean) java.lang.management.ManagementFactory.getThreadMXBean();
                long t0 = mx.getCurrentThreadAllocatedBytes();
                try {
                    switch (k) {
                        case 2 -> m2J(c[0], c[1]);
                        case 3 -> m3I(c[0], c[1], c[2]);
                        case 4 -> m4B(c[0], c[1], c[2], c[3]);
                        case 5 -> m5J(c[0], c[1], c[2], c[3], c[4]);
                        default -> m6Z(c[0], c[1], c[2], c[3], c[4], c[5]);
                    }
                } catch (NegativeArraySizeException e) {
                    return mx.getCurrentThreadAllocatedBytes() - t0;
                }
                return Long.MIN_VALUE;
            }
        }
        """;

    static final int[] POOL = {0, 1, 2, 3, 7, 1000, -1};
    static final int[] SMALL_POOL = {0, 1, 3, 1000, -1};
    static final String[] SHAPES = {"m2J(II)[[J", "m3I(III)[[[I", "m4B(IIII)[[[[B", "m5J(IIIII)[[[[[J", "m6Z(IIIIII)[[[[[[Z"};

    static int checks, failed;

    static void check(boolean ok, String what) {
        checks++;
        if (!ok) {
            failed++;
            if (failed <= 40) System.out.println("FAIL " + what);
        }
    }

    /** The lengths HotSpot allocates for counts c before it throws (multi_allocate: the outer array, then row 0 while the counts are positive); null when no count is negative. */
    static List<Integer> hotspot(int[] c) {
        boolean neg = false;
        for (int x : c) neg |= x < 0;
        if (!neg) return null;
        List<Integer> out = new ArrayList<>();
        for (int i = 0; i < c.length; i++) {
            if (c[i] < 0) return out;          // allocate(length < 0) throws
            out.add(c[i]);
            if (c[i] == 0) return out;         // length 0: the lower counts are tested, nothing more is made
        }
        throw new AssertionError("unreachable");
    }

    /** The bytes of one array of the length: a 16-byte header (compressed class pointers), 4-byte references, aligned to 8. */
    static long size(int length, int elemBytes) {
        long b = 16L + (long) length * elemBytes;
        return (b + 7) & ~7L;
    }

    static int leafBytes(char leaf) {
        return switch (leaf) { case 'J' -> 8; case 'I' -> 4; case 'B', 'Z' -> 1; default -> throw new AssertionError(leaf); };
    }

    record Run(String kind, String text, long allocated, long steps) {}

    static Run run(Map<String, Object> doc, String id, int[] c, long maxAlloc) {
        Interp in = new Interp(doc);
        in.maxSteps = Harness.maxSteps;
        in.maxAlloc = maxAlloc;
        Object[] args = new Object[c.length];
        for (int i = 0; i < c.length; i++) args[i] = c[i];
        try {
            Object r = in.invoke(id, args);
            return new Run("ret", r instanceof Interp.Arr a ? "array of " + a.length : String.valueOf(r), in.allocated, in.steps);
        } catch (Interp.Throws t) {
            return new Run("throw", t.cls, in.allocated, in.steps);
        } catch (Interp.Diverges d) {
            return new Run("skip", d.getMessage(), in.allocated, in.steps);
        } catch (AssertionError | RuntimeException e) {
            return new Run("error", String.valueOf(e), in.allocated, in.steps);
        }
    }

    /** Every vector of k counts from the pool (the small pool from five counts on). */
    static List<int[]> vectors(int k) {
        int[] pool = k <= 4 ? POOL : SMALL_POOL;
        List<int[]> out = new ArrayList<>();
        int n = 1;
        for (int i = 0; i < k; i++) n *= pool.length;
        for (int x = 0; x < n; x++) {
            int[] c = new int[k];
            int y = x;
            for (int i = 0; i < k; i++) { c[i] = pool[y % pool.length]; y /= pool.length; }
            out.add(c);
        }
        return out;
    }

    /** The elements of the whole allocation (when no count is negative), to keep the plain runs small. */
    static double total(int[] c) {
        double t = 0, p = 1;
        for (int x : c) { p *= x; t += p; }
        return t;
    }

    @SuppressWarnings("unchecked")
    public static void main(String[] a) throws Exception {
        String mode = a.length > 0 ? a[0] : "?";
        boolean jvm = !mode.equals("model");   // "model": C1, C2, C3, C5 (the kit's interpreter); any other mode: C4 alone, on that JVM
        Path dir = Proto.compile("review.Mk8", SRC);
        Map<String, Object> plain = null, charged = null;
        if (!jvm) {   // the product's lifter runs its own JVM verifier, which takes only the flags of a known JVM: so on the model's JVM alone
            List<String> classes = List.of("review.Mk8");
            Ir.Document d = Lifter.liftDocument(ClassPath.of(List.of(dir)), Judge.entries(dir, classes), Ir.Compiler.javac, false, achates.structure.Structurer::structure);
            String text = IrWriter.text(d);
            plain = (Map<String, Object>) Json.parse(text);
            List<String> problems = new ArrayList<>();
            charged = Judge.jvmFirst((Map<String, Object>) Json.parse(text), problems);
            check(problems.isEmpty(), "C5 the charge reports problems on the product's document: " + problems);
            Map<String, Boolean> lifted = new LinkedHashMap<>();
            for (Object o : Json.l(plain.get("methods"))) lifted.put((String) Json.m(o).get("id"), !Json.m(o).containsKey("refused"));
            for (String s : new String[] {"m2J", "m3I", "m4B", "m5J", "m6Z", "m3expr", "twoSites", "inLoop", "caller", "m2I"}) {
                boolean found = false;
                for (Map.Entry<String, Boolean> e : lifted.entrySet()) if (e.getKey().startsWith("review.Mk8#" + s + "(")) found = e.getValue();
                check(found, "C5 the product does not lift review.Mk8#" + s + " (" + lifted + ")");
            }
        }

        try (URLClassLoader cl = new URLClassLoader(new java.net.URL[] {dir.toUri().toURL()}, Charge8.class.getClassLoader())) {
            Class<?> mk = Class.forName("review.Mk8", true, cl);
            Method bytes = mk.getMethod("bytes", int.class, int[].class);
            int maxk = System.getenv("CHARGE8_MAXK") == null ? 6 : Integer.parseInt(System.getenv("CHARGE8_MAXK"));   // the shapes of at most that many counts
            long cal5 = -1;   // the five-count shape's calibration (the code that keeps its counts does not change it)
            for (String shape : SHAPES) {
                String id = "review.Mk8#" + shape;
                int k = shape.indexOf(')') - shape.indexOf('(') - 1;
                if (k > maxk) continue;
                char leaf = shape.charAt(shape.length() - 1);
                // the JVM's cost of a call that throws at once (the exception, its message "-1", its stack trace), warmed, the least of 5
                int[] first = new int[k];
                first[0] = -1;
                if (jvm) for (int w = 0; w < 3000; w++) bytes.invoke(null, k, first);
                for (int[] c : vectors(k)) {
                    List<Integer> hs = hotspot(c);
                    if (hs == null && (jvm || total(c) > 200_000)) continue;   // the plain run would be big: nothing of the charge to see
                    String at = id + " " + java.util.Arrays.toString(c);
                    long hsElems = 0;
                    if (hs != null) for (int x : hs) hsElems += x;
                    if (!jvm) {
                        Run p = run(plain, id, c, Long.MAX_VALUE / 4);
                        Run q = run(charged, id, c, Long.MAX_VALUE / 4);
                        check(p.kind.equals(q.kind) && p.text.equals(q.text), "C1 " + at + ": plain " + p + ", charged " + q);
                        check(q.allocated == (hs == null ? p.allocated : hsElems),
                            "C2 " + at + ": the charged run allocates " + q.allocated + ", HotSpot's first allocations are " + (hs == null ? "none" : hs + " = " + hsElems) + " (plain run " + p.allocated + ")");
                        if (hs != null) {
                            Run b = run(charged, id, c, 1L << 22);
                            check(b.kind.equals(hsElems > (1L << 22) ? "skip" : "throw"), "C3 " + at + " under 2^22: " + b);
                        }
                        continue;
                    }
                    // C4: the JVM's bytes, the least of 5 calls, less the least of 5 calibration calls (both after warming)
                    long cal = Long.MAX_VALUE, got = Long.MAX_VALUE;
                    for (int r = 0; r < 5; r++) {
                        cal = Math.min(cal, (Long) bytes.invoke(null, k, first));
                        got = Math.min(got, (Long) bytes.invoke(null, k, c));
                    }
                    // the code the calls of six counts ran (M6-flake8-f1): C2's code makes an int[] of the counts first when there are more than
                    // five (opto/parse3.cpp, Parse::do_multianewarray, for OptoRuntime::multianewarrayN_C), which the calibration call makes too; the
                    // interpreter, C1 and C2's calls of two to five counts keep them in native memory. So a calibration of six counts is the
                    // five-count one plus that int[6] when all its calls run C2's code, and the five-count one when none does; a calibration
                    // and a measured call in different codes would differ by it. On C2 every one must run C2's code (run.sh's -Xbatch).
                    if (k == 5 && cal5 < 0) cal5 = cal;
                    if (k == 6 && cal5 >= 0) {
                        long counts = mode.equals("c2") ? size(6, 4) : 0;
                        check(cal == cal5 + counts, "C4 " + at + ": the calibration call allocates " + cal + " bytes, not " + (cal5 + counts) + " (the five counts' "
                            + cal5 + (counts > 0 ? " and C2's int[6] of the counts: a call of six counts outside C2's code)" : ", no int[] of the counts off C2)"));
                    }
                    long want = 0;
                    for (int i = 0; i < hs.size(); i++) want += size(hs.get(i), i == k - 1 ? leafBytes(leaf) : 4);
                    check(got != Long.MIN_VALUE && got - cal == want, "C4 " + at + ": the JVM allocates " + (got - cal) + " bytes before it throws, " + hs + " is " + want);
                }
            }
            if (jvm) {
                System.out.println("charge8 " + mode + ": " + checks + " checks, " + failed + " failed");
                System.exit(failed == 0 ? 0 : 1);
            }
            // C3 at the sizes of the red: the first count over the bound, a later count negative (the JVM not run)
            for (int[] c : new int[][] {{49899440, -5}, {(1 << 22) + 1, -1}, {1 << 22, -1}, {1, 1 << 22, -1}, {2, (1 << 22) - 1, -1}, {(1 << 21), (1 << 21), 0, -1}}) {
                String id = "review.Mk8#" + SHAPES[c.length - 2];
                List<Integer> hs = hotspot(c);
                long e = 0;
                for (int x : hs) e += x;
                Run b = run(charged, id, c, 1L << 22);
                check(b.kind.equals(e > (1L << 22) ? "skip" : "throw"), "C3 " + id + " " + java.util.Arrays.toString(c) + " (" + e + " first) under 2^22: " + b);
            }
            // the cost the request states: one statement more per turn when no later count is negative (inLoop: 15 turns at n = 15)
            {
                String id = "review.Mk8#inLoop(III)I";
                Run p = run(plain, id, new int[] {3, 20, 15}, Long.MAX_VALUE / 4), q = run(charged, id, new int[] {3, 20, 15}, Long.MAX_VALUE / 4);
                check(q.steps - p.steps == 15, "C6 " + id + " [3, 20, 15]: the charge adds " + (q.steps - p.steps) + " statements to the run, not 15 (one per turn)");
            }
            // the other shapes against the JVM, on the interpreter (C1 of the class comment) and their charge (C2)
            String[][] more = {{"m3expr(III)[[[I"}, {"twoSites(III)I"}, {"inLoop(III)I"}, {"caller(III)I"}};
            int[] small = {0, 1, 2, 5, -1, -3};
            for (String[] m : more) {
                String id = "review.Mk8#" + m[0];
                Method jm = null;
                for (Method x : mk.getDeclaredMethods()) if (id.equals("review.Mk8#" + x.getName() + "(III)" + (x.getReturnType() == int.class ? "I" : "[[[I"))) jm = x;
                jm.setAccessible(true);
                for (int x : small) for (int y : small) for (int z : small) {
                    int[] c = {x, y, z};
                    Run p = run(plain, id, c, Long.MAX_VALUE / 4);
                    Run q = run(charged, id, c, Long.MAX_VALUE / 4);
                    String jv;
                    try {
                        Object r = jm.invoke(null, x, y, z);
                        jv = r instanceof int[][][] arr ? "array of " + arr.length : String.valueOf(r);
                        jv = "ret " + jv;
                    } catch (InvocationTargetException ite) {
                        jv = "throw " + ite.getCause().getClass().getName();
                    }
                    String at = id + " " + java.util.Arrays.toString(c);
                    check(p.kind.equals(q.kind) && p.text.equals(q.text), "C1 " + at + ": plain " + p + ", charged " + q);
                    check(jv.equals(q.kind + " " + q.text), "C1 " + at + ": the JVM " + jv + ", charged model " + q);
                }
            }
        }
        System.out.println("charge8 " + mode + ": " + checks + " checks, " + failed + " failed");
        System.exit(failed == 0 ? 0 : 1);
    }
}
