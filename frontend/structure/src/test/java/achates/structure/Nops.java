package achates.structure;

import java.util.LinkedHashMap;
import java.util.Map;
import java.util.Set;
import java.util.TreeSet;
import org.objectweb.asm.ClassReader;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.Opcodes;
import org.objectweb.asm.tree.AbstractInsnNode;
import org.objectweb.asm.tree.ClassNode;
import org.objectweb.asm.tree.MethodNode;

/**
 * The same classes with every {@code nop} taken out of the code (M2-T2b, {@code docs/ir-spec.md} L21; the helper of
 * {@code frontend/lift}'s tests): ASM's tree keeps the labels, the line numbers and the local variable table where they are and
 * computes the frames again, so the jump targets and the lines are the original's. L21 says that the structured method of such a
 * class is the original's: the same body, locals and lines.
 */
final class Nops {
    private Nops() {}

    /** The classes with no {@code nop} in any method. */
    static Map<String, byte[]> strip(Map<String, byte[]> classes) {
        Map<String, byte[]> out = new LinkedHashMap<>();
        for (Map.Entry<String, byte[]> e : classes.entrySet()) {
            ClassNode cn = new ClassNode();
            new ClassReader(e.getValue()).accept(cn, ClassReader.SKIP_FRAMES);
            for (MethodNode mn : cn.methods) {
                for (AbstractInsnNode insn : mn.instructions.toArray()) {
                    if (insn.getOpcode() == Opcodes.NOP) {
                        mn.instructions.remove(insn);
                    }
                }
            }
            ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_FRAMES) {
                @Override
                protected String getCommonSuperClass(String a, String b) {
                    return "java/lang/Object"; // the methods here hold ints and longs: no join of two classes is computed
                }
            };
            cn.accept(cw);
            out.put(e.getKey(), cw.toByteArray());
        }
        return out;
    }

    /** {@link #strip(Map)} for the classes of one compiler. */
    static Pipeline.Built strip(Pipeline.Built built) {
        Map<String, byte[]> classes = strip(built.classes());
        return new Pipeline.Built(built.name(), built.compiler(), classes, Compile.classPath(built.name(), classes));
    }

    /** The ids ({@code binary.Name#name(desc)ret}) of the methods that hold a {@code nop}. */
    static Set<String> withNops(Map<String, byte[]> classes) {
        Set<String> out = new TreeSet<>();
        for (Map.Entry<String, byte[]> e : classes.entrySet()) {
            ClassNode cn = new ClassNode();
            new ClassReader(e.getValue()).accept(cn, ClassReader.SKIP_FRAMES);
            for (MethodNode mn : cn.methods) {
                for (AbstractInsnNode insn : mn.instructions) {
                    if (insn.getOpcode() == Opcodes.NOP) {
                        out.add(e.getKey() + "#" + mn.name + mn.desc);
                        break;
                    }
                }
            }
        }
        return out;
    }
}
