package achates.lift;

import java.nio.file.Files;
import java.nio.file.Path;
import java.util.List;
import org.objectweb.asm.ClassReader;
import org.objectweb.asm.tree.*;
import org.objectweb.asm.tree.analysis.*;

final class Dbg {
    public static void main(String[] a) throws Exception {
        String src = Files.readString(Path.of(a[0]));
        Path dir = System.getenv("COMPILER") != null ? Ecj.compile(a[1], src) : Proto.compile(a[1], src);
        byte[] bytes = Files.readAllBytes(dir.resolve(a[1].replace('.', '/') + ".class"));
        ClassNode cn = new ClassNode();
        new ClassReader(bytes).accept(cn, ClassReader.EXPAND_FRAMES);
        for (MethodNode mn : cn.methods) {
            if (!mn.name.equals(a[2])) continue;
            Frame<BasicValue>[] fr = RefAnalysis.analyze("x", cn, mn);
            for (int i = 0; i < mn.instructions.size(); i++) {
                AbstractInsnNode n = mn.instructions.get(i);
                Frame<BasicValue> f = fr[i];
                StringBuilder sb = new StringBuilder(i + " " + (n.getOpcode() >= 0 ? org.objectweb.asm.util.Printer.OPCODES[n.getOpcode()] : n.getClass().getSimpleName()));
                if (n instanceof FrameNode fn) sb.append(" locals=" + fn.local + " stack=" + fn.stack);
                if (f != null) {
                    sb.append("   L:");
                    for (int k = 0; k < f.getLocals(); k++) sb.append(' ').append(RefAnalysis.kind(f.getLocal(k)));
                    sb.append("  S:");
                    for (int k = 0; k < f.getStackSize(); k++) sb.append(' ').append(RefAnalysis.kind(f.getStack(k)));
                }
                System.out.println(sb);
            }
        }
    }
}
