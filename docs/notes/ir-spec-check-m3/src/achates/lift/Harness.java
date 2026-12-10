package achates.lift;

import java.io.IOException;
import java.lang.reflect.Array;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.net.URI;
import java.net.URLClassLoader;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.IdentityHashMap;
import java.util.List;
import java.util.Map;
import java.util.Random;
import java.util.Set;
import java.util.TreeSet;
import java.util.concurrent.Callable;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.Future;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.TimeoutException;
import javax.tools.JavaCompiler;
import javax.tools.JavaFileObject;
import javax.tools.SimpleJavaFileObject;
import javax.tools.ToolProvider;

/**
 * SCRATCH, M3-T1a: runs each lifted method of an IR document against the JVM on edge inputs, for the signatures of M3: parameters
 * of type Z, B, S, C, I, J and arrays of them (1 to 3 dimensions, as the types of the JVM: boolean[], byte[][], ...), results of
 * those types or void. Independent of the lifter: it needs the document (Json maps), the compiled classes and Interp.
 *
 * <p>Each input is run on the interpreter (on its own copy of the arguments, with the aliasing of the input) and then on the JVM
 * (reflection, on another copy). Compared: the outcome (the returned value, a returned array as its content; void; the exception
 * class; both diverge or are skipped); and when both return, the content of every array that is reachable from the arguments
 * afterwards, and (strictAlias) which of those arrays are one object.
 */
final class Harness {
    private Harness() {}

    /** Also compare which arrays reachable from the arguments are one object after a run (stronger than section 4's "contents"). */
    static boolean strictAlias = true;

    /** How long the JVM may take for one input (a run that takes longer is a mismatch: the model ended). */
    static long jvmTimeoutMs = 10_000;

    /** The most statements that the interpreter runs for one input (a run that does not end within it is skipped). */
    static long maxSteps = 3_000_000;

    /** Print each skipped run (the env var HARNESS_DEBUG). */
    static boolean debug = System.getenv("HARNESS_DEBUG") != null;

    static final class Result {
        int runs, skipped, mismatches;
        /** Parts of skipped: the model diverged (step, depth or allocation limit); the JVM ran out of stack or memory. */
        int skippedDiverge, skippedJvm;
        /** Coverage: runs with a null array argument, with an alias among the arguments, that returned, threw, returned an array, returned void. */
        int nullRuns, aliasRuns, returned, threw, arrayResults, voidResults;
        List<String> problems = new ArrayList<>();

        String summary() {
            return "runs " + runs + " skipped " + skipped + " (model " + skippedDiverge + ", jvm " + skippedJvm + ") mismatches " + mismatches
                + " | returned " + returned + " threw " + threw + " array results " + arrayResults + " void " + voidResults + " null-arg runs " + nullRuns
                + " alias runs " + aliasRuns;
        }
    }

    // ------------------------------------------------------------------ compile (a copy of Proto.compile)

    static Path compile(String className, String source) throws IOException {
        Path dir = Files.createTempDirectory("m3harness-classes");
        JavaCompiler jc = ToolProvider.getSystemJavaCompiler();
        JavaFileObject fo = new SimpleJavaFileObject(URI.create("string:///" + className.replace('.', '/') + ".java"), JavaFileObject.Kind.SOURCE) {
            @Override
            public CharSequence getCharContent(boolean ignore) {
                return source;
            }
        };
        var out = new java.io.StringWriter();
        boolean ok = jc.getTask(out, null, null, List.of("-g", "--release", "21", "-d", dir.toString(), "-proc:none"), null, List.of(fo)).call();
        if (!ok) {
            throw new IOException("javac failed:\n" + out + "\n" + source);
        }
        return dir;
    }

    // ------------------------------------------------------------------ descriptors

    private static List<String> paramTypes(String desc) {
        List<String> out = new ArrayList<>();
        int i = 1;
        while (desc.charAt(i) != ')') {
            int j = i;
            while (desc.charAt(j) == '[') {
                j++;
            }
            if ("ZBSCIJ".indexOf(desc.charAt(j)) < 0) {
                throw new IllegalArgumentException("a type that the harness does not run: " + desc);
            }
            out.add(desc.substring(i, j + 1));
            i = j + 1;
        }
        return out;
    }

    private static String retType(String desc) {
        String r = desc.substring(desc.indexOf(')') + 1);
        if (!r.equals("V") && paramTypes("(" + r + ")V").size() != 1) {
            throw new IllegalArgumentException(desc);
        }
        return r;
    }

    private static Class<?> classOf(String d) {
        switch (d.charAt(0)) {
            case 'Z': return boolean.class;
            case 'B': return byte.class;
            case 'S': return short.class;
            case 'C': return char.class;
            case 'I': return int.class;
            case 'J': return long.class;
            case 'V': return void.class;
            case '[': return Array.newInstance(classOf(d.substring(1)), 0).getClass();
            default: throw new IllegalArgumentException(d);
        }
    }

    private static String descriptorOf(Class<?> c) {
        if (c == boolean.class) return "Z";
        if (c == byte.class) return "B";
        if (c == short.class) return "S";
        if (c == char.class) return "C";
        if (c == int.class) return "I";
        if (c == long.class) return "J";
        if (c == void.class) return "V";
        if (c.isArray()) return "[" + descriptorOf(c.getComponentType());
        return "L" + c.getName().replace('.', '/') + ";";
    }

    private static String methodDescriptor(Method m) {
        StringBuilder sb = new StringBuilder("(");
        for (Class<?> p : m.getParameterTypes()) {
            sb.append(descriptorOf(p));
        }
        return sb.append(')').append(descriptorOf(m.getReturnType())).toString();
    }

    // ------------------------------------------------------------------ array specs: immutable descriptions of an input

    /** An array object of an input. The same Spec twice (as an argument, or as a row) is one object: aliasing. null is the null reference. */
    private static final class Spec {
        final String type;
        final long[] vals; // the elements of a leaf dimension, in range
        final Spec[] rows; // the elements of a row dimension

        Spec(String type, long[] vals, Spec[] rows) {
            this.type = type;
            this.vals = vals;
            this.rows = rows;
        }

        int length() {
            return vals != null ? vals.length : rows.length;
        }
    }

    private static Spec leaf(String type, long... vals) {
        return new Spec(type, vals, null);
    }

    private static Spec rowsOf(String type, Spec... rows) {
        return new Spec(type, null, rows);
    }

    /** A deep copy that shares nothing with the original. */
    private static Spec fresh(Spec s) {
        if (s == null) {
            return null;
        }
        if (s.vals != null) {
            return leaf(s.type, s.vals.clone());
        }
        Spec[] r = new Spec[s.rows.length];
        for (int i = 0; i < r.length; i++) {
            r[i] = fresh(s.rows[i]);
        }
        return rowsOf(s.type, r);
    }

    private static Spec withRow(Spec m, int idx, Spec row) {
        Spec[] r = m.rows.clone();
        r[idx] = row;
        return rowsOf(m.type, r);
    }

    private static long[] edge(char t) {
        switch (t) {
            case 'Z': return new long[] {0, 1};
            case 'B': return new long[] {0, 1, -1, 127, -128, 126, -127, 2, 64, 63, -2, 100};
            case 'S': return new long[] {0, 1, -1, 32767, -32768, 127, 128, -128, -129, 255, 256, 32766, -32767};
            case 'C': return new long[] {0, 1, 65535, 65534, 127, 128, 255, 256, 32767, 32768, 48};
            case 'I': return new long[] {0, 1, -1, 2, Integer.MAX_VALUE, Integer.MIN_VALUE, 5, 127, 128, 255, 256, 32767, 65535, 65536, -2, 100};
            case 'J': return new long[] {0, 1, -1, 2, Long.MAX_VALUE, Long.MIN_VALUE, 4294967296L, (long) Integer.MAX_VALUE + 1, (long) Integer.MIN_VALUE - 1, 100};
            default: throw new IllegalArgumentException("" + t);
        }
    }

    private static long[] contents(char t, int n, Random rnd) {
        long[] e = edge(t);
        long[] v = new long[n];
        for (int i = 0; i < n; i++) {
            v[i] = e[rnd.nextInt(e.length)];
        }
        return v;
    }

    /** The pool of one-dimensional arrays: null first (an input of its own kind), empty, length 1, a few small lengths, one larger. */
    private static List<Spec> leafPool(String type, Random rnd) {
        char t = type.charAt(1);
        long[] e = edge(t);
        List<Spec> out = new ArrayList<>();
        out.add(null);
        out.add(leaf(type));
        for (int k = 0; k < Math.min(e.length, 6); k++) {
            out.add(leaf(type, e[k]));
        }
        for (int k = 0; k < 4; k++) {
            out.add(leaf(type, contents(t, 2, rnd)));
        }
        for (int n : new int[] {3, 3, 4, 5, 5, 9, 9}) {
            out.add(leaf(type, contents(t, n, rnd)));
        }
        for (int n : new int[] {3, 5, 9}) { // ascending and descending, so that an index read from the contents is in range
            long[] up = new long[n];
            long[] down = new long[n];
            for (int i = 0; i < n; i++) {
                up[i] = t == 'Z' ? i % 2 : i;
                down[i] = t == 'Z' ? (i + 1) % 2 : n - 1 - i;
            }
            out.add(leaf(type, up));
            out.add(leaf(type, down));
        }
        long[] hi = new long[3];
        long[] lo = new long[3];
        for (int i = 0; i < 3; i++) {
            hi[i] = e[e.length > 4 ? 4 : e.length - 1];
            lo[i] = e[e.length > 5 ? 5 : 0];
        }
        out.add(leaf(type, hi));
        out.add(leaf(type, lo));
        return out;
    }

    /** The pool of arrays of arrays: built from the pool of the type below; rows of different lengths, null rows, shared rows. */
    private static List<Spec> pool(String type, Random rnd, Map<String, List<Spec>> cache) {
        List<Spec> c = cache.get(type);
        if (c != null) {
            return c;
        }
        List<Spec> out;
        if (type.charAt(1) != '[') {
            out = leafPool(type, rnd);
        } else {
            String row = type.substring(1);
            List<Spec> sub = new ArrayList<>(pool(row, rnd, cache));
            List<Spec> nn = new ArrayList<>(sub);
            nn.removeIf(x -> x == null);
            out = new ArrayList<>();
            out.add(null);
            out.add(rowsOf(type));
            for (int k = 0; k < Math.min(5, nn.size()); k++) {
                out.add(rowsOf(type, fresh(nn.get(k))));
            }
            out.add(rowsOf(type, (Spec) null));
            out.add(rowsOf(type, null, null));
            out.add(rowsOf(type, fresh(nn.get(0)), fresh(nn.get(Math.min(3, nn.size() - 1)))));
            out.add(rowsOf(type, fresh(nn.get(1 % nn.size())), null, fresh(nn.get(Math.min(7, nn.size() - 1)))));
            for (int k = 0; k < 3; k++) {
                out.add(rowsOf(type, fresh(nn.get(rnd.nextInt(nn.size()))), fresh(nn.get(rnd.nextInt(nn.size()))), fresh(nn.get(rnd.nextInt(nn.size())))));
            }
            for (int k = 0; k < 3; k++) {
                out.add(rowsOf(type, fresh(sub.get(rnd.nextInt(sub.size()))), fresh(sub.get(rnd.nextInt(sub.size()))), fresh(sub.get(rnd.nextInt(sub.size())))));
            }
            Spec shared = fresh(nn.get(Math.min(4, nn.size() - 1)));
            out.add(rowsOf(type, shared, shared, fresh(nn.get(0)))); // one row twice in one array
            Spec[] nine = new Spec[9];
            for (int i = 0; i < 9; i++) {
                nine[i] = i == 5 ? null : fresh(nn.get(rnd.nextInt(nn.size())));
            }
            out.add(rowsOf(type, nine));
            int[][] shapes = {{2, 3, 2}, {3, 2, 3}, {2, 2, 2}, {4, 1, 2}};
            int d = type.lastIndexOf('[') + 1;
            List<Spec> denseSpecs = new ArrayList<>();
            for (int[] sh : shapes) { // all rows made, none empty or null: every index that is in range is reached
                denseSpecs.add(dense(type, java.util.Arrays.copyOf(sh, d), 0, rnd));
            }
            out.addAll(denseSpecs);
            cache.put(type + "#dense", denseSpecs);
            Spec[] four = new Spec[4];
            for (int i = 0; i < 4; i++) {
                four[i] = fresh(nn.get(2 + i < nn.size() ? 2 + i : 0));
            }
            out.add(rowsOf(type, four));
        }
        cache.put(type, out);
        return out;
    }

    /** A rectangular array of the dimensions, every row made, with edge values. */
    private static Spec dense(String type, int[] dims, int k, Random rnd) {
        if (k == dims.length - 1) {
            return leaf(type, contents(type.charAt(1), dims[k], rnd));
        }
        Spec[] r = new Spec[dims[k]];
        for (int i = 0; i < r.length; i++) {
            r[i] = dense(type.substring(1), dims, k + 1, rnd);
        }
        return rowsOf(type, r);
    }

    private static List<Object> scalarPool(String t, Random rnd, long[] bound) {
        List<Object> vs = new ArrayList<>();
        char c = t.charAt(0);
        if (c == 'Z') {
            vs.add(false);
            vs.add(true);
            return vs;
        }
        List<Long> cand = new ArrayList<>();
        switch (c) {
            case 'B' -> {
                for (long v : new long[] {0, 1, -1, 127, -128, 126, -127, 2, -2, 64, 63, 100}) cand.add(v);
                for (int k = 0; k < 2; k++) cand.add((long) (rnd.nextInt(256) - 128));
            }
            case 'S' -> {
                for (long v : new long[] {0, 1, -1, 32767, -32768, 32766, -32767, 127, 128, -128, -129, 255, 256, 100}) cand.add(v);
                for (int k = 0; k < 2; k++) cand.add((long) (rnd.nextInt(65536) - 32768));
            }
            case 'C' -> {
                for (long v : new long[] {0, 1, 65535, 65534, 127, 128, 255, 256, 32767, 32768, 48, 100}) cand.add(v);
                for (int k = 0; k < 2; k++) cand.add((long) rnd.nextInt(65536));
            }
            default -> {
                for (long v : Proto_LONGS) cand.add(v);
                for (int k = 0; k < 4; k++) cand.add(bound == null ? rnd.nextLong() : bound[0] + (long) (rnd.nextDouble() * (bound[1] - bound[0] + 1)));
            }
        }
        for (long v : cand) {
            if (c != 'I' && c != 'J' || bound == null || (v >= bound[0] && v <= bound[1])) {
                switch (c) {
                    case 'B' -> vs.add((byte) v);
                    case 'S' -> vs.add((short) v);
                    case 'C' -> vs.add((char) v);
                    case 'I' -> vs.add((int) v);
                    default -> vs.add(v);
                }
            }
        }
        return vs;
    }

    // the same values as Proto.LONGS (not referenced, so that this file does not need Proto)
    private static final long[] Proto_LONGS = {0, 1, -1, 2, -2, 3, 5, 7, 10, 31, 32, 33, 63, 64, 65, 100, 127, 128, 255, 256, 32767, 65536, Integer.MAX_VALUE,
        Integer.MIN_VALUE, (long) Integer.MAX_VALUE + 1, (long) Integer.MIN_VALUE - 1, 4294967296L, Long.MAX_VALUE, Long.MIN_VALUE, Long.MAX_VALUE - 1, Long.MIN_VALUE + 1};

    // ------------------------------------------------------------------ inputs

    private static final int[] SMALL = {-1, 0, 0, 0, 1, 1, 1, 2, 2, 3, 5, 9};

    /**
     * Chooses one value for every parameter, at random from the pools. A method that has an array parameter gets a small value for
     * three of four of its integer parameters of 32 bits or less, because they are mostly indexes, lengths and counts, and a large
     * one is out of range (or an allocation that nothing can make) in nearly every run; and a rectangular array for one of two of
     * its arrays of arrays, so that the indexes that are in range reach an element.
     */
    private static final class Gen {
        final List<String> pt;
        final List<List<Object>> dense;
        final Random rnd;
        final boolean arrays;

        Gen(List<String> pt, List<List<Object>> dense, Random rnd) {
            this.pt = pt;
            this.dense = dense;
            this.rnd = rnd;
            boolean a = false;
            for (String t : pt) {
                a |= t.charAt(0) == '[';
            }
            this.arrays = a;
        }

        Object[] base(List<List<Object>> from) {
            Object[] c = new Object[from.size()];
            for (int i = 0; i < c.length; i++) {
                char t = pt.get(i).charAt(0);
                if (arrays && "IBSC".indexOf(t) >= 0 && rnd.nextInt(4) != 0) {
                    int v = SMALL[rnd.nextInt(SMALL.length)];
                    c[i] = t == 'I' ? (Object) v : t == 'B' ? (Object) (byte) v : t == 'S' ? (Object) (short) v : (Object) (char) Math.max(v, 0);
                } else if (t == '[' && !dense.get(i).isEmpty() && rnd.nextInt(2) == 0) {
                    c[i] = dense.get(i).get(rnd.nextInt(dense.get(i).size()));
                } else {
                    c[i] = from.get(i).get(rnd.nextInt(from.get(i).size()));
                }
            }
            return c;
        }
    }

    private static List<Object> sample(List<Object> l, int k, Random rnd) {
        List<Object> out = new ArrayList<>();
        for (int i = 0; i < Math.min(3, l.size()); i++) {
            out.add(l.get(i));
        }
        while (out.size() < Math.min(k, l.size())) {
            out.add(l.get(rnd.nextInt(l.size())));
        }
        return out;
    }

    private static Spec someRow(Spec m, Random rnd) {
        List<Spec> rs = new ArrayList<>();
        for (Spec r : m.rows) {
            if (r != null) {
                rs.add(r);
            }
        }
        return rs.isEmpty() ? null : rs.get(rnd.nextInt(rs.size()));
    }

    private static void rowAlias(List<Object[]> out, List<List<Object>> nn, Gen g, int mi, int ri, Random rnd) {
        int made = 0;
        for (Object o : nn.get(mi)) {
            Spec m = (Spec) o;
            Spec row = someRow(m, rnd);
            if (row == null || made >= 8) {
                continue;
            }
            Object[] c = g.base(nn);
            c[mi] = m;
            c[ri] = row; // the argument ri is a row of the argument mi
            out.add(c);
            made++;
        }
    }

    private static List<Object[]> inputs(List<String> pt, Random rnd, int limit, long[] bound, Map<String, List<Spec>> cache) {
        int n = pt.size();
        List<List<Object>> all = new ArrayList<>();
        List<List<Object>> nn = new ArrayList<>();
        List<List<Object>> denseL = new ArrayList<>();
        for (String t : pt) {
            List<Object> a = new ArrayList<>();
            if (t.charAt(0) == '[') {
                a.addAll(pool(t, rnd, cache));
                denseL.add(new ArrayList<>(cache.getOrDefault(t + "#dense", List.of())));
            } else {
                denseL.add(new ArrayList<>());
                a.addAll(scalarPool(t, rnd, bound));
            }
            all.add(a);
            List<Object> b = new ArrayList<>(a);
            b.removeIf(x -> x == null);
            nn.add(b);
        }
        Gen g = new Gen(pt, denseL, rnd);
        List<Object[]> out = new ArrayList<>();
        long total = 1;
        for (List<Object> a : all) {
            total *= a.size();
            if (total > 1_000_000) {
                break;
            }
        }
        if (total <= limit) {
            product(all, 0, new Object[n], out);
        } else {
            // each choice of each parameter at least once (edge values first), the others typical and non-null
            int most = 0;
            for (List<Object> a : all) {
                most = Math.max(most, a.size());
            }
            for (int j = 0; j < most && out.size() < limit; j++) {
                for (int p = 0; p < n && out.size() < limit; p++) {
                    if (j < all.get(p).size()) {
                        Object[] c = g.base(nn);
                        c[p] = all.get(p).get(j);
                        out.add(c);
                    }
                }
            }
        }
        // null, empty and one element, for every pair of array parameters (which exception comes first depends on it)
        for (int a = 0; a < n; a++) {
            for (int b = a + 1; b < n; b++) {
                if (pt.get(a).charAt(0) != '[' || pt.get(b).charAt(0) != '[') {
                    continue;
                }
                for (int x = 0; x < Math.min(3, all.get(a).size()); x++) {
                    for (int y = 0; y < Math.min(3, all.get(b).size()); y++) {
                        Object[] c = g.base(nn);
                        c[a] = all.get(a).get(x);
                        c[b] = all.get(b).get(y);
                        out.add(c);
                    }
                }
            }
        }
        // aliasing: always run, whatever the limit
        for (int a = 0; a < n; a++) {
            for (int b = a + 1; b < n; b++) {
                String ta = pt.get(a);
                String tb = pt.get(b);
                if (ta.charAt(0) != '[' || tb.charAt(0) != '[') {
                    continue;
                }
                if (ta.equals(tb)) {
                    for (Object o : sample(nn.get(a), 8, rnd)) {
                        Object[] c = g.base(nn);
                        c[a] = o;
                        c[b] = o; // one object
                        out.add(c);
                    }
                    if (ta.charAt(1) == '[') {
                        for (int k = 0; k < 6; k++) { // two arrays of arrays that share a row
                            Spec m1 = (Spec) nn.get(a).get(rnd.nextInt(nn.get(a).size()));
                            Spec m2 = (Spec) nn.get(b).get(rnd.nextInt(nn.get(b).size()));
                            Spec row = someRow(m1, rnd);
                            if (row != null && m2.length() > 0) {
                                Object[] c = g.base(nn);
                                c[a] = m1;
                                c[b] = withRow(m2, rnd.nextInt(m2.length()), row);
                                out.add(c);
                            }
                        }
                    }
                } else if (ta.equals("[" + tb)) {
                    rowAlias(out, nn, g, a, b, rnd);
                } else if (tb.equals("[" + ta)) {
                    rowAlias(out, nn, g, b, a, rnd);
                }
            }
        }
        for (String t : new TreeSet<>(pt)) { // three or more arrays of one type: all one object
            if (t.charAt(0) != '[') {
                continue;
            }
            List<Integer> idx = new ArrayList<>();
            for (int i = 0; i < n; i++) {
                if (pt.get(i).equals(t)) {
                    idx.add(i);
                }
            }
            if (idx.size() >= 3) {
                for (Object o : sample(nn.get(idx.get(0)), 4, rnd)) {
                    Object[] c = g.base(nn);
                    for (int i : idx) {
                        c[i] = o;
                    }
                    out.add(c);
                }
            }
        }
        while (out.size() < limit && total > limit) {
            out.add(g.base(all));
        }
        return out;
    }

    private static void product(List<List<Object>> cs, int i, Object[] cur, List<Object[]> out) {
        if (i == cs.size()) {
            out.add(cur.clone());
            return;
        }
        for (Object v : cs.get(i)) {
            cur[i] = v;
            product(cs, i + 1, cur, out);
        }
    }

    // ------------------------------------------------------------------ copies: Spec -> JVM arrays, Spec -> interpreter heap

    private static Object toJava(Spec s, IdentityHashMap<Spec, Object> memo) {
        if (s == null) {
            return null;
        }
        Object o = memo.get(s);
        if (o != null) {
            return o;
        }
        Object arr = Array.newInstance(classOf(s.type.substring(1)), s.length());
        memo.put(s, arr);
        for (int i = 0; i < s.length(); i++) {
            if (s.rows != null) {
                Array.set(arr, i, toJava(s.rows[i], memo));
            } else {
                long v = s.vals[i];
                switch (s.type.charAt(1)) {
                    case 'Z' -> Array.setBoolean(arr, i, v != 0);
                    case 'B' -> Array.setByte(arr, i, (byte) v);
                    case 'S' -> Array.setShort(arr, i, (short) v);
                    case 'C' -> Array.setChar(arr, i, (char) v);
                    case 'I' -> Array.setInt(arr, i, (int) v);
                    default -> Array.setLong(arr, i, v);
                }
            }
        }
        return arr;
    }

    private static Interp.Arr toModel(Spec s, IdentityHashMap<Spec, Interp.Arr> memo) {
        if (s == null) {
            return null;
        }
        Interp.Arr o = memo.get(s);
        if (o != null) {
            return o;
        }
        Interp.Arr arr = Interp.Arr.alloc(s.type, s.length());
        memo.put(s, arr);
        for (int i = 0; i < s.length(); i++) {
            if (s.rows != null) {
                arr.set(i, toModel(s.rows[i], memo));
            } else {
                long v = s.vals[i];
                switch (s.type.charAt(1)) {
                    case 'Z' -> arr.set(i, v != 0);
                    case 'B' -> arr.set(i, (byte) v);
                    case 'S' -> arr.set(i, (short) v);
                    case 'C' -> arr.set(i, (char) v);
                    case 'I' -> arr.set(i, (int) v);
                    default -> arr.set(i, v);
                }
            }
        }
        return arr;
    }

    private static Object[] javaArgs(Object[] in) {
        IdentityHashMap<Spec, Object> memo = new IdentityHashMap<>();
        Object[] a = new Object[in.length];
        for (int i = 0; i < a.length; i++) {
            a[i] = in[i] instanceof Spec || in[i] == null ? toJava((Spec) in[i], memo) : in[i];
        }
        return a;
    }

    private static Object[] modelArgs(Object[] in) {
        IdentityHashMap<Spec, Interp.Arr> memo = new IdentityHashMap<>();
        Object[] a = new Object[in.length];
        for (int i = 0; i < a.length; i++) {
            a[i] = in[i] instanceof Spec || in[i] == null ? toModel((Spec) in[i], memo) : in[i];
        }
        return a;
    }

    // ------------------------------------------------------------------ dumps: one text for equal contents on both sides

    private static String fmt(Object boxed) {
        return boxed instanceof Character c ? Integer.toString((int) c) : String.valueOf(boxed);
    }

    /** The content of a JVM array; with ids, an object met before is written @k (k: the order of the first visit). */
    private static void dumpJ(Object o, IdentityHashMap<Object, Integer> ids, StringBuilder sb) {
        if (o == null) {
            sb.append("null");
            return;
        }
        if (ids != null) {
            Integer k = ids.get(o);
            if (k != null) {
                sb.append('@').append(k);
                return;
            }
            ids.put(o, ids.size());
        }
        sb.append(descriptorOf(o.getClass())).append('{');
        boolean rows = o.getClass().getComponentType().isArray();
        for (int i = 0, n = Array.getLength(o); i < n; i++) {
            if (i > 0) {
                sb.append(',');
            }
            Object e = Array.get(o, i);
            if (rows) {
                dumpJ(e, ids, sb);
            } else {
                sb.append(fmt(e));
            }
        }
        sb.append('}');
    }

    private static void dumpM(Interp.Arr o, IdentityHashMap<Object, Integer> ids, StringBuilder sb) {
        if (o == null) {
            sb.append("null");
            return;
        }
        if (ids != null) {
            Integer k = ids.get(o);
            if (k != null) {
                sb.append('@').append(k);
                return;
            }
            ids.put(o, ids.size());
        }
        sb.append(o.type).append('{');
        for (int i = 0; i < o.length; i++) {
            if (i > 0) {
                sb.append(',');
            }
            if (o.isRows()) {
                dumpM((Interp.Arr) o.get(i), ids, sb);
            } else {
                sb.append(fmt(o.get(i)));
            }
        }
        sb.append('}');
    }

    /** The arguments as text, arrays with the alias marks. */
    private static String argsJ(Object[] args) {
        IdentityHashMap<Object, Integer> ids = new IdentityHashMap<>();
        StringBuilder sb = new StringBuilder("(");
        for (int i = 0; i < args.length; i++) {
            sb.append(i > 0 ? ", " : "");
            if (args[i] == null || args[i].getClass().isArray()) {
                dumpJ(args[i], ids, sb);
            } else {
                sb.append(tagOf(args[i])).append(':').append(fmt(args[i]));
            }
        }
        return sb.append(')').toString();
    }

    private static String tagOf(Object boxed) {
        return boxed instanceof Boolean ? "Z" : boxed instanceof Byte ? "B" : boxed instanceof Short ? "S" : boxed instanceof Character ? "C" : boxed instanceof Integer ? "I" : "J";
    }

    private static String heapJ(Object[] args, boolean marks) {
        IdentityHashMap<Object, Integer> ids = marks ? new IdentityHashMap<>() : null;
        StringBuilder sb = new StringBuilder();
        for (Object a : args) {
            if (a == null || a.getClass().isArray()) {
                dumpJ(a, ids, sb);
                sb.append(';');
            }
        }
        return sb.toString();
    }

    private static String heapM(Object[] args, boolean marks) {
        IdentityHashMap<Object, Integer> ids = marks ? new IdentityHashMap<>() : null;
        StringBuilder sb = new StringBuilder();
        for (Object a : args) {
            if (a == null || a instanceof Interp.Arr) {
                dumpM((Interp.Arr) a, ids, sb);
                sb.append(';');
            }
        }
        return sb.toString();
    }

    private static String resultJ(String ret, Object r) {
        if (ret.equals("V")) {
            return "void";
        }
        if (r == null) {
            return "null";
        }
        if (r.getClass().isArray()) {
            StringBuilder sb = new StringBuilder("array ");
            dumpJ(r, null, sb);
            return sb.toString();
        }
        return ret + ":" + fmt(r);
    }

    private static String resultM(String ret, Object r) {
        if (r == Interp.VOID) {
            return "void";
        }
        if (r == null) {
            return "null";
        }
        if (r instanceof Interp.Arr a) {
            StringBuilder sb = new StringBuilder("array ");
            dumpM(a, null, sb);
            return sb.toString();
        }
        return ret + ":" + fmt(r);
    }

    // ------------------------------------------------------------------ one run on each side

    private record Out(String kind, String text, String content, String alias) {
        String show() {
            return switch (kind) {
                case "ret" -> "returns " + text + " heap " + alias;
                case "throw" -> "throws " + text;
                default -> kind + " " + text;
            };
        }
    }

    private static Out runModel(Interp in, String id, String ret, Object[] args) {
        try {
            Object r = in.invoke(id, args);
            return new Out("ret", resultM(ret, r), heapM(args, false), heapM(args, true));
        } catch (Interp.Throws t) {
            return new Out("throw", t.cls, null, null);
        } catch (Interp.Diverges d) {
            return new Out("skip", d.getMessage(), null, null);
        } catch (StackOverflowError so) {
            return new Out("skip", "java stack of the interpreter", null, null);
        } catch (AssertionError | RuntimeException e) {
            return new Out("error", "interpreter: " + e, null, null);
        }
    }

    private static Out runJvm(Method jm, String ret, Object[] args) {
        try {
            Object r = jm.invoke(null, args);
            return new Out("ret", resultJ(ret, r), heapJ(args, false), heapJ(args, true));
        } catch (InvocationTargetException ite) {
            Throwable t = ite.getCause();
            if (t instanceof StackOverflowError || t instanceof OutOfMemoryError) {
                return new Out("skip", t.getClass().getName(), null, null);
            }
            return new Out("throw", t.getClass().getName(), null, null);
        } catch (StackOverflowError | OutOfMemoryError t) {
            return new Out("skip", t.getClass().getName(), null, null);
        } catch (IllegalAccessException | IllegalArgumentException e) {
            throw new IllegalStateException(e);
        }
    }

    /** One thread with a big stack, replaced when a run does not end (a JVM method that loops cannot be stopped). */
    private static final class Worker {
        private ExecutorService ex;

        Worker() {
            fresh();
        }

        void fresh() {
            ex = Executors.newSingleThreadExecutor(r -> {
                Thread t = new Thread(null, r, "m3-harness", 256L << 20);
                t.setDaemon(true);
                return t;
            });
        }

        <T> T call(Callable<T> c, long ms) throws Exception {
            Future<T> f = ex.submit(c);
            try {
                return f.get(ms, TimeUnit.MILLISECONDS);
            } catch (TimeoutException e) {
                ex.shutdownNow();
                fresh();
                throw e;
            }
        }

        void close() {
            ex.shutdownNow();
        }
    }

    private static boolean same(Out j, Out m) {
        if (!j.kind().equals(m.kind())) {
            return false;
        }
        if (j.kind().equals("throw")) {
            return j.text().equals(m.text());
        }
        return j.text().equals(m.text()) && j.content().equals(m.content()) && (!strictAlias || j.alias().equals(m.alias()));
    }

    /** Some array object of the input is reachable by two paths: an argument twice, a row twice, or an argument that is a row of another. */
    private static boolean hasAlias(Object[] in) {
        IdentityHashMap<Spec, Boolean> seen = new IdentityHashMap<>();
        for (Object o : in) {
            if (o instanceof Spec s && visit(s, seen)) {
                return true;
            }
        }
        return false;
    }

    private static boolean visit(Spec s, IdentityHashMap<Spec, Boolean> seen) {
        if (s == null) {
            return false;
        }
        if (seen.put(s, true) != null) {
            return true;
        }
        if (s.rows != null) {
            for (Spec r : s.rows) {
                if (visit(r, seen)) {
                    return true;
                }
            }
        }
        return false;
    }

    /**
     * Runs every method of {@code lifted} (ids of lifted methods of {@code doc}) of the classes in {@code classes} on edge inputs, on the
     * JVM and on the interpreter. {@code limit} is the number of inputs of a method (up to it, chosen at random from the pools after
     * every choice of every parameter has run once, or all of them when there are fewer); the inputs with aliased arguments come
     * in addition. {@code classNames} are loaded first (and initialized); a method is found by the class and descriptor of its id.
     */
    static Result compare(Path classes, List<String> classNames, Map<String, Object> doc, Set<String> lifted, long seed, int limit) throws Exception {
        Result res = new Result();
        Interp interp = new Interp(doc);
        interp.maxSteps = maxSteps;
        long[] bound = null;
        if (System.getenv("BOUND") != null) {
            String[] b = System.getenv("BOUND").split(",");
            bound = new long[] {Long.parseLong(b[0]), Long.parseLong(b[1])};
        }
        Worker w = new Worker();
        try (URLClassLoader cl = new URLClassLoader(new java.net.URL[] {classes.toUri().toURL()}, Harness.class.getClassLoader())) {
            // A class that holds no lifted method is not loaded: a refused method is refused whether or not its class verifies (L12),
            // and ECJ writes a class for `Object[] o = c ? a : b` (an int[][] and a long[][]) that HotSpot rejects (docs/notes/ir-spec-m3.md,
            // "Round 2"). A class that holds a lifted method must load: if it does not, that is the failure of the tool that L12 says.
            Set<String> holders = new HashSet<>();
            for (String id : lifted) {
                holders.add(id.substring(0, id.indexOf('#')));
            }
            for (String cn : classNames) {
                if (holders.contains(cn)) {
                    Class.forName(cn, true, cl);
                }
            }
            Random rnd = new Random(seed);
            for (String id : new TreeSet<>(lifted)) {
                String cname = id.substring(0, id.indexOf('#'));
                String rest = id.substring(id.indexOf('#') + 1);
                String name = rest.substring(0, rest.indexOf('('));
                String desc = rest.substring(rest.indexOf('('));
                Class<?> c = Class.forName(cname, true, cl);
                Method jm = null;
                for (Method m : c.getDeclaredMethods()) {
                    if (m.getName().equals(name) && methodDescriptor(m).equals(desc)) {
                        jm = m;
                    }
                }
                if (jm == null) {
                    throw new IllegalArgumentException("no method " + id + " in the compiled classes");
                }
                jm.setAccessible(true);
                final Method jmethod = jm;
                List<String> pt = paramTypes(desc);
                String ret = retType(desc);
                Map<String, List<Spec>> cache = new java.util.HashMap<>();
                int timeouts = 0;
                for (Object[] in : inputs(pt, rnd, limit, bound, cache)) {
                    res.runs++;
                    Object[] margs = modelArgs(in);
                    Out m = w.call(() -> runModel(interp, id, ret, margs), 60_000);
                    if (m.kind().equals("skip")) {
                        res.skipped++;
                        res.skippedDiverge++;
                        if (debug) {
                            System.out.println("skip(model) " + id + " " + argsJ(javaArgs(in)) + " " + m.text());
                        }
                        continue;
                    }
                    Object[] jargs = javaArgs(in);
                    String argText = argsJ(jargs);
                    Out j;
                    try {
                        j = w.call(() -> runJvm(jmethod, ret, jargs), jvmTimeoutMs);
                    } catch (TimeoutException te) {
                        res.mismatches++;
                        if (res.problems.size() < 5) {
                            res.problems.add(id + " " + argText + ": jvm does not end (" + jvmTimeoutMs + " ms), model " + m.show());
                        }
                        if (++timeouts >= 2) {
                            res.problems.add(id + ": stopped after two runs that do not end on the JVM");
                            break;
                        }
                        continue;
                    }
                    if (j.kind().equals("skip")) {
                        res.skipped++;
                        res.skippedJvm++;
                        if (debug) {
                            System.out.println("skip(jvm) " + id + " " + argText + " " + j.text());
                        }
                        continue;
                    }
                    for (Object o : in) {
                        if (o == null) {
                            res.nullRuns++;
                            break;
                        }
                    }
                    if (hasAlias(in)) {
                        res.aliasRuns++;
                    }
                    if (j.kind().equals("ret")) {
                        res.returned++;
                        if (ret.equals("V")) {
                            res.voidResults++;
                        } else if (ret.charAt(0) == '[' && !j.text().equals("null")) {
                            res.arrayResults++;
                        }
                    } else if (j.kind().equals("throw")) {
                        res.threw++;
                    }
                    if (!same(j, m)) {
                        res.mismatches++;
                        if (res.problems.size() < 5) {
                            res.problems.add(id + " " + argText + ": jvm " + j.show() + " model " + m.show());
                        }
                    }
                }
            }
        } finally {
            w.close();
        }
        return res;
    }

    // ------------------------------------------------------------------ main: a document and the source it was lifted from

    /** {@code Harness <source.java> <ClassName> <doc.json> [seed [limit]]}: compare every lifted method of the document with the compiled source. */
    public static void main(String[] args) throws Exception {
        String src = Files.readString(Path.of(args[0]));
        String cls = args[1];
        Path dir = compile(cls, src);
        Map<String, Object> doc = Json.m(Json.parse(Files.readString(Path.of(args[2]))));
        Set<String> lifted = new TreeSet<>();
        for (Object m : Json.l(doc.get("methods"))) {
            if (!Json.m(m).containsKey("refused")) {
                lifted.add((String) Json.m(m).get("id"));
            }
        }
        Result r = compare(dir, List.of(cls), doc, lifted, args.length > 3 ? Long.parseLong(args[3]) : 1, args.length > 4 ? Integer.parseInt(args[4]) : 400);
        System.out.println("methods " + lifted.size() + " " + r.summary());
        r.problems.forEach(System.out::println);
        System.exit(r.mismatches == 0 ? 0 : 1);
    }
}
