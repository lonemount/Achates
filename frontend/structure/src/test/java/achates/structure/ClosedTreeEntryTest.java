package achates.structure;

import static org.junit.jupiter.api.Assertions.*;

import achates.ir.Ir;
import achates.lift.BlockForm;
import achates.lift.ClassPath;
import achates.lift.Lifter;
import java.lang.reflect.Method;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.CsvSource;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.Label;
import org.objectweb.asm.MethodVisitor;
import org.objectweb.asm.Opcodes;

/** L1/L7/L30: a parameter slot's node representations start with its argument, exactly once. */
@Tag("fast")
class ClosedTreeEntryTest implements Opcodes {
    @ParameterizedTest
    @CsvSource({"false,false,false", "true,false,false", "false,true,false", "true,true,false",
                "false,true,true", "true,true,true"})
    void parameterAndThisInjectBeforeTheFirstInstructionEvenWhenItIsALoopHeader(
            boolean receiver, boolean loop, boolean narrow) throws Exception {
        Map<String, byte[]> classes = new LinkedHashMap<>();
        classes.put("p.R", node("p/R", "java/lang/Object", "p/N", "p/B"));
        classes.put("p.N", node("p/N", "p/R", "p/A", "p/C"));
        classes.put("p.B", leaf("p/B", "p/R").toByteArray());
        classes.put("p.C", leaf("p/C", "p/N").toByteArray());
        ClassWriter a = leaf("p/A", "p/N");
        String desc = "(" + (narrow ? "JZ" : "") + (receiver ? "" : "Lp/A;") + "I)I";
        int valueSlot = receiver ? 0 : narrow ? 3 : 0;
        int kSlot = receiver ? narrow ? 4 : 1 : valueSlot + 1;
        MethodVisitor m = a.visitMethod(ACC_PUBLIC | (receiver ? 0 : ACC_STATIC), "f", desc, null, null);
        m.visitCode();
        Label start = new Label(), after = new Label(), done = new Label(), end = new Label();
        m.visitLabel(start); // offset 0; the loop's back edge targets this, never the entry injections
        m.visitVarInsn(ILOAD, kSlot);
        m.visitJumpInsn(IFLE, after);
        if (loop) {
            m.visitVarInsn(ALOAD, valueSlot);
            m.visitTypeInsn(INSTANCEOF, "p/A");
            m.visitJumpInsn(IFEQ, after);
        }
        storeNew(m, "p/C", valueSlot);
        if (loop) {
            m.visitIincInsn(kSlot, -1);
            m.visitJumpInsn(GOTO, start);
        }
        m.visitLabel(after);
        m.visitVarInsn(ALOAD, valueSlot); // A/C join: N, so the slot needs both N and R entry injections
        m.visitTypeInsn(INSTANCEOF, "p/A");
        m.visitInsn(POP);
        m.visitVarInsn(ILOAD, kSlot);
        m.visitIntInsn(BIPUSH, 5);
        m.visitJumpInsn(IF_ICMPLE, done);
        storeNew(m, "p/B", valueSlot);
        m.visitLabel(done);
        m.visitVarInsn(ALOAD, valueSlot); // N/B join: R
        m.visitTypeInsn(INSTANCEOF, "p/A");
        m.visitInsn(IRETURN);
        m.visitLabel(end);
        // Exercise 2.5's debug base as well as this and the p0 fallback. A wide parameter precedes the class argument.
        if (narrow && !receiver) m.visitLocalVariable("value-name", "Lp/A;", null, start, end, valueSlot);
        m.visitMaxs(0, 0);
        m.visitEnd();
        classes.put("p.A", a.toByteArray());
        ClassPath cp = ClassPath.ofClasses(classes);
        String id = "p.A#f" + desc;
        BlockForm.Method blockMethod = Lifter.liftBlocks(cp, List.of(id), Ir.Compiler.assembler, true).stream()
                .filter(b -> b.id().equals(id)).findFirst().orElseThrow();
        BlockForm.Lifted blocks = assertInstanceOf(BlockForm.Lifted.class, blockMethod, blockMethod.toString());
        String parameter = receiver ? "this" : narrow ? "value_name" : "p0";
        List<Ir.Code> entry = blocks.blocks().getFirst().statements();
        assertEquals(narrow ? 3 : 2, entry.size());
        int firstInjection = narrow ? 1 : 0;
        if (narrow) {
            Ir.Assign copy = assertInstanceOf(Ir.Assign.class, entry.getFirst());
            assertEquals(Ir.ConvOp.ofBool, assertInstanceOf(Ir.Conv.class, copy.value()).op());
        }
        for (int i = 0; i < 2; i++) {
            Ir.Assign injection = assertInstanceOf(Ir.Assign.class, entry.get(firstInjection + i));
            assertEquals(parameter + "_" + (i + 1), injection.local());
            assertEquals(new Ir.Load(new Ir.LocalPlace(parameter)), injection.value());
            assertTrue(injection.line().isEmpty());
            Ir.Type type = new Ir.ClassType(i == 0 ? "p.N" : "p.R");
            assertTrue(blocks.locals().contains(new Ir.Local(injection.local(), type)));
        }
        assertEquals(new BlockForm.Goto(1), blocks.blocks().getFirst().terminator());
        assertEquals(0, blocks.blocks().get(1).at());
        assertTrue(blocks.blocks().stream().skip(1).flatMap(b -> b.terminator().arms().stream()).noneMatch(t -> t == 0));
        if (loop) assertTrue(blocks.blocks().stream().skip(1)
                .anyMatch(b -> b.terminator() instanceof BlockForm.Goto g && g.target() == 1));

        Ir.Document doc = Lifter.liftDocument(cp, List.of(id), Ir.Compiler.assembler, true, Structurer::structure, Lifter.Dialect.M4);
        assertInstanceOf(Ir.Lifted.class, doc.methods().stream().filter(b -> b.id().equals(id)).findFirst().orElseThrow());
        ObjectsJvm jvm = new ObjectsJvm(classes);
        Method actual = (Method) jvm.member(id);
        Object value = jvm.load("p.A").getConstructor().newInstance();
        for (int k : new int[] {-3, 0, 1, 6}) {
            Object[] arguments = narrow
                    ? receiver ? new Object[] {7L, true, k} : new Object[] {7L, true, value, k}
                    : receiver ? new Object[] {k} : new Object[] {value, k};
            int expected = k <= 0 ? 1 : 0;
            assertEquals(expected, actual.invoke(receiver ? value : null, arguments));
            ObjectsInterp.Obj modelValue = new ObjectsInterp.Obj("p.A");
            Object[] modelArguments = narrow
                    ? receiver ? new Object[] {modelValue, 7L, true, k} : new Object[] {7L, true, modelValue, k}
                    : new Object[] {modelValue, k};
            assertEquals(ObjectsInterp.Result.returns(expected), ObjectsInterp.run(doc, id, 10_000, modelArguments));
        }
    }

    private static void storeNew(MethodVisitor m, String cls, int slot) {
        m.visitTypeInsn(NEW, cls);
        m.visitInsn(DUP);
        m.visitMethodInsn(INVOKESPECIAL, cls, "<init>", "()V", false);
        m.visitVarInsn(ASTORE, slot);
    }

    private static byte[] node(String name, String parent, String... children) {
        ClassWriter c = new ClassWriter(ClassWriter.COMPUTE_MAXS);
        c.visit(V21, ACC_PUBLIC | ACC_ABSTRACT | ACC_SUPER, name, null, parent, null);
        for (String child : children) c.visitPermittedSubclass(child);
        constructor(c, parent);
        return c.toByteArray();
    }

    private static ClassWriter leaf(String name, String parent) {
        ClassWriter c = new ClassWriter(ClassWriter.COMPUTE_MAXS);
        // Version 49 lets the JVM infer the frames for the reused parameter slot, as in the review's entry forms.
        c.visit(V1_5, ACC_PUBLIC | ACC_FINAL | ACC_SUPER, name, null, parent, null);
        constructor(c, parent);
        return c;
    }

    private static void constructor(ClassWriter c, String parent) {
        MethodVisitor m = c.visitMethod(ACC_PUBLIC, "<init>", "()V", null, null);
        m.visitCode();
        m.visitVarInsn(ALOAD, 0);
        m.visitMethodInsn(INVOKESPECIAL, parent, "<init>", "()V", false);
        m.visitInsn(RETURN);
        m.visitMaxs(0, 0);
        m.visitEnd();
    }
}
