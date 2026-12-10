import java.nio.file.*;
import java.util.zip.*;
import org.objectweb.asm.*;
import org.objectweb.asm.tree.*;

/** The pinned jar plus sun/misc/ReviewFresh (static m()V returns), with kotlin/UnsignedKt.uintCompare(II)I prefixed by a call to it. */
public class PlantO5 {
    public static void main(String[] a) throws Exception {
        Path in = Path.of(a[0]), out = Path.of(a[1]);
        try (ZipInputStream zin = new ZipInputStream(Files.newInputStream(in));
             ZipOutputStream zout = new ZipOutputStream(Files.newOutputStream(out))) {
            for (ZipEntry e; (e = zin.getNextEntry()) != null; ) {
                byte[] b = zin.readAllBytes();
                if (e.getName().equals("kotlin/UnsignedKt.class")) {
                    ClassNode cn = new ClassNode();
                    new ClassReader(b).accept(cn, 0);
                    for (MethodNode m : cn.methods) if (m.name.equals("uintCompare") && m.desc.equals("(II)I")) {
                        m.instructions.insert(new MethodInsnNode(Opcodes.INVOKESTATIC, "sun/misc/ReviewFresh", "m", "()V", false));
                    }
                    ClassWriter cw = new ClassWriter(0);
                    cn.accept(cw);
                    b = cw.toByteArray();
                }
                zout.putNextEntry(new ZipEntry(e.getName()));
                zout.write(b);
                zout.closeEntry();
            }
            ClassWriter cw = new ClassWriter(0);
            cw.visit(Opcodes.V1_8, Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER, "sun/misc/ReviewFresh", null, "java/lang/Object", null);
            MethodVisitor mv = cw.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "m", "()V", null, null);
            mv.visitCode(); mv.visitInsn(Opcodes.RETURN); mv.visitMaxs(0, 0); mv.visitEnd();
            cw.visitEnd();
            zout.putNextEntry(new ZipEntry("sun/misc/ReviewFresh.class"));
            zout.write(cw.toByteArray());
            zout.closeEntry();
        }
    }
}
