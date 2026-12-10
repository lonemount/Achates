package review;

import java.nio.file.Path;
import java.util.LinkedHashMap;
import java.util.Map;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.Label;
import org.objectweb.asm.MethodVisitor;
import org.objectweb.asm.Opcodes;

/**
 * Round 4 of review/C1-N1 (docs/reviews/C1-N1.md): F5's and F6's repair read by construction. Every class is major 49 without frames.
 * <ul>
 * <li>f7 and f7b (finding F7): an `aload_0` and Object.<init>()V that no path reaches, in a constructor whose one store of slot 0 is
 *     `aload_0; astore_0` after the live call. f7's are a handler whose one protected range is a `return` that no path reaches (step 1:
 *     EXCEPTION_HANDLER at 8); f7b's are a block after the live `return` (step 2: UNSUPPORTED_INSN:aload at 7). The receiver at the dead
 *     call is the `load this` of the `aload 0` before it, with no store between (L30, L33; L3), as in f7c's control without the store.
 * <li>f7c: the controls. `aload_0; pop` in place of the store (DHandc, DBlockc): the same record with no other reason. A store of `this`
 *     between the dead load and the dead call (DHandBetween, DBlockBetween): L3 stores the pending `load this`, UNKNOWN_EXTERNAL there.
 * <li>h4: nested and odd handlers that verify: a handler inside a handler, under a range that covers a store of `this` (Nest); a handler
 *     that protects itself (NestSelf); a handler that a jump also enters and a dead range protects (DRangeJump). EXCEPTION_HANDLER alone.
 * <li>h4t: exception tables that HotSpot's parser rejects, which step 1 refuses all the same (L12): Probes3's HDeadR code with its
 *     second entry reversed, empty, empty at code_length, and from code_length back to the handler (HRev, HEmpty, HEndEnd, HEndRev);
 *     a handler that is not a leader of L14 and that the code before it falls into, with the receiver loaded before it (HFall, a
 *     VerifyError on HotSpot). EXCEPTION_HANDLER at the first entry's handler_pc alone.
 * </ul>
 * f7, f7b, f7c and h4 are loaded, verified and, for ()V, constructed on the pinned JVM first.
 * Usage: Probes4 <out dir>   (writes the directories f7, f7b, f7c, h4 and h4t)
 */
public final class Probes4 implements Opcodes {
    public static void main(String[] args) throws Exception {
        Path out = Path.of(args[0]);
        Probes1.write(out.resolve("f7"), Map.of("p/DHand", deadHandler("p/DHand", true, false)));
        Probes1.write(out.resolve("f7b"), Map.of("p/DBlock", deadBlock("p/DBlock", true, false)));
        Map<String, byte[]> c = new LinkedHashMap<>();
        c.put("p/DHandc", deadHandler("p/DHandc", false, false));
        c.put("p/DHandBetween", deadHandler("p/DHandBetween", true, true));
        c.put("p/DBlockc", deadBlock("p/DBlockc", false, false));
        c.put("p/DBlockBetween", deadBlock("p/DBlockBetween", true, true));
        Probes1.write(out.resolve("f7c"), c);
        Map<String, byte[]> h = new LinkedHashMap<>();
        h.put("p/Nest", nest("p/Nest"));
        h.put("p/NestSelf", nestSelf("p/NestSelf"));
        h.put("p/DRangeJump", rangeJump("p/DRangeJump"));
        Probes1.write(out.resolve("h4"), h);
        Map<String, byte[]> t = new LinkedHashMap<>();
        t.put("p/HRev", table("p/HRev", 'r'));
        t.put("p/HEmpty", table("p/HEmpty", 'e'));
        t.put("p/HEndEnd", table("p/HEndEnd", 'z'));
        t.put("p/HEndRev", table("p/HEndRev", 'b'));
        t.put("p/HFall", fall("p/HFall"));
        Probes1.write(out.resolve("h4t"), t);
        for (String d : new String[] {"f7", "f7b", "f7c", "h4"}) { Probes1.verified(out.resolve(d)); }
    }

    static ClassWriter begin(String name) {
        ClassWriter cw = new ClassWriter(0);
        cw.visit(49, ACC_PUBLIC | ACC_SUPER, name, null, "java/lang/Object", null);
        return cw;
    }

    static byte[] end(ClassWriter cw, MethodVisitor mv, int stack, int locals) {
        mv.visitMaxs(stack, locals); mv.visitEnd(); cw.visitEnd(); return cw.toByteArray();
    }

    static void call(MethodVisitor mv) { Probes1.superCall(mv); }

    /** `aload_0` 0, the call 1, `aload_0` 4, `astore_0` or `pop` 5, `return` 6; `return` 7, which no path reaches, under the one entry
     *  [7, 8) to 8 (any); 8: `aload_0`, [`aload_0` 9, `astore_0` 10,] the call (9, or 11), `return`. */
    static byte[] deadHandler(String name, boolean store, boolean between) {
        ClassWriter cw = begin(name);
        MethodVisitor mv = cw.visitMethod(ACC_PUBLIC, "<init>", "()V", null, null);
        mv.visitCode();
        Label ds = new Label(), de = new Label(), h = new Label();
        mv.visitTryCatchBlock(ds, de, h, null);
        mv.visitVarInsn(ALOAD, 0); call(mv); mv.visitVarInsn(ALOAD, 0);
        if (store) { mv.visitVarInsn(ASTORE, 0); } else { mv.visitInsn(POP); }
        mv.visitInsn(RETURN);
        mv.visitLabel(ds); mv.visitInsn(RETURN); mv.visitLabel(de);
        mv.visitLabel(h); mv.visitVarInsn(ALOAD, 0);
        if (between) { mv.visitVarInsn(ALOAD, 0); mv.visitVarInsn(ASTORE, 0); }
        call(mv); mv.visitInsn(RETURN);
        return end(cw, mv, 2, 1);
    }

    /** `aload_0` 0, the call 1, `aload_0` 4, `astore_0` or `pop` 5, `return` 6; 7, which no path reaches: `aload_0`, [`aload_0` 8,
     *  `astore_0` 9,] the call (8, or 10), `return`. No exception table. */
    static byte[] deadBlock(String name, boolean store, boolean between) {
        ClassWriter cw = begin(name);
        MethodVisitor mv = cw.visitMethod(ACC_PUBLIC, "<init>", "()V", null, null);
        mv.visitCode();
        mv.visitVarInsn(ALOAD, 0); call(mv); mv.visitVarInsn(ALOAD, 0);
        if (store) { mv.visitVarInsn(ASTORE, 0); } else { mv.visitInsn(POP); }
        mv.visitInsn(RETURN);
        mv.visitVarInsn(ALOAD, 0);
        if (between) { mv.visitVarInsn(ALOAD, 0); mv.visitVarInsn(ASTORE, 0); }
        call(mv); mv.visitInsn(RETURN);
        return end(cw, mv, 2, 1);
    }

    /** `iconst_1; iconst_0; idiv; pop` 0 to 3 under [0, 4) to H1 (11, ArithmeticException); `aload_0` 4, the call 5, `aload_0` 8,
     *  `astore_0` 9, `return` 10; H1 11: `pop`; `aload_0` 12, `astore_0` 13, `iconst_1; iconst_0; idiv; pop` 14 to 17 under [12, 18) to
     *  H2 (23, ArithmeticException); `aload_0` 18, the call 19, `return` 22; H2 23: `aload_0; swap; pop`, the call 26, `return` 29. */
    static byte[] nest(String name) {
        ClassWriter cw = begin(name);
        MethodVisitor mv = cw.visitMethod(ACC_PUBLIC, "<init>", "()V", null, null);
        mv.visitCode();
        Label s = new Label(), e = new Label(), h1 = new Label(), s2 = new Label(), e2 = new Label(), h2 = new Label();
        mv.visitTryCatchBlock(s, e, h1, "java/lang/ArithmeticException");
        mv.visitTryCatchBlock(s2, e2, h2, "java/lang/ArithmeticException");
        mv.visitLabel(s); mv.visitInsn(ICONST_1); mv.visitInsn(ICONST_0); mv.visitInsn(IDIV); mv.visitInsn(POP); mv.visitLabel(e);
        mv.visitVarInsn(ALOAD, 0); call(mv); mv.visitVarInsn(ALOAD, 0); mv.visitVarInsn(ASTORE, 0); mv.visitInsn(RETURN);
        mv.visitLabel(h1); mv.visitInsn(POP);
        mv.visitLabel(s2); mv.visitVarInsn(ALOAD, 0); mv.visitVarInsn(ASTORE, 0);
        mv.visitInsn(ICONST_1); mv.visitInsn(ICONST_0); mv.visitInsn(IDIV); mv.visitInsn(POP); mv.visitLabel(e2);
        mv.visitVarInsn(ALOAD, 0); call(mv); mv.visitInsn(RETURN);
        mv.visitLabel(h2); mv.visitVarInsn(ALOAD, 0); mv.visitInsn(SWAP); mv.visitInsn(POP); call(mv); mv.visitInsn(RETURN);
        return end(cw, mv, 2, 1);
    }

    /** [0, 4) to H (11) and [11, 16) to H itself, both ArithmeticException: `iconst_1; iconst_0; idiv; pop`; `aload_0` 4, the call 5,
     *  `aload_0` 8, `astore_0` 9, `return` 10; H 11: `pop`, `iconst_1; iconst_1; idiv; pop` 12 to 15, `aload_0` 16, the call 17,
     *  `return` 20. */
    static byte[] nestSelf(String name) {
        ClassWriter cw = begin(name);
        MethodVisitor mv = cw.visitMethod(ACC_PUBLIC, "<init>", "()V", null, null);
        mv.visitCode();
        Label s = new Label(), e = new Label(), h = new Label(), e2 = new Label();
        mv.visitTryCatchBlock(s, e, h, "java/lang/ArithmeticException");
        mv.visitTryCatchBlock(h, e2, h, "java/lang/ArithmeticException");
        mv.visitLabel(s); mv.visitInsn(ICONST_1); mv.visitInsn(ICONST_0); mv.visitInsn(IDIV); mv.visitInsn(POP); mv.visitLabel(e);
        mv.visitVarInsn(ALOAD, 0); call(mv); mv.visitVarInsn(ALOAD, 0); mv.visitVarInsn(ASTORE, 0); mv.visitInsn(RETURN);
        mv.visitLabel(h); mv.visitInsn(POP); mv.visitInsn(ICONST_1); mv.visitInsn(ICONST_1); mv.visitInsn(IDIV); mv.visitInsn(POP);
        mv.visitLabel(e2);
        mv.visitVarInsn(ALOAD, 0); call(mv); mv.visitInsn(RETURN);
        return end(cw, mv, 2, 1);
    }

    /** (I)V: `iload_1` 0, `ifeq H` 1; `aload_0` 4, the call 5, `aload_0` 8, `astore_0` 9, `return` 10; H 11: `aload_0`, the call 12,
     *  `return` 15; `return` 16, which no path reaches, under the one entry [16, 17) to H (any). */
    static byte[] rangeJump(String name) {
        ClassWriter cw = begin(name);
        MethodVisitor mv = cw.visitMethod(ACC_PUBLIC, "<init>", "(I)V", null, null);
        mv.visitCode();
        Label h = new Label(), ds = new Label(), de = new Label();
        mv.visitTryCatchBlock(ds, de, h, null);
        mv.visitVarInsn(ILOAD, 1); mv.visitJumpInsn(IFEQ, h);
        mv.visitVarInsn(ALOAD, 0); call(mv); mv.visitVarInsn(ALOAD, 0); mv.visitVarInsn(ASTORE, 0); mv.visitInsn(RETURN);
        mv.visitLabel(h); mv.visitVarInsn(ALOAD, 0); call(mv); mv.visitInsn(RETURN);
        mv.visitLabel(ds); mv.visitInsn(RETURN); mv.visitLabel(de);
        return end(cw, mv, 1, 2);
    }

    /** Probes3.deadRange's HDeadR code (handler 11, its call 14; `return` 18, which no path reaches; code_length 19), its first entry
     *  [0, 4) to 11, and a second entry to 11 that JVMS 4.7.3 forbids: 'r' [18, 11), 'e' [18, 18), 'z' [19, 19), 'b' [19, 11). */
    static byte[] table(String name, char form) {
        ClassWriter cw = begin(name);
        MethodVisitor mv = cw.visitMethod(ACC_PUBLIC, "<init>", "()V", null, null);
        mv.visitCode();
        Label s = new Label(), e = new Label(), h = new Label(), ds = new Label(), de = new Label();
        mv.visitTryCatchBlock(s, e, h, "java/lang/ArithmeticException");
        switch (form) {
            case 'r' -> mv.visitTryCatchBlock(ds, h, h, "java/lang/ArithmeticException");
            case 'e' -> mv.visitTryCatchBlock(ds, ds, h, "java/lang/ArithmeticException");
            case 'z' -> mv.visitTryCatchBlock(de, de, h, "java/lang/ArithmeticException");
            default -> mv.visitTryCatchBlock(de, h, h, "java/lang/ArithmeticException");
        }
        mv.visitLabel(s);
        mv.visitInsn(ICONST_1); mv.visitInsn(ICONST_0); mv.visitInsn(IDIV); mv.visitInsn(POP);
        mv.visitLabel(e);
        mv.visitVarInsn(ALOAD, 0); call(mv); mv.visitVarInsn(ALOAD, 0); mv.visitVarInsn(ASTORE, 0); mv.visitInsn(RETURN);
        mv.visitLabel(h);
        mv.visitVarInsn(ALOAD, 0); mv.visitInsn(SWAP); mv.visitInsn(POP); call(mv); mv.visitInsn(RETURN);
        mv.visitLabel(ds); mv.visitInsn(RETURN); mv.visitLabel(de);
        return end(cw, mv, 2, 1);
    }

    /** `iconst_1; iconst_0; idiv; pop` 0 to 3 under [0, 4) to H (5, any); `aload_0` 4 falls into H 5: the call; `aload_0` 8,
     *  `astore_0` 9, `return` 10. */
    static byte[] fall(String name) {
        ClassWriter cw = begin(name);
        MethodVisitor mv = cw.visitMethod(ACC_PUBLIC, "<init>", "()V", null, null);
        mv.visitCode();
        Label s = new Label(), e = new Label(), h = new Label();
        mv.visitTryCatchBlock(s, e, h, null);
        mv.visitLabel(s); mv.visitInsn(ICONST_1); mv.visitInsn(ICONST_0); mv.visitInsn(IDIV); mv.visitInsn(POP); mv.visitLabel(e);
        mv.visitVarInsn(ALOAD, 0);
        mv.visitLabel(h); call(mv); mv.visitVarInsn(ALOAD, 0); mv.visitVarInsn(ASTORE, 0); mv.visitInsn(RETURN);
        return end(cw, mv, 2, 1);
    }
}
