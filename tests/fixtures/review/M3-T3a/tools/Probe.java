package achates.lift;

import static achates.lift.Json.l;
import static achates.lift.Json.m;

import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.net.URL;
import java.net.URLClassLoader;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.IdentityHashMap;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Random;
import java.util.TreeSet;

/**
 * Reviewer's driver for M3-T3a (the text of docs/ownership.md: the rules of checker v1). It lives in the package of the
 * author's scratch kits (docs/notes/ir-spec-check-m3/src for the lifter, docs/notes/ownership-v1/src for the prototype
 * checker OwnCheck and the value model OwnModel, both compiled beside it), so that every program here is judged by the
 * author's literal reading of the text and run on the JVM against the value model of section 2.
 *
 * <pre>
 * Probe &lt;outDir&gt; &lt;file&gt;...     each file: Name.java (javac; COMPILER=ecj for ECJ) or Name.kt (kotlinc; KOTLIN_LIB)
 * </pre>
 *
 * For each file it writes {@code <outDir>/<Name>.own.txt}: one line per method of the document, in the document's order,
 * with the prototype's verdict, reasons (with their lines), reads, writes, the kind of the result and the callees (the
 * members of the manifest that the text fixes, less the words of assumes and the hazards). It prints {@code ok NAME} or
 * {@code FAIL NAME} with the problems: a method whose verdict or reason set is not the one its fixture header gives
 * (docs/fixture-format.md 3.2), an accepted method on which the JVM and the value model differ on some input that
 * satisfies A (the result, a parameter's final value, the exception class, the forest, a parameter changed and not in
 * writes, a binding at a use that is not the checker's), or a method the lifter refused. -Dinputs=N bounds the inputs per
 * method (default 24), -Dseed the seed. OWN_MUT=&lt;fault&gt; is the prototype's planted fault (run.sh uses it for the power of
 * the set, and OWN_MUT=noallockill for the text's own reading, which has no rule for an allocation that runs again).
 */
final class Probe {
    record Expect(String verdict, List<String> reasons, String selector) {}

    public static void main(String[] a) throws Exception {
        Path out = Path.of(a[0]);
        Files.createDirectories(out);
        int limit = Integer.getInteger("inputs", 24);
        long seed = Long.getLong("seed", 11L);
        String compilerEnv = System.getenv("COMPILER") != null ? System.getenv("COMPILER") : "javac";
        int fails = 0;
        for (int i = 1; i < a.length; i++) {
            Path src = Path.of(a[i]);
            String name = src.getFileName().toString().replaceFirst("\\.[a-z]+$", "");
            String text = Files.readString(src);
            Path dir;
            List<String> classes = new ArrayList<>();
            String compiler;
            String primary;
            try {
                if (a[i].endsWith(".java")) {
                    compiler = compilerEnv;
                    primary = className(text, name);
                    dir = compiler.equals("ecj") ? Ecj.compile(primary, text) : Proto.compile(primary, text);
                    classes.add(primary);
                    // the other top-level classes of the file (a driver): their class files are beside the primary's
                    String pkgDir = primary.contains(".") ? primary.substring(0, primary.lastIndexOf('.')).replace('.', '/') : "";
                    try (var s = Files.list(dir.resolve(pkgDir))) {
                        for (Path p : s.toList()) {
                            String f = p.getFileName().toString();
                            if (f.endsWith(".class")) {
                                String c = (pkgDir.isEmpty() ? "" : pkgDir.replace('/', '.') + ".") + f.substring(0, f.length() - 6);
                                if (!classes.contains(c)) {
                                    classes.add(c);
                                }
                            }
                        }
                    }
                } else if (a[i].endsWith(".kt")) {
                    compiler = "kotlinc";
                    String lib = System.getenv("KOTLIN_LIB");
                    if (lib == null) {
                        System.out.println("skip " + name + " (no KOTLIN_LIB)");
                        continue;
                    }
                    dir = SpecCheck3.compileKotlin(src, lib, classes);
                    String pkg = packageOf(text);
                    primary = classes.contains(pkg + name) ? pkg + name : pkg + name + "Kt";
                } else {
                    System.out.println("FAIL " + name + ": not a .java or .kt file");
                    fails++;
                    continue;
                }
            } catch (Exception e) {
                System.out.println("FAIL " + name + ": does not compile: " + e.getMessage().lines().findFirst().orElse(""));
                fails++;
                continue;
            }
            List<String> problems = new ArrayList<>();
            Proto.Run run;
            try {
                run = Proto.pipeline(dir, classes, compiler, null);
            } catch (Throwable t) {
                System.out.println("FAIL " + name + ": the lifter fails: " + t);
                fails++;
                continue;
            }
            List<String> errs = Proto.check(run.doc, false);
            for (String e : errs) {
                problems.add("kit validator: " + e);
            }
            Map<String, OwnCheck.Result> all = OwnCheck.checkDocument(run.doc);
            Map<String, Expect> expects = header(text, primary, all.keySet());
            Map<String, Moved> moved = moved(src.toAbsolutePath().getParent().resolve("expected").resolve("m6.txt"));
            StringBuilder own = new StringBuilder();
            List<URL> urls = new ArrayList<>();
            urls.add(dir.toUri().toURL());
            if (compiler.equals("kotlinc")) {   // the Kotlin intrinsics are in the stdlib
                try (var s = Files.list(Path.of(System.getenv("KOTLIN_LIB")))) {
                    for (Path p : s.toList()) {
                        if (p.getFileName().toString().startsWith("kotlin-stdlib")) {
                            urls.add(p.toUri().toURL());
                        }
                    }
                }
            }
            URLClassLoader cl = new URLClassLoader(urls.toArray(new URL[0]));
            int accepted = 0, rejected = 0, refused = 0, judged = 0, modelRuns = 0, rejDiverge = 0, rejSkipped = 0, noModel = 0;
            for (Object mo : l(run.doc.get("methods"))) {
                Map<String, Object> mm = m(mo);
                String id = (String) mm.get("id");
                OwnCheck.Result r = all.get(id);
                if (r == null) {
                    problems.add("no checker result for " + id);
                    continue;
                }
                Expect want = expects.get(id);
                if (mm.containsKey("refused")) {
                    refused++;
                    own.append(id).append(" REFUSED ").append(r.reasonLines).append('\n');
                    if (want != null) {
                        problems.add(id + ": the lifter refuses it (" + r.reasons + "); the fixture expects " + want.verdict());
                    }
                    continue;
                }
                List<String> pnames = new ArrayList<>();
                for (Object p : l(mm.get("params"))) {
                    pnames.add((String) m(p).get("name"));
                }
                if (r.accepted) {
                    accepted++;
                    own.append(id).append(" ACCEPT reads=").append(names(r.reads, pnames)).append(" writes=").append(names(r.writes, pnames))
                            .append(" ret=").append(r.retKind).append(" callees=").append(r.callees).append('\n');
                } else {
                    rejected++;
                    own.append(id).append(" REJECT ").append(r.reasonLines).append('\n');
                }
                Moved mv = moved.get(id);
                if (want != null && mv != null) {
                    // M6-T1e reviewer step: a part whose verdict docs/ownership.md as M6-T1a's text gives it moves (expected/m6.txt). The
                    // prototype is the v1 text's literal reading and must still give the line's first reading; the header gives the second
                    judged++;
                    String p = judge(id, r, mv.proto());
                    if (p != null) {
                        problems.add("expected/m6.txt: the v1 prototype no longer gives the reading the line holds: " + p);
                    }
                    if (!same(want, mv.header())) {
                        problems.add("expected/m6.txt: " + id + ": the header says " + want.verdict() + " " + want.reasons() + ", the line's M6 reading "
                                + mv.header().verdict() + " " + mv.header().reasons());
                    }
                } else if (want != null) {
                    judged++;
                    String p = judge(id, r, want);
                    if (p != null) {
                        problems.add(p);
                    }
                }
                // the JVM against the value model, on inputs that satisfy A
                Method jm = find(cl, id);
                if (jm == null) {
                    problems.add(id + ": no such method on the JVM");
                    continue;
                }
                if (!modelable(jm)) {
                    if (r.accepted && want != null) {
                        problems.add(id + ": accepted, but its parameter types are not the model's (int and int arrays only): no JVM comparison");
                    }
                    continue;
                }
                if (hasCall(mm)) {   // the prototype's model has no call: such a method is judged by the checker alone
                    noModel++;
                    continue;
                }
                Random rnd = new Random(seed * 1000003L + id.hashCode());
                int diverged = 0;
                String first = null;
                for (int t = 0; t < limit; t++) {
                    Object[] in = inputs(jm, rnd);
                    String why = compare(jm, mm, r, in);
                    modelRuns++;
                    if (why != null) {
                        diverged++;
                        if (first == null) {
                            first = why + " on " + show(in);
                        }
                    }
                }
                if (r.accepted && diverged > 0) {
                    problems.add(id + ": ACCEPTED, but the value model and the JVM differ: " + first);
                } else if (!r.accepted) {
                    if (diverged > 0) {
                        rejDiverge++;
                    } else {
                        rejSkipped++;
                    }
                }
            }
            Files.writeString(out.resolve(name + ".own.txt"), own.toString());
            // every expectation must have met a method
            for (Map.Entry<String, Expect> e : expects.entrySet()) {
                if (!all.containsKey(e.getKey())) {
                    problems.add("the header names " + e.getValue().selector() + " (" + e.getKey() + "), which the document does not hold");
                }
            }
            // and every line of expected/m6.txt of this file's classes a part of its header
            for (String id : moved.keySet()) {
                if (classes.contains(id.substring(0, id.indexOf('#'))) && !expects.containsKey(id)) {
                    problems.add("expected/m6.txt names " + id + ", which no part of the header selects");
                }
            }
            String line = name + " [" + compiler + "] methods=" + all.size() + " accepted=" + accepted + " rejected=" + rejected + " refused=" + refused
                    + " judged=" + judged + " modelRuns=" + modelRuns + " rejectedThatDiverge=" + rejDiverge + " rejectedThatDoNot=" + rejSkipped
                    + (noModel == 0 ? "" : " noModel(calls)=" + noModel);
            if (problems.isEmpty()) {
                System.out.println("ok   " + line);
            } else {
                fails++;
                System.out.println("FAIL " + line);
                for (String p : problems) {
                    System.out.println("     " + p);
                }
            }
        }
        System.exit(fails == 0 ? 0 : 1);
    }

    // ------------------------------------------------------------------ the parts whose verdict M6-T1a's text moves (M6-T1e reviewer step)

    /** The prototype's (v1) reading and the header's (M6) reading of a part that docs/ownership.md as M6-T1a's text gives it moves. */
    record Moved(Expect proto, Expect header, String why) {}

    /** expected/m6.txt: {@code <method id> TAB <v1 reading> TAB <M6 reading> TAB <why>}, a reading being {@code ACCEPT} or
     *  {@code REJECT CODE[, CODE...]}; {@code #} lines are comments. No file: no moved part. */
    static Map<String, Moved> moved(Path f) throws Exception {
        Map<String, Moved> out = new LinkedHashMap<>();
        if (!Files.exists(f)) {
            return out;
        }
        for (String ln : Files.readAllLines(f)) {
            if (ln.isBlank() || ln.startsWith("#")) {
                continue;
            }
            String[] t = ln.split("\t");
            if (t.length != 4 || out.containsKey(t[0])) {
                throw new IllegalStateException("expected/m6.txt: a malformed or repeated line: " + ln);
            }
            out.put(t[0], new Moved(reading(t[1]), reading(t[2]), t[3]));
        }
        return out;
    }

    static Expect reading(String s) {
        if (s.equals("ACCEPT")) {
            return new Expect("ACCEPT", List.of(), "(expected/m6.txt)");
        }
        if (!s.startsWith("REJECT ")) {
            throw new IllegalStateException("expected/m6.txt: not a reading: " + s);
        }
        return new Expect("REJECT", List.of(s.substring(7).split(", ")), "(expected/m6.txt)");
    }

    /** The same verdict and the same reason entries (as written; docs/fixture-format.md 3.2 compares entries, not their order). */
    static boolean same(Expect a, Expect b) {
        return a.verdict() != null && a.verdict().equals(b.verdict()) && new TreeSet<>(a.reasons()).equals(new TreeSet<>(b.reasons()));
    }

    // ------------------------------------------------------------------ the header (docs/fixture-format.md 2, 3.2, 4)

    static String packageOf(String text) {
        for (String ln : text.split("\n")) {
            String s = ln.trim();
            if (s.startsWith("package ")) {
                return s.substring(8).replace(";", "").trim() + ".";
            }
        }
        return "";
    }

    static String className(String text, String name) {
        return packageOf(text) + name;
    }

    /** method id to expectation, from the header's method parts (a header without parts: every method of the primary class). */
    static Map<String, Expect> header(String text, String primary, java.util.Set<String> ids) {
        Map<String, Expect> out = new LinkedHashMap<>();
        String[] lines = text.split("\n");
        if (lines.length == 0 || !lines[0].equals("// achates-fixture")) {
            return out;
        }
        String fileVerdict = null, fileReason = null;
        String sel = null, verdict = null, reason = null;
        List<String[]> parts = new ArrayList<>();
        for (int i = 1; i < lines.length && lines[i].startsWith("//"); i++) {
            String s = lines[i].substring(2).trim();
            int c = s.indexOf(':');
            if (c < 0) {
                continue;
            }
            String key = s.substring(0, c).trim(), val = s.substring(c + 1).trim();
            if (key.equals("method")) {
                if (sel != null) {
                    parts.add(new String[] {sel, verdict, reason});
                }
                sel = val;
                verdict = null;
                reason = null;
            } else if (key.equals("verdict")) {
                if (sel == null) {
                    fileVerdict = val;
                } else {
                    verdict = val;
                }
            } else if (key.equals("reason")) {
                if (sel == null) {
                    fileReason = val;
                } else {
                    reason = val;
                }
            }
        }
        if (sel != null) {
            parts.add(new String[] {sel, verdict, reason});
        }
        if (parts.isEmpty()) {
            for (String id : ids) {
                if (id.startsWith(primary + "#")) {
                    out.put(id, new Expect(fileVerdict, reasons(fileReason), "(the file part)"));
                }
            }
            return out;
        }
        for (String[] p : parts) {
            String v = p[1] != null ? p[1] : fileVerdict;
            String r = p[2] != null ? p[2] : (p[1] == null ? fileReason : null);
            String id = resolve(p[0], primary, ids);
            out.put(id, new Expect(v, reasons(r), p[0]));
        }
        return out;
    }

    static List<String> reasons(String r) {
        List<String> out = new ArrayList<>();
        if (r == null) {
            return out;
        }
        for (String e : r.split(", ")) {
            out.add(e.trim());
        }
        return out;
    }

    /** `name(desc)`, `name`, `Class#name(desc)` or `Class#name` to an id (a selector that fits no method keeps its spelling, and fails). */
    static String resolve(String sel, String primary, java.util.Set<String> ids) {
        String cls = primary, rest = sel;
        int h = sel.indexOf('#');
        if (h >= 0) {
            String c = sel.substring(0, h);
            cls = c.contains(".") ? c : primary.substring(0, primary.lastIndexOf('.') + 1) + c;
            rest = sel.substring(h + 1);
        }
        if (rest.contains("(")) {
            return cls + "#" + rest;
        }
        String found = null;
        for (String id : ids) {
            if (id.startsWith(cls + "#" + rest + "(")) {
                found = found == null ? id : found + " and " + id;
            }
        }
        return found == null ? cls + "#" + rest + "(?)" : found;
    }

    /** null when the prototype's result is what the header says; docs/fixture-format.md 3.2 for the reasons. */
    static String judge(String id, OwnCheck.Result r, Expect want) {
        if (want.verdict() == null) {
            return id + ": the header gives it no verdict";
        }
        boolean wantAccept = want.verdict().equals("ACCEPT");
        if (wantAccept != r.accepted) {
            return id + ": the text's reading says " + (r.accepted ? "ACCEPT" : "REJECT " + r.reasons) + ", the fixture says " + want.verdict()
                    + (want.reasons().isEmpty() ? "" : " " + want.reasons());
        }
        if (wantAccept) {
            return null;
        }
        TreeSet<String> gotCodes = new TreeSet<>();
        Map<String, TreeSet<String>> gotDetails = new LinkedHashMap<>();
        for (String x : r.reasons) {
            int c = x.indexOf(':');
            String code = c < 0 ? x : x.substring(0, c);
            gotCodes.add(code);
            gotDetails.computeIfAbsent(code, k -> new TreeSet<>()).add(c < 0 ? "" : x.substring(c + 1));
        }
        TreeSet<String> wantCodes = new TreeSet<>();
        Map<String, TreeSet<String>> wantDetails = new LinkedHashMap<>();
        for (String x : want.reasons()) {
            int c = x.indexOf(':');
            String code = c < 0 ? x : x.substring(0, c);
            wantCodes.add(code);
            if (c >= 0) {
                wantDetails.computeIfAbsent(code, k -> new TreeSet<>()).add(x.substring(c + 1));
            }
        }
        if (!gotCodes.equals(wantCodes)) {
            return id + ": the text's reading gives the codes " + gotCodes + " (" + r.reasons + "), the fixture " + wantCodes;
        }
        for (Map.Entry<String, TreeSet<String>> e : wantDetails.entrySet()) {
            if (!gotDetails.get(e.getKey()).equals(e.getValue())) {
                return id + ": " + e.getKey() + " has the details " + gotDetails.get(e.getKey()) + ", the fixture lists " + e.getValue();
            }
        }
        return null;
    }

    static List<String> names(TreeSet<Integer> ks, List<String> pnames) {
        List<String> out = new ArrayList<>();
        for (int k : ks) {
            out.add(pnames.get(k));
        }
        return out;
    }

    // ------------------------------------------------------------------ the JVM against the value model

    static Method find(ClassLoader cl, String id) throws Exception {
        String cls = id.substring(0, id.indexOf('#'));
        String name = id.substring(id.indexOf('#') + 1, id.indexOf('('));
        String desc = id.substring(id.indexOf('('));
        for (Method mt : cl.loadClass(cls).getDeclaredMethods()) {
            if (mt.getName().equals(name) && org.objectweb.asm.Type.getMethodDescriptor(mt).equals(desc)) {
                mt.setAccessible(true);
                return mt;
            }
        }
        return null;
    }

    /** whether the method's text holds a call (the kit's model does not run one) */
    static boolean hasCall(Object node) {
        if (node instanceof Map<?, ?> mm) {
            if ("call".equals(mm.get("k"))) {
                return true;
            }
            for (Object v : mm.values()) {
                if (hasCall(v)) {
                    return true;
                }
            }
        } else if (node instanceof List<?> ll) {
            for (Object v : ll) {
                if (hasCall(v)) {
                    return true;
                }
            }
        }
        return false;
    }

    static boolean modelable(Method jm) {
        for (Class<?> c : jm.getParameterTypes()) {
            if (!(c == int.class || c == int[].class || c == int[][].class || c == int[][][].class)) {
                return false;
            }
        }
        return true;
    }

    static int[] ints(Random r, int n) {
        int[] x = new int[n];
        for (int k = 0; k < n; k++) {
            x[k] = r.nextInt(7) - 2;
        }
        return x;
    }

    static int alen(Random r) {
        int c = r.nextInt(12);
        return c == 0 ? 0 : c == 1 ? 1 : 2 + r.nextInt(4);
    }

    static int[][] rows(Random r, int n) {
        int[][] mm = new int[n][];
        for (int k = 0; k < n; k++) {
            mm[k] = ints(r, r.nextInt(8) == 0 ? 0 : 1 + r.nextInt(4));
        }
        return mm;
    }

    static int[][][] rows3(Random r, int n) {
        int[][][] z = new int[n][][];
        for (int k = 0; k < n; k++) {
            z[k] = rows(r, r.nextInt(8) == 0 ? 0 : 1 + r.nextInt(3));
        }
        return z;
    }

    /** distinct non-null arrays with distinct non-null rows: nonnull, unshared and disjoint hold; ints from -1 to 4 */
    static Object[] inputs(Method jm, Random r) {
        Class<?>[] ts = jm.getParameterTypes();
        Object[] in = new Object[ts.length];
        for (int k = 0; k < ts.length; k++) {
            if (ts[k] == int.class) {
                in[k] = r.nextInt(6) - 1;
            } else if (ts[k] == int[].class) {
                in[k] = ints(r, alen(r));
            } else if (ts[k] == int[][].class) {
                in[k] = rows(r, alen(r));
            } else {
                in[k] = rows3(r, alen(r));
            }
        }
        return in;
    }

    static Object deepCopy(Object o) {
        if (o instanceof int[] x) {
            return x.clone();
        }
        if (o instanceof Object[] x) {
            Object[] y = (Object[]) java.lang.reflect.Array.newInstance(x.getClass().getComponentType(), x.length);
            for (int k = 0; k < x.length; k++) {
                y[k] = deepCopy(x[k]);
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

    /** null when the JVM and the model agree (PLAN 9.2 checks 2, 3(1) and 3(4), and the bindings), else why not */
    static String compare(Method jm, Map<String, Object> mm, OwnCheck.Result res, Object[] in) throws Exception {
        Object[] jin = new Object[in.length];
        Object[] min = new Object[in.length];
        String[] before = new String[in.length];
        for (int k = 0; k < in.length; k++) {
            jin[k] = deepCopy(in[k]);
            min[k] = deepCopy(in[k]);
            before[k] = show(in[k]);
        }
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
        OwnModel model = new OwnModel(mm, res);
        OwnModel.Out out = model.run(min);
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
            if (!model.bindingMismatches.isEmpty()) {
                return "bindings differ: " + model.bindingMismatches.get(0);
            }
        }
        if (jKind.equals("throw")) {
            return jCls.equals(out.cls) ? null : "JVM throws " + jCls + ", model " + out.cls;
        }
        String jr = jRes == null ? "void" : show(jRes);
        if (!jr.equals(out.value)) {
            return "result: JVM " + jr + ", model " + out.value;
        }
        int pi = 0;
        for (int k = 0; k < in.length; k++) {
            if (in[k] instanceof Integer) {
                continue;
            }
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
            for (Object o : jin) {
                if (!(o instanceof Integer)) {
                    roots.add(o);
                }
            }
            roots.add(jRes);
            if (!forest(roots)) {
                return "the arguments and the result are not a forest after the call";
            }
        }
        return null;
    }
}
