import achates.fixture.Compilers;
import achates.ir.Ir;
import achates.ir.IrWriter;
import achates.lift.BlockForm;
import achates.lift.ClassPath;
import achates.lift.Lifter;
import achates.structure.Structurer;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Random;
import java.util.TreeMap;
import java.util.stream.Stream;
import org.objectweb.asm.ClassReader;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.Label;
import org.objectweb.asm.MethodVisitor;
import org.objectweb.asm.Opcodes;
import org.objectweb.asm.tree.AbstractInsnNode;
import org.objectweb.asm.tree.ClassNode;
import org.objectweb.asm.tree.MethodNode;

/**
 * The M2-T2b review's driver: {@code nop} in the block form (docs/ir-spec.md L21). It reaches the trusted code only through
 * {@code Lifter.liftBlocks}, {@code Lifter.liftDocument}, {@code Structurer.structure} and {@code IrWriter.text}; the judges are
 * the M2-T1a review's tools (Relift2 with L21 added, Spec2, Shapes, Judge), the M2-T1e review's Linked (the second reading with
 * 7.1 and L19's linking) and the M2-T2a review's Structure (the per-class judge and the 13.8 counts).
 * <pre>
 *   java Nop kt <file.kt> <tmp> [expected]      kotlinc's classes of the file: Linked.doc on the primary (bytes = expected =
 *                                               the second reading, valid, the JVM), then the strip check below
 *   java Nop strip asm|kt <file> <tmp> [bare] [with]   L21's claim (C1-S2-f4, round 3): each method read inside or outside the
 *                                               class (i) to (iv) by Klass, as the file declares (`// claim:`); inside, the
 *                                               document of the class equals the document of the same class with its nops taken
 *                                               out but for the six cases, each as stated (the cycle class by Cycles); outside,
 *                                               nothing is compared; with [bare], the class without its nops is judged whole
 *                                               against that expected document, and with [with] the class with them (a listing
 *                                               with `;@` directives is assembled by this set's {@link #assemble})
 *   java Nop built <tmp>                         ASM-built methods with line numbers: a block's offset and line, the flush's
 *                                               line, IRREDUCIBLE_CFG at a nop, a call before a nop and a pop (the exact claims
 *                                               of L21), each against the second reading too
 *   java Nop graphs <count> <seed> <tmp> [max]   the M2-T2a review's random control-flow graphs with nops sprinkled in (leaders,
 *                                               operands, selectors, before returns, nop-only blocks that fall through, nop;goto
 *                                               blocks): Structure.one (Relift2's bytes, valid, 13.8, the JVM) and the strip check;
 *                                               a graph in L21's case (Cycles) is judged by the case and counted apart
 * </pre>
 */
public final class Nop {
    static int oks, fails;
    static void fail(String m) { System.out.println("FAIL " + m); fails++; }
    static void ok(String m) { System.out.println("ok   " + m); oks++; }
    static void note(String m) { System.out.println("note " + m); }

    public static void main(String[] a) throws Exception {
        switch (a[0]) {
            case "kt" -> {
                Path tmp = Path.of(a[2]);
                Linked.Input in = readKt(Path.of(a[1]), tmp);
                Linked.doc(in, tmp, a.length > 3 ? Path.of(a[3]) : null, true);
                oks += Linked.oks; fails += Linked.fails;
                strip(in.name(), in.classes(), in.primaryIds(), in.compiler(), tmp.resolve("strip"), null, null);
            }
            case "print" -> {
                Path tmp = Path.of(a[2]);
                Linked.Input in = readKt(Path.of(a[1]), tmp);
                System.out.print(Linked.trusted(in.classes(), in.primaryIds(), in.compiler(), false));
                System.exit(0);
            }
            case "strip" -> {
                Path tmp = Path.of(a[3]);
                String listing = a[1].equals("asm") ? Files.readString(Path.of(a[2]), StandardCharsets.UTF_8) : null;
                boolean own = listing != null && listing.contains("\n;@");   // the outside fixtures: this set's assembler (newarray, ;@ directives)
                Linked.Input in = own ? new Linked.Input(Path.of(a[2]).getFileName().toString(), assemble(listing), Shapes.primary(listing), "assembler", listing)
                        : a[1].equals("kt") ? readKt(Path.of(a[2]), tmp) : Linked.Input.read(a[1], Path.of(a[2]), tmp);
                Map<String, byte[]> classes = in.classes();
                if (a.length > 5) {   // C1-S2-f4 round 2: the class with its nops (and its debug directives), judged whole
                    Structure.judge(in.name(), classes, in.primary(), in.compiler(), Judge.bounds(in.text()), Path.of(a[5]), tmp.resolve("with"), Judge.INPUTS);
                    oks += Structure.oks; fails += Structure.fails; Structure.oks = 0; Structure.fails = 0;
                }
                strip(in.name(), classes, in.primaryIds(), in.compiler(), tmp.resolve("strip"), cases(in.text()), claims(in.text()), domainClaim(in.text()));
                if (a.length > 4) {   // C1-S2-f4: the class without its nops, judged whole (expected bytes, Relift2, Spec2, 13.8, the JVM)
                    Structure.judge(in.name() + " without its nops", stripped(classes), in.primary(), in.compiler(), Judge.bounds(in.text()), Path.of(a[4]), tmp.resolve("bare"), Judge.INPUTS);
                    oks += Structure.oks; fails += Structure.fails;
                }
            }
            case "built" -> built(Path.of(a[1]));
            case "graphs" -> graphs(Integer.parseInt(a[1]), Long.parseLong(a[2]), Path.of(a[3]), a.length > 4 ? Integer.parseInt(a[4]) : 15);
            default -> throw new IllegalArgumentException("kt | print | strip | built | graphs");
        }
        if (!Klass.counts.isEmpty()) System.out.println("domain counts: " + Klass.counts);
        System.out.println(oks + " ok, " + fails + " failed");
        System.exit(fails == 0 ? 0 : 1);
    }

    // ------------------------------------------------------------------ kotlinc

    /** The classes kotlinc (the pinned one, run as the fixture build runs it) writes for the file; the primary is {@code <Stem>Kt}. */
    static Linked.Input readKt(Path file, Path tmp) throws Exception {
        Path out = tmp.resolve("kotlinc");
        Files.createDirectories(out);
        List<Compilers.Problem> problems = Compilers.compile("kotlinc", file, out);
        if (!problems.isEmpty()) throw new IllegalStateException("kotlinc refuses " + file + ": " + problems);
        Map<String, byte[]> classes = new TreeMap<>();
        try (Stream<Path> s = Files.walk(out)) {
            for (Path p : (Iterable<Path>) s.filter(x -> x.toString().endsWith(".class"))::iterator) {
                classes.put(out.relativize(p).toString().replace(java.io.File.separatorChar, '/').replaceAll("\\.class$", ""), Files.readAllBytes(p));
            }
        }
        String stem = file.getFileName().toString().replaceAll("\\.kt$", "");
        String primary = null;
        for (String c : classes.keySet()) if (c.equals(stem + "Kt") || c.endsWith("/" + stem + "Kt")) primary = c;
        if (primary == null) throw new IllegalStateException("no class " + stem + "Kt among " + classes.keySet());
        return new Linked.Input(file.getFileName().toString(), classes, primary, "kotlinc", Files.readString(file, StandardCharsets.UTF_8));
    }

    // ------------------------------------------------------------------ the strip check (L21's claim)

    /**
     * L21's "taking the nops out" (C1-S2-f4, round 3), as the text defines it: every NOP node removed, every other instruction kept
     * with its opcode and operands; labels move with the instructions, so every offset the class file holds (targets, exception
     * ranges, LineNumberTable, LocalVariableTable and its type table, type annotations, frames, an uninitialized type's new) becomes
     * the same instruction's, and a nop's the next other instruction's (the end of the code when none follows); the LineNumberTable
     * in the order of the old offsets (ASM writes it in the order of the instruction list, one offset's entries in the table's
     * order), the LocalVariableTable in its order; of the StackMapTable frames that fall on one instruction the last kept (read
     * expanded, written as they are: nothing recomputed); a switch's padding of its new offset (ASM's writer); max_stack and
     * max_locals as they were.
     */
    static Map<String, byte[]> stripped(Map<String, byte[]> classes) {
        Map<String, byte[]> out = new TreeMap<>();
        for (var e : classes.entrySet()) {
            ClassNode cn = new ClassNode();
            new ClassReader(e.getValue()).accept(cn, ClassReader.EXPAND_FRAMES);
            for (MethodNode m : cn.methods) {
                List<AbstractInsnNode> drop = new ArrayList<>();
                for (AbstractInsnNode n : m.instructions) if (n.getOpcode() == Opcodes.NOP) drop.add(n);
                for (AbstractInsnNode n : drop) m.instructions.remove(n);
                drop.clear();
                AbstractInsnNode pending = null;   // the last frame since the last instruction
                for (AbstractInsnNode n : m.instructions) {
                    if (n instanceof org.objectweb.asm.tree.FrameNode) { if (pending != null) drop.add(pending); pending = n; }
                    else if (n.getOpcode() >= 0) pending = null;
                }
                for (AbstractInsnNode n : drop) m.instructions.remove(n);
            }
            ClassWriter cw = new ClassWriter(0);
            cn.accept(cw);
            out.put(e.getKey(), cw.toByteArray());
        }
        return out;
    }

    static String document(Map<String, byte[]> classes, List<String> ids, String compiler) throws Exception {
        return IrWriter.text(Lifter.liftDocument(ClassPath.ofClasses(Linked.binaryNamed(classes)), ids, Ir.Compiler.valueOf(compiler), false, Structurer::structure));
    }

    static int nopCount(Map<String, byte[]> classes) {
        int n = 0;
        for (byte[] b : classes.values()) {
            ClassNode cn = new ClassNode();
            new ClassReader(b).accept(cn, ClassReader.SKIP_DEBUG | ClassReader.SKIP_FRAMES);
            for (MethodNode m : cn.methods) for (AbstractInsnNode i : m.instructions) if (i.getOpcode() == Opcodes.NOP) n++;
        }
        return n;
    }

    /**
     * L21's third and fourth sub-bullets (C1-S2-f4, round 4; the domain in {@link #strip}): for each method of {@code ids}, its record in the class with its nops
     * against its record in the same class with every nop taken out ({@link #stripped}). Inside the class (i) to (iv) ({@link
     * Klass}, read from the class with its nops) the two are equal but in the six cases, each excused only as it is stated; outside
     * it no equality is asked (each side is judged as any method where the set judges it). A file declares each method's class with
     * `// claim: <method><desc> inside|outside` lines (`*` for every method); a file with none declares every method inside.
     */
    static void strip(String name, Map<String, byte[]> classes, List<String> ids, String compiler, Path tmp, Map<String, String> declared, Map<String, String> claims) throws Exception {
        strip(name, classes, ids, compiler, tmp, declared, claims, "inside");
    }

    static void strip(String name, Map<String, byte[]> classes, List<String> ids, String compiler, Path tmp, Map<String, String> declared, Map<String, String> claims, String domainClaim) throws Exception {
        int nops = nopCount(classes);
        Map<String, byte[]> bare = stripped(classes);
        // C1-S2-f4 round 3: the transform is defined for a class that the pinned JVM loads and links with its nops and without them;
        // round 5: and whose every method's code meets the verifier condition (Klass.condition). A file declares itself outside the
        // domain with `// domain: outside` (the set's own reading must agree); one that declares nothing is in it, and one outside it
        // is not compared (nothing is said of it), only counted. In the domain, the text's consequence must hold (a "CONSEQUENCE" is
        // a failure of the text).
        String dom = Klass.domain(classes, bare);
        for (String n : Klass.notes) note(name + ": strip: " + n);
        if (dom != null && dom.startsWith("CONSEQUENCE")) { fail(name + ": strip: the classes are in the domain, and the text's consequence fails: " + dom); return; }
        if (dom != null && domainClaim.equals("outside")) { declaredOutsideDomain++; ok(name + ": strip: the classes are outside the domain, as the file declares: " + dom); return; }
        if (dom != null) { outsideDomain++; note(name + ": strip: outside the domain, not compared: " + dom); ok(name + ": strip: the classes are outside the domain (L21: the JVM does not load and link both forms, or the code fails the verifier condition)"); return; }
        if (domainClaim.equals("outside")) { fail(name + ": strip: the file is declared outside the domain, and Klass reads it in it"); return; }
        String a, b;
        try { a = document(classes, ids, compiler); b = document(bare, ids, compiler); }
        catch (Throwable t) { fail(name + ": strip: a lift fails: " + t); return; }
        if (tmp != null) { Files.createDirectories(tmp); Files.writeString(tmp.resolve("with-nops.ir.json"), a); Files.writeString(tmp.resolve("without-nops.ir.json"), b); }
        stripCompare(name + " (" + nops + " nops)", a, b, classes, declared, claims);
    }

    static int declaredOutsideDomain;

    /** The `// domain: inside|outside` line of a fixture's header (C1-S2-f4, round 5): what the reviewer read from the text's domain for the file's classes; "inside" when absent. */
    static String domainClaim(String text) {
        if (text == null) return "inside";
        for (String line : text.split("\n")) {
            if (!line.startsWith("//")) break;
            java.util.regex.Matcher c = java.util.regex.Pattern.compile("^// domain:\\s*(inside|outside)\\s*$").matcher(line);
            if (c.matches()) return c.group(1);
        }
        return "inside";
    }

    static int outsideDomain;

    /**
     * The `// case: <name><desc> member|both|none` lines of a fixture's header (C1-S2-f4): what the reviewer derived from L21's
     * text for each method (in L21's case; a cycle of trivial blocks with two entries that is refused both ways; neither). Null
     * when the file has none: then no method may read as a member.
     */
    static Map<String, String> cases(String text) {
        Map<String, String> m = new LinkedHashMap<>();
        if (text == null) return null;
        for (String line : text.split("\n")) {
            if (!line.startsWith("//")) break;
            java.util.regex.Matcher c = java.util.regex.Pattern.compile("^// case:\\s*(\\S+)\\s+(member|both|none)\\s*$").matcher(line);
            if (c.matches()) m.put(c.group(1), c.group(2));
        }
        return m.isEmpty() ? null : m;
    }

    /** The `// claim: <name><desc>|* inside|outside` lines of a fixture's header (C1-S2-f4, round 2); null when the file has none (every method inside). */
    static Map<String, String> claims(String text) {
        Map<String, String> m = new LinkedHashMap<>();
        if (text == null) return null;
        for (String line : text.split("\n")) {
            if (!line.startsWith("//")) break;
            java.util.regex.Matcher c = java.util.regex.Pattern.compile("^// claim:\\s*(\\S+)\\s+(inside|outside)\\s*$").matcher(line);
            if (c.matches()) m.put(c.group(1), c.group(2));
        }
        return m.isEmpty() ? null : m;
    }

    /**
     * The M2-T1a review's assembler (Shapes) with what this set's outside fixtures need beside it (C1-S2-f4, round 2): `newarray
     * <type>`, and three directives that Shapes reads as comments, each on a line of its own: `;@line <n>` puts a LineNumberTable
     * entry on the next instruction; `;@var <slot> <name> <descriptor> <start> <end>` a LocalVariableTable entry between two labels;
     * `;@catch <class> <start> <end> <handler>` an exception-table entry (before the labels it names). Every other instruction is
     * Shapes' (its {@code insn}); `.class [final] <name> <major>` and `.method` as Shapes reads them; no `.super`, `.field`.
     */
    static Map<String, byte[]> assemble(String listing) {
        Map<String, byte[]> out = new LinkedHashMap<>();
        ClassWriter cw = null;
        String cls = null;
        MethodVisitor mv = null;
        Map<String, Label> labels = null;
        List<String[]> vars = new ArrayList<>();
        Integer line = null;
        for (String raw : listing.split("\n")) {
            if (raw.startsWith("//")) continue;
            String l = raw.strip();
            if (l.startsWith(";@")) {
                String[] d = l.substring(2).strip().split("\\s+");
                switch (d[0]) {
                    case "line" -> line = Integer.parseInt(d[1]);
                    case "var" -> vars.add(d);
                    case "catch" -> mv.visitTryCatchBlock(Shapes.label(labels, d[2]), Shapes.label(labels, d[3]), Shapes.label(labels, d[4]), d[1].equals("any") ? null : d[1]);
                    default -> throw new IllegalArgumentException("unknown directive " + l);
                }
                continue;
            }
            int semi = l.indexOf(';');
            if (semi >= 0 && (semi == 0 || Character.isWhitespace(l.charAt(semi - 1)))) l = l.substring(0, semi).strip();
            if (l.isEmpty()) continue;
            String[] t = l.split("\\s+");
            if (t[0].equals(".class")) {
                if (cw != null) { cw.visitEnd(); out.put(cls, cw.toByteArray()); }
                int i = 1, access = Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER;
                if (t[i].equals("final")) { access |= Opcodes.ACC_FINAL; i++; }
                cls = t[i];
                int major = Integer.parseInt(t[i + 1]);
                cw = new ClassWriter(major >= 50 ? ClassWriter.COMPUTE_FRAMES | ClassWriter.COMPUTE_MAXS : ClassWriter.COMPUTE_MAXS) {
                    @Override protected String getCommonSuperClass(String a, String b) { return "java/lang/Object"; }
                };
                cw.visit(major, access, cls, null, "java/lang/Object", null);
            } else if (t[0].equals(".method")) {
                int i = 1, access = 0;
                while (List.of("public", "private", "protected", "static", "final").contains(t[i])) {
                    access |= switch (t[i]) { case "public" -> Opcodes.ACC_PUBLIC; case "private" -> Opcodes.ACC_PRIVATE; case "protected" -> Opcodes.ACC_PROTECTED; case "static" -> Opcodes.ACC_STATIC; default -> Opcodes.ACC_FINAL; };
                    i++;
                }
                mv = cw.visitMethod(access, t[i], t[i + 1], null, null);
                mv.visitCode();
                labels = new HashMap<>();
                vars = new ArrayList<>();
            } else if (t[0].equals(".end")) {
                for (String[] v : vars) mv.visitLocalVariable(v[2], v[3], null, Shapes.label(labels, v[4]), Shapes.label(labels, v[5]), Integer.parseInt(v[1]));
                mv.visitMaxs(0, 0);
                mv.visitEnd();
                mv = null;
            } else if (t.length == 1 && t[0].endsWith(":")) {
                mv.visitLabel(Shapes.label(labels, t[0].substring(0, t[0].length() - 1)));
            } else {
                if (line != null) { Label x = new Label(); mv.visitLabel(x); mv.visitLineNumber(line, x); line = null; }
                if (t[0].equals("newarray")) mv.visitIntInsn(Opcodes.NEWARRAY, switch (t[1]) { case "boolean" -> Opcodes.T_BOOLEAN; case "char" -> Opcodes.T_CHAR; case "byte" -> Opcodes.T_BYTE; case "short" -> Opcodes.T_SHORT; case "int" -> Opcodes.T_INT; case "long" -> Opcodes.T_LONG; default -> throw new IllegalArgumentException(l); });
                else Shapes.insn(mv, labels, t, l);
            }
        }
        if (cw != null) { cw.visitEnd(); out.put(cls, cw.toByteArray()); }
        return out;
    }

    static final java.util.Set<String> STEP4 = java.util.Set.of("UNKNOWN_EXTERNAL", "UNRESOLVED_DISPATCH");

    /** A reason as the strip check compares it: `at` left out (case 1), the line kept unless {@code line} is false. */
    static String reason(Map<String, Object> r, boolean line) { return r.get("code") + ":" + r.get("detail") + (line ? "@" + r.get("line") : ""); }

    @SuppressWarnings("unchecked")
    static void stripCompare(String name, String withNops, String without, Map<String, byte[]> classes, Map<String, String> declared, Map<String, String> claims) {
        List<Object> ma = Spec2.l(Spec2.m(Spec2.Json.parse(withNops)).get("methods"));
        List<Object> mb = Spec2.l(Spec2.m(Spec2.Json.parse(without)).get("methods"));
        if (ma.size() != mb.size()) { fail(name + ": strip: " + ma.size() + " records against " + mb.size()); return; }
        int same = 0, outside = 0, inCase = 0, inCaseElsewhere = 0, lines1 = 0, flushes = 0, calls = 0, dead = 0, ldcs = 0, closure = 0, otherMethods = 0;
        Map<String, byte[]> bare = stripped(classes);
        java.util.Set<String> changed = new java.util.HashSet<>();   // the records whose verdict (lifted or refused) the nops change
        for (int i = 0; i < ma.size(); i++) if (Spec2.m(ma.get(i)).containsKey("refused") != Spec2.m(mb.get(i)).containsKey("refused")) changed.add((String) Spec2.m(ma.get(i)).get("id"));
        for (int i = 0; i < ma.size(); i++) {
            Map<String, Object> x = Spec2.m(ma.get(i)), y = Spec2.m(mb.get(i));
            String id = (String) x.get("id");
            if (!id.equals(y.get("id"))) { fail(name + ": strip: record " + i + " is " + id + " against " + y.get("id")); return; }
            if (!classes.containsKey(id.substring(0, id.indexOf('#')).replace('.', '/'))) { closure++; continue; }   // a class of the closure: not this file's
            String key = id.substring(id.indexOf('#') + 1);
            // C1-S2-f4 round 4: the class (i) to (iv), read from the class file with its nops (Klass), against what the file declares
            Klass.Reading kr;
            try { kr = Klass.read(classes, id); } catch (Throwable t) { fail(name + ": strip: " + id + ": Klass cannot read it: " + t); continue; }
            String claim = claims == null ? "inside" : claims.getOrDefault(key, claims.get("*"));
            if (claim == null) { fail(name + ": strip: " + id + " has no `// claim:` line; Klass reads it " + kr.describe()); continue; }
            if (!claim.equals(kr.inside() ? "inside" : "outside")) { fail(name + ": strip: " + id + " is declared " + claim + ", and Klass reads it " + kr.describe()); continue; }
            if (!kr.inside()) { outside++; note(name + ": strip: " + id + " is outside the class, not compared: " + kr.describe()); continue; }
            // case 6: L21's cycle class, read from the class file with its nops (Cycles), checked against what the header declares
            Cycles.Reading rd = Cycles.read(classes, id);
            String got = rd.members() > 0 ? "member" : rd.bothWays() > 0 ? "both" : "none";
            if (declared != null && !declared.containsKey(key)) { fail(name + ": strip: " + id + " has no `// case:` line; Cycles reads it " + rd.describe()); continue; }
            if (declared != null && !declared.get(key).equals(got)) { fail(name + ": strip: " + id + " is declared " + declared.get(key) + ", and Cycles reads it " + rd.describe()); continue; }
            if (declared == null && rd.member()) { fail(name + ": strip: " + id + " has no `// case:` line, and Cycles reads it in L21's case: " + rd.describe()); continue; }
            if (rd.member()) {
                // with the nops: refused IRREDUCIBLE_CFG (13.2: two or more entries); without: the merged cycle has one entry, and the
                // method is lifted unless another part is refused (every cycle with two entries left is one refused both ways)
                boolean irr = x.containsKey("refused") && Spec2.l(x.get("refused")).stream().anyMatch(r -> "IRREDUCIBLE_CFG".equals(Spec2.m(r).get("code")));
                Cycles.Reading rb = Cycles.read(bare, id);
                if (!irr) { fail(name + ": strip: " + id + " is in L21's case (" + rd.describe() + "), and with its nops it is not refused IRREDUCIBLE_CFG: " + x); continue; }
                if (!rb.formed() || rb.members() != 0 || rb.bothWays() != rd.bothWays()) { fail(name + ": strip: " + id + " is in L21's case, and without its nops Cycles reads " + rb.describe() + " (want one entry for the merged cycle)"); continue; }
                if (y.containsKey("refused")) { inCaseElsewhere++; note(name + ": strip: " + id + ": L21's case, refused without its nops for another part: " + y.get("refused")); }
                else inCase++;
                continue;
            }
            Klass.Code code = new Klass.Code(classes, id);
            if (x.containsKey("refused") || y.containsKey("refused")) {
                // refused: the same reasons in the same order with the same code, detail and line; `at` apart (case 1), the line of an
                // IRREDUCIBLE_CFG at a nop (case 1), the dead nop of step 2 (case 4) and the ldc of case 5
                List<Map<String, Object>> rx = new ArrayList<>(), ry = new ArrayList<>();
                if (x.containsKey("refused")) for (Object r : Spec2.l(x.get("refused"))) rx.add(Spec2.m(r));
                if (y.containsKey("refused")) for (Object r : Spec2.l(y.get("refused"))) ry.add(Spec2.m(r));
                List<String> why = new ArrayList<>();
                // "Other methods" (7.1): a callee of this class whose verdict the nops change changes this method's record only through
                // the UNKNOWN_EXTERNAL that names it
                boolean others = false;
                // (round 3: only another method's nops, Klass.nopsElsewhere; the text names no channel through a method's own verdict)
                for (List<Map<String, Object>> rs : List.of(rx, ry)) for (Map<String, Object> r : new ArrayList<>(rs)) if ("UNKNOWN_EXTERNAL".equals(r.get("code")) && changed.contains(r.get("detail")) && Klass.nopsElsewhere(classes, (String) r.get("detail"), id)) { rs.remove(r); others = true; }
                if (others) why.add("other methods (7.1)");
                // case 4: the nop that is the lowest-offset instruction no path reaches (step 2 ran, so step 1 found nothing)
                Integer lowest = Klass.lowestDead(code, false), other = Klass.lowestDead(code, true);
                boolean four = false, five = false;
                for (Map<String, Object> r : new ArrayList<>(rx)) {
                    if ("UNSUPPORTED_INSN".equals(r.get("code")) && "nop".equals(r.get("detail")) && lowest != null && code.nop(lowest) && r.get("at") instanceof Long at && at.intValue() == code.at(lowest)) {
                        rx.remove(r); four = true; why.add("case 4");
                        if (other != null) {   // without it, step 2 names the lowest other such instruction
                            Map<String, Object> o = new LinkedHashMap<>(r);
                            o.put("detail", org.objectweb.asm.util.Printer.OPCODES[code.insns[other].getOpcode()].toLowerCase(java.util.Locale.ROOT));
                            if (code.line(other) != null) o.put("line", Long.valueOf(code.line(other))); else o.remove("line");
                            rx.add(o);
                        }
                    }
                }
                // case 5: an ldc of a String, nops, then in the same block the call of L29 or L35: refused with the nops (step 1)
                java.util.Set<Integer> ldc5 = Klass.ldcNopCalls(code);
                for (Map<String, Object> r : new ArrayList<>(rx)) if ("UNSUPPORTED_INSN".equals(r.get("code")) && "ldc".equals(r.get("detail")) && r.get("at") instanceof Long at && ldc5.contains(at.intValue())) { rx.remove(r); five = true; why.add("case 5"); }
                // case 1: `at` is not compared; the line of an IRREDUCIBLE_CFG at a block that starts with a nop is not either
                List<String> kx = new ArrayList<>(), ky = new ArrayList<>();
                for (Map<String, Object> r : rx) { boolean nopLine = "IRREDUCIBLE_CFG".equals(r.get("code")) && r.get("at") instanceof Long at && Klass.nopAt(code, at.intValue()); kx.add(reason(r, !nopLine)); }
                for (Map<String, Object> r : ry) {
                    boolean nopLine = "IRREDUCIBLE_CFG".equals(r.get("code")) && kx.contains(reason(r, false)) && !kx.contains(reason(r, true));
                    ky.add(reason(r, !nopLine));
                    if (nopLine && rx.stream().noneMatch(q -> reason(q, true).equals(reason(r, true)))) why.add("case 1 (line)");
                }
                boolean ok;
                if (four && other == null || five && kx.stream().allMatch(k -> STEP4.contains(k.substring(0, k.indexOf(':'))))) {
                    // step 1 (case 5) or step 2 (case 4) found nothing else, so without the nops the later steps run: the reasons of the
                    // form with the nops are all there, and the others are step 3's (a type row, IRREDUCIBLE_CFG); lifted only when none is left
                    List<String> rest = new ArrayList<>(ky);
                    ok = true;
                    for (String k : kx) ok &= rest.remove(k);
                    for (String k : rest) ok &= k.startsWith("UNSUPPORTED_INSN:") || k.startsWith("IRREDUCIBLE_CFG:") || k.startsWith("IDENTITY:");
                    if (!y.containsKey("refused")) ok = kx.isEmpty();
                } else if (four || five) {
                    List<String> sx = new ArrayList<>(kx), sy = new ArrayList<>(ky);
                    java.util.Collections.sort(sx); java.util.Collections.sort(sy);
                    ok = y.containsKey("refused") && sx.equals(sy);
                } else if (others && (kx.isEmpty() && !y.containsKey("refused") || ky.isEmpty() && !x.containsKey("refused"))) ok = true;
                else ok = x.containsKey("refused") && y.containsKey("refused") && kx.equals(ky);
                if (!ok) { fail(name + ": strip: " + id + " is inside the class (i) to (iv), and its reasons " + kx + " are, without its nops, " + (y.containsKey("refused") ? ky : "none (lifted)") + (why.isEmpty() ? "" : " (" + String.join(", ", why) + ")")); continue; }
                if (why.isEmpty()) same++;
                else { if (four) dead++; if (five) ldcs++; if (why.contains("case 1 (line)")) lines1++; if (others) otherMethods++; note(name + ": strip: " + id + ": " + String.join(", ", why)); }
                continue;
            }
            Inside cmp = new Inside(Klass.flushLines(code));
            List<String> diffs = cmp.notes;
            if (!cmp.eq(x.get("body"), y.get("body"), "body")) { fail(name + ": strip: " + id + " is inside the class (i) to (iv), and it differs without its nops beyond the six cases (" + diffs + ")"); continue; }
            List<Object> lx = new ArrayList<>();
            for (Object l : Spec2.l(x.get("locals"))) if (!cmp.caseThree.contains(Spec2.m(l).get("name"))) lx.add(l);
            if (!cmp.eq(lx, y.get("locals"), "locals")) { fail(name + ": strip: " + id + " has the locals " + x.get("locals") + ", without nops " + y.get("locals")); continue; }
            String names = cmp.names();
            if (names != null) { fail(name + ": strip: " + id + ": the names of the temporaries " + names + " (case 3 lets only the names after its t move down)"); continue; }
            if (cmp.caseThree.size() > Klass.callNopPops(code)) { fail(name + ": strip: " + id + ": " + cmp.caseThree.size() + " temporaries stand for a `call`, and the class has " + Klass.callNopPops(code) + " call(s) that nops separate from a pop"); continue; }
            if (!java.util.Objects.equals(x.get("params"), y.get("params")) || !java.util.Objects.equals(x.get("ret"), y.get("ret")) || !java.util.Objects.equals(x.get("outlines"), y.get("outlines"))) { fail(name + ": strip: " + id + " differs in params, ret or outlines without its nops"); continue; }
            if (diffs.isEmpty()) same++; else { if (cmp.flushes > 0) flushes++; if (!cmp.caseThree.isEmpty()) calls++; note(name + ": strip: " + id + ": " + diffs); }
        }
        ok(name + ": strip: " + (ma.size() - closure - outside) + " method(s) inside the class (i) to (iv): " + same + " equal without their nops, " + flushes + " but for a flush's line (case 2), " + calls + " but for the temporary of a call before nops and a pop (case 3), " + dead + " for a dead nop (case 4), " + ldcs + " for an ldc (case 5), " + lines1 + " for the line of IRREDUCIBLE_CFG at a nop (case 1), " + inCase + " in the cycle class (case 6: refused with the nops, lifted without)" + (inCaseElsewhere > 0 ? ", " + inCaseElsewhere + " in it and refused without for another part" : "") + (otherMethods > 0 ? ", " + otherMethods + " through a callee's verdict (other methods)" : "") + "; " + outside + " outside it" + (closure > 0 ? "; " + closure + " record(s) of the closure" : ""));
        insideCount += ma.size() - closure - outside; outsideCount += outside;
    }

    static int insideCount, outsideCount;

    /**
     * The comparison inside the class (C1-S2-f4, round 3): JSON equality but for case 2 (an `assign` to a stack variable `s<i>`, the
     * flush, and the `assign`s to temporaries that it needs, which open its run, whose line is the line of a nop that ends its block
     * with the nops and the line of the block's last other instruction without them: {@code flushPairs}, read from the class file)
     * and case 3 (`assign(t, call)` with the nops where the form without
     * has the statement `call` with the same target, arguments and line; the temporaries after it may move down by one each).
     */
    static final class Inside {
        /** A temporary's name (2.5): t and k, a decimal number from 1 (round 4: `t0` and `t01` are no temporary's, review C1-S2-f4's A12). */
        static final String TEMP = "t[1-9]\\d*";
        final java.util.Set<String> flushPairs;
        final java.util.Set<String> caseThree = new java.util.LinkedHashSet<>();
        final Map<String, String> names = new HashMap<>();
        final List<String> notes = new ArrayList<>();
        final java.util.Set<Object> flushTemps = java.util.Collections.newSetFromMap(new java.util.IdentityHashMap<>());
        int flushes;
        Inside(java.util.Set<String> flushPairs) { this.flushPairs = flushPairs; }

        static boolean assignTo(Map<?, ?> m, String name) { return "assign".equals(m.get("k")) && m.get("local") instanceof String l && l.matches(name); }

        @SuppressWarnings("unchecked")
        boolean eq(Object a, Object b, String path) {
            if (a instanceof Map<?, ?> ma && b instanceof Map<?, ?> mb) {
                Map<String, Object> x = (Map<String, Object>) ma, y = (Map<String, Object>) mb;
                if ("assign".equals(x.get("k")) && x.get("local") instanceof String t && t.matches(TEMP) && x.get("value") instanceof Map<?, ?> v && "call".equals(((Map<String, Object>) v).get("k")) && "call".equals(y.get("k"))) {
                    Map<String, Object> call = new LinkedHashMap<>((Map<String, Object>) v);
                    if (x.containsKey("line")) call.put("line", x.get("line"));
                    if (eq(call, y, path)) { caseThree.add(t); notes.add(path + " " + t + " := call before nops and a pop, `call` without them (case 3)"); return true; }
                    return false;
                }
                boolean temp = flushTemps.contains(x);
                boolean flush = temp || "assign".equals(x.get("k")) && x.get("local") instanceof String l && l.matches("s\\d+");
                java.util.Set<String> kx = new java.util.HashSet<>(x.keySet()), ky = new java.util.HashSet<>(y.keySet());
                if (flush) { kx.remove("line"); ky.remove("line"); }
                if (!kx.equals(ky)) return false;
                if (flush && !java.util.Objects.equals(x.get("line"), y.get("line"))) {
                    if (!flushPairs.contains(x.get("line") + "/" + y.get("line"))) return false;
                    flushes++;
                    notes.add(path + " " + x.get("local") + " line " + x.get("line") + " / " + y.get("line") + (temp ? " (case 2, a temporary the flush needs)" : " (case 2)"));
                }
                for (String k : kx) {
                    if ((k.equals("local") || k.equals("name")) && x.get(k) instanceof String p && y.get(k) instanceof String q && p.matches(TEMP) && q.matches(TEMP)) {
                        String prev = names.putIfAbsent(p, q);
                        if (prev != null && !prev.equals(q)) return false;
                        continue;
                    }
                    if (!eq(x.get(k), y.get(k), path + "/" + k)) return false;
                }
                return true;
            }
            if (a instanceof List<?> la && b instanceof List<?> lb) {
                if (la.size() != lb.size()) return false;
                // case 2 (round 3): the temporaries the flush needs, L15: an `assign` to a temporary that opens a run of assigns to
                // temporaries and stack variables ending with one to a stack variable (the flush: each entry's temporaries, then
                // `assign(s_i, e)`), every statement of the run on one line
                for (int i = 0; i < la.size(); i++) {
                    if (!(la.get(i) instanceof Map<?, ?> m0) || !assignTo(m0, TEMP)) continue;
                    int j = i;
                    while (j < la.size() && la.get(j) instanceof Map<?, ?> mj && assignTo(mj, TEMP) && java.util.Objects.equals(mj.get("line"), m0.get("line"))) j++;
                    if (j < la.size() && la.get(j) instanceof Map<?, ?> mj && assignTo(mj, "s\\d+") && java.util.Objects.equals(mj.get("line"), m0.get("line")))
                        for (int k = i; k < j; k++) flushTemps.add(la.get(k));
                }
                for (int i = 0; i < la.size(); i++) if (!eq(la.get(i), lb.get(i), path + "[" + i + "]")) return false;
                return true;
            }
            return a == null ? b == null : a.equals(b);
        }

        /** Case 3's names: each other temporary t<j> is t<j - the case-3 temporaries below j> without the nops; null when they are. */
        String names() {
            for (var e : names.entrySet()) {
                if (caseThree.contains(e.getKey())) return e.getKey() + " is named outside its `assign(t, call)`";
                int j = Integer.parseInt(e.getKey().substring(1)), below = 0;
                for (String k : caseThree) if (Integer.parseInt(k.substring(1)) < j) below++;
                if (!e.getValue().equals("t" + (j - below))) return e.getKey() + " is " + e.getValue() + " without the nops";
            }
            return null;
        }
    }

    // ------------------------------------------------------------------ built with lines

    interface Body { void write(MethodVisitor mv, Map<String, Label> l); }

    static Label at(MethodVisitor mv, Map<String, Label> labels, String name) { Label l = labels.computeIfAbsent(name, k -> new Label()); mv.visitLabel(l); return l; }
    static void line(MethodVisitor mv, Map<String, Label> labels, int line) { Label l = new Label(); mv.visitLabel(l); mv.visitLineNumber(line, l); }
    static Label ref(Map<String, Label> labels, String name) { return labels.computeIfAbsent(name, k -> new Label()); }

    static byte[] build(String internal, int version, Map<String, String> descs, Map<String, Body> bodies) {
        ClassWriter cw = new ClassWriter(version >= 50 ? ClassWriter.COMPUTE_FRAMES | ClassWriter.COMPUTE_MAXS : ClassWriter.COMPUTE_MAXS);
        cw.visit(version, Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER, internal, null, "java/lang/Object", null);
        for (var e : bodies.entrySet()) {
            MethodVisitor mv = cw.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, e.getKey(), descs.get(e.getKey()), null, null);
            mv.visitCode();
            e.getValue().write(mv, new HashMap<>());
            mv.visitMaxs(0, 0);
            mv.visitEnd();
        }
        cw.visitEnd();
        return cw.toByteArray();
    }

    /** The statement at {@code path} (indices into code/then/else/body arrays, e.g. "1.body.0") of the method {@code id}. */
    @SuppressWarnings("unchecked")
    static Map<String, Object> stmt(Map<String, Object> doc, String id, String path) {
        for (Object m : Spec2.l(doc.get("methods"))) {
            Map<String, Object> r = Spec2.m(m);
            if (!id.equals(r.get("id"))) continue;
            Object cur = r.get("body");
            for (String p : path.split("\\.")) {
                if (p.matches("\\d+")) cur = ((List<Object>) cur).get(Integer.parseInt(p));
                else cur = ((Map<String, Object>) cur).get(p);
            }
            return (Map<String, Object>) cur;
        }
        throw new IllegalStateException("no method " + id);
    }

    static Map<String, Object> method(Map<String, Object> doc, String id) {
        for (Object m : Spec2.l(doc.get("methods"))) { Map<String, Object> r = Spec2.m(m); if (id.equals(r.get("id"))) return r; }
        throw new IllegalStateException("no method " + id);
    }

    static void built(Path tmp) throws Exception {
        Files.createDirectories(tmp);
        String internal = "review/NopLines";
        Map<String, String> descs = new LinkedHashMap<>();
        Map<String, Body> bodies = new LinkedHashMap<>();
        // 1. the block's offset and line: `iconst_0; istore_1; L: nop; iinc; ...`: the header block is at 2 with the nop's line 11
        descs.put("headerNop", "(I)I");
        bodies.put("headerNop", (mv, l) -> {
            line(mv, l, 10); mv.visitInsn(Opcodes.ICONST_0); mv.visitVarInsn(Opcodes.ISTORE, 1);
            at(mv, l, "L"); line(mv, l, 11); mv.visitInsn(Opcodes.NOP);
            line(mv, l, 12); mv.visitIincInsn(1, 1); mv.visitVarInsn(Opcodes.ILOAD, 1); mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitJumpInsn(Opcodes.IF_ICMPLT, ref(l, "L"));
            line(mv, l, 13); mv.visitVarInsn(Opcodes.ILOAD, 1); mv.visitInsn(Opcodes.IRETURN);
        });
        // 2. the flush after a nop at the end of a block takes the nop's line (23); the same block without the nop gives 22
        descs.put("flushNop", "(II)I");
        bodies.put("flushNop", (mv, l) -> {
            line(mv, l, 20); mv.visitVarInsn(Opcodes.ILOAD, 1); mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitJumpInsn(Opcodes.IFEQ, ref(l, "J"));
            line(mv, l, 21); mv.visitInsn(Opcodes.ICONST_5); mv.visitJumpInsn(Opcodes.GOTO, ref(l, "K"));
            at(mv, l, "J"); line(mv, l, 22); mv.visitIntInsn(Opcodes.BIPUSH, 7); line(mv, l, 23); mv.visitInsn(Opcodes.NOP);
            at(mv, l, "K"); line(mv, l, 24); mv.visitInsn(Opcodes.IADD); mv.visitInsn(Opcodes.IRETURN);
        });
        descs.put("flushNoNop", "(II)I");
        bodies.put("flushNoNop", (mv, l) -> {
            line(mv, l, 20); mv.visitVarInsn(Opcodes.ILOAD, 1); mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitJumpInsn(Opcodes.IFEQ, ref(l, "J"));
            line(mv, l, 21); mv.visitInsn(Opcodes.ICONST_5); mv.visitJumpInsn(Opcodes.GOTO, ref(l, "K"));
            at(mv, l, "J"); line(mv, l, 22); mv.visitIntInsn(Opcodes.BIPUSH, 7);
            at(mv, l, "K"); line(mv, l, 24); mv.visitInsn(Opcodes.IADD); mv.visitInsn(Opcodes.IRETURN);
        });
        // 3. IRREDUCIBLE_CFG at the nop that heads the named block: at 4, line 31 (the iinc after it has line 32)
        descs.put("irreducibleNop", "(I)I");
        bodies.put("irreducibleNop", (mv, l) -> {
            line(mv, l, 30); mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitJumpInsn(Opcodes.IFEQ, ref(l, "B"));
            at(mv, l, "A"); line(mv, l, 31); mv.visitInsn(Opcodes.NOP);
            line(mv, l, 32); mv.visitIincInsn(0, -1); mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitJumpInsn(Opcodes.IFLE, ref(l, "E"));
            at(mv, l, "B"); line(mv, l, 33); mv.visitInsn(Opcodes.NOP); mv.visitIincInsn(0, -2); mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitJumpInsn(Opcodes.IFGT, ref(l, "A"));
            at(mv, l, "E"); line(mv, l, 34); mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitInsn(Opcodes.IRETURN);
        });
        // 4. a call, a nop with a line of its own, then the pop: `t1 := call` at the call's line 40; no statement has line 41 or 42
        descs.put("g", "(I)I");
        bodies.put("g", (mv, l) -> { line(mv, l, 1); mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitInsn(Opcodes.ICONST_2); mv.visitInsn(Opcodes.IMUL); mv.visitInsn(Opcodes.IRETURN); });
        descs.put("callNopPop", "(I)I");
        bodies.put("callNopPop", (mv, l) -> {
            line(mv, l, 40); mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitMethodInsn(Opcodes.INVOKESTATIC, internal, "g", "(I)I", false);
            line(mv, l, 41); mv.visitInsn(Opcodes.NOP);
            line(mv, l, 42); mv.visitInsn(Opcodes.POP);
            line(mv, l, 43); mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitInsn(Opcodes.IRETURN);
        });
        // 5. a nop with a line of its own between two statements gives neither its line: `x := 1` at 50, `return x + 1` at 52
        descs.put("nopOwnLine", "(I)I");
        bodies.put("nopOwnLine", (mv, l) -> {
            line(mv, l, 50); mv.visitInsn(Opcodes.ICONST_1); mv.visitVarInsn(Opcodes.ISTORE, 1);
            line(mv, l, 51); mv.visitInsn(Opcodes.NOP);
            line(mv, l, 52); mv.visitVarInsn(Opcodes.ILOAD, 1); mv.visitInsn(Opcodes.ICONST_1); mv.visitInsn(Opcodes.IADD); mv.visitInsn(Opcodes.IRETURN);
        });
        // 6. a nop that opens a block on its own line, the statement after it on the next: the if's line is the ifeq's (60), the arm's statement 62 (not 61)
        descs.put("armStartsWithNop", "(I)I");
        bodies.put("armStartsWithNop", (mv, l) -> {
            line(mv, l, 60); mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitJumpInsn(Opcodes.IFEQ, ref(l, "E"));
            line(mv, l, 61); mv.visitInsn(Opcodes.NOP);
            line(mv, l, 62); mv.visitIincInsn(0, 7);
            at(mv, l, "E"); line(mv, l, 63); mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitInsn(Opcodes.IRETURN);
        });
        // 7. a nop that carries the only LineNumberTable entry before the next instruction: L10 gives that instruction the entry's line (71)
        descs.put("nopCarriesLine", "(I)I");
        bodies.put("nopCarriesLine", (mv, l) -> {
            line(mv, l, 70); mv.visitInsn(Opcodes.ICONST_1); mv.visitVarInsn(Opcodes.ISTORE, 1);
            line(mv, l, 71); mv.visitInsn(Opcodes.NOP); mv.visitIincInsn(1, 1);
            line(mv, l, 72); mv.visitVarInsn(Opcodes.ILOAD, 1); mv.visitInsn(Opcodes.IRETURN);
        });
        byte[] bytes = build(internal, 52, descs, bodies);
        Map<String, byte[]> classes = Map.of(internal, bytes);
        Files.write(tmp.resolve("NopLines.class"), bytes);
        List<String> ids = Relift2.entries(classes, internal);
        String got;
        try { got = document(classes, ids, "assembler"); }
        catch (Throwable t) { fail("built: the trusted lift fails: " + t); return; }
        Files.writeString(tmp.resolve("built.ir.json"), got);
        String other = Linked.second(classes, ids, "assembler");
        if (other.equals(got)) ok("built: the second reading gives the same bytes (lines and offsets included)");
        else { fail("built: the second reading differs at " + Spec2.firstDiff(other, got)); Files.writeString(tmp.resolve("built.second.json"), other); }
        List<String> errs = Spec2.Validator.validate(got);
        if (errs.isEmpty()) ok("built: valid under Spec2's rules"); else fail("built: Spec2 reports " + errs);
        Map<String, Object> doc = Spec2.m(Spec2.Json.parse(got));
        String p = internal.replace('/', '.') + "#";
        // 1. the block form: the header block is at offset 2 with line 11
        List<BlockForm.Method> blocks = Lifter.liftBlocks(ClassPath.ofClasses(Linked.binaryNamed(classes)), List.of(p + "headerNop(I)I"), Ir.Compiler.assembler);
        BlockForm.Lifted hl = (BlockForm.Lifted) blocks.get(0);
        BlockForm.Block header = hl.blocks().get(1);
        check("built headerNop: the block that starts with the nop is at offset 2 with line 11 (L21), the blocks are " + show(hl), header.at() == 2 && header.line().equals(java.util.Optional.of(11)) && hl.blocks().size() == 3);
        Map<String, Object> loop = stmt(doc, p + "headerNop(I)I", "1");
        check("built headerNop: the loop's body starts with `x := x + 1` at line 12, no statement at line 11: " + loop, "loop".equals(loop.get("k")) && Long.valueOf(12).equals(stmt(doc, p + "headerNop(I)I", "1.body.0").get("line")) && !got.contains("\"line\":11"));
        // 2. the flush's line
        Map<String, Object> f = stmt(doc, p + "flushNop(II)I", "1.then.0");
        check("built flushNop: the flush `s1 := 7` after the nop has the nop's line 23: " + f, "assign".equals(f.get("k")) && "s1".equals(f.get("local")) && Long.valueOf(23).equals(f.get("line")));
        Map<String, Object> f2 = stmt(doc, p + "flushNoNop(II)I", "1.then.0");
        check("built flushNoNop: without the nop the flush has the bipush's line 22: " + f2, "assign".equals(f2.get("k")) && "s1".equals(f2.get("local")) && Long.valueOf(22).equals(f2.get("line")));
        // 3. the irreducible reason
        Map<String, Object> ir = method(doc, p + "irreducibleNop(I)I");
        List<Object> reasons = ir.containsKey("refused") ? Spec2.l(ir.get("refused")) : List.of();
        check("built irreducibleNop: one IRREDUCIBLE_CFG at 4 (the nop) with line 31: " + reasons, reasons.size() == 1 && "IRREDUCIBLE_CFG".equals(Spec2.m(reasons.get(0)).get("code")) && Long.valueOf(4).equals(Spec2.m(reasons.get(0)).get("at")) && Long.valueOf(31).equals(Spec2.m(reasons.get(0)).get("line")));
        // 4. the call
        Map<String, Object> c = stmt(doc, p + "callNopPop(I)I", "0");
        Map<String, Object> cm = method(doc, p + "callNopPop(I)I");
        check("built callNopPop: `t1 := call g` at line 40, one local, and no statement at line 41 or 42: " + cm, "assign".equals(c.get("k")) && "t1".equals(c.get("local")) && Long.valueOf(40).equals(c.get("line")) && Spec2.l(cm.get("locals")).size() == 1 && Spec2.l(cm.get("body")).size() == 2 && !got.contains("\"line\":41") && !got.contains("\"line\":42"));
        // 5. and 6.
        Map<String, Object> nm = method(doc, p + "nopOwnLine(I)I");
        check("built nopOwnLine: `x := 1` at 50 and the return at 52, nothing at 51: " + nm, Long.valueOf(50).equals(stmt(doc, p + "nopOwnLine(I)I", "0").get("line")) && Long.valueOf(52).equals(stmt(doc, p + "nopOwnLine(I)I", "1").get("line")) && !got.contains("\"line\":51"));
        Map<String, Object> am = method(doc, p + "armStartsWithNop(I)I");
        check("built armStartsWithNop: the if at 60, the arm's statement at 62, nothing at 61: " + am, Long.valueOf(60).equals(stmt(doc, p + "armStartsWithNop(I)I", "0").get("line")) && Long.valueOf(62).equals(stmt(doc, p + "armStartsWithNop(I)I", "0.then.0").get("line")) && !got.contains("\"line\":61"));
        check("built nopCarriesLine: the iinc after a nop that holds the line entry 71 has line 71 (L10, by its own offset): " + method(doc, p + "nopCarriesLine(I)I"), Long.valueOf(71).equals(stmt(doc, p + "nopCarriesLine(I)I", "1").get("line")));
        // the JVM on the lifted ones
        Path classDir = tmp.resolve("classes");
        Files.createDirectories(classDir.resolve("review"));
        Files.write(classDir.resolve("review/NopLines.class"), bytes);
        List<String> cmp = Spec2.compare(doc, classDir, Judge.INPUTS, 5, id -> Map.of("*", new long[] {-20, 60}));
        if (cmp.size() == 1 && cmp.get(0).startsWith("agree:")) ok("built: section 4 on the trusted document agrees with the JVM (" + cmp.get(0).substring(6) + " runs)");
        else fail("built: section 4 against the JVM: " + cmp);
        // the strip claim on the built class, lines included (C1-S2-f4 round 3: in the domain, both forms load and link)
        String dom = Klass.domain(classes, stripped(classes));
        if (dom != null) { fail("built: the class is in the domain, and " + dom); return; }
        String bare = document(stripped(classes), ids, "assembler");
        stripCompare("built", got, bare, classes, null, null);
    }

    static String show(BlockForm.Lifted l) {
        StringBuilder sb = new StringBuilder();
        for (BlockForm.Block b : l.blocks()) sb.append(b.number()).append('@').append(b.at()).append(b.line().map(x -> ":" + x).orElse("")).append(' ');
        return sb.toString().strip();
    }

    static void check(String what, boolean holds) { if (holds) ok(what); else fail(what); }

    // ------------------------------------------------------------------ random graphs with nops

    static void nops(MethodVisitor mv, Random r, int max) { int k = r.nextInt(max + 1); for (int i = 0; i < k; i++) mv.visitInsn(Opcodes.NOP); }

    /**
     * The M2-T2a review's {@code Structure.cfg} with nops: 0 to 2 after each label (so a block may start with one, and the first
     * instruction of the method may be one), 0 or 1 between the fuel's iinc and its load, between the operands of a branch,
     * between the selector and the switch, before a goto and before a return; trivial blocks are {@code goto}, {@code nop; goto}
     * or nops alone falling into the next block (kind 4). Graphs with unreachable blocks are not kept.
     */
    static byte[] cfg(Random r, String internal, int n) {
        while (true) {
            int[][] arms = new int[n + 1][];
            int[] kind = new int[n + 1];          // 0 goto, 1 branch, 2 switch, 3 return, 4 nops that fall through
            for (int i = 1; i <= n; i++) {
                int c = r.nextInt(100);
                if (c < 12) { kind[i] = 0; arms[i] = new int[] {1 + r.nextInt(n)}; }                   // trivial: (nop;) goto
                else if (c < 24) { kind[i] = 4; arms[i] = new int[] {i + 1}; }                          // trivial: nops, falls through
                else if (c < 40) { kind[i] = 0; arms[i] = new int[] {1 + r.nextInt(n + 1)}; kind[i] = 5; } // code then goto
                else if (c < 72) { kind[i] = 1; arms[i] = new int[] {1 + r.nextInt(n + 1), i + 1}; }
                else if (c < 88) { kind[i] = 2; int keys = 2 + r.nextInt(3); arms[i] = new int[keys + 1]; for (int j = 0; j <= keys; j++) arms[i][j] = 1 + r.nextInt(n + 1); }
                else { kind[i] = 3; arms[i] = new int[0]; }
            }
            boolean[] seen = new boolean[n + 2];
            ArrayList<Integer> work = new ArrayList<>(List.of(1));
            seen[1] = true;
            while (!work.isEmpty()) {
                int x = work.remove(work.size() - 1);
                if (x > n) continue;
                for (int y : arms[x]) if (y <= n + 1 && !seen[y]) { seen[y] = true; work.add(y); }
            }
            boolean all = seen[n + 1];
            for (int i = 1; i <= n; i++) all &= seen[i];
            if (!all) continue;
            ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_FRAMES | ClassWriter.COMPUTE_MAXS);
            cw.visit(52, Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER, internal, null, "java/lang/Object", null);
            MethodVisitor mv = cw.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "f", "(II)I", null, null);
            mv.visitCode();
            Label[] L = new Label[n + 2];
            for (int i = 0; i < L.length; i++) L[i] = new Label();
            nops(mv, r, 2);
            mv.visitIntInsn(Opcodes.BIPUSH, 30 + r.nextInt(30));
            mv.visitVarInsn(Opcodes.ISTORE, 2);
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            nops(mv, r, 1);
            mv.visitVarInsn(Opcodes.ISTORE, 3);
            for (int i = 1; i <= n; i++) {
                mv.visitLabel(L[i]);
                nops(mv, r, 2);
                if (kind[i] == 4) { if (r.nextBoolean()) mv.visitInsn(Opcodes.NOP); continue; }
                if (kind[i] != 0) {
                    mv.visitIincInsn(2, -1);
                    nops(mv, r, 1);
                    mv.visitVarInsn(Opcodes.ILOAD, 2);
                    mv.visitJumpInsn(Opcodes.IFLE, L[n + 1]);
                    int ops = r.nextInt(3);
                    for (int j = 0; j < ops; j++) {
                        switch (r.nextInt(5)) {
                            case 0 -> mv.visitIincInsn(3, r.nextInt(9) - 4);
                            case 1 -> { mv.visitVarInsn(Opcodes.ILOAD, 3); nops(mv, r, 1); mv.visitVarInsn(Opcodes.ILOAD, r.nextInt(2)); mv.visitInsn(Opcodes.IADD); mv.visitVarInsn(Opcodes.ISTORE, 3); }
                            case 2 -> { mv.visitVarInsn(Opcodes.ILOAD, 3); mv.visitIntInsn(Opcodes.BIPUSH, 3 + r.nextInt(5)); mv.visitInsn(Opcodes.IMUL); nops(mv, r, 1); mv.visitVarInsn(Opcodes.ISTORE, 3); }
                            case 3 -> { mv.visitVarInsn(Opcodes.ILOAD, 3); mv.visitVarInsn(Opcodes.ILOAD, 1); mv.visitInsn(Opcodes.IXOR); mv.visitVarInsn(Opcodes.ISTORE, 3); }
                            default -> { mv.visitVarInsn(Opcodes.ILOAD, 3); mv.visitVarInsn(Opcodes.ILOAD, 1); mv.visitInsn(Opcodes.ICONST_1); nops(mv, r, 1); mv.visitInsn(Opcodes.IOR); mv.visitInsn(Opcodes.IREM); mv.visitVarInsn(Opcodes.ISTORE, 3); }
                        }
                    }
                }
                switch (kind[i]) {
                    case 0, 5 -> { nops(mv, r, 1); mv.visitJumpInsn(Opcodes.GOTO, L[arms[i][0]]); }
                    case 1 -> {
                        if (r.nextBoolean()) { mv.visitVarInsn(Opcodes.ILOAD, 3); nops(mv, r, 1); mv.visitVarInsn(Opcodes.ILOAD, r.nextInt(2)); nops(mv, r, 1); mv.visitJumpInsn(Opcodes.IF_ICMPEQ + r.nextInt(6), L[arms[i][0]]); }
                        else { mv.visitVarInsn(Opcodes.ILOAD, 3); nops(mv, r, 1); mv.visitJumpInsn(Opcodes.IFEQ + r.nextInt(6), L[arms[i][0]]); }
                    }
                    case 2 -> {
                        int keys = arms[i].length - 1;
                        mv.visitVarInsn(Opcodes.ILOAD, 3);
                        mv.visitIntInsn(Opcodes.BIPUSH, keys + 1 + r.nextInt(2));
                        mv.visitInsn(Opcodes.IREM);
                        nops(mv, r, 2);
                        Label[] ks = new Label[keys];
                        for (int j = 0; j < keys; j++) ks[j] = L[arms[i][j]];
                        int low = r.nextInt(3) - 1;
                        mv.visitTableSwitchInsn(low, low + keys - 1, L[arms[i][keys]], ks);
                    }
                    default -> { mv.visitVarInsn(Opcodes.ILOAD, 3); nops(mv, r, 1); mv.visitInsn(Opcodes.IRETURN); }
                }
            }
            mv.visitLabel(L[n + 1]);
            nops(mv, r, 1);
            mv.visitVarInsn(Opcodes.ILOAD, 3);
            mv.visitInsn(Opcodes.IRETURN);
            mv.visitMaxs(0, 0);
            mv.visitEnd();
            cw.visitEnd();
            return cw.toByteArray();
        }
    }

    static void graphs(int count, long seed, Path tmp, int maxBlocks) throws Exception {
        Files.createDirectories(tmp);
        int lifted = 0, withNops = 0, equal = 0, inCase = 0, inCaseLifted = 0, inside = 0;
        for (int k = 0; k < count; k++) {
            long s = seed * 7_919L + k;
            Random r = new Random(s);
            int n = 2 + r.nextInt(k % 4 == 0 ? maxBlocks - 1 : Math.max(1, maxBlocks / 2));
            String internal = "n/G" + k;
            byte[] bytes = cfg(r, internal, n);
            Map<String, byte[]> classes = Map.of(internal, bytes);
            if (nopCount(classes) > 0) withNops++;
            int before = Structure.fails;
            boolean l = Structure.one("graph " + k + " (seed " + s + ", " + n + " blocks, " + nopCount(classes) + " nops)", internal, bytes, "(II)I", tmp, 10, false);
            if (l) lifted++;
            if (Structure.fails > before) { fails += Structure.fails - before; Structure.fails = before; continue; }
            // the strip claim: the same document, offsets apart (an IRREDUCIBLE_CFG reason's `at` moves when nops before it go)
            String id = internal.replace('/', '.') + "#f(II)I";
            // C1-S2-f4 round 3: every graph is in the domain (the pinned JVM loads and links it with its nops and without them) and inside
            // the class (i) to (iv) (ints and longs where a path reaches, no handler, no LocalVariableTable, no call; not <clinit>), read by Klass
            String dom = Klass.domain(classes, stripped(classes));
            if (dom != null) { fail("graph " + k + " (seed " + s + "): every graph is in the domain, and " + dom); continue; }
            Klass.Reading kr = Klass.read(classes, id);
            if (!kr.inside()) { fail("graph " + k + " (seed " + s + "): every graph is inside the class (i) to (iv), and Klass reads it " + kr.describe()); continue; }
            inside++;
            Cycles.Reading rd = Cycles.read(classes, id);
            if (rd.member()) {
                // L21's case (C1-S2-f4), read from the class with its nops: refused IRREDUCIBLE_CFG with them (Structure.one has just
                // judged that record against Relift2), and without them the merged cycle has one entry and the class is judged whole
                // (Relift2's bytes, valid, 13.8, the JVM: an input that reaches the cycle diverges in the model and is skipped)
                inCase++;
                int before2 = Structure.fails;
                try {
                    String a = document(classes, List.of(id), "assembler");
                    if (!a.contains("\"code\":\"IRREDUCIBLE_CFG\"")) fail("graph " + k + " (seed " + s + "): in L21's case (" + rd.describe() + "), and with its nops it is not refused IRREDUCIBLE_CFG: " + a.replaceAll("\\s+", " "));
                    Map<String, byte[]> bare = stripped(classes);
                    Cycles.Reading rb = Cycles.read(bare, id);
                    if (!rb.formed() || rb.members() != 0 || rb.bothWays() != rd.bothWays()) fail("graph " + k + " (seed " + s + "): in L21's case, and without its nops Cycles reads " + rb.describe());
                    if (Structure.one("graph " + k + " (seed " + s + ") without its nops (L21's case)", internal, bare.get(internal), "(II)I", tmp, 10, false)) inCaseLifted++;
                    else note("graph " + k + " (seed " + s + "): L21's case, refused without its nops for another part: " + Structure.lastDoc.replaceAll("\\s+", " "));
                } catch (Throwable t) { fail("graph " + k + " (seed " + s + "): L21's case: " + t); }
                if (Structure.fails > before2) { fails += Structure.fails - before2; Structure.fails = before2; Files.write(tmp.resolve("G" + k + ".class"), bytes); }
                continue;
            }
            try {
                String a = document(classes, List.of(id), "assembler").replaceAll("\"at\":\\d+", "\"at\":_");
                String b = document(stripped(classes), List.of(id), "assembler").replaceAll("\"at\":\\d+", "\"at\":_");
                if (a.equals(b)) equal++;
                else { fail("graph " + k + " (seed " + s + "): the document changes when its nops are taken out, at " + Spec2.firstDiff(a, b)); Files.write(tmp.resolve("G" + k + ".class"), bytes); }
            } catch (Throwable t) { fail("graph " + k + " (seed " + s + "): the strip check fails: " + t); }
        }
        oks += Structure.oks;
        if (fails == 0) ok("graphs: " + count + " random graphs with nops (" + withNops + " hold one or more, " + lifted + " lifted, the rest IRREDUCIBLE_CFG as Relift2 says), " + inside + " in the domain and inside the class (i) to (iv), 0 outside: Relift2's bytes, valid, 13.8, the JVM, and " + equal + " unchanged without their nops; " + inCase + " in L21's case 6 (refused with their nops, " + inCaseLifted + " lifted without, Relift2's bytes, valid, 13.8, the JVM)");
        System.out.println("graphs: " + count + " graphs, " + withNops + " with nops, " + inside + " inside the class, " + lifted + " lifted, " + equal + " unchanged without nops, " + inCase + " in L21's case 6 (" + inCaseLifted + " lifted without nops)");
    }
}
