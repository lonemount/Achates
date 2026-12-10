package achates.lift;

import static achates.lift.Json.o;

import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.TreeMap;
import org.objectweb.asm.ClassReader;
import org.objectweb.asm.Opcodes;
import org.objectweb.asm.tree.ClassNode;
import org.objectweb.asm.tree.MethodNode;

/**
 * SCRATCH, M3-T1a (second reading): the driver that compares Lift2 (written from the text of docs/ir-spec.md) with BlockLifter.
 * {@code pipeline} is Proto.pipeline with Lift2 in place of BlockLifter (the closure of 7.1 and the structurer are shared).
 *
 * <pre>
 *   Lift2Run gen  &lt;seed0&gt; &lt;programs&gt; &lt;methods&gt; [limit]   GenArr programs (COMPILER=javac|ecj), both pipelines, byte-for-byte, Validator, Harness
 *   Lift2Run gen2 &lt;seed0&gt; &lt;programs&gt; &lt;methods&gt;           Gen (the M2 generator: int and long, calls, switches), both pipelines
 *   Lift2Run spec &lt;spec&gt; [kotlin-lib-dir]                 the m3 examples of section 11: byte for byte against the printed documents
 *   Lift2Run asm                                         the hand-assembled cases of AsmArr
 *   Lift2Run file &lt;java file&gt; [class]                    one source, both pipelines, the documents compared (print the diff)
 * </pre>
 * Env: COMPILER, HARNESS (all | diff | none; default all).
 */
final class Lift2Run {
    // ------------------------------------------------------------------ the pipeline (Proto.pipeline, with Lift2)

    static List<Proto.Method1> read(Path classes, List<String> classNames) throws Exception {
        List<Proto.Method1> ms = new ArrayList<>();
        for (String cname : classNames) {
            byte[] bytes = Files.readAllBytes(classes.resolve(cname.replace('.', '/') + ".class"));
            ClassNode cn = new ClassNode();
            new ClassReader(bytes).accept(cn, ClassReader.EXPAND_FRAMES);
            for (MethodNode mn : cn.methods) {
                if ((mn.access & Opcodes.ACC_STATIC) == 0 || mn.name.equals("<clinit>") || (mn.access & Opcodes.ACC_SYNTHETIC) != 0 || mn.instructions.size() == 0) {
                    continue;
                }
                String id = cname + "#" + mn.name + mn.desc;
                ms.add(new Proto.Method1(id, cn, mn, Code.read(id, bytes, mn), bytes));
            }
        }
        return ms;
    }

    static boolean altRows;

    static Proto.Run pipeline(List<Proto.Method1> ms, String compiler) throws Exception {
        Map<String, ClassNode> cp = new HashMap<>();
        for (Proto.Method1 m : ms) {
            cp.put(m.cn().name, m.cn());
        }
        Map<String, List<BlockLifter.Reason>> own = new TreeMap<>(MethodIds::compareUtf8);
        Map<String, List<BlockLifter.Call>> calls = new HashMap<>();
        Map<String, BlockLifter.Result> lifted = new HashMap<>();
        Map<String, Structurer> structured = new HashMap<>();
        for (Proto.Method1 m : ms) {
            List<BlockLifter.Call> cs = new ArrayList<>();
            List<BlockLifter.Reason> rs = Lift2.ownReasons(m.cn(), m.mn(), m.code(), cs, cp);
            calls.put(m.id(), cs);
            if (altRows && !rs.isEmpty()) {
                // the other reading of step 3 (see lift2-findings.md): the type rows are asked of a method that steps 1 and 2 refused too
                try {
                    var fr = RefAnalysis.analyze(m.id(), m.cn(), m.mn());
                    var extra = Lift2.typeReasons(m.cn(), m.mn(), m.code(), fr);
                    var all = Lift2.newSet();
                    all.addAll(rs);
                    all.addAll(extra);
                    rs = new ArrayList<>(all);
                } catch (LiftFailure | RuntimeException e) {
                    // the analysis cannot read the method (a float instruction, say): no type rows
                }
            }
            if (rs.isEmpty()) {
                var frames = RefAnalysis.analyze(m.id(), m.cn(), m.mn());
                RefAnalysis.crossCheck(m.id(), m.mn(), frames);
                rs = Lift2.typeReasons(m.cn(), m.mn(), m.code(), frames);
                if (rs.isEmpty()) {
                    try {
                        BlockLifter.Result lr = Lift2.lift(m.id(), m.cn(), m.mn(), m.code(), frames);
                        structured.put(m.id(), new Structurer(lr));
                        lifted.put(m.id(), lr);
                    } catch (Structurer.Irreducible ir) {
                        int idx = m.code().indexAtOffset(ir.at);
                        int line = idx < 0 ? 0 : m.code().line[idx];
                        rs = List.of(new BlockLifter.Reason("IRREDUCIBLE_CFG", null, ir.at, line == 0 ? null : line));
                    }
                }
            }
            own.put(m.id(), rs);
        }
        Set<String> good = new HashSet<>(lifted.keySet());
        boolean changed = true;
        while (changed) {
            changed = false;
            for (String id : new ArrayList<>(good)) {
                for (BlockLifter.Call c : calls.get(id)) {
                    if (!good.contains(c.target()) || !c.modelable()) {
                        good.remove(id);
                        changed = true;
                        break;
                    }
                }
            }
        }
        Proto.Run run = new Proto.Run();
        run.lifted = good;
        List<Object> methods = new ArrayList<>();
        for (String id : new ArrayList<>(own.keySet())) {
            if (good.contains(id)) {
                methods.add(Proto.record(id, compiler, lifted.get(id), structured.get(id)));
            } else {
                var rs = Lift2.newSet();
                rs.addAll(own.get(id));
                for (BlockLifter.Call c : calls.get(id)) {
                    if (c.idFits() && (!good.contains(c.target()) || !c.modelable())) {
                        rs.add(new BlockLifter.Reason("UNKNOWN_EXTERNAL", c.target(), c.at(), c.line() == 0 ? null : c.line()));
                    }
                }
                List<Object> rl = new ArrayList<>();
                for (BlockLifter.Reason r : rs) {
                    rl.add(o("code", r.code(), "detail", r.detail(), "at", r.at() == null ? null : (long) r.at(), "line", r.line() == null ? null : (long) r.line()));
                }
                methods.add(o("id", id, "compiler", compiler, "refused", rl));
            }
        }
        run.doc = o("schema", "achates-ir/0.1", "methods", methods);
        return run;
    }

    static Proto.Run mine(Path dir, List<String> classes, String compiler) throws Exception {
        return pipeline(read(dir, classes), compiler);
    }

    // ------------------------------------------------------------------ comparing two documents

    static final class Stats {
        int authorFails, programs, methodsCompared, docsCompared, docsDiffer, methodsDiffer, compileSkips, failures, invalid, refusedBoth, liftedBoth;
        Map<String, Integer> classes = new TreeMap<>();
        Map<String, Integer> reasons = new TreeMap<>();
        Map<String, Integer> features = new TreeMap<>();
        Map<String, String> firstExample = new TreeMap<>();
        Harness.Result harness = new Harness.Result();
        int harnessPrograms;
    }

    static String single(Object m) {
        return Json.write(o("schema", "achates-ir/0.1", "methods", new ArrayList<>(List.of(m))));
    }

    static String diffSignature(String a, String b) {
        List<String> x = a.lines().toList();
        List<String> y = b.lines().toList();
        int i = 0;
        while (i < x.size() && i < y.size() && x.get(i).equals(y.get(i))) {
            i++;
        }
        String l1 = i < x.size() ? x.get(i).strip() : "<end>";
        String l2 = i < y.size() ? y.get(i).strip() : "<end>";
        return "author: " + l1 + "   mine: " + l2;
    }

    static String context(String a, String b) {
        List<String> x = a.lines().toList();
        List<String> y = b.lines().toList();
        int i = 0;
        while (i < x.size() && i < y.size() && x.get(i).equals(y.get(i))) {
            i++;
        }
        StringBuilder sb = new StringBuilder();
        int from = Math.max(0, i - 2);
        sb.append("      first difference at line ").append(i + 1).append(" (author ").append(x.size()).append(" lines, mine ").append(y.size()).append(")\n");
        for (int k = from; k < Math.min(x.size(), i + 3); k++) {
            sb.append(k == i ? "    - " : "      ").append(x.get(k)).append('\n');
        }
        for (int k = from; k < Math.min(y.size(), i + 3); k++) {
            sb.append(k == i ? "    + " : "      ").append(y.get(k)).append('\n');
        }
        return sb.toString();
    }

    /** Compares the documents of the two pipelines method by method; prints each difference (at most {@code show} of them per call). */
    static final String[] MARKERS = {"\"k\":\"check.nonnull\"", "\"k\":\"nullcmp\"", "\"k\": \"switch\"", "\"k\": \"loop\"", "\"k\": \"block\"", "\"k\": \"if\"", "\"k\":\"call\"",
        "\"k\":\"store\"", "\"k\":\"alen\"", "\"k\":\"multianewarray\"", "\"name\":\"s", "\"name\":\"t", "\"k\":\"conv\",\"op\":\"ofB", "outlines", "\"type\":\"[[", "\"value\":\"null\""};

    static void features(Map<String, Object> ours, Stats st) {
        String text = Json.write(ours);
        for (String m : MARKERS) {
            int c = 0;
            for (int i = text.indexOf(m); i >= 0; i = text.indexOf(m, i + m.length())) {
                c++;
            }
            st.features.merge(m, c, Integer::sum);
        }
        for (Object mm : Json.l(ours.get("methods"))) {
            if (Json.m(mm).containsKey("refused")) {
                for (Object r : Json.l(Json.m(mm).get("refused"))) {
                    st.reasons.merge(Json.m(r).get("code") + ":" + Json.m(r).get("detail"), 1, Integer::sum);
                }
            }
        }
    }

    static boolean compareDocs(String label, Map<String, Object> theirs, Map<String, Object> ours, Stats st, int show) {
        st.docsCompared++;
        features(ours, st);
        String a = Json.write(theirs);
        String b = Json.write(ours);
        if (a.equals(b)) {
            for (Object m : Json.l(theirs.get("methods"))) {
                st.methodsCompared++;
                if (Json.m(m).containsKey("refused")) {
                    st.refusedBoth++;
                } else {
                    st.liftedBoth++;
                }
            }
            return true;
        }
        st.docsDiffer++;
        Map<String, Object> bm = new TreeMap<>();
        for (Object m : Json.l(ours.get("methods"))) {
            bm.put((String) Json.m(m).get("id"), m);
        }
        int shown = 0;
        for (Object m : Json.l(theirs.get("methods"))) {
            st.methodsCompared++;
            String id = (String) Json.m(m).get("id");
            Object mine = bm.get(id);
            String x = single(m);
            String y = mine == null ? "<missing>\n" : single(mine);
            if (x.equals(y)) {
                if (Json.m(m).containsKey("refused")) {
                    st.refusedBoth++;
                } else {
                    st.liftedBoth++;
                }
                continue;
            }
            st.methodsDiffer++;
            String sig = diffSignature(x, y);
            st.classes.merge(sig, 1, Integer::sum);
            st.firstExample.putIfAbsent(sig, label + " " + id);
            if (shown++ < show) {
                System.out.println("DIFF " + label + " " + id);
                System.out.print(context(x, y));
            }
        }
        if (bm.size() != Json.l(theirs.get("methods")).size()) {
            System.out.println("DIFF " + label + ": the documents have different method sets");
        }
        return false;
    }

    static void summary(Stats st) {
        System.out.println("programs " + st.programs + " compile-skips " + st.compileSkips + " failures " + st.failures + " | documents compared " + st.docsCompared
            + " differing " + st.docsDiffer + " | methods compared " + st.methodsCompared + " (lifted both " + st.liftedBoth + ", refused both " + st.refusedBoth
            + ") differing " + st.methodsDiffer + " | my documents invalid " + st.invalid + " | author's pipeline failed " + st.authorFails);
        if (st.harnessPrograms > 0) {
            System.out.println("harness (my documents, " + st.harnessPrograms + " programs): " + st.harness.summary());
            st.harness.problems.forEach(System.out::println);
        }
        st.classes.forEach((k, v) -> System.out.println("  " + v + "x  " + k + "   e.g. " + st.firstExample.get(k)));
        if (System.getenv("COVERAGE") != null) {
            System.out.println("refusal reasons in my documents:");
            st.reasons.forEach((k, v) -> System.out.println("  " + v + " " + k));
            System.out.println("features in my documents (substring counts):");
            st.features.forEach((k, v) -> System.out.println("  " + v + " " + k));
        }
    }

    // ------------------------------------------------------------------ runs

    static void run(String label, Path dir, List<String> classes, String compiler, long seed, int limit, Stats st, boolean verbose) throws Exception {
        Proto.Run theirs = null;
        try {
            theirs = Proto.pipeline(dir, classes, compiler, null);
        } catch (Throwable t) {
            st.authorFails++;
            System.out.println("AUTHOR FAILS " + label + ": " + t);
        }
        Proto.Run ours = mine(dir, classes, compiler);
        boolean same = theirs != null && compareDocs(label, theirs.doc, ours.doc, st, verbose ? 100 : 3);
        if (theirs == null && System.getenv("PRINT") != null) {
            System.out.print(Json.write(ours.doc));
        }
        if (System.getenv("PRINTMINE") != null && label.contains(System.getenv("PRINTMINE"))) {
            System.out.print(Json.write(ours.doc));
        }
        List<String> errs = Proto.check(ours.doc, false);
        if (!errs.isEmpty()) {
            st.invalid++;
            if (st.invalid <= 5) {
                System.out.println(label + " MY DOCUMENT INVALID " + errs.stream().limit(4).toList());
            }
        }
        String mode = System.getenv("HARNESS") == null ? "all" : System.getenv("HARNESS");
        if (mode.equals("m2")) {
            // the M2 comparison of Proto (int and long only, bounds on the recursive methods): mine against the JVM
            Proto.Compare c = Proto.compare(dir, classes, ours.doc, ours.lifted, seed, 150);
            st.harnessPrograms++;
            st.harness.runs += c.runs;
            st.harness.skipped += c.skipped;
            st.harness.mismatches += c.mismatches;
            if (c.mismatches > 0 && st.harness.problems.size() < 5) {
                for (String p : c.problems) {
                    st.harness.problems.add(label + " " + p);
                }
            }
            return;
        }
        if (mode.equals("all") || (mode.equals("diff") && !same)) {
            Harness.Result c = Harness.compare(dir, classes, ours.doc, ours.lifted, seed, limit);
            st.harnessPrograms++;
            st.harness.runs += c.runs;
            st.harness.skipped += c.skipped;
            st.harness.skippedDiverge += c.skippedDiverge;
            st.harness.skippedJvm += c.skippedJvm;
            st.harness.mismatches += c.mismatches;
            st.harness.nullRuns += c.nullRuns;
            st.harness.aliasRuns += c.aliasRuns;
            st.harness.returned += c.returned;
            st.harness.threw += c.threw;
            st.harness.arrayResults += c.arrayResults;
            st.harness.voidResults += c.voidResults;
            if (c.mismatches > 0 && st.harness.problems.size() < 5) {
                for (String p : c.problems) {
                    st.harness.problems.add(label + " " + p);
                }
            }
        }
    }

    static Path compile(String compiler, String src) throws Exception {
        return compiler.equals("ecj") ? Ecj.compile("p.A", src) : Proto.compile("p.A", src);
    }

    public static void main(String[] a) throws Exception {
        String compiler = System.getenv("COMPILER") != null ? System.getenv("COMPILER") : "javac";
        Stats st = new Stats();
        switch (a[0]) {
            case "gen", "gen2" -> {
                long seed0 = Long.parseLong(a[1]);
                int programs = Integer.parseInt(a[2]);
                int methods = Integer.parseInt(a[3]);
                int limit = a.length > 4 ? Integer.parseInt(a[4]) : 120;
                boolean verbose = System.getenv("VERBOSE") != null;
                for (int k = 0; k < programs; k++) {
                    long seed = seed0 + k;
                    String src = a[0].equals("gen") ? new GenArr(seed).program(methods) : Gen.fixReturns(new Gen(seed).program(methods));
                    Path dir;
                    try {
                        dir = compile(compiler, src);
                    } catch (java.io.IOException e) {
                        st.compileSkips++;
                        continue;
                    }
                    st.programs++;
                    try {
                        run(a[0] + " seed " + seed, dir, List.of("p.A"), compiler, seed, limit, st, verbose);
                    } catch (Throwable t) {
                        st.failures++;
                        if (st.failures <= 5) {
                            System.out.println("seed " + seed + ": " + t);
                            t.printStackTrace(System.out);
                        }
                    }
                }
                summary(st);
            }
            case "spec" -> {
                List<String> lines = Files.readAllLines(Path.of(a[1]));
                Map<String, String> sources = SpecCheck.blocks(lines, "<!-- source-m3: ", "java");
                Map<String, String> examples = SpecCheck.blocks(lines, "<!-- example-m3: valid/", "json");
                String lib = a.length > 2 ? a[2] : System.getenv("KOTLIN_LIB");
                int bad = 0;
                for (var e : examples.entrySet()) {
                    String name = e.getKey();
                    String src = sources.get(name);
                    Path dir;
                    List<String> classes = new ArrayList<>();
                    String comp;
                    if (name.equals("m3-kotlin")) {
                        if (lib == null) {
                            System.out.println("skipped  " + name + " (no Kotlin lib dir given)");
                            continue;
                        }
                        Path kt = Files.createTempDirectory("m3ktsrc").resolve("A.kt");
                        Files.writeString(kt, src);
                        dir = SpecCheck3.compileKotlin(kt, lib, classes);
                        comp = "kotlinc";
                    } else {
                        dir = Proto.compile("p.A", src);
                        classes.add("p.A");
                        comp = "javac";
                    }
                    Proto.Run run = mine(dir, classes, comp);
                    String got = Json.write(run.doc);
                    boolean same = got.equals(e.getValue());
                    List<String> errs = Proto.check(run.doc, false);
                    Harness.Result c = Harness.compare(dir, classes, run.doc, run.lifted, 11, 300);
                    System.out.println((same ? "same     " : "DIFFERS  ") + name + "  valid=" + errs.isEmpty() + " lifted=" + run.lifted.size() + " " + c.summary());
                    if (!same) {
                        bad++;
                        Files.writeString(Path.of("/tmp/lift2-got-" + name + ".json"), got);
                        Files.writeString(Path.of("/tmp/lift2-want-" + name + ".json"), e.getValue());
                        System.out.print(context(e.getValue(), got));
                    }
                    if (!errs.isEmpty() || c.mismatches > 0) {
                        bad++;
                    }
                }
                System.out.println(bad == 0 ? "ALL OK" : bad + " not ok");
            }
            case "specm2" -> {
                // the M1 and M2 examples of section 11: both pipelines, and mine against the printed document
                List<String> lines = Files.readAllLines(Path.of(a[1]));
                Map<String, String> sources = SpecCheck.blocks(lines, "<!-- source: ", "java");
                Map<String, String> examples = SpecCheck.blocks(lines, "<!-- example: valid/", "json");
                int bad = 0;
                for (var e : examples.entrySet()) {
                    String src = sources.get(e.getKey());
                    if (src == null || src.startsWith(".class")) {
                        System.out.println("skipped  " + e.getKey() + " (assembler listing)");
                        continue;
                    }
                    Path dir = Proto.compile("p.A", src);
                    Proto.Run theirs = Proto.pipeline(dir, List.of("p.A"), "javac", null);
                    Proto.Run ours = mine(dir, List.of("p.A"), "javac");
                    boolean same = compareDocs(e.getKey(), theirs.doc, ours.doc, st, 20);
                    boolean printed = Json.write(ours.doc).equals(e.getValue());
                    boolean printedTheirs = Json.write(theirs.doc).equals(e.getValue());
                    System.out.println((same ? "same-as-author  " : "DIFFERS-FROM-AUTHOR  ") + e.getKey() + "  (mine = printed: " + printed + ", author's = printed: " + printedTheirs + ")");
                    if (!same) {
                        bad++;
                    }
                }
                System.out.println(bad == 0 ? "ALL OK" : bad + " differ");
                summary(st);
            }
            case "frames" -> {
                // frames <class dir> <method name>: the analysis' kinds of the stack and of the locals before each instruction
                Path dir = Path.of(a[1]);
                for (Proto.Method1 m : read(dir, List.of("p.A"))) {
                    if (!m.mn().name.equals(a[2])) {
                        continue;
                    }
                    var frames = RefAnalysis.analyze(m.id(), m.cn(), m.mn());
                    boolean[] lead = Lift2.leaders(m.code());
                    for (int i = 0; i < m.code().size(); i++) {
                        var f = frames[m.code().listIndex[i]];
                        StringBuilder sb = new StringBuilder();
                        if (f == null) {
                            sb.append("(dead)");
                        } else {
                            sb.append("stack[");
                            for (int k = 0; k < f.getStackSize(); k++) {
                                sb.append(k > 0 ? " " : "").append(RefAnalysis.kind(f.getStack(k)));
                            }
                            sb.append("] locals[");
                            for (int k = 0; k < f.getLocals(); k++) {
                                sb.append(k > 0 ? " " : "").append(RefAnalysis.kind(f.getLocal(k)));
                            }
                            sb.append("]");
                        }
                        System.out.println((lead[i] ? "*" : " ") + String.format("%4d %-14s ", m.code().offset[i], Lift2.mnemonic(m.code().insns[i].getOpcode())) + sb);
                    }
                }
            }
            case "kt" -> {
                // kt <file.kt> <kotlin lib dir>: kotlinc, both pipelines (EXTRA_CP must have kotlin-stdlib for the harness)
                Path kt = Path.of(a[1]);
                List<String> classes = new ArrayList<>();
                Path dir = SpecCheck3.compileKotlin(kt, a[2], classes);
                st.programs++;
                run("kotlin " + kt.getFileName(), dir, classes, "kotlinc", 7, 60, st, true);
                summary(st);
            }
            case "deepcases" -> {
                // the nesting cases of DeepCases (outlines) and the negation chains of DeepArr, through both pipelines
                List<String[]> srcs = new ArrayList<>();
                for (int n : new int[] {5, 31, 32, 33, 34, 40, 70, 100}) {
                    srcs.add(new String[] {"else-if " + n, DeepCases.elseIf(n)});
                }
                for (int n : new int[] {5, 20, 33, 40, 70}) {
                    srcs.add(new String[] {"nested ifs " + n, DeepCases.nestedIfs(n)});
                }
                for (int n : new int[] {5, 16, 17, 20, 40}) {
                    srcs.add(new String[] {"nested loops " + n, DeepCases.nestedLoops(n)});
                }
                for (int n : new int[] {4, 10, 20}) {
                    srcs.add(new String[] {"nested switches " + n, DeepCases.nestedSwitches(n)});
                }
                for (int n = 55; n <= 70; n++) {
                    srcs.add(new String[] {"negations " + n, DeepArr.program(n)});
                }
                for (String[] sc : srcs) {
                    Path dir = Proto.compile("p.A", sc[1]);
                    st.programs++;
                    run(sc[0], dir, List.of("p.A"), "javac", 3, 100, st, false);
                }
                summary(st);
            }
            case "verify" -> {
                // verify <java file>: compile with $COMPILER and ask HotSpot to verify the class
                Path dir = compile(compiler, Files.readString(Path.of(a[1])));
                try (java.net.URLClassLoader cl = new java.net.URLClassLoader(new java.net.URL[] {dir.toUri().toURL()}, null)) {
                    Class.forName("p.A", true, cl);
                    System.out.println("verifies");
                } catch (Throwable t) {
                    System.out.println("does not verify: " + t.toString().lines().limit(3).toList());
                }
            }
            case "altrows" -> {
                // altrows <seed0> <classes>: how many methods get other reasons when the type rows are asked of every method
                long seed0 = Long.parseLong(a[1]);
                int n = Integer.parseInt(a[2]);
                int changed = 0, methods = 0, extraReasons = 0;
                for (int k = 0; k < n; k++) {
                    Lift2Fuzz.G g = new Lift2Fuzz.G(seed0 + k);
                    g.helpers();
                    for (int m = 0; m < 3; m++) {
                        g.method("m" + m, true);
                    }
                    Path dir = g.asm.done();
                    altRows = false;
                    var base = mine(dir, List.of("p.A"), "assembler").doc;
                    altRows = true;
                    var alt = mine(dir, List.of("p.A"), "assembler").doc;
                    altRows = false;
                    Map<String, Object> bm = new TreeMap<>();
                    for (Object mm : Json.l(base.get("methods"))) {
                        bm.put((String) Json.m(mm).get("id"), mm);
                    }
                    for (Object mm : Json.l(alt.get("methods"))) {
                        methods++;
                        String id = (String) Json.m(mm).get("id");
                        if (!single(mm).equals(single(bm.get(id)))) {
                            changed++;
                            if (changed <= 3) {
                                System.out.println("seed " + (seed0 + k) + " " + id + "\n" + context(single(bm.get(id)), single(mm)));
                            }
                        }
                    }
                }
                System.out.println("methods " + methods + ", with other reasons under the other reading: " + changed);
            }
            case "asm" -> {
                for (boolean two : new boolean[] {true, false}) {
                    Path dir = AsmArr.nullAcrossBranch(two);
                    run("asm nullAcrossBranch(" + two + ")", dir, List.of("p.A"), "assembler", 1, 50, st, true);
                    System.out.println("   mine: lifted " + mine(dir, List.of("p.A"), "assembler").lifted.size());
                    if (System.getenv("PRINT") != null) {
                        System.out.print(Json.write(mine(dir, List.of("p.A"), "assembler").doc));
                    }
                }
                summary(st);
            }
            case "file" -> {
                String src = Files.readString(Path.of(a[1]));
                String cls = a.length > 2 ? a[2] : "p.A";
                Path dir = compile(compiler, src);
                List<String> cl = java.util.Arrays.asList(cls.split(","));
                Proto.Run theirs = null;
                try {
                    theirs = Proto.pipeline(dir, cl, compiler, null);
                } catch (Throwable t) {
                    System.out.println("AUTHOR FAILS: " + t);
                }
                Proto.Run ours = mine(dir, cl, compiler);
                boolean same = theirs != null && compareDocs(cls, theirs.doc, ours.doc, st, 100);
                if (System.getenv("PRINT") != null) {
                    System.out.print(Json.write(ours.doc));
                }
                System.out.println(same ? "SAME" : "DIFFERENT");
                summary(st);
            }
            default -> throw new IllegalArgumentException(a[0]);
        }
    }
}
