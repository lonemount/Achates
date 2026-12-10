package review;

import java.nio.file.Path;
import java.util.LinkedHashMap;
import java.util.Map;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.Label;
import org.objectweb.asm.MethodVisitor;
import org.objectweb.asm.Opcodes;

/**
 * Round 3 of review/C1-N1 (docs/reviews/C1-N1.md): F4's repair read by construction. The receiver of java/lang/Object.<init>()V is
 * `load this` when the entry the call pops is the one an `aload_0` of the same block pushed while slot 0 held the class type (L30), and
 * no `assign` of the local `this` came between: L3 (with L22's stores of a reference and of `null`) stores every entry that reads the
 * assigned local to a temporary first. A store at another type assigns another local (L1). Stores before the load, on one path only,
 * restorations, carried words, loops and nested blocks change nothing else.
 * The classes of f4s are written with the pinned ASM (frames by COMPUTE_FRAMES, major 52) and linked, initialized and, for ()V,
 * constructed on the pinned JVM first. f5, f5c, f6 and f6c are major 49 without frames, and step 1 refuses each method for its exception
 * table (EXCEPTION_HANDLER at the first entry's handler_pc). f6 and f6c are loaded, verified and constructed on the pinned JVM; HotSpot's
 * parser rejects f5's class and f5c's HEndc (a handler_pc at code_length), which step 1 refuses all the same (L12: a class the JVM
 * rejects fails only the methods that would otherwise be lifted).
 * Usage: Probes3 <out dir>   (writes the directories f4s, f5, f5c, f6 and f6c)
 */
public final class Probes3 {
    interface Body { void write(MethodVisitor mv); }

    public static void main(String[] args) throws Exception {
        Path out = Path.of(args[0]);
        Map<String, Object> s = new LinkedHashMap<>();
        // Stores before the receiver's load, on one path or both, through another local, or of a carried word: lifted.
        s.put("p/S1Path", cls("p/S1Path", "(I)V", mv -> {          // iload_1 0, ifeq 1, aload_0 4, astore_0 5, L: aload_0 6, call 7
            Label l = new Label(); iload(mv, 1); mv.visitJumpInsn(Opcodes.IFEQ, l); aload(mv, 0); astore(mv, 0); mv.visitLabel(l);
            aload(mv, 0); superCall(mv); }));
        s.put("p/S1Else", cls("p/S1Else", "(I)V", mv -> {          // the store on the other path; J: aload_0 9, call 10
            Label a = new Label(), j = new Label(); iload(mv, 1); mv.visitJumpInsn(Opcodes.IFEQ, a); mv.visitJumpInsn(Opcodes.GOTO, j);
            mv.visitLabel(a); aload(mv, 0); astore(mv, 0); mv.visitLabel(j); aload(mv, 0); superCall(mv); }));
        s.put("p/SReload", cls("p/SReload", "()V", mv -> {         // aload_0; astore_0; aload_0 2; call 3
            aload(mv, 0); astore(mv, 0); aload(mv, 0); superCall(mv); }));
        s.put("p/SVia", cls("p/SVia", "()V", mv -> {               // this to slot 1 and back; aload_0 4; call 5
            aload(mv, 0); astore(mv, 1); aload(mv, 1); astore(mv, 0); aload(mv, 0); superCall(mv); }));
        s.put("p/SCarried", cls("p/SCarried", "()V", mv -> {       // aload_0; goto L; L: astore_0 4 (of s_0); aload_0 5; call 6
            aload(mv, 0); Label l = new Label(); mv.visitJumpInsn(Opcodes.GOTO, l); mv.visitLabel(l); astore(mv, 0); aload(mv, 0);
            superCall(mv); }));
        s.put("p/SCarriedJoin", cls("p/SCarriedJoin", "(I)V", mv -> {   // both paths carry `this`; J: astore_0 9; aload_0 10; call 11
            Label a = new Label(), j = new Label(); iload(mv, 1); mv.visitJumpInsn(Opcodes.IFEQ, a); aload(mv, 0);
            mv.visitJumpInsn(Opcodes.GOTO, j); mv.visitLabel(a); aload(mv, 0); mv.visitLabel(j); astore(mv, 0); aload(mv, 0);
            superCall(mv); }));
        s.put("p/SCarriedBelow", cls("p/SCarriedBelow", "()V", mv -> {  // [this, int] carried; pop; astore_0; aload_0 7; call 8
            aload(mv, 0); op(mv, Opcodes.ICONST_0); Label l = new Label(); mv.visitJumpInsn(Opcodes.GOTO, l); mv.visitLabel(l);
            op(mv, Opcodes.POP); astore(mv, 0); aload(mv, 0); superCall(mv); }));
        // Loops: block 0 is the loop's header, with the store in it (SLoop) or in the body only (SLoop0); a loop around an `if` that
        // stores `this` on one arm (SNested). The call after the loop: lifted.
        s.put("p/SLoop", cls("p/SLoop", "(I)V", mv -> {            // L: iinc; aload_0; astore_0; iload_1; ifgt L; aload_0 9; call 10
            Label l = new Label(); mv.visitLabel(l); mv.visitIincInsn(1, -1); aload(mv, 0); astore(mv, 0); iload(mv, 1);
            mv.visitJumpInsn(Opcodes.IFGT, l); aload(mv, 0); superCall(mv); }));
        s.put("p/SLoop0", cls("p/SLoop0", "(I)V", mv -> {          // L: iinc; iload_1; ifle X; aload_0; astore_0; goto L; X: aload_0 12
            Label l = new Label(), x = new Label(); mv.visitLabel(l); mv.visitIincInsn(1, -1); iload(mv, 1);
            mv.visitJumpInsn(Opcodes.IFLE, x); aload(mv, 0); astore(mv, 0); mv.visitJumpInsn(Opcodes.GOTO, l); mv.visitLabel(x);
            aload(mv, 0); superCall(mv); }));                                                                // call 13
        s.put("p/SNested", cls("p/SNested", "(II)V", mv -> {       // L: iload_1; ifle X; iinc; iload_2; ifeq C; aload_0; astore_0;
            Label l = new Label(), c = new Label(), x = new Label(); mv.visitLabel(l); iload(mv, 1);    // C: goto L; X: aload_0 16;
            mv.visitJumpInsn(Opcodes.IFLE, x); mv.visitIincInsn(1, -1); iload(mv, 2); mv.visitJumpInsn(Opcodes.IFEQ, c);  // call 17
            aload(mv, 0); astore(mv, 0); mv.visitLabel(c); mv.visitJumpInsn(Opcodes.GOTO, l); mv.visitLabel(x); aload(mv, 0);
            superCall(mv); }));
        // The receiver's load and call inside an arm of an `if`, after a self-store before the `if`: the arm without a store between is
        // lifted (SNestedOk); with a self-store between the load and the call (SNestedCall, at 16), L3 stores the pending `load this`.
        s.put("p/SNestedOk", cls("p/SNestedOk", "(I)V", mv -> nested(mv, false)));
        s.put("p/SNestedCall", cls("p/SNestedCall", "(I)V", mv -> nested(mv, true)));
        // An assign of the local `this` between the receiver's load and the call: L3 stores the entry first, and the call's receiver is a
        // temporary (L33: UNKNOWN_EXTERNAL at the call).
        s.put("p/SBetween", cls("p/SBetween", "()V", mv -> {       // aload_0; aload_0; astore_0; call 3
            aload(mv, 0); aload(mv, 0); astore(mv, 0); superCall(mv); }));
        s.put("p/SDupBetween", cls("p/SDupBetween", "()V", mv -> {   // aload_0; dup; astore_0; call 3
            aload(mv, 0); op(mv, Opcodes.DUP); astore(mv, 0); superCall(mv); }));
        s.put("p/SViaBetween", cls("p/SViaBetween", "()V", mv -> {   // aload_0; astore_1; aload_0 2; aload_1; astore_0 4; call 5
            aload(mv, 0); astore(mv, 1); aload(mv, 0); aload(mv, 1); astore(mv, 0); superCall(mv); }));
        s.put("p/SNullBetween", cls("p/SNullBetween", "()V", mv -> {   // aload_0; aconst_null; astore_0 (L22: (0, Lp/SNullBetween;)); call 3
            aload(mv, 0); op(mv, Opcodes.ACONST_NULL); astore(mv, 0); superCall(mv); }));
        s.put("p/SMake", withMake(cls("p/SMake", "()V", mv -> {      // aload_0; invokestatic make()Lp/SMake; 1; astore_0 4; call 5
            aload(mv, 0); mv.visitMethodInsn(Opcodes.INVOKESTATIC, "p/SMake", "make", "()Lp/SMake;", false); astore(mv, 0);
            superCall(mv); })));
        s.put("p/SCastSame", cls("p/SCastSame", "(Lp/SCastSame;)V", mv -> {   // aload_0; aload_1; checkcast (own class) 2; astore_0 5;
            aload(mv, 0); aload(mv, 1); mv.visitTypeInsn(Opcodes.CHECKCAST, "p/SCastSame"); astore(mv, 0); superCall(mv); }));  // call 6
        // A store at another type between the load and the call assigns another local (L1, L22, L36): lifted.
        s.put("p/SArrBetween", cls("p/SArrBetween", "([I)V", mv -> {   // aload_0; aload_1 ([I); astore_0; call 3
            aload(mv, 0); aload(mv, 1); astore(mv, 0); superCall(mv); }));
        s.put("p/SLongBetween", cls("p/SLongBetween", "()V", mv -> {   // aload_0; lconst_0; lstore_0 (slots 0, 1); call 3
            aload(mv, 0); op(mv, Opcodes.LCONST_0); mv.visitVarInsn(Opcodes.LSTORE, 0); superCall(mv); }));
        s.put("p/SCast", cls("p/SCast", "(Lp/SCastD;)V", mv -> {   // aload_0; aload_1 (SCastD); checkcast p/SCast (cannot throw: the
            aload(mv, 0); aload(mv, 1); mv.visitTypeInsn(Opcodes.CHECKCAST, "p/SCast"); astore(mv, 0); superCall(mv); }));  // entry keeps
        s.put("p/SCastD", sub("p/SCastD", "p/SCast", "(Lp/SCastD;)V"));                    // SCastD, L36); astore_0 5; call 6
        s.put("p/SNullAfter", cls("p/SNullAfter", "()V", mv -> {   // aload_0; call 1; aconst_null; astore_0 (after the call)
            aload(mv, 0); superCall(mv); op(mv, Opcodes.ACONST_NULL); astore(mv, 0); }));
        write(out.resolve("f4s"), s);
        Probes1.verified(out.resolve("f4s"));
        // f5 (finding F5): `aload_0` 0, the call 1, `aload_0; astore_0` 4, 5 (F4's shape), `return` 6, and two exception-table entries
        // over [0, 6): the first's handler at 6, the second's at 7, code_length. Step 1's row: EXCEPTION_HANDLER at the first entry's
        // handler_pc, 6. The receiver at 1 is the `load this` of 0 (no store between): no other reason.
        write(out.resolve("f5"), Map.of("p/HEnd", handlers("p/HEnd", true, true)));
        // f5c: its controls. HEndc: `aload_0; pop` in place of the store. HStore: F4's shape with the second entry's handler a `return`
        // at 7 (after a return: a leader). Each EXCEPTION_HANDLER at 6 alone.
        Map<String, byte[]> c = new LinkedHashMap<>();
        c.put("p/HEndc", handlers("p/HEndc", false, true));
        c.put("p/HStore", handlers("p/HStore", true, false));
        write(out.resolve("f5c"), c);
        // f6 (finding F6): f3h's HSwap (a handler at 11 whose code moves a fresh `this` across the caught exception and calls
        // Object.<init>()V at 14) with `aload_0; astore_0` after the main path's call (8, 9) and a second exception-table entry over the
        // `return` at 18, which no path reaches. Slot 0 holds `this` at 11 on every path (the store at 9 is followed by `return`): the
        // receiver at 14 is `load this`, and the record is EXCEPTION_HANDLER at 11 alone, as for HSwap.
        write(out.resolve("f6"), Map.of("p/HDeadR", deadRange("p/HDeadR", true, true)));
        // f6c: its controls, EXCEPTION_HANDLER at 11 alone each: `aload_0; pop` in place of the store (HDeadRc), no second entry (HLiveR).
        Map<String, byte[]> d = new LinkedHashMap<>();
        d.put("p/HDeadRc", deadRange("p/HDeadRc", false, true));
        d.put("p/HLiveR", deadRange("p/HLiveR", true, false));
        write(out.resolve("f6c"), d);
        Probes1.verified(out.resolve("f6"));
        Probes1.verified(out.resolve("f6c"));
    }

    /** Major 49, no frames: `iconst_1; iconst_0; idiv; pop` 0 to 3 under a handler of ArithmeticException at 11, `aload_0` 4, the call 5,
     *  `aload_0` 8, `astore_0` or `pop` 9, `return` 10; 11: `aload_0; swap; pop`, the call 14, `return` 17; `return` 18, which no path
     *  reaches, under a second entry to 11 when {@code dead}. */
    static byte[] deadRange(String name, boolean store, boolean dead) {
        ClassWriter cw = new ClassWriter(0);
        cw.visit(49, Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER, name, null, "java/lang/Object", null);
        MethodVisitor mv = cw.visitMethod(Opcodes.ACC_PUBLIC, "<init>", "()V", null, null);
        mv.visitCode();
        Label s = new Label(), e = new Label(), h = new Label(), ds = new Label(), de = new Label();
        mv.visitTryCatchBlock(s, e, h, "java/lang/ArithmeticException");
        if (dead) { mv.visitTryCatchBlock(ds, de, h, "java/lang/ArithmeticException"); }
        mv.visitLabel(s);
        op(mv, Opcodes.ICONST_1); op(mv, Opcodes.ICONST_0); op(mv, Opcodes.IDIV); op(mv, Opcodes.POP);
        mv.visitLabel(e);
        aload(mv, 0); superCall(mv); aload(mv, 0);
        if (store) { astore(mv, 0); } else { op(mv, Opcodes.POP); }
        op(mv, Opcodes.RETURN);
        mv.visitLabel(h);
        aload(mv, 0); op(mv, Opcodes.SWAP); op(mv, Opcodes.POP); superCall(mv); op(mv, Opcodes.RETURN);
        mv.visitLabel(ds); op(mv, Opcodes.RETURN); mv.visitLabel(de);
        mv.visitMaxs(2, 1); mv.visitEnd(); cw.visitEnd();
        return cw.toByteArray();
    }

    static void op(MethodVisitor mv, int opcode) { mv.visitInsn(opcode); }
    static void aload(MethodVisitor mv, int slot) { mv.visitVarInsn(Opcodes.ALOAD, slot); }
    static void astore(MethodVisitor mv, int slot) { mv.visitVarInsn(Opcodes.ASTORE, slot); }
    static void iload(MethodVisitor mv, int slot) { mv.visitVarInsn(Opcodes.ILOAD, slot); }
    static void superCall(MethodVisitor mv) { Probes1.superCall(mv); }

    /** `aload_0; astore_0` 0, 1; `iload_1; ifeq A` 2, 3; `aload_0; call; goto J` 6, 7, 10; A: `aload_0` 13, [`aload_0; astore_0` 14, 15,]
     *  the call (16, or 14); J: `return` (19, or 17). */
    static void nested(MethodVisitor mv, boolean storeBetween) {
        Label a = new Label(), j = new Label();
        aload(mv, 0); astore(mv, 0); iload(mv, 1); mv.visitJumpInsn(Opcodes.IFEQ, a);
        aload(mv, 0); superCall(mv); mv.visitJumpInsn(Opcodes.GOTO, j);
        mv.visitLabel(a); aload(mv, 0);
        if (storeBetween) { aload(mv, 0); astore(mv, 0); }
        superCall(mv); mv.visitLabel(j);
    }

    /** A public class {@code name} (major 52, frames by ASM) extending Object whose public constructor {@code desc} is the body and `return`. */
    static ClassWriter cls(String name, String desc, Body body) {
        ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_FRAMES);
        cw.visit(52, Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER, name, null, "java/lang/Object", null);
        MethodVisitor mv = cw.visitMethod(Opcodes.ACC_PUBLIC, "<init>", desc, null, null);
        mv.visitCode();
        body.write(mv);
        op(mv, Opcodes.RETURN);
        mv.visitMaxs(0, 0); mv.visitEnd();
        return cw;
    }

    /** Adds `public static make()L<name>;` (`aconst_null; areturn`). */
    static ClassWriter withMake(ClassWriter cw) {
        MethodVisitor mv = cw.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "make", "()Lp/SMake;", null, null);
        mv.visitCode(); op(mv, Opcodes.ACONST_NULL); op(mv, Opcodes.ARETURN); mv.visitMaxs(0, 0); mv.visitEnd();
        return cw;
    }

    /** {@code name} extends {@code sup}; its ()V calls sup's constructor {@code desc} with `null`. */
    static ClassWriter sub(String name, String sup, String desc) {
        ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_FRAMES);
        cw.visit(52, Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER, name, null, sup, null);
        MethodVisitor mv = cw.visitMethod(Opcodes.ACC_PUBLIC, "<init>", "()V", null, null);
        mv.visitCode();
        aload(mv, 0); op(mv, Opcodes.ACONST_NULL); mv.visitMethodInsn(Opcodes.INVOKESPECIAL, sup, "<init>", desc, false);
        op(mv, Opcodes.RETURN); mv.visitMaxs(0, 0); mv.visitEnd();
        return cw;
    }

    /** Major 49, no frames: `aload_0` 0, the call 1, `aload_0` 4, `astore_0` or `pop` 5, `return` 6; entries [0, 6) to 6, then [0, 6) to
     *  7: code_length when {@code atEnd}, else a second `return` at 7. */
    static byte[] handlers(String name, boolean store, boolean atEnd) {
        ClassWriter cw = new ClassWriter(0);
        cw.visit(49, Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER, name, null, "java/lang/Object", null);
        MethodVisitor mv = cw.visitMethod(Opcodes.ACC_PUBLIC, "<init>", "()V", null, null);
        mv.visitCode();
        Label s = new Label(), e = new Label(), h = new Label(), h2 = new Label();
        mv.visitTryCatchBlock(s, e, h, null);
        mv.visitTryCatchBlock(s, e, h2, null);
        mv.visitLabel(s);
        aload(mv, 0); superCall(mv); aload(mv, 0);
        if (store) { astore(mv, 0); } else { op(mv, Opcodes.POP); }
        mv.visitLabel(e); mv.visitLabel(h);
        op(mv, Opcodes.RETURN);
        mv.visitLabel(h2);
        if (!atEnd) { op(mv, Opcodes.RETURN); }
        mv.visitMaxs(1, 1); mv.visitEnd(); cw.visitEnd();
        return cw.toByteArray();
    }

    static void write(Path dir, Map<String, ?> classes) throws Exception {
        Map<String, byte[]> bytes = new LinkedHashMap<>();
        for (Map.Entry<String, ?> e : classes.entrySet()) {
            bytes.put(e.getKey(), e.getValue() instanceof ClassWriter cw ? close(cw) : (byte[]) e.getValue());
        }
        Probes1.write(dir, bytes);
    }

    static byte[] close(ClassWriter cw) { cw.visitEnd(); return cw.toByteArray(); }
}
