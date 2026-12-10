package achates.lift;

import achates.ir.Ir;
import achates.ir.IrWriter;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.Deque;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.TreeSet;
import org.objectweb.asm.ClassReader;
import org.objectweb.asm.Opcodes;
import org.objectweb.asm.tree.ClassNode;
import org.objectweb.asm.tree.MethodNode;

/**
 * Reviewer's judge for M3-T1c (the lifter of M3: frontend/lift, the two sites of the structurer, the emitter's interim). It lives in
 * the package of the author's scratch kit of M3-T1a (docs/notes/ir-spec-check-m3/src, compiled beside it, as the M3-T1a review's
 * Probe does) so that the product's lifter and structurer can be judged against the two readings of the text that the kit holds
 * (the author's BlockLifter + Structurer, and Lift2, written by a session that read only the text), against the kit's interpreter of
 * section 4 on the JVM, and so that the product's emitter can be run on every document.
 *
 * <pre>
 * Judge &lt;outDir&gt; &lt;file&gt;...               each file: Name.java (javac; COMPILER=ecj for ECJ), Name.asm (the product's
 *                                           assembler), Name.kt (kotlinc; KOTLIN_LIB)
 * Judge fuzz &lt;outDir&gt; &lt;seed0&gt; &lt;classes&gt; &lt;methods&gt;     random verifiable bytecode (the kit's Lift2Fuzz generator)
 * Judge arrays &lt;outDir&gt; &lt;seed0&gt; &lt;programs&gt; &lt;methods&gt;  random Java over arrays (the kit's GenArr; javac, COMPILER=ecj for ECJ)
 * </pre>
 *
 * For each file it runs the product ({@code Lifter.liftDocument} without the closure, the structurer, the writer: what
 * {@code achates extract} writes for the static methods of the file, on its class path: the classes, and the pinned Kotlin stdlib
 * for kotlinc) and writes {@code <outDir>/<Name>.ir.json}: the canonical
 * document, or, when the tool fails, the lines {@code FAILURE <id>: <kind>} (the kind of L12's failures: the JVM's verifier, the
 * analysis, the frames). It prints {@code ok NAME ...} or {@code FAIL NAME ...}. A file fails when the author's lifter or Lift2 writes
 * other bytes than the product (the three readings of the text differ), when the kit's interpreter and the JVM differ on a lifted
 * method of the product's document, or when the product's emitter throws on the document, lists a method as deferred that this
 * judge's reading of decision "M3-T1c" item 3 does not, or emits a function that calls one it does not emit. The emitter's
 * {@code Funs.lean} goes to {@code <outDir>/<Name>.Funs.lean}. -Dinputs=N bounds the inputs per method of the JVM comparison
 * (default 200), -Dseed the seed. Since C2-T1zs the bound lines of a fixture's header are read (review/M3-T1a's
 * {@code tools/Bounds.java}, compiled beside this file): the JVM comparison draws each argument inside the range its method
 * states, both ends among them; a lifted method of an {@code ACCEPT} part whose parameter sizes an array allocation without a
 * bound fails its file, and such a parameter of any other method (a {@code REJECT} part, a helper program, a random program) is
 * drawn in {@code Bounds.DEFAULT}. Since
 * M6-flake8 the interpreter runs the document with what the pinned JVM allocates before a later count of a {@code multianewarray}
 * charged to its run ({@link #jvmFirst}), so that its bound on allocation skips that run as it skips the model's own.
 */
final class Judge {
    public static void main(String[] a) throws Exception {
        if (a.length > 0 && a[0].equals("fuzz")) {
            fuzz(a);
            return;
        }
        if (a.length > 0 && a[0].equals("arrays")) {
            arrays(a);
            return;
        }
        Path out = Path.of(a[0]);
        Files.createDirectories(out);
        String compilerEnv = System.getenv("COMPILER") != null ? System.getenv("COMPILER") : "javac";
        int fails = 0;
        for (int i = 1; i < a.length; i++) {
            Path src = Path.of(a[i]);
            String name = src.getFileName().toString().replaceFirst("\\.[a-z]+$", "");
            String text = Files.readString(src);
            Path dir;
            List<String> classes = new ArrayList<>();
            String compiler;
            try {
                if (a[i].endsWith(".java")) {
                    compiler = compilerEnv;
                    String cls = className(text, name);
                    dir = compiler.equals("ecj") ? Ecj.compile(cls, text) : Proto.compile(cls, text);
                    classes.add(cls);
                } else if (a[i].endsWith(".asm")) {
                    compiler = "assembler";
                    Map<String, byte[]> cs = achates.fixture.Assembler.assemble(text);
                    dir = Files.createTempDirectory("m3-t1c-asm");
                    for (Map.Entry<String, byte[]> e : cs.entrySet()) {
                        Path f = dir.resolve(e.getKey() + ".class");
                        Files.createDirectories(f.getParent());
                        Files.write(f, e.getValue());
                        classes.add(e.getKey().replace('/', '.'));
                    }
                    java.util.Collections.sort(classes);
                } else if (a[i].endsWith(".kt")) {
                    compiler = "kotlinc";
                    String lib = System.getenv("KOTLIN_LIB");
                    if (lib == null) {
                        System.out.println("skip " + name + " (no KOTLIN_LIB)");
                        continue;
                    }
                    dir = SpecCheck3.compileKotlin(src, lib, classes);
                } else {
                    System.out.println("FAIL " + name + ": not a .java, .asm or .kt file");
                    fails++;
                    continue;
                }
            } catch (Exception e) {
                System.out.println("FAIL " + name + ": does not compile: " + String.valueOf(e.getMessage()).lines().findFirst().orElse(""));
                fails++;
                continue;
            }
            header = Bounds.read(a[i], text, dir, classes);
            if (!judge(out, name, dir, classes, compiler, Long.getLong("seed", 7L), Integer.getInteger("inputs", 200), true)) {
                fails++;
            }
        }
        System.exit(fails == 0 ? 0 : 1);
    }

    /** The product's document for the static methods of {@code classes}, or the FAILURE lines; writes {@code <out>/<name>.ir.json} and the Lean. */
    /** C2-T1zs: the problems of the header's bounds of the file that {@link #judge} is called for next (Bounds.read); it takes them. */
    static List<String> header = List.of();

    static boolean judge(Path out, String name, Path dir, List<String> classes, String compiler, long seed, int limit, boolean emit) throws Exception {
        List<String> problems = new ArrayList<>(header);
        header = List.of();
        int replaced = Bounds.replaced;
        List<String> ids = entries(dir, classes);
        String product;
        Ir.Document doc = null;
        try {
            // the class path that achates extract gives (ExtractCommand, Compilers.classPath): the classes and, for kotlinc, the pinned
            // stdlib they were compiled against (SpecCheck3.compileKotlin). Since M4-T2a (4e37fa10) L29 recognizes Intrinsics by the
            // origin of its class file, a platform element; without the jar each Kotlin test for null is a call of an absent class.
            List<Path> path = compiler.equals("kotlinc") ? List.of(dir, Path.of(System.getenv("KOTLIN_LIB"), "kotlin-stdlib-2.4.20.jar")) : List.of(dir);
            doc = Lifter.liftDocument(ClassPath.of(path), ids, Ir.Compiler.valueOf(compiler), false, achates.structure.Structurer::structure);
            product = IrWriter.text(doc);
        } catch (LiftFailure e) {
            product = "FAILURE " + e.methodId() + ": " + kind(e.getMessage()) + "\n";
            if (out != null) {
                Files.writeString(out.resolve(name + ".failure.txt"), e.getMessage() + "\n"); // the whole message, for the reader; the pin is the line above
            }
        } catch (achates.structure.StructureFailure e) {
            product = "FAILURE structurer: " + e.getMessage() + "\n";
        } catch (RuntimeException | StackOverflowError e) {
            product = "FAILURE " + e + "\n";
            problems.add("the product throws " + e);
        }
        if (out != null) {
            Files.writeString(out.resolve(name + ".ir.json"), product);
        }
        String author;
        try {
            author = Json.write(Proto.pipeline(dir, classes, compiler, null).doc);
        } catch (Throwable t) {
            author = "FAILURE " + t + "\n";
        }
        String second;
        try {
            second = Json.write(Lift2Run.mine(dir, classes, compiler).doc);
        } catch (Throwable t) {
            second = "FAILURE " + t + "\n";
        }
        if (compiler.equals("kotlinc")) {   // M6-T1c owner update: the kit's documents get 6a's flags (withFacts)
            author = withFacts(author, dir, classes);
            second = withFacts(second, dir, classes);
        }
        if (out != null) {
            Files.writeString(out.resolve(name + ".author.json"), author);
            Files.writeString(out.resolve(name + ".lift2.json"), second);
        }
        boolean failure = product.startsWith("FAILURE");
        Set<String> later = new TreeSet<>();   // M4-T2a reviewer step: the records of M4, outside the kit's reading of M3 (m4Ids)
        if (!failure) {
            @SuppressWarnings("unchecked")
            Map<String, Object> pd = (Map<String, Object>) Json.parse(product);
            for (String other : List.of(author, second)) {
                if (other.startsWith("FAILURE")) continue;
                @SuppressWarnings("unchecked")
                Map<String, Object> od = (Map<String, Object>) Json.parse(other);
                later.addAll(m4Ids(od, pd, dir, classes));
            }
        }
        if (failure) {
            // L12: the kit's lifters fail where the product fails for its analysis or its frames (its FAILURE line names the method and the
            // kind; the kit's failure is its own exception). The JVM's verifier (A6) is the product's alone: the kit links no class, so a
            // class HotSpot rejects that no row refuses is a failure of the product and a document of the kit's, which is noted, not compared.
            if (product.contains("the JVM's verifier rejects the class") || product.contains("the class cannot be linked")) {
                System.out.println("note " + name + ": " + product.trim() + " (the kit runs no verifier: its documents are not compared)");
            } else {
                if (!author.startsWith("FAILURE")) {
                    problems.add("the product fails and the author's lifter does not: " + product.trim());
                }
                if (!second.startsWith("FAILURE")) {
                    problems.add("the product fails and the second lifter does not: " + product.trim());
                }
            }
        } else {
            if (author.startsWith("FAILURE") && scopedDiff(product, second, later) == null) {
                // a gap of the kit's author lifter (the aaload of an opaque array in a shape, say), not of the code under review: the second
                // lifter, written from the text alone, agrees with the product byte for byte, and the JVM judges the lifted methods below
                System.out.println("note " + name + ": the author's lifter of the kit cannot lift it (" + author.trim().replace("\n", " ") + "); the second lifter agrees with the product");
            } else if (scopedDiff(product, author, later) != null) {
                problems.add("the author's lifter writes other bytes (" + name + ".ir.json against " + name + ".author.json)" + scopedDiff(product, author, later));
            }
            if (scopedDiff(product, second, later) != null) {
                problems.add("the second lifter writes other bytes (" + name + ".ir.json against " + name + ".lift2.json)" + scopedDiff(product, second, later));
            }
            if (!later.isEmpty()) System.out.println("note " + name + ": " + later.size() + " record(s) of M4, outside the kit's reading of M3 (M4-T2a reviewer step): " + later);
        }
        int lifted = 0;
        int refused = 0;
        Harness.Result c = null;
        if (doc != null) {
            Set<String> liftedIds = new HashSet<>();
            for (Ir.Method m : doc.methods()) {
                if (m instanceof Ir.Lifted && later.contains(m.id())) lifted++;   // M4-T2a: lifted, and not the kit's interpreter's (M3) to run
                else if (m instanceof Ir.Lifted) {
                    liftedIds.add(m.id());
                    lifted++;
                } else {
                    refused++;
                }
            }
            if (!liftedIds.isEmpty() && limit > 0) {
                try {
                    @SuppressWarnings("unchecked")
                    Map<String, Object> parsed = (Map<String, Object>) Json.parse(product);
                    // C2-T1zs: real sizes. A parameter that sizes an allocation states a bound; with one missing, no method of the file runs on the JVM.
                    List<String> unbounded = Bounds.unbounded(parsed, liftedIds);
                    problems.addAll(unbounded);
                    if (unbounded.isEmpty()) {
                        int asked = Bounds.calls;
                        c = Harness.compare(dir, classes, jvmFirst(parsed, problems), liftedIds, seed, limit);   // M6-flake8: jvmFirst
                        problems.addAll(c.problems);
                        if (Bounds.calls - asked != liftedIds.size()) {
                            problems.add("bounds: the harness asked for the bounds of " + (Bounds.calls - asked) + " of " + liftedIds.size()
                                + " lifted methods: the kit's Harness.java was compiled without review/M3-T1a's tools/bounded-kit.sh");
                        }
                    }
                } catch (Throwable t) {
                    problems.add("harness: " + t);
                }
            }
            if (emit) {
                problems.addAll(emitted(out, name, doc));
            }
        }
        String line = name + " lifted=" + lifted + " refused=" + refused + (failure ? " " + product.trim() : "") + (c == null ? "" : " " + c.summary() + " bounded=" + (Bounds.replaced - replaced));
        if (problems.isEmpty()) {
            System.out.println("ok   " + line);
            return true;
        }
        System.out.println("FAIL " + line);
        for (String p : problems) {
            System.out.println("     " + p);
        }
        return false;
    }

    // ------------------------------------------------------------------ the scope of the kit's readings since M4 (M4-T2a reviewer step)

    /** The instructions that M4 translates where L31 to L38 say (and refuses by rows of its own where they do not), which the kit (M3) refuses as UNSUPPORTED_INSN. */
    static final Set<String> M4_INSNS = Set.of("new", "getfield", "putfield", "invokevirtual", "invokespecial", "invokeinterface", "athrow", "checkcast", "if_acmpeq", "if_acmpne", "putstatic");
    /** The four reason codes M4 gives the lifter (section 7: L34, L37, L38). */
    static final Set<String> M4_CODES = Set.of("IDENTITY", "MUTABLE_STATIC", "STATIC_ARRAY_WRITE", "UNRESOLVED_DISPATCH");

    /**
     * The records of the product's document that are M4's and not the kit's (a reading of M3), as M2-T1a/tools/M4Scope says it for the M2 readings:
     * a record the kit refuses for an instruction of M4, for the class type of an analysed class, for UNKNOWN_EXTERNAL of a callee whose descriptor has
     * an array, a narrow type or V (M3 gave such a call no model; M4's L19 links it where its narrow arguments are in range, 3.2.3), or for L19's row of
     * a Z parameter (UNSUPPORTED_INSN:invokestatic, in a method with such a call); a record the product lifts with M4's content (a class type, a node of
     * M4, a call that M3's V-CALL-1 does not take) or refuses with a row of M4 (its four codes, an instruction of M4, an analysed class type, or
     * UNKNOWN_EXTERNAL of a callee of such a descriptor: a narrow argument that 3.2.3 does not show in range); and, up the calls, a record refused by
     * either for UNKNOWN_EXTERNAL of those alone. These are the M4 readers' (review/M4-T1a, M4-T1c, M4-T2a); every other record must be the same bytes.
     */
    static Set<String> m4Ids(Map<String, Object> kit, Map<String, Object> product, Path dir, List<String> classes) throws Exception {
        Set<String> analysed = new HashSet<>();
        for (String c : classes) analysed.add(c.replace('.', '/'));
        Set<String> out = new TreeSet<>();
        List<Map<String, Object>> refused = new ArrayList<>();
        for (Object x : Json.l(kit.get("methods"))) {
            Map<String, Object> rec = Json.m(x);
            if (!rec.containsKey("refused")) continue;
            refused.add(rec);
            String id = (String) rec.get("id");
            for (Object r : Json.l(rec.get("refused"))) {
                Map<String, Object> m = Json.m(r);
                Object code = m.get("code"), d = m.get("detail");
                if ("UNSUPPORTED_INSN".equals(code) && M4_INSNS.contains(d)) out.add(id);
                if ("UNSUPPORTED_TYPE".equals(code) && d instanceof String s && analysedType(s, analysed)) out.add(id);
                if ("UNKNOWN_EXTERNAL".equals(code) && d instanceof String s && widened(s)) out.add(id);
                if ("UNSUPPORTED_INSN".equals(code) && "invokestatic".equals(d) && zParamCall(dir, id)) out.add(id);
            }
        }
        Map<String, String> liftedText = new java.util.HashMap<>();   // the product's lifted records: a caller of a record of M4 is one too (the kit's interpreter runs callees)
        for (Object x : Json.l(product.get("methods"))) {
            Map<String, Object> rec = Json.m(x);
            String id = (String) rec.get("id");
            if (!rec.containsKey("refused")) {
                StringBuilder sb = new StringBuilder();
                Json.compact(sb, rec);
                liftedText.put(id, sb.toString());
                if (m4Content(sb.toString())) out.add(id);
                continue;
            }
            refused.add(rec);
            for (Object r : Json.l(rec.get("refused"))) {
                Map<String, Object> m = Json.m(r);
                Object code = m.get("code"), d = m.get("detail");
                if (M4_CODES.contains(code) || ("UNSUPPORTED_INSN".equals(code) && M4_INSNS.contains(d))) out.add(id);
                if ("UNSUPPORTED_TYPE".equals(code) && d instanceof String s && analysedType(s, analysed)) out.add(id);
                if ("UNKNOWN_EXTERNAL".equals(code) && d instanceof String s && widened(s)) out.add(id);
            }
        }
        boolean changed = true;
        while (changed) {
            changed = false;
            for (Map<String, Object> rec : refused) {
                String id = (String) rec.get("id");
                if (out.contains(id)) continue;
                boolean only = true, names = false;
                for (Object r : Json.l(rec.get("refused"))) {
                    Map<String, Object> m = Json.m(r);
                    if (!"UNKNOWN_EXTERNAL".equals(m.get("code"))) only = false;
                    else if (out.contains(m.get("detail"))) names = true;
                }
                if (only && names) { out.add(id); changed = true; }
            }
            for (var e : liftedText.entrySet()) {
                if (out.contains(e.getKey())) continue;
                for (String t : out) if (e.getValue().contains("\"target\":\"" + t + "\"")) { out.add(e.getKey()); changed = true; break; }
            }
        }
        return out;
    }

    static boolean analysedType(String d, Set<String> analysed) {
        return d.startsWith("L") && d.endsWith(";") && analysed.contains(d.substring(1, d.length() - 1));
    }

    /** A callee id whose descriptor has a parameter outside I and J, or a return outside I, J and Z: a call M3's L19 gave no model, M4's links where it can. */
    static boolean widened(String calleeId) {
        int i = calleeId.indexOf('(');
        if (i < 0) return false;
        String desc = calleeId.substring(i);
        for (org.objectweb.asm.Type t : org.objectweb.asm.Type.getArgumentTypes(desc)) if (!t.getDescriptor().equals("I") && !t.getDescriptor().equals("J")) return true;
        String ret = org.objectweb.asm.Type.getReturnType(desc).getDescriptor();
        return !ret.equals("I") && !ret.equals("J") && !ret.equals("Z");
    }

    /** The method has an invokestatic of a callee with a Z parameter (L19's row of M3, which M4 replaces by its linking (d)). */
    static boolean zParamCall(Path dir, String id) throws Exception {
        String cls = id.substring(0, id.indexOf('#')), rest = id.substring(id.indexOf('#') + 1);
        Path f = dir.resolve(cls.replace('.', '/') + ".class");
        if (!Files.isRegularFile(f)) return false;
        ClassNode cn = new ClassNode();
        new ClassReader(Files.readAllBytes(f)).accept(cn, 0);
        for (MethodNode mn : cn.methods) {
            if (!(mn.name + mn.desc).equals(rest)) continue;
            for (var n : mn.instructions) {
                if (n instanceof org.objectweb.asm.tree.MethodInsnNode mi && n.getOpcode() == Opcodes.INVOKESTATIC && !mi.name.startsWith("<")
                        && java.util.Arrays.stream(org.objectweb.asm.Type.getArgumentTypes(mi.desc)).anyMatch(t -> t.getDescriptor().equals("Z"))) return true;
            }
        }
        return false;
    }

    /** A lifted record (compact JSON) with content of M4: a class type, a node of M4, or a call whose target M3's V-CALL-1 does not take. */
    static boolean m4Content(String t) {
        for (String w : List.of("\"type\":\"L", "\"k\":\"field\"", "\"k\":\"new\"", "\"k\":\"throw\"", "\"dispatch\":")) if (t.contains(w)) return true;
        int i = 0;
        while ((i = t.indexOf("\"target\":\"", i)) >= 0) {
            int s = i + 10, e = t.indexOf('"', s);
            if (widened(t.substring(s, e))) return true;
            i = e;
        }
        return false;
    }

    /** {@code product} against {@code other} record by record, the records of {@code later} left out (and an UNKNOWN_EXTERNAL of one of them in a record both refuse): null when the rest is the same bytes. */
    static String scopedDiff(String product, String other, Set<String> later) {
        if (product.equals(other)) return null;
        if (later.isEmpty() || other.startsWith("FAILURE")) return firstDiff(product, other);
        @SuppressWarnings("unchecked")
        Map<String, Object> pd = (Map<String, Object>) Json.parse(product);
        @SuppressWarnings("unchecked")
        Map<String, Object> od = (Map<String, Object>) Json.parse(other);
        Map<String, Map<String, Object>> a = new java.util.LinkedHashMap<>(), b = new java.util.LinkedHashMap<>();
        for (Object x : Json.l(pd.get("methods"))) a.put((String) Json.m(x).get("id"), Json.m(x));
        for (Object x : Json.l(od.get("methods"))) b.put((String) Json.m(x).get("id"), Json.m(x));
        if (!a.keySet().equals(b.keySet())) return ": the ids differ: " + a.keySet() + " against " + b.keySet();
        for (String id : a.keySet()) {
            if (later.contains(id)) continue;
            Map<String, Object> x = a.get(id), y = b.get(id);
            if (x.containsKey("refused") && y.containsKey("refused")) { x = withoutLater(x, later); y = withoutLater(y, later); }
            String tx = one(x), ty = one(y);
            if (!tx.equals(ty)) return " (record " + id + ")" + firstDiff(tx, ty);
        }
        return null;
    }

    static Map<String, Object> withoutLater(Map<String, Object> rec, Set<String> later) {
        Map<String, Object> out = new java.util.LinkedHashMap<>(rec);
        List<Object> kept = new ArrayList<>();
        for (Object r : Json.l(rec.get("refused"))) if (!("UNKNOWN_EXTERNAL".equals(Json.m(r).get("code")) && later.contains(Json.m(r).get("detail")))) kept.add(r);
        out.put("refused", kept);
        return out;
    }

    static String one(Map<String, Object> rec) {
        Map<String, Object> doc = new java.util.LinkedHashMap<>();
        doc.put("schema", "achates-ir/0.1");
        doc.put("methods", new ArrayList<Object>(List.of(rec)));
        return Json.write(doc);
    }

    /** The static methods with code of the classes, in class-file order: the entries of a fixture's implicit entry, without the synthetic ones. */
    static List<String> entries(Path dir, List<String> classes) throws Exception {
        List<String> ids = new ArrayList<>();
        for (String cname : classes) {
            ClassNode cn = new ClassNode();
            new ClassReader(Files.readAllBytes(dir.resolve(cname.replace('.', '/') + ".class"))).accept(cn, 0);
            for (MethodNode mn : cn.methods) {
                if ((mn.access & Opcodes.ACC_STATIC) == 0 || mn.name.equals("<clinit>") || (mn.access & Opcodes.ACC_SYNTHETIC) != 0 || mn.instructions.size() == 0) {
                    continue;
                }
                ids.add(cname + "#" + mn.name + mn.desc);
            }
        }
        return ids;
    }

    /** The kind of a LiftFailure, by L12: the verifier, the link, the analysis, the frames, or the message itself. */
    static String kind(String message) {
        if (message.contains("does not verify on this JVM")) {
            return "the JVM's verifier rejects the class";
        }
        if (message.contains("cannot be linked on this JVM")) {
            return "the class cannot be linked";
        }
        if (message.contains("the method does not verify")) {
            return "the analysis throws";
        }
        if (message.contains("StackMapTable")) {
            return "the frames disagree with the analysis";
        }
        return message.substring(message.indexOf(": ") + 2);
    }

    /**
     * M6-T1c owner update. The kit reads M3's text, which has no flags; docs/ir-spec.md 6a (KN1 to KN3, KN5) has the lifter write each analysed
     * kotlinc class's metadata facts into its document. A kit's document gets those facts here, from main's reader (achates.kotlin.MetadataFacts,
     * M6-T1b's, read as review/M6-T1c's Dump1c reads it) and placed by this judge: a method fact's values onto its IR parameters in descriptor
     * order after a leading `this`, its result onto `ret`, a field fact onto the class record's field. Only a true flag is set (KN3); nothing
     * else of the document changes, so the kit's bytes still say everything else, and the flags are compared with the product's.
     */
    @SuppressWarnings("unchecked")
    static String withFacts(String json, Path dir, List<String> classes) throws Exception {
        if (json.startsWith("FAILURE")) return json;
        Map<String, Object> doc = (Map<String, Object>) Json.parse(json);
        Map<String, achates.kotlin.MetadataFacts> facts = new java.util.HashMap<>();
        for (String c : classes) {
            ClassNode cn = new ClassNode();
            new ClassReader(Files.readAllBytes(dir.resolve(c.replace('.', '/') + ".class"))).accept(cn, ClassReader.SKIP_CODE | ClassReader.SKIP_FRAMES);
            facts.put(c.replace('/', '.'), achates.kotlin.MetadataFacts.read(cn, Ir.Compiler.kotlinc));
        }
        for (Object o : (List<Object>) doc.get("methods")) {
            Map<String, Object> m = (Map<String, Object>) o;
            if (m.containsKey("refused")) continue;
            String id = (String) m.get("id");
            int h = id.indexOf('#'), q = id.indexOf('(', h);
            achates.kotlin.MetadataFacts f = facts.get(id.substring(0, h));
            if (f == null) continue;
            var mf = f.method(id.substring(h + 1, q), id.substring(q));
            if (mf.isEmpty()) continue;
            List<Object> params = (List<Object>) m.get("params");
            int off = !params.isEmpty() && "this".equals(((Map<String, Object>) params.get(0)).get("name")) ? 1 : 0;
            for (int i = 0; i < mf.get().parameters().size(); i++) flag((Map<String, Object>) params.get(off + i), mf.get().parameters().get(i));
            flag((Map<String, Object>) m.get("ret"), mf.get().result());
        }
        Object cs = doc.get("classes");
        if (cs != null) for (Object o : (List<Object>) cs) {
            Map<String, Object> c = (Map<String, Object>) o;
            achates.kotlin.MetadataFacts f = facts.get((String) c.get("name"));
            if (f == null) continue;
            for (Object x : (List<Object>) c.get("fields")) {
                Map<String, Object> fd = (Map<String, Object>) x;
                f.field((String) fd.get("name"), (String) fd.get("type")).ifPresent(fl -> flag(fd, fl));
            }
        }
        return Json.write(doc);
    }

    static void flag(Map<String, Object> slot, achates.kotlin.MetadataFacts.Flags fl) {
        if (fl.nullable()) slot.put("nullable", Boolean.TRUE);
        if (fl.unsigned()) slot.put("unsigned", Boolean.TRUE);
    }

    static String firstDiff(String a, String b) {
        String[] la = a.split("\n");
        String[] lb = b.split("\n");
        for (int i = 0; i < Math.max(la.length, lb.length); i++) {
            String x = i < la.length ? la[i] : "<end>";
            String y = i < lb.length ? lb[i] : "<end>";
            if (!x.equals(y)) {
                return ": line " + (i + 1) + ": product `" + cut(x) + "` other `" + cut(y) + "`";
            }
        }
        return "";
    }

    private static String cut(String s) {
        return s.length() > 160 ? s.substring(0, 160) + "..." : s;
    }

    // ------------------------------------------------------------------ the emitter's interim (decision "M3-T1c" item 3)

    /**
     * The product's emitter on the document: it must not throw, every lifted method is emitted or listed as rejected by the checker with
     * at least one reason (M3-T4b: {@code Deferred} is gone, the emitter writes every method the checker accepts, docs/naming.md "Arrays,
     * narrow types and the checker (M3)"), every refused method is listed as the lifter's with its reasons, no method is listed twice or
     * both emitted and listed, and every call of an emitted method names an emitted method. Writes {@code <out>/<name>.Funs.lean}.
     */
    static List<String> emitted(Path out, String name, Ir.Document doc) throws Exception {
        List<String> problems = new ArrayList<>();
        achates.emit.Emitted e;
        try {
            e = achates.emit.LeanEmitter.emit(doc);
        } catch (achates.emit.EmitException ex) {
            problems.add("the emitter refuses the document: " + ex.getMessage());
            return problems;
        } catch (RuntimeException | StackOverflowError ex) {
            problems.add("the emitter throws " + ex);
            return problems;
        }
        if (out != null) {
            String funs = e.files().get("Funs.lean");
            if (funs != null) {
                Files.writeString(out.resolve(name + ".Funs.lean"), funs);
            }
        }
        Set<String> emitted = new TreeSet<>();
        for (achates.emit.Emitted.Method m : e.methods()) {
            emitted.add(m.id());
        }
        Set<String> rejected = new TreeSet<>();   // by the checker (Emitted.Source.CHECKER), each with a reason of docs/ownership.md section 7
        Set<String> refused = new TreeSet<>();    // by the lifter (Emitted.Source.LIFTER), each with its reasons (V-RSN-1)
        for (achates.emit.Emitted.NotEmitted n : e.notEmitted()) {
            Set<String> into = n.source() == achates.emit.Emitted.Source.CHECKER ? rejected : refused;
            if (!into.add(n.id())) {
                problems.add("listed twice as not emitted: " + n.id());
            }
            if (n.reasons().isEmpty()) {
                problems.add("listed as not emitted by the " + n.source() + " with no reason: " + n.id());
            }
            if (emitted.contains(n.id())) {
                problems.add("both emitted and listed as not emitted: " + n.id());
            }
        }
        for (Ir.Method m : doc.methods()) {
            if (m instanceof Ir.Refused r) {
                if (!refused.contains(r.id())) {
                    problems.add("a refused method is not listed as the lifter's by the emitter: " + r.id());
                }
                if (rejected.contains(r.id())) {
                    problems.add("a refused method is listed as the checker's: " + r.id());
                }
            } else if (!emitted.contains(m.id()) && !rejected.contains(m.id())) {
                problems.add("a lifted method is neither emitted nor rejected by the checker: " + m.id());
            } else if (emitted.contains(m.id())) {
                for (String target : calls((Ir.Lifted) m)) {
                    if (!emitted.contains(target)) {
                        problems.add("the emitted " + m.id() + " calls " + target + ", which is not emitted");
                    }
                }
            }
        }
        return problems;
    }

    /** Decision "M3-T1c" item 3: a lifted method that uses a type outside I, J and Z at the boundary, or a node of M3, and the callers of one, up the calls. */
    static Set<String> deferredByTheDecision(Ir.Document doc) {
        Set<String> out = new TreeSet<>();
        List<Ir.Lifted> lifted = new ArrayList<>();
        for (Ir.Method m : doc.methods()) {
            if (m instanceof Ir.Lifted l) {
                lifted.add(l);
                if (usesM3(l)) {
                    out.add(l.id());
                }
            }
        }
        boolean changed = true;
        while (changed) {
            changed = false;
            for (Ir.Lifted l : lifted) {
                if (!out.contains(l.id())) {
                    for (String t : calls(l)) {
                        if (out.contains(t)) {
                            out.add(l.id());
                            changed = true;
                            break;
                        }
                    }
                }
            }
        }
        return out;
    }

    private static boolean plain(Ir.Type t) {
        return t == Ir.Type.I || t == Ir.Type.J;
    }

    static boolean usesM3(Ir.Lifted m) {
        for (Ir.Param p : m.params()) {
            if (!plain(p.type()) && p.type() != Ir.Type.Z) {
                return true;
            }
        }
        if (!plain(m.ret().type()) && m.ret().type() != Ir.Type.Z) {
            return true;
        }
        for (Ir.Local l : m.locals()) {
            if (!plain(l.type())) {
                return true;
            }
        }
        // Every local is I or J and the signature is M2's: the only M3 things left are nodes. Look at the text of the record: the kinds and
        // ops of M3 are words that no M2 document holds (the writer's spelling, section 9).
        String text = IrWriter.text(new Ir.Document(List.of(m)));
        for (String word : new String[] {"\"k\":\"elem\"", "\"k\":\"alen\"", "\"k\":\"newarray\"", "\"k\":\"multianewarray\"", "\"k\":\"nullcmp\"",
            "\"k\":\"store\"", "\"k\":\"check.nonnull\"", "\"k\":\"check.index\"", "\"k\":\"check.newsize\"",
            "\"op\":\"i2b\"", "\"op\":\"i2s\"", "\"op\":\"i2c\"", "\"op\":\"ofByte\"", "\"op\":\"ofShort\"", "\"op\":\"ofChar\"", "\"op\":\"toByte\"",
            "\"op\":\"toShort\"", "\"op\":\"toChar\"",
            "\"k\":\"test\"", "\"narrow\":true"}) {   // M6-T4b reviewer step: a tag test (3.2.4) and a narrowing (3.3) are M6's, outside this M2 reading
            if (text.contains(word)) {
                return true;
            }
        }
        // a return with no value: the record of a V method, already caught by the return type
        return false;
    }

    /** The targets of every call of the method, in its body and its outlines. */
    static Set<String> calls(Ir.Lifted m) {
        Set<String> out = new TreeSet<>();
        Deque<Ir.Code> todo = new ArrayDeque<>(m.code());
        m.outlines().forEach(o -> todo.addAll(o.body()));
        while (!todo.isEmpty()) {
            switch (todo.pop()) {
                case Ir.CallStmt k -> out.add(k.call().target());
                case Ir.AssignCall k -> out.add(k.call().target());
                case Ir.If i -> {
                    todo.addAll(i.then());
                    todo.addAll(i.els());
                }
                case Ir.Switch sw -> {
                    sw.cases().forEach(k -> todo.addAll(k.body()));
                    todo.addAll(sw.dflt());
                }
                case Ir.Loop l -> todo.addAll(l.body());
                case Ir.Block b -> todo.addAll(b.body());
                default -> { }
            }
        }
        return out;
    }

    // ------------------------------------------------------------------ M6-flake8: what the JVM allocates before it tests a later count

    /** The local that holds the charge's arrays: a name that no lifter writes. */
    static final String JVM_FIRST = "rv$jvmFirst";

    /**
     * The document that the kit's interpreter runs against the JVM, with the JVM's first allocations charged to the model's run.
     * For counts (n1, ..., nk) with a later count negative, the text throws {@code NegativeArraySizeException} at the checks with
     * nothing allocated. The pinned JVM allocates the outer array of n1 first, and, while the counts are positive, row 0 of each
     * dimension below it, then throws (docs/ir-spec.md section 5, rule 8, "Why every count is checked first"; A9).
     * For (49899440, -5, z) that is 49,899,440 references: a run whose cost and whose end are the host's (OutOfMemoryError on a
     * small heap). The kit's interpreter already skips a run that allocates more than its bound ({@code Interp.maxAlloc}, 2^22
     * elements), so the JVM runs no such allocation, but here the model allocates nothing.
     *
     * <p>Right after the first count's check this copy adds an {@code if} on the OR of the later counts. When one of them is
     * negative, its arms allocate fresh {@code int[]} arrays of the JVM's first lengths into a local of their own. The interpreter's
     * bound then skips such a run before the JVM runs it (counted as a model skip). Otherwise the run throws at the next check, as
     * before. When no later count is negative the copy runs one more statement and nothing else. A site that is not the text's
     * shape (its k checks in the order of the counts, then the allocation, in one array: rule 8) is not charged, and is a problem
     * in {@code problems}: rule 8 says that the instruction becomes those statements and no others.
     */
    static Map<String, Object> jvmFirst(Map<String, Object> doc, List<String> problems) {
        for (Object o : Json.l(doc.get("methods"))) {
            Map<String, Object> m = Json.m(o);
            if (!m.containsKey("refused") && jvmFirstIn(m, (String) m.get("id"), problems)) {
                List<Object> locals = m.get("locals") == null ? new ArrayList<>() : Json.l(m.get("locals"));
                locals.add(Json.o("name", JVM_FIRST, "type", "[I"));
                m.put("locals", locals);
            }
        }
        return doc;
    }

    /** Charges every site of the text's shape under {@code node} (bodies, arms, outlines); true when it charged one. */
    private static boolean jvmFirstIn(Object node, String id, List<String> problems) {
        boolean charged = false;
        if (node instanceof Map<?, ?> map) {
            for (Object v : map.values()) charged |= jvmFirstIn(v, id, problems);
            return charged;
        }
        if (!(node instanceof List<?>)) return false;
        List<Object> list = Json.l(node);
        for (Object v : list) charged |= jvmFirstIn(v, id, problems);
        for (int a = 0; a < list.size(); a++) {
            if (!(list.get(a) instanceof Map<?, ?> s) || !"assign".equals(s.get("k")) || !(s.get("value") instanceof Map<?, ?> v)
                || !"multianewarray".equals(v.get("k"))) continue;
            List<Object> counts = Json.l(v.get("lengths"));
            int k = counts.size();
            boolean shape = k >= 2 && a >= k;
            for (int i = 0; shape && i < k; i++) {
                shape = list.get(a - k + i) instanceof Map<?, ?> c && "check.newsize".equals(c.get("k")) && counts.get(i).equals(c.get("length"));
            }
            if (!shape) {
                problems.add(id + ": a multianewarray of " + k + " counts that is not its checks then the allocation (docs/ir-spec.md section 5, rule 8): "
                    + "the JVM comparison cannot charge what the JVM allocates before a later count (M6-flake8)");
                continue;
            }
            List<Object> arms = Json.a(charge(counts.get(0)));
            arms.addAll(rows(counts, 1));
            Object later = counts.get(k - 1);
            for (int i = k - 2; i >= 1; i--) later = Json.o("k", "binop", "op", "ior", "left", counts.get(i), "right", later);
            list.add(a - k + 1, Json.o("k", "if", "cond", cmp("icmplt", later, 0), "then", arms, "else", Json.a(), "line", s.get("line")));
            a++;
            charged = true;
        }
        return charged;
    }

    /** Row 0 of count i's dimension, which the JVM allocates when count i - 1 is positive and count i is not negative; then the next. */
    private static List<Object> rows(List<Object> counts, int i) {
        if (i >= counts.size() - 1) return Json.a();
        List<Object> inner = Json.a(charge(counts.get(i)));
        inner.addAll(rows(counts, i + 1));
        Map<String, Object> notNegative = Json.o("k", "if", "cond", cmp("icmpge", counts.get(i), 0), "then", inner, "else", Json.a());
        return Json.a(Json.o("k", "if", "cond", cmp("icmpgt", counts.get(i - 1), 0), "then", Json.a(notNegative), "else", Json.a()));
    }

    private static Map<String, Object> charge(Object count) {
        return Json.o("k", "assign", "local", JVM_FIRST, "value", Json.o("k", "newarray", "type", "[I", "length", count));
    }

    private static Map<String, Object> cmp(String op, Object left, int right) {
        return Json.o("k", "cmp", "op", op, "left", left, "right", Json.o("k", "const", "type", "I", "value", String.valueOf(right)));
    }

    // ------------------------------------------------------------------ random programs

    /** {@code fuzz <outDir> <seed0> <classes> <methods>}: the kit's generator of random verifiable bytecode (Lift2Fuzz.G), each class judged as a file is. */
    static void fuzz(String[] a) throws Exception {
        Path out = Path.of(a[1]);
        Files.createDirectories(out);
        long seed0 = Long.parseLong(a[2]);
        int classes = Integer.parseInt(a[3]);
        int methods = Integer.parseInt(a[4]);
        int limit = Integer.getInteger("inputs", 30);
        int fails = 0;
        int unverified = 0;
        int generatorFails = 0;
        int judged = 0;
        for (int k = 0; k < classes; k++) {
            long seed = seed0 + k;
            Path dir;
            try {
                Lift2Fuzz.G g = new Lift2Fuzz.G(seed);
                g.helpers();
                for (int m = 0; m < methods; m++) {
                    g.method("m" + m, true);
                }
                dir = g.asm.done();
            } catch (RuntimeException e) {
                generatorFails++;
                continue;
            }
            if (!Lift2Fuzz.verifies(dir)) {
                unverified++;
                continue;
            }
            judged++;
            if (!judge(fails < 5 ? out : null, "seed" + seed, dir, List.of("p.A"), "assembler", seed, limit, true)) {
                fails++;
            }
        }
        System.out.println("fuzz: " + judged + " classes judged, " + unverified + " not verifiable (skipped), " + generatorFails + " generator failures, " + fails + " failed");
        System.exit(fails == 0 ? 0 : 1);
    }

    /** {@code arrays <outDir> <seed0> <programs> <methods>}: the kit's random Java over arrays, narrow types and null (GenArr), under javac or (COMPILER=ecj) ECJ. */
    static void arrays(String[] a) throws Exception {
        Path out = Path.of(a[1]);
        Files.createDirectories(out);
        long seed0 = Long.parseLong(a[2]);
        int programs = Integer.parseInt(a[3]);
        int methods = Integer.parseInt(a[4]);
        int limit = Integer.getInteger("inputs", 40);
        String compiler = System.getenv("COMPILER") != null ? System.getenv("COMPILER") : "javac";
        int fails = 0;
        int skipped = 0;
        int judged = 0;
        for (int k = 0; k < programs; k++) {
            long seed = seed0 + k;
            String src = new GenArr(seed).program(methods);
            Path dir;
            try {
                dir = compiler.equals("ecj") ? Ecj.compile("p.A", src) : Proto.compile("p.A", src);
            } catch (java.io.IOException e) {
                skipped++;
                continue;
            }
            judged++;
            if (!judge(fails < 5 ? out : null, compiler + "-seed" + seed, dir, List.of("p.A"), compiler, seed, limit, true)) {
                fails++;
                if (fails <= 5) {
                    Files.writeString(out.resolve(compiler + "-seed" + seed + ".java"), src);
                }
            }
        }
        System.out.println("arrays " + compiler + ": " + judged + " programs judged, " + skipped + " did not compile (skipped), " + fails + " failed");
        System.exit(fails == 0 ? 0 : 1);
    }

    /** The class a Java file declares: its package (if any) and the file's stem. */
    static String className(String source, String stem) {
        java.util.regex.Matcher m = java.util.regex.Pattern.compile("(?m)^package\\s+([A-Za-z0-9_.]+)\\s*;").matcher(source);
        return m.find() ? m.group(1) + "." + stem : stem;
    }
}
