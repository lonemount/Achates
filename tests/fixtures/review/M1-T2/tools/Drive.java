import achates.ir.Ir;
import achates.ir.IrError;
import achates.ir.IrValidator;
import achates.ir.IrWriter;
import achates.lift.ClassPath;
import achates.lift.EntryException;
import achates.lift.LiftFailure;
import achates.lift.Lifter;
import java.io.ByteArrayOutputStream;
import java.io.OutputStream;
import java.io.StringWriter;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.lang.reflect.Modifier;
import java.net.URI;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashMap;
import java.util.HashSet;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import java.util.Set;
import java.util.TreeMap;
import java.util.function.Consumer;
import javax.tools.FileObject;
import javax.tools.ForwardingJavaFileManager;
import javax.tools.JavaCompiler;
import javax.tools.JavaFileManager;
import javax.tools.JavaFileObject;
import javax.tools.SimpleJavaFileObject;
import javax.tools.StandardJavaFileManager;
import javax.tools.ToolProvider;
import org.objectweb.asm.ClassReader;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.Label;
import org.objectweb.asm.MethodVisitor;
import org.objectweb.asm.Opcodes;
import org.objectweb.asm.tree.AbstractInsnNode;
import org.objectweb.asm.tree.ClassNode;
import org.objectweb.asm.tree.FrameNode;
import org.objectweb.asm.tree.InsnNode;
import org.objectweb.asm.tree.LabelNode;
import org.objectweb.asm.tree.LineNumberNode;
import org.objectweb.asm.tree.LocalVariableNode;
import org.objectweb.asm.tree.MethodNode;
import org.objectweb.asm.tree.VarInsnNode;

/**
 * The reviewer's driver for the M1-T2 fixtures: it calls {@code achates.lift.Lifter} on classes compiled in process by
 * {@code javac} or assembled with ASM, and judges the result with its own reading of {@code docs/ir-spec.md}: an
 * interpreter of section 4 compared with the JVM by reflection, a model of the lifter's rules on javac's straight-line
 * int code (L2, L3, L4, L10, L11, L13, 2.5), the shapes L3 and L13 prescribe, and byte-for-byte expected documents.
 * Not part of the tool; review evidence only (`run.sh` runs it; `achates evidence` replaces it in M3).
 *
 * <pre>
 *   java Drive expected  <Fixture.java> <expected.ir.json>   the static methods of the class, byte for byte, and the JVM
 *   java Drive deep      <Deep.java>                         L13: every static method lifts, is valid, at most 64 deep, equals the model, agrees with the JVM
 *   java Drive copybound <CopyBound.java>                    L3's bound on copies, by node count, under L13; the model; the JVM
 *   java Drive asm       <before M2: yes|no>                 assembled shapes, L13 on assembled shapes (deferred ones run from their milestone;
 *                                                            run.sh says whether STATUS.md's token is before M2 on PLAN section 14's road)
 * </pre>
 */
public class Drive {
    static int fails = 0;
    static int deferred = 0;

    static void fail(String m) { System.out.println("FAIL " + m); fails++; }
    static void ok(String m) { System.out.println("ok   " + m); }

    public static void main(String[] a) throws Exception {
        switch (a[0]) {
            case "expected" -> expected(Path.of(a[1]), Path.of(a[2]));
            case "deep" -> deep(Path.of(a[1]));
            case "copybound" -> copybound(Path.of(a[1]));
            case "asm" -> asm(a[1]);
            default -> throw new IllegalArgumentException("expected | deep | copybound | asm");
        }
        if (deferred > 0) System.out.println(deferred + " deferred");
        System.exit(fails == 0 ? 0 : 1);
    }

    // ------------------------------------------------------------------ modes

    /** The lifter's bytes for the fixture's static methods equal the expected file; the file is valid; the JVM agrees. */
    static void expected(Path java, Path expectedFile) throws Exception {
        Map<String, byte[]> classes = compile(java, "-g");
        String cls = primary(java);
        List<String> entries = staticEntries(classes, cls);
        byte[] want = Files.readAllBytes(expectedFile);
        List<IrError> errs = IrValidator.validate(want);
        if (!errs.isEmpty()) fail(expectedFile.getFileName() + " is not valid under the tool's validator: " + errs.get(0));
        Ir.Document doc;
        try {
            doc = Lifter.lift(ClassPath.ofClasses(classes), entries, Ir.Compiler.javac);
        } catch (Throwable t) {
            fail(java.getFileName() + ": the lifter threw " + t);
            return;
        }
        byte[] got = IrWriter.write(doc);
        if (Arrays.equals(want, got)) ok(java.getFileName() + ": the lifter reproduces " + expectedFile.getFileName() + " byte for byte");
        else fail(java.getFileName() + ": the lifter's bytes differ from " + expectedFile.getFileName() + ":\n" + new String(got, StandardCharsets.UTF_8));
        jvmAgree(classes, cls, doc, 100_000);
    }

    /**
     * Deep.java, under 3.4 and L13: every static method lifts, the document is valid, no statement is deeper than 64,
     * the body equals the reviewer's model (L13's stores exactly where the spec puts them), the method has the shape
     * it pins ({@link #deepShape}), and the JVM agrees.
     */
    static void deep(Path java) throws Exception {
        Map<String, byte[]> classes = compile(java, "-g");
        String cls = primary(java);
        for (String id : staticEntries(classes, cls)) {
            Ir.Document doc = judge(classes, cls, id);
            if (doc == null) continue;
            Ir.Lifted m = lifted(doc, id);
            Shape shape = deepShape(m);
            if (shape == null) { fail(id + ": the driver has no expectation for this method"); continue; }
            if (!shape.good()) { fail(id + ": expected " + shape.text() + "; got locals " + names(m.locals()) + " and " + cut(show(m.body()))); continue; }
            ok(id + ": lifted, valid, at most 64 deep, equal to the model; " + shape.text());
            jvmAgree(classes, cls, doc, 1000);
        }
    }

    /**
     * CopyBound.java: L3's bound on copies, by node count, under L13; every method lifts, is valid, is at most 64 deep,
     * equals the model, has the shape it pins ({@link #copyboundShape}), and agrees with the JVM.
     */
    static void copybound(Path java) throws Exception {
        Map<String, byte[]> classes = compile(java, "-g");
        String cls = primary(java);
        for (String id : staticEntries(classes, cls)) {
            Ir.Document doc = judge(classes, cls, id);
            if (doc == null) continue;
            Ir.Lifted m = lifted(doc, id);
            Shape shape = copyboundShape(m);
            if (shape == null) { fail(id + ": the driver has no expectation for this method"); continue; }
            if (!shape.good()) { fail(id + ": expected " + shape.text() + "; got locals " + names(m.locals()) + " and " + cut(show(m.body()))); continue; }
            ok(id + ": " + shape.text());
            jvmAgree(classes, cls, doc, 1000);
        }
    }

    /** A shape a fixture pins, stated on its own, and whether the lifted method has it. */
    record Shape(String text, boolean good) {}

    /**
     * The shape each method of Deep.java pins, stated on its own (the model is the other opinion): sum<n> has
     * floor((n - 2) / 63) temporaries t1..tk, each a tree of depth exactly 64 (the policy stores the popped entries of
     * depth 64 and nothing else), then one return that is the left-nested sum of n loads of x once the temporaries are
     * inlined. both64: both operands of the last iadd have depth 64, so both are stored, the left one first. divDeep:
     * the deep divisor is stored before L4's check, and the check tests the temporary. Null for another method.
     */
    static Shape deepShape(Ir.Lifted m) {
        String name = m.id().substring(m.id().indexOf('#') + 1, m.id().indexOf('('));
        List<Ir.Stmt> b = m.body();
        if (name.startsWith("sum")) {
            int n = Integer.parseInt(name.substring(3));
            int k = (n - 2) / 63;
            Map<String, Ir.Expr> temps = new HashMap<>();
            boolean good = m.locals().size() == k && b.size() == k + 1 && b.get(k) instanceof Ir.Return;
            for (int j = 0; good && j < k; j++) {
                String t = "t" + (j + 1);
                good = m.locals().get(j).equals(new Ir.Local(t, Ir.Type.I))
                        && b.get(j) instanceof Ir.Assign a && a.local().equals(t) && depth(a.value()) == 64;
                if (good) temps.put(t, ((Ir.Assign) b.get(j)).value());
            }
            good = good && inlinedChainLoads(((Ir.Return) b.get(k)).value(), "x", temps) == n;
            return new Shape(k + " temporaries of depth exactly 64, then a return that is the left-nested sum of " + n + " loads of x once they are inlined", good);
        }
        if (name.equals("both64")) {
            boolean good = m.locals().equals(List.of(new Ir.Local("t1", Ir.Type.I), new Ir.Local("t2", Ir.Type.I))) && b.size() == 3
                    && b.get(0) instanceof Ir.Assign a0 && a0.local().equals("t1") && chain(a0.value(), "x", "x") == 64
                    && b.get(1) instanceof Ir.Assign a1 && a1.local().equals("t2") && chain(a1.value(), "x", "x") == 64
                    && b.get(2) instanceof Ir.Return r && r.value().equals(new Ir.Binop(Ir.BinOp.iadd, load("t1"), load("t2")));
            return new Shape("t1 := <64 loads>; t2 := <64 loads>; return t1 + t2 (both operands of depth 64 stored, the left first)", good);
        }
        if (name.equals("divDeep")) {
            boolean good = m.locals().equals(List.of(new Ir.Local("t1", Ir.Type.I))) && b.size() == 3
                    && b.get(0) instanceof Ir.Assign a0 && a0.local().equals("t1") && chain(a0.value(), "b", "b") == 64
                    && b.get(1) instanceof Ir.CheckDivisor c && c.divisor().equals(load("t1"))
                    && b.get(2) instanceof Ir.Return r && r.value().equals(new Ir.Binop(Ir.BinOp.idiv, load("a"), load("t1")));
            return new Shape("t1 := <64 loads of b>; check.divisor(t1); return a / t1 (the store of the deep divisor before L4's check)", good);
        }
        // round 2
        if (name.equals("divBoth")) {
            boolean good = names(m.locals()).equals(List.of("t1:I", "t2:I")) && b.size() == 4
                    && b.get(0) instanceof Ir.Assign a0 && a0.local().equals("t1") && chain(a0.value(), "b", "b") == 64
                    && b.get(1) instanceof Ir.Assign a1 && a1.local().equals("t2") && chain(a1.value(), "b", "b") == 64
                    && b.get(2) instanceof Ir.CheckDivisor c && c.divisor().equals(load("t2"))
                    && b.get(3) instanceof Ir.Return r && r.value().equals(new Ir.Binop(Ir.BinOp.idiv, load("t1"), load("t2")));
            return new Shape("t1 := <64 loads of b>; t2 := <64 loads of b>; check.divisor(t2); return t1 / t2 (both stored, the left first, the check on the stored divisor)", good);
        }
        if (name.equals("negChain")) {
            boolean good = names(m.locals()).equals(List.of("t1:I")) && b.size() == 2
                    && b.get(0) instanceof Ir.Assign a0 && a0.local().equals("t1") && unaryChain(a0.value(), Ir.UnOp.ineg, "x") == 63
                    && b.get(1) instanceof Ir.Return r && unaryChain(r.value(), Ir.UnOp.ineg, "t1") == 7;
            return new Shape("t1 := ineg^63(x); return ineg^7(t1) (70 ineg: the 64th stores)", good);
        }
        if (name.equals("tempName")) {
            boolean good = names(m.locals()).equals(List.of("t1:I", "t1_1:I")) && b.size() == 3
                    && b.get(0) instanceof Ir.Assign a0 && a0.local().equals("t1") && chain(a0.value(), "x", "x") == 64
                    && b.get(1) instanceof Ir.Assign a1 && a1.local().equals("t1_1") && chain(a1.value(), "t1", "x") == 3
                    && b.get(2) instanceof Ir.Return r && r.value().equals(new Ir.Binop(Ir.BinOp.iadd, load("t1_1"), load("x")));
            return new Shape("t1 := <64 loads of x>; t1_1 := (t1 + x) + x; return t1_1 + x (L13's temporary takes t1 first; the source local t1 becomes t1_1)", good);
        }
        if (name.equals("tempTwo")) {
            boolean good = names(m.locals()).equals(List.of("t1:I", "t2:I")) && b.size() == 3
                    && b.get(0) instanceof Ir.Assign a0 && a0.local().equals("t1") && chain(a0.value(), "x", "x") == 64
                    && b.get(1) instanceof Ir.Assign a1 && a1.local().equals("t2") && chain(a1.value(), "t1", "x") == 3
                    && b.get(2) instanceof Ir.Return r && r.value().equals(new Ir.Binop(Ir.BinOp.iadd, load("t2"), load("x")));
            return new Shape("t1 := <64 loads of x>; t2 := (t1 + x) + x; return t2 + x (a source local named t2 does not clash with the temporary t1)", good);
        }
        if (name.equals("tempTaken")) {
            boolean good = names(m.locals()).equals(List.of("t1:I", "t1_1:I")) && b.size() == 3
                    && b.get(0) instanceof Ir.Assign a0 && a0.local().equals("t1") && a0.value().equals(load("x"))
                    && b.get(1) instanceof Ir.Assign a1 && a1.local().equals("t1_1") && chain(a1.value(), "x", "x") == 64
                    && b.get(2) instanceof Ir.Return r && r.value().equals(new Ir.Binop(Ir.BinOp.iadd, load("t1"), new Ir.Binop(Ir.BinOp.iadd, load("t1_1"), load("x"))));
            return new Shape("t1 := x; t1_1 := <64 loads of x>; return t1 + (t1_1 + x) (the source local t1 is taken; L13's temporary is t1_1)", good);
        }
        return null;
    }

    /**
     * The shape each method of CopyBound.java pins. at<n>: `int z = y = e` with e a balanced tree of n nodes and depth
     * 8 or 9, so L13 stores nothing: copied when n is at most 256 (`y := e; z := e`), stored first when it is more
     * (`t1 := e; y := t1; z := t1`). left129: the left-nested sum of 129 loads under the same statement: L13 stores t1
     * (64 loads of x) and t2 (t1 and 63 loads of x), both of depth 64, and `dup` copies `(t2 + x) + x`, 5 nodes, so
     * L3's bound has nothing to do. Null for another method.
     */
    static Shape copyboundShape(Ir.Lifted m) {
        String name = m.id().substring(m.id().indexOf('#') + 1, m.id().indexOf('('));
        List<Ir.Stmt> b = m.body();
        if (name.startsWith("at")) {
            int n = Integer.parseInt(name.substring(2));
            if (n <= 256) {
                boolean good = names(m.locals()).equals(List.of("y:I", "z:I")) && b.size() == 3
                        && b.get(0) instanceof Ir.Assign a0 && a0.local().equals("y") && nodes(a0.value()) == n && depth(a0.value()) <= 9
                        && b.get(1) instanceof Ir.Assign a1 && a1.local().equals("z") && a1.value().equals(a0.value())
                        && b.get(2) instanceof Ir.Return;
                return new Shape("y := e; z := e (e copied, " + n + " nodes, at most 9 deep)", good);
            }
            boolean good = names(m.locals()).equals(List.of("t1:I", "y:I", "z:I")) && b.size() == 4
                    && b.get(0) instanceof Ir.Assign a0 && a0.local().equals("t1") && nodes(a0.value()) == n && depth(a0.value()) <= 9
                    && b.get(1) instanceof Ir.Assign a1 && a1.local().equals("y") && a1.value().equals(load("t1"))
                    && b.get(2) instanceof Ir.Assign a2 && a2.local().equals("z") && a2.value().equals(load("t1"))
                    && b.get(3) instanceof Ir.Return;
            return new Shape("t1 := e; y := t1; z := t1 (e stored first, " + n + " nodes, at most 9 deep)", good);
        }
        if (name.equals("left129")) {
            boolean good = names(m.locals()).equals(List.of("t1:I", "t2:I", "y:I", "z:I")) && b.size() == 5
                    && b.get(0) instanceof Ir.Assign a0 && a0.local().equals("t1") && chain(a0.value(), "x", "x") == 64
                    && b.get(1) instanceof Ir.Assign a1 && a1.local().equals("t2") && chain(a1.value(), "t1", "x") == 64
                    && b.get(2) instanceof Ir.Assign a2 && a2.local().equals("y") && chain(a2.value(), "t2", "x") == 3
                    && b.get(3) instanceof Ir.Assign a3 && a3.local().equals("z") && a3.value().equals(a2.value())
                    && b.get(4) instanceof Ir.Return;
            return new Shape("t1 := <64 loads of x>; t2 := t1 + <63 loads of x>; y := (t2 + x) + x; z := (t2 + x) + x (L13's two stores, then a copy of 5 nodes)", good);
        }
        return null;
    }

    /**
     * Lifts one javac method and judges the document: the lifter returns (anything it throws is a failure here), the
     * tool's validator accepts the bytes, no statement is deeper than 64 (3.4; the driver's own count, since the
     * validator of a branch may predate V-SYN-4), and the method equals the reviewer's model. Null when any of that
     * fails.
     */
    static Ir.Document judge(Map<String, byte[]> classes, String cls, String id) {
        Ir.Document doc;
        try {
            doc = Lifter.lift(ClassPath.ofClasses(classes), List.of(id), Ir.Compiler.javac);
        } catch (Throwable t) {
            fail(id + ": the lifter threw " + t.getClass().getName() + ": " + String.valueOf(t.getMessage()).lines().findFirst().orElse(""));
            return null;
        }
        List<IrError> errs = IrValidator.validate(IrWriter.write(doc));
        if (!errs.isEmpty()) { fail(id + ": the document is not valid: " + errs.get(0)); return null; }
        Ir.Lifted m = lifted(doc, id);
        if (m == null) return null;
        for (int i = 0; i < m.body().size(); i++) {
            int d = depth(exprOf(m.body().get(i)));
            if (d > 64) { fail(id + ": statement " + i + " is " + d + " deep; 3.4 allows 64 (V-SYN-4)"); return null; }
        }
        Ir.Lifted want;
        try {
            want = Model.lift(classes.get(cls), id);
        } catch (RuntimeException e) {
            fail(id + ": the reviewer's model does not cover this method: " + e.getMessage());
            return null;
        }
        if (!m.equals(want)) {
            fail(id + ": differs from the reviewer's model of L2, L3, L4, L10, L11, L13 and 2.5\n  expected locals " + names(want.locals())
                    + ": " + cut(show(want.body())) + "\n  got      locals " + names(m.locals()) + ": " + cut(show(m.body())));
            return null;
        }
        return doc;
    }

    static List<String> names(List<Ir.Local> locals) { return locals.stream().map(l -> l.name() + ":" + l.type()).toList(); }

    static String brief(String s) { return s.length() <= 160 ? s : s.substring(0, 160) + " ... (" + s.length() + " characters)"; }

    static String cut(String s) { return s.length() <= 1500 ? s : s.substring(0, 1500) + " ... (" + s.length() + " characters)"; }

    // ------------------------------------------------------------------ the reviewer's model of the rules on javac's straight-line int code

    /**
     * The reviewer's reading of docs/ir-spec.md for the instructions Deep.java and CopyBound.java use: static methods
     * of int parameters and an int return, compiled with -g, made of iload, istore, ineg, the int binary operations,
     * dup and ireturn. The pending stack (L2); freshness and the bound of 256 nodes on copies (L3); check.divisor at a
     * division (L4); lines (L10); the locals array (L11); the depth rule (L13: a popped entry of depth 64 is stored to
     * a fresh temporary, the left operand first, before any statement of the instruction); names (2.5: the
     * LocalVariableTable entry that starts at offset 0 for a parameter, or after the first store for a local, t<k> for
     * a temporary, `_<n>` when taken). Anything else throws: the model then covers nothing, and the driver says so.
     */
    static final class Model {
        final List<Ir.Local> locals = new ArrayList<>();
        final List<Ir.Stmt> body = new ArrayList<>();
        final List<Ir.Expr> stack = new ArrayList<>();
        final Set<String> taken = new HashSet<>();
        final Map<Integer, String> slotName = new HashMap<>();
        final List<LocalVariableNode> lvt;
        Optional<Integer> line = Optional.empty();
        int temps = 0;

        Model(List<LocalVariableNode> lvt) { this.lvt = lvt == null ? List.of() : lvt; }

        static Ir.Lifted lift(byte[] classBytes, String id) {
            ClassNode cn = new ClassNode();
            new ClassReader(classBytes).accept(cn, 0);
            String name = id.substring(id.indexOf('#') + 1, id.indexOf('('));
            String desc = id.substring(id.indexOf('('));
            MethodNode mn = cn.methods.stream().filter(x -> x.name.equals(name) && x.desc.equals(desc)).findFirst()
                    .orElseThrow(() -> new IllegalStateException("no method " + id));
            if ((mn.access & Opcodes.ACC_STATIC) == 0 || !desc.matches("\\(I*\\)I")) throw new IllegalStateException("only static (I*)I methods");
            Model m = new Model(mn.localVariables);
            LabelNode first = null;
            for (AbstractInsnNode i = mn.instructions.getFirst(); i != null && first == null; i = i.getNext()) if (i instanceof LabelNode l) first = l;
            List<Ir.Param> params = new ArrayList<>();
            for (int i = 0; i < desc.length() - 3; i++) {
                String n = m.unique(m.lvtName(i, first).orElse("p" + i));
                params.add(new Ir.Param(n, Ir.Type.I, false, false));
                m.slotName.put(i, n);
            }
            for (AbstractInsnNode i = mn.instructions.getFirst(); i != null; i = i.getNext()) m.step(i);
            return new Ir.Lifted(id, Ir.Compiler.javac, params, new Ir.Ret(Ir.Type.I, false, false), m.locals, m.body);
        }

        /** 2.5, step 1: the LocalVariableTable entry for the slot whose range starts at the given label. */
        Optional<String> lvtName(int slot, LabelNode start) {
            return lvt.stream().filter(v -> v.index == slot && v.start == start).map(v -> v.name).findFirst();
        }

        /** 2.5, step 3. */
        String unique(String n) {
            String r = n;
            for (int k = 1; !taken.add(r); k++) r = n + "_" + k;
            return r;
        }

        /** An earlier store (L3, L13): assign(t, e) at the current instruction; the entry becomes load t. */
        Ir.Expr store(Ir.Expr e) {
            String t = unique("t" + (++temps));
            locals.add(new Ir.Local(t, Ir.Type.I));
            body.add(new Ir.Assign(t, e, line));
            return load(t);
        }

        Ir.Expr pop() { return stack.remove(stack.size() - 1); }

        void step(AbstractInsnNode i) {
            switch (i) {
                case LabelNode l -> {}
                case FrameNode f -> {}
                case LineNumberNode ln -> line = ln.line == 0 ? Optional.empty() : Optional.of(ln.line);
                case VarInsnNode v when v.getOpcode() == Opcodes.ILOAD -> {
                    String n = slotName.get(v.var);
                    if (n == null) throw new IllegalStateException("iload of a slot never stored: " + v.var);
                    stack.add(load(n));
                }
                case VarInsnNode v when v.getOpcode() == Opcodes.ISTORE -> {
                    Ir.Expr e = pop();
                    String n = slotName.get(v.var);
                    // L3: every remaining entry that reads the local is stored first, bottom to top.
                    if (n != null) for (int k = 0; k < stack.size(); k++) if (reads(stack.get(k), n)) stack.set(k, store(stack.get(k)));
                    if (n == null) {
                        AbstractInsnNode next = v.getNext();
                        while (next instanceof LineNumberNode || next instanceof FrameNode) next = next.getNext();
                        n = unique(lvtName(v.var, next instanceof LabelNode l ? l : null).orElse("l" + v.var));
                        slotName.put(v.var, n);
                        locals.add(new Ir.Local(n, Ir.Type.I));
                    }
                    body.add(new Ir.Assign(n, e, line));
                }
                case InsnNode x when x.getOpcode() == Opcodes.INEG -> {
                    Ir.Expr e = pop();
                    if (depth(e) == 64) e = store(e);
                    stack.add(new Ir.Unop(Ir.UnOp.ineg, e));
                }
                case InsnNode x when binop(x.getOpcode()) != null -> {
                    Ir.Expr right = pop();
                    Ir.Expr left = pop();
                    if (depth(left) == 64) left = store(left);
                    if (depth(right) == 64) right = store(right);
                    if (x.getOpcode() == Opcodes.IDIV || x.getOpcode() == Opcodes.IREM) body.add(new Ir.CheckDivisor(right, line));
                    stack.add(new Ir.Binop(binop(x.getOpcode()), left, right));
                }
                case InsnNode x when x.getOpcode() == Opcodes.DUP -> {
                    Ir.Expr top = stack.get(stack.size() - 1);
                    if (nodes(top) > 256) { top = store(top); stack.set(stack.size() - 1, top); }
                    stack.add(top);
                }
                case InsnNode x when x.getOpcode() == Opcodes.IRETURN -> body.add(new Ir.Return(pop(), line));
                default -> throw new IllegalStateException("instruction not modelled: opcode " + i.getOpcode());
            }
        }

        static Ir.BinOp binop(int opcode) {
            return switch (opcode) {
                case Opcodes.IADD -> Ir.BinOp.iadd;
                case Opcodes.ISUB -> Ir.BinOp.isub;
                case Opcodes.IMUL -> Ir.BinOp.imul;
                case Opcodes.IDIV -> Ir.BinOp.idiv;
                case Opcodes.IREM -> Ir.BinOp.irem;
                case Opcodes.IAND -> Ir.BinOp.iand;
                case Opcodes.IOR -> Ir.BinOp.ior;
                case Opcodes.IXOR -> Ir.BinOp.ixor;
                case Opcodes.ISHL -> Ir.BinOp.ishl;
                case Opcodes.ISHR -> Ir.BinOp.ishr;
                case Opcodes.IUSHR -> Ir.BinOp.iushr;
                default -> null;
            };
        }
    }

    // ------------------------------------------------------------------ assembled shapes

    interface Body { void emit(MethodVisitor mv); }

    static Map<String, byte[]> assemble(String cls, int access, String name, String desc, boolean computeMaxs, int maxStack, int maxLocals, Body body) {
        ClassWriter cw = new ClassWriter(computeMaxs ? ClassWriter.COMPUTE_MAXS : 0);
        cw.visit(Opcodes.V21, Opcodes.ACC_PUBLIC, cls.replace('.', '/'), null, "java/lang/Object", null);
        MethodVisitor mv = cw.visitMethod(access, name, desc, null, null);
        mv.visitCode();
        body.emit(mv);
        mv.visitMaxs(maxStack, maxLocals);
        mv.visitEnd();
        cw.visitEnd();
        return Map.of(cls, cw.toByteArray());
    }

    static Map<String, byte[]> assemble(String cls, String desc, Body body) {
        return assemble(cls, Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "m", desc, true, 0, 0, body);
    }

    static void asm(String beforeM2) throws Exception {
        if (!beforeM2.equals("yes") && !beforeM2.equals("no")) throw new IllegalArgumentException("asm <before M2: yes|no>, not '" + beforeM2 + "'");
        lineZero();
        boolIinc();
        longHalf();
        stackShapes();
        refusals();
        determinism();
        noDebug();
        deepShapes();
        deepEdges();
        frameTop(beforeM2.equals("yes"));
    }

    // ------------------------------------------------------------------ round 2: L13 on assembled shapes

    static String negs(String op, int count, String base) {
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < count; i++) sb.append(op).append('(');
        sb.append(base);
        for (int i = 0; i < count; i++) sb.append(')');
        return sb.toString();
    }

    static void unaries(MethodVisitor mv, int op, int count) {
        for (int i = 0; i < count; i++) mv.visitInsn(op);
    }

    /**
     * Lifts one assembled method and judges it: the lifter returns, the tool's validator accepts the bytes, no
     * statement is deeper than 64 (the driver's count), the locals and the body are exactly {@code wantLocals} and
     * {@code want} (the reviewer's reading of L2, L3, L4, L7, L11 and L13, written out), and the JVM agrees on the
     * edge product. A null {@code want} skips the text comparison (the caller checks the shape itself).
     */
    static Ir.Lifted deepAsm(String name, String desc, Body body, List<String> wantLocals, String want, int cap) throws Exception {
        Map<String, byte[]> c = assemble("a.K", desc, body);
        String id = "a.K#m" + desc;
        Ir.Document doc;
        try {
            doc = Lifter.lift(ClassPath.ofClasses(c), List.of(id), Ir.Compiler.assembler);
        } catch (Throwable t) {
            fail(name + ": the lifter threw " + t.getClass().getName() + ": " + String.valueOf(t.getMessage()).lines().findFirst().orElse(""));
            return null;
        }
        List<IrError> errs = IrValidator.validate(IrWriter.write(doc));
        if (!errs.isEmpty()) { fail(name + ": the document is not valid: " + errs.get(0)); return null; }
        Ir.Lifted m = lifted(doc, id);
        if (m == null) return null;
        int deepest = 0;
        for (Ir.Stmt st : m.body()) deepest = Math.max(deepest, depth(exprOf(st)));
        if (deepest > 64) { fail(name + ": a statement is " + deepest + " deep; 3.4 allows 64"); return null; }
        if (!names(m.locals()).equals(wantLocals)) { fail(name + ": locals " + names(m.locals()) + ", expected " + wantLocals); return null; }
        if (want != null) {
            String got = show(m.body());
            if (!got.equals(want)) { fail(name + ": " + cut(got) + "\n  expected " + cut(want)); return null; }
        }
        ok(name + ": " + m.body().size() + " statements, deepest " + deepest + (want == null ? "" : ": " + brief(want)));
        jvmAgree(c, "a.K", doc, cap);
        return m;
    }

    /** The number of {@code op} nodes over {@code load base}, or -1 for any other shape. Iterative. */
    static int unaryChain(Ir.Expr e, Ir.UnOp op, String base) {
        int n = 0;
        while (e instanceof Ir.Unop u && u.op() == op) { n++; e = u.arg(); }
        return isLoad(e, base) ? n : -1;
    }

    /**
     * L13 where the builder's tests do not go, or in the reviewer's own words: chains to the class-file limit, a deep
     * entry under dup, dup_x1 and swap, two deep entries below an iinc (L3 stores both, whole), L3's store resetting
     * the depth inside a chain, the Z boundary at the exact depth, a long stored whole with a pending load of its
     * slot, l2i over a deep long (the temporary is a J), the biggest balanced tree a class file holds under one
     * return (size is not bounded, only depth), and the node bound of L3 alone on a doubling chain of dup; iadd.
     */
    static void deepShapes() throws Exception {
        String e63 = negs("ineg", 63, "p0");
        String e63b = negs("ineg", 63, "p1");
        // 1. ineg to the class-file limit: iload_0, 65,533 ineg, ireturn = 65,535 bytes; floor((n - 1) / 63) = 1,040 temporaries
        for (boolean longs : new boolean[] {false, true}) {
            int n = 65_533;
            String name = longs ? "LnegChainLimit" : "NegChainLimit";
            Ir.Lifted m = deepAsm(name, longs ? "(J)J" : "(I)I", mv -> {
                mv.visitVarInsn(longs ? Opcodes.LLOAD : Opcodes.ILOAD, 0); unaries(mv, longs ? Opcodes.LNEG : Opcodes.INEG, n); mv.visitInsn(longs ? Opcodes.LRETURN : Opcodes.IRETURN);
            }, temporaries(1040, longs ? "J" : "I"), null, 12);
            if (m == null) continue;
            Ir.UnOp op = longs ? Ir.UnOp.lneg : Ir.UnOp.ineg;
            boolean good = m.body().size() == 1041;
            String base = "p0";
            for (int j = 0; good && j < 1040; j++) {
                good = m.body().get(j) instanceof Ir.Assign a && a.local().equals("t" + (j + 1)) && unaryChain(a.value(), op, base) == 63;
                base = "t" + (j + 1);
            }
            good = good && m.body().get(1040) instanceof Ir.Return r && unaryChain(r.value(), op, "t1040") == 13;
            if (good) ok(name + ": t1 := " + op + "^63(p0); t2 := " + op + "^63(t1); ... t1040; return " + op + "^13(t1040)");
            else fail(name + ": not 1040 temporaries of 63 negations each and a return of 13: " + cut(show(m.body())));
        }
        // 2. a deep entry copied by dup and divided by itself: each copy is stored when it is popped, the left first; the check on the right
        deepAsm("DupDeepDivide", "(I)I", mv -> {
            mv.visitVarInsn(Opcodes.ILOAD, 0); unaries(mv, Opcodes.INEG, 63); mv.visitInsn(Opcodes.DUP); mv.visitInsn(Opcodes.IDIV); mv.visitInsn(Opcodes.IRETURN);
        }, List.of("t1:I", "t2:I"), "t1 := " + e63 + "; t2 := " + e63 + "; check.divisor(t2); return (t1 / t2)", 100);
        // 3. a deep entry moved under a load by swap: the right operand is the deep one after the move
        deepAsm("DeepUnderSwap", "(II)I", mv -> {
            mv.visitVarInsn(Opcodes.ILOAD, 0); unaries(mv, Opcodes.INEG, 63); mv.visitVarInsn(Opcodes.ILOAD, 1); mv.visitInsn(Opcodes.SWAP); mv.visitInsn(Opcodes.ISUB); mv.visitInsn(Opcodes.IRETURN);
        }, List.of("t1:I"), "t1 := " + e63 + "; return (p1 - t1)", 1000);
        // 4. dup_x1 puts a copy of the deep entry under a load: the top copy is stored at the iadd, the lower one at the isub
        deepAsm("DeepDupX1", "(II)I", mv -> {
            mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitVarInsn(Opcodes.ILOAD, 1); unaries(mv, Opcodes.INEG, 63); mv.visitInsn(Opcodes.DUP_X1);
            mv.visitInsn(Opcodes.IADD); mv.visitInsn(Opcodes.ISUB); mv.visitInsn(Opcodes.IRETURN);
        }, List.of("t1:I", "t2:I"), "t1 := " + e63b + "; t2 := " + e63b + "; return (t2 - (p0 + t1))", 1000);
        // 5. two deep entries pending below an iinc of the slot they read: L3 stores both, whole (depth 64 is a valid statement), bottom first; L13 then has loads
        deepAsm("TwoDeepBelowIinc", "(I)I", mv -> {
            mv.visitVarInsn(Opcodes.ILOAD, 0); unaries(mv, Opcodes.INEG, 63); mv.visitVarInsn(Opcodes.ILOAD, 0); unaries(mv, Opcodes.INEG, 63);
            mv.visitIincInsn(0, 1); mv.visitInsn(Opcodes.IADD); mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitInsn(Opcodes.IADD); mv.visitInsn(Opcodes.IRETURN);
        }, List.of("t1:I", "t2:I"), "t1 := " + e63 + "; t2 := " + e63 + "; p0 := (p0 + 1); return ((t1 + t2) + p0)", 100);
        // 6. L3's store resets the depth: 62 ineg (depth 63), iinc stores it, 64 more ineg over the load: the 63rd reaches 64, the 64th stores
        deepAsm("L3ResetsDepth", "(I)I", mv -> {
            mv.visitVarInsn(Opcodes.ILOAD, 0); unaries(mv, Opcodes.INEG, 62); mv.visitIincInsn(0, 1); unaries(mv, Opcodes.INEG, 64); mv.visitInsn(Opcodes.IRETURN);
        }, List.of("t1:I", "t2:I"), "t1 := " + negs("ineg", 62, "p0") + "; p0 := (p0 + 1); t2 := " + negs("ineg", 63, "t1") + "; return ineg(t2)", 100);
        // 7. the Z boundary at the exact depth: (I)Z over depth 64 stores and toBool takes the load; over depth 63 toBool is the 64th level, no store
        deepAsm("ZReturnDeep64", "(I)Z", mv -> {
            mv.visitVarInsn(Opcodes.ILOAD, 0); unaries(mv, Opcodes.INEG, 63); mv.visitInsn(Opcodes.IRETURN);
        }, List.of("t1:I"), "t1 := " + e63 + "; return toBool(t1)", 100);
        deepAsm("ZReturnDeep63", "(I)Z", mv -> {
            mv.visitVarInsn(Opcodes.ILOAD, 0); unaries(mv, Opcodes.INEG, 62); mv.visitInsn(Opcodes.IRETURN);
        }, List.of(), "return toBool(" + negs("ineg", 62, "p0") + ")", 100);
        // 8. a Z parameter: the chain is built over the copy, and the copy is first in locals (L7, L11)
        deepAsm("ZParamDeepReturn", "(Z)Z", mv -> {
            mv.visitVarInsn(Opcodes.ILOAD, 0); unaries(mv, Opcodes.INEG, 63); mv.visitInsn(Opcodes.IRETURN);
        }, List.of("p0_1:I", "t1:I"), "p0_1 := ofBool(p0); t1 := " + negs("ineg", 63, "p0_1") + "; return toBool(t1)", 2);
        // 9. a long of depth 64 stored whole into the slot a pending load reads: L3 stores the load, the deep value is assigned as it is
        deepAsm("LongStoreDeepWhole", "(J)J", mv -> {
            mv.visitVarInsn(Opcodes.LLOAD, 0); mv.visitVarInsn(Opcodes.LLOAD, 0); unaries(mv, Opcodes.LNEG, 63); mv.visitVarInsn(Opcodes.LSTORE, 0);
            mv.visitVarInsn(Opcodes.LLOAD, 0); mv.visitInsn(Opcodes.LADD); mv.visitInsn(Opcodes.LRETURN);
        }, List.of("t1:J"), "t1 := p0; p0 := " + negs("lneg", 63, "p0") + "; return (t1 + p0)", 100);
        // 10. l2i over a deep long: the temporary has the entry's type, J (L11), and the conversion is built over its load
        deepAsm("L2iDeep", "(J)I", mv -> {
            mv.visitVarInsn(Opcodes.LLOAD, 0); unaries(mv, Opcodes.LNEG, 63); mv.visitInsn(Opcodes.L2I); mv.visitInsn(Opcodes.IRETURN);
        }, List.of("t1:J"), "t1 := " + negs("lneg", 63, "p0") + "; return l2i(t1)", 100);
        // 11. l2i and i2l alternating over a division of a long (depth 3): the 62nd conversion (an i2l) pops an int of depth 64 and
        // stores it (the temporary is an I); the check of the division inside stays before that store
        String conv61 = "(i2l(p0) / p1)";
        for (int i = 0; i < 61; i++) conv61 = (i % 2 == 0 ? "l2i(" : "i2l(") + conv61 + ")";
        deepAsm("DivInsideConvChain", "(IJ)I", mv -> {
            mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitInsn(Opcodes.I2L); mv.visitVarInsn(Opcodes.LLOAD, 1); mv.visitInsn(Opcodes.LDIV);
            for (int i = 0; i < 31; i++) { mv.visitInsn(Opcodes.L2I); mv.visitInsn(Opcodes.I2L); }
            mv.visitInsn(Opcodes.L2I); mv.visitInsn(Opcodes.IRETURN);
        }, List.of("t1:I"), "check.divisor(p1); t1 := " + conv61 + "; return l2i(i2l(t1))", 2000);
        // 12. size is not bounded, only depth: a balanced tree of 2^14 loads under one return (32,768 bytes of code, depth 15, 32,767 nodes)
        deepAsm("Balanced16384", "(I)I", mv -> { balanced(mv, 14); mv.visitInsn(Opcodes.IRETURN); }, List.of(), null, 30);
        // 13. L3's node bound alone: iload, then 20 times dup; iadd: nodes double at each step, a store before the dup at 511 nodes (steps 9 and 17)
        Ir.Lifted d = deepAsm("DupDoubling", "(I)I", mv -> {
            mv.visitVarInsn(Opcodes.ILOAD, 0); for (int i = 0; i < 20; i++) { mv.visitInsn(Opcodes.DUP); mv.visitInsn(Opcodes.IADD); } mv.visitInsn(Opcodes.IRETURN);
        }, List.of("t1:I", "t2:I"), null, 30);
        if (d != null) {
            List<Ir.Stmt> b = d.body();
            boolean good = b.size() == 3 && b.get(0) instanceof Ir.Assign a0 && nodes(a0.value()) == 511 && depth(a0.value()) == 9 && reads(a0.value(), "p0")
                    && b.get(1) instanceof Ir.Assign a1 && nodes(a1.value()) == 511 && depth(a1.value()) == 9 && reads(a1.value(), "t1") && !reads(a1.value(), "p0")
                    && b.get(2) instanceof Ir.Return r && nodes(r.value()) == 31 && depth(r.value()) == 5 && reads(r.value(), "t2");
            if (good) ok("DupDoubling: t1 := <511 nodes over p0>; t2 := <511 nodes over t1>; return <31 nodes over t2>");
            else fail("DupDoubling: expected stores at 511 nodes (steps 9 and 17) and a return of 31 nodes: " + cut(show(b)));
        }
    }

    /** Shapes that do not store: the boundary from below, a deep entry dropped, and two more that do: a constant base, dup2 of a long. */
    static void deepEdges() throws Exception {
        String e62b = negs("ineg", 62, "p1");
        // 14. a divisor of depth 63: no store; the check tests the tree (depth 63) and the node is depth 64 (the statement's limit)
        deepAsm("Depth63Divisor", "(II)I", mv -> {
            mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitVarInsn(Opcodes.ILOAD, 1); unaries(mv, Opcodes.INEG, 62); mv.visitInsn(Opcodes.IDIV); mv.visitInsn(Opcodes.IRETURN);
        }, List.of(), "check.divisor(" + e62b + "); return (p0 / " + e62b + ")", 1000);
        // 15. a depth-64 entry dropped by pop: nothing is built over it, so nothing is stored (L2: dropping drops the value)
        deepAsm("DeepPopped", "(I)Z", mv -> {
            mv.visitVarInsn(Opcodes.ILOAD, 0); unaries(mv, Opcodes.INEG, 63); mv.visitInsn(Opcodes.POP); mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitInsn(Opcodes.IRETURN);
        }, List.of(), "return toBool(p0)", 100);
        // 16. a constant base under ldc2_w: depth 1 like a load, the 64th lneg stores
        deepAsm("ConstLnegLdc", "()J", mv -> {
            mv.visitLdcInsn(5L); unaries(mv, Opcodes.LNEG, 64); mv.visitInsn(Opcodes.LRETURN);
        }, List.of("t1:J"), "t1 := " + negs("lneg", 63, "5L") + "; return lneg(t1)", 10);
        // 17. dup2 of a depth-64 long, then ladd: each copy is stored when popped, the left first (as dup for an int)
        deepAsm("Dup2DeepLadd", "(J)J", mv -> {
            mv.visitVarInsn(Opcodes.LLOAD, 0); unaries(mv, Opcodes.LNEG, 63); mv.visitInsn(Opcodes.DUP2); mv.visitInsn(Opcodes.LADD); mv.visitInsn(Opcodes.LRETURN);
        }, List.of("t1:J", "t2:J"), "t1 := " + negs("lneg", 63, "p0") + "; t2 := " + negs("lneg", 63, "p0") + "; return (t1 + t2)", 100);
    }

    static List<String> temporaries(int count, String type) {
        List<String> l = new ArrayList<>();
        for (int i = 1; i <= count; i++) l.add("t" + i + ":" + type);
        return l;
    }

    /** A balanced sum of 2^k loads of slot 0, in post-order (the stack holds at most k + 1 entries). */
    static void balanced(MethodVisitor mv, int k) {
        if (k == 0) { mv.visitVarInsn(Opcodes.ILOAD, 0); return; }
        balanced(mv, k - 1); balanced(mv, k - 1); mv.visitInsn(Opcodes.IADD);
    }

    /** L10: a LineNumberTable entry with line 0 gives no line, for its instruction and the ones after it, until the next entry. */
    static void lineZero() throws Exception {
        for (boolean later : new boolean[] {false, true}) {
            Map<String, byte[]> c = assemble("a.L", "(I)I", mv -> {
                Label l0 = new Label(), l1 = new Label(), l2 = new Label();
                mv.visitLabel(l0); mv.visitLineNumber(5, l0);
                mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitInsn(Opcodes.ICONST_1); mv.visitInsn(Opcodes.IADD); // 0, 1, 2
                mv.visitLabel(l1); mv.visitLineNumber(0, l1);
                mv.visitVarInsn(Opcodes.ISTORE, 1); // 3
                mv.visitLabel(l2); if (later) mv.visitLineNumber(7, l2);
                mv.visitVarInsn(Opcodes.ILOAD, 1); mv.visitInsn(Opcodes.IRETURN); // 4, 5
            });
            Ir.Lifted m = lift(c, "a.L#m(I)I");
            if (m == null) continue;
            List<Optional<Integer>> lines = m.body().stream().map(Ir.Stmt::line).toList();
            List<Optional<Integer>> want = later ? List.of(Optional.empty(), Optional.of(7)) : List.of(Optional.empty(), Optional.empty());
            if (lines.equals(want)) ok("LineZero" + (later ? "Then7" : "") + ": lines " + lines);
            else fail("LineZero" + (later ? "Then7" : "") + ": lines " + lines + ", expected " + want);
        }
    }

    /** L7: iinc on a Z parameter's slot targets the copy; (Z)Z returns the low bit, as the JVM does. */
    static void boolIinc() throws Exception {
        Map<String, byte[]> c = assemble("a.Z", "(Z)Z", mv -> {
            mv.visitIincInsn(0, 1); mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitInsn(Opcodes.IRETURN);
        });
        Ir.Lifted m = lift(c, "a.Z#m(Z)Z");
        if (m == null) return;
        String got = show(m.body());
        String want = "p0_1 := ofBool(p0); p0_1 := (p0_1 + 1); return toBool(p0_1)";
        if (got.equals(want)) ok("BoolIinc: " + got); else fail("BoolIinc: " + got + ", expected " + want);
        jvmAgree(c, "a.Z", Lifter.lift(ClassPath.ofClasses(c), List.of("a.Z#m(Z)Z"), Ir.Compiler.assembler), 10);
    }

    /** L1: an int stored into the second slot of a long parameter is a new local; the pending load of the long is not touched. */
    static void longHalf() throws Exception {
        Map<String, byte[]> c = assemble("a.H", "(JI)J", mv -> {
            mv.visitVarInsn(Opcodes.LLOAD, 0); mv.visitVarInsn(Opcodes.ILOAD, 2); mv.visitVarInsn(Opcodes.ISTORE, 1);
            mv.visitVarInsn(Opcodes.ILOAD, 1); mv.visitInsn(Opcodes.I2L); mv.visitInsn(Opcodes.LADD); mv.visitInsn(Opcodes.LRETURN);
        });
        Ir.Lifted m = lift(c, "a.H#m(JI)J");
        if (m == null) return;
        String got = show(m.body());
        String want = "l1 := p1; return (p0 + i2l(l1))";
        if (got.equals(want)) ok("LongHalf: " + got); else fail("LongHalf: " + got + ", expected " + want);
        jvmAgree(c, "a.H", Lifter.lift(ClassPath.ofClasses(c), List.of("a.H#m(JI)J"), Ir.Compiler.assembler), 2000);
    }

    /** Stack instructions over entries that read stored slots: the JVM is the judge; the checks are counted. */
    static void stackShapes() throws Exception {
        record Shape(String name, String desc, int checks, Body body) {}
        List<Shape> shapes = List.of(
            new Shape("SwapIinc", "(II)I", 0, mv -> { // x, y swapped, then both incremented while pending
                mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitVarInsn(Opcodes.ILOAD, 1); mv.visitInsn(Opcodes.SWAP);
                mv.visitIincInsn(0, 1); mv.visitIincInsn(1, 2); mv.visitInsn(Opcodes.ISUB);
                mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitInsn(Opcodes.IADD); mv.visitVarInsn(Opcodes.ILOAD, 1); mv.visitInsn(Opcodes.IMUL); mv.visitInsn(Opcodes.IRETURN); }),
            new Shape("DupX2Long", "(JI)J", 0, mv -> { // dup_x2 form 2, then the long slot is stored while a copy is pending
                mv.visitVarInsn(Opcodes.LLOAD, 0); mv.visitVarInsn(Opcodes.ILOAD, 2); mv.visitInsn(Opcodes.DUP_X2);
                mv.visitInsn(Opcodes.I2L); mv.visitInsn(Opcodes.LADD); mv.visitVarInsn(Opcodes.LSTORE, 0);
                mv.visitInsn(Opcodes.I2L); mv.visitVarInsn(Opcodes.LLOAD, 0); mv.visitInsn(Opcodes.LADD); mv.visitInsn(Opcodes.LRETURN); }),
            new Shape("Dup2X2Longs", "(JJ)J", 0, mv -> { // dup2_x2 form 4, stores into both read slots
                mv.visitVarInsn(Opcodes.LLOAD, 0); mv.visitVarInsn(Opcodes.LLOAD, 2); mv.visitInsn(Opcodes.DUP2_X2);
                mv.visitVarInsn(Opcodes.LSTORE, 0); mv.visitInsn(Opcodes.LSUB); mv.visitVarInsn(Opcodes.LSTORE, 2);
                mv.visitVarInsn(Opcodes.LLOAD, 0); mv.visitVarInsn(Opcodes.LLOAD, 2); mv.visitInsn(Opcodes.LADD); mv.visitInsn(Opcodes.LRETURN); }),
            new Shape("Dup2X1Mixed", "(IJ)J", 1, mv -> { // dup2_x1 form 2 over a division whose divisor is then stored
                mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitVarInsn(Opcodes.LLOAD, 1); mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitInsn(Opcodes.I2L); mv.visitInsn(Opcodes.LDIV);
                mv.visitInsn(Opcodes.DUP2_X1); mv.visitVarInsn(Opcodes.LSTORE, 1); mv.visitInsn(Opcodes.I2L); mv.visitInsn(Opcodes.LADD);
                mv.visitVarInsn(Opcodes.LLOAD, 1); mv.visitInsn(Opcodes.LADD); mv.visitInsn(Opcodes.LRETURN); }),
            new Shape("PopDivision", "(II)I", 1, mv -> { // the dropped value of a division; its check stays
                mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitVarInsn(Opcodes.ILOAD, 1); mv.visitInsn(Opcodes.IDIV); mv.visitInsn(Opcodes.POP);
                mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitInsn(Opcodes.IRETURN); }),
            new Shape("Pop2Division", "(JJ)J", 1, mv -> {
                mv.visitVarInsn(Opcodes.LLOAD, 0); mv.visitVarInsn(Opcodes.LLOAD, 2); mv.visitInsn(Opcodes.LREM); mv.visitInsn(Opcodes.POP2);
                mv.visitVarInsn(Opcodes.LLOAD, 0); mv.visitInsn(Opcodes.LRETURN); }),
            new Shape("DupStoreDivisor", "(II)I", 1, mv -> { // a / b with b stored to a while the quotient is pending, twice
                mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitVarInsn(Opcodes.ILOAD, 1); mv.visitInsn(Opcodes.IDIV); mv.visitInsn(Opcodes.DUP);
                mv.visitVarInsn(Opcodes.ISTORE, 1); mv.visitVarInsn(Opcodes.ILOAD, 1); mv.visitVarInsn(Opcodes.ISTORE, 0);
                mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitInsn(Opcodes.IADD); mv.visitInsn(Opcodes.IRETURN); }));
        for (Shape s : shapes) {
            Map<String, byte[]> c = assemble("a.S", s.desc, s.body);
            String id = "a.S#m" + s.desc;
            Ir.Lifted m = lift(c, id);
            if (m == null) continue;
            long checks = m.body().stream().filter(st -> st instanceof Ir.CheckDivisor).count();
            if (checks != s.checks) { fail(s.name + ": " + checks + " checks, expected " + s.checks + ": " + show(m.body())); continue; }
            ok(s.name + ": " + show(m.body()));
            jvmAgree(c, "a.S", Lifter.lift(ClassPath.ofClasses(c), List.of(id), Ir.Compiler.assembler), 3000);
        }
    }

    /** Section 7 on assembled instructions: offsets after `wide iinc`, `ldc` of a String and of a float, the last row. */
    static void refusals() throws Exception {
        Map<String, byte[]> c = assemble("a.R", "(I)I", mv -> {
            mv.visitIincInsn(300, 1);              // 0: wide iinc, 6 bytes, translatable
            mv.visitLdcInsn("s"); mv.visitInsn(Opcodes.POP);        // 6: ldc (2 bytes), 8: pop
            mv.visitLdcInsn(1.5f); mv.visitInsn(Opcodes.POP);       // 9: ldc (2 bytes), 11: pop
            mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitInsn(Opcodes.IRETURN); // 12, 13
        });
        expectReasons(c, "a.R#m(I)I", "UNSUPPORTED_INSN:ldc@6", "FLOAT:ldc@9");

        c = assemble("a.R", Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC | Opcodes.ACC_SYNCHRONIZED, "m", "(I)I", true, 0, 0, mv -> {
            mv.visitInsn(Opcodes.ACONST_NULL); mv.visitInsn(Opcodes.MONITORENTER); // 0, 1
            mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitInsn(Opcodes.IRETURN);
        });
        expectReasons(c, "a.R#m(I)I", "MONITOR", "UNSUPPORTED_INSN:aconst_null@0", "MONITOR@1");

        c = assemble("a.R", "(I)I", mv -> {
            mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitInsn(Opcodes.IRETURN); mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitInsn(Opcodes.IRETURN);
        });
        expectReasons(c, "a.R#m(I)I", "UNSUPPORTED_INSN:iload@2");

        c = assemble("a.R", "(I)I", mv -> { // the last row does not apply when another row fired
            mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitInsn(Opcodes.IRETURN); mv.visitInsn(Opcodes.ACONST_NULL); mv.visitInsn(Opcodes.ARETURN);
        });
        expectReasons(c, "a.R#m(I)I", "UNSUPPORTED_INSN:aconst_null@2", "UNSUPPORTED_INSN:areturn@3");
    }

    /** Equal input gives equal bytes whatever the order and repetition of the entries. */
    static void determinism() throws Exception {
        Map<String, byte[]> c = new HashMap<>();
        c.putAll(assemble("a.D", "(I)I", mv -> { mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitInsn(Opcodes.IRETURN); }));
        c.putAll(assemble("a.E", "(J)J", mv -> { mv.visitVarInsn(Opcodes.LLOAD, 0); mv.visitInsn(Opcodes.LRETURN); }));
        byte[] b1 = IrWriter.write(Lifter.lift(ClassPath.ofClasses(c), List.of("a.D#m(I)I", "a.E#m(J)J"), Ir.Compiler.assembler));
        byte[] b2 = IrWriter.write(Lifter.lift(ClassPath.ofClasses(c), List.of("a.E#m(J)J", "a.D#m(I)I", "a.E#m(J)J"), Ir.Compiler.assembler));
        if (Arrays.equals(b1, b2)) ok("Determinism: entries in another order, one repeated: the same bytes"); else fail("Determinism: the bytes differ");
    }

    /** 2.5 without a LocalVariableTable: p<i>, the copy p<i>_1, l<slot>; no lines. */
    static void noDebug() throws Exception {
        Path dir = Files.createTempDirectory("review-nodebug");
        Path src = dir.resolve("A.java");
        Files.writeString(src, "package q; public class A { public static int f(int x, boolean p) { int y = x + 1; return y / x; } }");
        JavaCompiler jc = ToolProvider.getSystemJavaCompiler();
        if (jc.run(null, null, null, "-g:none", "--release", "21", "-d", dir.toString(), src.toString()) != 0) { fail("NoDebug: javac failed"); return; }
        Map<String, byte[]> c = Map.of("q.A", Files.readAllBytes(dir.resolve("q/A.class")));
        Ir.Lifted m = lift(c, "q.A#f(IZ)I");
        if (m == null) return;
        String got = m.params().stream().map(Ir.Param::name).toList() + " " + m.locals().stream().map(Ir.Local::name).toList() + " " + show(m.body())
                + " lines=" + m.body().stream().map(Ir.Stmt::line).filter(Optional::isPresent).count();
        String want = "[p0, p1] [p1_1, l2] p1_1 := ofBool(p1); l2 := (p0 + 1); check.divisor(p0); return (l2 / p0) lines=0";
        if (got.equals(want)) ok("NoDebug: " + got); else fail("NoDebug: " + got + ", expected " + want);
    }

    /**
     * A StackMapTable frame in straight-line code that says local 1 is TOP where the analysis says int, followed by a
     * load of it. JVMS 4.10.1.6 makes the frame the state for the code after it, so HotSpot rejects the class
     * (VerifyError); the class never runs and the lifter must not give it a body (docs/ir-spec.md L1, L12: a
     * disagreement with the StackMapTable is a failure). M1 has no frames in the methods it lifts, so this runs from M2.
     */
    static void frameTop(boolean beforeM2) throws Exception {
        Map<String, byte[]> c = assemble("a.F", Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "m", "(I)I", false, 2, 2, mv -> {
            mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitVarInsn(Opcodes.ISTORE, 1);
            mv.visitFrame(Opcodes.F_NEW, 2, new Object[] {Opcodes.INTEGER, Opcodes.TOP}, 0, new Object[0]);
            mv.visitVarInsn(Opcodes.ILOAD, 1); mv.visitInsn(Opcodes.IRETURN);
        });
        String jvm = invoke(c, "a.F", "m", 7);
        boolean rejected = jvm.startsWith("error java.lang.VerifyError");
        String lifter;
        try {
            Ir.Method m = Lifter.lift(ClassPath.ofClasses(c), List.of("a.F#m(I)I"), Ir.Compiler.assembler).methods().get(0);
            lifter = m instanceof Ir.Lifted l ? "lifted: " + show(l.body()) : "refused";
        } catch (LiftFailure e) {
            lifter = "failure";
        }
        String line = "FrameTop: the JVM says " + (rejected ? "VerifyError" : jvm) + "; the lifter says " + lifter;
        if (!rejected) { fail(line + " (the JVM was expected to reject the class)"); return; }
        if (beforeM2) { System.out.println("deferred " + line + " (M2)"); deferred++; return; }
        if (lifter.startsWith("lifted")) fail(line); else ok(line);
    }

    // ------------------------------------------------------------------ helpers: lifting

    static Ir.Lifted lift(Map<String, byte[]> classes, String id) throws Exception {
        try {
            Ir.Document doc = Lifter.lift(ClassPath.ofClasses(classes), List.of(id), Ir.Compiler.assembler);
            return lifted(doc, id);
        } catch (LiftFailure | EntryException e) {
            fail(id + ": " + e.getMessage());
            return null;
        }
    }

    static Ir.Lifted lifted(Ir.Document doc, String id) {
        for (Ir.Method m : doc.methods()) {
            if (m.id().equals(id)) {
                if (m instanceof Ir.Lifted l) return l;
                fail(id + ": refused: " + ((Ir.Refused) m).reasons());
                return null;
            }
        }
        fail(id + ": not in the document");
        return null;
    }

    static void expectReasons(Map<String, byte[]> classes, String id, String... want) throws Exception {
        Ir.Method m = Lifter.lift(ClassPath.ofClasses(classes), List.of(id), Ir.Compiler.assembler).methods().get(0);
        if (!(m instanceof Ir.Refused r)) { fail(id + ": lifted, expected the reasons " + List.of(want)); return; }
        List<String> got = new ArrayList<>();
        for (Ir.Reason x : r.reasons()) got.add(x.code() + x.detail().map(d -> ":" + d).orElse("") + x.at().map(a -> "@" + a).orElse(""));
        if (got.equals(List.of(want))) ok("Refusal " + got); else fail("Refusal " + got + ", expected " + List.of(want));
    }

    static Ir.Expr load(String name) { return new Ir.Load(new Ir.LocalPlace(name)); }

    /** L3's count: a const or a load is 1, every other node 1 plus its operands. */
    static int nodes(Ir.Expr e) {
        return switch (e) {
            case Ir.Const c -> 1;
            case Ir.Load l -> 1;
            case Ir.Unop u -> 1 + nodes(u.arg());
            case Ir.Conv c -> 1 + nodes(c.arg());
            case Ir.Binop b -> 1 + nodes(b.left()) + nodes(b.right());
            default -> throw new IllegalStateException("a construct of M3 reaches a test written for M1 and M2: " + (e));
        };
    }

    /** 3.4's depth: a const or a load is 1, a unop or a conv 1 plus its arg, a binop 1 plus the larger operand. */
    static int depth(Ir.Expr e) {
        return switch (e) {
            case Ir.Const c -> 1;
            case Ir.Load l -> 1;
            case Ir.Unop u -> 1 + depth(u.arg());
            case Ir.Conv c -> 1 + depth(c.arg());
            case Ir.Binop b -> 1 + Math.max(depth(b.left()), depth(b.right()));
            default -> throw new IllegalStateException("a construct of M3 reaches a test written for M1 and M2: " + (e));
        };
    }

    /** The expression whose depth is the statement's (3.4). */
    static Ir.Expr exprOf(Ir.Stmt s) {
        return switch (s) {
            case Ir.Assign a -> a.value();
            case Ir.CheckDivisor c -> c.divisor();
            case Ir.Return r -> r.value();
            case Ir.Throw t -> throw new IllegalStateException("a construct of M4 reaches a test written for M1 and M2: " + t);
        };
    }

    /** Whether the expression loads the local (L3). */
    static boolean reads(Ir.Expr e, String name) {
        return switch (e) {
            case Ir.Const c -> false;
            case Ir.Load l -> l.place() instanceof Ir.LocalPlace p && p.name().equals(name);
            case Ir.Unop u -> reads(u.arg(), name);
            case Ir.Conv c -> reads(c.arg(), name);
            case Ir.Binop b -> reads(b.left(), name) || reads(b.right(), name);
            default -> throw new IllegalStateException("a construct of M3 reaches a test written for M1 and M2: " + (e));
        };
    }

    static boolean isLoad(Ir.Expr e, String name) { return e instanceof Ir.Load l && l.place() instanceof Ir.LocalPlace p && p.name().equals(name); }

    /**
     * The number of loads in a left-nested iadd chain whose leftmost leaf is `load base` and whose other leaves are
     * `load added` (`((base + added) + added) + ...`), or -1 for any other shape. Iterative, so a chain of any depth.
     */
    static int chain(Ir.Expr e, String base, String added) {
        int n = 0;
        while (true) {
            if (isLoad(e, base)) return n + 1;
            if (e instanceof Ir.Binop b && b.op() == Ir.BinOp.iadd && isLoad(b.right(), added)) { n++; e = b.left(); continue; }
            return -1;
        }
    }

    /**
     * The number of loads of `x` in the left-nested sum the expression denotes once every temporary (a load of a key of
     * `temps`) is replaced by its value, or -1 for any other shape.
     */
    static int inlinedChainLoads(Ir.Expr e, String x, Map<String, Ir.Expr> temps) {
        int n = 0;
        while (true) {
            if (isLoad(e, x)) return n + 1;
            if (e instanceof Ir.Load l && l.place() instanceof Ir.LocalPlace p && temps.containsKey(p.name())) { e = temps.get(p.name()); continue; }
            if (e instanceof Ir.Binop b && b.op() == Ir.BinOp.iadd && isLoad(b.right(), x)) { n++; e = b.left(); continue; }
            return -1;
        }
    }

    static String show(List<Ir.Stmt> body) {
        StringBuilder sb = new StringBuilder();
        for (Ir.Stmt s : body) {
            if (sb.length() > 0) sb.append("; ");
            switch (s) {
                case Ir.Assign a -> sb.append(a.local()).append(" := ").append(show(a.value()));
                case Ir.CheckDivisor c -> sb.append("check.divisor(").append(show(c.divisor())).append(")");
                case Ir.Return r -> sb.append("return ").append(show(r.value()));
                case Ir.Throw t -> throw new IllegalStateException("a construct of M4 reaches a test written for M1 and M2: " + t);
            }
        }
        return sb.toString();
    }

    static String show(Ir.Expr e) {
        return switch (e) {
            case Ir.Const c -> c.value() + (c.type() == Ir.Type.J ? "L" : "");
            case Ir.Load l -> ((Ir.LocalPlace) l.place()).name();
            case Ir.Unop u -> u.op() + "(" + show(u.arg()) + ")";
            case Ir.Conv c -> c.op() + "(" + show(c.arg()) + ")";
            case Ir.Binop b -> "(" + show(b.left()) + " " + symbol(b.op()) + " " + show(b.right()) + ")";
            default -> throw new IllegalStateException("a construct of M3 reaches a test written for M1 and M2: " + (e));
        };
    }

    static String symbol(Ir.BinOp op) {
        return switch (op) {
            case iadd, ladd -> "+";
            case isub, lsub -> "-";
            case imul, lmul -> "*";
            case idiv, ldiv -> "/";
            case irem, lrem -> "%";
            case iand, land -> "&";
            case ior, lor -> "|";
            case ixor, lxor -> "^";
            case ishl, lshl -> "<<";
            case ishr, lshr -> ">>";
            case iushr, lushr -> ">>>";
            case lcmp -> "<=>";
        };
    }

    // ------------------------------------------------------------------ helpers: the interpreter of section 4 against the JVM

    static final int[] INTS = {0, 1, -1, 2, -2, 3, 7, 31, 32, 33, 63, 64, 100, 127, 128, 255, 256, 32767, 32768, 65535, 65536,
        Integer.MAX_VALUE, Integer.MIN_VALUE, Integer.MAX_VALUE - 1, Integer.MIN_VALUE + 1, 1 << 30, -(1 << 30), 0x55555555};
    static final long[] LONGS = {0L, 1L, -1L, 2L, -2L, 3L, 63L, 64L, 65L, 127L, 128L, 255L, 256L, 1L << 31, -(1L << 31), 1L << 32,
        (1L << 32) + 1, Long.MAX_VALUE, Long.MIN_VALUE, Long.MAX_VALUE - 1, Long.MIN_VALUE + 1, 0x5555555555555555L, 1L << 62, -(1L << 62)};

    /** Every lifted method of the document, on the edge product (capped), on the JVM and in the interpreter. */
    static void jvmAgree(Map<String, byte[]> classes, String cls, Ir.Document doc, int cap) throws Exception {
        for (Ir.Method m : doc.methods()) {
            if (!(m instanceof Ir.Lifted l)) continue;
            List<Object[]> columns = new ArrayList<>();
            for (Ir.Param p : l.params()) {
                columns.add(switch (p.type().descriptor()) {
                    case "I" -> Arrays.stream(INTS).boxed().toArray();
                    case "J" -> Arrays.stream(LONGS).boxed().toArray();
                    case "Z" -> new Object[] {Boolean.FALSE, Boolean.TRUE};
                    default -> throw new IllegalStateException("a type of M3 (" + p.type().descriptor() + ") reaches a test written for M1 and M2");
                });
            }
            long total = 1;
            for (Object[] col : columns) total *= col.length;
            int runs = 0;
            int mismatches = 0;
            int[] idx = new int[columns.size()];
            outer:
            for (long t = 0; t < total && runs < cap; t++, runs++) {
                Object[] args = new Object[columns.size()];
                long r = t;
                for (int i = 0; i < args.length; i++) { args[i] = columns.get(i)[(int) (r % columns.get(i).length)]; r /= columns.get(i).length; }
                String jvm = invoke(classes, cls, m.id().substring(m.id().indexOf('#') + 1, m.id().indexOf('(')), args);
                String ir = interpret(l, args);
                if (!jvm.equals(ir)) {
                    fail(m.id() + Arrays.toString(args) + ": JVM " + jvm + ", IR " + ir);
                    if (++mismatches >= 3) break outer;
                }
            }
            if (mismatches == 0) ok(m.id() + ": the JVM and the interpreter agree on " + runs + " runs");
        }
    }

    static String interpret(Ir.Lifted m, Object[] args) {
        Map<String, Object> st = new HashMap<>();
        for (int i = 0; i < args.length; i++) st.put(m.params().get(i).name(), args[i]);
        for (Ir.Stmt s : m.body()) {
            switch (s) {
                case Ir.Assign a -> st.put(a.local(), eval(a.value(), st));
                case Ir.CheckDivisor c -> {
                    Object d = eval(c.divisor(), st);
                    if (d instanceof Integer i ? i == 0 : (Long) d == 0L) return "throws java.lang.ArithmeticException";
                }
                case Ir.Return r -> { return "ok " + eval(r.value(), st); }
                case Ir.Throw t -> throw new IllegalStateException("a construct of M4 reaches a test written for M1 and M2: " + t);
            }
        }
        return "no return";
    }

    static Object eval(Ir.Expr e, Map<String, Object> st) {
        return switch (e) {
            case Ir.Const c -> c.type() == Ir.Type.I ? (Object) Integer.parseInt(c.value()) : (Object) Long.parseLong(c.value());
            case Ir.Load l -> {
                Object v = st.get(((Ir.LocalPlace) l.place()).name());
                if (v == null) throw new IllegalStateException("load of an unset local " + ((Ir.LocalPlace) l.place()).name());
                yield v;
            }
            case Ir.Unop u -> switch (u.op()) {
                case ineg -> -(Integer) eval(u.arg(), st);
                case lneg -> -(Long) eval(u.arg(), st);
                default -> throw new IllegalStateException("a construct of M3 reaches a test written for M1 and M2: " + (u.op()));
            };
            case Ir.Conv c -> switch (c.op()) {
                case i2l -> (long) (Integer) eval(c.arg(), st);
                case l2i -> (int) (long) (Long) eval(c.arg(), st);
                case ofBool -> ((Boolean) eval(c.arg(), st)) ? 1 : 0;
                case toBool -> ((Integer) eval(c.arg(), st) & 1) == 1;
                default -> throw new IllegalStateException("a construct of M3 reaches a test written for M1 and M2: " + (c.op()));
            };
            case Ir.Binop b -> {
                Object x = eval(b.left(), st);
                Object y = eval(b.right(), st);
                yield switch (b.op()) {
                    case iadd -> (Integer) x + (Integer) y;
                    case isub -> (Integer) x - (Integer) y;
                    case imul -> (Integer) x * (Integer) y;
                    case idiv -> (Integer) x / (Integer) y;
                    case irem -> (Integer) x % (Integer) y;
                    case iand -> (Integer) x & (Integer) y;
                    case ior -> (Integer) x | (Integer) y;
                    case ixor -> (Integer) x ^ (Integer) y;
                    case ishl -> (Integer) x << (Integer) y;
                    case ishr -> (Integer) x >> (Integer) y;
                    case iushr -> (Integer) x >>> (Integer) y;
                    case ladd -> (Long) x + (Long) y;
                    case lsub -> (Long) x - (Long) y;
                    case lmul -> (Long) x * (Long) y;
                    case ldiv -> (Long) x / (Long) y;
                    case lrem -> (Long) x % (Long) y;
                    case land -> (Long) x & (Long) y;
                    case lor -> (Long) x | (Long) y;
                    case lxor -> (Long) x ^ (Long) y;
                    case lshl -> (Long) x << (Integer) y;
                    case lshr -> (Long) x >> (Integer) y;
                    case lushr -> (Long) x >>> (Integer) y;
                    case lcmp -> Long.compare((Long) x, (Long) y);
                };
            }
            default -> throw new IllegalStateException("a construct of M3 reaches a test written for M1 and M2: " + (e));
        };
    }

    /** "ok <value>", "throws <class>", or "error <throwable>" when the class does not load. */
    static String invoke(Map<String, byte[]> classes, String cls, String name, Object... args) {
        try {
            ClassLoader loader = new ClassLoader(ClassLoader.getPlatformClassLoader()) {
                @Override
                protected Class<?> findClass(String n) throws ClassNotFoundException {
                    byte[] b = classes.get(n);
                    if (b == null) throw new ClassNotFoundException(n);
                    return defineClass(n, b, 0, b.length);
                }
            };
            Class<?> c = loader.loadClass(cls);
            for (Method m : c.getDeclaredMethods()) {
                if (m.getName().equals(name) && m.getParameterCount() == args.length) {
                    m.setAccessible(true);
                    return "ok " + m.invoke(null, args);
                }
            }
            return "error no method " + name;
        } catch (InvocationTargetException e) {
            return "throws " + e.getCause().getClass().getName();
        } catch (Throwable t) {
            return "error " + t.getClass().getName() + (t.getMessage() == null ? "" : ": " + t.getMessage().lines().findFirst().orElse(""));
        }
    }

    // ------------------------------------------------------------------ helpers: javac in process

    static Map<String, byte[]> compile(Path java, String... flags) throws Exception {
        String src = Files.readString(java, StandardCharsets.UTF_8);
        JavaCompiler jc = ToolProvider.getSystemJavaCompiler();
        Map<String, ByteArrayOutputStream> out = new LinkedHashMap<>();
        StandardJavaFileManager std = jc.getStandardFileManager(null, null, null);
        JavaFileManager fm = new ForwardingJavaFileManager<StandardJavaFileManager>(std) {
            @Override
            public JavaFileObject getJavaFileForOutput(Location l, String name, JavaFileObject.Kind k, FileObject s) {
                ByteArrayOutputStream b = new ByteArrayOutputStream();
                out.put(name, b);
                return new SimpleJavaFileObject(URI.create("mem:///" + name.replace('.', '/') + ".class"), k) {
                    @Override
                    public OutputStream openOutputStream() { return b; }
                };
            }
        };
        JavaFileObject f = new SimpleJavaFileObject(java.toUri(), JavaFileObject.Kind.SOURCE) {
            @Override
            public CharSequence getCharContent(boolean ignore) { return src; }
        };
        StringWriter err = new StringWriter();
        List<String> opts = new ArrayList<>(List.of("--release", "21"));
        opts.addAll(List.of(flags));
        if (!jc.getTask(err, fm, null, opts, null, List.of(f)).call()) throw new IllegalStateException("javac failed on " + java + ":\n" + err);
        Map<String, byte[]> classes = new TreeMap<>();
        out.forEach((k, v) -> classes.put(k, v.toByteArray()));
        return classes;
    }

    /** The binary name of the class named after the file, in the file's package. */
    static String primary(Path java) throws Exception {
        String stem = java.getFileName().toString().replaceAll("\\.java$", "");
        for (String line : Files.readAllLines(java)) {
            if (line.startsWith("package ")) return line.substring(8, line.indexOf(';')).trim() + "." + stem;
        }
        return stem;
    }

    /** The static methods of the class other than <clinit>, synthetic and bridge ones, as ids (the implicit entry). */
    static List<String> staticEntries(Map<String, byte[]> classes, String cls) throws Exception {
        List<String> ids = new ArrayList<>();
        for (Lifter.MethodInfo mi : Lifter.methods(ClassPath.ofClasses(classes), cls)) {
            if (mi.isStatic() && !mi.isSyntheticOrBridge() && !mi.id().contains("#<clinit>")) ids.add(mi.id());
        }
        return ids;
    }
}
