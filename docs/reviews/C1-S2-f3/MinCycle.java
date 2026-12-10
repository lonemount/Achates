import java.nio.file.*;
import java.util.*;
import org.objectweb.asm.*;

/**
 * C1-S2-f3 probe, the shrunk form of review/M2-T2b's graph 346: f(II)I is
 *   0: iload_0; 1: ifeq B;  A (4): nop;  B (5): goto C;  C (8): goto A
 * A, B and C are trivial (13.1) and form a cycle that block 0 enters at A (the fall arm) and at B (the taken arm).
 */
public class MinCycle {
    static byte[] cls(String internal, boolean nop) {
        ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_FRAMES | ClassWriter.COMPUTE_MAXS) {
            @Override protected String getCommonSuperClass(String a, String b) { return "java/lang/Object"; }
        };
        cw.visit(Opcodes.V1_8, Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER, internal, null, "java/lang/Object", null);
        MethodVisitor mv = cw.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "f", "(II)I", null, null);
        mv.visitCode();
        Label a = new Label(), b = new Label(), c = new Label();
        mv.visitVarInsn(Opcodes.ILOAD, 0);
        mv.visitJumpInsn(Opcodes.IFEQ, b);
        mv.visitLabel(a);
        if (nop) mv.visitInsn(Opcodes.NOP);
        mv.visitLabel(b);
        mv.visitJumpInsn(Opcodes.GOTO, c);
        mv.visitLabel(c);
        mv.visitJumpInsn(Opcodes.GOTO, a);
        mv.visitMaxs(0, 0);
        mv.visitEnd();
        cw.visitEnd();
        return cw.toByteArray();
    }

    public static void main(String[] args) throws Exception {
        Path out = Path.of(args[0]); Files.createDirectories(out);
        String internal = "n/MinCycle", id = "n.MinCycle#f(II)I";
        byte[] with = cls(internal, true), without = cls(internal, false);
        Files.write(out.resolve("MinCycle.class"), with);
        Files.write(out.resolve("MinCycle-bare.class"), without);
        // the product against Relift2 (the second reading with L21) on the form with the nop, no JVM inputs (the method never returns)
        boolean lifted = Structure.one("MinCycle with its nop", internal, with, "(II)I", out, 0, false);
        boolean liftedBare = Structure.one("MinCycle without its nop", internal, without, "(II)I", out, 0, false);
        String d1 = Nop.document(Map.of(internal, with), List.of(id), "assembler");
        String d2 = Nop.document(Map.of(internal, without), List.of(id), "assembler");
        String d3 = Nop.document(Nop.stripped(Map.of(internal, with)), List.of(id), "assembler");
        Files.writeString(out.resolve("with-nop.ir.json"), d1);
        Files.writeString(out.resolve("without-nop.ir.json"), d2);
        System.out.println("structure fails " + Structure.fails + "; lifted with the nop " + lifted + ", without " + liftedBare
            + "; Nop.stripped equals the form built without it: " + d2.equals(d3));
        System.out.println("with the nop:    " + d1.replaceAll("\\s+", " "));
        System.out.println("without the nop: " + d2.replaceAll("\\s+", " "));
    }
}
