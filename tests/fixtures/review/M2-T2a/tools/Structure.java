import achates.ir.Ir;
import achates.ir.IrWriter;
import achates.lift.BlockForm;
import achates.lift.ClassPath;
import achates.lift.Lifter;
import achates.structure.StructureFailure;
import achates.structure.Structurer;
import java.net.URL;
import java.net.URLClassLoader;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.LinkedHashMap;
import java.util.HashSet;
import java.util.TreeSet;
import java.util.Set;
import java.util.Map;
import java.util.Random;
import java.util.function.Function;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.Label;
import org.objectweb.asm.MethodVisitor;
import org.objectweb.asm.Opcodes;

/**
 * Reviewer's driver for the M2-T2a review (the structurer, {@code frontend/structure}: docs/ir-spec.md section 13).
 *
 * <pre>
 *   java Structure asm  <X.asm> <tmp> [<expected.ir.json>]   assemble (M2-T1a's Shapes) and lift as the product does (M4-R1: the
 *                                                            trusted Lifter.liftDocument with Structurer::structure as its callback, the
 *                                                            closure on, which is what achates extract and the goldens call); the document
 *                                                            must equal expected/ byte for byte when given, equal Relift2's (the M2-T1a
 *                                                            review's second structurer, written from the text alone, with 7.1), be
 *                                                            valid under Spec2's rules, keep every statement of every block once, in
 *                                                            order and together (13.8), refuse by 7.1 what the structurer refuses and
 *                                                            what calls it, and agree with the JVM under Spec2's interpreter of section 4
 *   java Structure java <X.java> <tmp> [<expected.ir.json>]  the same for a Java source compiled alone with javac -g
 *   java Structure print asm|java <file> <tmp>               print the trusted document (for comparing with expected/ by hand)
 *   java Structure random <count> <seed> <tmp>               M2-T1d's Gen programs (structured, values on the stack across joins):
 *                                                            trusted = Relift2, valid, 13.8, and the JVM
 *   java Structure graphs <count> <seed> <tmp> [<max blocks>] random control-flow graphs of blocks (arbitrary jumps, switches, trivial
 *                                                            blocks, cycles entered anywhere): trusted = Relift2 (the same bytes, or
 *                                                            the same IRREDUCIBLE_CFG at the same offset), and the JVM on the lifted ones
 *   java Structure deep <ifs> <loops> <tmp>                    an assembled nest of ifs and a nest of loops that deep: valid, outlined,
 *                                                            trusted = Relift2, the JVM
 * </pre>
 * Exit 0 when everything passes. Review evidence, not a tool. The trusted code is reached only through its public entries
 * ({@code Lifter.liftDocument}, {@code Lifter.liftBlocks}, {@code Structurer.structure}, {@code IrWriter.text}); nothing of the
 * module's tests is used.
 *
 * <p>Until M4-R1 the driver lifted with {@code Lifter.liftBlocks}, left out every method refused at an {@code invokestatic} and gave
 * the rest to {@code Structurer.structure(List)}, which validates the document it returns: a caller of an irreducible callee was
 * lifted, its callee refused, and the document failed V-CALL-2 (a {@code StructureFailure}, so the driver stopped). The product
 * never did that: {@code Lifter.liftDocument} asks the structurer about each method and applies 7.1 to its verdict too, so the
 * caller is refused with {@code UNKNOWN_EXTERNAL}. The driver now runs that entry, records what the structurer was asked through
 * the callback ({@link Capture}) and judges each record against the form it was asked about ({@code IrreducibleCallee.asm}).
 */
public final class Structure {
    static int fails = 0, oks = 0;
    /** The trusted document of the last generated class that {@link #one} judged. */
    static String lastDoc = "";

    static void fail(String m) { System.out.println("FAIL " + m); fails++; }
    static void ok(String m) { System.out.println("ok   " + m); oks++; }
    static void note(String m) { System.out.println("note " + m); }

    public static void main(String[] a) throws Exception {
        switch (a[0]) {
            case "asm" -> {
                String listing = Files.readString(Path.of(a[1]), StandardCharsets.UTF_8);
                Map<String, byte[]> classes = Shapes.assemble(listing);
                judge(Path.of(a[1]).getFileName().toString(), classes, Shapes.primary(listing), "assembler", Judge.bounds(listing), a.length > 3 ? Path.of(a[3]) : null, Path.of(a[2]), Judge.INPUTS);
            }
            case "java" -> {
                Path src = Path.of(a[1]);
                String text = Files.readString(src, StandardCharsets.UTF_8);
                Path tmp = Path.of(a[2]);
                Map<String, byte[]> classes = Relift2.compile(src, tmp.resolve("javac"));
                judge(src.getFileName().toString(), classes, primaryOfJava(classes, src), "javac", Judge.bounds(text), a.length > 3 ? Path.of(a[3]) : null, tmp, Judge.INPUTS);
            }
            case "print" -> {
                Map<String, byte[]> classes;
                String primary, compiler;
                if (a[1].equals("asm")) {
                    String listing = Files.readString(Path.of(a[2]), StandardCharsets.UTF_8);
                    classes = Shapes.assemble(listing);
                    primary = Shapes.primary(listing);
                    compiler = "assembler";
                } else {
                    Path src = Path.of(a[2]);
                    classes = Relift2.compile(src, Path.of(a[3]).resolve("javac"));
                    primary = primaryOfJava(classes, src);
                    compiler = "javac";
                }
                List<String> ids = Relift2.entries(classes, primary);
                System.out.print(IrWriter.text(trusted(classes, ids, compiler, true, null)));
                System.exit(0);
            }
            case "random" -> random(Integer.parseInt(a[1]), Long.parseLong(a[2]), Path.of(a[3]));
            case "graphs" -> graphs(Integer.parseInt(a[1]), Long.parseLong(a[2]), Path.of(a[3]), a.length > 4 ? Integer.parseInt(a[4]) : 15);
            case "deep" -> deep(Integer.parseInt(a[1]), Integer.parseInt(a[2]), Path.of(a[3]));
            default -> throw new IllegalArgumentException("asm | java | print | random | graphs | deep");
        }
        System.out.println(oks + " ok, " + fails + " failed");
        System.exit(fails == 0 ? 0 : 1);
    }

    static String primaryOfJava(Map<String, byte[]> classes, Path src) {
        String stem = src.getFileName().toString().replace(".java", "");
        for (String c : classes.keySet()) if (c.equals(stem) || c.endsWith("/" + stem)) return c;
        throw new IllegalStateException("no class " + stem + " among " + classes.keySet());
    }

    static Map<String, byte[]> binaryNamed(Map<String, byte[]> classes) {
        Map<String, byte[]> out = new HashMap<>();
        for (var e : classes.entrySet()) out.put(e.getKey().replace('/', '.'), e.getValue());
        return out;
    }

    static Path writeClasses(Map<String, byte[]> classes, Path dir) throws Exception {
        for (var e : classes.entrySet()) {
            Path p = dir.resolve(e.getKey() + ".class");
            Files.createDirectories(p.getParent());
            Files.write(p, e.getValue());
        }
        return dir;
    }

    /**
     * The structurer as {@code Lifter.liftDocument} calls it ({@code Structurer::structure}, what the product's {@code Lifting.document}
     * passes), recording each block form it was asked about and its answer, in the order of the calls. The lifter asks once for each
     * method that steps 1 and 2 and the type rows of step 3 accept, in the order of the ids: with its block form when the method is
     * translated, else (a call of a callee that cannot have a model, L19) with the form of L19, of which only the refusal is used.
     */
    static final class Capture implements Lifter.Structure<StructureFailure> {
        final List<String> order = new ArrayList<>();
        final Map<String, BlockForm.Lifted> forms = new HashMap<>();
        final Map<String, Ir.Method> answers = new HashMap<>();
        @Override public Ir.Method structure(BlockForm.Lifted m) throws StructureFailure {
            Ir.Method r = Structurer.structure(m);
            order.add(m.id());
            forms.put(m.id(), m);
            answers.put(m.id(), r);
            return r;
        }
    }

    /**
     * The trusted pipeline as the product runs it ({@code achates extract}, the goldens: {@code Lifting.document}): {@code
     * Lifter.liftDocument} with the structurer as its callback (the {@code capture} when given), which validates the document before
     * it returns. With {@code closure} the run is the entries and their callees among the classes (7.1), as the goldens are made.
     */
    static Ir.Document trusted(Map<String, byte[]> classes, List<String> ids, String compiler, boolean closure, Capture capture) throws Exception {
        return Lifter.liftDocument(ClassPath.ofClasses(binaryNamed(classes)), ids, Ir.Compiler.valueOf(compiler), closure,
                capture != null ? capture : Structurer::structure);
    }

    // ------------------------------------------------------------------ one class

    static void judge(String name, Map<String, byte[]> classes, String primary, String compiler, Function<String, Map<String, long[]>> bounds, Path expected, Path tmp, int inputs) throws Exception {
        Files.createDirectories(tmp);
        List<String> ids = Relift2.entries(classes, primary);
        Path classDir = writeClasses(classes, tmp.resolve("classes"));
        try (URLClassLoader cl = new URLClassLoader(new URL[] {classDir.toUri().toURL()}, null)) {
            Class.forName(primary.replace('/', '.'), true, cl).getDeclaredMethods();
            ok(name + ": the class loads and verifies");
        } catch (Throwable t) { fail(name + ": the JVM rejects the class: " + t); return; }
        Capture cap = new Capture();
        Ir.Document doc;
        try { doc = trusted(classes, ids, compiler, true, cap); }
        catch (StructureFailure f) { fail(name + ": Structurer.structure fails: " + f.getMessage()); return; }
        catch (Throwable t) { fail(name + ": Lifter.liftDocument fails: " + t); return; }
        String got = IrWriter.text(doc);
        Files.writeString(tmp.resolve("trusted.ir.json"), got);
        // the run (7.1): one record for each entry, in the order of 2.1; the closure adds the callees among the classes, which the
        // entries of these fixtures already hold (every static method of the primary class), so the records are the entries
        List<String> recorded = new ArrayList<>();
        for (Ir.Method m : doc.methods()) recorded.add(m.id());
        List<String> sorted = new ArrayList<>(recorded);
        sorted.sort(Relift2::compareUtf8);
        if (!new HashSet<>(recorded).containsAll(ids) || !sorted.equals(recorded)) fail(name + ": the records are " + recorded + " for the entries " + ids);
        else ok(name + ": one record for each of the " + ids.size() + " entries, in the order of 2.1" + (recorded.size() > ids.size() ? ", and " + (recorded.size() - ids.size()) + " callee(s) of the closure" : ""));
        try {
            List<String> shuffled = new ArrayList<>(ids);
            java.util.Collections.reverse(shuffled);
            shuffled.add(ids.get(0));   // a repeated entry, in another order: the document may not depend on it (2.1)
            String again = IrWriter.text(trusted(classes, shuffled, compiler, true, null));
            if (!again.equals(got)) fail(name + ": the entries reversed, one repeated, give different bytes (determinism, 2.1)");
        } catch (Throwable t) { fail(name + ": the second run fails: " + t); }
        if (expected != null) {
            String want = Files.readString(expected, StandardCharsets.UTF_8);
            if (want.equals(got)) ok(name + ": the trusted document is expected/" + expected.getFileName() + " byte for byte");
            else fail(name + ": the trusted document differs from " + expected.getFileName() + " at " + Spec2.firstDiff(want, got) + "\n(the trusted document is in " + tmp.resolve("trusted.ir.json") + ")");
        }
        relift2(name, classes, recorded, compiler, got, tmp);
        validity(name, got);
        asked(name, classes, recorded, compiler, cap);
        Map<String, Ir.Method> byId = new HashMap<>();
        for (Ir.Method m : doc.methods()) byId.put(m.id(), m);
        for (Ir.Method m : doc.methods()) {
            BlockForm.Lifted form = cap.forms.get(m.id());
            if (form == null) continue;   // refused at step 1 or 2, or by a type row of step 3: the structurer was not asked
            if (m instanceof Ir.Lifted sl) counts(name, form, sl);
            else refusal(name, form, cap.answers.get(m.id()), (Ir.Refused) m, byId);
        }
        jvm(name, got, classDir, bounds, inputs, 11);
    }

    /**
     * What the structurer was asked (section 7, step 3; {@code Lifter.liftDocument}'s contract): once for each method that steps 1 and
     * 2 and the type rows of step 3 accept, in the order of the ids, with the block form that {@code Lifter.liftBlocks} gives for a
     * translated method (the form the M2-T1d review judged), and never for a method the lifter refuses at those steps. Seen from
     * {@code liftBlocks} (7.1 on the lifter's verdict alone): a {@code Lifted} is asked with its form; a {@code Refused} whose
     * reasons are all {@code UNKNOWN_EXTERNAL} may be asked (its body, or L19's form, is behind its callee's refusal); any other
     * {@code Refused} is not.
     */
    static void asked(String name, Map<String, byte[]> classes, List<String> ids, String compiler, Capture cap) throws Exception {
        List<BlockForm.Method> blocks;
        try { blocks = Lifter.liftBlocks(ClassPath.ofClasses(binaryNamed(classes)), ids, Ir.Compiler.valueOf(compiler), true); }
        catch (Throwable t) { fail(name + ": Lifter.liftBlocks fails: " + t); return; }
        int before = fails, withForm = 0, behind = 0;
        for (BlockForm.Method m : blocks) {
            if (m instanceof BlockForm.Lifted l) {
                BlockForm.Lifted a = cap.forms.get(l.id());
                if (a == null) fail(name + " " + l.id() + ": translated by Lifter.liftBlocks, and the structurer was not asked about it");
                else if (!a.equals(l)) fail(name + " " + l.id() + ": the structurer was asked another block form than Lifter.liftBlocks gives");
                else withForm++;
            } else if (m instanceof BlockForm.Refused r) {
                boolean onlyUnknown = !r.record().reasons().isEmpty() && r.record().reasons().stream().allMatch(x -> x.code().equals("UNKNOWN_EXTERNAL"));
                if (cap.forms.containsKey(r.record().id())) {
                    if (onlyUnknown) behind++;
                    else fail(name + " " + r.record().id() + ": refused by the lifter at steps 1 to 3 (" + r.record().reasons() + "), and the structurer was asked about it");
                }
            }
        }
        Set<String> seen = new HashSet<>();
        for (String id : cap.order) if (!seen.add(id)) fail(name + " " + id + ": the structurer was asked twice");
        List<String> sorted = new ArrayList<>(cap.order);
        sorted.sort(Relift2::compareUtf8);
        if (!sorted.equals(cap.order)) fail(name + ": the structurer was asked out of the order of the ids: " + cap.order);
        if (fails == before) ok(name + ": the structurer was asked once for each of the " + cap.order.size() + " method(s) that steps 1 to 3 accept, in the order of the ids; " + withForm + " with the block form of Lifter.liftBlocks" + (behind > 0 ? ", " + behind + " behind a callee's refusal (a translated body, or the form of L19)" : ""));
    }

    /** The records of M3 (M3-T1c) in the trusted document of the last {@link #relift2}: outside Relift2's and Spec2's reading; {@link #validity} leaves them out. */
    static Set<String> lastM3 = new TreeSet<>();

    static void relift2(String name, Map<String, byte[]> classes, List<String> ids, String compiler, String got, Path tmp) throws Exception {
        String other;
        lastM3 = new TreeSet<>();
        try { other = Spec2.Canonical.document(Relift2.lift(classes, ids, compiler)); }
        catch (Throwable t) { note(name + ": Relift2 cannot lift it (" + t + "); judged by expected/, the rules and the JVM alone"); return; }
        lastM3 = M3.ids(other, got, classes);
        String why = M3.compareScoped(other, got, lastM3, classes);
        if (why == null) ok(name + ": Relift2 (the M2-T1a review's structurer) gives the same bytes" + (lastM3.isEmpty() ? "" : " on the records of M2; " + lastM3.size() + " record(s) of M3 are the M3-T1c review's: " + lastM3));
        else { fail(name + ": Relift2 differs from the trusted document at " + why); Files.writeString(tmp.resolve("relift2.ir.json"), other); }
    }

    static void validity(String name, String got) {
        String m2Part = lastM3.isEmpty() ? got : M3.stripped(got, lastM3);
        if (!lastM3.isEmpty() && lastM3.size() == Spec2.l(Spec2.m(Spec2.Json.parse(got)).get("methods")).size()) { note(name + ": every record is M3's: Spec2's rules are not asked"); return; }
        List<String> errs = Spec2.Validator.validate(m2Part);
        if (errs.isEmpty()) ok(name + ": valid under Spec2's rules (sections 10 and 10a)" + (lastM3.isEmpty() ? "" : ", the records of M3 left out"));
        else fail(name + ": Spec2 reports " + errs);
        String canon = lastM3.isEmpty() ? Spec2.Canonical.document(Spec2.m(Spec2.Json.parse(got))) : M3.stripped(got, lastM3);
        if (!canon.equals(m2Part)) fail(name + ": not canonical under Spec2's writer at " + Spec2.firstDiff(m2Part, canon));
    }

    static void jvm(String name, String got, Path classDir, Function<String, Map<String, long[]>> bounds, int inputs, long seed) throws Exception {
        Map<String, Object> parsed = Spec2.m(Spec2.Json.parse(lastM3.isEmpty() ? got : M3.stripped(got, lastM3)));   // M3-T1c: section 4 as Spec2 reads it, on the records of M2
        boolean anyLifted = Spec2.l(parsed.get("methods")).stream().anyMatch(x -> !Spec2.m(x).containsKey("refused"));
        if (!anyLifted) return;
        List<String> cmp = Spec2.compare(parsed, classDir, inputs, seed, bounds);
        if (cmp.size() == 1 && cmp.get(0).startsWith("agree:")) ok(name + ": section 4 on the trusted document agrees with the JVM (" + cmp.get(0).substring(6) + " runs)");
        else fail(name + ": section 4 on the trusted document against the JVM: " + cmp);
    }

    /**
     * The record of a method the structurer was asked about and the document refuses (section 7, steps 3 and 4; 7.1): its reasons are
     * {@code IRREDUCIBLE_CFG} and {@code UNKNOWN_EXTERNAL} only. The {@code IRREDUCIBLE_CFG} ones are exactly the structurer's answer
     * for the form: one, with an offset that is the start of a block that is not block 0 and that block's line, when the answer was a
     * refusal; none when it was a body. Each {@code UNKNOWN_EXTERNAL} names a callee that is no modeled callee of the document: absent,
     * refused, or with a type in its descriptor that no call node may have (V-CALL-1: parameters {@code I} and {@code J}, result
     * {@code I}, {@code J} or {@code Z}). A body the structurer gave is refused only by such a callee.
     */
    static void refusal(String name, BlockForm.Lifted l, Ir.Method answer, Ir.Refused r, Map<String, Ir.Method> byId) {
        List<Ir.Reason> irr = new ArrayList<>(), unknown = new ArrayList<>();
        for (Ir.Reason x : r.reasons()) {
            if (x.code().equals("IRREDUCIBLE_CFG")) irr.add(x);
            else if (x.code().equals("UNKNOWN_EXTERNAL")) unknown.add(x);
            else { fail(name + " " + l.id() + ": a reason of a method the structurer was asked about that is neither IRREDUCIBLE_CFG nor UNKNOWN_EXTERNAL: " + x); return; }
        }
        List<Ir.Reason> said = answer instanceof Ir.Refused ar ? ar.reasons() : List.of();
        if (!irr.equals(said)) { fail(name + " " + l.id() + ": the record's IRREDUCIBLE_CFG reasons " + irr + " are not the structurer's answer " + said); return; }
        if (answer instanceof Ir.Lifted && unknown.isEmpty()) { fail(name + " " + l.id() + ": the structurer gave a body and the record is refused without UNKNOWN_EXTERNAL: " + r.reasons()); return; }
        String where = "";
        if (!irr.isEmpty()) {
            if (irr.size() != 1 || irr.get(0).detail().isPresent() || irr.get(0).at().isEmpty()) {
                fail(name + " " + l.id() + ": a refusal of the structurer that is not one IRREDUCIBLE_CFG with an offset: " + irr);
                return;
            }
            int at = irr.get(0).at().get();
            BlockForm.Block hit = null;
            for (BlockForm.Block b : l.blocks()) if (b.at() == at && b.number() > 0) hit = b;
            if (hit == null) { fail(name + " " + l.id() + ": IRREDUCIBLE_CFG at " + at + ", which starts no block but block 0"); return; }
            if (!hit.line().equals(irr.get(0).line())) { fail(name + " " + l.id() + ": the line of IRREDUCIBLE_CFG is not the block's"); return; }
            where = "IRREDUCIBLE_CFG at block " + hit.number() + " (offset " + at + ")";
        }
        List<String> callees = new ArrayList<>();
        for (Ir.Reason x : unknown) {
            String callee = x.detail().orElse("");
            if (callee.isEmpty() || x.at().isEmpty()) { fail(name + " " + l.id() + ": UNKNOWN_EXTERNAL without a callee or an offset: " + x); return; }
            Ir.Method c = byId.get(callee);
            String why = c == null ? "absent" : c instanceof Ir.Refused ? "refused" : modeledCalleeShape(callee) ? null : "no call node may name it (V-CALL-1)";
            if (why == null) { fail(name + " " + l.id() + ": UNKNOWN_EXTERNAL names " + callee + ", a lifted method of the document that a call node may name"); return; }
            callees.add(callee + " (" + why + ")");
        }
        ok(name + " " + l.id() + ": refused " + where + (where.isEmpty() ? "" : callees.isEmpty() ? "" : " and ") + (callees.isEmpty() ? "" : "UNKNOWN_EXTERNAL of " + callees + " (7.1)"));
    }

    /** Whether a call node may name the method of this id: parameters of type I or J, a result of type I, J or Z (L19, V-CALL-1). */
    static boolean modeledCalleeShape(String id) {
        int open = id.indexOf('('), close = id.indexOf(')');
        if (open < 0 || close < open) return false;
        for (char c : id.substring(open + 1, close).toCharArray()) if (c != 'I' && c != 'J') return false;
        String ret = id.substring(close + 1);
        return ret.equals("I") || ret.equals("J") || ret.equals("Z");
    }

    // ------------------------------------------------------------------ 13.8: nothing lost, duplicated or reordered

    static void flatten(List<Ir.Code> array, List<Ir.Outline> outlines, List<Ir.Code> out, int[] control) {
        for (Ir.Code s : array) {
            switch (s) {
                case Ir.If i -> { control[0]++; flatten(i.then(), outlines, out, control); flatten(i.els(), outlines, out, control); }
                case Ir.Switch sw -> { control[1]++; for (Ir.Case c : sw.cases()) flatten(c.body(), outlines, out, control); flatten(sw.dflt(), outlines, out, control); }
                case Ir.Loop l -> { control[2]++; flatten(l.body(), outlines, out, control); }
                case Ir.Block b -> { control[3]++; flatten(b.body(), outlines, out, control); }
                case Ir.Break b -> control[4]++;
                case Ir.Continue c -> control[4]++;
                case Ir.Outlined o -> { control[5]++; flatten(outlines.get(o.outline()).body(), outlines, out, control); }
                default -> out.add(s);
            }
        }
    }

    static void counts(String name, BlockForm.Lifted l, Ir.Lifted s) {
        List<Ir.Code> flat = new ArrayList<>();
        int[] control = new int[6];
        flatten(s.code(), s.outlines(), flat, control);
        int total = 0, branches = 0, switches = 0, arms = 0;
        for (BlockForm.Block b : l.blocks()) {
            total += b.statements().size();
            if (b.terminator() instanceof BlockForm.Branch) branches++;
            if (b.terminator() instanceof BlockForm.Switch) switches++;
            arms += b.terminator().arms().size();
        }
        if (flat.size() != total) { fail(name + " " + l.id() + ": the output has " + flat.size() + " plain statements, the blocks " + total); return; }
        for (BlockForm.Block b : l.blocks()) {
            List<Ir.Code> want = b.statements();
            if (want.isEmpty()) continue;
            boolean found = false;
            for (int i = 0; !found && i + want.size() <= flat.size(); i++) found = flat.subList(i, i + want.size()).equals(want);
            if (!found) { fail(name + " " + l.id() + ": the statements of block " + b.number() + " are not in the output together and in order"); return; }
        }
        if (control[0] > branches) fail(name + " " + l.id() + ": " + control[0] + " ifs for " + branches + " branches");
        if (control[1] > switches) fail(name + " " + l.id() + ": " + control[1] + " switches for " + switches + " switch terminators");
        if (control[2] + control[3] > l.blocks().size()) fail(name + " " + l.id() + ": " + (control[2] + control[3]) + " loops and blocks for " + l.blocks().size() + " blocks");
        if (control[4] > arms) fail(name + " " + l.id() + ": " + control[4] + " jumps for " + arms + " arms");
        if (s.outlines().size() != control[5]) fail(name + " " + l.id() + ": " + s.outlines().size() + " outlines, " + control[5] + " outlined statements");
        ok(name + " " + l.id() + ": every statement of the " + l.blocks().size() + " blocks once, in order and together (13.8); " + control[0] + " if, " + control[1] + " switch, " + control[2] + " loop, " + control[3] + " block, " + control[4] + " jumps, " + control[5] + " outlined");
    }

    // ------------------------------------------------------------------ random programs

    static final class Loader extends ClassLoader {
        final Map<String, byte[]> classes = new HashMap<>();
        Loader(Map<String, byte[]> byInternal) {
            super(Structure.class.getClassLoader());
            for (var e : byInternal.entrySet()) classes.put(e.getKey().replace('/', '.'), e.getValue());
        }
        @Override protected Class<?> loadClass(String name, boolean resolve) throws ClassNotFoundException {
            synchronized (getClassLoadingLock(name)) {
                Class<?> c = findLoadedClass(name);
                if (c == null) {
                    byte[] b = classes.get(name);
                    c = b != null ? defineClass(name, b, 0, b.length) : super.loadClass(name, false);
                }
                return c;
            }
        }
    }

    /** One generated class: trusted = Relift2 (bytes), valid, 13.8, and the JVM on {@code inputs} inputs; the files are kept on a failure. */
    static boolean one(String name, String internal, byte[] bytes, String desc, Path tmp, int inputs, boolean expectLifted) throws Exception {
        Map<String, byte[]> classes = Map.of(internal, bytes);
        String id = internal.replace('/', '.') + "#f" + desc;
        Loader loader = new Loader(classes);
        try { Class.forName(internal.replace('/', '.'), true, loader).getDeclaredMethods(); }
        catch (Throwable t) { Files.write(tmp.resolve(internal.replace('/', '_') + ".class"), bytes); fail(name + ": the generated class does not verify (a bug of the generator): " + t); return false; }
        int before = fails;
        Capture cap = new Capture();
        String got;
        Ir.Document doc;
        try { doc = trusted(classes, List.of(id), "assembler", false, cap); got = IrWriter.text(doc); }
        catch (StructureFailure f) { Files.write(tmp.resolve(internal.replace('/', '_') + ".class"), bytes); fail(name + ": Structurer.structure fails: " + f.getMessage()); return false; }
        catch (Throwable t) { Files.write(tmp.resolve(internal.replace('/', '_') + ".class"), bytes); fail(name + ": Lifter.liftDocument fails: " + t); return false; }
        lastDoc = got;
        String other = null;
        try { other = Spec2.Canonical.document(Relift2.lift(classes, List.of(id), "assembler")); }
        catch (Throwable t) { fail(name + ": Relift2 fails: " + t); }
        Set<String> m3 = other == null ? new TreeSet<>() : M3.ids(other, got, classes);
        if (other != null) { String why = M3.compareScoped(other, got, m3, classes); if (why != null) fail(name + ": Relift2 differs from the trusted document at " + why); }
        List<String> errs = Spec2.Validator.validate(m3.isEmpty() ? got : M3.stripped(got, m3));
        if (!errs.isEmpty()) fail(name + ": Spec2 reports " + errs);
        boolean lifted = false;
        BlockForm.Lifted l = cap.forms.get(id);   // the generated method has no call: asked exactly when the lifter translates it
        if (l != null) {
            if (doc.methods().get(0) instanceof Ir.Lifted sl) { lifted = true; int o = oks; counts(name, l, sl); oks = o; }
            else { int o = oks; refusal(name, l, cap.answers.get(id), (Ir.Refused) doc.methods().get(0), Map.of(id, doc.methods().get(0))); oks = o; }
        } else fail(name + ": the lifter refused the generated method: " + got);
        if (expectLifted && !lifted) fail(name + ": refused, and the generator writes reducible graphs only: " + got);
        if (lifted && inputs > 0) {
            Path classDir = tmp.resolve("classes-" + internal.replace('/', '_'));
            writeClasses(classes, classDir);
            List<String> cmp = Spec2.compare(Spec2.m(Spec2.Json.parse(got)), classDir, inputs, 3, (long[]) null);
            if (!(cmp.size() == 1 && cmp.get(0).startsWith("agree:"))) fail(name + ": section 4 on the trusted document against the JVM: " + cmp);
            else if (cmp.get(0).equals("agree:0")) note(name + ": no input finished in the model");
        }
        if (fails > before) { Files.write(tmp.resolve(internal.replace('/', '_') + ".class"), bytes); Files.writeString(tmp.resolve(internal.replace('/', '_') + ".trusted.json"), got); if (other != null) Files.writeString(tmp.resolve(internal.replace('/', '_') + ".relift2.json"), other); }
        return lifted;
    }

    static void random(int count, long seed, Path tmp) throws Exception {
        Files.createDirectories(tmp);
        int lifted = 0;
        for (int k = 0; k < count; k++) {
            long s = seed * 1_000_003L + k;
            Gen g = new Gen(new Random(s), 52);
            byte[] bytes = g.generate("r/G" + k);
            if (one("random " + k + " (seed " + s + ")", "r/G" + k, bytes, g.desc, tmp, 12, true)) lifted++;
        }
        if (lifted == count) ok("random: " + count + " of M2-T1d's generated programs: the trusted structurer gives Relift2's bytes, valid, 13.8, and the JVM agrees");
        System.out.println("random: " + count + " programs, " + lifted + " lifted");
    }

    // ------------------------------------------------------------------ random control-flow graphs

    /**
     * A method {@code f(II)I} whose body is {@code n} blocks with arbitrary arms: block 0 sets a fuel local and a result local;
     * every other block (a few are trivial: only a goto) decrements the fuel and leaves when it is spent, does one or two int
     * operations on the result, and ends with a goto, a conditional branch (the fall arm is the next block in the text), a
     * tableswitch or a return. Graphs with a block that no path reaches are not kept (the lifter refuses them before the
     * structurer). The returned descriptor is {@code (II)I}.
     */
    static byte[] cfg(Random r, String internal, int n) {
        while (true) {
            int[][] arms = new int[n + 1][];      // the arms of each block; n stands for the return block
            boolean[] trivial = new boolean[n + 1];
            int[] kind = new int[n + 1];          // 0 goto, 1 branch, 2 switch, 3 return
            for (int i = 1; i <= n; i++) trivial[i] = r.nextInt(5) == 0;
            // kinds and arms
            for (int i = 1; i <= n; i++) {
                if (trivial[i]) { kind[i] = 0; arms[i] = new int[] {1 + r.nextInt(n)}; continue; }
                int c = r.nextInt(100);
                if (c < 30) { kind[i] = 0; arms[i] = new int[] {1 + r.nextInt(n + 1)}; }
                else if (c < 70) { kind[i] = 1; arms[i] = new int[] {1 + r.nextInt(n + 1), i + 1}; }
                else if (c < 88) { kind[i] = 2; int keys = 2 + r.nextInt(3); arms[i] = new int[keys + 1]; for (int j = 0; j <= keys; j++) arms[i][j] = 1 + r.nextInt(n + 1); }
                else { kind[i] = 3; arms[i] = new int[0]; }
            }
            // every block of 1..n and the return block must be reached from block 0 (which goes on to block 1)
            boolean[] seen = new boolean[n + 2];
            ArrayList<Integer> work = new ArrayList<>(List.of(1));
            seen[1] = true;
            while (!work.isEmpty()) {
                int x = work.remove(work.size() - 1);
                if (x > n) continue;
                for (int y : arms[x]) if (y <= n + 1 && !seen[y]) { seen[y] = true; work.add(y); }
            }
            boolean all = seen[n + 1]; // the return block too: dead code is refused by the lifter before the structurer
            for (int i = 1; i <= n; i++) all &= seen[i];
            if (!all) continue;
            // write it
            ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_FRAMES | ClassWriter.COMPUTE_MAXS);
            cw.visit(52, Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER, internal, null, "java/lang/Object", null);
            MethodVisitor mv = cw.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "f", "(II)I", null, null);
            mv.visitCode();
            Label[] L = new Label[n + 2];
            for (int i = 0; i < L.length; i++) L[i] = new Label();
            // block 0: fuel (slot 2) and the result (slot 3)
            mv.visitIntInsn(Opcodes.BIPUSH, 30 + r.nextInt(30));
            mv.visitVarInsn(Opcodes.ISTORE, 2);
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            mv.visitVarInsn(Opcodes.ISTORE, 3);
            for (int i = 1; i <= n; i++) {
                mv.visitLabel(L[i]);
                if (!trivial[i]) {
                    mv.visitIincInsn(2, -1);
                    mv.visitVarInsn(Opcodes.ILOAD, 2);
                    mv.visitJumpInsn(Opcodes.IFLE, L[n + 1]);
                    int ops = r.nextInt(3);
                    for (int j = 0; j < ops; j++) {
                        switch (r.nextInt(5)) {
                            case 0 -> mv.visitIincInsn(3, r.nextInt(9) - 4);
                            case 1 -> { mv.visitVarInsn(Opcodes.ILOAD, 3); mv.visitVarInsn(Opcodes.ILOAD, r.nextInt(2)); mv.visitInsn(Opcodes.IADD); mv.visitVarInsn(Opcodes.ISTORE, 3); }
                            case 2 -> { mv.visitVarInsn(Opcodes.ILOAD, 3); mv.visitIntInsn(Opcodes.BIPUSH, 3 + r.nextInt(5)); mv.visitInsn(Opcodes.IMUL); mv.visitVarInsn(Opcodes.ISTORE, 3); }
                            case 3 -> { mv.visitVarInsn(Opcodes.ILOAD, 3); mv.visitVarInsn(Opcodes.ILOAD, 1); mv.visitInsn(Opcodes.IXOR); mv.visitVarInsn(Opcodes.ISTORE, 3); }
                            default -> { mv.visitVarInsn(Opcodes.ILOAD, 3); mv.visitVarInsn(Opcodes.ILOAD, 1); mv.visitInsn(Opcodes.ICONST_1); mv.visitInsn(Opcodes.IOR); mv.visitInsn(Opcodes.IREM); mv.visitVarInsn(Opcodes.ISTORE, 3); }
                        }
                    }
                }
                switch (kind[i]) {
                    case 0 -> mv.visitJumpInsn(Opcodes.GOTO, L[arms[i][0]]);
                    case 1 -> {
                        if (r.nextBoolean()) { mv.visitVarInsn(Opcodes.ILOAD, 3); mv.visitVarInsn(Opcodes.ILOAD, r.nextInt(2)); mv.visitJumpInsn(Opcodes.IF_ICMPEQ + r.nextInt(6), L[arms[i][0]]); }
                        else { mv.visitVarInsn(Opcodes.ILOAD, 3); mv.visitJumpInsn(Opcodes.IFEQ + r.nextInt(6), L[arms[i][0]]); }
                        // falls into block i + 1 (the return block when i == n)
                    }
                    case 2 -> {
                        int keys = arms[i].length - 1;
                        mv.visitVarInsn(Opcodes.ILOAD, 3);
                        mv.visitIntInsn(Opcodes.BIPUSH, keys + 1 + r.nextInt(2));
                        mv.visitInsn(Opcodes.IREM);
                        Label[] ks = new Label[keys];
                        for (int j = 0; j < keys; j++) ks[j] = L[arms[i][j]];
                        int low = r.nextInt(3) - 1;
                        mv.visitTableSwitchInsn(low, low + keys - 1, L[arms[i][keys]], ks);
                    }
                    default -> { mv.visitVarInsn(Opcodes.ILOAD, 3); mv.visitInsn(Opcodes.IRETURN); }
                }
            }
            mv.visitLabel(L[n + 1]);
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
        int lifted = 0;
        for (int k = 0; k < count; k++) {
            long s = seed * 7_919L + k;
            Random r = new Random(s);
            int n = 2 + r.nextInt(k % 4 == 0 ? maxBlocks - 1 : Math.max(1, maxBlocks / 2));
            byte[] bytes = cfg(r, "c/G" + k, n);
            if (one("graph " + k + " (seed " + s + ", " + n + " blocks)", "c/G" + k, bytes, "(II)I", tmp, 10, false)) lifted++;
        }
        ok("graphs: " + count + " random graphs, " + lifted + " structured and " + (count - lifted) + " refused: the trusted structurer gives Relift2's bytes or its refusal, valid, 13.8, and the JVM agrees on the structured ones");
    }

    // ------------------------------------------------------------------ deep nests

    /** A nest of {@code levels} ifs and a nest of {@code loops} loops (C2-T1zc: its own count, so that it stays within about 800 statements). */
    static void deep(int levels, int loops, Path tmp) throws Exception {
        Files.createDirectories(tmp);
        // a nest of ifs: if (x > 0) { if (x > 1) { ... { x = x + 1 } } } return x
        ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_FRAMES | ClassWriter.COMPUTE_MAXS);
        cw.visit(52, Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER, "d/Ifs", null, "java/lang/Object", null);
        MethodVisitor mv = cw.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "f", "(I)I", null, null);
        mv.visitCode();
        Label end = new Label();
        for (int i = 0; i < levels; i++) {
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            mv.visitLdcInsn(i);
            mv.visitJumpInsn(Opcodes.IF_ICMPLE, end);
        }
        mv.visitIincInsn(0, 1);
        mv.visitLabel(end);
        mv.visitVarInsn(Opcodes.ILOAD, 0);
        mv.visitInsn(Opcodes.IRETURN);
        mv.visitMaxs(0, 0);
        mv.visitEnd();
        cw.visitEnd();
        long t0 = System.nanoTime();
        boolean lifted = one("deep ifs (" + levels + " levels)", "d/Ifs", cw.toByteArray(), "(I)I", tmp, 40, true);
        System.out.println("deep ifs: " + (System.nanoTime() - t0) / 1_000_000 + " ms");
        if (lifted) {
            int nest = Spec2.Json.nesting(lastDoc);
            if (nest > 256) fail("deep ifs: the document nests " + nest + " levels of JSON");
            else ok("deep ifs: " + levels + " levels, JSON nesting " + nest + " (reader bound 256)");
            Files.writeString(tmp.resolve("deep-ifs.ir.json"), lastDoc);
        }
        // a nest of loops: while (x > 0) { x--; while (x > 0) { x--; ... } }  with y counting the iterations
        cw = new ClassWriter(ClassWriter.COMPUTE_FRAMES | ClassWriter.COMPUTE_MAXS);
        cw.visit(52, Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER, "d/Loops", null, "java/lang/Object", null);
        mv = cw.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "f", "(I)I", null, null);
        mv.visitCode();
        mv.visitInsn(Opcodes.ICONST_0);
        mv.visitVarInsn(Opcodes.ISTORE, 1);
        Label[] heads = new Label[loops], exits = new Label[loops];
        for (int i = 0; i < loops; i++) {
            heads[i] = new Label();
            exits[i] = new Label();
            mv.visitLabel(heads[i]);
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            mv.visitJumpInsn(Opcodes.IFLE, exits[i]);
            mv.visitIincInsn(0, -1);
            mv.visitIincInsn(1, 1);
        }
        for (int i = loops - 1; i >= 0; i--) {
            mv.visitJumpInsn(Opcodes.GOTO, heads[i]);
            mv.visitLabel(exits[i]);
        }
        mv.visitVarInsn(Opcodes.ILOAD, 1);
        mv.visitInsn(Opcodes.IRETURN);
        mv.visitMaxs(0, 0);
        mv.visitEnd();
        cw.visitEnd();
        t0 = System.nanoTime();
        lifted = one("deep loops (" + loops + " levels)", "d/Loops", cw.toByteArray(), "(I)I", tmp, 40, true);
        System.out.println("deep loops: " + (System.nanoTime() - t0) / 1_000_000 + " ms");
        if (lifted) Files.writeString(tmp.resolve("deep-loops.ir.json"), lastDoc);
    }

    /**
     * M3-T1c: the scope of the M2 readings (Relift2, Spec2) since the lifter of M3. The records of the trusted document that are M3's:
     * the methods Relift2 refuses for an instruction M3 translates (L22 to L29, the allocation rows) or a type M3 reads, the methods it
     * refuses with UNKNOWN_EXTERNAL of such a method alone (up the calls), and a refusal where M2's stack-entry row fired for a reference
     * that M3 holds as an array (what Relift2 has more is UNSUPPORTED_INSN at an instruction, what the trusted has more is IRREDUCIBLE_CFG).
     * The same reading as the M2-T1e review's Linked.m3Ids (that set's tools are not on this set's class path). Since the M4-T2a reviewer step
     * also the records of M4 (M2-T1a/tools/M4Scope: a class type, a node or a row of M4, L19's widened calls), and an UNKNOWN_EXTERNAL of a
     * callee outside this reading is undecided in a record that both documents refuse.
     */
    static final class M3 {
        static final Set<String> INSNS = Set.of("aconst_null", "aload", "astore", "areturn", "return", "ifnull", "ifnonnull", "arraylength",
                "iaload", "laload", "baload", "caload", "saload", "aaload", "iastore", "lastore", "bastore", "castore", "sastore", "aastore",
                "newarray", "anewarray", "multianewarray", "i2b", "i2s", "i2c");
        static boolean type(String d) { return d.equals("B") || d.equals("S") || d.equals("C") || d.equals("V") || (d.startsWith("[") && d.replace("[", "").matches("[ZBSCIJFD]")); }
        static boolean reason(Map<String, Object> r) {
            Object code = r.get("code"), detail = r.get("detail");
            return ("UNSUPPORTED_INSN".equals(code) && detail != null && INSNS.contains(detail)) || ("UNSUPPORTED_TYPE".equals(code) && detail != null && type((String) detail));
        }
        static String key(Map<String, Object> r) { return r.get("code") + ":" + r.get("detail") + "@" + r.get("at"); }
        static Set<String> ids(String secondText, String trustedText, Map<String, byte[]> classes) {
            Map<String, Object> second = Spec2.m(Spec2.Json.parse(secondText));
            Map<String, Map<String, Object>> trusted = new HashMap<>();
            for (Object x : Spec2.l(Spec2.m(Spec2.Json.parse(trustedText)).get("methods"))) trusted.put((String) Spec2.m(x).get("id"), Spec2.m(x));
            Set<String> out = new TreeSet<>();
            for (Map<String, Object> t : trusted.values()) {   // M4-T2a reviewer step: the records of M4 by the trusted document's content
                if (!t.containsKey("refused")) { if (M4Scope.content(t)) out.add((String) t.get("id")); }
                else for (Object r : Spec2.l(t.get("refused"))) if (M4Scope.trustedRow(Spec2.m(r), classes)) out.add((String) t.get("id"));
            }
            List<Map<String, Object>> refused = new ArrayList<>();
            for (Object x : Spec2.l(second.get("methods"))) {
                Map<String, Object> rec = Spec2.m(x);
                if (!rec.containsKey("refused")) continue;
                refused.add(rec);
                for (Object r : Spec2.l(rec.get("refused"))) if (reason(Spec2.m(r)) || M4Scope.secondReason(Spec2.m(r), (String) rec.get("id"), classes)) out.add((String) rec.get("id"));
            }
            Set<String> scoped = new HashSet<>(out);
            for (Map<String, Object> rec : refused) {
                Map<String, Object> t = trusted.get(rec.get("id"));
                if (t != null && t.containsKey("refused")) {
                    Set<String> a = new HashSet<>(), b = new HashSet<>();
                    for (Object r : Spec2.l(rec.get("refused"))) if (!undecided(Spec2.m(r), scoped)) a.add(key(Spec2.m(r)));
                    for (Object r : Spec2.l(t.get("refused"))) if (!undecided(Spec2.m(r), scoped)) b.add(key(Spec2.m(r)));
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
        static String recordText(Map<String, Object> rec) {
            Map<String, Object> doc = new LinkedHashMap<>();
            doc.put("schema", "achates-ir/0.1");
            doc.put("methods", new ArrayList<Object>(List.of(rec)));
            return Spec2.Canonical.document(doc);
        }
        static boolean undecided(Map<String, Object> r, Set<String> skip) { return "UNKNOWN_EXTERNAL".equals(r.get("code")) && skip.contains(r.get("detail")); }
        static Map<String, Object> withoutUndecided(Map<String, Object> rec, Set<String> skip) {
            Map<String, Object> out = new LinkedHashMap<>(rec);
            List<Object> kept = new ArrayList<>();
            for (Object r : Spec2.l(rec.get("refused"))) if (!undecided(Spec2.m(r), skip)) kept.add(r);
            out.put("refused", kept);
            return out;
        }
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
                    // a record of M3 that both refuse: the second reading's reasons without those of M3 must still be in the trusted record (the type
                    // rows of step 3 and the allocation rows are M3's own); a record of M3 that M3 lifts is not compared
                    Map<String, Object> ra = a.get(id), rb = b.get(id);
                    if (ra.containsKey("refused") && rb.containsKey("refused")) {
                        Set<String> ka = new HashSet<>(), kb = new HashSet<>();
                        for (Object r : Spec2.l(ra.get("refused"))) {
                            String m4 = M4Scope.m4Key(Spec2.m(r));   // step-5 fourth attempt (A11): L37's IDENTITY in place of M2's UNKNOWN_EXTERNAL, at the same call
                            if (m4 != null) ka.add(m4);
                            else if (!reason(Spec2.m(r)) && !M4Scope.secondReason(Spec2.m(r), id, classes) && !undecided(Spec2.m(r), skip)) ka.add(key(Spec2.m(r)));
                        }
                        for (Object r : Spec2.l(rb.get("refused"))) kb.add(key(Spec2.m(r)));
                        for (String k : ka) if (!kb.contains(k) && !k.startsWith("UNSUPPORTED_INSN:")) return id + ": the second reading's reason " + k + " is not in the trusted record " + kb;
                        for (String k : kb) if (M4Scope.forbiddenKey(k)) return id + ": the trusted record has " + k + ", which L37 forbids beside IDENTITY at the identity call";
                    }
                    continue;
                }
                String x = recordText(a.get(id)), y = recordText(b.get(id));
                if (!x.equals(y) && a.get(id).containsKey("refused") && b.get(id).containsKey("refused")) { x = recordText(withoutUndecided(a.get(id), skip)); y = recordText(withoutUndecided(b.get(id), skip)); }
                if (!x.equals(y)) return id + ": " + Spec2.firstDiff(x, y);
            }
            return null;
        }
        static String stripped(String text, Set<String> skip) {
            Map<String, Object> doc = Spec2.m(Spec2.Json.parse(text));
            List<Object> kept = new ArrayList<>();
            for (Object x : Spec2.l(doc.get("methods"))) if (!skip.contains(Spec2.m(x).get("id"))) kept.add(x);
            Map<String, Object> out = new LinkedHashMap<>();
            out.put("schema", "achates-ir/0.1");
            out.put("methods", kept);
            return Spec2.Canonical.document(out);
        }
    }
}
