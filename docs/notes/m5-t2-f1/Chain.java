package achates.lift;

import achates.ir.Ir;
import java.util.List;
import java.util.Map;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.MethodVisitor;
import static org.objectweb.asm.Opcodes.*;

public final class Chain {
    static byte[] chain(int depth) {
        ClassWriter cw = new ClassWriter(0);
        cw.visit(49, ACC_PUBLIC | ACC_SUPER, "p/K", null, "java/lang/Object", null);
        for (int i = 0; i < depth; i++) {
            MethodVisitor m = cw.visitMethod(ACC_PUBLIC | ACC_STATIC, "m" + i, "()I", null, null);
            m.visitCode();
            if (i < depth - 1) { m.visitMethodInsn(INVOKESTATIC, "p/K", "m" + (i + 1), "()I", false); } else { m.visitInsn(ICONST_1); }
            m.visitInsn(IRETURN); m.visitMaxs(1, 0); m.visitEnd();
        }
        cw.visitEnd();
        return cw.toByteArray();
    }
    public static void main(String[] args) throws Exception {
        for (String a : args) {
            int d = Integer.parseInt(a);
            ClassPath cp = ClassPath.ofClasses(Map.of("p.K", chain(d)));
            long t0 = System.nanoTime();
            List<BlockForm.Method> out = Lifter.liftBlocks(cp, List.of("p.K#m0()I"), Ir.Compiler.assembler, true);
            System.out.printf("%d: %d methods, %.1f s%n", d, out.size(), (System.nanoTime() - t0) / 1e9);
        }
    }
}
