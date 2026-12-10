import achates.ir.Ir;
import achates.ir.IrWriter;
import achates.lift.BlockForm;
import achates.lift.ClassPath;
import achates.lift.Lifter;
import achates.structure.Structurer;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.lang.reflect.Modifier;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.Deque;
import java.util.HashMap;
import java.util.HashSet;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.TreeSet;
import java.util.function.Function;
import org.objectweb.asm.ClassReader;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.MethodVisitor;
import org.objectweb.asm.Opcodes;
import org.objectweb.asm.tree.AbstractInsnNode;
import org.objectweb.asm.tree.ClassNode;
import org.objectweb.asm.tree.MethodInsnNode;
import org.objectweb.asm.tree.MethodNode;

/**
 * Reviewer's driver for the M2-T1e review (static calls, the closure and {@code UNKNOWN_EXTERNAL}: docs/ir-spec.md L19, 7.1,
 * section 5 rule 5, section 7 step 4).
 *
 * <pre>
 *   java Linked doc asm  <X.asm>  <tmp> [<expected.ir.json>] [primary]   assemble (M2-T1a's Shapes); the entries are every static method
 *   java Linked doc java <X.java> <tmp> [<expected.ir.json>] [primary]   with code of every class of the file (with `primary`: those of the
 *                                                                        primary class, and no closure); lift the run with the trusted
 *                                                                        Lifter.liftDocument (the structurer as its callback) and compare,
 *                                                                        byte for byte, with the expected document when given and with the
 *                                                                        document of this review's second reading (Relift2's steps 1 to 3,
 *                                                                        then 7.1 with L19's linking, read from the text); validate under
 *                                                                        Spec2; run section 4 against the JVM (M2-T1a's Spec2.compare, the
 *                                                                        header's bounds; -Dinputs=N inputs a method, 300 by default: the
 *                                                                        gate runs fewer, M2-T13); and, for every entry, run the method on
 *                                                                        the JVM to see whether it links: a modeled method must link
 *   java Linked print asm|java <file> <tmp> [primary]                   the second reading's document (for writing expected/)
 *   java Linked itf <tmp>                                                classes built with ASM for what no listing can say (an
 *                                                                        InterfaceMethodref, a class that is not public, a native callee):
 *                                                                        the trusted verdict against the JVM's linking, case by case
 *   java Linked scoped asm|java <file> <tmp> <document>...               the second reading against given documents (planted copies of
 *                                                                        expected/), with doc's scoped comparison (M5-T2c step 4d)
 * </pre>
 * Exit 0 when everything passes. Review evidence, not a tool. The trusted code is reached only through its public entries
 * ({@code Lifter.liftDocument}, {@code Lifter.liftBlocks}, {@code BlockForm}, {@code Structurer::structure}, {@code IrWriter.text});
 * nothing of the lifter's or the structurer's tests is used.
 */
public final class Linked {
    static int fails = 0, oks = 0;
    /** Inputs a method in the comparison of section 4 with the JVM: {@code -Dinputs=N} (the gate runs fewer, M2-T13), 300 otherwise. */
    static final int INPUTS = Integer.getInteger("inputs", 300);

    static void fail(String m) { System.out.println("FAIL " + m); fails++; }
    static void ok(String m) { System.out.println("ok   " + m); oks++; }
    static void note(String m) { System.out.println("note " + m); }

    public static void main(String[] a) throws Exception {
        switch (a[0]) {
            case "doc" -> {
                Input in = Input.read(a[1], Path.of(a[2]), Path.of(a[3]));
                Path expected = a.length > 4 && !a[4].equals("primary") ? Path.of(a[4]) : null;
                boolean primary = a.length > 4 && a[a.length - 1].equals("primary");
                doc(in, Path.of(a[3]), expected, primary);
            }
            case "print" -> {
                Input in = Input.read(a[1], Path.of(a[2]), Path.of(a[3]));
                boolean primary = a.length > 4 && a[4].equals("primary");
                List<String> ids = primary ? in.primaryIds() : runSet(in.classes, in.allIds(), true);
                System.out.print(second(in.classes, ids, in.compiler));
                System.exit(0);
            }
            case "itf" -> itf(Path.of(a[1]));
            case "scoped" -> {   // M5-T2c step 4d: scoped asm|java <file> <tmp> <document>...: the second reading against given documents (planted copies), as doc compares them
                Input in = Input.read(a[1], Path.of(a[2]), Path.of(a[3]));
                String other = second(in.classes(), runSet(in.classes(), in.allIds(), true), in.compiler());
                for (int i = 4; i < a.length; i++) {
                    String got = Files.readString(Path.of(a[i]), StandardCharsets.UTF_8);
                    String why = compareScoped(other, got, m3Ids(other, got, in.classes()), in.classes());
                    if (why == null) ok(in.name() + ": the second reading accepts " + Path.of(a[i]).getFileName());
                    else fail(in.name() + ": the second reading differs from " + Path.of(a[i]).getFileName() + " at " + why);
                }
            }
            case "validate" -> {   // M3-T1c: Spec2's rules (sections 10 and 10a) on the records of M2 of a document; the records of M3 (by their content) are the M3 validator's
                String text = Files.readString(Path.of(a[1]), StandardCharsets.UTF_8);
                Set<String> m3 = m3ByContent(text);
                if (m3.size() == Spec2.l(Spec2.m(Spec2.Json.parse(text)).get("methods")).size()) { System.out.println("every record is M3's: Spec2 not asked"); System.exit(0); }
                for (String e : Spec2.Validator.validate(m3.isEmpty() ? text : stripped(text, m3))) System.out.println(e);
                System.exit(0);
            }
            default -> throw new IllegalArgumentException("doc | print | itf | scoped | validate");
        }
        System.out.println(oks + " ok, " + fails + " failed");
        System.exit(fails == 0 ? 0 : 1);
    }

    // ------------------------------------------------------------------ the input

    /** A fixture: its classes (by internal name), its primary class, its compiler and its header text (for the bounds). */
    record Input(String name, Map<String, byte[]> classes, String primary, String compiler, String text) {
        static Input read(String kind, Path file, Path tmp) throws Exception {
            String text = Files.readString(file, StandardCharsets.UTF_8);
            if (kind.equals("asm")) return new Input(file.getFileName().toString(), Shapes.assemble(text), Shapes.primary(text), "assembler", text);
            Map<String, byte[]> classes = Relift2.compile(file, tmp.resolve("classes"));
            String stem = file.getFileName().toString().replace(".java", "");
            String primary = null;
            for (String c : classes.keySet()) if (c.equals(stem) || c.endsWith("/" + stem)) primary = c;
            if (primary == null) throw new IllegalStateException("no class " + stem + " among " + classes.keySet());
            return new Input(file.getFileName().toString(), classes, primary, "javac", text);
        }

        /** The static methods with code of the primary class, as the implicit entry of a fixture reads them (section 4). */
        List<String> primaryIds() { return Relift2.entries(classes, primary); }

        /** Every static method with code of every class of the file, in id order: the run this review judges. */
        List<String> allIds() {
            TreeSet<String> ids = new TreeSet<>(Relift2::compareUtf8);
            for (String c : classes.keySet()) ids.addAll(Relift2.entries(classes, c));
            return new ArrayList<>(ids);
        }
    }

    static Map<String, byte[]> binaryNamed(Map<String, byte[]> classes) {
        Map<String, byte[]> out = new HashMap<>();
        for (var e : classes.entrySet()) out.put(e.getKey().replace('/', '.'), e.getValue());
        return out;
    }

    static ClassNode node(Map<String, byte[]> classes, String internal) {
        byte[] b = classes.get(internal);
        if (b == null) return null;
        ClassNode cn = new ClassNode();
        new ClassReader(b).accept(cn, ClassReader.SKIP_FRAMES);
        return cn;
    }

    static MethodNode method(ClassNode cn, String id) {
        String rest = id.substring(id.indexOf('#') + 1);
        String name = rest.substring(0, rest.indexOf('(')), desc = rest.substring(rest.indexOf('('));
        for (MethodNode mn : cn.methods) if (mn.name.equals(name) && mn.desc.equals(desc)) return mn;
        throw new IllegalStateException("no method " + id);
    }

    // ------------------------------------------------------------------ 7.1 and L19 read from the text

    /**
     * The run set of 7.1: the entries and, with the closure, every method that a method of the run calls with an {@code invokestatic}
     * whose callee id fits 2.2 and is not {@code <init>} or {@code <clinit>}, whose class is among the classes and declares a
     * static method of that name and descriptor with code; found in every method of the run, reachable or not, until nothing is added.
     */
    static List<String> runSet(Map<String, byte[]> classes, List<String> entries, boolean closure) {
        TreeSet<String> run = new TreeSet<>(Relift2::compareUtf8);
        // (7.1 since M4, "The platform": a callee that a platform class declares is not in R, whether or not its class file is on the
        // class path; M2-T6a's judge names the classes it read from the pinned Kotlin standard library in PLATFORM, M4-T2a reviewer step)
        // (7.1 since M3: the three Kotlin functions of L29 are not callees of the run, see l29)
        run.addAll(entries);
        if (!closure) return new ArrayList<>(run);
        Deque<String> todo = new ArrayDeque<>(run);
        while (!todo.isEmpty()) {
            String id = todo.poll();
            ClassNode cn = node(classes, id.substring(0, id.indexOf('#')).replace('.', '/'));
            for (AbstractInsnNode n : method(cn, id).instructions) {
                if (!(n instanceof MethodInsnNode mi) || n.getOpcode() != Opcodes.INVOKESTATIC) continue;
                String target = mi.owner.replace('/', '.') + "#" + mi.name + mi.desc;
                if (!Spec2.Validator.idFits(target) || mi.name.startsWith("<") || l29(classes, target)) continue;
                // (2.6 since M5-T2a: a java.* class is the image's even when a class file of that name is on the class path, M5-T2c reviewer step)
                ClassNode oc = PLATFORM.contains(mi.owner) || mi.owner.startsWith("java/") ? null : node(classes, mi.owner);
                if (oc == null) continue;
                MethodNode callee = null;
                for (MethodNode x : oc.methods) if (x.name.equals(mi.name) && x.desc.equals(mi.desc)) callee = x;
                if (callee == null || (callee.access & Opcodes.ACC_STATIC) == 0 || (callee.access & (Opcodes.ACC_ABSTRACT | Opcodes.ACC_NATIVE)) != 0 || callee.instructions.size() == 0) continue;
                if (run.add(target)) todo.add(target);
            }
        }
        return new ArrayList<>(run);
    }

    /**
     * The second reading's document for the run {@code ids}: Relift2 (the M2-T1a review's lifter and structurer, written from the
     * text) gives each method its reasons of steps 1 to 3 and its body; then 7.1 as this review reads it: {@code M*} is the largest
     * subset of the methods with no reason in which every call has its callee in the subset and linked to the caller (L19,
     * {@link Blocks#linked}) or links to an admitted JDK row by E2 (7.2, {@link Blocks#satisfied}; M5-T2c reviewer step), and every other method is refused with its reasons and {@code UNKNOWN_EXTERNAL:<callee>} at each
     * call that is not so satisfied.
     */
    static String second(Map<String, byte[]> classes, List<String> ids, String compiler) {
        Map<String, Relift2> ms = new LinkedHashMap<>();
        for (String id : ids) {
            Relift2 r = new Relift2(classes, id, compiler);
            r.run();
            // M5-T1-f1 step 1a4: step 1's class row, beside the method's other reasons (verifierChoice); 7.1 below refuses its callers.
            if (verifierChoice(classes, id.substring(0, id.indexOf('#')).replace('.', '/'))) r.reasons.add(new Relift2.Reason("VERIFIER_CHOICE", null, null, null));
            ms.put(id, r);
        }
        Set<String> in = new HashSet<>();
        for (Relift2 r : ms.values()) if (r.reasons.isEmpty()) in.add(r.id);
        boolean changed = true;
        while (changed) {
            changed = false;
            for (Relift2 r : ms.values()) {
                if (!in.contains(r.id)) continue;
                for (Relift2.CallSite c : r.calls) {
                    if (l29(classes, c.target())) continue;
                    if (!Blocks.satisfied(classes, ms.keySet(), in, r, c)) { in.remove(r.id); changed = true; break; }
                }
            }
        }
        List<Map<String, Object>> methods = new ArrayList<>();
        E2_LINKED.clear();
        for (Relift2 r : ms.values()) {
            if (in.contains(r.id)) { methods.add(r.record()); continue; }
            List<Relift2.Reason> rs = new ArrayList<>(r.reasons);
            for (Relift2.CallSite c : r.calls) {
                if (c.idFits() && !l29(classes, c.target()) && !Blocks.satisfied(classes, ms.keySet(), in, r, c)) rs.add(new Relift2.Reason("UNKNOWN_EXTERNAL", detail7(c.target()), c.at(), c.line()));
                else if (c.idFits() && !ms.containsKey(c.target()) && Blocks.e2(r, c))
                    E2_LINKED.computeIfAbsent(r.id, k -> new HashSet<>()).add("UNKNOWN_EXTERNAL:" + detail7(c.target()) + "@" + c.at());
            }
            methods.add(r.refusedRecord(rs));
        }
        methods.sort((x, y) -> Relift2.compareUtf8((String) x.get("id"), (String) y.get("id")));
        Map<String, Object> doc = new LinkedHashMap<>();
        doc.put("schema", "achates-ir/0.1");
        doc.put("methods", methods);
        return Spec2.Canonical.document(doc);
    }

    /**
     * M5-T1-f1 step 1a4: step 1's class row, as docs/ir-spec.md L12 words it ("The verifier comes first" and "Link(T)"): V(C) holds C
     * and its transitive superclasses and superinterfaces that the loader would define from the class path (the image lacks the name,
     * and it is outside {@code java/}), computed by a work list with a seen set, even on a cycle; a missing class and a class of the
     * image end a branch, and a class the verifier only loads is not in it. Any major version 50, at every minor, refuses every method
     * of C with {@code VERIFIER_CHOICE} and no {@code at}, beside its other reasons; C is then outside S0, so 7.1 refuses its callers.
     */
    static boolean verifierChoice(Map<String, byte[]> classes, String internal) {
        Deque<String> todo = new ArrayDeque<>(List.of(internal));
        Set<String> seen = new HashSet<>();
        while (!todo.isEmpty()) {
            String n = todo.pop();
            if (!seen.add(n) || n.startsWith("java/") || imageHas(n)) continue;
            byte[] b = classes.get(n);
            if (b == null || b.length < 8) continue;
            if ((((b[6] & 0xff) << 8) | (b[7] & 0xff)) == 50) return true;
            ClassReader r = new ClassReader(b);
            if (r.getSuperName() != null) todo.push(r.getSuperName());
            for (String i : r.getInterfaces()) todo.push(i);
        }
        return false;
    }

    /** The pinned image has the name: a class file of its modules (a {@code jrt} resource), as World.jdkClass reads "the image has n". */
    static boolean imageHas(String internal) {
        java.net.URL u = ClassLoader.getSystemResource(internal + ".class");
        return u != null && "jrt".equals(u.getProtocol());
    }

    /** The internal names of the classes of the class map that are platform classes (2.6: read from the pinned Kotlin standard library), M4-T2a reviewer step. */
    static Set<String> PLATFORM = Set.of();

    /**
     * M5-T2c step 4d: for each method that the last {@link #second} refused, the reasons that its calls linked by E2 (7.2 items 1 and 2;
     * {@link Blocks#e2}) must not have in a trusted record that refuses it: {@code UNKNOWN_EXTERNAL:<callee id>@<at>}. 7.1 gives a refused
     * method no {@code UNKNOWN_EXTERNAL} at a call "so satisfied"; {@link #compareScoped} asks it of the records of M3 too.
     */
    static final Map<String, Set<String>> E2_LINKED = new HashMap<>();

    /**
     * M5-T2c step 4d: an {@code UNKNOWN_EXTERNAL} of the second reading's record {@code rec} whose link this reading does not decide
     * ({@link Blocks#undecided}: an arraycopy or a narrow fill, in a caller that the scan does not refuse). It is not compared.
     */
    static boolean undecidedJdk(Map<String, Object> rec, Map<String, Object> r) {
        if (!"UNKNOWN_EXTERNAL".equals(r.get("code")) || !(r.get("detail") instanceof String d)) return false;
        List<String> codes = new ArrayList<>();
        for (Object x : Spec2.l(rec.get("refused"))) codes.add((String) Spec2.m(x).get("code"));
        return Blocks.undecided(d, Blocks.scanRefused(codes));
    }

    /** The keys ({@link #reasonKeyOf}) of the reasons of the second reading's refused record {@code rec} that {@link #undecidedJdk} leaves out. */
    static Set<String> undecidedJdkKeys(Map<String, Object> rec) {
        Set<String> out = new HashSet<>();
        if (rec.containsKey("refused")) for (Object r : Spec2.l(rec.get("refused"))) if (undecidedJdk(rec, Spec2.m(r))) out.add(reasonKeyOf(Spec2.m(r)));
        return out;
    }

    /**
     * Section 7 (decision "M3-S2", item 10): a string that the lifter copies into a {@code detail} has each control character (U+0000 to
     * U+001F, U+007F to U+009F) and each unpaired UTF-16 code unit replaced by U+FFFD. 2.2 allows U+0080 to U+009F in a callee's id, so an
     * {@code UNKNOWN_EXTERNAL} can need it (M5-F4's NamesDetailControl; M5-F4 reviewer step of decision "M5-F4, review round 1", item 3.2).
     */
    static String detail7(String s) {
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < s.length(); i++) {
            char ch = s.charAt(i);
            boolean pair = Character.isHighSurrogate(ch) && i + 1 < s.length() && Character.isLowSurrogate(s.charAt(i + 1));
            if (pair) { sb.append(ch).append(s.charAt(++i)); continue; }
            sb.append(ch < 0x20 || (ch >= 0x7f && ch <= 0x9f) || Character.isSurrogate(ch) ? '\ufffd' : ch);
        }
        return sb.toString();
    }

    /**
     * The Kotlin functions of docs/ir-spec.md L29 (three since M3, the two-argument checkNotNull since M6), as 7.1 reads them since M3 (M3-T4b review): a call of one is a
     * {@code check.nonnull} of its first argument, it adds nothing to the run set and gives no {@code UNKNOWN_EXTERNAL}, whether or
     * not the class is on the class path (kotlin-stdlib is, for a kotlinc fixture: fixture-format section 5). Any other function of
     * {@code Intrinsics}, and another descriptor of these names, is an ordinary call. Since M4-T2a round 1 (L29, "The library": F7 of
     * that review) the three are the pinned library's alone: a class of the user's called {@code kotlin.jvm.internal.Intrinsics}, an
     * analysed class of the class map (in it and not in {@link #PLATFORM}), declares ordinary callees. A reader whose map leaves the
     * standard library out (it is on the product's class path) keeps the old reading for it.
     */
    static boolean l29(Map<String, byte[]> classes, String target) {
        boolean named = target.equals("kotlin.jvm.internal.Intrinsics#checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V")
                || target.equals("kotlin.jvm.internal.Intrinsics#checkNotNull(Ljava/lang/Object;)V")
                || target.equals("kotlin.jvm.internal.Intrinsics#checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V")
                || (target.equals("kotlin.jvm.internal.Intrinsics#checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V")
                    && !"l29three".equals(System.getProperty("alt")));   // M6-F1b reviewer step: L29, "M6 adds one exact row" (-Dalt=l29three: the reading before)
        return named && (PLATFORM.contains("kotlin/jvm/internal/Intrinsics") || !classes.containsKey("kotlin/jvm/internal/Intrinsics"));
    }

    // ------------------------------------------------------------------ the scope of the M2 readings since M3-T1c

    /** The instructions M3 translates (docs/ir-spec.md section 6, L22 to L29, the array rows), which Relift2 (M2) refuses as UNSUPPORTED_INSN. */
    static final Set<String> M3_INSNS = Set.of("aconst_null", "aload", "astore", "areturn", "return", "ifnull", "ifnonnull", "arraylength",
            "iaload", "laload", "baload", "caload", "saload", "aaload", "iastore", "lastore", "bastore", "castore", "sastore", "aastore",
            "newarray", "anewarray", "multianewarray", "i2b", "i2s", "i2c");

    /** A descriptor that M3 reads (B, S, C, V, an array of a primitive leaf) or gives another reason (an array of float or double: FLOAT), which M2 refused as UNSUPPORTED_TYPE. */
    static boolean m3Type(String d) {
        return d.equals("B") || d.equals("S") || d.equals("C") || d.equals("V") || (d.startsWith("[") && d.replace("[", "").matches("[ZBSCIJFD]"));
    }

    /** A reason of the second reading that M3's text does not give: an instruction or a type of M3. */
    static boolean m3Reason(Map<String, Object> r) {
        Object code = r.get("code"), detail = r.get("detail");
        return ("UNSUPPORTED_INSN".equals(code) && detail != null && M3_INSNS.contains(detail)) || ("UNSUPPORTED_TYPE".equals(code) && detail != null && m3Type((String) detail));
    }

    /**
     * The records of the trusted document that are M3's (the M3-T1c readers' and the gate's), outside the M2 readings: the methods
     * that the second reading (Relift2, M2) refuses for an instruction or a type of M3, and, up the calls, the methods it refuses with
     * UNKNOWN_EXTERNAL of one of those alone (a callee with an int signature and an array in its body is lifted in M3 and its callers
     * with it; the second reading cannot know). Every other record must be the same bytes in both documents.
     */
    @SuppressWarnings("unchecked")
    static Set<String> m3Ids(String secondText, String trustedText, Map<String, byte[]> classes) {
        Map<String, Object> second = Spec2.m(Spec2.Json.parse(secondText));
        Map<String, Map<String, Object>> trusted = new HashMap<>();
        for (Object x : Spec2.l(Spec2.m(Spec2.Json.parse(trustedText)).get("methods"))) trusted.put((String) Spec2.m(x).get("id"), Spec2.m(x));
        Set<String> out = new java.util.TreeSet<>(M5Scope.ids(second, trusted));   // M5-T1d dry run: the records of M5 (L38's reads, 3.1's static place)
        // M4-T2a reviewer step: the records of M4 (M4Scope) by the trusted document's content: a lifted record with a class type, a node of M4 or a call
        // that M2's V-CALL-1 does not take, and a refused one with a row that only M4 gives
        for (Map<String, Object> t : trusted.values()) {
            if (!t.containsKey("refused")) { if (M4Scope.content(t)) out.add((String) t.get("id")); }
            else for (Object r : Spec2.l(t.get("refused"))) if (M4Scope.trustedRow(Spec2.m(r), classes)) out.add((String) t.get("id"));
        }
        List<Map<String, Object>> refused = new ArrayList<>();
        for (Object x : Spec2.l(second.get("methods"))) {
            Map<String, Object> rec = Spec2.m(x);
            if (!rec.containsKey("refused")) continue;
            refused.add(rec);
            for (Object r : Spec2.l(rec.get("refused"))) if (m3Reason(Spec2.m(r)) || M4Scope.secondReason(Spec2.m(r), (String) rec.get("id"), classes)) out.add((String) rec.get("id"));
        }
        Set<String> scoped = new HashSet<>(out);   // M4-T2a reviewer step: the stack-entry rule below reads no UNKNOWN_EXTERNAL of these (undecided here)
        for (Map<String, Object> rec : refused) {
            // The stack-entry row of L15 as M2 read it: a block entered with a reference is refused UNSUPPORTED_INSN at its first instruction, whatever
            // the mnemonic; from M3 an array entry is held (L22) and the row does not fire, so the structurer is asked (IRREDUCIBLE_CFG, or nothing).
            // Such a record: both refused, what the second reading has more is UNSUPPORTED_INSN at an instruction, what the trusted has more is IRREDUCIBLE_CFG.
            Map<String, Object> t = trusted.get(rec.get("id"));
            if (t != null && t.containsKey("refused")) {
                Set<String> a = new HashSet<>(), b = new HashSet<>(), jdk = undecidedJdkKeys(rec);   // M5-T2c step 4d: nor the links it does not decide
                for (Object r : Spec2.l(rec.get("refused"))) if (!undecided(Spec2.m(r), scoped) && !jdk.contains(reasonKey(Spec2.m(r)))) a.add(reasonKey(Spec2.m(r)));
                for (Object r : Spec2.l(t.get("refused"))) if (!undecided(Spec2.m(r), scoped) && !jdk.contains(reasonKey(Spec2.m(r)))) b.add(reasonKey(Spec2.m(r)));
                boolean more = false, fits = !a.equals(b);
                for (String r : a) if (!b.contains(r)) { if (r.startsWith("UNSUPPORTED_INSN:") && !r.endsWith("@null")) more = true; else fits = false; }
                for (String r : b) if (!a.contains(r) && !r.startsWith("IRREDUCIBLE_CFG:")) fits = false;
                if (more && fits) out.add((String) rec.get("id"));
            }
        }
        boolean changed = true;
        while (changed) {
            changed = false;
            for (Map<String, Object> rec : refused) {
                String id = (String) rec.get("id");
                if (out.contains(id)) continue;
                boolean onlyUnknown = true, namesM3 = false;
                for (Object r : Spec2.l(rec.get("refused"))) {
                    Map<String, Object> m = Spec2.m(r);
                    if (!"UNKNOWN_EXTERNAL".equals(m.get("code"))) onlyUnknown = false;
                    else if (out.contains(m.get("detail"))) namesM3 = true;
                }
                if (onlyUnknown && namesM3) { out.add(id); changed = true; }
            }
        }
        return out;
    }

    /** The records of M3 of a document by their content alone: a lifted record with a type outside I, J and Z or a node of M3 (section 9's spelling: words no M2 document holds). */
    static Set<String> m3ByContent(String text) {
        Set<String> out = new java.util.TreeSet<>();
        for (Object x : Spec2.l(Spec2.m(Spec2.Json.parse(text)).get("methods"))) {
            Map<String, Object> rec = Spec2.m(x);
            if (rec.containsKey("refused")) continue;
            String t = M4Scope.compact(rec);   // M4-T2a reviewer step: any node (Spec2's writer knows those of M2)
            boolean m3 = false;
            for (String w : List.of("\"k\":\"elem\"", "\"k\":\"alen\"", "\"k\":\"newarray\"", "\"k\":\"multianewarray\"", "\"k\":\"nullcmp\"", "\"k\":\"store\"",
                    "\"k\":\"check.nonnull\"", "\"k\":\"check.index\"", "\"k\":\"check.newsize\"", "\"op\":\"i2b\"", "\"op\":\"i2s\"", "\"op\":\"i2c\"",
                    "\"op\":\"ofByte\"", "\"op\":\"ofShort\"", "\"op\":\"ofChar\"", "\"op\":\"toByte\"", "\"op\":\"toShort\"", "\"op\":\"toChar\"", "{\"k\":\"return\"}", "{\"k\":\"return\",\"line\"",
                    "\"k\":\"test\"", "\"narrow\":true"))   // M6-T4b reviewer step: a tag test (3.2.4) and a narrowing (3.3) are M6's, outside the M2 readings
                if (t.contains(w)) m3 = true;
            for (Object pp : Spec2.l(rec.get("params"))) if (!List.of("I", "J", "Z").contains(Spec2.m(pp).get("type"))) m3 = true;
            if (!List.of("I", "J", "Z").contains(Spec2.m(rec.get("ret")).get("type"))) m3 = true;
            for (Object ll : Spec2.l(rec.get("locals"))) if (!List.of("I", "J").contains(Spec2.m(ll).get("type"))) m3 = true;
            if (M4Scope.content(t)) m3 = true;   // M4-T2a reviewer step: a class type, a node of M4, a call M2's V-CALL-1 does not take
            if (m3) out.add((String) rec.get("id"));
        }
        return out;
    }

    /** A reason as a key: code, detail and offset. */
    static String reasonKey(Map<String, Object> r) { return r.get("code") + ":" + r.get("detail") + "@" + r.get("at"); }

    /** The canonical text of one record as it stands in a document (section 9). */
    static String recordText(Map<String, Object> rec) {
        Map<String, Object> doc = new LinkedHashMap<>();
        doc.put("schema", "achates-ir/0.1");
        doc.put("methods", new ArrayList<Object>(List.of(rec)));
        return Spec2.Canonical.document(doc);
    }

    /**
     * {@code want} (the second reading) against {@code got} (the trusted document), record by record, the records of {@code skip} left out:
     * null when every other record is the same bytes and the two documents hold the same ids, else the first difference.
     */
    @SuppressWarnings("unchecked")
    static String compareScoped(String want, String got, Set<String> skip, Map<String, byte[]> classes) {
        Map<String, Map<String, Object>> a = new LinkedHashMap<>(), b = new LinkedHashMap<>();
        for (Object x : Spec2.l(Spec2.m(Spec2.Json.parse(want)).get("methods"))) a.put((String) Spec2.m(x).get("id"), Spec2.m(x));
        for (Object x : Spec2.l(Spec2.m(Spec2.Json.parse(got)).get("methods"))) b.put((String) Spec2.m(x).get("id"), Spec2.m(x));
        // M4-T2a reviewer step: the trusted document may hold more records than this reading's run set (static callees only): the instance
        // callees that L33 and L34 add to R from M4, each a record of M4: a lifted one by its content (its `this`), so in skip, and a refused
        // one by its id (step-5 fourth attempt, A12: a record's equals is refused with INVOKEDYNAMIC and no row of M4, L39 and 7.1)
        java.util.Set<String> extra = new java.util.HashSet<>(b.keySet());
        extra.removeAll(a.keySet());
        boolean extraM4 = true;
        for (String e : extra) if (!skip.contains(e) && !(b.get(e).containsKey("refused") && M4Scope.instanceCallee(classes, e))) extraM4 = false;
        if (!b.keySet().containsAll(a.keySet()) || !extraM4) return "the ids differ: " + a.keySet() + " against " + b.keySet();
        for (String id : a.keySet()) {
            if (skip.contains(id)) {
                // a record of M3 that both refuse: the second reading's reasons without those of M3 must still be the trusted record's, or a
                // subset of it (the type rows of step 3 and the allocation rows are M3's own); a record of M3 that M3 lifts is not compared
                Map<String, Object> ra = a.get(id), rb = b.get(id);
                if (ra.containsKey("refused") && rb.containsKey("refused")) {
                    Set<String> ka = new HashSet<>(), kb = new HashSet<>();
                    for (Object r : Spec2.l(ra.get("refused"))) {
                        String m4 = M4Scope.m4Key(Spec2.m(r));   // step-5 fourth attempt (A11): L37's IDENTITY in place of M2's UNKNOWN_EXTERNAL, at the same call
                        if (m4 != null) ka.add(m4);
                        else if (!m3Reason(Spec2.m(r)) && !M4Scope.secondReason(Spec2.m(r), id, classes) && !undecided(Spec2.m(r), skip)
                                && !undecidedJdk(ra, Spec2.m(r))) ka.add(reasonKeyOf(Spec2.m(r)));   // M5-T2c step 4d: nor a link it does not decide
                    }
                    for (Object r : Spec2.l(rb.get("refused"))) kb.add(reasonKeyOf(Spec2.m(r)));
                    for (String k : ka) if (!kb.contains(k) && !k.startsWith("UNSUPPORTED_INSN:")) return id + ": the second reading's reason " + k + " is not in the trusted record " + kb;
                    for (String k : kb) if (M4Scope.forbiddenKey(k)) return id + ": the trusted record has " + k + ", which L37 forbids beside IDENTITY at the identity call";
                    // M5-T2c step 4d: a call that E2 links is "so satisfied" (7.1): no UNKNOWN_EXTERNAL at it, in a record of M3 too
                    for (String k : kb) if (E2_LINKED.getOrDefault(id, Set.of()).contains(k))
                        return id + ": the trusted record has " + k + ", at a call that E2 links (7.2 items 1 and 2, L19 (a) to (c)): 7.1 gives no UNKNOWN_EXTERNAL there";
                }
                continue;
            }
            String x = recordText(a.get(id)), y = recordText(b.get(id));
            if (!x.equals(y) && a.get(id).containsKey("refused") && b.get(id).containsKey("refused")) {
                // M4-T2a reviewer step: an UNKNOWN_EXTERNAL of a callee outside this reading (a record of M3 or M4) is undecided here: the second
                // reading cannot say whether the call has a model (M4's L19 links void, array and narrow callees). Both sides without them must agree.
                Set<String> jdk = undecidedJdkKeys(a.get(id));   // M5-T2c step 4d: and an arraycopy or a narrow fill whose link this reading does not decide
                x = recordText(withoutUndecided(a.get(id), skip, jdk));
                y = recordText(withoutUndecided(b.get(id), skip, jdk));
            }
            if (!x.equals(y)) return id + ": " + Spec2.firstDiff(x, y);
        }
        return null;
    }

    /** An UNKNOWN_EXTERNAL of a callee in {@code skip}: whether the call has a model is not this reading's to say (M4-T2a reviewer step). */
    static boolean undecided(Map<String, Object> r, Set<String> skip) {
        return "UNKNOWN_EXTERNAL".equals(r.get("code")) && skip.contains(r.get("detail"));
    }

    /** The refused record without its undecided reasons ({@link #undecided}, and those whose key is in {@code jdk}: {@link #undecidedJdkKeys}). */
    static Map<String, Object> withoutUndecided(Map<String, Object> rec, Set<String> skip, Set<String> jdk) {
        Map<String, Object> out = new LinkedHashMap<>(rec);
        List<Object> kept = new ArrayList<>();
        for (Object r : Spec2.l(rec.get("refused"))) if (!undecided(Spec2.m(r), skip) && !jdk.contains(reasonKeyOf(Spec2.m(r)))) kept.add(r);
        out.put("refused", kept);
        return out;
    }

    /**
     * M4-T2a reviewer step: the records of the trusted document that 7.1's run set of this reading (static callees only) does not hold, each
     * an instance method or a constructor with code of a class of the run (not of the platform), named by the name and descriptor of an
     * {@code invokevirtual}, {@code invokeinterface} or {@code invokespecial} in a method of the document: the callees that L33 and L34 add to R
     * from M4. Which of them L34 selects is the M4 readers' (review/M4-T2a); null when every extra record is such a callee, else the first that is not.
     */
    static String m4Callees(Map<String, byte[]> classes, List<String> recorded, List<String> run) {
        Set<String> named = new HashSet<>();
        for (String id : recorded) {
            ClassNode cn = node(classes, id.substring(0, id.indexOf('#')).replace('.', '/'));
            if (cn == null) continue;
            MethodNode mn;
            try { mn = method(cn, id); } catch (IllegalStateException e) { continue; }
            for (AbstractInsnNode n : mn.instructions) if (n instanceof MethodInsnNode mi && n.getOpcode() != Opcodes.INVOKESTATIC) named.add(mi.name + mi.desc);
        }
        for (String id : recorded) {
            if (run.contains(id)) continue;
            String cls = id.substring(0, id.indexOf('#')).replace('.', '/'), rest = id.substring(id.indexOf('#') + 1);
            ClassNode cn = PLATFORM.contains(cls) ? null : node(classes, cls);
            if (cn == null) return id + " (no class of the run)";
            MethodNode mn;
            try { mn = method(cn, id); } catch (IllegalStateException e) { return id + " (no such method)"; }
            boolean instance = (mn.access & Opcodes.ACC_STATIC) == 0, code = mn.instructions.size() > 0;
            if (!instance || !code || !named.contains(rest)) return id + " (" + (!instance ? "static" : !code ? "no code" : "named by no instance call") + ")";
        }
        return null;
    }

    static String reasonKeyOf(Map<String, Object> r) { return r.get("code") + ":" + r.get("detail") + "@" + r.get("at"); }

    /** The document without the records of {@code skip}, canonical: what the M2 validator and writer (Spec2) are asked about. */
    @SuppressWarnings("unchecked")
    static String stripped(String text, Set<String> skip) {
        Map<String, Object> doc = Spec2.m(Spec2.Json.parse(text));
        List<Object> kept = new ArrayList<>();
        for (Object x : Spec2.l(doc.get("methods"))) if (!skip.contains(Spec2.m(x).get("id"))) kept.add(x);
        Map<String, Object> out = new LinkedHashMap<>();
        out.put("schema", "achates-ir/0.1");
        out.put("methods", kept);
        return Spec2.Canonical.document(out);
    }

    // ------------------------------------------------------------------ one fixture

    static String trusted(Map<String, byte[]> classes, List<String> ids, String compiler, boolean closure) throws Exception {
        return IrWriter.text(Lifter.liftDocument(ClassPath.ofClasses(binaryNamed(classes)), ids, Ir.Compiler.valueOf(compiler), closure, Structurer::structure));
    }

    static void doc(Input in, Path tmp, Path expected, boolean primary) throws Exception {
        Files.createDirectories(tmp);
        String name = in.name() + (primary ? " (the primary's methods, no closure)" : "");
        List<String> entries = primary ? in.primaryIds() : in.allIds();
        boolean closure = !primary;
        Path classDir = tmp.resolve("classes");
        for (var e : in.classes().entrySet()) {
            Path p = classDir.resolve(e.getKey() + ".class");
            Files.createDirectories(p.getParent());
            Files.write(p, e.getValue());
        }
        // the JVM accepts the classes: the lifter's verifier would stop otherwise, and a fixture must verify (fixture-format section 7)
        try (var cl = new java.net.URLClassLoader(new java.net.URL[] {classDir.toUri().toURL()}, null)) {
            for (String c : in.classes().keySet()) Class.forName(c.replace('/', '.'), false, cl).getDeclaredMethods();
            ok(name + ": every class of the file loads and verifies");
        } catch (Throwable t) { fail(name + ": the JVM rejects a class: " + t); return; }

        String got;
        try { got = trusted(in.classes(), entries, in.compiler(), closure); }
        catch (Throwable t) { fail(name + ": Lifter.liftDocument fails: " + t); return; }
        Files.writeString(tmp.resolve("trusted.ir.json"), got);
        try {
            List<String> shuffled = new ArrayList<>(entries);
            java.util.Collections.reverse(shuffled);
            shuffled.add(entries.get(0));   // a repeated entry, in another order: the document may not depend on it (2.1)
            if (!trusted(in.classes(), shuffled, in.compiler(), closure).equals(got)) fail(name + ": the entries in another order, one repeated, give other bytes");
            else ok(name + ": the same bytes for the entries reversed and one repeated (determinism, 2.1)");
        } catch (Throwable t) { fail(name + ": the second run fails: " + t); }
        if (expected != null) {
            String want = Files.readString(expected, StandardCharsets.UTF_8);
            if (want.equals(got)) ok(name + ": the trusted document is expected/" + expected.getFileName() + " byte for byte");
            else fail(name + ": the trusted document differs from " + expected.getFileName() + " at " + Spec2.firstDiff(want, got) + "\n(the trusted document is in " + tmp.resolve("trusted.ir.json") + ")");
        }
        List<String> run = runSet(in.classes(), entries, closure);
        String other;
        try { other = second(in.classes(), run, in.compiler()); }
        catch (Throwable t) { other = null; note(name + ": the second reading cannot lift the run (" + t + "); judged by expected/, the rules and the JVM alone"); }
        Set<String> m3 = new java.util.TreeSet<>();
        if (other != null) {
            m3 = m3Ids(other, got, in.classes());
            String why = compareScoped(other, got, m3, in.classes());
            if (why == null) ok(name + ": the second reading (Relift2, then 7.1 with L19's linking from the text) gives the same bytes on " + (run.size() - m3.size()) + " method(s)"
                    + (m3.isEmpty() ? "" : "; " + m3.size() + " record(s) of M3 are outside this reader (the M3-T1c review's): " + m3));
            else { fail(name + ": the second reading differs from the trusted document at " + why); Files.writeString(tmp.resolve("second.ir.json"), other); }
        }
        // the run's records: exactly the run set of 7.1, in id order
        Map<String, Object> parsed = Spec2.m(Spec2.Json.parse(got));
        List<String> recorded = new ArrayList<>();
        for (Object x : Spec2.l(parsed.get("methods"))) recorded.add((String) Spec2.m(x).get("id"));
        String extra = recorded.containsAll(run) && !recorded.equals(run) ? m4Callees(in.classes(), recorded, run) : "";
        if (recorded.equals(run)) ok(name + ": one record for each method of the run set of 7.1 (" + run.size() + "), in the order of 2.1");
        else if (extra == null && recorded.containsAll(run)) ok(name + ": one record for each method of the run set of 7.1 (" + run.size() + "), in the order of 2.1, and "
                + (recorded.size() - run.size()) + " instance callee(s) of L33 and L34 (M4), each named by an instance call of the document");
        else fail(name + ": the records are " + recorded + ", the run set of 7.1 is " + run);
        String m2Part = m3.isEmpty() ? got : stripped(got, m3);   // Spec2 reads the rules of sections 10 and 10a: the records of M3 are the M3 validator's
        if (!m3.isEmpty() && m3.size() == recorded.size()) note(name + ": every record is M3's: Spec2's rules are not asked (the M3-T1c review's validator is)");
        else {
            List<String> errs = Spec2.Validator.validate(m2Part);
            if (errs.isEmpty()) ok(name + ": valid under Spec2's rules (sections 10 and 10a; V-CALL-1, V-CALL-2 included)" + (m3.isEmpty() ? "" : ", the " + m3.size() + " record(s) of M3 left out"));
            else fail(name + ": Spec2 reports " + errs);
            String canon = m3.isEmpty() ? Spec2.Canonical.document(parsed) : stripped(got, m3);
            if (!canon.equals(m2Part)) fail(name + ": not canonical under Spec2's writer at " + Spec2.firstDiff(m2Part, canon));
        }
        // every call of a lifted method names a lifted method of the document, and a refused method with a call has UNKNOWN_EXTERNAL or a reason of its own
        Map<String, Object> m2Doc = m3.isEmpty() ? parsed : Spec2.m(Spec2.Json.parse(stripped(got, m3)));
        boolean anyLifted = Spec2.l(m2Doc.get("methods")).stream().anyMatch(x -> !Spec2.m(x).containsKey("refused"));
        if (anyLifted) {
            List<String> cmp = Spec2.compare(m3.isEmpty() ? parsed : Spec2.m(Spec2.Json.parse(stripped(got, m3))), classDir, INPUTS, 11, Judge.bounds(in.text()));
            if (cmp.size() == 1 && cmp.get(0).startsWith("agree:")) ok(name + ": section 4 on the trusted document agrees with the JVM (" + cmp.get(0).substring(6) + " runs, " + INPUTS + " inputs a method, callees run by the model)");
            else fail(name + ": section 4 on the trusted document against the JVM: " + cmp);
        }
        linkage(name, in.classes(), entries, parsed);
    }

    /**
     * Every entry is run on the JVM (its own loader, the classes of the file) on two inputs: a method the document models must
     * not fail to link (no {@code LinkageError}: an {@code IllegalAccessError}, {@code IncompatibleClassChangeError},
     * {@code NoClassDefFoundError} or {@code UnsatisfiedLinkError} at a call would be an outcome no model shows). A method refused
     * with {@code UNKNOWN_EXTERNAL} is noted as one the JVM refuses too, or as one the JVM links (the sound direction of L19).
     */
    static void linkage(String name, Map<String, byte[]> classes, List<String> entries, Map<String, Object> doc) {
        Map<String, Map<String, Object>> records = new HashMap<>();
        for (Object x : Spec2.l(doc.get("methods"))) records.put((String) Spec2.m(x).get("id"), Spec2.m(x));
        Blocks.Loader loader = new Blocks.Loader(classes);
        int modeled = 0, refusedToo = 0, sound = 0;
        for (String id : entries) {
            Map<String, Object> rec = records.get(id);
            if (rec == null) { fail(name + " " + id + ": no record"); continue; }
            boolean isModeled = !rec.containsKey("refused");
            boolean unknown = !isModeled && Spec2.l(rec.get("refused")).stream().anyMatch(r -> "UNKNOWN_EXTERNAL".equals(Spec2.m(r).get("code")));
            if (!isModeled && !unknown) continue;
            String cname = id.substring(0, id.indexOf('#')), rest = id.substring(id.indexOf('#') + 1);
            String mname = rest.substring(0, rest.indexOf('(')), desc = rest.substring(rest.indexOf('('));
            Method target = null;
            try {
                Class<?> cls = Class.forName(cname, true, loader);
                for (Method m : cls.getDeclaredMethods()) if (m.getName().equals(mname) && Modifier.isStatic(m.getModifiers()) && org.objectweb.asm.Type.getMethodDescriptor(m).equals(desc)) target = m;
            } catch (Throwable t) { fail(name + " " + id + ": the class cannot be loaded: " + t); continue; }
            if (target == null && isModeled && Spec2.l(rec.get("params")).stream().anyMatch(pp -> "this".equals(Spec2.m(pp).get("name")))) {
                note(name + " " + id + ": an instance method, lifted since M4 (L30): its linking and its run are the M4 readers' (M4-T2a reviewer step)");
                continue;
            }
            if (target == null) { fail(name + " " + id + ": no such method on the JVM"); continue; }
            target.setAccessible(true);
            String linkageError = null;
            for (int v = 0; v < 2 && linkageError == null; v++) {
                Object[] args = new Object[target.getParameterCount()];
                for (int i = 0; i < args.length; i++) {
                    Class<?> t = target.getParameterTypes()[i];
                    args[i] = !t.isPrimitive() ? null : t == long.class ? (Object) (long) v : t == boolean.class ? (Object) (v == 1) : (Object) v;   // a reference: null (M4-T2a reviewer step)
                }
                try { target.invoke(null, args); }
                catch (InvocationTargetException x) { if (x.getCause() instanceof LinkageError le) linkageError = le.getClass().getName(); }
                catch (ReflectiveOperationException x) { fail(name + " " + id + ": cannot invoke: " + x); }
            }
            if (isModeled) {
                modeled++;
                if (linkageError != null) fail(name + " " + id + ": modeled, and the JVM throws " + linkageError + " when it runs");
            } else if (linkageError != null) { refusedToo++; note(name + " " + id + ": UNKNOWN_EXTERNAL, and the JVM throws " + linkageError); }
            else { sound++; note(name + " " + id + ": UNKNOWN_EXTERNAL, and the JVM links and runs it (L19: the sound direction)"); }
        }
        ok(name + ": " + modeled + " modeled method(s) link and run on the JVM; of the UNKNOWN_EXTERNAL ones the JVM refuses " + refusedToo + " and links " + sound);
    }

    // ------------------------------------------------------------------ what no listing can say: InterfaceMethodref, a class that is not public, native

    /** One call to judge: the caller's method name, the owner, name and descriptor of the callee, the {@code itf} flag, what L19 says, and what the JVM does. */
    record Case(String caller, String owner, String callee, boolean itf, boolean linked, String jvm) {}

    static final List<Case> CASES = List.of(
            new Case("itfTrue", "r/I", "twice", true, true, "links"),                 // (a) an InterfaceMethodref to an interface
            new Case("itfFalse", "r/I", "twice", false, false, "IncompatibleClassChangeError"),   // (a) a Methodref to an interface: JVMS 5.4.3.3
            new Case("classItfTrue", "r/C", "twice", true, false, "IncompatibleClassChangeError"), // (a) an InterfaceMethodref to a class: 5.4.3.4
            new Case("classItfFalse", "r/C", "twice", false, true, "links"),
            new Case("itfPrivate", "r/I", "hidden", true, false, "IllegalAccessError"),   // (c) a private method of another class (an interface)
            new Case("samePkgPriv", "r/C", "priv", false, false, "IllegalAccessError"),   // (c) private, another class of the package, no nest
            new Case("samePkgProt", "r/C", "prot", false, true, "links"),                 // (c) protected, same package
            new Case("samePkgPkg", "r/C", "pkg", false, true, "links"),                   // (c) package-private, same package
            new Case("instanceAsStatic", "r/C", "inst", false, false, "IncompatibleClassChangeError"),   // not a static method
            new Case("nativeCallee", "r/C", "nat", false, false, "UnsatisfiedLinkError"),   // no code
            new Case("inherited", "r/Sub", "twice", false, false, "links"),              // declared in the superclass: L19 looks in r/Sub only; the JVM finds it
            new Case("otherPkgHiddenClass", "q/P", "f", false, false, "IllegalAccessError"),   // (b) a class that is not public, another package
            new Case("otherPkgPkg", "q/Q", "pkg", false, false, "IllegalAccessError"),    // (c) package-private, another package
            new Case("otherPkgProt", "q/Q", "prot", false, false, "IllegalAccessError"),  // (c) protected, another package, the caller no subclass
            new Case("otherPkgPriv", "q/Q", "priv", false, false, "IllegalAccessError"),
            new Case("otherPkgPub", "q/Q", "pub", false, true, "links"),
            new Case("absentClass", "r/None", "f", false, false, "NoClassDefFoundError"));

    static byte[] simple(int version, int access, String name, String superName, boolean itf, java.util.function.Consumer<ClassWriter> methods) {
        ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_FRAMES | ClassWriter.COMPUTE_MAXS);
        cw.visit(version, access, name, null, superName, null);
        methods.accept(cw);
        cw.visitEnd();
        return cw.toByteArray();
    }

    /** {@code static int <name>(int x) { return x * 2; }} with the given access, or an instance method, or a native one. */
    static void twice(ClassWriter cw, int access, String name) {
        MethodVisitor mv = cw.visitMethod(access, name, "(I)I", null, null);
        if ((access & Opcodes.ACC_NATIVE) != 0) { mv.visitEnd(); return; }
        mv.visitCode();
        mv.visitVarInsn(Opcodes.ILOAD, (access & Opcodes.ACC_STATIC) != 0 ? 0 : 1);
        mv.visitInsn(Opcodes.ICONST_2);
        mv.visitInsn(Opcodes.IMUL);
        mv.visitInsn(Opcodes.IRETURN);
        mv.visitMaxs(0, 0);
        mv.visitEnd();
    }

    static void itf(Path tmp) throws Exception {
        int ps = Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC;
        Map<String, byte[]> classes = new HashMap<>();
        classes.put("r/I", simple(55, Opcodes.ACC_PUBLIC | Opcodes.ACC_INTERFACE | Opcodes.ACC_ABSTRACT, "r/I", "java/lang/Object", true, cw -> {
            twice(cw, ps, "twice");
            twice(cw, Opcodes.ACC_PRIVATE | Opcodes.ACC_STATIC, "hidden");
        }));
        classes.put("r/C", simple(52, Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER, "r/C", "java/lang/Object", false, cw -> {
            twice(cw, ps, "twice");
            twice(cw, Opcodes.ACC_PRIVATE | Opcodes.ACC_STATIC, "priv");
            twice(cw, Opcodes.ACC_PROTECTED | Opcodes.ACC_STATIC, "prot");
            twice(cw, Opcodes.ACC_STATIC, "pkg");
            twice(cw, Opcodes.ACC_PUBLIC, "inst");
            twice(cw, ps | Opcodes.ACC_NATIVE, "nat");
        }));
        classes.put("r/Sub", simple(52, Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER, "r/Sub", "r/C", false, cw -> { }));
        classes.put("q/P", simple(52, Opcodes.ACC_SUPER, "q/P", "java/lang/Object", false, cw -> twice(cw, ps, "f")));   // not public
        classes.put("q/Q", simple(52, Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER, "q/Q", "java/lang/Object", false, cw -> {
            twice(cw, Opcodes.ACC_STATIC, "pkg");
            twice(cw, Opcodes.ACC_PROTECTED | Opcodes.ACC_STATIC, "prot");
            twice(cw, Opcodes.ACC_PRIVATE | Opcodes.ACC_STATIC, "priv");
            twice(cw, ps, "pub");
        }));
        classes.put("r/Caller", simple(52, Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER, "r/Caller", "java/lang/Object", false, cw -> {
            for (Case c : CASES) {
                MethodVisitor mv = cw.visitMethod(ps, c.caller(), "(I)I", null, null);
                mv.visitCode();
                mv.visitVarInsn(Opcodes.ILOAD, 0);
                mv.visitMethodInsn(Opcodes.INVOKESTATIC, c.owner(), c.callee(), "(I)I", c.itf());
                mv.visitInsn(Opcodes.IRETURN);
                mv.visitMaxs(0, 0);
                mv.visitEnd();
            }
        }));
        Files.createDirectories(tmp);
        for (var e : classes.entrySet()) { Path p = tmp.resolve(e.getKey() + ".class"); Files.createDirectories(p.getParent()); Files.write(p, e.getValue()); }
        List<String> ids = new ArrayList<>();
        for (Case c : CASES) ids.add("r.Caller#" + c.caller() + "(I)I");
        List<BlockForm.Method> run;
        try { run = Lifter.liftBlocks(ClassPath.ofClasses(binaryNamed(classes)), ids, Ir.Compiler.assembler, true); }
        catch (Throwable t) { fail("itf: Lifter.liftBlocks with the closure fails: " + t); return; }
        Map<String, BlockForm.Method> byId = new HashMap<>();
        for (BlockForm.Method m : run) byId.put(m.id(), m);
        Blocks.Loader loader = new Blocks.Loader(classes);
        Class<?> cls = Class.forName("r.Caller", true, loader);
        for (Case c : CASES) {
            String id = "r.Caller#" + c.caller() + "(I)I";
            BlockForm.Method m = byId.get(id);
            String calleeId = c.owner().replace('/', '.') + "#" + c.callee() + "(I)I";
            boolean modeled = m instanceof BlockForm.Lifted;
            String jvm;
            try { cls.getDeclaredMethod(c.caller(), int.class).invoke(null, 3); jvm = "links"; }
            catch (InvocationTargetException x) { jvm = x.getCause() instanceof LinkageError ? x.getCause().getClass().getSimpleName() : "throws " + x.getCause(); }
            if (!jvm.equals(c.jvm())) fail("itf " + c.caller() + ": this JVM " + jvm + ", the case says " + c.jvm());
            if (modeled != c.linked()) { fail("itf " + c.caller() + ": " + (modeled ? "modeled" : "refused") + ", L19 says " + (c.linked() ? "linked" : "not linked") + " (" + (modeled ? "" : ((BlockForm.Refused) m).record().reasons()) + ")"); continue; }
            if (modeled && !jvm.equals("links")) { fail("itf " + c.caller() + ": modeled, and the JVM throws " + jvm); continue; }
            if (!modeled) {
                List<Ir.Reason> rs = ((BlockForm.Refused) m).record().reasons();
                if (rs.size() != 1 || !rs.get(0).code().equals("UNKNOWN_EXTERNAL") || !rs.get(0).detail().orElse("").equals(calleeId) || rs.get(0).at().orElse(-1) != 1) { fail("itf " + c.caller() + ": refused with " + rs + ", expected UNKNOWN_EXTERNAL:" + calleeId + " at 1"); continue; }
            }
            ok("itf " + c.caller() + " -> " + c.owner() + "." + c.callee() + (c.itf() ? " (InterfaceMethodref)" : "") + ": " + (modeled ? "modeled" : "UNKNOWN_EXTERNAL") + ", the JVM " + jvm + (!modeled && jvm.equals("links") ? " (the sound direction)" : ""));
        }
        // the callees of the closure got their records (7.1), linked to the caller or not
        Set<String> want = new TreeSet<>(List.of("r.I#twice(I)I", "r.I#hidden(I)I", "r.C#twice(I)I", "r.C#priv(I)I", "r.C#prot(I)I", "r.C#pkg(I)I", "q.P#f(I)I", "q.Q#pkg(I)I", "q.Q#prot(I)I", "q.Q#priv(I)I", "q.Q#pub(I)I"));
        Set<String> got = new TreeSet<>();
        for (BlockForm.Method m : run) if (!m.id().startsWith("r.Caller#")) got.add(m.id());
        if (got.equals(want)) ok("itf: the closure gives a record to each callee that is a static method with code of the class named (" + got.size() + "), and to no other");
        else fail("itf: the closure's records are " + got + ", expected " + want);
    }
}
