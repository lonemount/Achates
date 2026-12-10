import java.nio.file.*;
import java.util.*;
import java.util.zip.*;
import org.objectweb.asm.*;
import org.objectweb.asm.tree.*;

/** Copies the pinned jar with kotlin/UnsignedKt.uintCompare(II)I prefixed by a call into jdk.incubator.vector (exported, not resolved by default). */
public class PlantO4 {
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
                        InsnList pre = new InsnList();
                        pre.add(new MethodInsnNode(Opcodes.INVOKESTATIC, "jdk/incubator/vector/VectorShape", "preferredShape",
                                "()Ljdk/incubator/vector/VectorShape;", false));
                        pre.add(new InsnNode(Opcodes.POP));
                        m.instructions.insert(pre);
                        m.maxStack = Math.max(m.maxStack, 1);
                    }
                    ClassWriter cw = new ClassWriter(0);
                    cn.accept(cw);
                    b = cw.toByteArray();
                }
                zout.putNextEntry(new ZipEntry(e.getName()));
                zout.write(b);
                zout.closeEntry();
            }
        }
    }
}
