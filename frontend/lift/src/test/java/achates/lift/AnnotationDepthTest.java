package achates.lift;

import static org.junit.jupiter.api.Assertions.*;
import static org.objectweb.asm.Opcodes.*;

import achates.ir.Ir;
import java.util.List;
import java.util.Map;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.objectweb.asm.AnnotationVisitor;
import org.objectweb.asm.Attribute;
import org.objectweb.asm.ByteVector;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.TypeReference;

/** CF5 reaches every element_value entry point and the reader used for unrelated indexed classes. */
@Tag("fast")
class AnnotationDepthTest {
    private enum Site { CLASS, FIELD, METHOD, PARAMETER, TYPE_CLASS, TYPE_FIELD, TYPE_METHOD, CODE, COMPONENT, TYPE_COMPONENT, DEFAULT }

    private static void nested(AnnotationVisitor visitor, int depth, boolean annotation) {
        // depth is the number of element_values, starting with the outermost array or annotation value.
        var opened = new java.util.ArrayList<AnnotationVisitor>();
        opened.add(visitor);
        for (int i = 1; i < depth; i++) {
            visitor = annotation ? visitor.visitAnnotation("v", "Lp/A;") : visitor.visitArray("v");
            opened.add(visitor);
        }
        visitor.visit("v", 1);
        // visitEnd patches each nested visitor's count into the shared ByteVector.
        for (int i = opened.size() - 1; i >= 0; i--) { opened.get(i).visitEnd(); }
    }

    private static byte[] bytes(String name, Site site, boolean visible, int depth, boolean annotation) {
        ClassWriter cw = new ClassWriter(0);
        cw.visit(V21, ACC_PUBLIC | ACC_SUPER | (site == Site.COMPONENT || site == Site.TYPE_COMPONENT ? ACC_RECORD : 0),
                name.replace('.', '/'), null, "java/lang/Object", null);
        var field = cw.visitField(ACC_PUBLIC, "field", "I", null, null);
        var method = cw.visitMethod(ACC_PUBLIC | ACC_STATIC, "f", "(I)I", null, null);
        method.visitCode(); method.visitVarInsn(ILOAD, 0);
        AnnotationVisitor av = switch (site) {
            case CLASS -> cw.visitAnnotation("Lp/A;", visible);
            case FIELD -> field.visitAnnotation("Lp/A;", visible);
            case METHOD -> method.visitAnnotation("Lp/A;", visible);
            case PARAMETER -> method.visitParameterAnnotation(0, "Lp/A;", visible);
            case TYPE_CLASS -> cw.visitTypeAnnotation(TypeReference.newSuperTypeReference(-1).getValue(), null, "Lp/A;", visible);
            case TYPE_FIELD -> field.visitTypeAnnotation(TypeReference.newTypeReference(TypeReference.FIELD).getValue(), null, "Lp/A;", visible);
            case TYPE_METHOD -> method.visitTypeAnnotation(TypeReference.newTypeReference(TypeReference.METHOD_RETURN).getValue(), null, "Lp/A;", visible);
            case CODE -> method.visitInsnAnnotation(TypeReference.newTypeReference(TypeReference.INSTANCEOF).getValue(), null, "Lp/A;", visible);
            case COMPONENT -> cw.visitRecordComponent("component", "I", null).visitAnnotation("Lp/A;", visible);
            case TYPE_COMPONENT -> cw.visitRecordComponent("component", "I", null).visitTypeAnnotation(
                    TypeReference.newTypeReference(TypeReference.FIELD).getValue(), null, "Lp/A;", visible);
            case DEFAULT -> method.visitAnnotationDefault();
        };
        nested(av, depth, annotation);
        method.visitInsn(IRETURN); method.visitMaxs(1, 1); method.visitEnd();
        cw.visitEnd();
        return cw.toByteArray();
    }

    @Test void allAttributeEntrancesTakeTheBoundAndStopAboveIt() throws Exception {
        for (Site site : Site.values()) {
            for (boolean visible : List.of(false, true)) {
                for (boolean annotation : List.of(false, true)) {
                    byte[] at = bytes("p.T", site, visible, 1_024, annotation);
                    // CF5's iterative walk completes without asking ASM to recurse on this test worker's stack.
                    assertNotNull(ClassFiles.reader("p.T", at), site + " at N_J");
                    LiftFailure failure = assertThrows(LiftFailure.class,
                            () -> ClassFiles.reader("p.T", bytes("p.T", site, visible, 1_025, annotation)), site.toString());
                    assertEquals("p.T", failure.methodId());
                    assertTrue(ClassFiles.runStop(failure), failure.getMessage());
                    assertTrue(failure.getMessage().contains("N_J = 1024"));
                    assertFalse(failure.internal());
                }
            }
        }
    }

    @Test void anUnrelatedIndexedClassStopsEveryLiftEntry() throws Exception {
        byte[] bad = bytes("p.Unused", Site.CLASS, false, 20_000, true);
        byte[] good = bytes("p.T", Site.CLASS, false, 1, true);
        ClassPath cp = ClassPath.ofClasses(Map.of("p.T", good, "p.Unused", bad));
        for (Lifter.Dialect dialect : Lifter.Dialect.values()) {
            LiftFailure failure = assertThrows(LiftFailure.class,
                    () -> Lifter.liftBlocks(cp, List.of("p.T#f(I)I"), Ir.Compiler.assembler, false, dialect));
            assertEquals("p.Unused", failure.methodId());
            assertTrue(ClassFiles.runStop(failure));
        }
        assertTrue(ClassFiles.runStop(assertThrows(LiftFailure.class,
                () -> Lifter.lift(cp, List.of("p.T#f(I)I"), Ir.Compiler.assembler))));
    }

    @Test void truncatedAndUnknownValuesStopBeforeAsmReadsThem() {
        for (byte[] payload : List.of(new byte[]{'?'}, new byte[]{'['}, new byte[]{'e', 0}, new byte[]{'@', 0, 1, 0})) {
            ClassWriter cw = new ClassWriter(0);
            cw.visit(V21, ACC_PUBLIC | ACC_SUPER, "p/T", null, "java/lang/Object", null);
            var m = cw.visitMethod(ACC_PUBLIC | ACC_STATIC, "f", "()I", null, null);
            m.visitAttribute(new Attribute("AnnotationDefault") {
                @Override protected ByteVector write(ClassWriter writer, byte[] code, int length, int stack, int locals) {
                    return new ByteVector().putByteArray(payload, 0, payload.length);
                }
            });
            m.visitCode(); m.visitInsn(ICONST_0); m.visitInsn(IRETURN); m.visitMaxs(1, 0); m.visitEnd();
            // a payload that is not one structure breaks CF5 as a depth does: a stop for an image class too (2.6, CF5)
            LiftFailure failure = assertThrows(LiftFailure.class, () -> ClassFiles.reader("p.T", cw.toByteArray()));
            assertTrue(ClassFiles.runStop(failure) && failure.getMessage().contains("CF5: "), failure.getMessage());
        }
    }

    private static Attribute raw(String name, boolean code, ByteVector data) {
        return new Attribute(name) {
            @Override public boolean isCodeAttribute() { return code; }
            @Override protected ByteVector write(ClassWriter writer, byte[] c, int length, int stack, int locals) { return data; }
        };
    }

    /** The attribute {@code name}'s payload, its one element value at {@code depth}: arrays of one member around an int. */
    private static ByteVector payload(ClassWriter cw, String name, int depth) {
        ByteVector data = new ByteVector();
        switch (name) {
            case "AnnotationDefault" -> { }
            case "RuntimeVisibleParameterAnnotations", "RuntimeInvisibleParameterAnnotations" ->
                    data.putByte(1).putShort(1).putShort(cw.newUTF8("Lp/A;")).putShort(1).putShort(cw.newUTF8("v"));
            default -> data.putShort(1).putShort(cw.newUTF8("Lp/A;")).putShort(1).putShort(cw.newUTF8("v"));
        }
        for (int i = 1; i < depth; i++) { data.putByte('[').putShort(1); }
        return data.putByte('I').putShort(cw.newConst(1));
    }

    private enum Ignored { CLASS, FIELD, CODE, COMPONENT }

    @Test void locationsWhereAsmIgnoresTheAttributeTakeTheSameBound() throws Exception {
        // ASM reads none of these payloads (and the JVM ignores them); CF5 walks them all by name (2.6, CF5).
        Map<Ignored, List<String>> ignored = Map.of(
                Ignored.CLASS, List.of("AnnotationDefault", "RuntimeVisibleParameterAnnotations"),
                Ignored.FIELD, List.of("AnnotationDefault", "RuntimeInvisibleParameterAnnotations"),
                Ignored.CODE, List.of("RuntimeVisibleAnnotations", "AnnotationDefault", "RuntimeInvisibleParameterAnnotations"),
                Ignored.COMPONENT, List.of("AnnotationDefault", "RuntimeVisibleParameterAnnotations"));
        for (Ignored at : Ignored.values()) {
            for (String name : ignored.get(at)) {
                for (int depth : new int[]{1_024, 1_025}) {
                    ClassWriter cw = new ClassWriter(0);
                    cw.visit(V21, ACC_PUBLIC | ACC_SUPER, "p/T", null, "java/lang/Object", null);
                    Attribute attribute = raw(name, at == Ignored.CODE, payload(cw, name, depth));
                    var method = cw.visitMethod(ACC_PUBLIC | ACC_STATIC, "f", "()I", null, null);
                    switch (at) {
                        case CLASS -> cw.visitAttribute(attribute);
                        case FIELD -> cw.visitField(ACC_PUBLIC, "field", "I", null, null).visitAttribute(attribute);
                        case CODE -> method.visitAttribute(attribute);
                        case COMPONENT -> cw.visitRecordComponent("component", "I", null).visitAttribute(attribute);
                    }
                    method.visitCode(); method.visitInsn(ICONST_0); method.visitInsn(IRETURN); method.visitMaxs(1, 0); method.visitEnd();
                    byte[] b = cw.toByteArray();
                    String what = at + " " + name + " at " + depth;
                    if (depth == 1_024) {
                        assertNotNull(ClassFiles.reader("p.T", b), what);
                    } else {
                        assertTrue(ClassFiles.runStop(assertThrows(LiftFailure.class, () -> ClassFiles.reader("p.T", b), what)), what);
                    }
                }
            }
        }
    }

    @Test void everyTypeTargetLayoutLeadsToTheSameDepthCheck() throws Exception {
        for (int target : new int[]{0, 1, 0x10, 0x11, 0x12, 0x13, 0x14, 0x15, 0x16, 0x17,
                0x40, 0x41, 0x42, 0x43, 0x44, 0x45, 0x46, 0x47, 0x48, 0x49, 0x4a, 0x4b}) {
            ClassWriter cw = new ClassWriter(0);
            cw.visit(V21, ACC_PUBLIC | ACC_SUPER, "p/T", null, "java/lang/Object", null);
            ByteVector data = new ByteVector().putShort(1).putByte(target);
            switch (target) {
                case 0, 1, 0x16 -> data.putByte(0);
                case 0x10, 0x11, 0x12, 0x17, 0x42, 0x43, 0x44, 0x45, 0x46 -> data.putShort(0);
                case 0x13, 0x14, 0x15 -> { }
                case 0x40, 0x41 -> data.putShort(1).putShort(0).putShort(1).putShort(0);
                default -> data.putShort(0).putByte(0);
            }
            data.putByte(1).putByte(0).putByte(0); // a type path with one entry
            data.putShort(cw.newUTF8("Lp/A;")).putShort(1).putShort(cw.newUTF8("v"));
            for (int i = 0; i < 1_024; i++) { data.putByte('[').putShort(1); }
            data.putByte('I').putShort(cw.newConst(1)); // the 1,025th element_value
            cw.visitAttribute(new Attribute("RuntimeVisibleTypeAnnotations") {
                @Override protected ByteVector write(ClassWriter writer, byte[] code, int length, int stack, int locals) { return data; }
            });
            LiftFailure failure = assertThrows(LiftFailure.class, () -> ClassFiles.reader("p.T", cw.toByteArray()));
            assertTrue(ClassFiles.runStop(failure), "target " + target + ": " + failure.getMessage());
        }
    }
}
