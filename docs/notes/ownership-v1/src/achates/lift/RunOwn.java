package achates.lift;

import static achates.lift.Json.l;
import static achates.lift.Json.m;

import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.net.URL;
import java.net.URLClassLoader;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.IdentityHashMap;
import java.util.List;
import java.util.Map;
import java.util.Random;
import java.util.TreeMap;

/**
 * SCRATCH, M3-T3a: RunOwn &lt;seed0&gt; &lt;programs&gt; &lt;methods&gt; [inputs]: random programs (GenOwn), compiled with javac, lifted by the kit, judged by
 * OwnCheck (docs/ownership.md), and for every method run on the real JVM and in the value model (OwnModel) on random inputs that satisfy A. An
 * ACCEPTED method must agree: result, every parameter's final value (the unwritten ones unchanged), the exception class; the shape rule (no
 * sharing among arguments and the result); the model's bindings equal the checker's. A REJECTED method is run too, to count the rejections that
 * were needed (the model and the JVM differ) and those that were not.
 */
final class RunOwn {
    static final Object[] none = {};
    static final String COMPILER = System.getenv("COMPILER") != null ? System.getenv("COMPILER") : "javac";

    public static void main(String[] a) throws Exception {
        long seed0 = Long.parseLong(a[0]);
        int programs = Integer.parseInt(a[1]);
        int methods = Integer.parseInt(a[2]);
        int inputs = a.length > 3 ? Integer.parseInt(a[3]) : 24;
        int accepted = 0, rejected = 0, acceptedRuns = 0, bad = 0, compileFail = 0, invalid = 0, refusedByLifter = 0;
        int rejNeeded = 0, rejNotNeeded = 0, rejNoRuns = 0;
        Map<String, Integer> reasons = new TreeMap<>();
        Map<String, Integer> acceptedBy = new TreeMap<>();
        List<String> problems = new ArrayList<>();
        int moves = 0, acceptedWithMove = 0, acceptedWithRowRead = 0, acceptedFresh = 0;
        for (int k = 0; k < programs; k++) {
            long seed = seed0 + k;
            String src = new GenOwn(seed).program(methods);
            Path dir;
            try {
                dir = COMPILER.equals("ecj") ? Ecj.compile("p.A", src) : Proto.compile("p.A", src);
            } catch (java.io.IOException e) {
                compileFail++;
                if (System.getenv("SHOWSKIP") != null) {
                    System.out.println("seed " + seed + " does not compile: " + e.getMessage().lines().limit(8).toList());
                }
                continue;
            }
            Proto.Run run = Proto.pipeline(dir, List.of("p.A"), COMPILER, null);
            List<String> errs = Proto.check(run.doc, false);
            if (!errs.isEmpty()) {
                invalid++;
                System.out.println("seed " + seed + " INVALID " + errs.stream().limit(3).toList());
                continue;
            }
            URLClassLoader cl = new URLClassLoader(new URL[] {dir.toUri().toURL()});
            Class<?> cls = cl.loadClass("p.A");
            for (Object mo : l(run.doc.get("methods"))) {
                Map<String, Object> mm = m(mo);
                String id = (String) mm.get("id");
                if (mm.containsKey("refused")) {
                    refusedByLifter++;
                    continue;
                }
                OwnCheck.Result res = OwnCheck.check(mm);
                String name = id.substring(id.indexOf('#') + 1, id.indexOf('('));
                Method jm = cls.getDeclaredMethod(name, int[].class, int[].class, int[][].class, int[][].class, int[][][].class, int.class, int.class);
                jm.setAccessible(true);
                Random rnd = new Random(seed * 1000003L + name.hashCode());
                int diverged = 0, ran = 0;
                String firstProblem = null;
                for (int t = 0; t < inputs; t++) {
                    Object[] in = input(rnd);
                    String why = compare(jm, mm, res, in);
                    ran++;
                    if (why != null) {
                        diverged++;
                        if (firstProblem == null) {
                            firstProblem = why;
                        }
                    }
                }
                if (res.accepted) {
                    accepted++;
                    acceptedRuns += ran;
                    boolean row = false;
                    String body = String.valueOf(mm.get("body"));
                    if (!res.moves.isEmpty()) {
                        acceptedWithMove++;
                    }
                    if (body.contains("elem") && body.contains("[[")) {
                        acceptedWithRowRead++;
                    }
                    if (diverged > 0) {
                        bad++;
                        problems.add("seed " + seed + " " + id + " ACCEPTED but " + firstProblem + "\n" + src);
                    }
                } else {
                    rejected++;
                    for (String c : res.reasons) {
                        reasons.merge(c, 1, Integer::sum);
                    }
                    if (diverged > 0) {
                        rejNeeded++;
                    } else {
                        rejNotNeeded++;
                    }
                }
            }
        }
        System.out.println("programs " + programs + " compileFail " + compileFail + " invalid " + invalid + " | methods: lifterRefused " + refusedByLifter + " accepted " + accepted
                + " rejected " + rejected + " | accepted runs " + acceptedRuns + " | accepted with a move " + acceptedWithMove + " | ACCEPTED BUT WRONG: " + bad);
        System.out.println("rejected methods whose model differs from the JVM on some input: " + rejNeeded + "; the same on every input tried: " + rejNotNeeded);
        reasons.forEach((c, n) -> System.out.println("  reason " + c + ": " + n));
        for (int p = 0; p < Math.min(3, problems.size()); p++) {
            System.out.println("---- " + problems.get(p));
        }
    }

    // ------------------------------------------------------------------ inputs

    static int[] ints(Random r, int n) {
        int[] x = new int[n];
        for (int k = 0; k < n; k++) {
            x[k] = r.nextInt(7) - 2;
        }
        return x;
    }

    static int[][] rows(Random r, int n) {
        int[][] m = new int[n][];
        for (int k = 0; k < n; k++) {
            m[k] = ints(r, r.nextInt(8) == 0 ? 0 : 1 + r.nextInt(3));
        }
        return m;
    }

    static int alen(Random r) {
        int c = r.nextInt(12);
        return c == 0 ? 0 : c == 1 ? 1 : 2 + r.nextInt(3);
    }

    static int[][][] rows3(Random r, int n) {
        int[][][] z = new int[n][][];
        for (int k = 0; k < n; k++) {
            z[k] = rows(r, r.nextInt(8) == 0 ? 0 : 1 + r.nextInt(3));
        }
        return z;
    }

    /** distinct arrays, non-null, rows non-null and distinct: satisfies nonnull, unshared, disjoint */
    static Object[] input(Random r) {
        return new Object[] {ints(r, alen(r)), ints(r, alen(r)), rows(r, alen(r)), rows(r, alen(r)), rows3(r, alen(r)), r.nextInt(6) - 1, r.nextInt(6) - 1};
    }

    static Object deepCopy(Object o) {
        if (o instanceof int[] x) {
            return x.clone();
        }
        if (o instanceof int[][] x) {
            int[][] y = new int[x.length][];
            for (int k = 0; k < x.length; k++) {
                y[k] = x[k].clone();
            }
            return y;
        }
        if (o instanceof int[][][] x) {
            int[][][] y = new int[x.length][][];
            for (int k = 0; k < x.length; k++) {
                y[k] = (int[][]) deepCopy(x[k]);
            }
            return y;
        }
        return o;
    }

    static String show(Object o) {
        if (o == null) {
            return "null";
        }
        if (o instanceof int[] x) {
            return java.util.Arrays.toString(x);
        }
        if (o instanceof Object[] x) {
            StringBuilder sb = new StringBuilder("[");
            for (int k = 0; k < x.length; k++) {
                sb.append(k == 0 ? "" : ",").append(show(x[k]));
            }
            return sb.append("]").toString();
        }
        return String.valueOf(o);
    }

    /** The objects reachable from the roots: a violation if one is reached twice (the shape rule, PLAN 9.2 check 1). */
    static boolean forest(List<Object> roots) {
        IdentityHashMap<Object, Boolean> seen = new IdentityHashMap<>();
        for (Object r : roots) {
            if (!walk(r, seen)) {
                return false;
            }
        }
        return true;
    }

    private static boolean walk(Object o, IdentityHashMap<Object, Boolean> seen) {
        if (o == null || !o.getClass().isArray()) {
            return true;
        }
        if (seen.put(o, true) != null) {
            return false;
        }
        if (o instanceof Object[] x) {
            for (Object e : x) {
                if (!walk(e, seen)) {
                    return false;
                }
            }
        }
        return true;
    }

    /** null when the JVM and the model agree, else a description */
    static String compare(Method jm, Map<String, Object> mm, OwnCheck.Result res, Object[] in) throws Exception {
        Object[] jin = new Object[in.length];
        Object[] before = new Object[in.length];
        for (int k = 0; k < in.length; k++) {
            jin[k] = deepCopy(in[k]);
            before[k] = show(in[k]);
        }
        // JVM
        String jKind;
        String jCls = null;
        Object jRes = null;
        try {
            jRes = jm.invoke(null, jin);
            jKind = "ok";
        } catch (InvocationTargetException e) {
            jKind = "throw";
            jCls = e.getCause().getClass().getName();
        }
        // model
        OwnModel model = new OwnModel(mm, res);
        OwnModel.Out out = model.run(new Object[] {deepCopy(in[0]), deepCopy(in[1]), deepCopy(in[2]), deepCopy(in[3]), deepCopy(in[4]), in[5], in[6]});
        if (out.kind.equals("crash")) {
            return "the model crashed: " + out.crash;
        }
        if (!jKind.equals(out.kind)) {
            return "JVM " + jKind + " " + jCls + ", model " + out;
        }
        if (res.accepted) {
            for (Map<String, String> uses : res.resolution.values()) {
                for (Map.Entry<String, String> u : uses.entrySet()) {
                    if (u.getValue().startsWith("UNUSABLE")) {
                        return "an accepted method has an unusable binding at a use: " + u;
                    }
                }
            }
        }
        if (res.accepted && !model.bindingMismatches.isEmpty()) {
            return "bindings differ: " + model.bindingMismatches.get(0);
        }
        if (jKind.equals("throw")) {
            return jCls.equals(out.cls) ? null : "JVM throws " + jCls + ", model " + out.cls;
        }
        String jr = jRes == null ? "void" : show(jRes);
        if (!jr.equals(out.value)) {
            return "result: JVM " + jr + ", model " + out.value;
        }
        int pi = 0;
        for (int k = 0; k < 5; k++) {
            String after = show(jin[k]);
            if (!after.equals(out.params.get(pi))) {
                return "parameter " + k + " after: JVM " + after + ", model " + out.params.get(pi);
            }
            if (res.accepted && !res.writes.contains(k) && !after.equals(before[k])) {
                return "parameter " + k + " is changed on the JVM and not in writes";
            }
            pi++;
        }
        if (res.accepted) {
            List<Object> roots = new ArrayList<>();
            for (int k = 0; k < 5; k++) {
                roots.add(jin[k]);
            }
            roots.add(jRes);
            if (!forest(roots)) {
                return "the arguments and the result are not a forest after the call";
            }
        }
        return null;
    }
}
