package achates.lift;

import static org.objectweb.asm.Opcodes.*;

import java.nio.file.Files;
import java.nio.file.Path;
import java.util.List;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.Label;
import org.objectweb.asm.MethodVisitor;

/** SCRATCH, M2-T1a: hand-assembled shapes (ECJ-style loops, an irreducible graph, unusual stacks at joins). */
final class AsmCases {
    static Path write(java.util.function.Consumer<ClassWriter> body) throws Exception {
        ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_FRAMES | ClassWriter.COMPUTE_MAXS);
        cw.visit(V21, ACC_PUBLIC, "p/A", null, "java/lang/Object", null);
        body.accept(cw);
        cw.visitEnd();
        Path dir = Files.createTempDirectory("m2spec-asm");
        Files.createDirectories(dir.resolve("p"));
        Files.write(dir.resolve("p/A.class"), cw.toByteArray());
        return dir;
    }

    static MethodVisitor m(ClassWriter cw, String name, String desc) {
        MethodVisitor mv = cw.visitMethod(ACC_PUBLIC | ACC_STATIC, name, desc, null, null);
        mv.visitCode();
        return mv;
    }

    static void end(MethodVisitor mv) {
        mv.visitMaxs(0, 0);
        mv.visitEnd();
    }

    static void run(String title, Path dir) throws Exception {
        Proto.Run run = Proto.pipeline(dir, List.of("p.A"), "assembler", null);
        List<String> errs = Proto.check(run.doc, false);
        Proto.Compare c = Proto.compare(dir, List.of("p.A"), run.doc, run.lifted, 3, 300);
        System.out.println("== " + title + ": lifted " + run.lifted.size() + " invalid=" + errs + " runs=" + c.runs + " skipped=" + c.skipped + " mismatches=" + c.mismatches);
        c.problems.forEach(System.out::println);
        if (System.getenv("PRINT") != null) {
            System.out.print(Json.write(run.doc));
        }
    }

    public static void main(String[] args) throws Exception {
        // 1. ECJ-style while: goto test; body; test: if i < n goto body
        run("ecj-while", write(cw -> {
            MethodVisitor mv = m(cw, "f", "(I)I");
            Label body = new Label(), test = new Label();
            mv.visitInsn(ICONST_0); mv.visitVarInsn(ISTORE, 1);
            mv.visitInsn(ICONST_0); mv.visitVarInsn(ISTORE, 2);
            mv.visitJumpInsn(GOTO, test);
            mv.visitLabel(body);
            mv.visitVarInsn(ILOAD, 1); mv.visitVarInsn(ILOAD, 2); mv.visitInsn(IADD); mv.visitVarInsn(ISTORE, 1);
            mv.visitIincInsn(2, 1);
            mv.visitLabel(test);
            mv.visitVarInsn(ILOAD, 2); mv.visitVarInsn(ILOAD, 0); mv.visitJumpInsn(IF_ICMPLT, body);
            mv.visitVarInsn(ILOAD, 1); mv.visitInsn(IRETURN);
            end(mv);
        }));
        // 2. irreducible: two entries into a cycle
        run("irreducible", write(cw -> {
            MethodVisitor mv = m(cw, "g", "(I)I");
            Label l1 = new Label(), l2 = new Label();
            mv.visitVarInsn(ILOAD, 0); mv.visitJumpInsn(IFGT, l2);
            mv.visitLabel(l1);
            mv.visitIincInsn(0, 1);
            mv.visitVarInsn(ILOAD, 0); mv.visitIntInsn(BIPUSH, 10); mv.visitJumpInsn(IF_ICMPLT, l2);
            mv.visitVarInsn(ILOAD, 0); mv.visitInsn(IRETURN);
            mv.visitLabel(l2);
            mv.visitIincInsn(0, 2);
            mv.visitVarInsn(ILOAD, 0); mv.visitIntInsn(BIPUSH, 20); mv.visitJumpInsn(IF_ICMPLT, l1);
            mv.visitVarInsn(ILOAD, 0); mv.visitInsn(IRETURN);
            end(mv);
        }));
        // 3. a loop at block 0 with a Z parameter
        run("zloop", write(cw -> {
            MethodVisitor mv = m(cw, "h", "(ZI)Z");
            Label top = new Label(), out = new Label();
            mv.visitLabel(top);
            mv.visitVarInsn(ILOAD, 0); mv.visitInsn(ICONST_1); mv.visitInsn(IXOR); mv.visitVarInsn(ISTORE, 0);
            mv.visitIincInsn(1, -1);
            mv.visitVarInsn(ILOAD, 1); mv.visitJumpInsn(IFLE, out);
            mv.visitJumpInsn(GOTO, top);
            mv.visitLabel(out);
            mv.visitVarInsn(ILOAD, 0); mv.visitInsn(IRETURN);
            end(mv);
        }));
        // 4. a self loop that never ends is not run; a self loop with a way out
        run("selfloop", write(cw -> {
            MethodVisitor mv = m(cw, "k", "(I)I");
            Label top = new Label(), out = new Label();
            mv.visitLabel(top);
            mv.visitIincInsn(0, 1);
            mv.visitVarInsn(ILOAD, 0); mv.visitIntInsn(BIPUSH, 50); mv.visitJumpInsn(IF_ICMPLT, top);
            mv.visitVarInsn(ILOAD, 0); mv.visitInsn(IRETURN);
            end(mv);
        }));
        // 5. stack at a join: swap and permutation across a block boundary (L3 for the flush)
        run("stack-join", write(cw -> {
            MethodVisitor mv = m(cw, "s", "(II)I");
            Label other = new Label(), join = new Label();
            // push a, b ; branch on a ; one arm swaps, the other does not ; join: isub
            mv.visitVarInsn(ILOAD, 0); mv.visitVarInsn(ILOAD, 1);
            mv.visitVarInsn(ILOAD, 0); mv.visitJumpInsn(IFGT, other);
            mv.visitInsn(SWAP);
            mv.visitJumpInsn(GOTO, join);
            mv.visitLabel(other);
            mv.visitLabel(join);
            mv.visitInsn(ISUB);
            mv.visitInsn(IRETURN);
            end(mv);
        }));
        // 6. stack at a join with a long under an int; dup2 and a conditional
        run("stack-long", write(cw -> {
            MethodVisitor mv = m(cw, "t", "(JI)J");
            Label other = new Label(), join = new Label();
            mv.visitVarInsn(LLOAD, 0);
            mv.visitVarInsn(ILOAD, 2); mv.visitJumpInsn(IFGT, other);
            mv.visitLdcInsn(5L); mv.visitInsn(LADD);
            mv.visitJumpInsn(GOTO, join);
            mv.visitLabel(other);
            mv.visitInsn(DUP2); mv.visitInsn(LMUL);
            mv.visitLabel(join);
            mv.visitInsn(LRETURN);
            end(mv);
        }));
        // 7. unreachable code after a return: refused
        run("unreachable", write(cw -> {
            MethodVisitor mv = m(cw, "u", "(I)I");
            Label dead = new Label();
            mv.visitVarInsn(ILOAD, 0); mv.visitInsn(IRETURN);
            mv.visitLabel(dead);
            mv.visitVarInsn(ILOAD, 0); mv.visitInsn(IRETURN);
            end(mv);
        }));
        // 8. calls: pop of a result, a Z-returning callee, a callee with a Z parameter, a JDK callee
        run("calls", write(cw -> {
            MethodVisitor mv = m(cw, "id", "(I)I");
            mv.visitVarInsn(ILOAD, 0); mv.visitInsn(IRETURN);
            end(mv);
            mv = m(cw, "isPos", "(I)Z");
            Label no = new Label();
            mv.visitVarInsn(ILOAD, 0); mv.visitJumpInsn(IFLE, no);
            mv.visitInsn(ICONST_1); mv.visitInsn(IRETURN);
            mv.visitLabel(no); mv.visitInsn(ICONST_0); mv.visitInsn(IRETURN);
            end(mv);
            mv = m(cw, "zp", "(Z)I");
            mv.visitVarInsn(ILOAD, 0); mv.visitInsn(IRETURN);
            end(mv);
            mv = m(cw, "c1", "(I)I");
            mv.visitVarInsn(ILOAD, 0); mv.visitMethodInsn(INVOKESTATIC, "p/A", "id", "(I)I", false); mv.visitInsn(POP);
            mv.visitVarInsn(ILOAD, 0); mv.visitMethodInsn(INVOKESTATIC, "p/A", "isPos", "(I)Z", false);
            mv.visitVarInsn(ILOAD, 0); mv.visitMethodInsn(INVOKESTATIC, "p/A", "id", "(I)I", false);
            mv.visitInsn(IADD); mv.visitInsn(IRETURN);
            end(mv);
            mv = m(cw, "c2", "(I)I");
            mv.visitVarInsn(ILOAD, 0); mv.visitMethodInsn(INVOKESTATIC, "p/A", "zp", "(Z)I", false); mv.visitInsn(IRETURN);
            end(mv);
            mv = m(cw, "c3", "(I)I");
            mv.visitVarInsn(ILOAD, 0); mv.visitMethodInsn(INVOKESTATIC, "java/lang/Math", "abs", "(I)I", false); mv.visitInsn(IRETURN);
            end(mv);
            mv = m(cw, "c4", "(I)I");
            mv.visitVarInsn(ILOAD, 0); mv.visitMethodInsn(INVOKESTATIC, "p/A", "c3", "(I)I", false); mv.visitInsn(IRETURN);
            end(mv);
        }));
    }
}
