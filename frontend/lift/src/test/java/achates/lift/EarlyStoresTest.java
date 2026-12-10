package achates.lift;

import static org.junit.jupiter.api.Assertions.*;

import achates.ir.Ir;
import achates.ir.IrValidator;
import achates.ir.IrWriter;
import java.util.List;
import java.util.Map;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.ValueSource;
import org.objectweb.asm.ClassReader;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.MethodVisitor;
import org.objectweb.asm.Opcodes;
import org.objectweb.asm.tree.ClassNode;

/** L33's instruction-only early-store rule, including the F21/F22 cases and its deliberate coverage cost (Self). */
@Tag("fast")
class EarlyStoresTest implements Opcodes {
    private static ClassWriter clazz(String name, int version) {
        ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_MAXS);
        cw.visit(version, ACC_PUBLIC | ACC_FINAL | ACC_SUPER, name, null, "java/lang/Object", null);
        cw.visitField(0, "a", "[I", null, null).visitEnd();
        cw.visitField(0, "b", "[I", null, null).visitEnd();
        cw.visitField(0, "r", "L" + name + ";", null, null).visitEnd();
        cw.visitField(0, "n", "I", null, null).visitEnd();
        return cw;
    }

    private static MethodVisitor ctor(ClassWriter cw, String desc) {
        MethodVisitor mv = cw.visitMethod(ACC_PUBLIC, "<init>", desc, null, null);
        mv.visitCode();
        return mv;
    }

    private static void end(MethodVisitor mv) {
        mv.visitInsn(RETURN);
        mv.visitMaxs(0, 0);
        mv.visitEnd();
    }

    private static void parent(MethodVisitor mv) {
        mv.visitVarInsn(ALOAD, 0);
        mv.visitMethodInsn(INVOKESPECIAL, "java/lang/Object", "<init>", "()V", false);
    }

    private static void base(ClassWriter cw) {
        MethodVisitor mv = ctor(cw, "()V");
        parent(mv);
        end(mv);
    }

    private static Built built(String name, ClassWriter cw) {
        cw.visitEnd();
        return Built.javac(Map.of(name.replace('/', '.'), cw.toByteArray()));
    }

    private static List<Ir.Reason> early(BlockForm.Method method) {
        assertInstanceOf(BlockForm.Refused.class, method);
        return ((BlockForm.Refused) method).record().reasons().stream().filter(r -> r.code().equals("CTOR_EARLY_STORE")).toList();
    }

    private static void refused(Built b, String storing, String... constructors) throws Exception {
        for (String desc : constructors) {
            String id = b.classes().keySet().iterator().next() + "#<init>" + desc;
            // The storing constructor is not selected when only the delegated constructor is the entry (no closure).
            for (boolean closure : List.of(false, true)) {
                List<Ir.Reason> reasons = early(BlockLift.of(BlockLift.m4(b, closure, id), id));
                assertEquals(List.of(storing), reasons.stream().map(r -> r.detail().orElseThrow()).toList(), id);
                assertTrue(reasons.stream().allMatch(r -> r.at().isEmpty() && r.line().isEmpty()), id);
            }
        }
    }

    @Test void pairStoresTwoArraysFromOneArgumentAndRefusesTheDelegatedConstructorToo() throws Exception {
        String name = "p/Pair";
        ClassWriter cw = clazz(name, V1_8);
        base(cw);
        MethodVisitor mv = ctor(cw, "([I)V");
        for (String field : List.of("a", "b")) {
            mv.visitVarInsn(ALOAD, 0);
            mv.visitVarInsn(ALOAD, 1);
            mv.visitFieldInsn(PUTFIELD, name, field, "[I");
        }
        mv.visitVarInsn(ALOAD, 0);
        mv.visitMethodInsn(INVOKESPECIAL, name, "<init>", "()V", false);
        end(mv);
        Built b = built(name, cw);
        refused(b, "p.Pair#<init>([I)V", "()V", "([I)V");
        // The document path used by scan and extract carries the same reasons and writes valid IR.
        Ir.Document doc = Lifter.liftDocument(b.classPath(), List.of("p.Pair#<init>()V"), b.compiler(), false,
                blocks -> new Ir.Lifted(blocks.id(), blocks.compiler(), blocks.params(), blocks.ret(), blocks.locals(),
                        blocks.blocks().getFirst().statements()));
        assertEquals(List.of("CTOR_EARLY_STORE"), ((Ir.Refused) doc.methods().getFirst()).reasons().stream().map(Ir.Reason::code).toList());
        assertEquals(List.of(), IrValidator.validate(IrWriter.write(doc)));
    }

    @Test void boxStoresBeforeCallingTheArrayConstructor() throws Exception {
        String name = "p/Box";
        ClassWriter cw = clazz(name, V1_8);
        MethodVisitor mv = ctor(cw, "([I)V");
        parent(mv);
        end(mv);
        mv = ctor(cw, "([II)V");
        mv.visitVarInsn(ALOAD, 0);
        mv.visitVarInsn(ALOAD, 1);
        mv.visitFieldInsn(PUTFIELD, name, "a", "[I");
        mv.visitVarInsn(ALOAD, 0);
        mv.visitVarInsn(ALOAD, 1);
        mv.visitMethodInsn(INVOKESPECIAL, name, "<init>", "([I)V", false);
        end(mv);
        refused(built(name, cw), "p.Box#<init>([II)V", "([I)V", "([II)V");
    }

    @ParameterizedTest
    @ValueSource(strings = {"A52", "A49", "B52"})
    void copiesOfThisAndAnOverwrittenLocalZeroDoNotHideStoresOrDelegation(String simple) throws Exception {
        String name = "p/" + simple;
        ClassWriter cw = clazz(name, simple.equals("A49") ? V1_5 : V1_8);
        base(cw);
        MethodVisitor mv = ctor(cw, "([I)V");
        mv.visitVarInsn(ALOAD, 0);
        mv.visitVarInsn(ASTORE, 2);
        if (simple.startsWith("A")) {
            mv.visitInsn(ACONST_NULL);
            mv.visitVarInsn(ASTORE, 0);
        }
        mv.visitVarInsn(ALOAD, 2);
        mv.visitVarInsn(ALOAD, 1);
        mv.visitFieldInsn(PUTFIELD, name, "a", "[I");
        mv.visitVarInsn(ALOAD, 2);
        mv.visitMethodInsn(INVOKESPECIAL, name, "<init>", "()V", false);
        end(mv);
        refused(built(name, cw), "p." + simple + "#<init>([I)V", "()V", "([I)V");
    }

    @Test void scalarStoresBeforeAndAfterThisRemainLifted() throws Exception {
        for (boolean before : List.of(true, false)) {
            String name = before ? "p/ScalarBefore" : "p/ScalarAfter";
            ClassWriter cw = clazz(name, V1_8);
            base(cw);
            MethodVisitor mv = ctor(cw, "(I)V");
            if (!before) {
                mv.visitVarInsn(ALOAD, 0);
                mv.visitMethodInsn(INVOKESPECIAL, name, "<init>", "()V", false);
            }
            mv.visitVarInsn(ALOAD, 0);
            mv.visitVarInsn(ILOAD, 1);
            mv.visitFieldInsn(PUTFIELD, name, "n", "I");
            if (before) {
                mv.visitVarInsn(ALOAD, 0);
                mv.visitMethodInsn(INVOKESPECIAL, name, "<init>", "()V", false);
            }
            end(mv);
            Built b = built(name, cw);
            assertTrue(BlockLift.m4(b, true, name.replace('/', '.') + "#<init>(I)V").stream().allMatch(BlockForm.Lifted.class::isInstance));
        }
    }

    @Test void aClassFieldStoredBeforeSuperRemainsLifted() throws Exception {
        String name = "p/BeforeSuper";
        ClassWriter cw = clazz(name, V1_8);
        MethodVisitor mv = ctor(cw, "(L" + name + ";)V");
        mv.visitVarInsn(ALOAD, 0);
        mv.visitVarInsn(ALOAD, 1);
        mv.visitFieldInsn(PUTFIELD, name, "r", "L" + name + ";");
        parent(mv);
        end(mv);
        Built b = built(name, cw);
        assertInstanceOf(BlockForm.Lifted.class, BlockLift.m4(b, true, "p.BeforeSuper#<init>(Lp/BeforeSuper;)V").getFirst());
    }

    @Test void aClassFieldAfterThisIsAlsoCoveredByTheUnorderedPredicate() throws Exception {
        String name = "p/After";
        ClassWriter cw = clazz(name, V1_8);
        base(cw);
        MethodVisitor mv = ctor(cw, "(L" + name + ";)V");
        mv.visitVarInsn(ALOAD, 0);
        mv.visitMethodInsn(INVOKESPECIAL, name, "<init>", "()V", false);
        mv.visitVarInsn(ALOAD, 0);
        mv.visitVarInsn(ALOAD, 1);
        mv.visitFieldInsn(PUTFIELD, name, "r", "L" + name + ";");
        end(mv);
        refused(built(name, cw), "p.After#<init>(Lp/After;)V", "()V", "(Lp/After;)V");
    }

    @Test void selfAllocatesAnotherReceiverAndTheRefusalReachesLenThroughClosure() throws Exception {
        String name = "p/Self";
        ClassWriter cw = clazz(name, V21);
        MethodVisitor mv = ctor(cw, "(II)V");
        parent(mv);
        mv.visitVarInsn(ALOAD, 0);
        mv.visitVarInsn(ILOAD, 1);
        mv.visitIntInsn(NEWARRAY, T_INT);
        mv.visitFieldInsn(PUTFIELD, name, "a", "[I");
        end(mv);
        mv = ctor(cw, "(I)V");
        parent(mv);
        mv.visitVarInsn(ALOAD, 0);
        mv.visitTypeInsn(NEW, name);
        mv.visitInsn(DUP);
        mv.visitVarInsn(ILOAD, 1);
        mv.visitInsn(ICONST_1);
        mv.visitMethodInsn(INVOKESPECIAL, name, "<init>", "(II)V", false);
        mv.visitFieldInsn(GETFIELD, name, "a", "[I");
        mv.visitFieldInsn(PUTFIELD, name, "a", "[I");
        end(mv);
        mv = cw.visitMethod(ACC_PUBLIC | ACC_STATIC, "len", "(I)I", null, null);
        mv.visitCode();
        mv.visitTypeInsn(NEW, name);
        mv.visitInsn(DUP);
        mv.visitVarInsn(ILOAD, 0);
        mv.visitMethodInsn(INVOKESPECIAL, name, "<init>", "(I)V", false);
        mv.visitFieldInsn(GETFIELD, name, "a", "[I");
        mv.visitInsn(ARRAYLENGTH);
        mv.visitInsn(IRETURN);
        mv.visitMaxs(0, 0);
        mv.visitEnd();
        Built b = built(name, cw);
        refused(b, "p.Self#<init>(I)V", "(I)V", "(II)V");
        BlockForm.Refused len = assertInstanceOf(BlockForm.Refused.class, BlockLift.of(BlockLift.m4(b, true, "p.Self#len(I)I"), "p.Self#len(I)I"));
        assertEquals(List.of("UNKNOWN_EXTERNAL:p.Self#<init>(I)V"), len.record().reasons().stream()
                .map(r -> r.code() + ":" + r.detail().orElseThrow()).toList());
    }

    @Test void refusedAndUnreachableConstructorsStillContributeSortedUniqueReasons() throws Exception {
        String name = "p/Unreachable";
        ClassWriter cw = clazz(name, V1_5);
        base(cw);
        for (String desc : List.of("(J)V", "(I)V")) { // opposite to V-RSN-2's order
            MethodVisitor mv = ctor(cw, desc);
            parent(mv);
            mv.visitInsn(RETURN);
            mv.visitInsn(FCONST_0); // already refused, and no path reaches this code
            mv.visitInsn(POP);
            mv.visitVarInsn(ALOAD, 0);
            mv.visitInsn(ACONST_NULL);
            mv.visitFieldInsn(PUTFIELD, name, "a", "[I");
            mv.visitVarInsn(ALOAD, 0);
            mv.visitInsn(ACONST_NULL);
            mv.visitFieldInsn(PUTFIELD, name, "b", "[I");
            mv.visitVarInsn(ALOAD, 0);
            mv.visitMethodInsn(INVOKESPECIAL, name, "<init>", "()V", false);
            end(mv);
        }
        Built b = built(name, cw);
        List<String> expected = List.of("p.Unreachable#<init>(I)V", "p.Unreachable#<init>(J)V");
        for (String desc : List.of("()V", "(I)V", "(J)V")) {
            String id = "p.Unreachable#<init>" + desc;
            BlockForm.Method method = BlockLift.of(BlockLift.m4(b, false, id), id);
            assertEquals(expected, early(method).stream().map(r -> r.detail().orElseThrow()).toList());
            if (!desc.equals("()V")) {
                assertTrue(((BlockForm.Refused) method).record().reasons().stream().anyMatch(r -> r.code().equals("FLOAT")));
            }
        }
    }

    @Test void storesAndCallsMustBeInTheSameConstructorAndNameTheCurrentClass() {
        String name = "p/Separate";
        ClassWriter cw = clazz(name, V1_8);
        MethodVisitor mv = ctor(cw, "()V");
        parent(mv);
        mv.visitVarInsn(ALOAD, 0);
        mv.visitInsn(ACONST_NULL);
        mv.visitFieldInsn(PUTFIELD, name, "a", "[I");
        end(mv);
        mv = ctor(cw, "(I)V");
        mv.visitVarInsn(ALOAD, 0);
        mv.visitMethodInsn(INVOKESPECIAL, name, "<init>", "()V", false);
        end(mv);
        // These instructions are deliberately not executable: the predicate reads references, never resolution or frames.
        mv = ctor(cw, "(J)V");
        mv.visitFieldInsn(PUTFIELD, "p/Other", "a", "[I");
        mv.visitMethodInsn(INVOKESPECIAL, name, "<init>", "()V", false);
        end(mv);
        mv = ctor(cw, "(F)V");
        mv.visitFieldInsn(PUTFIELD, name, "a", "[I");
        mv.visitMethodInsn(INVOKESPECIAL, "p/Other", "<init>", "()V", false);
        end(mv);
        cw.visitEnd();
        ClassNode cn = new ClassNode();
        new ClassReader(cw.toByteArray()).accept(cn, 0);
        assertEquals(List.of(), EarlyStores.reasons(cn));
    }
}
