import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import java.util.stream.Stream;
import org.objectweb.asm.ClassReader;
import org.objectweb.asm.Opcodes;
import org.objectweb.asm.tree.AbstractInsnNode;
import org.objectweb.asm.tree.ClassNode;
import org.objectweb.asm.tree.FieldInsnNode;
import org.objectweb.asm.tree.FieldNode;
import org.objectweb.asm.tree.FrameNode;
import org.objectweb.asm.tree.LabelNode;
import org.objectweb.asm.tree.LdcInsnNode;
import org.objectweb.asm.tree.MethodInsnNode;
import org.objectweb.asm.tree.TypeInsnNode;

/**
 * Reviewer's judge of the first goldens (M1-S1). For every active fixture under tests/fixtures/{java,review} with a golden:
 * <ol>
 *   <li>{@link Relift} derives the IR document from the spec (sections 2, 6, 7) on the fixture compiled alone; it must equal
 *       tests/fixtures/expected/ir/&lt;compiler&gt;/&lt;fixture&gt;.ir.json byte for byte (through Canon's canonical writer, section 9);</li>
 *   <li>Canon (M1-T1a reviewer) checks the golden: canonical bytes, the rules of section 10, and the interpreter of section 4
 *       against the JVM by reflection on the edge values of each parameter type;</li>
 *   <li>{@link Reemit} derives the five Lean modules from the golden IR by docs/naming.md; each must equal the golden module.</li>
 * </ol>
 * A fixture without a golden is listed (the goldens of a milestone are triage's, written at its S1 step).
 *
 * <p><b>Scope since M2-T2c.</b> Relift is an M1 lifter: it refuses the instructions of M2 (the branches, {@code goto}, the
 * switches, {@code invokestatic}, {@code lcmp}: {@link #M2_INSNS}) with {@code UNSUPPORTED_INSN}, where the lifter and the
 * structurer of M2 give a body with the constructs of 3.3, or a flat body, or a refusal with the codes of section 7 steps 4
 * and 5 ({@link #M2_CODES}). The golden holds every method of the closure (docs/testing.md section 3), callees included. So
 * the judge reads each method of a golden by what the M1 subset can say about it:
 * <ul>
 *   <li>Relift lifts it, or refuses it for M1 reasons alone: the golden's record must be Relift's byte for byte, and the
 *       method is checked by Canon (section 4 against the JVM) and Reemit (its Lean text) as before;</li>
 *   <li>Relift refuses it for M2 instructions alone: the method is the M2 lifter's, outside this reader. The golden must then
 *       hold a body (with or without M2 constructs) or a refusal with the reasons section 7 lets the M2 lifter and structurer
 *       give such a method ({@link #m2Refusal}): {@code UNKNOWN_EXTERNAL} (step 4, in any case); {@code UNSUPPORTED_INSN:invokestatic}
 *       at a call (the L19 row of step 1; Relift refuses every call, the M2 lifter those whose callee does not fit); the
 *       unreachable instruction of step 2 (only if step 1 gave nothing; Relift computes it over the branches, {@link Relift#unreachable});
 *       {@code IRREDUCIBLE_CFG} (step 3, only if steps 1 and 2 gave nothing). It is listed as {@code skip} and checked no further
 *       here (the M2 reading is the M2-T1a, M2-T1d, M2-T2a and M2-T1e reviews', and the differential's);</li>
 *   <li>Relift refuses it for M2 instructions and M1 reasons: the golden must be a refusal whose reasons, the M2 lifter's
 *       ({@code UNKNOWN_EXTERNAL} and the L19 row) left out, are Relift's M1 reasons in order (section 7 step 1 does not depend
 *       on the M2 rows); {@code IRREDUCIBLE_CFG} cannot stand beside a step 1 reason.</li>
 * </ul>
 * A golden whose methods are all of the first kind is judged as a whole, as before (the document's bytes, the five modules'
 * bytes). Otherwise the in-scope records are compared one by one, Canon runs on the golden with the M2 bodies left out, and
 * each in-scope Lean definition must appear verbatim in the golden module, with the overload suffixes counted over the whole
 * document; the head of each module is what docs/naming.md gives for every record of the golden (the refusal comments of
 * the M2 lifter's refusals included: the rendering is naming's, the reasons are the M2 readers'). A golden with no record of
 * the M1 kind (since M2-T6a most goldens of the M2 fixtures) has nothing for Canon or the definitions: it is listed as
 * {@code skip}, counted in the summary, and only the heads of its modules are judged; it is never validated as an empty
 * document (M2-R2).
 *
 * <p><b>Static reads since the M5-T1d reviewer step.</b> Relift (M1) refuses every {@code getstatic} as {@code UNSUPPORTED_INSN:getstatic};
 * from M5-T1d the lifter decides a read by L38 (D1 to D5). {@link Statics5} is this reader's own reading of L38 and 2.7, from the text:
 * each static read of a method gets an outcome, and {@link #staticRows} requires the golden's rows at that instruction (the codes a
 * static read carries, {@link Statics5#staticReadRow}) to be exactly the outcome's, whatever the method's scope. Then Relift's generic row
 * is read as the outcome says ({@link #withStaticReading}): an unlinked read keeps the generic row; a read a stage before extraction
 * refuses takes that stage's row ({@code MUTABLE_STATIC}, {@code FLOAT}, {@code UNSUPPORTED_TYPE}, {@code CLINIT_SIDE_EFFECT}), an M1
 * reason compared as the others; an extracted read is an instruction of M5 (its translation is a {@code load} of a {@code static}
 * place, outside this reader: the method is a later lifter's, {@link #laterReason}), and the rows the walk gives it
 * ({@code NULL_ELEMENTS}, {@code CLINIT_SIDE_EFFECT} at the read) are M5's rows ({@link #m3Row}), judged by {@link #staticRows} alone.
 *
 * <pre>java Goldens &lt;repo root&gt; &lt;tmp dir&gt; &lt;lean-reserved.txt&gt; [&lt;fixture path&gt;...]</pre>
 */
public class Goldens {
    static int fails = 0, checked = 0, missing = 0, skipped = 0, noM1 = 0;

    static void fail(String m) { System.out.println("FAIL " + m); fails++; }
    static void ok(String m) { System.out.println("ok   " + m); }
    static void skip(String m) { System.out.println("skip " + m); skipped++; }
    /** A fixture with no record of the M1 kind: listed as a skip, counted apart from the methods (M2-R2). */
    static void skipFixture(String m) { System.out.println("skip " + m); noM1++; }

    /** The compiler whose goldens are judged (`-Dgoldens.compiler=ecj`, M2-S1 review): the directory under expected/, the fixtures' compile, the `compiler` field. */
    static final String COMPILER = System.getProperty("goldens.compiler", "javac");

    /** The instructions M2 translates (docs/ir-spec.md L16 to L19, 3.2.1), which Relift (M1) refuses as {@code UNSUPPORTED_INSN:<mnemonic>}. */
    static final Set<String> M2_INSNS = Set.of("ifeq", "ifne", "iflt", "ifge", "ifgt", "ifle", "if_icmpeq", "if_icmpne", "if_icmplt", "if_icmpge",
            "if_icmpgt", "if_icmple", "goto", "goto_w", "tableswitch", "lookupswitch", "invokestatic", "lcmp");
    /** The reason codes of section 7 steps 4 and 5 (the structurer's and the closure's), which no M1 method has. */
    static final Set<String> M2_CODES = Set.of("UNKNOWN_EXTERNAL", "IRREDUCIBLE_CFG");
    /** The instructions M3 translates (docs/ir-spec.md L22 to L29 and the allocation rows of section 7), which Relift (M1) refuses as {@code UNSUPPORTED_INSN:<mnemonic>}: read as {@link #M2_INSNS} since M3-T1c. */
    static final Set<String> M3_INSNS = Set.of("aconst_null", "aload", "astore", "areturn", "return", "ifnull", "ifnonnull", "arraylength",
            "iaload", "laload", "baload", "caload", "saload", "aaload", "iastore", "lastore", "bastore", "castore", "sastore", "aastore",
            "newarray", "anewarray", "multianewarray", "i2b", "i2s", "i2c");
    /** A reason of Relift (M1) that the text of M3 does not give: an instruction of {@link #M3_INSNS}, or {@code UNSUPPORTED_TYPE} of a type M3 reads
     *  ({@code B}, {@code S}, {@code C}, {@code V}, an array of a primitive leaf) or reports as {@code FLOAT} (an array of {@code float} or {@code double}).
     *  Since the M4-T2a reviewer step also one that the text of M4 does not give: an instruction of {@link #M4_INSNS}, or {@code UNSUPPORTED_TYPE} of the
     *  class type of an analysed class (a parameter, the return, or {@code this}: L30 lifts the object classes, and refuses the others by rows of its own). */
    static boolean laterReason(Map<String, Object> x) {
        Object code = x.get("code"), d = x.get("detail");
        if ("UNSUPPORTED_INSN".equals(code) && d != null) return M2_INSNS.contains(d) || M3_INSNS.contains(d) || M4_INSNS.contains(d);
        if ("UNSUPPORTED_TYPE".equals(code) && d instanceof String s) return s.equals("B") || s.equals("S") || s.equals("C") || s.equals("V") || (s.startsWith("[") && s.replace("[", "").matches("[ZBSCIJFD]")) || analysedClassType(s);
        return false;
    }
    /** M4-T2a reviewer step: the instructions M4 translates where L31 to L38 say (and refuses by rows of its own where they do not: the type rows of
     *  L35 to L37, IDENTITY, MUTABLE_STATIC for a putstatic outside {@code <clinit>}), which Relift (M1) refuses as {@code UNSUPPORTED_INSN:<mnemonic>}. */
    static final Set<String> M4_INSNS = Set.of("new", "getfield", "putfield", "invokevirtual", "invokespecial", "invokeinterface", "athrow", "checkcast",
            "if_acmpeq", "if_acmpne", "putstatic");
    /** The internal names of the classes of the fixture being judged: the analysed classes of its run (docs/ir-spec.md 2.6; set by {@link #one}). */
    static Set<String> analysed = Set.of();
    /** {@code L<c>;} for an analysed class {@code c} (M4: the class types of L30, or a class that M4 refuses by a row of its own). */
    static boolean analysedClassType(String d) {
        return d.startsWith("L") && d.endsWith(";") && analysed.contains(d.substring(1, d.length() - 1));
    }
    /** A reason of the golden that only the rows of M3 give (section 7: the allocation rows and the type rows), which Relift (M1) cannot: left out of the M1 comparison.
     *  Since the M4-T2a reviewer step also the rows of M4 ({@link #m4Row}). */
    static boolean m3Row(Map<String, Object> x) {
        Object code = x.get("code"), d = x.get("detail");
        if ("NULL_ELEMENTS".equals(code)) return true;
        if ("FLOAT".equals(code) && d instanceof String s) return s.equals("newarray") || s.equals("multianewarray") || s.startsWith("[");
        if ("UNSUPPORTED_TYPE".equals(code) && x.containsKey("at")) return true;   // the multianewarray row (and, from M4, the new of L31)
        return m4Row(x);
    }
    /** M4-T2a reviewer step: a reason of the golden that only M4's rows give: the four codes of M4 (L34, L37, L38), the {@code UNSUPPORTED_TYPE} of an
     *  analysed class's type, and an {@code UNSUPPORTED_INSN} of an instruction of {@link #M4_INSNS} (L31 to L36's rows, and the type rows of L35 to L36). */
    static boolean m4Row(Map<String, Object> x) {
        Object code = x.get("code"), d = x.get("detail");
        if (M4_CODES.contains(code)) return true;
        if ("UNSUPPORTED_TYPE".equals(code) && d instanceof String s && analysedClassType(s)) return true;
        return "UNSUPPORTED_INSN".equals(code) && d != null && M4_INSNS.contains(d);
    }
    /**
     * M4-T2a step-5 fourth sweep: a reason of Relift (M1) that the text of M4 does not give, read at its instruction. L29 as M4 amends it:
     * "an {@code ldc} of a {@code String} whose next instruction in the same block is an {@code invokespecial} of a constructor of an
     * exception class with the descriptor {@code (Ljava/lang/String;)V} (L35)" pushes a text entry, which M1 refuses as
     * {@code UNSUPPORTED_INSN:ldc} ({@code new E("x")}, {@code new Error("x")}). An exception class is read as a throwable class (2.6: the
     * class or a superclass is {@code java.lang.Throwable}, the superclasses from the class files of the fixture and then the JDK's).
     */
    static boolean laterReason(Map<String, Object> x, Relift reader) {
        // M5-T1d dry run: the row of a stage that refuses a static read (withStaticReading) is an M1 reason whatever its code and detail
        // say elsewhere: UnsupEnum's UNSUPPORTED_TYPE:Lspec/Dir; at the read is L38.2's descriptor clause, not the type row of an analysed class
        if (x.get("at") instanceof Number at0 && Statics5.staticReadRow(x.get("code"), x.get("detail"))) {
            Statics5.Outcome o0 = staticReads.getOrDefault(reader.id, Map.of()).get(at0.longValue());
            if (o0 != null && o0.kind == Statics5.Kind.REFUSED) return false;
        }
        if (laterReason(x)) return true;
        if (closedTreeTest(x, reader)) return true;   // M6-T4e's reviewer step after the dry run: an instanceof of 3.2.4's test, M6's
        // M5-T1d reviewer step: a getstatic that L38 extracts is translated (a load of a static place, 3.1): an instruction of M5
        if ("UNSUPPORTED_INSN".equals(x.get("code")) && "getstatic".equals(x.get("detail")) && x.get("at") instanceof Number at) {
            Statics5.Outcome o = staticReads.getOrDefault(reader.id, Map.of()).get(at.longValue());
            return o != null && o.kind == Statics5.Kind.EXTRACTED;
        }
        if (!"UNSUPPORTED_INSN".equals(x.get("code")) || !"ldc".equals(x.get("detail")) || !(x.get("at") instanceof Number at)) return false;
        AbstractInsnNode n = reader.insnAt(at.intValue());
        if (!(n instanceof LdcInsnNode ldc) || !(ldc.cst instanceof String)) return false;
        Set<LabelNode> leaders = reader.blockLabels();
        AbstractInsnNode next = n.getNext();
        while (next != null && next.getOpcode() < 0) { if (next instanceof LabelNode l && leaders.contains(l)) return false; next = next.getNext(); }   // a block starts there
        return next instanceof MethodInsnNode mi && mi.getOpcode() == Opcodes.INVOKESPECIAL && mi.name.equals("<init>") && mi.desc.equals("(Ljava/lang/String;)V")
                && throwable(mi.owner);
    }

    /** 2.6's throwable class, or {@code java.lang.Throwable} itself: the superclass chain through the classes of the fixture ({@link #classBytes}), then the JDK's. */
    static boolean throwable(String internal) {
        String c = internal;
        for (int guard = 0; c != null && guard < 64; guard++) {
            if (c.equals("java/lang/Throwable")) return true;
            byte[] b = classBytes.get(c);
            if (b == null) {
                try {
                    for (Class<?> k = Class.forName(c.replace('/', '.'), false, ClassLoader.getPlatformClassLoader()); k != null; k = k.getSuperclass()) if (k == Throwable.class) return true;
                } catch (ClassNotFoundException | LinkageError e) { /* neither analysed nor the JDK's: no superclass known */ }
                return false;
            }
            c = new ClassReader(b).getSuperName();
        }
        return false;
    }
    /** The class files of the fixture being judged (set by {@link #one}). */
    static Map<String, byte[]> classBytes = Map.of();

    /**
     * M4-T2a step-5 fourth sweep: a reason of the golden that only M4's rows give, read at its instruction. L39's row: a call whose
     * resolved method is a method of a record class with an {@code invokedynamic} in its code is {@code INVOKEDYNAMIC} at the call
     * instruction (section 7), an {@code invokevirtual}, {@code invokeinterface} or {@code invokespecial}: before M4 the code was given
     * at an {@code invokedynamic} only.
     */
    static boolean m3Row(Map<String, Object> x, Relift reader) {
        // M5-T1d reviewer step: a row at a static read is the reading's (staticRows judges it): an extracted read's rows (the walk's
        // NULL_ELEMENTS, CLINIT_SIDE_EFFECT) are M5's and left out here; the row of a stage before extraction is an M1 row (withStaticReading)
        if (x.get("at") instanceof Number at && Statics5.staticReadRow(x.get("code"), x.get("detail"))) {
            Statics5.Outcome o = staticReads.getOrDefault(reader.id, Map.of()).get(at.longValue());
            if (o != null) return o.kind == Statics5.Kind.EXTRACTED;
        }
        if (m3Row(x)) return true;
        if (closedTreeTest(x, reader)) return true;   // M6-T4e's reviewer step after the dry run: a closed-tree instanceof's type row of step 3 (7.3)
        if (!"INVOKEDYNAMIC".equals(x.get("code")) || !(x.get("at") instanceof Number at)) return false;
        int op = reader.insnAt(at.intValue()) instanceof MethodInsnNode mi ? mi.getOpcode() : -1;
        return op == Opcodes.INVOKEVIRTUAL || op == Opcodes.INVOKEINTERFACE || op == Opcodes.INVOKESPECIAL;
    }

    // ----------------------------------------------------------- M6-T4e's reviewer step after the triage dry run: closed-tree tests
    /**
     * docs/ir-spec.md 3.2.4 and 7.3: "The lifter writes it [the test] for `instanceof P` only when P is accessible to the caller (public or
     * in its package), as well as the same-tree condition. ... Every other `instanceof`, including one on an interface or between two trees,
     * stays `UNSUPPORTED_INSN:instanceof`"; section 7.3: "an `instanceof` whose class is in no closed tree or is not accessible to the caller
     * stays at step 1. Only an `instanceof` of an accessible class in a closed tree is decided at step 3: it is the test of 3.2.4 or the type
     * row `UNSUPPORTED_INSN:instanceof`". So Relift's (M1) {@code UNSUPPORTED_INSN:instanceof} at an {@code instanceof P} is an instruction
     * of M6 (the method a later lifter's, {@link #laterReason}) when P is a class of a closed tree of the fixture's class files and is
     * accessible to the method's class, and the golden's row there is that step's type row ({@link #m3Row}); at any other {@code instanceof}
     * it is step 1's row, an M1 reason the golden must hold. -Dgoldens.alt=anyInstanceof: every {@code instanceof} M6's (the reading the text
     * rules out, for run.sh's plant).
     */
    static boolean closedTreeTest(Map<String, Object> x, Relift reader) {
        if (!"UNSUPPORTED_INSN".equals(x.get("code")) || !"instanceof".equals(x.get("detail")) || !(x.get("at") instanceof Number at)) return false;
        if (!(reader.insnAt(at.intValue()) instanceof TypeInsnNode t) || t.getOpcode() != Opcodes.INSTANCEOF) return false;
        if ("anyInstanceof".equals(System.getProperty("goldens.alt"))) return true;
        if (!treeClasses.contains(t.desc)) return false;
        return (treeAccess.get(t.desc) & Opcodes.ACC_PUBLIC) != 0 || packageOf(t.desc).equals(packageOf(reader.cn.name));
    }
    static String packageOf(String internal) { int i = internal.lastIndexOf('/'); return i < 0 ? "" : internal.substring(0, i); }

    /** The classes of the closed trees of the fixture's class files, internal names, and their access flags (set by {@link #one}). */
    static Set<String> treeClasses = Set.of();
    static Map<String, Integer> treeAccess = new HashMap<>();

    /**
     * docs/ir-spec.md 2.6.1, "Words, on class files", read on the fixture's class files (the run's analysed classes): "A *candidate* is an
     * analysed object class (2.6: analysed, can be written, not throwable) with `ACC_ABSTRACT` and without `ACC_INTERFACE`, whose class file
     * has a `PermittedSubclasses` attribute (JVMS §4.7.31) with at least one entry. ... The *tree* of a candidate R whose superclass
     * (`super_class`) is `java/lang/Object` is the smallest set of classes that holds R and, for each candidate in it, every class that its
     * list names." R's tree is closed when "(c) Every entry of the list of a candidate N of the tree names a class P such that: P is an
     * analysed object class (2.6); P's class file names N as its `super_class` (JVMS §4.1); P is public, or in N's package; Link(P) is linked
     * (L12)" (the fixture's classes are compiled together, so each links), "(d) Every class of the tree is R, a class with `ACC_FINAL`, or a
     * candidate" and "(e) No list of the tree names a class twice". Returns every class of every closed tree.
     */
    static Set<String> closedTreeClasses(Map<String, byte[]> classes) {
        Map<String, ClassNode> cn = new HashMap<>();
        for (var e : classes.entrySet()) { ClassNode n = new ClassNode(); new ClassReader(e.getValue()).accept(n, ClassReader.SKIP_CODE); cn.put(e.getKey(), n); }
        // 2.6, "A class that cannot be written": its name, its superclass's name, a field's name or descriptor breaks 2.2's rule, or two instance
        // fields share a name; and rule 4 of the class set: an analysed class that such a class names as its `super`, and so on up
        Set<String> unwritable = new java.util.HashSet<>();
        for (ClassNode n : cn.values()) {
            boolean bad = !writableName(n.name) || (n.superName != null && !writableName(n.superName));
            Set<String> inst = new java.util.HashSet<>();
            for (FieldNode f : n.fields) {
                if (!writablePart(f.name) || !writableDescriptor(f.desc)) bad = true;
                if ((f.access & Opcodes.ACC_STATIC) == 0 && !inst.add(f.name)) bad = true;
            }
            if (bad) unwritable.add(n.name);
        }
        for (boolean more = true; more; ) {
            more = false;
            for (String u : List.copyOf(unwritable)) { ClassNode n = cn.get(u); if (n != null && n.superName != null && cn.containsKey(n.superName) && unwritable.add(n.superName)) more = true; }
        }
        java.util.function.Predicate<String> object = c -> cn.containsKey(c) && !unwritable.contains(c) && !throwable(c);
        java.util.function.Predicate<String> candidate = c -> object.test(c) && (cn.get(c).access & Opcodes.ACC_ABSTRACT) != 0 && (cn.get(c).access & Opcodes.ACC_INTERFACE) == 0
                && cn.get(c).permittedSubclasses != null && !cn.get(c).permittedSubclasses.isEmpty();
        Set<String> out = new java.util.HashSet<>();
        treeAccess = new HashMap<>();
        for (String r : cn.keySet()) {
            if (!candidate.test(r) || !"java/lang/Object".equals(cn.get(r).superName)) continue;
            List<String> tree = new ArrayList<>(List.of(r));
            boolean closed = true;
            for (int i = 0; i < tree.size(); i++) {
                String nn = tree.get(i);
                if (!candidate.test(nn)) continue;
                List<String> list = cn.get(nn).permittedSubclasses;
                if (new java.util.HashSet<>(list).size() != list.size()) closed = false;                                       // (e)
                for (String p : list) {
                    ClassNode pc = cn.get(p);
                    if (!object.test(p) || !nn.equals(pc.superName) || ((pc.access & Opcodes.ACC_PUBLIC) == 0 && !packageOf(p).equals(packageOf(nn)))) closed = false;   // (c)
                    else if ((pc.access & Opcodes.ACC_FINAL) == 0 && !candidate.test(p)) closed = false;                         // (d)
                    if (!tree.contains(p)) tree.add(p);
                }
            }
            if (closed) for (String c : tree) { out.add(c); treeAccess.put(c, cn.get(c).access); }
        }
        return out;
    }
    /** docs/ir-spec.md 2.2: a part of a name is non-empty Unicode scalar values, none of U+0000 to U+0020, U+007F and `. ; [ / # ( ) < > " \` (an unpaired surrogate is no scalar value). */
    static boolean writablePart(String s) {
        if (s.isEmpty()) return false;
        for (int i = 0; i < s.length(); i++) {
            char c = s.charAt(i);
            if (Character.isHighSurrogate(c) && i + 1 < s.length() && Character.isLowSurrogate(s.charAt(i + 1))) { i++; continue; }
            if (Character.isSurrogate(c) || c <= 0x20 || c == 0x7f || ".;[/#()<>\"\\".indexOf(c) >= 0) return false;
        }
        return true;
    }
    /** An internal class name: its parts between `/`, each by {@link #writablePart}. */
    static boolean writableName(String internal) {
        for (String part : internal.split("/", -1)) if (!writablePart(part)) return false;
        return true;
    }
    /** A field descriptor: the class name of an object type (under any array dimensions) by {@link #writableName}; a scalar's letter holds none. */
    static boolean writableDescriptor(String d) {
        String e = d.replaceFirst("^\\[+", "");
        return !e.startsWith("L") || (e.endsWith(";") && writableName(e.substring(1, e.length() - 1)));
    }

    /** The four codes that M4 gives the lifter (docs/ir-spec.md section 7: L34, L37, L38). */
    static final Set<String> M4_CODES = Set.of("IDENTITY", "MUTABLE_STATIC", "STATIC_ARRAY_WRITE", "UNRESOLVED_DISPATCH");
    /** A record whose reasons hold a code that only M4 writes: Canon (M1-T1a's validator of M1 and M2) knows eight codes, so such a record is never in its document. */
    static boolean m4Code(List<Map<String, Object>> reasons) {
        for (Map<String, Object> x : reasons) if (M4_CODES.contains(x.get("code"))) return true;
        return false;
    }

    /** M5-T1d reviewer step: the outcome of each static read of the fixture's methods by L38 ({@link Statics5}), by method id and offset (set by {@link #one}). */
    static Map<String, Map<Long, Statics5.Outcome>> staticReads = new HashMap<>();

    /** The static reads of a method: offset to outcome, in code order. */
    static Map<Long, Statics5.Outcome> readsOf(Relift r, Statics5 statics) {
        Map<Long, Statics5.Outcome> reads = new LinkedHashMap<>();
        Map<AbstractInsnNode, Integer> at = r.offsets();
        for (AbstractInsnNode n = r.mn.instructions.getFirst(); n != null; n = n.getNext())
            if (n.getOpcode() == Opcodes.GETSTATIC) reads.put((long) at.get(n), statics.read(r.cn, (FieldInsnNode) n));
        return reads;
    }

    /**
     * Relift's generic rows at static reads, read by L38: an unlinked read keeps {@code UNSUPPORTED_INSN:getstatic}; a read refused by a stage
     * before extraction takes that stage's row at the same instruction (its code, its detail for {@code FLOAT} and {@code UNSUPPORTED_TYPE});
     * an extracted read keeps the generic row, which {@link #laterReason} reads as an instruction of M5. The rows stay in section 7's order
     * (offset, code, detail). Returns whether a row was rewritten (the document is then not Relift's as a whole).
     */
    @SuppressWarnings("unchecked")
    static boolean withStaticReading(Map<String, Object> record, Map<Long, Statics5.Outcome> reads) {
        if (!(record.get("refused") instanceof List<?> rows)) return false;
        boolean rewritten = false;
        List<Map<String, Object>> out = new ArrayList<>();
        for (Object o : rows) {
            Map<String, Object> x = (Map<String, Object>) o;
            Statics5.Outcome r = "UNSUPPORTED_INSN".equals(x.get("code")) && "getstatic".equals(x.get("detail")) && x.get("at") instanceof Number at ? reads.get(at.longValue()) : null;
            if (r == null || r.kind != Statics5.Kind.REFUSED) { out.add(x); continue; }
            Map<String, Object> y = new LinkedHashMap<>();
            y.put("code", r.code);
            if (r.detail != null) y.put("detail", r.detail);
            y.put("at", x.get("at"));
            if (x.containsKey("line")) y.put("line", x.get("line"));
            out.add(y);
            rewritten = true;
        }
        if (!rewritten) return false;
        out.sort((p, q) -> {   // Relift's order: rows without an offset first, then by offset, code, detail
            boolean pa = p.get("at") instanceof Number, qa = q.get("at") instanceof Number;
            if (pa != qa) return pa ? 1 : -1;
            long a = pa ? ((Number) p.get("at")).longValue() : 0, b = qa ? ((Number) q.get("at")).longValue() : 0;
            if (a != b) return Long.compare(a, b);
            int c = Relift.compareCodePoints((String) p.get("code"), (String) q.get("code"));
            if (c != 0) return c;
            String d = (String) p.get("detail"), e = (String) q.get("detail");
            if ((d == null) != (e == null)) return d == null ? -1 : 1;
            return d == null ? 0 : Relift.compareCodePoints(d, e);
        });
        record.put("refused", out);
        return true;
    }

    /**
     * The golden's rows at each static read of the method are exactly what L38 gives the read ({@link Statics5}): the generic row for an
     * unlinked read, the stage's row for a refused one, the walk's rows (none, {@code NULL_ELEMENTS}, {@code CLINIT_SIDE_EFFECT}, or both)
     * for an extracted one; a golden with a body has no row. Rows of other codes at the read (none exist in section 7's table for a
     * {@code getstatic}) are not this check's. One line a method with static reads.
     */
    @SuppressWarnings("unchecked")
    static void staticRows(String rel, String id, Map<String, Object> g, Map<Long, Statics5.Outcome> reads) {
        if (reads.isEmpty()) return;
        List<Map<String, Object>> gReasons = g.containsKey("refused") ? (List<Map<String, Object>>) g.get("refused") : List.of();
        List<String> bad = new ArrayList<>(), seen = new ArrayList<>();
        for (var e : reads.entrySet()) {
            long at = e.getKey();
            Statics5.Outcome o = e.getValue();
            List<String> want = new ArrayList<>(), got = new ArrayList<>();
            for (String[] row : o.rows()) want.add(row[0] + (row[1] == null ? "" : ":" + row[1]));
            for (Map<String, Object> x : gReasons)
                if (x.get("at") instanceof Number n && n.longValue() == at && Statics5.staticReadRow(x.get("code"), x.get("detail")))
                    got.add(x.get("code") + (x.containsKey("detail") ? ":" + x.get("detail") : ""));
            if (want.equals(got)) seen.add(at + ": " + o.text());
            else bad.add("at " + at + " L38 gives " + (want.isEmpty() ? "no row (" + o.text() + ")" : String.join(" and ", want)) + ", the golden has " + (got.isEmpty() ? "no row" : String.join(" and ", got)));
        }
        if (bad.isEmpty()) ok(rel + ": " + id + ": the " + reads.size() + " static read(s) are what L38 gives (" + String.join("; ", seen) + ")");
        else fail(rel + ": " + id + ": static read(s) not what L38 gives: " + String.join("; ", bad));
    }

    public static void main(String[] a) throws Exception {
        Path root = Path.of(a[0]).toAbsolutePath(), tmp = Path.of(a[1]).toAbsolutePath();
        Relift.compiler = COMPILER;
        Reemit reemit = new Reemit(Path.of(a[2]));
        List<Path> fixtures = new ArrayList<>();
        if (a.length > 3) for (int i = 3; i < a.length; i++) fixtures.add(Path.of(a[i]).toAbsolutePath());
        else {
            for (String dir : List.of("tests/fixtures/java", "tests/fixtures/review")) {
                if (!Files.isDirectory(root.resolve(dir))) continue;
                try (Stream<Path> s = Files.walk(root.resolve(dir))) {
                    s.filter(p -> p.toString().endsWith(".java")).filter(Goldens::isFixture).filter(Goldens::listsCompiler).sorted().forEach(fixtures::add);
                }
            }
            if (PICK >= 0) {
                int listed = fixtures.size();
                fixtures = pick(root.resolve("tests/fixtures"), fixtures);
                System.out.println("fixtures listed " + listed + ", picked " + fixtures.size() + " by the gate's rule");
            }
        }
        for (Path f : fixtures) {
            String rel = root.resolve("tests/fixtures").relativize(f).toString();
            String stem = rel.substring(0, rel.length() - 5);
            Path ir = root.resolve("tests/fixtures/expected/ir/" + COMPILER).resolve(stem + ".ir.json");
            Path lean = root.resolve("tests/fixtures/expected/lean/" + COMPILER).resolve(stem);
            if (!Files.isRegularFile(ir)) { System.out.println("missing " + rel + ": no golden IR (not judged)"); missing++; continue; }
            checked++;
            Path dir = tmp.resolve(stem.replace('/', '_'));
            try { one(f, rel, ir, lean, dir, reemit); }
            catch (Exception | Error e) { fail(rel + ": " + e); }
        }
        System.out.println(checked + " fixtures judged, " + noM1 + " of them without an M1 record (heads only), " + missing + " without goldens, "
                + skipped + " methods of M2 outside this reader, " + fails + " failures");
        System.exit(fails == 0 ? 0 : 1);
    }

    /** The fixtures the gate judges when it walks the tree (M5-t0cost-f2: -Dpick on run.sh's JVM, without --deep); -1: every one. */
    static final int PICK = Integer.getInteger("pick", -1);

    /**
     * The gate's rule (M5-t0cost-f2): of the fixtures the walk lists (active, of {@link #COMPILER}), the {@link #PICK} whose SHA-256 of
     * {@code "M1-S1:" + <compiler> + ":" + <path under tests/fixtures>} (UTF-8, '/' between names) is the smallest in unsigned byte order,
     * in the order of their paths; every one when there are no more than PICK. The set's name in the hash lets another set that samples
     * the tree by the same rule read other fixtures.
     */
    static List<Path> pick(Path fixturesDir, List<Path> listed) throws Exception {
        if (listed.size() <= PICK) return listed;
        java.security.MessageDigest sha = java.security.MessageDigest.getInstance("SHA-256");
        record Keyed(byte[] key, Path path) {}
        List<Keyed> keyed = new ArrayList<>();
        for (Path p : listed) keyed.add(new Keyed(sha.digest(("M1-S1:" + COMPILER + ":" + fixturesDir.relativize(p).toString().replace('\\', '/')).getBytes(StandardCharsets.UTF_8)), p));
        keyed.sort((x, y) -> java.util.Arrays.compareUnsigned(x.key(), y.key()));
        return keyed.subList(0, PICK).stream().map(Keyed::path).sorted().toList();
    }

    /** The header's `compilers:` line names {@link #COMPILER} (docs/fixture-format.md section 5); a fixture of another compiler is not this judge's. */
    static boolean listsCompiler(Path p) {
        try (var r = Files.newBufferedReader(p, StandardCharsets.UTF_8)) {
            for (String l = r.readLine(); l != null && l.startsWith("//"); l = r.readLine()) {
                Matcher m = Pattern.compile("^// compilers:\\s*(.*?)\\s*$").matcher(l);
                if (m.matches()) for (String c : m.group(1).split(",")) if (c.trim().equals(COMPILER)) return true;
            }
            return false;
        } catch (Exception e) { return false; }
    }

    static boolean isFixture(Path p) {
        try (var r = Files.newBufferedReader(p, StandardCharsets.UTF_8)) { return "// achates-fixture".equals(r.readLine()); }
        catch (Exception e) { return false; }
    }

    /** How this reader reads one method of a golden (see the class comment). */
    enum Scope { M1, M2_ONLY, M1_REASONS_UNDER_M2 }

    @SuppressWarnings("unchecked")
    static void one(Path java, String rel, Path irGolden, Path leanDir, Path dir, Reemit reemit) throws Exception {
        String src = Files.readString(java, StandardCharsets.UTF_8);
        List<String> selectors = new ArrayList<>();
        for (String l : src.split("\n")) {
            if (!l.startsWith("//")) break;
            Matcher m = Pattern.compile("^// method:\\s*(\\S+)\\s*$").matcher(l);
            if (m.matches()) selectors.add(m.group(1));
        }
        Matcher pm = Pattern.compile("(?m)^package\\s+([\\w.]+)\\s*;").matcher(src);
        String pkg = pm.find() ? pm.group(1).replace('.', '/') + "/" : "";
        String stem = java.getFileName().toString().replace(".java", "");
        Map<String, byte[]> classes = Relift.compile(java, dir.resolve("classes"));
        analysed = new java.util.HashSet<>(classes.keySet());   // M4-T2a reviewer step: the class types M4 reads (laterReason, m4Row)
        classBytes = classes;   // M4-T2a step-5 fourth sweep: the superclasses of L29's exception class
        treeClasses = closedTreeClasses(classes);   // M6-T4e's reviewer step after the dry run: 2.6.1 on the fixture's class files
        // section 4 runs this compiler's class files, the ones Relift read (M4-T2a A16: for javac, Canon compiled the same source a second time, with
        // Relift's flags but -proc:none; no annotation processor is on this class path, and on the activation of M4-T2a 173 of the 175 compiles gave
        // the same bytes, the other two a SourceFile of Src.java, Canon's name for the copy of a source with no public class)
        Canon.classesOverride = dir.resolve("classes");
        List<String> entries = Relift.entries(classes, pkg + stem, selectors);

        String want = Files.readString(irGolden, StandardCharsets.UTF_8);
        Map<String, Object> golden = (Map<String, Object>) Canon.Json.parse(want);
        List<Map<String, Object>> goldenMethods = (List<Map<String, Object>>) golden.get("methods");

        // The entries of the header are in the golden; the golden may hold more (the closure's callees, M2-T2c), each derived too.
        List<String> ids = new ArrayList<>();
        for (Map<String, Object> m : goldenMethods) ids.add((String) m.get("id"));
        for (String e : entries) if (!ids.contains(e)) fail(rel + ": the golden has no record of the entry " + e);

        // 1. the spec's document for these ids, read by scope
        Map<String, Map<String, Object>> spec = new LinkedHashMap<>();
        Map<String, Relift> readers = new LinkedHashMap<>();
        for (String id : ids) {
            try { Relift r = new Relift(classes, id); spec.put(id, r.run()); readers.put(id, r); }
            catch (RuntimeException e) { fail(rel + ": " + id + ": sections 2, 6 and 7 give no record (" + e.getMessage() + ")"); }
        }
        List<Map<String, Object>> inScope = new ArrayList<>();   // the golden's records this reader vouches for, in the golden's order
        boolean whole = true;                                    // every method is of the M1 kind: the document is judged as a whole
        // M5-T1d reviewer step: each static read by L38 (Statics5); Relift's generic rows read as the outcomes say (withStaticReading)
        staticReads = new HashMap<>();
        Statics5 statics = new Statics5(classes);
        for (var e : readers.entrySet()) {
            Map<Long, Statics5.Outcome> reads;
            try { reads = readsOf(e.getValue(), statics); }
            catch (RuntimeException | Error x) { fail(rel + ": " + e.getKey() + ": the reading of L38 failed (" + x + ")"); continue; }
            staticReads.put(e.getKey(), reads);
            if (withStaticReading(spec.get(e.getKey()), reads)) whole = false;   // a row of M5 in the record: not Relift's document as a whole
        }
        for (Map<String, Object> g : goldenMethods) {
            String id = (String) g.get("id");
            Map<String, Object> r = spec.get(id);
            if (r == null) continue;
            staticRows(rel, id, g, staticReads.getOrDefault(id, Map.of()));
            List<Map<String, Object>> rReasons = r.containsKey("refused") ? (List<Map<String, Object>>) r.get("refused") : null;
            List<Map<String, Object>> m1Reasons = new ArrayList<>();
            boolean m2Insn = false;
            if (rReasons != null) for (Map<String, Object> x : rReasons) {
                if (laterReason(x, readers.get(id))) m2Insn = true; else m1Reasons.add(x);   // an instruction or a type of M2 or M3 (M3-T1c): the method is a later lifter's
            }
            Scope scope = !m2Insn ? Scope.M1 : m1Reasons.isEmpty() ? Scope.M2_ONLY : Scope.M1_REASONS_UNDER_M2;
            if (scope != Scope.M1) whole = false;
            switch (scope) {
                case M1 -> {
                    inScope.add(g);
                    String w = methodText(g), s = methodText(r);
                    if (w.equals(s)) ok(rel + ": " + id + ": the golden's record is what sections 2, 6 and 7 give");
                    else fail(rel + ": " + id + ": the golden's record differs from the spec's" + firstDifference(w, s, "golden", "spec"));
                }
                case M2_ONLY -> {
                    boolean lifted = !g.containsKey("refused");
                    List<Map<String, Object>> gReasons = lifted ? List.of() : (List<Map<String, Object>>) g.get("refused");
                    String why = lifted ? null : m2Refusal(withoutM3Rows(gReasons, readers.get(id)), readers.get(id));
                    if (why == null) skip(rel + ": " + id + ": " + (lifted ? "a body" : "a refusal") + " of the M2 lifter (M1 refuses "
                            + mnemonics(rReasons) + "): outside this M1 reader");
                    else fail(rel + ": " + id + ": M1 refuses it for " + mnemonics(rReasons) + " alone, so M2 must model it or refuse it with reasons "
                            + "of section 7 that the M1 scan cannot give (" + why + "); the golden refuses it with " + reasonText(gReasons));
                }
                case M1_REASONS_UNDER_M2 -> {
                    if (!g.containsKey("refused")) { fail(rel + ": " + id + ": the golden has a body, the spec refuses it for " + reasonText(m1Reasons)); break; }
                    List<Map<String, Object>> gReasons = (List<Map<String, Object>>) g.get("refused");
                    List<Map<String, Object>> gM1 = new ArrayList<>();
                    Set<Long> calls = readers.get(id).callOffsets();
                    boolean irreducible = false;
                    for (Map<String, Object> x : gReasons) {
                        if ("IRREDUCIBLE_CFG".equals(x.get("code"))) irreducible = true;
                        else if (!"UNKNOWN_EXTERNAL".equals(x.get("code")) && !isCallRow(x, calls) && !m3Row(x, readers.get(id))) gM1.add(x);
                    }
                    if (irreducible) { fail(rel + ": " + id + ": the spec refuses it at step 1 (" + reasonText(m1Reasons) + "), yet the golden has IRREDUCIBLE_CFG, "
                            + "which step 3 gives only when steps 1 and 2 found nothing"); break; }
                    String w = reasonText(gM1), s = reasonText(m1Reasons);
                    if (w.equals(s) && m4Code(gReasons)) {
                        ok(rel + ": " + id + ": refused; the golden's M1 reasons are the spec's (" + mnemonics(rReasons) + "; a code of M4 beside them: the record is left out of "
                                + "Canon's document, which knows the codes of M1 and M2)");
                    } else if (w.equals(s)) {
                        inScope.add(g);
                        ok(rel + ": " + id + ": refused; the golden's M1 reasons are the spec's (" + mnemonics(rReasons) + " and "
                                + (gReasons.size() - gM1.size()) + " M2 reason(s) are the M2 lifter's)");
                    } else fail(rel + ": " + id + ": refused, but the golden's M1 reasons " + w + " are not the spec's " + s);
                }
            }
        }
        if (whole) {
            String got = Canon.Canonical.document(Relift.lift(classes, ids));
            if (want.equals(got)) ok(rel + ": the golden IR is the document sections 2, 6 and 7 give (" + ids.size() + " entries)");
            else fail(rel + ": the golden IR differs from the spec's document" + firstDifference(want, got, "golden", "spec"));
        } else {
            // the in-scope records must stand in the golden in their canonical bytes (the M2 records are the M2-T1a reader's)
            int absent = 0;
            for (Map<String, Object> g : inScope) if (!want.contains(methodText(g))) { absent++; fail(rel + ": " + g.get("id") + ": its record in the golden is not canonical (section 9)"); }
            if (absent == 0) ok(rel + ": the " + inScope.size() + " M1 record(s) of the golden are canonical bytes; " + (goldenMethods.size() - inScope.size()) + " record(s) of M2 left to the M2 readers");
        }

        // 2. canonical, valid, and section 4 against the JVM (the M1-T1a reviewer's Canon; its line check is for one-line fixtures only).
        // A golden with no record of the M1 kind has nothing for Canon: it is not validated as an empty document (M2-R2).
        Map<String, Object> restricted = whole ? golden : document(inScope);
        if (!whole && inScope.isEmpty()) {
            skipFixture(rel + ": no record of the M1 kind (" + goldenMethods.size() + " of the M2 lifter): the records, the JVM run and the definitions are the M2 "
                    + "readers' and the differential's; the heads of the modules are judged");
        } else {
            String restrictedText = whole ? want : Canon.Canonical.document(restricted);
            int before = Canon.fails;
            Canon.checkDocument(rel, restrictedText, src, dir.resolve("canon"), null);
            if (Canon.fails > before) { fails += Canon.fails - before; }
        }

        // 3. the Lean modules (M3-T4b: the head of Funs lists the methods the checker rejects, from the manifest golden beside the IR golden)
        reemit.setManifest(manifestOf(irGolden));
        Map<String, String> modules;
        // M4-T4b reviewer step: the class records of the golden go with the records this reader writes, for Types and the formats of Bridge
        Map<String, Object> forEmit = restricted;
        if (!whole && golden.containsKey("classes")) { forEmit = new LinkedHashMap<>(restricted); forEmit.put("classes", golden.get("classes")); }
        // M5-T1c reviewer step: the golden's constant records go with them, for Consts (Reemit.consts); a record that reads one is outside this reader (m5Record)
        if (!whole && golden.containsKey("constants")) { forEmit = new LinkedHashMap<>(forEmit); forEmit.put("constants", golden.get("constants")); }
        try { modules = reemit.emit(forEmit, goldenMethods); }
        catch (RuntimeException e) { fail(rel + ": docs/naming.md refuses this document: " + e.getMessage()); return; }
        for (var e : modules.entrySet()) {
            Path g = leanDir.resolve(e.getKey() + ".lean");
            if (!Files.isRegularFile(g)) { fail(rel + ": no golden " + g.getFileName()); continue; }
            String goldenText = Files.readString(g, StandardCharsets.UTF_8);
            if (whole || e.getKey().equals("Types") || e.getKey().equals("Consts")) {
                if (goldenText.equals(e.getValue())) ok(rel + ": " + e.getKey() + ".lean is what docs/naming.md gives");
                else fail(rel + ": " + e.getKey() + ".lean differs from docs/naming.md's text" + firstDifference(goldenText, e.getValue(), "golden", "naming"));
                continue;
            }
            // the head is what naming gives for every record of the golden (Funs: the refusal comments of the M2 lifter's refusals too);
            // each in-scope definition stands verbatim in the golden (as a block, or as the last definition of the module)
            List<String> blocks = Reemit.blocks(e.getKey(), e.getValue());
            String head = e.getKey().equals("Funs") ? reemit.funsHead(goldenMethods) : blocks.get(0);
            int bad = 0;
            if (!goldenText.startsWith(head)) { bad++; fail(rel + ": " + e.getKey() + ".lean does not start with the text docs/naming.md gives" + firstDifference(goldenText, head, "golden", "naming")); }
            for (int i = 1; i < blocks.size(); i++) {
                String b = blocks.get(i);
                boolean found = goldenText.contains(b) || (b.endsWith("\n\n") && goldenText.endsWith(b.substring(0, b.length() - 1)));
                if (!found) { bad++; fail(rel + ": " + e.getKey() + ".lean lacks the text docs/naming.md gives for an M1 method:\n" + b); }
            }
            if (bad == 0) ok(rel + ": " + e.getKey() + ".lean holds what docs/naming.md gives for its head and the " + (blocks.size() - 1) + " M1 part(s) of it");
        }
    }

    /** The entries of the manifest golden beside an IR golden (tests/fixtures/expected/manifest/<compiler>/<stem>.manifest.json), or null when there is none. */
    @SuppressWarnings("unchecked")
    static List<Object> manifestOf(Path irGolden) throws Exception {
        String s = irGolden.toString().replace("/expected/ir/", "/expected/manifest/");
        Path m = Path.of(s.substring(0, s.length() - ".ir.json".length()) + ".manifest.json");
        if (!Files.isRegularFile(m)) return null;
        return (List<Object>) ((Map<String, Object>) Canon.Json.parse(Files.readString(m, StandardCharsets.UTF_8))).get("methods");
    }

    /** A document with these method records, in this order. */
    static Map<String, Object> document(List<Map<String, Object>> methods) {
        Map<String, Object> doc = new LinkedHashMap<>();
        doc.put("schema", "achates-ir/0.1");
        doc.put("methods", new ArrayList<Object>(methods));
        return doc;
    }

    /** The canonical bytes of one method record, as it stands in a document (section 9). */
    static String methodText(Map<String, Object> m) {
        String doc = Canon.Canonical.document(document(List.of(m)));
        int from = doc.indexOf("  \"methods\": [\n") + "  \"methods\": [\n".length();
        int to = doc.lastIndexOf("\n  ]\n}\n");
        return doc.substring(from, to);
    }

    /** The L19 row of step 1: {@code UNSUPPORTED_INSN:invokestatic} at one of the method's calls. */
    static boolean isCallRow(Map<String, Object> x, Set<Long> calls) {
        return "UNSUPPORTED_INSN".equals(x.get("code")) && "invokestatic".equals(x.get("detail")) && x.get("at") instanceof Number n && calls.contains(n.longValue());
    }

    /**
     * For a method the M1 scan refuses for M2 instructions alone: are the golden's reasons ones section 7 lets the M2 lifter and
     * structurer give it? Step 1 can give only the L19 row ({@link #isCallRow}); step 2, only if step 1 gave nothing, the lowest
     * unreachable instruction ({@link Relift#unreachable}); step 3, only if steps 1 and 2 gave nothing, {@code IRREDUCIBLE_CFG};
     * step 4 {@code UNKNOWN_EXTERNAL} in any case. Null when they fit, else why not.
     */
    static String m2Refusal(List<Map<String, Object>> gReasons, Relift reader) {
        Set<Long> calls = reader.callOffsets();
        Relift.Reason dead = reader.unreachable();
        List<Map<String, Object>> step1 = new ArrayList<>(), other = new ArrayList<>();
        boolean irreducible = false;
        for (Map<String, Object> x : gReasons) {
            if ("UNKNOWN_EXTERNAL".equals(x.get("code"))) continue;
            if ("IRREDUCIBLE_CFG".equals(x.get("code"))) { irreducible = true; continue; }
            if (isCallRow(x, calls)) step1.add(x); else other.add(x);
        }
        if (!step1.isEmpty() && irreducible) return "IRREDUCIBLE_CFG beside the step 1 reason(s) " + reasonText(step1) + ": step 3 runs only if steps 1 and 2 found nothing";
        if (other.isEmpty()) return null;
        if (!step1.isEmpty()) return "beside the step 1 reason(s) " + reasonText(step1) + " only UNKNOWN_EXTERNAL can stand, not " + reasonText(other);
        String step2 = dead == null ? "no instruction is unreachable, so step 2 gives nothing" : "step 2 gives " + reasonText(List.of(Relift.json(dead)));
        if (dead != null && other.size() == 1 && reasonText(other).equals(reasonText(List.of(Relift.json(dead)))))
            return irreducible ? "IRREDUCIBLE_CFG beside the step 2 reason " + reasonText(other) + ": step 3 runs only if steps 1 and 2 found nothing" : null;
        return "step 1 can give only UNSUPPORTED_INSN:invokestatic at a call (offsets " + calls + "); " + step2 + "; not " + reasonText(other);
    }

    /**
     * M3-T1c: the golden's reasons that are M3's and not the M2 lifter's, left out before {@link #m2Refusal} asks whether the rest fits
     * section 7's steps 1 to 4 as the M2 reading knows them: the allocation rows ({@link #m3Row}) and the type rows of step 3
     * ({@code UNSUPPORTED_INSN} at an instruction, which fire only when steps 1 and 2 found nothing: every such reason is left out
     * when the golden has no reason of step 1 or 2 that this reader knows).
     */
    static List<Map<String, Object>> withoutM3Rows(List<Map<String, Object>> gReasons, Relift reader) {
        List<Map<String, Object>> out = new ArrayList<>();
        boolean step1or2 = false;
        for (Map<String, Object> x : gReasons) {
            if (m3Row(x, reader)) continue;
            if (!"UNKNOWN_EXTERNAL".equals(x.get("code")) && !"IRREDUCIBLE_CFG".equals(x.get("code")) && !"UNSUPPORTED_INSN".equals(x.get("code"))) step1or2 = true;
            // M4-T2a step-5 fourth sweep: an instruction that M2 translates and that has no row of step 1 (a branch, goto, a switch, lcmp: L16 to
            // L18) is refused only by a type row of step 3 (the block-end rows of L15 and L35: an exception entry at the end of a block) or step 2
            boolean m2Translated = M2_INSNS.contains(x.get("detail")) && !"invokestatic".equals(x.get("detail"));
            if ("UNSUPPORTED_INSN".equals(x.get("code")) && !M3_INSNS.contains(x.get("detail")) && !m2Translated && x.containsKey("at")) {
                if (stackEntryRow(x, reader)) continue;   // M12-S4: step 3's stack-entry row at an instruction M1 translates, read from the class file's frame
                Relift.Reason dead = reader.unreachable();
                if (dead == null || !reasonText(List.of(x)).equals(reasonText(List.of(Relift.json(dead))))) step1or2 = true;   // not step 2's: a step 1 row or a type row
            }
        }
        for (Map<String, Object> x : gReasons) {
            if (m3Row(x, reader)) continue;
            if ("UNSUPPORTED_INSN".equals(x.get("code")) && x.containsKey("at") && !step1or2) continue;   // a type row of step 3 (M3), or step 2's dead instruction: both M3's reading here
            out.add(x);
        }
        return out;
    }

    /**
     * M12-S4: the stack-entry type row of step 3 (docs/ir-spec.md section 7: "A block entered with a stack entry of none of the types
     * I, J, an array, a class type and null (L15)", reason {@code UNSUPPORTED_INSN:<mnemonic of the first instruction of the block>}
     * at that instruction; "The type rows (step 3)": a {@code [I} and a {@code [J} met at a join and kept as an {@code Object}). The row
     * can stand at an instruction that M1 translates and step 1 never refuses ({@code iconst_0} at 9 of
     * {@code spec.JdkArraycopyObjectOperand#fromMerge}, C1-S4, 96e7b60f2), where {@link #withoutM3Rows} read it as a step 1 row. The row
     * is judged here, not taken on its position: the instruction at the offset is the one named and one that {@link Relift#TRANSLATED}
     * holds (step 1 has no row for it), the class file has a frame at it (it starts a block that a branch enters), and that frame's
     * stack holds a reference that is no array and no analysed class ({@link #analysedClassType}): another reference. A row that
     * fails any of the three is read as before (a step 1 row or a type row: the other reasons must then fit step 1's reading).
     */
    static boolean stackEntryRow(Map<String, Object> x, Relift reader) {
        if (!"UNSUPPORTED_INSN".equals(x.get("code")) || !(x.get("at") instanceof Number at)) return false;
        AbstractInsnNode n = reader.insnAt(at.intValue());
        if (n == null || !Relift.TRANSLATED.contains(n.getOpcode()) || !Relift.mnemonic(n).equals(x.get("detail"))) return false;
        FrameNode frame = null;
        for (AbstractInsnNode p = n.getPrevious(); p != null && p.getOpcode() < 0; p = p.getPrevious()) if (p instanceof FrameNode f) { frame = f; break; }
        if (frame == null || frame.stack == null) return false;   // F_SAME, F_APPEND and F_CHOP say the stack is empty
        if (frame.type != Opcodes.F_FULL && frame.type != Opcodes.F_SAME1 && frame.type != Opcodes.F_NEW) return false;
        for (Object entry : frame.stack)
            if (entry instanceof String t && !t.startsWith("[") && !analysedClassType("L" + t + ";")) return true;
        return false;
    }

    static String reasonText(List<Map<String, Object>> reasons) {
        return Canon.Canonical.compact(new ArrayList<Object>(reasons), "reason");
    }

    static String mnemonics(List<Map<String, Object>> reasons) {
        List<String> out = new ArrayList<>();
        for (Map<String, Object> x : reasons) if ("UNSUPPORTED_INSN".equals(x.get("code")) && M2_INSNS.contains(x.get("detail"))) out.add((String) x.get("detail"));
        return String.join(", ", out);
    }

    static String firstDifference(String want, String got, String wantName, String gotName) {
        String[] w = want.split("\n", -1), g = got.split("\n", -1);
        int i = 0;
        while (i < w.length && i < g.length && w[i].equals(g[i])) i++;
        return " at line " + (i + 1) + ":\n   " + wantName + ": " + (i < w.length ? w[i] : "<end>") + "\n   " + gotName + ":   " + (i < g.length ? g[i] : "<end>");
    }
}
