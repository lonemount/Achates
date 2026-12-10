package achates.lift;

import static org.objectweb.asm.Opcodes.*;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import org.objectweb.asm.ClassReader;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.Handle;
import org.objectweb.asm.Label;
import org.objectweb.asm.MethodVisitor;
import org.objectweb.asm.Type;
import org.objectweb.asm.tree.ClassNode;
import org.objectweb.asm.tree.MethodNode;
import org.objectweb.asm.util.Printer;

/**
 * SCRATCH, M3-T1a (second reading): the scan of section 7 (steps 1 and 2) swept over every opcode, with the operands that change the
 * verdict (the types of ldc, the atype of newarray, the dims of multianewarray, the callee of invokestatic, the class of the Kotlin
 * functions). The methods are NOT verifiable (one instruction and a return): only the reasons and the calls are compared, between
 * BlockLifter.ownReasons and Lift2.ownReasons, so no analysis runs. {@code Lift2Scan}.
 */
final class Lift2Scan {
    static final Handle BSM = new Handle(H_INVOKESTATIC, "p/A", "bsm", "(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/MethodType;)Ljava/lang/invoke/CallSite;", false);
    static final String INTR = "kotlin/jvm/internal/Intrinsics";

    interface Body {
        void emit(MethodVisitor mv, Label end);
    }

    static final class Case {
        final String name;
        final Body body;

        Case(String name, Body body) {
            this.name = name;
            this.body = body;
        }
    }

    static List<Case> cases() {
        List<Case> cs = new ArrayList<>();
        for (int op = 0; op < Printer.OPCODES.length; op++) {
            String mn = Printer.OPCODES[op];
            if (mn == null || mn.isEmpty()) {
                continue;
            }
            final int o = op;
            String nm = "op_" + mn.toLowerCase();
            if (o == LDC || o == TABLESWITCH || o == LOOKUPSWITCH || o == NEWARRAY || o == MULTIANEWARRAY || o == INVOKEDYNAMIC || o == 196 || o == INVOKESTATIC) {
                continue; // below, with their variants
            }
            if (o >= ILOAD && o <= ALOAD || o >= ISTORE && o <= ASTORE || o == RET) {
                cs.add(new Case(nm, (mv, end) -> mv.visitVarInsn(o, 1)));
            } else if (o == BIPUSH || o == SIPUSH) {
                cs.add(new Case(nm, (mv, end) -> mv.visitIntInsn(o, 5)));
            } else if (o == IINC) {
                cs.add(new Case(nm, (mv, end) -> mv.visitIincInsn(1, 1)));
            } else if (o >= IFEQ && o <= JSR || o == IFNULL || o == IFNONNULL) {
                cs.add(new Case(nm, (mv, end) -> mv.visitJumpInsn(o, end)));
            } else if (o >= GETSTATIC && o <= PUTFIELD) {
                cs.add(new Case(nm, (mv, end) -> mv.visitFieldInsn(o, "p/A", "f", "I")));
            } else if (o == INVOKEVIRTUAL || o == INVOKESPECIAL || o == INVOKEINTERFACE) {
                cs.add(new Case(nm, (mv, end) -> mv.visitMethodInsn(o, "p/A", "m", "(I)I", o == INVOKEINTERFACE)));
            } else if (o == NEW || o == ANEWARRAY || o == CHECKCAST || o == INSTANCEOF) {
                cs.add(new Case(nm, (mv, end) -> mv.visitTypeInsn(o, o == ANEWARRAY ? "java/lang/String" : "p/A")));
            } else {
                cs.add(new Case(nm, (mv, end) -> mv.visitInsn(o)));
            }
        }
        // ldc variants
        Object[] ldcs = {1, 1L, 1.5f, 2.5d, "text", Type.getObjectType("p/A"), Type.getType("[I"), Type.getMethodType("()V"), BSM, 70000, 5000000000L};
        for (int i = 0; i < ldcs.length; i++) {
            final Object c = ldcs[i];
            cs.add(new Case("ldc_" + i, (mv, end) -> mv.visitLdcInsn(c)));
        }
        cs.add(new Case("ldc_string_pop", (mv, end) -> {
            mv.visitLdcInsn("text");
            mv.visitInsn(POP);
        }));
        // the text constant of L29, next to each form of call
        String[][] intr = {{"checkNotNullParameter", "(Ljava/lang/Object;Ljava/lang/String;)V"}, {"checkNotNullExpressionValue", "(Ljava/lang/Object;Ljava/lang/String;)V"},
            {"checkNotNull", "(Ljava/lang/Object;)V"}, {"checkNotNullParameter", "(Ljava/lang/String;Ljava/lang/String;)V"}, {"checkNotNull", "(Ljava/lang/Object;Ljava/lang/String;)V"},
            {"areEqual", "(Ljava/lang/Object;Ljava/lang/Object;)Z"}, {"checkNotNullParameter", "(Ljava/lang/Object;)V"}, {"throwNpe", "()V"}};
        for (int i = 0; i < intr.length; i++) {
            final String[] f = intr[i];
            cs.add(new Case("intr_" + i, (mv, end) -> mv.visitMethodInsn(INVOKESTATIC, INTR, f[0], f[1], false)));
            cs.add(new Case("intr_ldc_" + i, (mv, end) -> {
                mv.visitLdcInsn("x");
                mv.visitMethodInsn(INVOKESTATIC, INTR, f[0], f[1], false);
            }));
            cs.add(new Case("intr_ldc_nop_" + i, (mv, end) -> {
                mv.visitLdcInsn("x");
                mv.visitInsn(NOP);
                mv.visitMethodInsn(INVOKESTATIC, INTR, f[0], f[1], false);
            }));
            cs.add(new Case("intr_ldc_leader_" + i, (mv, end) -> {
                Label l = new Label();
                mv.visitLdcInsn("x");
                mv.visitJumpInsn(GOTO, l);
                mv.visitLabel(l);
                mv.visitMethodInsn(INVOKESTATIC, INTR, f[0], f[1], false);
            }));
            cs.add(new Case("intr_ldc_ldc_" + i, (mv, end) -> {
                mv.visitLdcInsn("x");
                mv.visitLdcInsn("y");
                mv.visitMethodInsn(INVOKESTATIC, INTR, f[0], f[1], false);
            }));
        }
        cs.add(new Case("intr_ldc_other_owner", (mv, end) -> {
            mv.visitLdcInsn("x");
            mv.visitMethodInsn(INVOKESTATIC, "p/Intrinsics", "checkNotNullParameter", "(Ljava/lang/Object;Ljava/lang/String;)V", false);
        }));
        // switches
        cs.add(new Case("tableswitch", (mv, end) -> mv.visitTableSwitchInsn(0, 2, end, end, end, end)));
        cs.add(new Case("lookupswitch", (mv, end) -> mv.visitLookupSwitchInsn(end, new int[] {1, 5}, new Label[] {end, end})));
        // newarray
        for (int at = T_BOOLEAN; at <= T_LONG; at++) {
            final int a = at;
            cs.add(new Case("newarray_" + at, (mv, end) -> mv.visitIntInsn(NEWARRAY, a)));
        }
        // multianewarray
        String[][] ma = {{"[[I", "2"}, {"[[I", "1"}, {"[[[I", "2"}, {"[[[I", "3"}, {"[[F", "2"}, {"[[F", "1"}, {"[[D", "2"}, {"[[Ljava/lang/String;", "2"}, {"[[Ljava/lang/String;", "1"},
            {"[I", "1"}, {"[[Z", "2"}, {"[[[[J", "4"}, {"[[[[J", "3"}};
        for (int i = 0; i < ma.length; i++) {
            final String[] m = ma[i];
            cs.add(new Case("multi_" + i, (mv, end) -> mv.visitMultiANewArrayInsn(m[0], Integer.parseInt(m[1]))));
        }
        cs.add(new Case("indy", (mv, end) -> mv.visitInvokeDynamicInsn("n", "()V", BSM)));
        // wide
        cs.add(new Case("wide_iload", (mv, end) -> mv.visitVarInsn(ILOAD, 300)));
        cs.add(new Case("wide_astore", (mv, end) -> mv.visitVarInsn(ASTORE, 300)));
        cs.add(new Case("wide_iinc", (mv, end) -> mv.visitIincInsn(300, 1000)));
        cs.add(new Case("wide_fload", (mv, end) -> mv.visitVarInsn(FLOAD, 300)));
        // invokestatic: the callee
        String[][] calls = {{"p/A", "m", "(I)I"}, {"p/A", "m", "(Z)I"}, {"p/A", "m", "(IZ)V"}, {"p/A", "m", "(J)J"}, {"p/A", "m", "([I)V"}, {"p/A", "m", "(F)F"}, {"p/A", "m", "()V"},
            {"p/A", "<init>", "()V"}, {"p/A", "<clinit>", "()V"}, {"p/A", "a b", "()V"}, {"p/A", "m;", "()V"}, {"p/A", "a#b", "()V"}, {"p/A", "m\u0001", "()V"}, {"java/lang/Math", "abs", "(I)I"},
            {"p/A", "m", "(B)S"}, {"p/A", "m", "()Z"}, {"p/A", "m", "()Ljava/lang/String;"}, {"p/A", "x>y", "()V"}, {"p/A", "<x>", "()V"}, {"p/a b", "m", "()V"}, {"p/A", "m", "(Ljava/lang/Object;)V"}};
        for (int i = 0; i < calls.length; i++) {
            final String[] c = calls[i];
            cs.add(new Case("call_" + i, (mv, end) -> mv.visitMethodInsn(INVOKESTATIC, c[0], c[1], c[2], false)));
        }
        // dead code
        cs.add(new Case("dead_after_return", (mv, end) -> {
            mv.visitInsn(RETURN);
            mv.visitInsn(NOP);
        }));
        cs.add(new Case("dead_iadd", (mv, end) -> {
            mv.visitInsn(RETURN);
            mv.visitInsn(IADD);
            mv.visitInsn(IADD);
        }));
        cs.add(new Case("dead_and_float", (mv, end) -> {
            mv.visitInsn(RETURN);
            mv.visitInsn(FADD);
        }));
        cs.add(new Case("dead_after_goto", (mv, end) -> {
            mv.visitJumpInsn(GOTO, end);
            mv.visitInsn(ICONST_0);
            mv.visitInsn(POP);
        }));
        cs.add(new Case("dead_nop_then_live", (mv, end) -> {
            Label l = new Label();
            mv.visitJumpInsn(GOTO, l);
            mv.visitInsn(NOP);
            mv.visitLabel(l);
            mv.visitInsn(NOP);
        }));
        return cs;
    }

    static byte[] classOf(java.util.function.Consumer<ClassWriter> add) {
        ClassWriter cw = new ClassWriter(0);
        cw.visit(V1_8, ACC_PUBLIC, "p/A", null, "java/lang/Object", null);
        add.accept(cw);
        cw.visitEnd();
        return cw.toByteArray();
    }

    static int same, differ, total;

    static void compareClass(String label, byte[] bytes) throws Exception {
        ClassNode cn = new ClassNode();
        try {
            new ClassReader(bytes).accept(cn, ClassReader.EXPAND_FRAMES);
        } catch (RuntimeException e) {
            System.out.println("UNPARSEABLE " + label + ": " + e);
            return;
        }
        Map<String, ClassNode> cp = new HashMap<>();
        cp.put(cn.name, cn);
        for (MethodNode mn : cn.methods) {
            total++;
            String id = "p.A#" + mn.name + mn.desc;
            Code code;
            try {
                code = Code.read(id, bytes, mn);
            } catch (LiftFailure e) {
                System.out.println("LiftFailure (plumbing) " + label + ": " + e.getMessage());
                continue;
            }
            List<BlockLifter.Call> c1 = new ArrayList<>();
            List<BlockLifter.Call> c2 = new ArrayList<>();
            List<BlockLifter.Reason> r1 = BlockLifter.ownReasons(cn, mn, code, c1);
            List<BlockLifter.Reason> r2 = Lift2.ownReasons(cn, mn, code, c2, cp);
            boolean callsSame = c1.size() == c2.size();
            for (int i = 0; callsSame && i < c1.size(); i++) {
                BlockLifter.Call x = c1.get(i);
                BlockLifter.Call y = c2.get(i);
                callsSame = x.target().equals(y.target()) && x.at() == y.at() && x.line() == y.line() && x.zParam() == y.zParam() && x.idFits() == y.idFits();
            }
            if (r1.equals(r2) && callsSame) {
                same++;
            } else {
                differ++;
                System.out.println("DIFF " + label + " " + mn.name + mn.desc);
                System.out.println("   author: " + r1 + (callsSame ? "" : " calls " + c1));
                System.out.println("   mine:   " + r2 + (callsSame ? "" : " calls " + c2));
            }
        }
    }

    public static void main(String[] args) throws Exception {
        for (Case c : cases()) {
            compareClass(c.name, classOf(cw -> {
                MethodVisitor mv = cw.visitMethod(ACC_PUBLIC | ACC_STATIC, "m", "()V", null, null);
                mv.visitCode();
                Label end = new Label();
                c.body.emit(mv, end);
                mv.visitLabel(end);
                mv.visitInsn(RETURN);
                mv.visitMaxs(10, 400);
                mv.visitEnd();
            }));
        }
        String[] sigs = {"(I)I", "(Z)V", "(F)I", "(D)V", "([F)I", "([[D)I", "(Ljava/lang/String;)I", "([Ljava/lang/String;)I", "(II)[[Ljava/lang/Object;", "()V", "(BSC)V", "([[[Z)[B", "()F",
            "()Ljava/lang/Object;", "(FD[F)D", "(JZ[[Z)[[D", "(Ljava/lang/Object;Ljava/lang/String;)V"};
        for (int i = 0; i < sigs.length; i++) {
            final String sg = sigs[i];
            compareClass("sig" + i, classOf(cw -> {
                MethodVisitor mv = cw.visitMethod(ACC_PUBLIC | ACC_STATIC, "m", sg, null, null);
                mv.visitCode();
                mv.visitInsn(RETURN);
                mv.visitMaxs(10, 10);
                mv.visitEnd();
            }));
        }
        for (int flags : new int[] {ACC_SYNCHRONIZED, 0}) {
            final int fl = flags;
            compareClass(flags == 0 ? "handler" : "sync", classOf(cw -> {
                MethodVisitor mv = cw.visitMethod(ACC_PUBLIC | ACC_STATIC | fl, "m", "()V", null, null);
                mv.visitCode();
                Label a = new Label(), b = new Label(), h = new Label();
                mv.visitLabel(a);
                mv.visitInsn(NOP);
                mv.visitLabel(b);
                mv.visitInsn(RETURN);
                mv.visitLabel(h);
                mv.visitInsn(POP);
                mv.visitInsn(RETURN);
                if (fl == 0) {
                    mv.visitTryCatchBlock(a, b, h, "java/lang/Exception");
                }
                mv.visitMaxs(10, 10);
                mv.visitEnd();
            }));
        }
        compareClass("instance", classOf(cw -> {
            MethodVisitor mv = cw.visitMethod(ACC_PUBLIC, "m", "(I)V", null, null);
            mv.visitCode();
            mv.visitInsn(RETURN);
            mv.visitMaxs(10, 10);
            mv.visitEnd();
        }));
        System.out.println("methods " + total + " same " + same + " differ " + differ);
    }
}
