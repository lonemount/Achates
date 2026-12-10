package achates.lift;

import static org.junit.jupiter.api.Assertions.*;

import achates.ir.Ir;
import achates.ir.IrValidator;
import achates.ir.IrWriter;
import java.io.ByteArrayOutputStream;
import java.io.DataOutputStream;
import java.util.List;
import java.util.Map;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.objectweb.asm.Attribute;
import org.objectweb.asm.ByteVector;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.MethodVisitor;
import org.objectweb.asm.Opcodes;
import org.objectweb.asm.tree.ClassNode;

/** L38.3 reads instructions; L38.4, rather than the ordinary metadata reader, decides whether D loads. */
@Tag("fast")
class ConstantMetadataTest implements Opcodes {
    private record Metadata(String name, int start, int length) {}

    @Test
    void debugEntriesAtEveryByteOfAnInstructionAndAtCodeLengthNeverStopExtraction() throws Exception {
        for (int version : new int[] {V1_5, V1_8, V21}) {
            for (String name : List.of("LineNumberTable", "LocalVariableTable", "LocalVariableTypeTable")) {
                for (int pc = 0; pc <= 7; pc++) {
                    // sipush at 0, putstatic at 3 and return at 6: all other offsets are operand bytes or the end.
                    byte[] bytes = holder(version, List.of(new Metadata(name, pc, 0)), false);
                    assertGrammarAndJvmOutcome(bytes, version + " " + name + " " + pc);
                }
            }
            // A range whose end is inside sipush, independently of its start.
            assertGrammarAndJvmOutcome(holder(version, List.of(new Metadata("LocalVariableTable", 0, 1)), false),
                    version + " local range end inside instruction");
        }
    }

    @Test
    void framesAndUnknownCodeAttributesGiveNoGrammarVerdict() throws Exception {
        for (int version : new int[] {V1_8, V21}) {
            for (String name : List.of("StackMapTable", "UninterpretedCodeMetadata")) {
                assertGrammarAndJvmOutcome(holder(version, List.of(new Metadata(name, 1, 0)), false), version + " " + name);
            }
        }
    }

    @Test
    void twoCodeAttributesReachTheJvmDefinitionRefusal() throws Exception {
        for (int version : new int[] {V1_5, V1_8, V21}) {
            byte[] bytes = holder(version, List.of(), true);
            assertGrammarAndJvmOutcome(bytes, version + " two Code attributes");
            assertThrows(ClassFormatError.class, () -> jvmValue(bytes));
        }
    }

    @Test
    void ordinaryLiftedMethodsStillCheckMetadataAndCodeMultiplicity() throws Exception {
        for (byte[] bytes : List.of(
                holder(V1_8, List.of(new Metadata("LineNumberTable", 1, 0)), false),
                holder(V1_8, List.of(new Metadata("LineNumberTable", 7, 0)), false),
                holder(V1_8, List.of(new Metadata("LocalVariableTable", 1, 0)), false),
                holder(V1_8, List.of(), true))) {
            ClassNode node = ClassFiles.parse("p.D", bytes);
            assertThrows(LiftFailure.class, () -> Code.read("p.D#<clinit>()V", bytes, node.methods.getFirst()));
        }
    }

    @Test
    void anInstructionStreamThatCannotEstablishTheGrammarRefusesRatherThanStops() throws Exception {
        byte[] bytes = holder(V1_8, List.of(), false);
        ClassNode node = ClassFiles.parse("p.D", bytes);
        // D3 cannot establish this raw/tree instruction correspondence. Ordinary lifting keeps its tool failure.
        node.methods.getFirst().instructions.remove(node.methods.getFirst().instructions.getFirst());
        assertFalse(ConstantGrammar.permits("p.R#f()I", node, bytes));
        assertThrows(LiftFailure.class, () -> Code.read("p.D#<clinit>()V", bytes, node.methods.getFirst()));
    }

    private static void assertGrammarAndJvmOutcome(byte[] bytes, String label) throws Exception {
        ClassNode node = ClassFiles.parse("p.D", bytes);
        assertTrue(ConstantGrammar.permits("p.R#f()I", node, bytes), label);
        Integer value;
        try {
            value = jvmValue(bytes);
        } catch (LinkageError failure) {
            value = null;
        }
        Ir.Document doc = ConstantsTest.document(Map.of("p.D", bytes, "p.R", reader()), "p.R#f()I");
        assertTrue(IrValidator.validate(IrWriter.write(doc)).isEmpty(), label);
        if (value == null) {
            assertEquals(List.of("CLINIT_SIDE_EFFECT"), ConstantsTest.reasons(doc, "p.R#f()I"), label);
            assertTrue(doc.constants().isEmpty(), label);
        } else {
            assertEquals(7, value, label);
            assertInstanceOf(Ir.Lifted.class, doc.methods().getFirst(), label);
            assertEquals(1, doc.constants().size(), label);
            assertEquals("7", ((Ir.ScalarConstant) doc.constants().getFirst()).value(), label);
        }
    }

    private static int jvmValue(byte[] bytes) throws Exception {
        class Loader extends ClassLoader {
            Loader() { super(ClassLoader.getPlatformClassLoader()); }
            Class<?> define() { return defineClass("p.D", bytes, 0, bytes.length); }
        }
        return new Loader().define().getField("F").getInt(null);
    }

    private static byte[] reader() {
        ClassWriter cw = new ClassWriter(0);
        cw.visit(V1_8, ACC_PUBLIC, "p/R", null, "java/lang/Object", null);
        MethodVisitor mv = cw.visitMethod(ACC_PUBLIC | ACC_STATIC, "f", "()I", null, null);
        mv.visitCode();
        mv.visitFieldInsn(GETSTATIC, "p/D", "F", "I");
        mv.visitInsn(IRETURN);
        mv.visitMaxs(1, 0);
        mv.visitEnd();
        cw.visitEnd();
        return cw.toByteArray();
    }

    /** Construct metadata as raw payloads so ASM's writer does not repair the offsets under test. */
    private static byte[] holder(int version, List<Metadata> metadata, boolean duplicate) throws Exception {
        ClassWriter cw = new ClassWriter(0);
        cw.visit(version, ACC_PUBLIC, "p/D", null, "java/lang/Object", null);
        cw.visitField(ACC_PUBLIC | ACC_STATIC | ACC_FINAL, "F", "I", null, null).visitEnd();
        int field = cw.newField("p/D", "F", "I");
        ByteArrayOutputStream buffer = new ByteArrayOutputStream();
        DataOutputStream out = new DataOutputStream(buffer);
        out.writeShort(1); // max_stack
        out.writeShort(1); // max_locals
        out.writeInt(7);
        out.write(new byte[] {SIPUSH, 0, 7, (byte) PUTSTATIC, (byte) (field >>> 8), (byte) field, (byte) RETURN});
        out.writeShort(0); // exception_table_length
        out.writeShort(metadata.size());
        for (Metadata m : metadata) {
            ByteArrayOutputStream payload = new ByteArrayOutputStream();
            DataOutputStream data = new DataOutputStream(payload);
            switch (m.name()) {
                case "LineNumberTable" -> { data.writeShort(1); data.writeShort(m.start()); data.writeShort(123); }
                case "LocalVariableTable", "LocalVariableTypeTable" -> {
                    data.writeShort(1); data.writeShort(m.start()); data.writeShort(m.length());
                    data.writeShort(cw.newUTF8("local")); data.writeShort(cw.newUTF8("I")); data.writeShort(0);
                }
                case "StackMapTable" -> { data.writeShort(1); data.writeByte(m.start()); } // same_frame inside sipush
                default -> data.writeInt(0x12345678);
            }
            out.writeShort(cw.newUTF8(m.name()));
            out.writeInt(payload.size());
            out.write(payload.toByteArray());
        }
        MethodVisitor mv = cw.visitMethod(ACC_STATIC, "<clinit>", "()V", null, null);
        byte[] code = buffer.toByteArray();
        mv.visitAttribute(new RawAttribute("Code", new ByteVector().putByteArray(code, 0, code.length)));
        if (duplicate) {
            // A different instruction stream proves that the raw locator follows ASM's Code selection.
            byte[] other = code.clone();
            other[8] = ICONST_2;
            other[9] = ICONST_5;
            other[10] = IADD;
            mv.visitAttribute(new RawAttribute("Code", new ByteVector().putByteArray(other, 0, other.length)));
        }
        mv.visitEnd();
        cw.visitEnd();
        return cw.toByteArray();
    }

    private static final class RawAttribute extends Attribute {
        private final ByteVector payload;
        RawAttribute(String name, ByteVector payload) { super(name); this.payload = payload; }
        @Override
        protected ByteVector write(ClassWriter cw, byte[] code, int length, int maxStack, int maxLocals) {
            return payload;
        }
    }
}
