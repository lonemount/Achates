package achates.structure;

import static org.objectweb.asm.Opcodes.*;

import achates.ir.Ir;
import achates.lift.BlockForm;
import achates.lift.ClassPath;
import achates.lift.Lifter;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.Collections;
import java.util.IdentityHashMap;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import java.util.Set;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.MethodVisitor;
import review.Hooks;

/** The structurer's sites S1 to S3 (the census), each both ways; lines as achates.lift.ReviewF3's. */
public final class ReviewF3 {
    private ReviewF3() {}

    static final String ID = "p.T#f()I";

    public static List<String> checks() {
        return List.of("S1.decided", "S1.crash", "S2.runtime", "S2.stack", "S2.checked", "S2.error", "S2.decided", "S2.internal",
                "S2.interrupt", "S3.decided", "S3.crash");
    }

    public static String run(String check) throws Throwable {
        Hooks.reset();
        return switch (check) {
            // S1 the wrapper of one method: the checks throw StructureFailure (decided); a crash is internal
            case "S1.decided" -> decided(thrown(() -> Structurer.structure(twoLocals())), null);
            case "S1.crash" -> hooked("achates/structure/Finish.finish", ise(), t -> crash(thrown(() -> Structurer.structure(lifted())), t));
            // S2 the large stack's worker: StructureFailure as it is; RuntimeException, StackOverflowError, another checked throwable
            // internal; another Error rethrown as it is; an interrupted wait internal
            case "S2.runtime" -> hooked("achates/structure/Structurer.method", ise(), t -> crash(thrown(() -> Structurer.structure(lifted())), t));
            case "S2.stack" -> hooked("achates/structure/Structurer.method", new StackOverflowError("planted"),
                    t -> crash(thrown(() -> Structurer.structure(lifted())), t));
            case "S2.checked" -> hooked("achates/structure/Structurer.method", new Exception("planted checked"),
                    t -> crash(thrown(() -> Structurer.structure(lifted())), t));
            case "S2.error" -> hooked("achates/structure/Structurer.method", new AssertionError("planted error"), t -> {
                Throwable f = thrown(() -> Structurer.structure(lifted()));
                return line(f == t, "the same Error: " + obs(f));
            });
            case "S2.decided" -> hooked("achates/structure/Structurer.method", new StructureFailure(ID, "planted decided"), t -> {
                Throwable f = thrown(() -> Structurer.structure(lifted()));
                return line(f == t && !((StructureFailure) f).internal(), "the same object: " + obs(f));
            });
            case "S2.internal" -> hooked("achates/structure/Structurer.method", StructureFailure.internal(ID, "planted internal", ise()), t -> {
                Throwable f = thrown(() -> Structurer.structure(lifted()));
                return line(f == t && ((StructureFailure) f).internal(), "the same object: " + obs(f));
            });
            case "S2.interrupt" -> {
                BlockForm.Lifted l = lifted();
                java.util.concurrent.CountDownLatch gate = new java.util.concurrent.CountDownLatch(1);
                Hooks.hold("achates/structure/Structurer.method", gate); // the worker waits: the join is still waiting when interrupted
                try {
                    Thread.currentThread().interrupt();
                    Throwable f = thrown(() -> Structurer.structure(l));
                    yield line(f instanceof StructureFailure s && s.internal() && s.getCause() instanceof InterruptedException, obs(f));
                } finally {
                    Thread.interrupted();
                    gate.countDown();
                }
            }
            // S3 the document's check: the validator's errors decide; a throwing writer or validator is internal
            case "S3.decided" -> decided(validate(doc(new Ir.Const(Ir.Type.J, "0"))), null);
            case "S3.crash" -> hooked("achates/ir/IrWriter.write", ise(), t -> crash(validate(doc(new Ir.Const(Ir.Type.I, "0"))), t));
            default -> throw new IllegalArgumentException("no check " + check);
        };
    }

    interface Call { Object call() throws Throwable; }

    static Throwable thrown(Call c) {
        try { c.call(); return null; } catch (Throwable t) { return t; }
    }

    static Throwable validate(Ir.Document doc) throws Exception {
        Method v = Structurer.class.getDeclaredMethod("validate", Ir.Document.class);
        v.setAccessible(true);
        try {
            v.invoke(null, doc);
            return null;
        } catch (InvocationTargetException e) {
            return e.getCause();
        }
    }

    static String obs(Throwable t) {
        if (t == null) { return "no failure"; }
        String flag = t instanceof StructureFailure f ? " internal=" + f.internal() : "";
        return t.getClass().getSimpleName() + flag + " \"" + String.valueOf(t.getMessage()).replaceAll("[\\r\\n]+", " ") + "\" cause " + chain(t.getCause());
    }

    static String chain(Throwable t) {
        if (t == null) { return "-"; }
        List<String> names = new ArrayList<>();
        Set<Throwable> seen = Collections.newSetFromMap(new IdentityHashMap<>());
        for (Throwable x = t; x != null && seen.add(x); x = x.getCause()) { names.add(x.getClass().getSimpleName()); }
        return String.join(" < ", names);
    }

    static boolean chainHas(Throwable t, Throwable want) {
        Set<Throwable> seen = Collections.newSetFromMap(new IdentityHashMap<>());
        for (Throwable x = t; x != null && seen.add(x); x = x.getCause()) { if (x == want) { return true; } }
        return false;
    }

    static String line(boolean ok, String text) { return (ok ? "ok   " : "FAIL ") + text; }

    static String decided(Throwable t, Throwable same) {
        return line(t instanceof StructureFailure f && !f.internal() && (same == null || t == same), obs(t));
    }

    static String crash(Throwable t, Throwable cause) {
        return line(t instanceof StructureFailure f && f.internal() && (cause == null || chainHas(f.getCause(), cause)), obs(t));
    }

    interface Check { String check(Throwable planted) throws Throwable; }

    static String hooked(String key, Throwable planted, Check check) throws Throwable {
        Hooks.arm(key, planted);
        String out = check.check(planted);
        if (!Hooks.fired(key)) { return line(false, out.substring(5) + " (the hook " + key + " was not reached)"); }
        return out;
    }

    static RuntimeException ise() { return new IllegalStateException("planted crash"); }

    /** p.T#f()I returning 0, lifted to the block form by the product's lifter. */
    static BlockForm.Lifted lifted() throws Exception {
        ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_FRAMES);
        cw.visit(V21, ACC_PUBLIC | ACC_SUPER, "p/T", null, "java/lang/Object", null);
        MethodVisitor mv = cw.visitMethod(ACC_STATIC, "f", "()I", null, null);
        mv.visitCode();
        mv.visitInsn(ICONST_0);
        mv.visitInsn(IRETURN);
        mv.visitMaxs(0, 0);
        mv.visitEnd();
        cw.visitEnd();
        List<BlockForm.Method> ms = Lifter.liftBlocks(ClassPath.ofClasses(Map.of("p.T", cw.toByteArray())), List.of(ID), Ir.Compiler.assembler);
        return (BlockForm.Lifted) ms.get(0);
    }

    /** The same method with one local listed twice: a check of the structurer refuses it (Finish). */
    static BlockForm.Lifted twoLocals() throws Exception {
        BlockForm.Lifted l = lifted();
        List<Ir.Local> locals = List.of(new Ir.Local("v", Ir.Type.I), new Ir.Local("v", Ir.Type.I));
        return new BlockForm.Lifted(l.id(), l.compiler(), l.params(), l.ret(), locals, l.blocks());
    }

    static Ir.Document doc(Ir.Const value) {
        return new Ir.Document(List.of(new Ir.Lifted(ID, Ir.Compiler.assembler, List.of(), new Ir.Ret(Ir.Type.I, false, false), List.of(),
                List.of(new Ir.Return(value, Optional.empty())))));
    }
}
