package achates.lift;

import achates.ir.Ir;
import java.util.List;
import java.util.Map;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.Label;
import org.objectweb.asm.MethodVisitor;
import org.objectweb.asm.Opcodes;

/**
 * The main class of the JVMs that {@link AnalysisChildTest} starts: each scenario is a case that makes the JVM fail, or would if
 * J1 did not hold, so it runs in a JVM of its own (J4, T2-N3). One line per outcome on standard output.
 */
public final class AnalysisChild {
    private AnalysisChild() {}

    /** {@code static int m(int)}: {@code n} times {@code iload_0; lookupswitch default: next}, then {@code return 1}, at version 49. */
    static byte[] defaults(int n) {
        ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_MAXS);
        cw.visit(49, Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER, "p/D", null, "java/lang/Object", null);
        MethodVisitor mv = cw.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "m", "(I)I", null, null);
        mv.visitCode();
        for (int i = 0; i < n; i++) {
            Label next = new Label();
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            mv.visitLookupSwitchInsn(next, new int[0], new Label[0]);
            mv.visitLabel(next);
        }
        mv.visitInsn(Opcodes.ICONST_1);
        mv.visitInsn(Opcodes.IRETURN);
        mv.visitMaxs(0, 0);
        mv.visitEnd();
        cw.visitEnd();
        return cw.toByteArray();
    }

    /** The most switch defaults whose code fits 65,535 bytes (1 byte of iload_0, 9 to 12 of lookupswitch by its padding). */
    static int mostDefaults() {
        int n = 0;
        int pc = 0;
        while (true) {
            int at = pc + 1;
            int size = 1 + (3 - (at % 4)) % 4 + 8;
            if (at + size + 2 > 65_535) {
                return n;
            }
            pc = at + size;
            n++;
        }
    }

    /** {@code static int m()} with {@code locals} locals: {@code n} times {@code nop}, then {@code return 1}. */
    static byte[] slots(int n, int locals) {
        ClassWriter cw = new ClassWriter(0);
        cw.visit(49, Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER, "p/W", null, "java/lang/Object", null);
        MethodVisitor mv = cw.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "m", "()I", null, null);
        mv.visitCode();
        for (int i = 0; i < n; i++) {
            mv.visitInsn(Opcodes.NOP);
        }
        mv.visitInsn(Opcodes.ICONST_1);
        mv.visitInsn(Opcodes.IRETURN);
        mv.visitMaxs(1, locals);
        mv.visitEnd();
        cw.visitEnd();
        return cw.toByteArray();
    }

    /**
     * Round 1 F1: two casts on one path, one on the other, then a merge. The cast's CONSTANT_Class name reaches the analysis
     * before the JVM checks its dimensions; the entry's own descriptor has no array (Dims2f1.java in the reviewer's set).
     */
    static byte[] dimensions(int n) {
        ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_MAXS);
        cw.visit(49, Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER, "p/X", null, "java/lang/Object", null);
        MethodVisitor mv = cw.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "m", "(I)I", null, null);
        mv.visitCode();
        String prefix = "[".repeat(n);
        Label other = new Label();
        Label merge = new Label();
        mv.visitVarInsn(Opcodes.ILOAD, 0);
        mv.visitJumpInsn(Opcodes.IFEQ, other);
        mv.visitInsn(Opcodes.ICONST_1);
        mv.visitIntInsn(Opcodes.NEWARRAY, Opcodes.T_INT);
        mv.visitTypeInsn(Opcodes.CHECKCAST, prefix + "I");
        mv.visitTypeInsn(Opcodes.CHECKCAST, prefix + "J");
        mv.visitVarInsn(Opcodes.ASTORE, 1);
        mv.visitJumpInsn(Opcodes.GOTO, merge);
        mv.visitLabel(other);
        mv.visitInsn(Opcodes.ICONST_1);
        mv.visitIntInsn(Opcodes.NEWARRAY, Opcodes.T_INT);
        mv.visitTypeInsn(Opcodes.CHECKCAST, prefix + "I");
        mv.visitVarInsn(Opcodes.ASTORE, 1);
        mv.visitLabel(merge);
        mv.visitInsn(Opcodes.ICONST_1);
        mv.visitInsn(Opcodes.IRETURN);
        mv.visitMaxs(0, 0);
        mv.visitEnd();
        cw.visitEnd();
        return cw.toByteArray();
    }

    private static String outcome(List<BlockForm.Method> methods) {
        return methods.get(0) instanceof BlockForm.Refused r
                ? "refused " + r.record().reasons().stream().map(Ir.Reason::code).toList() : "lifted";
    }

    public static void main(String[] args) throws Exception {
        switch (args[0]) {
            case "dimensions" -> {
                // -Xmx32m in all three modes: the former per-dimension copies failed under -Xint alone (round 1 F1).
                ClassPath cp = ClassPath.ofClasses(Map.of("p.X", dimensions(6_000)));
                BlockForm.Refused refused = (BlockForm.Refused) Lifter.liftBlocks(cp, List.of("p.X#m(I)I"), Ir.Compiler.assembler).get(0);
                System.out.println("dimensions 6000: " + refused.record().reasons().stream()
                        .map(r -> r.code() + ":" + r.detail().orElseThrow() + "@" + r.at().orElseThrow()).toList());
            }
            case "depth" -> {
                // the lifter's caller is a thread of 256 KiB; its work runs at the base of its own analysis thread (J1)
                int n = mostDefaults();
                ClassPath cp = ClassPath.ofClasses(Map.of("p.D", defaults(n)));
                String[] result = new String[1];
                Thread small = new Thread(null, () -> {
                    try {
                        result[0] = outcome(Lifter.liftBlocks(cp, List.of("p.D#m(I)I"), Ir.Compiler.assembler));
                    } catch (Throwable t) {
                        result[0] = "failure " + t;
                    }
                }, "small-caller", 256L * 1024, false);
                small.start();
                small.join();
                System.out.println("depth " + n + " defaults from a 256 KiB caller: " + result[0]);
            }
            case "oom" -> {
                // run with -Xmx64m: the analysis's frames do not fit, and the JVM's error is the tool's with the method's id (J4)
                ClassPath cp = ClassPath.ofClasses(Map.of("p.W", slots(16_000, 2_000)));
                try {
                    System.out.println("oom: " + outcome(Lifter.liftBlocks(cp, List.of("p.W#m()I"), Ir.Compiler.assembler)));
                } catch (LiftFailure f) {
                    System.out.println("oom: failure internal=" + f.internal() + " id=" + f.methodId() + " cause="
                            + (f.getCause() == null ? null : f.getCause().getClass().getName()));
                }
            }
            case "limit" -> {
                // J7: F1's frames shape one past M_H; the failure and its count under any mode, stack and heap (MeterLimitsTest)
                try {
                    Lifter.liftBlocks(ClassPath.ofClasses(LimitShapes.frames(2_595, 64, 32)), List.of(LimitShapes.framesId(64, 32)),
                            Ir.Compiler.assembler);
                    System.out.println("limit: no failure");
                } catch (LiftFailure f) {
                    System.out.println("limit: failure internal=" + f.internal() + " " + f.getMessage());
                }
            }
            default -> throw new AssertionError(args[0]);
        }
    }
}
