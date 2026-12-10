package review;

import java.nio.file.Path;
import java.util.LinkedHashMap;
import java.util.Map;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.Label;
import org.objectweb.asm.MethodVisitor;
import org.objectweb.asm.Opcodes;

/**
 * Round 2 of review/C1-N1 (docs/reviews/C1-N1.md): F3's repair read by construction. Each class is written with the pinned ASM (frames by
 * COMPUTE_FRAMES, major 52) and then linked, initialized and, for ()V, constructed on the pinned JVM, so every derivation below reads code
 * that verifies (L12). The receiver of java/lang/Object.<init>()V is `load this` exactly when the entry that the call pops is the one an
 * `aload_0` of the same block pushed, as the stack instructions move entries by JVMS 6.5's forms (L2, L30, L33); an entry carried into
 * the block is `load s_i` (L15), never `load this`, also when the value is the uninitialized `this`.
 * Usage: Probes2 <out dir>   (writes the directories f3w, f3k, f3h, f3n, f4 and f4c)
 */
public final class Probes2 {
    interface Body { void write(MethodVisitor mv); }

    public static void main(String[] args) throws Exception {
        Path out = Path.of(args[0]);
        // f3w: entries of two words (a long) carried in or made in the block, `this` moved by the category forms of dup_x2, dup2_x1,
        // dup2_x2 and pop2 that L2 takes from the analysis, and by non-stack instructions that pop a long (lshl, putfield of a J, ladd, lcmp,
        // a call (JI)J). All lifted. Run with --closure: WInvoke's h(JI)J is a callee (lifted).
        Map<String, byte[]> w = new LinkedHashMap<>();
        w.put("p/WDupX2L", carried("p/WDupX2L", "J", mv -> {      // [J, this] dup_x2 (form 2) [this, J, this]; pop; pop2: [this]
            aload0(mv); op(mv, Opcodes.DUP_X2); op(mv, Opcodes.POP); op(mv, Opcodes.POP2); superCall(mv); }));
        w.put("p/WDup2X1", carried("p/WDup2X1", "I", mv -> {      // [I, this, 1] dup2_x1 (form 1) [this, 1, I, this, 1]; pop2; pop2
            aload0(mv); op(mv, Opcodes.ICONST_1); op(mv, Opcodes.DUP2_X1); op(mv, Opcodes.POP2); op(mv, Opcodes.POP2); superCall(mv); }));
        w.put("p/WDup2X2a", carried("p/WDup2X2a", "J", mv -> {    // [J, this, this] dup2_x2 (form 3) [this, this, J, this, this];
            aload0(mv); aload0(mv); op(mv, Opcodes.DUP2_X2); op(mv, Opcodes.POP2); op(mv, Opcodes.POP2); superCall(mv);  // pop2; pop2;
            op(mv, Opcodes.POP); }));                                                                                    // the call; pop
        w.put("p/WDup2X2b", carried("p/WDup2X2b", "II", mv -> {   // [I, I, this, 1] dup2_x2 (form 1) [this, 1, I, I, this, 1];
            aload0(mv); op(mv, Opcodes.ICONST_1); op(mv, Opcodes.DUP2_X2); op(mv, Opcodes.POP2); op(mv, Opcodes.POP2);  // pop2; pop2;
            op(mv, Opcodes.POP); superCall(mv); }));                                                                    // pop: [this]
        w.put("p/WDup2X2c", carried("p/WDup2X2c", "I", mv -> {    // [I, this, J] dup2_x2 (form 2) [J, I, this, J]; pop2; the call;
            aload0(mv); op(mv, Opcodes.LCONST_0); op(mv, Opcodes.DUP2_X2); op(mv, Opcodes.POP2); superCall(mv);         // pop; pop2
            op(mv, Opcodes.POP); op(mv, Opcodes.POP2); }));
        w.put("p/WPop2", carried("p/WPop2", "I", mv -> {          // [I, this] dup_x1 [this, I, this]; pop2 (form 1): [this]
            aload0(mv); op(mv, Opcodes.DUP_X1); op(mv, Opcodes.POP2); superCall(mv); }));
        w.put("p/WLshl", carried("p/WLshl", "J", mv -> {          // [this, J] after dup_x2 and pop; iconst_1; lshl [this, J]; pop2
            aload0(mv); op(mv, Opcodes.DUP_X2); op(mv, Opcodes.POP); op(mv, Opcodes.ICONST_1); op(mv, Opcodes.LSHL);
            op(mv, Opcodes.POP2); superCall(mv); }));
        w.put("p/WPutJ", carried("p/WPutJ", "J", mv -> {          // [this, J] after dup_x2 (form 2) and pop; aload_0; lconst_1;
            aload0(mv); op(mv, Opcodes.DUP_X2); op(mv, Opcodes.POP); aload0(mv); op(mv, Opcodes.LCONST_1);              // putfield y:J
            mv.visitFieldInsn(Opcodes.PUTFIELD, "p/WPutJ", "y", "J"); op(mv, Opcodes.POP2); superCall(mv); }));        // [this, J]; pop2
        w.put("p/WLadd", carried("p/WLadd", "J", mv -> {          // [this, J] as WPutJ; lconst_1; ladd [this, J]; pop2: [this]
            aload0(mv); op(mv, Opcodes.DUP_X2); op(mv, Opcodes.POP); op(mv, Opcodes.LCONST_1); op(mv, Opcodes.LADD);
            op(mv, Opcodes.POP2); superCall(mv); }));
        w.put("p/WLcmp", carried("p/WLcmp", "J", mv -> {          // [this, J] as WPutJ; lconst_1; lcmp [this, I]; pop: [this]
            aload0(mv); op(mv, Opcodes.DUP_X2); op(mv, Opcodes.POP); op(mv, Opcodes.LCONST_1); op(mv, Opcodes.LCMP);
            op(mv, Opcodes.POP); superCall(mv); }));
        w.put("p/WInvoke", carried("p/WInvoke", "IJ", mv -> {     // [I, this, J] after dup_x2 (form 2) and pop; iconst_1; h(JI)J
            aload0(mv); op(mv, Opcodes.DUP_X2); op(mv, Opcodes.POP); op(mv, Opcodes.ICONST_1);                         // [I, this, J];
            mv.visitMethodInsn(Opcodes.INVOKESTATIC, "p/WInvoke", "h", "(JI)J", false); op(mv, Opcodes.POP2);          // pop2; the
            superCall(mv); op(mv, Opcodes.POP); }));                                                                    // call; pop
        write(out.resolve("f3w"), w);
        // f3k: the carried value is the uninitialized `this` (L15: `load s_i`) beside a fresh `aload_0`; the call takes the carried entry,
        // so the text gives UNKNOWN_EXTERNAL:java.lang.Object#<init>()V at the call (L33's case of a receiver that is not `this`). A
        // repair that kept a proof for a word it cannot see would lift these. Offsets: block 0 is `aload_0` (and `iconst_0`) and `goto`.
        Map<String, byte[]> k = new LinkedHashMap<>();
        k.put("p/KCarried", carried("p/KCarried", "T", mv -> superCall(mv)));                                      // call 4
        k.put("p/KSwap", carried("p/KSwap", "T", mv -> {                                                           // swap 5, call 6
            aload0(mv); op(mv, Opcodes.SWAP); superCall(mv); op(mv, Opcodes.POP); }));
        k.put("p/KDupX1", carried("p/KDupX1", "T", mv -> {                                                         // call 7
            aload0(mv); op(mv, Opcodes.DUP_X1); op(mv, Opcodes.POP); superCall(mv); op(mv, Opcodes.POP); }));
        k.put("p/KDup2", carried("p/KDup2", "T", mv -> {                                                           // call 7
            aload0(mv); op(mv, Opcodes.DUP2); op(mv, Opcodes.POP); superCall(mv); op(mv, Opcodes.POP2); }));
        k.put("p/KDupX2", carried("p/KDupX2", "TI", mv -> {                                                        // call 9
            aload0(mv); op(mv, Opcodes.DUP_X2); op(mv, Opcodes.POP); op(mv, Opcodes.POP); superCall(mv); op(mv, Opcodes.POP); }));
        write(out.resolve("f3k"), k);
        // f3h: a handler (its exception the one entry carried in) whose code moves a fresh `this` across that entry before the call, and
        // controls. The try region covers `iconst_1; iconst_0; idiv; pop` before the constructor's own call (offsets 0 to 3, the call 5,
        // return 8); the handler starts at 9, after a return, so it is a leader (L14). Step 1 refuses each for its exception table.
        Map<String, byte[]> h = new LinkedHashMap<>();
        h.put("p/HSwap", handler("p/HSwap", mv -> {                                   // aload_0 9, swap 10, pop 11, call 12
            aload0(mv); op(mv, Opcodes.SWAP); op(mv, Opcodes.POP); superCall(mv); }));
        h.put("p/HDupX1", handler("p/HDupX1", mv -> {                                 // aload_0 9, dup_x1 10, pop, pop, call 13
            aload0(mv); op(mv, Opcodes.DUP_X1); op(mv, Opcodes.POP); op(mv, Opcodes.POP); superCall(mv); }));
        h.put("p/HCut", handler("p/HCut", mv -> {                                     // pop 9, aload_0 10, goto 11, call 14: the
            op(mv, Opcodes.POP); aload0(mv); Label m = new Label(); mv.visitJumpInsn(Opcodes.GOTO, m); mv.visitLabel(m);    // receiver
            superCall(mv); }));                                                                                             // is s_0
        write(out.resolve("f3h"), h);
        // f3n: blocks joined and cut. NJoin and NJoinThis (constructors (I)V): two paths carry an int, or the uninitialized `this`, into
        // the block J at 9. NTwoCuts: `this` loaded in a middle block and carried on; NFresh: a fresh `this` above both carried entries.
        Map<String, byte[]> n = new LinkedHashMap<>();
        n.put("p/NJoin", join("p/NJoin", false, mv -> {                               // aload_0 9, swap 10, pop 11, call 12
            aload0(mv); op(mv, Opcodes.SWAP); op(mv, Opcodes.POP); superCall(mv); }));
        n.put("p/NJoinThis", join("p/NJoinThis", true, mv -> {                        // aload_0 9, swap 10, call 11
            aload0(mv); op(mv, Opcodes.SWAP); superCall(mv); op(mv, Opcodes.POP); }));
        n.put("p/NTwoCuts", twoCuts("p/NTwoCuts", mv -> {                             // swap 8, pop 9, call 10
            op(mv, Opcodes.SWAP); op(mv, Opcodes.POP); superCall(mv); }));
        n.put("p/NFresh", twoCuts("p/NFresh", mv -> {                                 // [I, this(s_1), this]: dup_x2 (form 1); 3 pops
            aload0(mv); op(mv, Opcodes.DUP_X2); op(mv, Opcodes.POP); op(mv, Opcodes.POP); op(mv, Opcodes.POP); superCall(mv); }));
        write(out.resolve("f3n"), n);
        // f4 (finding F4): `aload_0` at 0, Object.<init>()V at 1, then `aload_0; astore_0` (4, 5) writes `this` back to slot 0 after the
        // call; `return` 6. Lifted by the text; the branch's guard (an astore 0 anywhere: no receiver is `this`) refuses the call at 1.
        write(out.resolve("f4"), Map.of("p/Store0", ctor("p/Store0", "java/lang/Object", mv -> {
            aload0(mv); superCall(mv); aload0(mv); mv.visitVarInsn(Opcodes.ASTORE, 0); })));
        // f4c (--closure): the same without the store (`aload_0; pop`), and the same store after a superclass call that is a call of the
        // run (p/Base0's ()V, whose own body is `aload_0`, Object.<init>()V, `return`): each lifted.
        Map<String, byte[]> s = new LinkedHashMap<>();
        s.put("p/Base0", ctor("p/Base0", "java/lang/Object", mv -> { aload0(mv); superCall(mv); }));
        s.put("p/Store0c", ctor("p/Store0c", "java/lang/Object", mv -> { aload0(mv); superCall(mv); aload0(mv); op(mv, Opcodes.POP); }));
        s.put("p/Store0s", ctor("p/Store0s", "p/Base0", mv -> {
            aload0(mv); mv.visitMethodInsn(Opcodes.INVOKESPECIAL, "p/Base0", "<init>", "()V", false); aload0(mv);
            mv.visitVarInsn(Opcodes.ASTORE, 0); }));
        write(out.resolve("f4c"), s);
        for (String d : new String[] {"f3w", "f3k", "f3h", "f3n", "f4", "f4c"}) {
            Probes1.verified(out.resolve(d));
        }
    }

    static void op(MethodVisitor mv, int opcode) { mv.visitInsn(opcode); }

    static void aload0(MethodVisitor mv) { mv.visitVarInsn(Opcodes.ALOAD, 0); }

    static void superCall(MethodVisitor mv) { Probes1.superCall(mv); }

    /** An object class with fields x:I and y:J and a static h(JI)J (`lload_0; lreturn`). */
    static ClassWriter open(String name) {
        ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_FRAMES);
        cw.visit(52, Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER, name, null, "java/lang/Object", null);
        cw.visitField(0, "x", "I", null, null).visitEnd();
        cw.visitField(0, "y", "J", null, null).visitEnd();
        MethodVisitor mv = cw.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "h", "(JI)J", null, null);
        mv.visitCode(); mv.visitVarInsn(Opcodes.LLOAD, 0); mv.visitInsn(Opcodes.LRETURN); mv.visitMaxs(0, 0); mv.visitEnd();
        return cw;
    }

    static byte[] close(ClassWriter cw, MethodVisitor mv) {
        mv.visitMaxs(0, 0); mv.visitEnd(); cw.visitEnd();
        return cw.toByteArray();
    }

    /** <init>()V: block 0 pushes {@code spec} bottom first (I `iconst_0`, J `lconst_0`, T `aload_0`) and, when it is not empty, `goto L; L:`; the body; `return`. */
    static byte[] carried(String name, String spec, Body body) {
        ClassWriter cw = open(name);
        MethodVisitor mv = cw.visitMethod(Opcodes.ACC_PUBLIC, "<init>", "()V", null, null);
        mv.visitCode();
        for (char c : spec.toCharArray()) {
            switch (c) {
                case 'I' -> op(mv, Opcodes.ICONST_0);
                case 'J' -> op(mv, Opcodes.LCONST_0);
                case 'T' -> aload0(mv);
                default -> throw new IllegalArgumentException(spec);
            }
        }
        if (!spec.isEmpty()) { Label l = new Label(); mv.visitJumpInsn(Opcodes.GOTO, l); mv.visitLabel(l); }
        body.write(mv);
        op(mv, Opcodes.RETURN);
        return close(cw, mv);
    }

    /** A public class {@code name} extending {@code sup} (major 52, frames by ASM) whose public <init>()V is the body and `return`. */
    static byte[] ctor(String name, String sup, Body body) {
        ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_FRAMES);
        cw.visit(52, Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER, name, null, sup, null);
        MethodVisitor mv = cw.visitMethod(Opcodes.ACC_PUBLIC, "<init>", "()V", null, null);
        mv.visitCode();
        body.write(mv);
        op(mv, Opcodes.RETURN);
        return close(cw, mv);
    }

    /** <init>()V: `iconst_1; iconst_0; idiv; pop` under a handler of java/lang/ArithmeticException, `aload_0`, the call, `return`; at 9 the handler's body and `return`. */
    static byte[] handler(String name, Body body) {
        ClassWriter cw = open(name);
        MethodVisitor mv = cw.visitMethod(Opcodes.ACC_PUBLIC, "<init>", "()V", null, null);
        mv.visitCode();
        Label start = new Label(), end = new Label(), h = new Label();
        mv.visitTryCatchBlock(start, end, h, "java/lang/ArithmeticException");
        mv.visitLabel(start);
        op(mv, Opcodes.ICONST_1); op(mv, Opcodes.ICONST_0); op(mv, Opcodes.IDIV); op(mv, Opcodes.POP);
        mv.visitLabel(end);
        aload0(mv); superCall(mv); op(mv, Opcodes.RETURN);
        mv.visitLabel(h);
        body.write(mv);
        op(mv, Opcodes.RETURN);
        return close(cw, mv);
    }

    /** <init>(I)V: `iload_1; ifeq A; iconst_1 (or aload_0); goto J; A: iconst_2 (or aload_0); J:` the body, `return`. */
    static byte[] join(String name, boolean carryThis, Body body) {
        ClassWriter cw = open(name);
        MethodVisitor mv = cw.visitMethod(Opcodes.ACC_PUBLIC, "<init>", "(I)V", null, null);
        mv.visitCode();
        Label a = new Label(), j = new Label();
        mv.visitVarInsn(Opcodes.ILOAD, 1); mv.visitJumpInsn(Opcodes.IFEQ, a);
        if (carryThis) { aload0(mv); } else { op(mv, Opcodes.ICONST_1); }
        mv.visitJumpInsn(Opcodes.GOTO, j);
        mv.visitLabel(a);
        if (carryThis) { aload0(mv); } else { op(mv, Opcodes.ICONST_2); }
        mv.visitLabel(j);
        body.write(mv);
        op(mv, Opcodes.RETURN);
        return close(cw, mv);
    }

    /** <init>()V: `iconst_0; goto L1; L1: aload_0; goto L2; L2:` the body, `return` (L2 starts at 8 with [s_0 int, s_1 this]). */
    static byte[] twoCuts(String name, Body body) {
        ClassWriter cw = open(name);
        MethodVisitor mv = cw.visitMethod(Opcodes.ACC_PUBLIC, "<init>", "()V", null, null);
        mv.visitCode();
        Label l1 = new Label(), l2 = new Label();
        op(mv, Opcodes.ICONST_0); mv.visitJumpInsn(Opcodes.GOTO, l1); mv.visitLabel(l1);
        aload0(mv); mv.visitJumpInsn(Opcodes.GOTO, l2); mv.visitLabel(l2);
        body.write(mv);
        op(mv, Opcodes.RETURN);
        return close(cw, mv);
    }

    static void write(Path dir, Map<String, byte[]> classes) throws Exception { Probes1.write(dir, classes); }
}
