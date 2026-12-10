import achates.emit.Emitted;
import achates.emit.LeanEmitter;
import achates.ir.Ir;
import achates.ir.IrReader;
import achates.value.Outcome;
import achates.value.Value;
import achates.value.ValueCodec;
import java.io.File;
import java.lang.reflect.Method;
import java.net.URLClassLoader;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Random;
import java.util.concurrent.TimeUnit;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/**
 * The reviewer's driver for M2-T3b (the emitter's control flow). It reaches the trusted code only through
 * {@code LeanEmitter.emit} (and {@code IrReader.read}, which the emitter needs); everything else is the reviewer's own:
 * Relift2 (the M2-T1a review's lifter and structurer, written from the spec), Spec2 (its validator and the interpreter
 * of section 4), Gen (the M2-T1d review's random verified programs), javac and the JVM.
 *
 * <pre>
 *   java Emit java <mode> <tmp> <X.java>...        each file compiled (javac -g), lifted and structured by Relift2, validated by
 *                                                  Spec2; all of them in one document, emitted, built by lake, every lifted
 *                                                  method run on edge and random inputs (the header's bounds apply) against
 *                                                  Spec2's interpreter and the JVM
 *   java Emit ir <mode> <tmp> <doc.json>...        hand-written documents (validated by Spec2), one package each, against the
 *                                                  interpreter only
 *   java Emit irpack <mode> <tmp> <doc.json>...    the same documents merged into one document (their methods together; the
 *                                                  class names must differ), one package for each mode: what the gate runs
 *   java Emit random <mode> <tmp> <count> <seed> [perPackage]   Gen programs, lifted by Relift2, packed, against both
 *   java Emit plants both <tmp> <X.java> (<mode> <regex> <repl>)...   several plants on one source in one JVM (the gate)
 *   java Emit multi <tmp> -- <cmd> <mode> <args>... [-- ...]   several commands in one JVM, without their <tmp> (the gate)
 *   java Emit text <mode> <tmp> <X.java|doc.json>  print Funs.lean
 * </pre>
 * {@code <mode>} is {@code fixpoint}, {@code fuel} or {@code both}. Exit 0 when every check passed. {@code -Dinputs=N} caps the
 * inputs run for each method (the gate runs fewer; without it, and in the deep tier, each source keeps its own count).
 */
public final class Emit {
    static int oks, fails, rows, skipped, kernel;
    /** A cap on the inputs of each method ({@code -Dinputs=N}); 0 is no cap. */
    static final int INPUTS = Integer.getInteger("inputs", 0);
    static String plantRegex, plantRepl;

    static void fail(String m) { System.out.println("FAIL " + m); fails++; }
    static void ok(String m) { System.out.println("ok   " + m); oks++; }

    /**
     * D7 on the text (docs/naming.md "The package"): an executable module holds no theorem and none of the words; the proof
     * product Tv.lean (M12-T5a: "the covered methods' translation-validation theorems") holds, after its records, one
     * theorem per `tv-covered: yes` record, of the form docs/notes/m12-t1.md section 7 gives (`<name>.tv : Sem.tv Ir.doc
     * "<id>" <name> [writes] [words] := by achates_tv`, the id the record's, the name repeated), and nothing else that
     * generated code must not hold.
     */
    static final Pattern TV_THEOREM = Pattern.compile(
            "^theorem (\\S+)\\.tv : _root_\\.Sem\\.tv _root_\\.Ir\\.doc (\"(?:[^\"\\\\]|\\\\.)*\") _root_\\.(\\S+) \\[[^\\]]*\\] \\[[^\\]]*\\] := by$");

    static void d7(String label, String file, String text) {
        if (Pattern.compile("(?m)^(partial def|axiom|unsafe|@\\[implemented_by)|\\bsorry\\b").matcher(text).find()) {
            fail(label + ": " + file + " holds a word that generated code must not hold (D7)");
        }
        String[] lines = text.split("\n", -1);
        if (!file.equals("Tv.lean")) {
            for (String line : lines) if (line.startsWith("theorem")) { fail(label + ": " + file + " holds a theorem (D7: an executable module holds none)"); return; }
            return;
        }
        int records = 0, theorems = 0;
        String recordId = null;
        for (int i = 0; i < lines.length; i++) {
            String line = lines[i];
            if (line.startsWith("-- tv-method: ")) { recordId = line.substring("-- tv-method: ".length()); continue; }
            if (line.equals("-- tv-covered: yes")) { records++; continue; }
            if (!line.startsWith("theorem")) continue;
            theorems++;
            Matcher m = TV_THEOREM.matcher(line);
            if (!m.matches() || !m.group(1).equals(m.group(3)) || !m.group(2).equals(recordId)
                    || i + 1 >= lines.length || !lines[i + 1].equals("  achates_tv")) {
                fail(label + ": Tv.lean theorem not of section 7's form, or not the preceding record's method: " + line);
                return;
            }
            recordId = null;   // one theorem per record
        }
        if (records != theorems) fail(label + ": Tv.lean has " + records + " covered records and " + theorems + " theorems");
    }

    public static void main(String[] a) throws Exception {
        if (a[0].equals("multi")) {
            // multi <tmp> -- <cmd> <mode> <args>... [-- <cmd> <mode> <args>...]...: several commands in one JVM (the gate), each in
            // its own directory under <tmp>; one summary line for all of them
            Path tmp = Path.of(a[1]).toAbsolutePath();
            List<String> cur = new ArrayList<>();
            int k = 0;
            for (int i = 2; i <= a.length; i++) {
                if (i < a.length && !a[i].equals("--")) { cur.add(a[i]); continue; }
                if (cur.isEmpty()) continue;
                List<String> args = new ArrayList<>(cur);
                args.add(2, tmp.resolve("m" + k++ + "-" + cur.get(0)).toString());
                run(args.toArray(new String[0]));
                cur.clear();
            }
        } else if (run(a)) return;
        System.out.println(oks + " ok, " + fails + " failed (" + rows + " rows run, " + skipped + " rows the interpreter could not finish"
                + (kernel > 0 ? ", " + kernel + " fixpoint package(s) the kernel gave up on, judged with fuel" : "") + ")");
        System.exit(fails == 0 ? 0 : 1);
    }

    /** One command; true when it printed what it had to and wants no summary. */
    static boolean run(String[] a) throws Exception {
        String cmd = a[0];
        List<LeanEmitter.Recursion> modes = switch (a[1]) {
            case "fixpoint" -> List.of(LeanEmitter.Recursion.FIXPOINT);
            case "fuel" -> List.of(LeanEmitter.Recursion.FUEL);
            case "both" -> List.of(LeanEmitter.Recursion.FIXPOINT, LeanEmitter.Recursion.FUEL);
            default -> throw new IllegalArgumentException("mode: fixpoint | fuel | both");
        };
        Path tmp = Path.of(a[2]).toAbsolutePath();
        Files.createDirectories(tmp);
        switch (cmd) {
            case "java" -> {
                List<Path> files = new ArrayList<>();
                for (int i = 3; i < a.length; i++) files.add(Path.of(a[i]));
                Package p = fromJava(files, tmp);
                for (LeanEmitter.Recursion mode : modes) judge(p, mode, tmp.resolve("java-" + mode.name().toLowerCase()));
            }
            case "ir" -> {
                for (int i = 3; i < a.length; i++) {
                    Path f = Path.of(a[i]);
                    Package p = fromIr(f);
                    for (LeanEmitter.Recursion mode : modes) judge(p, mode, tmp.resolve(f.getFileName().toString().replace(".json", "") + "-" + mode.name().toLowerCase()));
                }
            }
            case "irpack" -> {
                List<Path> files = new ArrayList<>();
                for (int i = 3; i < a.length; i++) files.add(Path.of(a[i]));
                Package p = fromIr(files);
                for (LeanEmitter.Recursion mode : modes) judge(p, mode, tmp.resolve("irpack-" + mode.name().toLowerCase()));
            }
            case "random" -> {
                int count = Integer.parseInt(a[3]);
                long seed = Long.parseLong(a[4]);
                int per = a.length > 5 ? Integer.parseInt(a[5]) : 12;
                for (int from = 0; from < count; from += per) {
                    Package p = fromGen(Math.min(per, count - from), seed, from, tmp);
                    if (p == null) continue;
                    for (LeanEmitter.Recursion mode : modes) judge(p, mode, tmp.resolve("rnd" + from + "-" + mode.name().toLowerCase()));
                }
                System.out.println("random: " + count + " programs (seed " + seed + ")");
            }
            case "randjava" -> {
                int count = Integer.parseInt(a[3]);
                long seed = Long.parseLong(a[4]);
                int per = a.length > 5 ? Integer.parseInt(a[5]) : 8;
                for (int from = 0; from < count; from += per) {
                    Package p = fromRandJava(Math.min(per, count - from), seed, from, tmp);
                    for (LeanEmitter.Recursion mode : modes) judge(p, mode, tmp.resolve("rj" + from + "-" + mode.name().toLowerCase()));
                }
                System.out.println("randjava: " + count + " programs (seed " + seed + ")");
            }
            case "plant" -> {
                // plant <mode> <tmp> <X.java|doc.json> <regex> <replacement>: the changed Funs.lean must build and some row must differ
                Path f = Path.of(a[3]);
                Package p = f.toString().endsWith(".json") ? fromIr(f) : fromJava(List.of(f), tmp);
                plantRegex = a[4];
                plantRepl = a[5];
                for (LeanEmitter.Recursion mode : modes) judge(p, mode, tmp.resolve("plant-" + mode.name().toLowerCase()));
            }
            case "plants" -> {
                // plants both <tmp> <X.java|doc.json> (<mode> <regex> <replacement>)...: the plants of `plant`, one after the other,
                // on one reading of the source (the gate: one JVM, one compile)
                Path f = Path.of(a[3]);
                Package p = f.toString().endsWith(".json") ? fromIr(f) : fromJava(List.of(f), tmp);
                for (int i = 4; i + 2 < a.length; i += 3) {
                    LeanEmitter.Recursion mode = a[i].equals("fuel") ? LeanEmitter.Recursion.FUEL : LeanEmitter.Recursion.FIXPOINT;
                    plantRegex = a[i + 1];
                    plantRepl = a[i + 2];
                    int k = (i - 4) / 3;
                    System.out.println("plant " + k + " (" + mode.name().toLowerCase() + "): " + plantRegex);
                    judge(p, mode, tmp.resolve("plant-" + k + "-" + mode.name().toLowerCase()));
                }
            }
            case "objects" -> {
                // M4-T4b reviewer step: objects <mode> <tmp> <doc.ir.json> <Check.lean> <jvm values> [<bridge lines>]: a document of M4
                // (objects, constructors, instance calls, throws), emitted by the product, built, and run: the #eval lines of the check
                // module (the methods called directly) must equal the JVM's lines, and each bridge line `<id>\t<input>\t<output>` (the
                // JVM's outcome in the value format) must be what `main <id>` answers. Interpreter-free: Spec2 reads no object.
                for (LeanEmitter.Recursion mode : modes) objects(Path.of(a[3]), Path.of(a[4]), Path.of(a[5]), a.length > 6 ? Path.of(a[6]) : null, mode,
                        tmp.resolve("objects-" + mode.name().toLowerCase()));
            }
            case "text" -> {
                Path f = Path.of(a[3]);
                Package p = f.toString().endsWith(".json") ? fromIr(f) : fromJava(List.of(f), tmp);
                for (LeanEmitter.Recursion mode : modes) {
                    Emitted e = LeanEmitter.emit(p.doc, new LeanEmitter.Options(false, mode));
                    System.out.println("---- " + mode + " ----");
                    System.out.print(e.files().get("Funs.lean"));
                    System.out.print(e.files().get("Bridge.lean"));
                }
                return true;
            }
            default -> throw new IllegalArgumentException("java | ir | irpack | random | randjava | plant | plants | text");
        }
        return false;
    }

    /** One document to emit, with the JVM's view of its methods (where there is one) and each method's input bounds. */
    static final class Package {
        String name;
        String json;
        Map<String, Object> parsed;
        Ir.Document doc;
        Map<String, Method> jvm = new HashMap<>();
        Map<String, Map<String, long[]>> bounds = new HashMap<>();
        int limit = 300;
    }

    // ---- sources of documents ----

    /**
     * The objects command (above): the product's package of an M4 document against the JVM. The library is built (`lake build Gen`, no
     * executable: the registry's loop is the library's and M1-T6's), and one check module runs both kinds of lines: the given `#eval`s, and
     * for each bridge line an `#eval` of the method's entry (`<lean name>.«#call»`, the function `main` hands an input line to: respondF and
     * the formats of the structures), whose `Except` is printed as the line or `error`.
     */
    static void objects(Path docFile, Path check, Path jvmValues, Path bridgeLines, LeanEmitter.Recursion mode, Path dir) throws Exception {
        String label = docFile.getFileName() + " [" + mode.name().toLowerCase() + "]";
        Files.createDirectories(dir);
        Ir.Document doc = IrReader.read(Files.readAllBytes(docFile));
        Emitted e;
        try { e = LeanEmitter.emit(doc, new LeanEmitter.Options(false, mode)); }
        catch (Exception ex) { fail(label + ": the emitter refuses the document: " + ex.getMessage()); return; }
        if (!LeanEmitter.emit(doc, new LeanEmitter.Options(false, mode)).files().equals(e.files())) fail(label + ": two emissions of one document differ");
        for (var f : e.files().entrySet()) d7(label, f.getKey(), f.getValue());
        // -Dobjects.rejected=allowed (review/M4-T4b's finding fixtures): a method the checker rejects has no model and claims nothing, so its
        // bridge line is skipped; the fixture asks that every method the checker accepts answers as the JVM does
        boolean rejectedAllowed = "allowed".equals(System.getProperty("objects.rejected"));
        java.util.Set<String> rejected = new java.util.HashSet<>();
        for (Emitted.NotEmitted n : e.notEmitted()) if (n.source() == Emitted.Source.CHECKER) { rejected.add(n.id()); if (!rejectedAllowed) fail(label + ": the checker rejects " + n.id() + ": " + n.reasons()); }
        e.writeTo(dir);
        Path lean = Path.of("lean").toAbsolutePath();
        String root = lean.getParent().toString();
        Files.writeString(dir.resolve("lean-toolchain"), Files.readString(lean.resolve("lean-toolchain")));
        Files.writeString(dir.resolve("lakefile.toml"), """
                name = "gen"
                defaultTargets = ["Gen"]
                leanOptions = { autoImplicit = false }

                [[require]]
                name = "Achates"
                path = "%s"

                [[lean_lib]]
                name = "Gen"
                roots = ["Types", "Consts", "Funs", "Bridge"]
                """.formatted(lean));
        String[] build = run(List.of(root + "/scripts/lake.sh", "--root", root, "-C", dir.toString(), "build", "Gen"), dir, "", 900);
        if (build == null || !build[0].equals("0") || Pattern.compile("(?m)(^|: )(warning|error)").matcher(build[1] + build[2]).find()) {
            fail(label + ": lake build: " + (build == null ? "timeout" : build[0] + " " + (build[1] + build[2]).lines().filter(l -> l.contains("error") || l.contains("warning")).limit(8).toList()));
            return;
        }
        Map<String, String> leanName = new HashMap<>();
        for (Emitted.Method m : e.methods()) leanName.put(m.id(), m.leanName());
        List<String[]> bridge = new ArrayList<>();
        int skippedRejected = 0;
        if (bridgeLines != null) for (String line : Files.readAllLines(bridgeLines)) {
            if (line.isBlank()) continue;
            String[] f = line.split("\t");
            if (rejectedAllowed && rejected.contains(f[0])) { skippedRejected++; System.out.println("note " + label + ": " + f[0] + " is rejected by the checker: no model, its line is not asked"); continue; }
            bridge.add(f);
        }
        StringBuilder ck = new StringBuilder("import Bridge\n");
        ck.append(Files.readString(check));
        for (String[] b : bridge) {
            String name = leanName.get(b[0]);
            if (name == null) { fail(label + ": no function for the bridge line's method " + b[0]); return; }
            ck.append("\n#eval show IO Unit from do\n  match _root_.").append(name).append(".«#call» \"").append(b[1].replace("\\", "\\\\").replace("\"", "\\\""))
              .append("\" with | .ok s => IO.println s | .error _ => IO.println \"error\"\n");
        }
        Files.writeString(dir.resolve("Check.lean"), ck.toString());
        String[] ev = run(List.of(root + "/scripts/lake.sh", "--root", root, "-C", dir.toString(), "env", "lean", "-M", "3500", "Check.lean"), dir, "", 600);
        if (ev == null || !ev[0].equals("0")) { fail(label + ": the check module does not run: " + (ev == null ? "timeout" : (ev[1] + ev[2]).lines().limit(8).toList())); return; }
        List<String> got = new ArrayList<>();
        for (String l : (ev[1] + ev[2]).split("\n")) if (!l.isEmpty()) got.add(l.replaceFirst("^info: [^ ]*:[0-9]+:[0-9]+: ", ""));
        List<String> want = new ArrayList<>(Files.readAllLines(jvmValues));
        int values = want.size();
        for (String[] b : bridge) want.add(b[2]);
        if (!got.equals(want)) {
            fail(label + ": the model differs from the JVM");
            for (int i = 0, shown = 0; i < Math.max(got.size(), want.size()) && shown < 8; i++) {
                String w = i < want.size() ? want.get(i) : "<none>", g = i < got.size() ? got.get(i) : "<none>";
                if (!w.equals(g)) { System.out.println("   " + (i < values ? "value " : "bridge " + bridge.get(i - values)[0] + " ") + "jvm   " + w); System.out.println("   " + (i < values ? "value " : "bridge ") + "model " + g); shown++; }
            }
        } else { ok(label + ": builds; " + values + " lines of values and " + bridge.size() + " bridge lines equal the JVM's" + (skippedRejected > 0 ? " (" + skippedRejected + " of rejected methods not asked)" : "")); rows += got.size(); }
    }

    static Package fromJava(List<Path> files, Path tmp) throws Exception {
        long t0 = System.nanoTime();
        Package p = new Package();
        p.name = files.size() == 1 ? files.get(0).getFileName().toString() : files.size() + " java files";
        List<Object> methods = new ArrayList<>();
        Map<String, Object> first = null;
        int k = 0;
        for (Path java : files) {
            Path classes = tmp.resolve("classes" + k++);
            Map<String, byte[]> cls = Relift2.compile(java, classes);
            String src = Spec2.readUtf8(java);
            Matcher pm = Pattern.compile("(?m)^package\\s+([\\w.]+)\\s*;").matcher(src);
            String pkg = pm.find() ? pm.group(1).replace('.', '/') + "/" : "";
            String stem = java.getFileName().toString().replace(".java", "");
            List<String> ids = Relift2.entries(cls, pkg + stem);
            Map<String, Object> doc = Relift2.lift(cls, ids, "javac");
            if (first == null) first = doc;
            var bounds = Judge.bounds(src);
            try (URLClassLoader cl = new URLClassLoader(new java.net.URL[] {classes.toUri().toURL()}, null)) {
                for (Object x : Spec2.l(doc.get("methods"))) {
                    Map<String, Object> mm = Spec2.m(x);
                    methods.add(mm);
                    String id = (String) mm.get("id");
                    p.bounds.put(id, bounds.apply(id));
                    if (mm.containsKey("refused")) continue;
                    p.jvm.put(id, jvmMethod(cl, id));
                }
            }
        }
        finish(p, first, methods);
        System.out.println("note " + p.name + ": compiled, lifted and validated in " + String.format("%.1f", (System.nanoTime() - t0) / 1e9) + " s");
        return p;
    }

    static Package fromIr(Path json) throws Exception {
        return fromIr(List.of(json));
    }

    /** Several hand-written documents as one: the methods of all of them (the classes must differ) under the first one's header. */
    static Package fromIr(List<Path> files) throws Exception {
        Package p = new Package();
        p.name = files.size() == 1 ? files.get(0).getFileName().toString() : files.size() + " ir documents";
        List<Object> methods = new ArrayList<>();
        Map<String, Object> first = null;
        Map<String, Path> classes = new HashMap<>();
        for (Path json : files) {
            Map<String, Object> doc = Spec2.m(Spec2.Json.parse(Spec2.readUtf8(json)));
            if (first == null) first = doc;
            for (Object x : Spec2.l(doc.get("methods"))) {
                String id = (String) Spec2.m(x).get("id");
                Path other = classes.putIfAbsent(id.substring(0, id.indexOf('#')), json);
                if (other != null && !other.equals(json)) throw new IllegalArgumentException(json + " and " + other + " both hold the class of " + id + ": they cannot be one document");
                methods.add(x);
            }
        }
        finish(p, first, methods);
        return p;
    }

    static Package fromGen(int n, long seed, int from, Path tmp) throws Exception {
        Package p = new Package();
        p.name = "random " + from + ".." + (from + n - 1) + " (seed " + seed + ")";
        p.limit = 60;
        List<Object> methods = new ArrayList<>();
        Map<String, Object> first = null;
        for (int k = from; k < from + n; k++) {
            long s = seed * 1_000_003L + k;
            Gen g = new Gen(new Random(s), 52);
            byte[] bytes = g.generate("r/G" + k);
            Map<String, byte[]> classes = Map.of("r/G" + k, bytes);
            Loader loader = new Loader(classes);
            Class<?> cls;
            try { cls = Class.forName("r.G" + k, true, loader); cls.getDeclaredMethods(); }
            catch (Throwable t) { fail("random " + k + ": the generated class does not verify: " + t); continue; }
            String id = "r.G" + k + "#f" + g.desc;
            Map<String, Object> doc;
            try { doc = Relift2.lift(classes, List.of(id), "assembler"); }
            catch (Throwable t) { fail("random " + k + ": Relift2 fails: " + t); Files.write(tmp.resolve("G" + k + ".class"), bytes); continue; }
            if (first == null) first = doc;
            for (Object x : Spec2.l(doc.get("methods"))) {
                Map<String, Object> mm = Spec2.m(x);
                if (mm.containsKey("refused")) continue;   // an irreducible graph: not this review's business
                methods.add(mm);
                p.jvm.put(id, jvmMethod(loader, "r.G" + k, id));
            }
        }
        if (methods.isEmpty()) return null;
        finish(p, first, methods);
        return p;
    }


    static Package fromRandJava(int n, long seed, int from, Path tmp) throws Exception {
        Package p = new Package();
        p.name = "randjava " + from + ".." + (from + n - 1) + " (seed " + seed + ")";
        p.limit = 40;
        List<Object> methods = new ArrayList<>();
        Map<String, Object> first = null;
        for (int k = from; k < from + n; k++) {
            long s = seed * 7_919L + k;
            Random rnd = new Random(s);
            RandJava g = new RandJava(rnd, 2 + rnd.nextInt(4));
            String cls = "R" + k;
            String src = g.generate(cls);
            Path dir = tmp.resolve("rj-src/R" + k);
            Files.createDirectories(dir);
            Path java = dir.resolve(cls + ".java");
            Files.writeString(java, src);
            Map<String, byte[]> classes = Relift2.compile(java, dir.resolve("classes"));
            List<String> ids = Relift2.entries(classes, "rj/" + cls);
            Map<String, Object> doc;
            try { doc = Relift2.lift(classes, ids, "javac"); }
            catch (Throwable t) { fail("randjava " + k + ": Relift2 fails: " + t); continue; }
            if (first == null) first = doc;
            try (URLClassLoader cl = new URLClassLoader(new java.net.URL[] {dir.resolve("classes").toUri().toURL()}, null)) {
                for (Object x : Spec2.l(doc.get("methods"))) {
                    Map<String, Object> mm = Spec2.m(x);
                    String id = (String) mm.get("id");
                    if (mm.containsKey("refused")) { System.out.println("note randjava " + k + ": " + id + " refused: " + mm.get("refused")); continue; }
                    methods.add(mm);
                    p.bounds.put(id, Map.of("d", new long[] {0, 3}, "a", new long[] {-20, 20}, "b", new long[] {-20, 20}));
                    p.jvm.put(id, jvmMethod(cl, id));
                }
            }
        }
        finish(p, first, methods);
        return p;
    }

    static void finish(Package p, Map<String, Object> template, List<Object> methods) throws Exception {
        methods.sort((x, y) -> Spec2.Validator.compareUtf8((String) Spec2.m(x).get("id"), (String) Spec2.m(y).get("id")));
        Map<String, Object> doc = new LinkedHashMap<>(template);
        doc.put("methods", methods);
        p.json = Spec2.Canonical.document(doc);
        List<String> errs = Spec2.Validator.validate(p.json);
        if (!errs.isEmpty()) throw new IllegalStateException(p.name + ": Spec2 refuses the document: " + errs);
        p.parsed = Spec2.m(Spec2.Json.parse(p.json));
        p.doc = IrReader.read(p.json.getBytes(StandardCharsets.UTF_8));
    }

    static Method jvmMethod(ClassLoader cl, String id) throws Exception {
        return jvmMethod(cl, id.substring(0, id.indexOf('#')), id);
    }

    static Method jvmMethod(ClassLoader cl, String cname, String id) throws Exception {
        String rest = id.substring(id.indexOf('#') + 1);
        String name = rest.substring(0, rest.indexOf('(')), desc = rest.substring(rest.indexOf('('));
        Class<?> c = Class.forName(cname, true, cl);
        for (Method m : c.getDeclaredMethods()) {
            if (m.getName().equals(name) && Spec2.descriptor(m).equals(desc)) { m.setAccessible(true); return m; }
        }
        throw new IllegalStateException("no JVM method " + id);
    }

    static final class Loader extends ClassLoader {
        final Map<String, byte[]> classes = new HashMap<>();
        Loader(Map<String, byte[]> byInternal) {
            super(Emit.class.getClassLoader());
            for (var e : byInternal.entrySet()) classes.put(e.getKey().replace('/', '.'), e.getValue());
        }
        @Override protected Class<?> loadClass(String name, boolean resolve) throws ClassNotFoundException {
            synchronized (getClassLoadingLock(name)) {
                Class<?> c = findLoadedClass(name);
                if (c == null) {
                    byte[] b = classes.get(name);
                    c = b != null ? defineClass(name, b, 0, b.length) : super.loadClass(name, false);
                }
                if (resolve) resolveClass(c);
                return c;
            }
        }
    }

    // ---- emit, build, run ----

    static void judge(Package p, LeanEmitter.Recursion mode, Path dir) throws Exception {
        String label = p.name + " [" + mode.name().toLowerCase() + "]";
        Files.createDirectories(dir);
        Files.writeString(dir.resolve("doc.json"), p.json);
        Emitted e;
        try {
            e = LeanEmitter.emit(p.doc, new LeanEmitter.Options(false, mode));
        } catch (Exception ex) {
            fail(label + ": the emitter refuses the document: " + ex.getMessage());
            return;
        }
        Emitted again = LeanEmitter.emit(p.doc, new LeanEmitter.Options(false, mode));
        if (!again.files().equals(e.files())) fail(label + ": two emissions of one document differ");
        for (String f : e.files().keySet()) d7(label, f, e.files().get(f));
        int fixpoints = 0;
        for (String line : e.files().get("Funs.lean").split("\n")) if (line.startsWith("partial_fixpoint")) fixpoints++;
        try {
            LeanEmitter.emit(p.doc, new LeanEmitter.Options(true, mode));
            fail(label + ": --split-files is not refused");
        } catch (Exception ex) {
            if (!ex.getMessage().contains("split-files")) fail(label + ": --split-files refused with another message: " + ex.getMessage());
        }
        if (mode == LeanEmitter.Recursion.FUEL && fixpoints > 0) fail(label + ": partial_fixpoint in fuel mode");
        boolean planted = plantRegex != null;
        if (planted) {
            String funs = e.files().get("Funs.lean");
            String changed = funs.replaceFirst(plantRegex, plantRepl);
            if (changed.equals(funs)) { fail(label + ": the plant matched nothing"); return; }
            Map<String, String> files = new LinkedHashMap<>(e.files());
            files.put("Funs.lean", changed);
            e = new Emitted(files, e.methods(), e.notEmitted());
            fixpoints = -1; // no fixpoint check on the changed text
        }
        e.writeTo(dir);
        Path lean = Path.of("lean").toAbsolutePath();
        String root = lean.getParent().toString();
        Files.writeString(dir.resolve("lean-toolchain"), Files.readString(lean.resolve("lean-toolchain")));
        Files.writeString(dir.resolve("lakefile.toml"), """
                name = "gen"
                defaultTargets = ["main"]
                leanOptions = { autoImplicit = false }

                [[require]]
                name = "Achates"
                path = "%s"

                [[lean_lib]]
                name = "Gen"
                roots = ["Types", "Consts", "Funs", "Ir", "Tv", "Bridge"]

                [[lean_exe]]
                name = "main"
                root = "Main"
                """.formatted(lean));
        long t0 = System.nanoTime();
        String[] build = run(List.of(root + "/scripts/lake.sh", "--root", root, "-C", dir.toString(), "build"), dir, "", 900);
        double secs = (System.nanoTime() - t0) / 1e9;
        if (build != null && mode == LeanEmitter.Recursion.FIXPOINT && !planted
                && (build[0].equals("137") || build[1].contains("(kernel)") || build[1].contains("code 137") || build[1].contains("deep recursion"))) {
            // Lean's kernel gives up on the proof of partial_fixpoint for some valid programs (large or negative constants in a
            // division or a check of a function in a cycle): a loud failure, never a wrong model, documented in
            // docs/notes/emitter-m2.md and decided by M2-S3 (D2). The same document must build and pass in fuel mode.
            kernel++;
            System.out.println("note " + label + ": Lean's kernel gave up on the partial_fixpoint proof (" + String.format("%.1f", secs)
                    + " s; the open D2 item of docs/notes/emitter-m2.md): judged in fuel mode");
            judge(p, LeanEmitter.Recursion.FUEL, dir.resolveSibling(dir.getFileName() + "-fuel-instead"));
            return;
        }
        if (build == null || !build[0].equals("0") || build[1].contains("warning") || build[1].contains("error")) {
            fail(label + ": lake build failed (" + (build == null ? "timeout" : "exit " + build[0]) + ", " + String.format("%.1f", secs) + " s):\n"
                    + (build == null ? "" : build[1]));
            return;
        }
        System.out.println("note " + label + ": built in " + String.format("%.1f", secs) + " s, " + e.methods().size() + " methods, " + fixpoints + " partial_fixpoint");
        if (fixpoints > 0 && mode == LeanEmitter.Recursion.FIXPOINT && !planted) {
            // the fixpoint check of M2-T3a on every module of the package that the target main builds (M12-T4: six of the seven, no executable imports Tv)
            Files.writeString(dir.resolve("Check.lean"), "import Main\nimport AchatesProof.FixpointCheck\n#assert_all_jresult_fixpoints_in Types Consts Funs Ir Bridge Main\n");
            long c0 = System.nanoTime();
            String[] chk = run(List.of(root + "/scripts/lake.sh", "--root", root, "-C", dir.toString(), "env", "lean", "Check.lean"), dir, "", 600);
            if (chk == null || !chk[0].equals("0") || !chk[1].contains("partial_fixpoint functions: " + fixpoints)) {
                fail(label + ": the fixpoint check does not pass with " + fixpoints + " functions: " + (chk == null ? "timeout" : chk[1]));
            }
            System.out.println("note " + label + ": fixpoint check in " + String.format("%.1f", (System.nanoTime() - c0) / 1e9) + " s");
        }
        long r0 = System.nanoTime();
        Path exe = dir.resolve(".lake/build/bin/main");
        String[] list = run(List.of(exe.toString(), "--list"), dir, "", 60);
        if (list == null || !list[0].equals("0")) { fail(label + ": --list failed"); return; }
        List<String> ids = new ArrayList<>(Arrays.asList(list[1].split("\n", -1)));
        ids.remove(ids.size() - 1);
        List<String> want = new ArrayList<>();
        for (Emitted.Method m : e.methods()) want.add(m.id());
        if (!ids.equals(want)) fail(label + ": the registry lists " + ids + ", the emitter says " + want);
        Spec2.Interp interp = new Spec2.Interp(p.parsed);
        int before = fails;
        int differ = 0;
        for (Object x : Spec2.l(p.parsed.get("methods"))) {
            Map<String, Object> mm = Spec2.m(x);
            if (mm.containsKey("refused")) continue;
            String id = (String) mm.get("id");
            String desc = id.substring(id.indexOf('('));
            String ret = desc.substring(desc.indexOf(')') + 1);
            Map<String, long[]> bs = p.bounds.getOrDefault(id, Map.of());
            List<Object> ps = Spec2.l(mm.get("params"));
            long[][] perParam = new long[ps.size()][];
            for (int i = 0; i < ps.size(); i++) {
                String pn = (String) Spec2.m(ps.get(i)).get("name");
                perParam[i] = bs.containsKey(pn) ? bs.get(pn) : bs.containsKey("#" + i) ? bs.get("#" + i) : bs.get("*");
            }
            List<Object[]> inputs = Spec2.inputs(desc, new Random(id.hashCode()), INPUTS > 0 ? Math.min(INPUTS, p.limit) : p.limit, perParam);
            List<Object[]> kept = new ArrayList<>();
            List<String> expected = new ArrayList<>();
            List<String> lines = new ArrayList<>();
            for (Object[] args : inputs) {
                String model = interp.run(id, args.clone());
                if (model.equals("diverges")) { skipped++; continue; }
                kept.add(args);
                expected.add(model);
                lines.add(ValueCodec.encodeInput(values(args)));
            }
            if (kept.isEmpty()) { System.out.println("note " + label + " " + id + ": no input the interpreter finishes"); continue; }
            StringBuilder in = new StringBuilder();
            for (String l : lines) in.append(l).append('\n');
            String[] out = run(List.of(exe.toString(), id), dir, in.toString(), 300);
            if (out == null || !out[0].equals("0")) { fail(label + " " + id + ": the executable " + (out == null ? "timed out" : "exited " + out[0] + "\n" + out[2])); continue; }
            String[] got = out[1].split("\n", -1);
            if (got.length != kept.size() + 1) { fail(label + " " + id + ": " + (got.length - 1) + " output lines for " + kept.size() + " inputs"); continue; }
            int bad = 0;
            for (int i = 0; i < kept.size(); i++) {
                rows++;
                String exp = ValueCodec.encodeOutcome(outcome(expected.get(i), ret));
                if (!got[i].equals(exp)) {
                    if (planted) differ++;
                    else if (bad++ < 5) fail(label + " " + id + " on " + lines.get(i) + ": model " + got[i] + ", the interpreter of section 4 " + exp);
                }
                Method jm = p.jvm.get(id);
                if (jm != null) {
                    String jvm = Spec2.jvm(jm, kept.get(i).clone());
                    if (jvm != null && !jvm.equals(expected.get(i)) && bad++ < 5) fail(label + " " + id + " on " + lines.get(i) + ": the JVM " + jvm + ", the interpreter " + expected.get(i) + ", model " + got[i]);
                }
            }
        }
        System.out.println("note " + label + ": the rows run in " + String.format("%.1f", (System.nanoTime() - r0) / 1e9) + " s");
        if (planted) {
            if (differ > 0) ok(label + ": the planted change is caught (" + differ + " rows differ)");
            else fail(label + ": the planted change `" + plantRegex + "` -> `" + plantRepl + "` is not caught by any row");
        } else if (fails == before) ok(label + ": every row of " + e.methods().size() + " methods equals the interpreter" + (p.jvm.isEmpty() ? "" : " and the JVM"));
    }

    static List<Value> values(Object[] args) {
        List<Value> out = new ArrayList<>();
        for (Object a : args) {
            out.add(switch (a) {
                case Boolean b -> new Value.Bool(b);
                case Integer n -> new Value.Int(n);
                case Long n -> new Value.Long(n);
                default -> throw new IllegalStateException("arg " + a);
            });
        }
        return out;
    }

    static Outcome outcome(String interp, String ret) {
        if (interp.startsWith("throws ")) return new Outcome.Threw(interp.substring(7));
        String v = interp.substring(3);
        Value val = switch (ret) {
            case "Z" -> new Value.Bool(Boolean.parseBoolean(v));
            case "I" -> new Value.Int(Integer.parseInt(v));
            case "J" -> new Value.Long(Long.parseLong(v));
            default -> throw new IllegalStateException("return type " + ret);
        };
        return new Outcome.Ok(val, List.of());
    }

    /** {exit, stdout, stderr}, or null on timeout. */
    static String[] run(List<String> cmd, Path cwd, String stdin, int timeoutSeconds) throws Exception {
        File err = Files.createTempFile(cwd, "err-", ".txt").toFile();
        File out = Files.createTempFile(cwd, "out-", ".txt").toFile();
        try {
            Process proc = new ProcessBuilder(cmd).directory(cwd.toFile()).redirectError(err).redirectOutput(out).start();
            Thread w = new Thread(() -> { try (var os = proc.getOutputStream()) { os.write(stdin.getBytes(StandardCharsets.UTF_8)); } catch (Exception ignored) { } });
            w.start();
            if (!proc.waitFor(timeoutSeconds, TimeUnit.SECONDS)) { proc.destroyForcibly(); proc.waitFor(); return null; }
            w.join();
            return new String[] {Integer.toString(proc.exitValue()), Files.readString(out.toPath()), Files.readString(err.toPath())};
        } finally {
            err.delete();
            out.delete();
        }
    }
}
