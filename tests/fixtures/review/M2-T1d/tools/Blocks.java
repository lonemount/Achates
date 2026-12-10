import achates.ir.Ir;
import achates.lift.BlockForm;
import achates.lift.ClassPath;
import achates.lift.Lifter;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.lang.reflect.Modifier;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import java.util.Random;
import java.util.function.Function;

/**
 * Reviewer's driver for the M2-T1d review (the lifter's block form, {@code frontend/lift}: docs/ir-spec.md L14 to L18, 13.1, 2.5).
 *
 * <pre>
 *   java Blocks asm  <X.asm> [<expected.blocks.txt>]        assemble (M2-T1a's Shapes), lift with the trusted Lifter.liftBlocks, print the
 *                                                           block form as text; compare with the block form of Relift2 (the M2-T1a review's
 *                                                           second lifter, written from the text); run the blocks against the JVM on edge
 *                                                           inputs (the header's bounds apply); compare with the expected text when given
 *   java Blocks java <X.java> <tmp> [<expected.blocks.txt>] the same for a Java source compiled alone with javac -g
 *   java Blocks print asm|java <file> [<tmp>]               print the trusted block form (for writing expected/)
 *   java Blocks examples <docs/ir-spec.md> <tmp>            the m2- examples of section 11: trusted blocks against Relift2's, and the JVM
 *   java Blocks random <count> <seed> <tmp> [49|52]         generated programs (tools/Gen.java): verified by the JVM, lifted by both, compared,
 *                                                           and run against the JVM
 * </pre>
 * Exit 0 when everything passes. Review evidence, not a tool. The trusted code is reached only through its public entry
 * ({@code Lifter.liftBlocks}, {@code BlockForm}); nothing of the lifter's tests is used. Since M2-T1e the block form has the
 * statements of L19 (a {@code call}, or the assignment of a call node to a temporary): they are printed, compared with
 * Relift2's (with 7.1 and L19's linking applied over the run, as read from the text), bounded (L13) and run (3.3).
 */
public final class Blocks {
    static int fails = 0, oks = 0;

    static void fail(String m) { System.out.println("FAIL " + m); fails++; }
    static void ok(String m) { System.out.println("ok   " + m); oks++; }

    public static void main(String[] a) throws Exception {
        switch (a[0]) {
            case "asm" -> {
                String listing = Files.readString(Path.of(a[1]), StandardCharsets.UTF_8);
                Map<String, byte[]> classes = Shapes.assemble(listing);
                judge(Path.of(a[1]).getFileName().toString(), classes, Shapes.primary(listing), "assembler", bounds(listing), a.length > 2 ? Path.of(a[2]) : null);
            }
            case "java" -> {
                Path src = Path.of(a[1]);
                String text = Files.readString(src, StandardCharsets.UTF_8);
                Map<String, byte[]> classes = Relift2.compile(src, Path.of(a[2]).resolve("classes"));
                judge(src.getFileName().toString(), classes, primaryOfJava(classes, src), "javac", bounds(text), a.length > 3 ? Path.of(a[3]) : null);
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
                    classes = Relift2.compile(src, Path.of(a[3]).resolve("classes"));
                    primary = primaryOfJava(classes, src);
                    compiler = "javac";
                }
                System.out.print(trustedText(classes, Relift2.entries(classes, primary), compiler));
                System.exit(0);
            }
            case "examples" -> examples(Path.of(a[1]), Path.of(a[2]));
            case "wide" -> wide();
            case "random" -> random(Integer.parseInt(a[1]), Long.parseLong(a[2]), Path.of(a[3]), a.length > 4 ? Integer.parseInt(a[4]) : 52);
            default -> throw new IllegalArgumentException("asm | java | print | examples | random");
        }
        System.out.println(oks + " ok, " + fails + " failed");
        System.exit(fails == 0 ? 0 : 1);
    }

    /** The lifted methods of a run by id: what a call statement of one of them reaches (V-CALL-2). */
    static Map<String, BlockForm.Lifted> lifted(List<BlockForm.Method> run) {
        Map<String, BlockForm.Lifted> out = new HashMap<>();
        for (BlockForm.Method m : run) if (m instanceof BlockForm.Lifted l) out.put(l.id(), l);
        return out;
    }

    static String primaryOfJava(Map<String, byte[]> classes, Path src) {
        String stem = src.getFileName().toString().replace(".java", "");
        for (String c : classes.keySet()) if (c.equals(stem) || c.endsWith("/" + stem)) return c;
        throw new IllegalStateException("no class " + stem + " among " + classes.keySet());
    }

    // ------------------------------------------------------------------ one fixture

    static void judge(String name, Map<String, byte[]> classes, String primary, String compiler, Function<String, Map<String, long[]>> bounds, Path expected) throws Exception {
        judge(name, classes, primary, compiler, bounds, expected, true);
    }

    static void judge(String name, Map<String, byte[]> classes, String primary, String compiler, Function<String, Map<String, long[]>> bounds, Path expected, boolean withRelift2) throws Exception {
        List<String> ids = Relift2.entries(classes, primary);
        // the JVM accepts the class: the lifter's verifier would stop otherwise, and a fixture must verify (fixture-format section 7)
        Loader loader = new Loader(classes);
        Class<?> cls;
        try {
            cls = Class.forName(primary.replace('/', '.'), true, loader);
            cls.getDeclaredMethods();
            ok(name + ": the class loads and verifies");
        } catch (Throwable t) { fail(name + ": the JVM rejects the class: " + t); return; }

        List<BlockForm.Method> trusted;
        try {
            trusted = Lifter.liftBlocks(ClassPath.ofClasses(binaryNamed(classes)), ids, Ir.Compiler.valueOf(compiler));
        } catch (Throwable t) { fail(name + ": Lifter.liftBlocks fails: " + t); return; }
        String got = text(trusted);
        if (expected != null) {
            String want = Files.readString(expected, StandardCharsets.UTF_8);
            if (want.equals(got)) ok(name + ": the trusted block form is expected/" + expected.getFileName() + " byte for byte");
            else fail(name + ": the trusted block form differs from " + expected.getFileName() + " at " + firstDiff(want, got) + "\n--- got ---\n" + got);
        }
        if (withRelift2) compareWithRelift2(name, classes, ids, compiler, trusted, got);
        Map<String, BlockForm.Lifted> lifted = lifted(trusted);
        for (BlockForm.Method m : trusted) {
            if (m instanceof BlockForm.Lifted l) {
                if (m3Form(l)) { System.out.println("note " + name + " " + l.id() + ": a block form of M3 (M3-T1c): printed above; its soundness and its meaning are the M3-T1c review's"); continue; }
                if (m4Form(l)) { System.out.println("note " + name + " " + l.id() + ": a block form of M4 (a call that M4's L19 links, M4-T2a): printed above; its soundness and its meaning are the M4 readers'"); continue; }
                soundness(name, l);
                jvm(name, cls, lifted, l, positional(bounds, l), Integer.getInteger("inputs", 400));   // -Dinputs=N: the gate runs fewer
            }
        }
    }

    /**
     * Relift2's block form (the M2-T1a review's reading of the text, before its structurer threads the jumps) against the
     * trusted one, as text, method by method: the lifted methods and the refused ones alike. Since M2-T1e the trusted lifter
     * translates static calls and applies 7.1 to the run (the entries, no closure: a callee that is not an entry has no model),
     * so Relift2's side gets the same treatment here ({@link #relift2Texts}), and no method is skipped.
     */
    static void compareWithRelift2(String name, Map<String, byte[]> classes, List<String> ids, String compiler, List<BlockForm.Method> trusted, String got) {
        Map<String, String> others;
        try { others = relift2Texts(classes, ids, compiler); }
        catch (Throwable t) {
            // a gap of the review's second lifter, not of the code under review: the expected text and the JVM judge this class
            System.out.println("note " + name + ": Relift2 cannot lift the run (" + t + "); judged by expected/ and the JVM alone");
            return;
        }
        int same = 0;
        java.util.Set<String> later = m4Later(classes, trusted, others);
        for (BlockForm.Method m : trusted) {
            String mine = text(List.of(m));
            String other = others.get(m.id());
            if (other == null) {
                System.out.println("note " + name + " " + m.id() + ": Relift2 cannot lift it; judged by expected/ and the JVM alone");
                continue;
            }
            if (!other.equals(mine) && other.startsWith("refused ") && mine.startsWith("refused ") && withoutUndecided(other, later).equals(withoutUndecided(mine, later))) {
                same++;
                System.out.println("note " + name + " " + m.id() + ": the same refusal, but for UNKNOWN_EXTERNAL of a callee outside Relift2's reading (M3's or M4's), which is undecided here (M4-T2a reviewer step)");
            }
            else if (other.equals(mine)) same++;
            else if (later.contains(m.id()) && !m3Refusal(other)) System.out.println("note " + name + " " + m.id() + ": a record of M4 (a class type, an instruction or a row of M4, L19's widened calls, or a caller of such a record "
                    + "with no reason of its own): the M4 readers' (M4-T2a reviewer step)");
            else if (m3Refusal(other)) System.out.println("note " + name + " " + m.id() + ": Relift2 (M2) refuses it for an instruction or a type of M3; the record is the M3-T1c review's");
            else if (m2StackEntryRow(other, mine)) System.out.println("note " + name + " " + m.id() + ": Relift2 (M2) refuses a block entered with a reference (the stack-entry row of L15); since M3-T1c an array entry is held and the structurer is asked: the record is the M3-T1c review's");
            else fail(name + " " + m.id() + ": Relift2's block form differs from the trusted one at " + firstDiff(other, mine) + "\n--- trusted ---\n" + mine + "--- Relift2 ---\n" + other);
        }
        if (same > 0) ok(name + ": Relift2's block form (names, locals, statements, terminators, lines, reasons) equals the trusted one on " + same + " method(s)");
    }

    static String firstDiff(String a, String b) {
        int n = Math.min(a.length(), b.length());
        int i = 0;
        while (i < n && a.charAt(i) == b.charAt(i)) i++;
        int from = Math.max(0, i - 60);
        return "char " + i + ": ..." + a.substring(from, Math.min(a.length(), i + 80)).replace("\n", "\\n") + "... vs ..." + b.substring(from, Math.min(b.length(), i + 80)).replace("\n", "\\n") + "...";
    }

    static Map<String, byte[]> binaryNamed(Map<String, byte[]> classes) {
        Map<String, byte[]> out = new HashMap<>();
        for (var e : classes.entrySet()) out.put(e.getKey().replace('/', '.'), e.getValue());
        return out;
    }

    /**
     * The header's bounds (docs/fixture-format.md 9.2), per method: {@code bound: <name> in lo..hi} by the parameter's name, or
     * {@code #i} by its position (the {@code .asm} listings have no names), read by the M2-T1a review's parser (Judge).
     */
    static Function<String, Map<String, long[]>> bounds(String text) {
        return Judge.bounds(text);
    }

    /** The bounds of the parameters of {@code l}, by position. */
    static Map<Integer, long[]> positional(Function<String, Map<String, long[]>> bounds, BlockForm.Lifted l) {
        Map<String, long[]> bs = bounds.apply(l.id());
        Map<Integer, long[]> out = new HashMap<>();
        for (int i = 0; i < l.params().size(); i++) {
            long[] b = bs.get(l.params().get(i).name());
            if (b == null) b = bs.get("#" + i);
            if (b != null) out.put(i, b);
        }
        return out;
    }

    // ------------------------------------------------------------------ the text of a block form

    static String trustedText(Map<String, byte[]> classes, List<String> ids, String compiler) throws Exception {
        return text(Lifter.liftBlocks(ClassPath.ofClasses(binaryNamed(classes)), ids, Ir.Compiler.valueOf(compiler)));
    }

    static String text(List<BlockForm.Method> methods) {
        StringBuilder sb = new StringBuilder();
        for (BlockForm.Method m : methods) {
            if (m instanceof BlockForm.Refused r) {
                sb.append("refused ").append(r.id()).append('\n');
                for (Ir.Reason reason : r.record().reasons()) {
                    sb.append("  ").append(reason.code()).append(reason.detail().map(d -> ":" + d).orElse("")).append(reason.at().map(x -> " at " + x).orElse("")).append(reason.line().map(x -> " line " + x).orElse("")).append('\n');
                }
                continue;
            }
            BlockForm.Lifted l = (BlockForm.Lifted) m;
            sb.append("method ").append(l.id()).append('\n');
            sb.append("params");
            for (Ir.Param p : l.params()) sb.append(' ').append(p.name()).append(':').append(p.type());
            sb.append('\n');
            sb.append("ret ").append(l.ret().type()).append('\n');
            sb.append("locals");
            for (Ir.Local x : l.locals()) sb.append(' ').append(x.name()).append(':').append(x.type());
            sb.append('\n');
            for (BlockForm.Block b : l.blocks()) {
                sb.append("block ").append(b.number()).append(" at ").append(b.at()).append(b.line().map(x -> " line " + x).orElse("")).append('\n');
                for (Ir.Code c : b.statements()) sb.append("  ").append(stmt(c)).append('\n');
                sb.append("  ").append(switch (b.terminator()) {
                    case BlockForm.Exit e -> "exit";
                    case BlockForm.Goto g -> "goto " + g.target();
                    case BlockForm.Branch br -> "branch " + cond(br.cond()) + " taken " + br.taken() + " fall " + br.fall() + br.line().map(x -> " line " + x).orElse("");
                    case BlockForm.Switch s -> {
                        StringBuilder t = new StringBuilder("switch ").append(expr(s.selector())).append(" keys");
                        for (BlockForm.Key k : s.keys()) t.append(' ').append(k.key()).append(':').append(k.target());
                        t.append(" default ").append(s.dflt()).append(s.line().map(x -> " line " + x).orElse(""));
                        yield t.toString();
                    }
                }).append('\n');
            }
        }
        return sb.toString();
    }

    static String stmt(Ir.Code c) {
        return switch (c) {
            case Ir.Assign a -> "assign " + a.local() + " := " + expr(a.value()) + (a.narrow() ? " narrow" : "") + a.line().map(x -> " line " + x).orElse("");   // M6-T4b reviewer step: 3.3's narrow member, after the value and before the line (section 9's order)
            case Ir.CheckDivisor d -> "check.divisor " + expr(d.divisor()) + d.line().map(x -> " line " + x).orElse("");
            case Ir.Return r -> "return " + expr(r.value()) + r.line().map(x -> " line " + x).orElse("");
            // L19 (M2-T1e): `call` when the result is dropped, else the assignment of the call node to a temporary (3.3)
            case Ir.CallStmt s -> "call " + call(s.call()) + s.line().map(x -> " line " + x).orElse("");
            case Ir.AssignCall a -> "assign " + a.local() + " := " + call(a.call()) + a.line().map(x -> " line " + x).orElse("");
            // M3-T1c (printed, so that a form that holds them can be read and pinned; Relift2 and the interpreter here are M2's)
            case Ir.ReturnVoid r -> "return" + r.line().map(x -> " line " + x).orElse("");
            case Ir.Store st -> "store " + place(st.place()) + " := " + expr(st.value()) + st.line().map(x -> " line " + x).orElse("");
            case Ir.CheckNonNull k -> "check.nonnull " + place(k.place()) + k.line().map(x -> " line " + x).orElse("");
            case Ir.CheckIndex k -> "check.index " + place(k.array()) + " " + expr(k.index()) + k.line().map(x -> " line " + x).orElse("");
            case Ir.CheckNewSize k -> "check.newsize " + expr(k.length()) + k.line().map(x -> " line " + x).orElse("");
            default -> throw new IllegalStateException("not a statement of the block form (13.1): " + c);
        };
    }

    static String place(Ir.Place p) {
        return switch (p) {
            case Ir.LocalPlace l -> l.name();
            case Ir.ElemPlace e -> "elem(" + place(e.array()) + ", " + expr(e.index()) + ")";
            case Ir.FieldPlace f -> "field(" + place(f.base()) + ", " + f.className() + ", " + f.name() + ")"; // M4: shown, never read by a check of M1 to M3
            // M5-T1b reviewer step: shown with its whole triple, never read by a check of M1 to M3 (the interpreter below casts a load's place to a
            // local, so a form that holds one fails there, and Relift2 refuses getstatic: no comparison takes it)
            case Ir.StaticPlace s -> "static(" + s.key().className() + ", " + s.key().name() + ", " + s.key().type().descriptor() + ")";
        };
    }

    /**
     * M4-T2a reviewer step: the methods of the run that are outside Relift2's reading since M4 (M2-T1a/tools/M4Scope): those that Relift2 refuses
     * for an instruction or a type of M3 or M4, or for L19's row of M2 for a Z parameter; those whose trusted block form holds M4's content (a class
     * type, a call that M2's V-CALL-1 does not take, a statement of M3 or M4) or a row of M4; and, up the calls, a method that Relift2 refuses for
     * UNKNOWN_EXTERNAL of such a method alone.
     */
    static java.util.Set<String> m4Later(Map<String, byte[]> classes, List<BlockForm.Method> trusted, Map<String, String> others) {
        java.util.Set<String> later = new java.util.HashSet<>();
        for (BlockForm.Method m : trusted) {
            if (m instanceof BlockForm.Lifted l && (m3Form(l) || m4Form(l))) later.add(m.id());
            if (m instanceof BlockForm.Refused r) for (Ir.Reason x : r.record().reasons()) if (M4Scope.trustedRow(reasonMap(x.code(), x.detail().orElse(null), x.at().orElse(null)), classes)) later.add(m.id());
            String other = others.get(m.id());
            if (other == null) continue;
            if (m3Refusal(other)) later.add(m.id());
            for (Map<String, Object> x : reasonsOf(other)) if (M4Scope.secondReason(x, m.id(), classes)) later.add(m.id());
        }
        boolean changed = true;
        while (changed) {
            changed = false;
            for (var e : others.entrySet()) {
                if (later.contains(e.getKey()) || !e.getValue().startsWith("refused ")) continue;
                List<Map<String, Object>> rs = reasonsOf(e.getValue());
                boolean onlyLater = !rs.isEmpty();
                for (Map<String, Object> x : rs) if (!"UNKNOWN_EXTERNAL".equals(x.get("code")) || !later.contains(x.get("detail"))) onlyLater = false;
                if (onlyLater) { later.add(e.getKey()); changed = true; }
            }
        }
        return later;
    }

    /** The reasons of a refused method's text ({@code CODE[:detail][ at N][ line L]}), as reason maps. */
    static List<Map<String, Object>> reasonsOf(String refusedText) {
        List<Map<String, Object>> out = new ArrayList<>();
        for (String l : refusedText.split("\n")) {
            if (!l.startsWith("  ")) continue;
            String t = l.trim();
            Integer at = null;
            int li = t.indexOf(" line ");
            if (li >= 0) t = t.substring(0, li);
            int ai = t.indexOf(" at ");
            if (ai >= 0) { at = Integer.valueOf(t.substring(ai + 4)); t = t.substring(0, ai); }
            int ci = t.indexOf(':');
            out.add(reasonMap(ci < 0 ? t : t.substring(0, ci), ci < 0 ? null : t.substring(ci + 1), at));
        }
        return out;
    }

    static Map<String, Object> reasonMap(String code, String detail, Integer at) {
        Map<String, Object> m = new HashMap<>();
        m.put("code", code);
        if (detail != null) m.put("detail", detail);
        if (at != null) m.put("at", at);
        return m;
    }

    /** A refused method's text without its UNKNOWN_EXTERNAL lines for a callee of {@code later}: whether such a call has a model is not Relift2's to say. */
    static String withoutUndecided(String refusedText, java.util.Set<String> later) {
        StringBuilder sb = new StringBuilder();
        for (String l : refusedText.split("\n", -1)) {
            String t = l.trim();
            if (l.startsWith("  ") && t.startsWith("UNKNOWN_EXTERNAL:") && later.contains(t.substring(17).split(" ")[0])) continue;
            sb.append(l).append('\n');
        }
        return sb.toString();
    }

    /** M4-T2a reviewer step: a lifted block form with a call whose target's descriptor M2's V-CALL-1 does not take (L19 links them from M4), or a class type. */
    static boolean m4Form(BlockForm.Lifted l) {
        for (BlockForm.Block b : l.blocks()) for (Ir.Code c : b.statements()) {
            Ir.Call call = c instanceof Ir.CallStmt s ? s.call() : c instanceof Ir.AssignCall a ? a.call() : null;
            if (call != null && (call.dispatch().isPresent() || M4Scope.content("\"target\":\"" + call.target() + "\""))) return true;
        }
        return false;
    }

    /** M3-T1c: a block form that holds a type, a statement or a node of M3, which the interpreter and the checks written for M1 and M2 do not read. */
    static boolean m3Form(BlockForm.Lifted l) {
        for (Ir.Param p : l.params()) if (p.type() != Ir.Type.I && p.type() != Ir.Type.J && p.type() != Ir.Type.Z) return true;
        if (l.ret().type() != Ir.Type.I && l.ret().type() != Ir.Type.J && l.ret().type() != Ir.Type.Z) return true;
        for (Ir.Local x : l.locals()) if (x.type() != Ir.Type.I && x.type() != Ir.Type.J) return true;
        for (BlockForm.Block b : l.blocks()) {
            for (Ir.Code c : b.statements()) if (c instanceof Ir.Assign a && a.narrow()) return true;   // M6-T4b reviewer step: a narrowing (3.3) is M6's
            for (Ir.Code c : b.statements()) if (!(c instanceof Ir.Assign || c instanceof Ir.CheckDivisor || c instanceof Ir.Return || c instanceof Ir.CallStmt || c instanceof Ir.AssignCall)) return true;
            if (b.terminator() instanceof BlockForm.Branch br && !(br.cond() instanceof Ir.Cmp)) return true;
        }
        String t = text(List.of(l));
        return t.contains("(i2b ") || t.contains("(i2s ") || t.contains("(i2c ") || t.contains("(alen ") || t.contains("(newarray ") || t.contains("(multianewarray ") || t.contains("(load elem(") || t.contains("(ofByte ") || t.contains("(ofShort ") || t.contains("(ofChar ") || t.contains("(toByte ") || t.contains("(toShort ") || t.contains("(toChar ") || t.contains("(test ");   // M6-T4b reviewer step: a tag test (3.2.4) is M6's
    }

    /** A call node (3.3): the callee's id, then the arguments in the order of the parameters. */
    static String call(Ir.Call c) {
        StringBuilder sb = new StringBuilder("(call ").append(c.target());
        for (Ir.Expr e : c.args()) sb.append(' ').append(expr(e));
        return sb.append(')').toString();
    }

    /** M3-T1c: Relift2's text of a refusal for an instruction that M3 translates (L22 to L29) or a type it reads: outside Relift2's (M2) reading. */
    static boolean m3Refusal(String relift2Text) {
        for (String l : relift2Text.split("\n")) {
            String t = l.trim();
            if (t.startsWith("UNSUPPORTED_INSN:")) {
                String mn = t.substring("UNSUPPORTED_INSN:".length()).split(" ")[0];
                if (List.of("aconst_null", "aload", "astore", "areturn", "return", "ifnull", "ifnonnull", "arraylength", "iaload", "laload", "baload", "caload", "saload", "aaload",
                        "iastore", "lastore", "bastore", "castore", "sastore", "aastore", "newarray", "anewarray", "multianewarray", "i2b", "i2s", "i2c").contains(mn)) return true;
            }
            if (t.startsWith("UNSUPPORTED_TYPE:")) {
                String d = t.substring("UNSUPPORTED_TYPE:".length()).split(" ")[0];
                if (d.equals("B") || d.equals("S") || d.equals("C") || d.equals("V") || (d.startsWith("[") && d.replace("[", "").matches("[ZBSCIJFD]"))) return true;
            }
        }
        return false;
    }

    /**
     * M3-T1c: both texts are refusals, what Relift2's has more are UNSUPPORTED_INSN reasons at an instruction (M2's stack-entry row of L15, which
     * fired for a reference entry; from M3 an array entry is held, L22) and what the trusted has more is IRREDUCIBLE_CFG (the structurer, asked now).
     */
    static boolean m2StackEntryRow(String relift2Text, String trustedText) {
        if (!relift2Text.startsWith("refused ") || !trustedText.startsWith("refused ")) return false;
        java.util.Set<String> a = new java.util.TreeSet<>(), b = new java.util.TreeSet<>();
        for (String l : relift2Text.split("\n")) if (l.startsWith("  ")) a.add(l.trim());
        for (String l : trustedText.split("\n")) if (l.startsWith("  ")) b.add(l.trim());
        boolean more = false;
        for (String r : a) if (!b.contains(r)) { if (r.startsWith("UNSUPPORTED_INSN:") && r.contains(" at ")) more = true; else return false; }
        for (String r : b) if (!a.contains(r) && !r.startsWith("IRREDUCIBLE_CFG")) return false;
        return more;
    }

    static String cmp(Ir.Cmp c) { return "(" + c.op() + " " + expr(c.left()) + " " + expr(c.right()) + ")"; }

    /** A condition of a branch: a cmp (L16), or, since M3-T1c, a nullcmp (L27: the test of an array entry against null). */
    static String cond(Ir.Cond c) {
        return switch (c) {
            case Ir.Cmp m -> cmp(m);
            case Ir.NullCmp n -> "(" + n.op() + " " + expr(n.arg()) + ")";
        };
    }

    static String expr(Ir.Expr e) {
        return switch (e) {
            case Ir.Const k -> "(const " + k.type() + " " + k.value() + ")";
            case Ir.Load l -> "(load " + place(l.place()) + ")";
            case Ir.Unop u -> "(" + u.op() + " " + expr(u.arg()) + ")";
            case Ir.Binop b -> "(" + b.op() + " " + expr(b.left()) + " " + expr(b.right()) + ")";
            case Ir.Conv v -> "(" + v.op() + " " + expr(v.arg()) + ")";
            case Ir.Alen a -> "(alen " + place(a.array()) + ")";
            case Ir.New n -> "(new " + n.className() + ")"; // M4
            case Ir.NewArray n -> "(newarray " + n.type() + " " + expr(n.length()) + ")";
            case Ir.MultiNewArray n -> {
                StringBuilder sb = new StringBuilder("(multianewarray ").append(n.type());
                for (Ir.Expr x : n.lengths()) sb.append(' ').append(expr(x));
                yield sb.append(')').toString();
            }
            case Ir.Test t -> "(test " + t.className() + " " + expr(t.arg()) + ")";   // M6-T4b reviewer step: 3.2.4's tag test, its members k, class, arg in that order
        };
    }

    // Relift2's block form in the same text (its statements are JSON maps, its terminators its own records).

    /** One method of Relift2's run: its reasons of steps 1 to 3, its calls, and its block form as text (null when it has a reason). */
    record Second(Relift2 r, String body) {}

    /**
     * Relift2's block form for the run {@code ids}, id by id: steps 1 to 3 of each method (Relift2's scan, unreachable code,
     * and translation up to the block form: not its structurer, whose threading changes the arms in place), then 7.1 over the
     * run as this review reads it: {@code S0} is the methods with no reason, {@code M*} the largest subset of {@code S0} every
     * call of which has its callee in the subset and linked (L19) to the caller's class, and a method that is not in {@code M*}
     * is refused with its own reasons and {@code UNKNOWN_EXTERNAL:<callee>} at each call that is not so satisfied, in the order
     * of V-RSN-2. A method that Relift2 cannot translate (a gap of the tool) is left out of the result, and out of {@code S0}.
     */
    static Map<String, String> relift2Texts(Map<String, byte[]> classes, List<String> ids, String compiler) {
        List<String> sorted = new ArrayList<>(new java.util.TreeSet<>(ids));
        sorted.sort(Relift2::compareUtf8);
        Map<String, Second> run = new LinkedHashMap<>();
        Map<String, Throwable> gaps = new LinkedHashMap<>();
        for (String id : sorted) {
            Relift2 r = new Relift2(classes, id, compiler);
            // Relift2.run() up to its translate(): steps 1 and 2, then the block form, and not the structurer (13.1's threading
            // changes the arms in place, and the block form under review is the one before it)
            r.at = r.offsets();
            r.lines = r.lineTable();
            List<org.objectweb.asm.tree.AbstractInsnNode> list = new ArrayList<>();
            for (org.objectweb.asm.tree.AbstractInsnNode n = r.mn.instructions.getFirst(); n != null; n = n.getNext()) if (n.getOpcode() >= 0) { r.index.put(n, list.size()); list.add(n); }
            r.insns = list.toArray(new org.objectweb.asm.tree.AbstractInsnNode[0]);
            r.scan();
            if (r.reasons.isEmpty()) r.unreachable();
            String body = null;
            if (r.reasons.isEmpty()) {
                try { r.translate(); body = relift2Body(r); }
                catch (Relift2.BadEntry be) { r.reasons.addAll(be.reasons); }
                catch (Throwable t) { gaps.put(id, t); continue; }
            }
            run.put(id, new Second(r, body));
        }
        // 7.1: S0, then M* as the greatest fixpoint; a call is satisfied when its callee is in M* and linked (L19)
        java.util.Set<String> in = new java.util.HashSet<>();
        java.util.Set<String> recordedIds = new java.util.HashSet<>(sorted);   // every method of the run has a record (7.2's precedence)
        for (Second x : run.values()) if (x.r().reasons.isEmpty()) in.add(x.r().id);
        Map<String, java.util.Set<Integer>> satisfiedAt = new HashMap<>();   // id -> offsets of the calls that are satisfied
        boolean changed = true;
        while (changed) {
            changed = false;
            for (Second x : run.values()) {
                if (!in.contains(x.r().id)) continue;
                java.util.Set<Integer> sat = new java.util.HashSet<>();
                for (Relift2.CallSite c : x.r().calls) if (satisfied(classes, recordedIds, in, x.r(), c)) sat.add(c.at());
                satisfiedAt.put(x.r().id, sat);
                if (sat.size() != x.r().calls.size()) { in.remove(x.r().id); changed = true; }
            }
        }
        Map<String, String> out = new LinkedHashMap<>();
        for (Second x : run.values()) {
            Relift2 r = x.r();
            if (in.contains(r.id)) { out.put(r.id, x.body()); continue; }
            List<Relift2.Reason> reasons = new ArrayList<>(r.reasons);
            for (Relift2.CallSite c : r.calls) {
                if (!c.idFits()) continue;
                if (satisfied(classes, recordedIds, in, r, c)) continue;
                boolean dup = false;
                for (Relift2.Reason y : reasons) if (y.code().equals("UNKNOWN_EXTERNAL") && c.target().equals(y.detail()) && y.at() != null && y.at() == c.at()) dup = true;
                if (!dup) reasons.add(new Relift2.Reason("UNKNOWN_EXTERNAL", c.target(), c.at(), c.line()));
            }
            Relift2.sortReasons(reasons);
            StringBuilder sb = new StringBuilder("refused ").append(r.id).append('\n');
            for (Relift2.Reason reason : reasons) {
                sb.append("  ").append(reason.code()).append(reason.detail() == null ? "" : ":" + reason.detail()).append(reason.at() == null ? "" : " at " + reason.at()).append(reason.line() == null ? "" : " line " + reason.line()).append('\n');
            }
            out.put(r.id, sb.toString());
        }
        return out;
    }

    /**
     * 7.1 as this M2 reading takes it since M5-T2c (its reviewer step): a call is satisfied when its callee is in {@code M*} and
     * linked (L19), or when the callee has no record of the run ({@code recorded}: 7.2, "a target that has a method record is always
     * judged as that record") and the call links to an admitted JDK row by E2 ({@link #e2}).
     */
    static boolean satisfied(Map<String, byte[]> classes, java.util.Set<String> recorded, java.util.Set<String> in, Relift2 caller, Relift2.CallSite c) {
        return (in.contains(c.target()) && linked(classes, caller, c)) || (!recorded.contains(c.target()) && e2(caller, c));
    }

    /**
     * The sixteen scalar rows of E1 that E3 admits (docs/ir-spec.md 7.2, the committed verdicts: every Math, Integer and Long row),
     * as IR ids (2.2). Their descriptors hold only I and J, so this M2 reading can take them.
     */
    static final java.util.Set<String> E2_SCALAR = Spec2.E2_SCALAR;

    /**
     * The thirteen array rows that E3 admits (the committed verdicts, docs/jdk-model-closure.txt: arraycopy, the six whole-array fills
     * and the six copyOf rows; the six range fills are blocked). A caller of one has an array of its own, which Relift2 (M2) refuses, so
     * it is a record of M3 (Linked.m3Ids), and this reading reads E2 only where the link does not depend on what M3 adds (M5-T2c step 4d,
     * the activation's gate, which met floatFill of review/M5-T2c/JdkRefusedCallers.java). These eight have no narrow parameter, so E2
     * items 1 and 2 decide them in any caller: L19 (a) to (c), and (d) has nothing to ask.
     */
    static final java.util.Set<String> E2_ARRAY_WIDE = java.util.Set.of(
            "java.util.Arrays#fill([II)V", "java.util.Arrays#fill([JJ)V",
            "java.util.Arrays#copyOf([ZI)[Z", "java.util.Arrays#copyOf([BI)[B", "java.util.Arrays#copyOf([SI)[S",
            "java.util.Arrays#copyOf([CI)[C", "java.util.Arrays#copyOf([II)[I", "java.util.Arrays#copyOf([JI)[J");

    /**
     * The four whole-array fills whose value parameter is narrow. L19 decides (d) "on the block form that the translation writes for the
     * caller ..., and only for a caller that steps 1 to 3 of section 7 did not refuse": its calls are judged "by (a) to (c) alone". So
     * in a caller that the scan refuses ({@link #scanRefused}) the call links; in any other, (d) needs 3.2.3 on M3's block form, which
     * this reading does not have ({@link #undecided}).
     */
    static final java.util.Set<String> E2_NARROW_FILL = java.util.Set.of(
            "java.util.Arrays#fill([ZZ)V", "java.util.Arrays#fill([BB)V", "java.util.Arrays#fill([SS)V", "java.util.Arrays#fill([CC)V");

    /**
     * E2 item 3: an arraycopy links only on step 3's analysis types (L12), and "a caller that step 1 or step 2 of section 7 refuses is not
     * given the analysis": there the call does not link. So in a caller that the scan refuses it is {@code UNKNOWN_EXTERNAL}; in any other
     * the link needs M3's analysis types, which this reading does not have ({@link #undecided}).
     */
    static final String ARRAYCOPY = "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V";

    /**
     * The codes that only the scan (step 1) gives and that this M2 reading gives by the same rows as the text today: a parameter or the
     * return of type F or D and an instruction of a float kind, {@code synchronized} and the monitor instructions, an exception table that
     * is not empty, an {@code invokedynamic}. The other codes of Relift2 are its own type rows, its refusals of what M3 and M4 translate
     * (Linked.m3Reason, M4Scope.secondReason) and step 4's; none of them says that today's scan refuses the method.
     */
    static final java.util.Set<String> SCAN_CODES = java.util.Set.of("FLOAT", "MONITOR", "EXCEPTION_HANDLER", "INVOKEDYNAMIC");

    /** Whether one of the codes (a record's, or Relift2's reasons) is a reason of the scan by {@link #SCAN_CODES}: the method is refused at step 1. */
    static boolean scanRefused(java.util.Collection<String> codes) {
        for (String code : codes) if (SCAN_CODES.contains(code)) return true;
        return false;
    }

    static boolean scanRefused(Relift2 caller) {
        List<String> codes = new ArrayList<>();
        for (Relift2.Reason r : caller.reasons) codes.add(r.code());
        return scanRefused(codes);
    }

    /**
     * Whether the link of a call of {@code target} is outside this reading: an arraycopy or a narrow fill in a caller that the scan does
     * not refuse. Its {@code UNKNOWN_EXTERNAL} is not compared (Linked.undecidedJdk), as one of a callee of M3 or M4 is not (Linked.undecided).
     */
    static boolean undecided(String target, boolean scanRefused) {
        return !scanRefused && (ARRAYCOPY.equals(target) || E2_NARROW_FILL.contains(target));
    }

    /**
     * E2 of docs/ir-spec.md 7.2, read from the text, for the rows this reading decides: the instruction is {@code invokestatic} (every
     * call site of Relift2 is one) whose symbolic owner, name and descriptor are string-equal to an admitted row; L19 (a): a
     * {@code CONSTANT_Methodref}, not an {@code InterfaceMethodref} (the owner is a class); (b) and (c): the rows are public static
     * members of public classes, so every caller has access; (d): no narrow parameter, or a narrow fill in a caller that the scan refuses
     * (judged by (a) to (c) alone). An arraycopy never links here: where this reading decides it, the scan refused its caller (item 3).
     * Where the class file was read from does not matter (2.6: a {@code java.*} class on the class path is the image's).
     */
    static boolean e2(Relift2 caller, Relift2.CallSite c) {
        String t = c.target();
        // M6-F1b reviewer step: M6's J rows (KU2: "J links by E2 unchanged") and K's five of I and J where the owner is a platform class (Spec2.e2Row)
        if (!Spec2.e2Row(t) && !E2_ARRAY_WIDE.contains(t) && !(E2_NARROW_FILL.contains(t) && scanRefused(caller))) return false;
        for (org.objectweb.asm.tree.AbstractInsnNode n : caller.insns) {
            if (n instanceof org.objectweb.asm.tree.MethodInsnNode mi && n.getOpcode() == org.objectweb.asm.Opcodes.INVOKESTATIC && caller.at.get(n) == c.at()) return !mi.itf;
        }
        throw new IllegalStateException(caller.id + ": no invokestatic at " + c.at());
    }

    /**
     * L19, "Linking", read from the text: the callee is a static method with code that the class named by the instruction
     * declares (nowhere else); the instruction is an InterfaceMethodref exactly when that class is an interface; the class is
     * public or in the caller's package; and the method is public, or protected or package-private in the caller's package, or
     * private in the caller's own class. A callee whose class is not among the classes of the run has no model: not linked.
     */
    static boolean linked(Map<String, byte[]> classes, Relift2 caller, Relift2.CallSite c) {
        org.objectweb.asm.tree.MethodInsnNode insn = null;
        for (org.objectweb.asm.tree.AbstractInsnNode n : caller.insns) {
            if (n instanceof org.objectweb.asm.tree.MethodInsnNode mi && n.getOpcode() == org.objectweb.asm.Opcodes.INVOKESTATIC && caller.at.get(n) == c.at()) insn = mi;
        }
        if (insn == null) throw new IllegalStateException(caller.id + ": no invokestatic at " + c.at());
        byte[] bytes = classes.get(insn.owner);
        if (bytes == null) return false;
        org.objectweb.asm.tree.ClassNode owner = new org.objectweb.asm.tree.ClassNode();
        new org.objectweb.asm.ClassReader(bytes).accept(owner, org.objectweb.asm.ClassReader.SKIP_FRAMES);
        if (!owner.name.equals(insn.owner)) return false;
        org.objectweb.asm.tree.MethodNode callee = null;
        for (org.objectweb.asm.tree.MethodNode mn : owner.methods) if (mn.name.equals(insn.name) && mn.desc.equals(insn.desc)) callee = mn;
        int acc = callee == null ? 0 : callee.access;
        if (callee == null || (acc & org.objectweb.asm.Opcodes.ACC_STATIC) == 0 || (acc & (org.objectweb.asm.Opcodes.ACC_ABSTRACT | org.objectweb.asm.Opcodes.ACC_NATIVE)) != 0 || callee.instructions.size() == 0) return false;
        if (insn.itf != ((owner.access & org.objectweb.asm.Opcodes.ACC_INTERFACE) != 0)) return false;
        String callerPkg = caller.cn.name.contains("/") ? caller.cn.name.substring(0, caller.cn.name.lastIndexOf('/')) : "";
        String ownerPkg = owner.name.contains("/") ? owner.name.substring(0, owner.name.lastIndexOf('/')) : "";
        boolean samePackage = callerPkg.equals(ownerPkg);
        if ((owner.access & org.objectweb.asm.Opcodes.ACC_PUBLIC) == 0 && !samePackage) return false;
        if ((acc & org.objectweb.asm.Opcodes.ACC_PUBLIC) != 0) return true;
        if ((acc & org.objectweb.asm.Opcodes.ACC_PRIVATE) != 0) return owner.name.equals(caller.cn.name);
        return samePackage;   // protected, or no access flag
    }

    /** The text of Relift2's block form after translate(): the same lines as {@link #text} writes for the trusted one. */
    static String relift2Body(Relift2 r) {
        String id = r.id;
        StringBuilder sb = new StringBuilder();
        sb.append("method ").append(id).append('\n');
        sb.append("params");
        for (Map<String, Object> p : r.params) sb.append(' ').append(p.get("name")).append(':').append(p.get("type"));
        sb.append('\n');
        sb.append("ret ").append(id.substring(id.lastIndexOf(')') + 1)).append('\n');
        sb.append("locals");
        for (Map<String, Object> x : r.locals) sb.append(' ').append(x.get("name")).append(':').append(x.get("type"));
        sb.append('\n');
        for (Relift2.Block b : r.blocks) {
            int at = b.offset < 0 ? r.blocks.get(1).offset : b.offset;
            Integer line = b.offset < 0 ? null : r.lines.get(r.insns[b.first]);
            sb.append("block ").append(b.id).append(" at ").append(at).append(line == null ? "" : " line " + line).append('\n');
            for (Map<String, Object> s : b.stmts) sb.append("  ").append(jstmt(s)).append('\n');
            sb.append("  ").append(switch (b.term) {
                case Relift2.Exit e -> "exit";
                case Relift2.Goto g -> "goto " + g.target();
                case Relift2.Branch br -> "branch " + jcmp(br.cond()) + " taken " + br.taken() + " fall " + br.fall() + (br.line() == null ? "" : " line " + br.line());
                case Relift2.Switch s -> {
                    StringBuilder t = new StringBuilder("switch ").append(jexpr(s.selector())).append(" keys");
                    for (int k = 0; k < s.keys().length; k++) t.append(' ').append(s.keys()[k]).append(':').append(s.targets()[k]);
                    t.append(" default ").append(s.dflt()).append(s.line() == null ? "" : " line " + s.line());
                    yield t.toString();
                }
            }).append('\n');
        }
        return sb.toString();
    }

    /** The whole run as one text, in id order (the random programs: one method, no call). */
    static String relift2Text(Map<String, byte[]> classes, List<String> ids, String compiler) {
        StringBuilder sb = new StringBuilder();
        for (String t : relift2Texts(classes, ids, compiler).values()) sb.append(t);
        return sb.toString();
    }

    @SuppressWarnings("unchecked")
    static String jstmt(Map<String, Object> s) {
        String ln = s.containsKey("line") ? " line " + s.get("line") : "";
        return switch ((String) s.get("k")) {
            case "assign" -> "assign " + s.get("local") + " := " + jvalue((Map<String, Object>) s.get("value")) + ln;
            case "check.divisor" -> "check.divisor " + jexpr((Map<String, Object>) s.get("divisor")) + ln;
            case "return" -> "return " + jexpr((Map<String, Object>) s.get("value")) + ln;
            case "call" -> "call " + jcall(s) + ln;
            default -> throw new IllegalStateException("not a statement of the block form (13.1): " + s);
        };
    }

    /** The value of an assign: an expression, or a call node (3.3, L19). */
    @SuppressWarnings("unchecked")
    static String jvalue(Map<String, Object> v) { return "call".equals(v.get("k")) ? jcall(v) : jexpr(v); }

    @SuppressWarnings("unchecked")
    static String jcall(Map<String, Object> c) {
        StringBuilder sb = new StringBuilder("(call ").append(c.get("target"));
        for (Object a : (List<Object>) c.get("args")) sb.append(' ').append(jexpr((Map<String, Object>) a));
        return sb.append(')').toString();
    }

    @SuppressWarnings("unchecked")
    static String jcmp(Map<String, Object> c) { return "(" + c.get("op") + " " + jexpr((Map<String, Object>) c.get("left")) + " " + jexpr((Map<String, Object>) c.get("right")) + ")"; }

    @SuppressWarnings("unchecked")
    static String jexpr(Map<String, Object> e) {
        return switch ((String) e.get("k")) {
            case "const" -> "(const " + e.get("type") + " " + e.get("value") + ")";
            case "load" -> "(load " + ((Map<String, Object>) e.get("place")).get("name") + ")";
            case "unop" -> "(" + e.get("op") + " " + jexpr((Map<String, Object>) e.get("arg")) + ")";
            case "conv" -> "(" + e.get("op") + " " + jexpr((Map<String, Object>) e.get("arg")) + ")";
            case "binop" -> "(" + e.get("op") + " " + jexpr((Map<String, Object>) e.get("left")) + " " + jexpr((Map<String, Object>) e.get("right")) + ")";
            default -> throw new IllegalStateException("not an expression: " + e);
        };
    }

    // ------------------------------------------------------------------ what the block form must satisfy on its own

    /** Checks of 13.1 and 2.5 that need no second reading: numbering, arms in range, a return exactly under exit, names unique, keys ascending, depth. */
    static void soundness(String name, BlockForm.Lifted l) {
        List<String> errs = new ArrayList<>();
        int n = l.blocks().size();
        for (int i = 0; i < n; i++) {
            BlockForm.Block b = l.blocks().get(i);
            if (b.number() != i) errs.add("block " + i + " is numbered " + b.number());
            if (i > 0 && b.at() < l.blocks().get(i - 1).at()) errs.add("block " + i + " at " + b.at() + " is below block " + (i - 1));
            for (int t : b.terminator().arms()) if (t < 0 || t >= n) errs.add("block " + i + " has an arm to " + t);
            if (i > 0 && b.terminator().arms().contains(0) && l.blocks().get(0).statements().stream().anyMatch(s -> s instanceof Ir.Assign a && a.value() instanceof Ir.Conv c && c.op() == Ir.ConvOp.ofBool)) errs.add("an edge into the entry block");
            boolean endsReturn = !b.statements().isEmpty() && b.statements().get(b.statements().size() - 1) instanceof Ir.Return;
            if (endsReturn != (b.terminator() instanceof BlockForm.Exit)) errs.add("block " + i + ": return and exit do not match");
            for (int k = 0; k + 1 < b.statements().size(); k++) if (b.statements().get(k) instanceof Ir.Return) errs.add("block " + i + ": a return that is not last");
            for (Ir.Code c : b.statements()) {
                int d = switch (c) { case Ir.Assign a -> depth(a.value()); case Ir.CheckDivisor x -> depth(x.divisor()); case Ir.Return x -> depth(x.value()); case Ir.CallStmt x -> callDepth(x.call()); case Ir.AssignCall x -> callDepth(x.call()); default -> 0; };
                if (d > 64) errs.add("block " + i + ": an expression of depth " + d);
            }
            if (b.terminator() instanceof BlockForm.Switch s) {
                for (int k = 1; k < s.keys().size(); k++) if (s.keys().get(k - 1).key() >= s.keys().get(k).key()) errs.add("block " + i + ": keys not ascending");
                if (depth(s.selector()) > 64) errs.add("block " + i + ": a selector of depth " + depth(s.selector()));
                // 13.1's grouping: keys by target, those to the default's block left out, keys ascending in a group, groups by first key, arms in that order then the default
                List<BlockForm.Group> groups = s.groups();
                java.util.Set<Integer> seenTargets = new java.util.HashSet<>();
                List<Integer> covered = new ArrayList<>();
                Integer lastFirst = null;
                for (BlockForm.Group g : groups) {
                    if (g.target() == s.dflt()) errs.add("block " + i + ": a group to the default's block");
                    if (!seenTargets.add(g.target())) errs.add("block " + i + ": two groups to block " + g.target());
                    if (g.keys().isEmpty()) errs.add("block " + i + ": an empty group");
                    for (int k = 1; k < g.keys().size(); k++) if (g.keys().get(k - 1) >= g.keys().get(k)) errs.add("block " + i + ": a group's keys not ascending");
                    if (lastFirst != null && !g.keys().isEmpty() && lastFirst >= g.keys().get(0)) errs.add("block " + i + ": groups not ascending by first key");
                    if (!g.keys().isEmpty()) lastFirst = g.keys().get(0);
                    for (int key : g.keys()) {
                        covered.add(key);
                        if (s.keys().stream().noneMatch(x -> x.key() == key && x.target() == g.target())) errs.add("block " + i + ": key " + key + " grouped to the wrong block");
                    }
                }
                List<Integer> wantCovered = new ArrayList<>();
                for (BlockForm.Key k : s.keys()) if (k.target() != s.dflt()) wantCovered.add(k.key());
                java.util.Collections.sort(covered);
                if (!covered.equals(wantCovered)) errs.add("block " + i + ": the groups cover " + covered + ", the keys not to the default are " + wantCovered);
                List<Integer> arms = new ArrayList<>();
                for (BlockForm.Group g : groups) arms.add(g.target());
                arms.add(s.dflt());
                if (!arms.equals(s.arms())) errs.add("block " + i + ": arms " + s.arms() + " are not the groups' targets then the default " + arms);
            }
            if (b.terminator() instanceof BlockForm.Branch br && br.cond() instanceof Ir.Cmp cm && (depth(cm.left()) > 63 || depth(cm.right()) > 63)) errs.add("block " + i + ": a cmp of depth above 64");
        }
        java.util.Set<String> names = new java.util.HashSet<>();
        for (Ir.Param p : l.params()) if (!names.add(p.name())) errs.add("name twice: " + p.name());
        for (Ir.Local x : l.locals()) if (!names.add(x.name())) errs.add("name twice: " + x.name());
        for (String s : names) if (!s.matches("[A-Za-z_][A-Za-z0-9_]*")) errs.add("not a name: " + s);
        if (errs.isEmpty()) ok(name + " " + l.id() + ": numbering, arms, returns, names and depth");
        else fail(name + " " + l.id() + ": " + errs);
    }

    /** A call node counts one level over its arguments (3.4, L13), so a call whose argument is 64 deep is 65: refused by this count. */
    static int callDepth(Ir.Call c) {
        int d = 0;
        for (Ir.Expr e : c.args()) d = Math.max(d, depth(e));
        return 1 + d;
    }

    static int depth(Ir.Expr e) {
        return switch (e) {
            case Ir.Const k -> 1;
            case Ir.Load x -> 1;
            case Ir.Unop u -> 1 + depth(u.arg());
            case Ir.Binop b -> 1 + Math.max(depth(b.left()), depth(b.right()));
            case Ir.Conv v -> 1 + depth(v.arg());
            case Ir.Test t -> 1 + depth(t.arg());   // M6-T4b reviewer step: 3.2.4, "its depth is 1 plus the depth of arg"
            default -> throw new IllegalStateException("a construct of M3 reaches a test written for M1 and M2: " + (e));
        };
    }

    // ------------------------------------------------------------------ the blocks against the JVM

    static final long FUEL = 200_000;
    static final long DEPTH = 1_000;   // calls nested at once (3.3 has no bound; the JVM's stack has one, so neither side is compared past it)

    record Outcome(String kind, Object value) {
        @Override public String toString() { return kind + (value == null ? "" : " " + value); }
    }

    /**
     * Runs the block form (13.1, section 4) on the edge inputs of the parameters and compares with the JVM; the model runs first so an
     * input it cannot finish is skipped. {@code methods} are the lifted methods of the run, which a call statement reaches (3.3).
     */
    static void jvm(String name, Class<?> cls, Map<String, BlockForm.Lifted> methods, BlockForm.Lifted l, Map<Integer, long[]> bounds, int cap) {
        String id = l.id();
        String mname = id.substring(id.indexOf('#') + 1, id.indexOf('('));
        String desc = id.substring(id.indexOf('('));
        Method target = null;
        for (Method m : cls.getDeclaredMethods()) {
            if (m.getName().equals(mname) && Modifier.isStatic(m.getModifiers()) && org.objectweb.asm.Type.getMethodDescriptor(m).equals(desc)) target = m;
        }
        if (target == null) { fail(name + " " + id + ": no such method on the JVM"); return; }
        target.setAccessible(true);
        int runs = 0, skipped = 0;
        for (Object[] args : inputs(l.params(), bounds, cap, id.hashCode())) {
            Outcome model;
            try { model = run(methods, l, args, new long[2]); }
            catch (Fuel f) { skipped++; continue; }
            Outcome real;
            try {
                Object v = target.invoke(null, args);
                real = new Outcome("returns", v);
            } catch (InvocationTargetException x) {
                real = new Outcome("throws", x.getCause().getClass().getName());
            } catch (IllegalAccessException | IllegalArgumentException x) { fail(name + " " + id + ": cannot invoke: " + x); return; }
            if (!model.toString().equals(real.toString())) {
                fail(name + " " + id + " on " + Arrays.toString(args) + ": the JVM " + real + ", the blocks " + model);
                return;
            }
            runs++;
        }
        ok(name + " " + id + ": the blocks agree with the JVM on " + runs + " input(s)" + (skipped > 0 ? " (" + skipped + " skipped: fuel)" : ""));
    }

    static final long[] EDGE_I = {0, 1, -1, 2, -2, 3, 5, 7, 10, 31, 32, 33, 63, 64, 65, 100, -100, 255, 256, 1000, Integer.MAX_VALUE, Integer.MIN_VALUE, Integer.MAX_VALUE - 1, Integer.MIN_VALUE + 1};
    static final long[] EDGE_J = {0, 1, -1, 2, -2, 3, 5, 7, 63, 64, 65, 100, -100, 1L << 31, -(1L << 31), (1L << 32) + 5, Long.MAX_VALUE, Long.MIN_VALUE, Long.MAX_VALUE - 1, Long.MIN_VALUE + 1, Integer.MAX_VALUE, Integer.MIN_VALUE};

    static List<Object[]> inputs(List<Ir.Param> params, Map<Integer, long[]> bounds, int cap, int seed) {
        List<List<Object>> per = new ArrayList<>();
        for (int i = 0; i < params.size(); i++) {
            Ir.Type t = params.get(i).type();
            List<Object> vs = new ArrayList<>();
            long[] b = bounds.get(i);
            if (t == Ir.Type.Z) { vs.add(Boolean.FALSE); vs.add(Boolean.TRUE); }
            else {
                long[] edges = t == Ir.Type.I ? EDGE_I : EDGE_J;
                java.util.LinkedHashSet<Long> set = new java.util.LinkedHashSet<>();
                if (b != null) { set.add(b[0]); set.add(b[1]); set.add(b[0] + 1); set.add(b[1] - 1); set.add(b[0] + 2); set.add(b[1] - 2); }
                for (long e : edges) set.add(e);
                for (long v : set) {
                    if (b != null && (v < b[0] || v > b[1])) continue;
                    vs.add(t == Ir.Type.I ? (Object) (int) v : (Object) v);
                }
            }
            per.add(vs);
        }
        long total = 1;
        for (List<Object> vs : per) total *= vs.size();
        List<Object[]> out = new ArrayList<>();
        if (total <= cap) {
            int[] idx = new int[per.size()];
            for (long k = 0; k < total; k++) {
                Object[] args = new Object[per.size()];
                for (int i = 0; i < per.size(); i++) args[i] = per.get(i).get(idx[i]);
                out.add(args);
                for (int i = per.size() - 1; i >= 0; i--) { if (++idx[i] < per.get(i).size()) break; idx[i] = 0; }
            }
        } else {
            Random r = new Random(seed);
            for (int k = 0; k < cap; k++) {
                Object[] args = new Object[per.size()];
                for (int i = 0; i < per.size(); i++) args[i] = per.get(i).get(r.nextInt(per.get(i).size()));
                out.add(args);
            }
        }
        return out;
    }

    static final class Fuel extends RuntimeException { Fuel() { super(null, null, false, false); } }

    /**
     * An interpreter of the block form from 13.1 and section 4: statements in order, then the terminator. Written for this review.
     * A call (3.3, L19) evaluates its arguments left to right and runs the callee's blocks in a state of its own; the caller's
     * run ends with the callee's exception when it throws, and a result of a {@code Z} callee is read as 0 or 1. {@code fuel}
     * counts the blocks run by the whole run, callees included, so a recursion that does not end is a {@link Fuel}.
     */
    static Outcome run(Map<String, BlockForm.Lifted> methods, BlockForm.Lifted l, Object[] args, long[] fuel) {
        Map<String, Object> st = new HashMap<>();
        for (int i = 0; i < l.params().size(); i++) st.put(l.params().get(i).name(), args[i]);
        int at = 0;
        for (; fuel[0] < FUEL; fuel[0]++) {
            BlockForm.Block b = l.blocks().get(at);
            for (Ir.Code c : b.statements()) {
                switch (c) {
                    case Ir.Assign a -> st.put(a.local(), eval(a.value(), st));
                    case Ir.CallStmt s -> {
                        Outcome o = invoke(methods, s.call(), st, fuel);
                        if (o.kind().equals("throws")) return o;
                    }
                    case Ir.AssignCall a -> {
                        Outcome o = invoke(methods, a.call(), st, fuel);
                        if (o.kind().equals("throws")) return o;
                        st.put(a.local(), o.value() instanceof Boolean z ? (Object) (z ? 1 : 0) : o.value());
                    }
                    case Ir.CheckDivisor d -> {
                        Object v = eval(d.divisor(), st);
                        if (v instanceof Integer i ? i == 0 : (Long) v == 0L) return new Outcome("throws", "java.lang.ArithmeticException");
                    }
                    case Ir.Return r -> {
                        Object v = eval(r.value(), st);   // in a Z method the lifter wrote toBool over the value (L7), which gives a Boolean
                        if (l.ret().type() == Ir.Type.Z && !(v instanceof Boolean)) throw new IllegalStateException("a Z method returns without toBool: " + r);
                        return new Outcome("returns", v);
                    }
                    default -> throw new IllegalStateException("not a statement of the block form (13.1): " + c);
                }
            }
            at = switch (b.terminator()) {
                case BlockForm.Exit e -> throw new IllegalStateException("exit without a return");
                case BlockForm.Goto g -> g.target();
                case BlockForm.Branch br -> holds(br.cond(), st) ? br.taken() : br.fall();
                case BlockForm.Switch s -> {
                    int sel = (Integer) eval(s.selector(), st);
                    int t = s.dflt();
                    for (BlockForm.Key k : s.keys()) if (k.key() == sel) { t = k.target(); break; }
                    yield t;
                }
            };
        }
        throw new Fuel();
    }

    /** A call node: the arguments left to right (section 5, rule 5), then the callee's blocks; the callee is a lifted method of the run (V-CALL-2). */
    static Outcome invoke(Map<String, BlockForm.Lifted> methods, Ir.Call call, Map<String, Object> st, long[] fuel) {
        BlockForm.Lifted callee = methods.get(call.target());
        if (callee == null && Spec2.rowModel(call.target())) {   // M5-T2c reviewer step: a linked JDK row (7.2), Spec2's model of it; M6-F1b: M6's rows
            Object[] argv = new Object[call.args().size()];
            for (int i = 0; i < argv.length; i++) argv[i] = eval(call.args().get(i), st);
            try { return new Outcome("returns", Spec2.jdkRow(call.target(), argv)); }
            catch (Spec2.Interp.Throws t) { return new Outcome("throws", t.cls); }
        }
        if (callee == null) throw new IllegalStateException("a call of " + call.target() + ", which is not a lifted method of the run (V-CALL-2)");
        if (++fuel[1] > DEPTH) throw new Fuel();
        if (callee.params().size() != call.args().size()) throw new IllegalStateException("a call of " + call.target() + " with " + call.args().size() + " argument(s)");
        Object[] argv = new Object[call.args().size()];
        for (int i = 0; i < argv.length; i++) {
            argv[i] = eval(call.args().get(i), st);
            if (callee.params().get(i).type() == Ir.Type.Z) throw new IllegalStateException("a call of " + call.target() + ", which has a boolean parameter (L19)");
        }
        Outcome o = run(methods, callee, argv, fuel);
        fuel[1]--;
        return o;
    }

    static boolean holds(Ir.Cond cond, Map<String, Object> st) {
        if (!(cond instanceof Ir.Cmp c)) throw new IllegalStateException("a construct of M3 reaches a test written for M1 and M2: " + cond);
        int a = (Integer) eval(c.left(), st), b = (Integer) eval(c.right(), st);
        return switch (c.op()) {
            case icmpeq -> a == b; case icmpne -> a != b; case icmplt -> a < b; case icmpge -> a >= b; case icmpgt -> a > b; case icmple -> a <= b;
        };
    }

    static Object eval(Ir.Expr e, Map<String, Object> st) {
        return switch (e) {
            case Ir.Const k -> k.type() == Ir.Type.J ? (Object) Long.parseLong(k.value()) : (Object) Integer.parseInt(k.value());
            case Ir.Load x -> {
                Object v = st.get(((Ir.LocalPlace) x.place()).name());
                if (v == null) throw new IllegalStateException("read of " + ((Ir.LocalPlace) x.place()).name() + " before any assignment (V-USE-2)");
                yield v;
            }
            case Ir.Unop u -> u.op() == Ir.UnOp.ineg ? (Object) (-(Integer) eval(u.arg(), st)) : (Object) (-(Long) eval(u.arg(), st));
            case Ir.Conv v -> switch (v.op()) {
                case i2l -> (long) (Integer) eval(v.arg(), st);
                case l2i -> (int) (long) (Long) eval(v.arg(), st);
                case ofBool -> ((Boolean) eval(v.arg(), st)) ? 1 : 0;
                case toBool -> ((Integer) eval(v.arg(), st) & 1) != 0;
                default -> throw new IllegalStateException("a construct of M3 reaches a test written for M1 and M2: " + (v.op()));
            };
            case Ir.Binop b -> {
                Object l = eval(b.left(), st), r = eval(b.right(), st);
                yield switch (b.op()) {
                    case iadd -> (Integer) l + (Integer) r;
                    case isub -> (Integer) l - (Integer) r;
                    case imul -> (Integer) l * (Integer) r;
                    case idiv -> (Integer) l / (Integer) r;
                    case irem -> (Integer) l % (Integer) r;
                    case iand -> (Integer) l & (Integer) r;
                    case ior -> (Integer) l | (Integer) r;
                    case ixor -> (Integer) l ^ (Integer) r;
                    case ishl -> (Integer) l << (Integer) r;
                    case ishr -> (Integer) l >> (Integer) r;
                    case iushr -> (Integer) l >>> (Integer) r;
                    case ladd -> (Long) l + (Long) r;
                    case lsub -> (Long) l - (Long) r;
                    case lmul -> (Long) l * (Long) r;
                    case ldiv -> (Long) l / (Long) r;
                    case lrem -> (Long) l % (Long) r;
                    case land -> (Long) l & (Long) r;
                    case lor -> (Long) l | (Long) r;
                    case lxor -> (Long) l ^ (Long) r;
                    case lshl -> (Long) l << (Integer) r;
                    case lshr -> (Long) l >> (Integer) r;
                    case lushr -> (Long) l >>> (Integer) r;
                    case lcmp -> Long.compare((Long) l, (Long) r);
                };
            }
            // M6-T4b reviewer step: a tag test (3.2.4) is 0 on null and 1 or 0 by the object's variant; this interpreter's state holds no object, so none reaches it (m3Form)
            case Ir.Test t -> throw new IllegalStateException("a construct of M6 (3.2.4, a tag test) reaches an interpreter written for M1 and M2: " + e);
            default -> throw new IllegalStateException("a construct of M3 reaches a test written for M1 and M2: " + (e));
        };
    }

    /** A loader of the classes under test, child first for them and parent first for everything else. */
    static final class Loader extends ClassLoader {
        final Map<String, byte[]> classes = new HashMap<>();
        Loader(Map<String, byte[]> byInternal) {
            super(Blocks.class.getClassLoader());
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

    // ------------------------------------------------------------------ the m2 examples of section 11

    static void examples(Path spec, Path tmp) throws Exception {
        String md = Files.readString(spec, StandardCharsets.UTF_8);
        int n = 0;
        for (Judge.Example e : Judge.examples(md)) {
            if (!e.name().startsWith("m2-") || e.source() == null) continue;
            n++;
            Map<String, byte[]> classes;
            if (e.javaSource()) {
                Path dir = tmp.resolve(e.name());
                Files.createDirectories(dir);
                Files.writeString(dir.resolve("A.java"), e.source());
                classes = Relift2.compile(dir.resolve("A.java"), dir.resolve("classes"));
            } else classes = Shapes.assemble(e.source());
            judge(e.name(), classes, "p/A", e.javaSource() ? "javac" : "assembler", id -> Map.of(), null);
        }
        if (n != 8) fail("expected 8 m2- examples with a source, found " + n);
    }

    // ------------------------------------------------------------------ goto_w and a far conditional branch

    /**
     * A method whose branch target is more than 32 KB away: ASM writes {@code ifeq FAR} as {@code ifne SKIP; goto_w FAR; SKIP:}
     * (the condition inverted, a {@code goto_w}), and the far code is reached by the fall arm, so nothing is dead. The
     * lifter must read {@code goto_w} as {@code goto} (section 6) and the offsets past 32767 (section 7, {@code at}).
     */
    static void wide() throws Exception {
        org.objectweb.asm.ClassWriter cw = new org.objectweb.asm.ClassWriter(org.objectweb.asm.ClassWriter.COMPUTE_FRAMES | org.objectweb.asm.ClassWriter.COMPUTE_MAXS);
        cw.visit(52, org.objectweb.asm.Opcodes.ACC_PUBLIC | org.objectweb.asm.Opcodes.ACC_SUPER, "r/W", null, "java/lang/Object", null);
        org.objectweb.asm.MethodVisitor mv = cw.visitMethod(org.objectweb.asm.Opcodes.ACC_PUBLIC | org.objectweb.asm.Opcodes.ACC_STATIC, "f", "(II)I", null, null);
        mv.visitCode();
        org.objectweb.asm.Label far = new org.objectweb.asm.Label(), loop = new org.objectweb.asm.Label();
        mv.visitVarInsn(org.objectweb.asm.Opcodes.ILOAD, 1);           // a value held on the stack across the far jump
        mv.visitVarInsn(org.objectweb.asm.Opcodes.ILOAD, 0);
        mv.visitJumpInsn(org.objectweb.asm.Opcodes.IFEQ, far);
        for (int i = 0; i < 20000; i++) { mv.visitInsn(org.objectweb.asm.Opcodes.ICONST_1); mv.visitInsn(org.objectweb.asm.Opcodes.IADD); }   // 40 KB of straight code
        mv.visitLabel(loop);
        mv.visitIincInsn(0, -1);
        mv.visitVarInsn(org.objectweb.asm.Opcodes.ILOAD, 0);
        mv.visitJumpInsn(org.objectweb.asm.Opcodes.IFGT, loop);         // a back edge in the far part
        mv.visitInsn(org.objectweb.asm.Opcodes.IRETURN);
        mv.visitLabel(far);
        mv.visitInsn(org.objectweb.asm.Opcodes.INEG);
        mv.visitInsn(org.objectweb.asm.Opcodes.IRETURN);
        mv.visitMaxs(0, 0);
        mv.visitEnd();
        cw.visitEnd();
        byte[] bytes = cw.toByteArray();
        boolean hasGotoW = false;
        for (byte b : bytes) if ((b & 0xFF) == 0xC8) hasGotoW = true;
        if (!hasGotoW) fail("wide: no goto_w byte in the class (the check would be vacuous)");
        Map<String, byte[]> classes = Map.of("r/W", bytes);
        // Relift2 is not consulted here: it computes offsets itself and counts a goto_w as three bytes, so every offset after
        // it is two short (a gap of the M2-T1a review's tool, found by this check). The offsets are checked by arithmetic instead.
        judge("wide (goto_w, a far branch)", classes, "r/W", "assembler", id -> Map.of("#0", new long[] {-3, 50}), null, false);
        for (BlockForm.Method m : Lifter.liftBlocks(ClassPath.ofClasses(binaryNamed(classes)), List.of("r.W#f(II)I"), Ir.Compiler.assembler)) {
            if (m instanceof BlockForm.Lifted l) {
                List<Integer> at = new ArrayList<>();
                for (BlockForm.Block b : l.blocks()) at.add(b.at());
                // iload_1 (0), iload_0 (1), ifne (2), goto_w (5), SKIP (10), 20,000 pairs to 40009, LOOP: iinc (40010), iload_0 (40013),
                // ifgt (40014), ireturn (40017), FAR: ineg (40018), ireturn (40019)
                List<Integer> want = List.of(0, 5, 10, 40010, 40017, 40018);
                if (at.equals(want)) ok("wide: the blocks start at " + at + " (goto_w is five bytes; ifeq became ifne + goto_w)");
                else fail("wide: the blocks start at " + at + ", expected " + want);
                BlockForm.Terminator t0 = l.blocks().get(0).terminator();
                if (t0 instanceof BlockForm.Branch br && br.cond() instanceof Ir.Cmp cm && cm.op() == Ir.CmpOp.icmpne && br.taken() == 2 && br.fall() == 1
                        && l.blocks().get(1).terminator() instanceof BlockForm.Goto g && g.target() == 5) ok("wide: block 0 branches (icmpne p0 0) taken 2 fall 1, block 1 is goto 5 (the goto_w)");
                else fail("wide: unexpected terminators " + t0 + " / " + l.blocks().get(1).terminator());
            }
        }
    }

    // ------------------------------------------------------------------ random programs

    static void random(int count, long seed, Path tmp, int version) throws Exception {
        Files.createDirectories(tmp);
        int lifted = 0, refused = 0, runs = 0;
        for (int k = 0; k < count; k++) {
            long s = seed * 1_000_003L + k;
            Gen g = new Gen(new Random(s), version);
            byte[] bytes = g.generate("r/G" + k);
            Map<String, byte[]> classes = Map.of("r/G" + k, bytes);
            String name = "random " + k + " (seed " + s + ")";
            Loader loader = new Loader(classes);
            Class<?> cls;
            try { cls = Class.forName("r.G" + k, true, loader); cls.getDeclaredMethods(); }
            catch (Throwable t) { Files.write(tmp.resolve("G" + k + ".class"), bytes); fail(name + ": the generated class does not verify (a bug of the generator): " + t); continue; }
            List<String> ids = List.of("r.G" + k + "#f" + g.desc);
            List<BlockForm.Method> trusted;
            try { trusted = Lifter.liftBlocks(ClassPath.ofClasses(binaryNamed(classes)), ids, Ir.Compiler.assembler); }
            catch (Throwable t) { Files.write(tmp.resolve("G" + k + ".class"), bytes); fail(name + ": Lifter.liftBlocks fails: " + t); continue; }
            String got = text(trusted);
            String again = text(Lifter.liftBlocks(ClassPath.ofClasses(binaryNamed(classes)), ids, Ir.Compiler.assembler));
            if (!again.equals(got)) fail(name + ": two lifts of the same class differ (determinism)");
            String other;
            try { other = relift2Text(classes, ids, "assembler"); }
            catch (Throwable t) { Files.write(tmp.resolve("G" + k + ".class"), bytes); fail(name + ": Relift2 fails: " + t); continue; }
            int before = fails;
            if (!other.equals(got)) fail(name + ": Relift2's block form differs from the trusted one at " + firstDiff(other, got));
            for (BlockForm.Method m : trusted) {
                if (m instanceof BlockForm.Lifted l) {
                    lifted++;
                    soundness(name, l);
                    int o = oks;
                    jvm(name, cls, lifted(trusted), l, Map.of(), 60);
                    runs += oks - o;
                } else {
                    refused++;
                    fail(name + ": refused: " + got);
                }
            }
            if (fails > before || System.getenv("BLOCKS_DUMP") != null) { Files.write(tmp.resolve("G" + k + ".class"), bytes); Files.writeString(tmp.resolve("G" + k + ".blocks.txt"), got); Files.writeString(tmp.resolve("G" + k + ".relift2.txt"), other); }
        }
        System.out.println("random: " + count + " programs (class version " + version + "), " + lifted + " lifted, " + refused + " refused, instructions " + Gen.instructions + ", blocks " + Gen.blocks);
    }
}
