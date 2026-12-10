package achates.lift;

import static achates.lift.Json.l;
import static achates.lift.Json.m;

import achates.ir.Ir;
import achates.own.Bound;
import achates.own.Checked;
import achates.own.Manifest;
import achates.own.MethodResolution;
import achates.own.OwnChecker;
import achates.own.OwnException;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.net.URL;
import java.net.URLClassLoader;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.IdentityHashMap;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Random;
import java.util.Set;
import java.util.TreeMap;
import java.util.TreeSet;

/**
 * Reviewer's driver for M3-T3b (the checker v1, frontend/own, against docs/ownership.md). It lives in the package of the author's
 * scratch kits (docs/notes/ir-spec-check-m3/src: the lifter and structurer that write M3 documents while the product lifter
 * refuses arrays, M3-T1c; docs/notes/ownership-v1/src: the prototype checker OwnCheck and the value model OwnModel), compiled
 * beside them with the product jars of frontend/own and frontend/ir on the class path.
 *
 * <pre>
 * Judge &lt;outDir&gt; &lt;file&gt;...     each file: Name.java (javac; COMPILER=ecj for ECJ) or Name.kt (kotlinc; KOTLIN_LIB)
 * </pre>
 *
 * The judge is the product: {@code OwnChecker.check(bytes)} on the bytes of the kit's document. For each file it writes
 * {@code <outDir>/<Name>.own.txt}, one line per method of the document in the document's order, with the product's verdict,
 * reasons (code, detail, line), {@code lean}, reads, writes, the kind of the result, the callees, the words of assumes and the
 * hazards (every member of the manifest but the digest), or the message with which the product refuses the whole document. It
 * prints {@code ok NAME} or {@code FAIL NAME} with the problems:
 * <ul>
 * <li>a method whose verdict or reason set is not the one its fixture header gives (docs/fixture-format.md 3.2);</li>
 * <li>an accepted method on which the JVM and the value model of section 2 differ on some input that satisfies A (the result,
 * every parameter's final value, the exception class, the forest, a parameter changed and not in writes), or at whose use the
 * dynamic binding of the model is not the product's resolution entry (section 9), or with no resolution entry at a use that runs;</li>
 * <li>an accepted entry whose assumes, hazards, callees, returns or lean the judge's own reading of section 8 and docs/naming.md
 * disagrees with (the words are computed here from the IR again);</li>
 * <li>a method the lifter refused, where the header expects a verdict; a document the kit's validator rejects.</li>
 * </ul>
 * A file with the line {@code // judge: no-model} is not run on the JVM or through the prototype (narrow parameters, or runs beyond the model's
 * step limit, or a nest the prototype's unbounded iteration takes seconds on).
 * {@code -Dinputs=N} bounds the inputs per method (default 24), {@code -Dseed} the seed. With {@code -Djudge=proto} the verdicts,
 * reasons and resolution come from the prototype instead of the product (OWN_MUT=&lt;fault&gt; plants one of its faults): run.sh uses
 * it to show that the fixtures see a wrong checker. Where the prototype and the product disagree the judge prints a {@code note}
 * line (the text governs, and one of the two is wrong): the notes are counted and shown, never a failure by themselves.
 */
final class Judge {
    record Expect(String verdict, List<String> reasons, String selector) {}

    static final boolean PROTO = "proto".equals(System.getProperty("judge", "product"));

    public static void main(String[] a) throws Exception {
        Path out = Path.of(a[0]);
        Files.createDirectories(out);
        if (a.length > 1 && a[1].equals("--random")) {
            // Judge <outDir> --random <seed0> <programs> <methods>: Gen3b's programs, written under <outDir>/src and judged as files
            long seed0 = Long.parseLong(a[2]);
            int programs = Integer.parseInt(a[3]);
            int methods = Integer.parseInt(a[4]);
            Path src = out.resolve("src");
            Files.createDirectories(src);
            List<String> files = new ArrayList<>();
            files.add(out.toString());
            for (int k = 0; k < programs; k++) {
                long seed = seed0 + k;
                Path f = src.resolve("G" + seed + ".java");
                Files.writeString(f, new Gen3b(seed).program("G" + seed, methods));
                files.add(f.toString());
            }
            a = files.toArray(new String[0]);
        }
        int limit = Integer.getInteger("inputs", 24);
        long seed = Long.getLong("seed", 11L);
        String compilerEnv = System.getenv("COMPILER") != null ? System.getenv("COMPILER") : "javac";
        int fails = 0;
        int notes = 0;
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
                    primary = packageOf(text) + name;
                    dir = compiler.equals("ecj") ? Ecj.compile(primary, text) : Proto.compile(primary, text);
                    classes.add(primary);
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
                System.out.println("FAIL " + name + ": does not compile: " + String.valueOf(e.getMessage()).lines().findFirst().orElse(""));
                fails++;
                continue;
            }
            List<String> problems = new ArrayList<>();
            List<String> noteLines = new ArrayList<>();
            Proto.Run run;
            try {
                run = Proto.pipeline(dir, classes, compiler, null);
            } catch (Throwable t) {
                System.out.println("FAIL " + name + ": the kit's lifter fails: " + t);
                fails++;
                continue;
            }
            for (String e : Proto.check(run.doc, false)) {
                problems.add("kit validator: " + e);
            }
            Map<String, Object> doc = run.doc;
            byte[] bytes = Json.write(doc).getBytes(StandardCharsets.UTF_8);
            // `// judge: no-model` in the file: the JVM comparison is skipped, and so is the prototype (its iteration has no step limit: a nest of
            // twenty loops costs it ten seconds), for narrow parameters that the kit's model has no inputs for, or a method whose runs are too long
            // for the model's step limit; the header, the manifest members and the pins are judged as for any file
            boolean skipModel = text.lines().anyMatch(ln -> ln.trim().equals("// judge: no-model"));
            if (skipModel && PROTO) {
                System.out.println("skip " + name + " (judge: no-model, and the prototype is the judge)");
                continue;
            }
            Set<String> ids = new java.util.LinkedHashSet<>();
            for (Object mo : l(doc.get("methods"))) {
                ids.add((String) m(mo).get("id"));
            }
            Map<String, OwnCheck.Result> proto = skipModel ? Map.of() : OwnCheck.checkDocument(doc);
            Checked prod = null;
            String refusedDoc = null;
            try {
                prod = OwnChecker.check(bytes);
            } catch (achates.ir.IrException e) {
                problems.add("the product reader refuses a document that the kit's validator accepts: " + e.errors().stream().limit(3).toList());
            } catch (OwnException e) {
                refusedDoc = e.getMessage();
            }
            Map<String, Expect> expects = header(text, primary, ids);
            Map<String, Moved> moved = moved(src.toAbsolutePath().getParent().resolve("expected").resolve("m6.txt"));
            for (String mid : moved.keySet()) {
                if (ids.contains(mid) && !expects.containsKey(mid)) {
                    problems.add("expected/m6.txt names " + mid + ", which no part of the header selects");
                }
            }
            StringBuilder own = new StringBuilder();
            if (prod == null) {
                own.append("DOCUMENT REFUSED ").append(refusedDoc == null ? "(invalid)" : refusedDoc).append('\n');
                if (!expects.isEmpty() && refusedDoc != null) {
                    problems.add("the product refuses the whole document: " + refusedDoc);
                }
                Files.writeString(out.resolve(name + ".own.txt"), own.toString());
                String line = name + " [" + compiler + "] document refused" + (refusedDoc == null ? "" : ": " + refusedDoc);
                if (problems.isEmpty()) {
                    System.out.println("ok   " + line);
                } else {
                    fails++;
                    System.out.println("FAIL " + line);
                    problems.forEach(p -> System.out.println("     " + p));
                }
                continue;
            }
            byte[] manifestBytes = prod.manifestBytes();
            if (!new String(manifestBytes, StandardCharsets.UTF_8).startsWith("{\n  \"schema\": \"achates-manifest/0.1\",\n  \"ir_sha256\": \"" + sha256(bytes) + "\",\n")) {
                problems.add("the manifest's first lines are not the schema and the digest of the bytes the checker read");
            }
            List<URL> urls = new ArrayList<>();
            urls.add(dir.toUri().toURL());
            if (compiler.equals("kotlinc")) {
                try (var s = Files.list(Path.of(System.getenv("KOTLIN_LIB")))) {
                    for (Path p : s.toList()) {
                        if (p.getFileName().toString().startsWith("kotlin-stdlib")) {
                            urls.add(p.toUri().toURL());
                        }
                    }
                }
            }
            URLClassLoader cl = new URLClassLoader(urls.toArray(new URL[0]));
            int accepted = 0, rejected = 0, refused = 0, judged = 0, modelRuns = 0, rejDiverge = 0, noModel = 0;
            for (Object mo : l(doc.get("methods"))) {
                Map<String, Object> mm = m(mo);
                String id = (String) mm.get("id");
                OwnCheck.Result pr = proto.get(id);   // null under judge: no-model
                Expect want = expects.get(id);
                if (mm.containsKey("refused")) {
                    refused++;
                    Manifest.Rejected rj = prod.rejected(id).orElse(null);
                    if (rj == null) {
                        problems.add(id + ": refused by the lifter, but the manifest has no REJECTED entry for it");
                        continue;
                    }
                    own.append(id).append(" REFUSED ").append(render(rj.reasons())).append('\n');
                    if (!reasonsOf(mm).equals(render(rj.reasons()))) {
                        problems.add(id + ": a refused method's reasons are not the IR's: " + render(rj.reasons()) + " against " + reasonsOf(mm));
                    }
                    if (want != null) {
                        problems.add(id + ": the lifter refuses it (" + render(rj.reasons()) + "); the fixture expects " + want.verdict());
                    }
                    continue;
                }
                // the result as this judge sees it: the product's (or the prototype's under -Djudge=proto), in the prototype's record
                OwnCheck.Result r = PROTO ? pr : fromProduct(mm, prod, pr);
                if (r == null) {
                    problems.add(id + ": no entry in the manifest");
                    continue;
                }
                List<String> pnames = new ArrayList<>();
                for (Object p : l(mm.get("params"))) {
                    pnames.add((String) m(p).get("name"));
                }
                if (r.accepted) {
                    accepted++;
                    Manifest.Accepted e = prod.accepted(id).orElse(null);
                    if (e != null) {
                        own.append(id).append(" ACCEPT lean=").append(e.lean()).append(" reads=").append(e.reads()).append(" writes=").append(e.writes())
                                .append(" ret=").append(e.returns().kind()).append(" callees=").append(e.callees()).append(" assumes=").append(e.assumes())
                                .append(" hazards=").append(e.hazards()).append('\n');
                        problems.addAll(entryChecks(mm, e, doc));
                    } else {
                        own.append(id).append(" ACCEPT (prototype)\n");
                    }
                } else {
                    rejected++;
                    own.append(id).append(" REJECT ").append(r.reasonLines).append('\n');
                }
                // the prototype against the product: a note, never a failure
                if (!PROTO && pr != null) {
                    if (pr.accepted != r.accepted || !pr.reasonLines.equals(r.reasonLines)) {
                        noteLines.add(id + ": the prototype says " + (pr.accepted ? "ACCEPT" : "REJECT " + pr.reasonLines) + ", the product "
                                + (r.accepted ? "ACCEPT" : "REJECT " + r.reasonLines));
                    } else if (r.accepted && (!pr.reads.equals(r.reads) || !pr.writes.equals(r.writes))) {
                        noteLines.add(id + ": the prototype's summary reads=" + pr.reads + " writes=" + pr.writes + ", the product's reads=" + r.reads + " writes=" + r.writes);
                    }
                }
                Moved mv = moved.get(id);
                if (want != null && mv != null) {
                    // M6-T1e reviewer step: a part whose verdict docs/ownership.md as M6-T1a's text gives it moves (expected/m6.txt). The
                    // header gives the line's M6 reading, which the product must give; under -Djudge=proto the prototype, the v1 text's
                    // reading, must give the line's first reading, so that a planted fault is seen there as before
                    judged++;
                    if (!same(want, mv.header())) {
                        problems.add("expected/m6.txt: " + id + ": the header says " + want.verdict() + " " + want.reasons() + ", the line's M6 reading "
                                + mv.header().verdict() + " " + mv.header().reasons());
                    }
                    String p = judge(id, r, PROTO ? mv.proto() : want);
                    if (p != null) {
                        problems.add(PROTO ? "expected/m6.txt: the v1 prototype no longer gives the reading the line holds: " + p : p);
                    }
                } else if (want != null) {
                    judged++;
                    String p = judge(id, r, want);
                    if (p != null) {
                        problems.add(p);
                    }
                }
                // the JVM against the value model, on inputs that satisfy A
                if (skipModel) {
                    continue;
                }
                Method jm = find(cl, id);
                if (jm == null) {
                    problems.add(id + ": no such method on the JVM");
                    continue;
                }
                if (!modelable(jm)) {
                    if (r.accepted && want != null) {
                        noteLines.add(id + ": accepted; its parameter types are not the kit's model's (int and int arrays only), so no JVM comparison here");
                    }
                    continue;
                }
                if (hasCall(mm)) {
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
                } else if (!r.accepted && diverged > 0) {
                    rejDiverge++;
                }
            }
            Files.writeString(out.resolve(name + ".own.txt"), own.toString());
            for (Map.Entry<String, Expect> e : expects.entrySet()) {
                if (!ids.contains(e.getKey())) {
                    problems.add("the header names " + e.getValue().selector() + " (" + e.getKey() + "), which the document does not hold");
                }
            }
            String line = name + " [" + compiler + "] methods=" + ids.size() + " accepted=" + accepted + " rejected=" + rejected + " refused=" + refused
                    + " judged=" + judged + " modelRuns=" + modelRuns + " rejectedThatDiverge=" + rejDiverge + (noModel == 0 ? "" : " noModel(calls)=" + noModel)
                    + (noteLines.isEmpty() ? "" : " notes=" + noteLines.size());
            notes += noteLines.size();
            if (problems.isEmpty()) {
                System.out.println("ok   " + line);
            } else {
                fails++;
                System.out.println("FAIL " + line);
                problems.forEach(p -> System.out.println("     " + p));
            }
            noteLines.forEach(n -> System.out.println("     note " + n));
        }
        System.out.println((fails == 0 ? "all ok" : fails + " file(s) FAIL") + (notes == 0 ? "" : ", " + notes + " note(s) (a disagreement of the prototype, or an accepted method the model cannot run)"));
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

    /** The same verdict and the same reason entries (docs/fixture-format.md 3.2 compares entries, not their order). */
    static boolean same(Expect a, Expect b) {
        return a.verdict() != null && a.verdict().equals(b.verdict()) && new java.util.TreeSet<>(a.reasons()).equals(new java.util.TreeSet<>(b.reasons()));
    }

    // ------------------------------------------------------------------ the product's result in the prototype's record

    /** The product's entry and resolution for {@code mm}, as an {@link OwnCheck.Result}, so that the model and the header judge read one shape. */
    static OwnCheck.Result fromProduct(Map<String, Object> mm, Checked prod, OwnCheck.Result proto) {
        String id = (String) mm.get("id");
        OwnCheck.Result r = new OwnCheck.Result();
        r.id = id;
        Map<String, Object> addr = new TreeMap<>();
        index(l(mm.get("body")), "body", addr);
        if (mm.containsKey("outlines")) {
            for (Object o : l(mm.get("outlines"))) {
                index(l(m(o).get("body")), "outline" + m(o).get("id"), addr);
            }
        }
        // every allocation statement gets its root by the numbering of docs/ownership.md (Root): the model needs one for each that runs
        List<Object> allocs = new ArrayList<>();
        allocations(l(mm.get("body")), allocs);
        if (mm.containsKey("outlines")) {
            for (Object o : l(mm.get("outlines"))) {
                allocations(l(m(o).get("body")), allocs);
            }
        }
        for (int k = 0; k < allocs.size(); k++) {
            r.allocRoot.put(allocs.get(k), "A" + k);
        }
        List<String> pnames = new ArrayList<>();
        for (Object p : l(mm.get("params"))) {
            pnames.add((String) m(p).get("name"));
        }
        String retType = (String) m(mm.get("ret")).get("type");
        r.retKind = retType.equals("V") ? "void" : retType.startsWith("[") ? "fresh" : "value";
        Manifest.Accepted e = prod.accepted(id).orElse(null);
        if (e != null) {
            r.accepted = true;
            e.reads().forEach(n -> r.reads.add(pnames.indexOf(n)));
            e.writes().forEach(n -> r.writes.add(pnames.indexOf(n)));
            r.callees.addAll(e.callees());
            MethodResolution res = prod.resolutions().get(id);
            res.statements().forEach((ad, f) -> {
                Object stmt = addr.get(ad.toString());
                if (stmt == null) {
                    throw new IllegalStateException(id + ": the resolution names " + ad + ", which the document does not hold");
                }
                if (!f.uses().isEmpty()) {
                    Map<String, String> us = new LinkedHashMap<>();
                    f.uses().forEach((x, b) -> us.put(x, show(b)));
                    r.resolution.put(stmt, us);
                }
                f.moves().ifPresent(root -> r.moves.add(stmt));
                f.allocates().ifPresent(root -> {
                    String want = r.allocRoot.get(stmt);
                    String got = root.toString().replace("(", "").replace(")", "");
                    if (!got.equals(want)) {
                        throw new IllegalStateException(id + ": the allocation at " + ad + " is " + root + ", the numbering of the text gives " + want);
                    }
                });
            });
            return r;
        }
        Manifest.Rejected rj = prod.rejected(id).orElse(null);
        if (rj == null) {
            return null;
        }
        r.accepted = false;
        for (Ir.Reason x : rj.reasons()) {
            r.reasons.add(x.code() + x.detail().map(d -> ":" + d).orElse(""));
            r.reasonLines.add(x.code() + x.detail().map(d -> ":" + d).orElse("") + "@" + x.line().map(String::valueOf).orElse("null"));
        }
        return r;
    }

    static void allocations(List<Object> stmts, List<Object> out) {
        for (Object o : stmts) {
            Map<String, Object> s = m(o);
            switch ((String) s.get("k")) {
                case "assign" -> {
                    Object v = s.get("value");
                    if (v instanceof Map<?, ?> vm && ("newarray".equals(vm.get("k")) || "multianewarray".equals(vm.get("k")))) {
                        out.add(s);
                    }
                }
                case "if" -> {
                    allocations(l(s.get("then")), out);
                    allocations(l(s.get("else")), out);
                }
                case "switch" -> {
                    for (Object c : l(s.get("cases"))) {
                        allocations(l(m(c).get("body")), out);
                    }
                    allocations(l(s.get("default")), out);
                }
                case "loop", "block" -> allocations(l(s.get("body")), out);
                default -> { }
            }
        }
    }

    static void index(List<Object> stmts, String list, Map<String, Object> out) {
        for (int i = 0; i < stmts.size(); i++) {
            Map<String, Object> s = m(stmts.get(i));
            String a = list + "[" + i + "]";
            out.put(a, s);
            switch ((String) s.get("k")) {
                case "if" -> {
                    index(l(s.get("then")), a + "/0", out);
                    index(l(s.get("else")), a + "/1", out);
                }
                case "switch" -> {
                    int k = 0;
                    for (Object c : l(s.get("cases"))) {
                        index(l(m(c).get("body")), a + "/" + k++, out);
                    }
                    index(l(s.get("default")), a + "/" + k, out);
                }
                case "loop", "block" -> index(l(s.get("body")), a + "/0", out);
                default -> { }
            }
        }
    }

    /** A binding in the prototype's spelling (what OwnModel compares its dynamic binding with): {@code null}, or {@code P<k>}/{@code A<n>} and the kit's expressions. */
    static String show(Bound b) {
        if (b instanceof Bound.Null) {
            return "null";
        }
        if (b instanceof Bound.Maybe mb) {
            // M6-T1e reviewer step: an M(p) at a null test or a check.nonnull (docs/ownership.md section 9, E2: the emitter reads the
            // local's snapshot there, never the path). OwnModel skips a binding it is told is UNUSABLE; the uses the test refines carry
            // Ref(p) and are compared as before
            return "UNUSABLE M(" + show(new Bound.Ref(mb.path())) + ")";
        }
        achates.own.Path p = ((Bound.Ref) b).path();
        if (p.root().frozen()) {
            // M5-T1b reviewer step: S(F) has no index, and "A0" would read it as the first allocation
            throw new IllegalStateException("a construct of M5 (the root S(F) of an extracted constant) reaches a test written for M3: " + p.root());
        }
        StringBuilder sb = new StringBuilder(p.root().parameter() ? "P" : "A").append(p.root().index());
        for (Ir.Expr e : p.steps()) {
            sb.append('[').append(expr(e)).append(']');
        }
        return sb.toString();
    }

    static String expr(Ir.Expr e) {
        return switch (e) {
            case Ir.Const c -> "{k=const, type=" + c.type().descriptor() + ", value=" + c.value() + "}";
            case Ir.Load x -> "{k=load, place=" + place(x.place()) + "}";
            case Ir.Unop u -> "{k=unop, op=" + u.op() + ", arg=" + expr(u.arg()) + "}";
            case Ir.Binop x -> "{k=binop, op=" + x.op() + ", left=" + expr(x.left()) + ", right=" + expr(x.right()) + "}";
            case Ir.Conv x -> "{k=conv, op=" + x.op() + ", arg=" + expr(x.arg()) + "}";
            case Ir.Alen x -> "{k=alen, array=" + place(x.array()) + "}";
            default -> throw new IllegalStateException("an expression in an index: " + e);
        };
    }

    static String place(Ir.Place p) {
        return switch (p) {
            case Ir.LocalPlace x -> "{k=local, name=" + x.name() + "}";
            case Ir.ElemPlace x -> "{k=elem, array=" + place(x.array()) + ", index=" + expr(x.index()) + "}";
            case Ir.FieldPlace x -> throw new IllegalStateException("a construct of M4 reaches a test written for M3: " + x);
            case Ir.StaticPlace x -> throw new IllegalStateException("a construct of M5 reaches a test written for M3: " + x); // M5-T1b reviewer step
        };
    }

    static List<String> render(List<Ir.Reason> rs) {
        List<String> out = new ArrayList<>();
        for (Ir.Reason x : rs) {
            out.add(x.code() + x.detail().map(d -> ":" + d).orElse("") + x.at().map(v -> "#" + v).orElse("") + "@" + x.line().map(String::valueOf).orElse("null"));
        }
        return out;
    }

    static List<String> reasonsOf(Map<String, Object> refused) {
        List<String> out = new ArrayList<>();
        for (Object o : l(refused.get("refused"))) {
            Map<String, Object> r = m(o);
            out.add(r.get("code") + (r.containsKey("detail") ? ":" + r.get("detail") : "") + (r.containsKey("at") ? "#" + r.get("at") : "")
                    + "@" + (r.containsKey("line") ? r.get("line") : "null"));
        }
        return out;
    }

    // ------------------------------------------------------------------ section 8 and docs/naming.md read again

    /** The members of an accepted entry that this judge computes from the IR itself: assumes, hazards, callees, returns, lean, externals. */
    static List<String> entryChecks(Map<String, Object> mm, Manifest.Accepted e, Map<String, Object> doc) {
        List<String> out = new ArrayList<>();
        String id = (String) mm.get("id");
        List<String> refs = new ArrayList<>();
        List<String> narrow = new ArrayList<>();
        for (Object po : l(mm.get("params"))) {
            Map<String, Object> p = m(po);
            String t = (String) p.get("type");
            if (t.startsWith("[")) {
                refs.add((String) p.get("name"));
            } else if (t.equals("Z") || t.equals("B") || t.equals("S") || t.equals("C")) {
                narrow.add((String) p.get("name"));
            }
        }
        List<String> as = new ArrayList<>();
        refs.forEach(n -> as.add("nonnull(" + n + ")"));
        refs.forEach(n -> as.add("unshared(" + n + ")"));
        for (int i = 0; i < refs.size(); i++) {
            for (int k = i + 1; k < refs.size(); k++) {
                as.add("disjoint(" + refs.get(i) + ", " + refs.get(k) + ")");
            }
        }
        narrow.forEach(n -> as.add("in_range(" + n + ")"));
        as.add("clinit_ok");
        as.add("no_stack_overflow");
        as.add("no_oom");
        if (!as.equals(e.assumes())) {
            out.add(id + ": assumes " + e.assumes() + ", section 8 gives " + as);
        }
        if (!e.externals().isEmpty()) {
            out.add(id + ": externals is not [] in M3");
        }
        String retType = (String) m(mm.get("ret")).get("type");
        String kind = retType.equals("V") ? "void" : retType.startsWith("[") ? "fresh" : "value";
        if (!kind.equals(e.returns().kind()) || !e.returns().updated().equals(e.writes())) {
            out.add(id + ": returns " + e.returns() + ", section 8 gives kind " + kind + " and updated = writes " + e.writes());
        }
        // every reference parameter in reads or writes is a parameter, in parameter order, once
        for (List<String> xs : List.of(e.reads(), e.writes())) {
            List<String> inOrder = new ArrayList<>();
            refs.forEach(n -> { if (xs.contains(n)) inOrder.add(n); });
            if (!inOrder.equals(xs)) {
                out.add(id + ": " + xs + " is not a list of reference parameters in parameter order, each once");
            }
        }
        // hazards and callees from the IR, every statement of the body and the outlines
        Set<String> hz = new TreeSet<>();
        TreeSet<String> callees = new TreeSet<>((x, y) -> java.util.Arrays.compareUnsigned(x.getBytes(StandardCharsets.UTF_8), y.getBytes(StandardCharsets.UTF_8)));
        Map<String, String> types = new LinkedHashMap<>();
        for (Object po : l(mm.get("params"))) {
            types.put((String) m(po).get("name"), (String) m(po).get("type"));
        }
        for (Object po : l(mm.get("locals"))) {
            types.put((String) m(po).get("name"), (String) m(po).get("type"));
        }
        scan(mm.get("body"), hz, callees, types);
        if (mm.containsKey("outlines")) {
            scan(mm.get("outlines"), hz, callees, types);
        }
        List<String> hzWords = new ArrayList<>();
        for (String w : List.of("shift", "division", "narrowing", "narrow-array")) {
            if (hz.contains(w)) {
                hzWords.add(w);
            }
        }
        if (!hzWords.equals(e.hazards())) {
            out.add(id + ": hazards " + e.hazards() + ", the IR gives " + hzWords);
        }
        if (!new ArrayList<>(callees).equals(e.callees())) {
            out.add(id + ": callees " + e.callees() + ", the IR gives " + callees);
        }
        // lean: docs/naming.md "Names" and "Overloads" for the plain ids of these programs (letters and digits, a dot-separated class)
        String cls = id.substring(0, id.indexOf('#'));
        String mname = id.substring(id.indexOf('#') + 1, id.indexOf('('));
        String desc = id.substring(id.indexOf('('));
        int same = 0;
        for (Object o : l(doc.get("methods"))) {
            String other = (String) m(o).get("id");
            if (other.startsWith(cls + "#" + mname + "(")) {
                same++;
            }
        }
        String lean = cls + "." + mname;
        if (same > 1) {
            // M4-T4b reviewer step: the suffix is the descriptors as the class file writes them (an array's `[` and a class's `/` and `;`
            // included), and a component that is not [A-Za-z][A-Za-z0-9_]* is written between guillemets by rule 2 (`r.O.«f_[IJ_V»`)
            String last = mname + "_" + desc.substring(1, desc.indexOf(')')) + "_" + desc.substring(desc.indexOf(')') + 1);
            lean = cls + "." + (last.matches("[A-Za-z][A-Za-z0-9_]*") ? last : "\u00ab" + last + "\u00bb");
        }
        if (!lean.equals(e.lean()) && cls.matches("[A-Za-z][A-Za-z0-9]*(\\.[A-Za-z][A-Za-z0-9]*)*") && mname.matches("[a-z][A-Za-z0-9]*")) {
            out.add(id + ": lean " + e.lean() + ", docs/naming.md gives " + lean + " for a plain name");
        }
        return out;
    }

    static void scan(Object node, Set<String> hz, Set<String> callees, Map<String, String> types) {
        if (node instanceof Map<?, ?> mm0) {
            @SuppressWarnings("unchecked")
            Map<String, Object> mm = (Map<String, Object>) mm0;
            Object k = mm.get("k");
            if ("call".equals(k)) {
                callees.add((String) mm.get("target"));
            } else if ("check.divisor".equals(k)) {
                hz.add("division");
            } else if ("binop".equals(k)) {
                String op = (String) mm.get("op");
                if (List.of("ishl", "ishr", "iushr", "lshl", "lshr", "lushr").contains(op)) {
                    hz.add("shift");
                }
                if (List.of("idiv", "irem", "ldiv", "lrem").contains(op)) {
                    hz.add("division");
                }
            } else if ("conv".equals(k)) {
                if (List.of("l2i", "i2b", "i2s", "i2c", "toByte", "toShort", "toChar").contains((String) mm.get("op"))) {
                    hz.add("narrowing");
                }
            } else if ("elem".equals(k)) {
                String t = types.get((String) m(mm.get("array")).get("name"));
                if (t != null && (t.equals("[Z") || t.equals("[B") || t.equals("[S") || t.equals("[C"))) {
                    hz.add("narrow-array");
                }
            }
            for (Object v : mm.values()) {
                scan(v, hz, callees, types);
            }
        } else if (node instanceof List<?> ll) {
            for (Object v : ll) {
                scan(v, hz, callees, types);
            }
        }
    }

    static String sha256(byte[] bytes) throws Exception {
        return java.util.HexFormat.of().formatHex(java.security.MessageDigest.getInstance("SHA-256").digest(bytes));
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

    static Map<String, Expect> header(String text, String primary, Set<String> ids) {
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

    static String resolve(String sel, String primary, Set<String> ids) {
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

    static String judge(String id, OwnCheck.Result r, Expect want) {
        if (want.verdict() == null) {
            return id + ": the header gives it no verdict";
        }
        boolean wantAccept = want.verdict().equals("ACCEPT");
        if (wantAccept != r.accepted) {
            return id + ": the checker says " + (r.accepted ? "ACCEPT" : "REJECT " + r.reasonLines) + ", the fixture says " + want.verdict()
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
            return id + ": the checker gives the codes " + gotCodes + " (" + r.reasonLines + "), the fixture " + wantCodes;
        }
        for (Map.Entry<String, TreeSet<String>> e : wantDetails.entrySet()) {
            if (!gotDetails.get(e.getKey()).equals(e.getValue())) {
                return id + ": " + e.getKey() + " has the details " + gotDetails.get(e.getKey()) + ", the fixture lists " + e.getValue();
            }
        }
        return null;
    }

    // ------------------------------------------------------------------ the JVM against the value model (as the M3-T3a probe)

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

    /** null when the JVM and the model agree (PLAN 9.2 checks 2, 3(1) and 3(4), and the bindings at the uses), else why not */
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
