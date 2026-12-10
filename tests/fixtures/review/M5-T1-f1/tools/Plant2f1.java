package review;

import java.io.InputStream;
import java.nio.file.Files;
import java.nio.file.Path;
import org.objectweb.asm.ClassReader;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.Opcodes;
import org.objectweb.asm.tree.AbstractInsnNode;
import org.objectweb.asm.tree.ClassNode;
import org.objectweb.asm.tree.FieldNode;
import org.objectweb.asm.tree.InsnNode;
import org.objectweb.asm.tree.LdcInsnNode;
import org.objectweb.asm.tree.MethodNode;
import org.objectweb.asm.tree.TypeInsnNode;

/**
 * M5-T1-f1, reviewer step 2, round 2: plants of the product's link, for the power of tools/Form2f1.java (run.sh --deep). Reads the
 * installed {@code achates/lift/JvmVerifier.class} (the class path's), changes it by one plant, and writes the class to
 * {@code <out>/achates/lift/JvmVerifier.class}, which run.sh puts before the install on a class path. Usage:
 * {@code java review.Plant2f1 <plant> <out>}. The plants:
 * <ul>
 *   <li>{@code legal-name}: the form looks up {@code achatesLink}, a name a class file can declare. G0's fourth check then finds
 *       that the JVM defines a class that declares it, so every link G6 does not decide is the tool's;
 *   <li>{@code legal-name-unchecked}: the same, with the fourth check returning no problem. Then a declaration decides the answer,
 *       as getClass did in F1: an instance {@code achatesLink()V} ends the lookup with IncompatibleClassChangeError (not linked), a
 *       static one is found (a normal return, the tool's);
 *   <li>{@code one-reading}: the link's answers read by kind alone, as before step 2a ("ReflectiveOperationException over a
 *       LinkageError" for no), with no reading of the NoSuchMethodException pair: every link the JVM makes ends as not linked, and
 *       G0's sound canary with it.
 * </ul>
 * No marker: nothing here is a fixture of the product.
 */
public final class Plant2f1 {
    public static void main(String[] args) throws Exception {
        String plant = args[0];
        Path out = Path.of(args[1]);
        byte[] bytes;
        try (InputStream in = ClassLoader.getSystemResourceAsStream("achates/lift/JvmVerifier.class")) {
            bytes = in.readAllBytes();
        }
        ClassNode cn = new ClassNode();
        new ClassReader(bytes).accept(cn, 0);
        int changed = 0;
        switch (plant) {
            case "legal-name" -> changed += rename(cn);
            case "legal-name-unchecked" -> {
                changed += rename(cn);
                // since M5-F3b-f3 (5bd6a34b) G0 calls measureLinkNameProblem(); measureLinkName() only wraps it
                MethodNode m = method(cn, "measureLinkNameProblem");
                m.instructions.clear();
                m.tryCatchBlocks.clear();
                m.localVariables = null;
                m.instructions.add(new InsnNode(Opcodes.ACONST_NULL));
                m.instructions.add(new InsnNode(Opcodes.ARETURN));
                m.maxStack = 1;
                m.maxLocals = 0;
                changed++;
            }
            case "one-reading" -> {
                for (AbstractInsnNode i : method(cn, "classify").instructions) {
                    if (i instanceof TypeInsnNode t && t.getOpcode() == Opcodes.INSTANCEOF) {
                        if (t.desc.equals("java/lang/NoSuchMethodException")) { t.desc = "java/lang/NoSuchFieldException"; changed++; }
                        else if (t.desc.equals("java/lang/IllegalAccessException")) { t.desc = "java/lang/ReflectiveOperationException"; changed++; }
                    }
                }
            }
            default -> throw new IllegalArgumentException("no plant " + plant);
        }
        if (changed == 0) {
            throw new IllegalStateException("plant " + plant + " changed nothing: the product's JvmVerifier moved");
        }
        ClassWriter cw = new ClassWriter(0);
        cn.accept(cw);
        Path f = out.resolve("achates/lift/JvmVerifier.class");
        Files.createDirectories(f.getParent());
        Files.write(f, cw.toByteArray());
        System.out.println("plant " + plant + ": " + changed + " change(s) to achates.lift.JvmVerifier");
    }

    static int rename(ClassNode cn) {
        int n = 0;
        for (FieldNode f : cn.fields) {
            if ("achates;link".equals(f.value)) { f.value = "achatesLink"; n++; }
        }
        for (MethodNode m : cn.methods) {
            for (AbstractInsnNode i : m.instructions) {
                if (i instanceof LdcInsnNode l && "achates;link".equals(l.cst)) { l.cst = "achatesLink"; n++; }
            }
        }
        return n;
    }

    static MethodNode method(ClassNode cn, String name) {
        return cn.methods.stream().filter(m -> m.name.equals(name)).findFirst()
                .orElseThrow(() -> new IllegalStateException("no method " + name + " in achates.lift.JvmVerifier"));
    }
}
