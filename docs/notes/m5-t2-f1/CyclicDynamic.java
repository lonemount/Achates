import achates.ir.Ir;
import achates.lift.ClassPath;
import achates.lift.Lifter;
import java.util.List;
import java.util.Map;
import org.objectweb.asm.ClassReader;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.ConstantDynamic;
import org.objectweb.asm.Handle;
import static org.objectweb.asm.Opcodes.*;

/**
 * J2 audit probe (docs/notes/m5-t2-f1.md, "J2's gap"). Usage: {@code CyclicDynamic acyclic|cycle methods|blocks|jvm}.
 * Each run is its own JVM; no lift follows a VM failure (J4, T2-N3).
 */
public final class CyclicDynamic {
    private static int u2(byte[] b, int p) { return (b[p] & 255) << 8 | b[p + 1] & 255; }
    private static int u4(byte[] b, int p) { return u2(b, p) << 16 | u2(b, p + 2); }
    private static int attributes(byte[] b, int p) {
        int n = u2(b, p); p += 2;
        for (int i = 0; i < n; i++) { p += 6 + u4(b, p + 2); }
        return p;
    }
    private static int members(byte[] b, int p) {
        int n = u2(b, p); p += 2;
        for (int i = 0; i < n; i++) { p = attributes(b, p + 6); }
        return p;
    }
    private static byte[] bytes(boolean cycle) {
        ClassWriter cw = new ClassWriter(0);
        cw.visit(V21, ACC_PUBLIC | ACC_SUPER, "p/Cycle", null, "java/lang/Object", null);
        Handle h = new Handle(H_INVOKESTATIC, "java/lang/invoke/ConstantBootstraps", "explicitCast",
                "(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/Class;Ljava/lang/Object;)Ljava/lang/Object;", false);
        ConstantDynamic d = new ConstantDynamic("value", "I", h, 0);
        int index = cw.newConstantDynamic("value", "I", h, 0);
        var m = cw.visitMethod(ACC_PUBLIC | ACC_STATIC, "f", "()I", null, null);
        m.visitCode(); m.visitLdcInsn(d); m.visitInsn(IRETURN); m.visitMaxs(1, 0); m.visitEnd();
        cw.visitEnd();
        byte[] b = cw.toByteArray();
        if (cycle) {
            ClassReader cr = new ClassReader(b);
            int p = cr.header + 6; p += 2 + 2 * u2(b, p);
            p = members(b, p); p = members(b, p);
            int n = u2(b, p); p += 2;
            for (int i = 0; i < n; i++) {
                if ("BootstrapMethods".equals(cr.readUTF8(p, new char[cr.getMaxStringLength()]))) {
                    int firstArgument = p + 12; // attr header (6), count (2), handle (2), argc (2)
                    if (u2(b, p + 6) != 1 || u2(b, p + 10) != 1) { throw new AssertionError("one bootstrap, one argument"); }
                    b[firstArgument] = (byte) (index >>> 8); b[firstArgument + 1] = (byte) index;
                    return b;
                }
                p += 6 + u4(b, p + 2);
            }
            throw new AssertionError("BootstrapMethods missing");
        }
        return b;
    }
    /** What the pinned JVM does with the same bytes: JVMS 4.4.10 lets the cycle load; 5.4.3.6 fails its resolution. */
    private static void jvm(byte[] b) throws Exception {
        Class<?> c = new ClassLoader(CyclicDynamic.class.getClassLoader()) {
            Class<?> define() { return defineClass("p.Cycle", b, 0, b.length); }
        }.define();
        Class.forName("p.Cycle", true, c.getClassLoader()); // loads, links (verifies) and initializes
        System.out.println("loaded=" + c.getName());
        try {
            System.out.println("result=" + c.getMethod("f").invoke(null));
        } catch (java.lang.reflect.InvocationTargetException e) {
            System.out.println("result=" + e.getCause().getClass().getName());
        }
    }
    public static void main(String[] args) throws Exception {
        boolean cycle = args[0].equals("cycle");
        byte[] b = bytes(cycle);
        ClassPath cp = ClassPath.ofClasses(Map.of("p.Cycle", b));
        System.out.println("mode=" + args[0] + " bytes=" + b.length + " action=" + args[1]);
        if (args[1].equals("jvm")) { jvm(b); return; }
        try {
            if (args[1].equals("methods")) { System.out.println("result=" + Lifter.methods(cp, "p.Cycle")); }
            else { System.out.println("result=" + Lifter.liftBlocks(cp, List.of("p.Cycle#f()I"), Ir.Compiler.assembler)); }
            if (cycle) { throw new AssertionError("cycle unexpectedly completed"); }
        } catch (VirtualMachineError failure) {
            System.out.println("result=" + failure.getClass().getName());
            int count = 0;
            for (StackTraceElement frame : failure.getStackTrace()) {
                if (frame.getClassName().equals("org.objectweb.asm.ClassReader") && count++ < 6) { System.out.println(frame); }
            }
            if (!cycle) { throw failure; }
        }
        // Do not ask the lifter anything after the failure (J4/T2-N3).
    }
}
