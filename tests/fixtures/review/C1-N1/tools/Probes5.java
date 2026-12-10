package review;

import java.nio.file.Path;
import java.util.LinkedHashMap;
import java.util.Map;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.Label;
import org.objectweb.asm.MethodVisitor;
import org.objectweb.asm.Opcodes;

/**
 * Round 5 of review/C1-N1 (docs/reviews/C1-N1.md): F7's class, code that no path reaches, built member by member after its repair.
 * Every class is major 49 without frames, so HotSpot's verifier never checks code that no path reaches. Each shape comes twice: its
 * name ends in S when it has an `astore 0` (the receiver analysis with definitions) and in P when that store is `pop` (no `astore 0`
 * in the method: the scan without definitions, as on `main`). The live prefix of the f8 shapes is `aload_0` 0, the call 1, `aload_0`
 * 4, `astore_0` or `pop` 5, `return` 6.
 * <ul>
 * <li>f8: an `aload_0` and Object.<init>()V that no path reaches, in every form: a chain of dead blocks (EChain), a cycle (ECycle), a
 *     dead handler under a range of another dead handler (EHandChain), a handler that only protects itself (ESelf), two handlers that
 *     protect each other (EMutual), a dead block falling into a handler whose range no path reaches (EPrefixDead), a store of `this`
 *     before the load in the dead block (EStoreBefore) or in its dead predecessor (EPredThis). Each dead call is L33's first case.
 * <li>f8l: reachable code beside code no path reaches, which keeps its proof: a join whose other predecessor is dead and stores an
 *     `int[]` in slot 0 (LDeadPred), a handler with a live range and a dead range over such a store (LDeadRange), a live range that
 *     also covers such a dead store (LInRange), a dead handler storing an `int[]` and falling into a live block (LDeadHandFall), a
 *     carried `this` stored to slot 0 at a jump target that a dead range also names, at stack heights 1 and 2 (LCatchJump,
 *     LCatchJump2), and a dead tail after a live handler's return (LHandDeadTail).
 * <li>f8t: a block whose first instruction no path reaches and whose second is the handler of a live range (one L14 block: a handler
 *     is no leader). The call in the handler pops the dead `load this` (EPrefix); with a store of `this` between them, L3 stores it
 *     first (EPrefixBetween). HotSpot rejects these (the handler's call takes the exception), so they are not loaded.
 * </ul>
 * f8 and f8l are loaded, verified and constructed on the pinned JVM first.
 * Usage: Probes5 <out dir>   (writes the directories f8, f8l and f8t)
 */
public final class Probes5 implements Opcodes {
    public static void main(String[] args) throws Exception {
        Path out = Path.of(args[0]);
        Map<String, byte[]> e = new LinkedHashMap<>();
        for (boolean s : new boolean[] {true, false}) {
            String k = s ? "S" : "P";
            e.put("p/EChain" + k, chain("p/EChain" + k, s));
            e.put("p/ECycle" + k, cycle("p/ECycle" + k, s));
            e.put("p/EHandChain" + k, handChain("p/EHandChain" + k, s));
            e.put("p/ESelf" + k, self("p/ESelf" + k, s));
            e.put("p/EMutual" + k, mutual("p/EMutual" + k, s));
            e.put("p/EPrefixDead" + k, prefixDead("p/EPrefixDead" + k, s));
            e.put("p/EStoreBefore" + k, storeBefore("p/EStoreBefore" + k, s));
            e.put("p/EPredThis" + k, predThis("p/EPredThis" + k, s));
        }
        Probes1.write(out.resolve("f8"), e);
        Map<String, byte[]> l = new LinkedHashMap<>();
        for (boolean s : new boolean[] {true, false}) {
            String k = s ? "S" : "P";
            l.put("p/LDeadPred" + k, deadPred("p/LDeadPred" + k, s));
            l.put("p/LDeadRange" + k, deadRange("p/LDeadRange" + k, s));
            l.put("p/LInRange" + k, inRange("p/LInRange" + k, s));
            l.put("p/LDeadHandFall" + k, deadHandFall("p/LDeadHandFall" + k, s));
            l.put("p/LCatchJump" + k, catchJump("p/LCatchJump" + k, s, false));
            l.put("p/LCatchJump2" + k, catchJump("p/LCatchJump2" + k, s, true));
            l.put("p/LHandDeadTail" + k, handDeadTail("p/LHandDeadTail" + k, s));
        }
        Probes1.write(out.resolve("f8l"), l);
        Map<String, byte[]> t = new LinkedHashMap<>();
        t.put("p/EPrefixS", prefix("p/EPrefixS", true, false));
        t.put("p/EPrefixP", prefix("p/EPrefixP", false, false));
        t.put("p/EPrefixBetween", prefix("p/EPrefixBetween", true, true));
        Probes1.write(out.resolve("f8t"), t);
        for (String d : new String[] {"f8", "f8l"}) { Probes1.verified(out.resolve(d)); }
    }

    static void call(MethodVisitor mv) { Probes1.superCall(mv); }

    static MethodVisitor ctor(ClassWriter cw) {
        MethodVisitor mv = cw.visitMethod(ACC_PUBLIC, "<init>", "()V", null, null);
        mv.visitCode();
        return mv;
    }

    /** `aload_0` 0, the call 1, `aload_0` 4, `astore_0` or `pop` 5, `return` 6. */
    static void live(MethodVisitor mv, boolean s) {
        mv.visitVarInsn(ALOAD, 0); call(mv); mv.visitVarInsn(ALOAD, 0); storeOrPop(mv, s); mv.visitInsn(RETURN);
    }

    /** `astore_0` (S) or `pop` (P). */
    static void storeOrPop(MethodVisitor mv, boolean s) { if (s) { mv.visitVarInsn(ASTORE, 0); } else { mv.visitInsn(POP); } }

    /** The live prefix; 7 `goto` 15; 10 `aload_0`, the call 11, `return` 14; 15 `goto` 10. No exception table. */
    static byte[] chain(String name, boolean s) {
        ClassWriter cw = Probes4.begin(name);
        MethodVisitor mv = ctor(cw);
        Label d2 = new Label(), d3 = new Label();
        live(mv, s);
        mv.visitJumpInsn(GOTO, d3);
        mv.visitLabel(d2); mv.visitVarInsn(ALOAD, 0); call(mv); mv.visitInsn(RETURN);
        mv.visitLabel(d3); mv.visitJumpInsn(GOTO, d2);
        return Probes4.end(cw, mv, 1, 1);
    }

    /** The live prefix; 7 `aload_0`, the call 8, `goto` 14 at 11; 14 `goto` 7. No exception table. */
    static byte[] cycle(String name, boolean s) {
        ClassWriter cw = Probes4.begin(name);
        MethodVisitor mv = ctor(cw);
        Label d1 = new Label(), d2 = new Label();
        live(mv, s);
        mv.visitLabel(d1); mv.visitVarInsn(ALOAD, 0); call(mv); mv.visitJumpInsn(GOTO, d2);
        mv.visitLabel(d2); mv.visitJumpInsn(GOTO, d1);
        return Probes4.end(cw, mv, 1, 1);
    }

    /** The live prefix; `return` 7 (dead); H1 8: `pop`, `aload_0` 9, the call 10, `return` 13; H2 14: `pop`, `aload_0` 15, the call 16,
     *  `return` 19. Entries [7, 8) to H1 and [8, 14) to H2 (any). */
    static byte[] handChain(String name, boolean s) {
        ClassWriter cw = Probes4.begin(name);
        MethodVisitor mv = ctor(cw);
        Label r = new Label(), h1 = new Label(), h2 = new Label();
        mv.visitTryCatchBlock(r, h1, h1, null);
        mv.visitTryCatchBlock(h1, h2, h2, null);
        live(mv, s);
        mv.visitLabel(r); mv.visitInsn(RETURN);
        mv.visitLabel(h1); mv.visitInsn(POP); mv.visitVarInsn(ALOAD, 0); call(mv); mv.visitInsn(RETURN);
        mv.visitLabel(h2); mv.visitInsn(POP); mv.visitVarInsn(ALOAD, 0); call(mv); mv.visitInsn(RETURN);
        return Probes4.end(cw, mv, 1, 1);
    }

    /** The live prefix; H 7: `pop`, `aload_0` 8, the call 9, `return` 12, under the one entry [7, 13) to H (any). */
    static byte[] self(String name, boolean s) {
        ClassWriter cw = Probes4.begin(name);
        MethodVisitor mv = ctor(cw);
        Label h = new Label(), e = new Label();
        mv.visitTryCatchBlock(h, e, h, null);
        live(mv, s);
        mv.visitLabel(h); mv.visitInsn(POP); mv.visitVarInsn(ALOAD, 0); call(mv); mv.visitInsn(RETURN); mv.visitLabel(e);
        return Probes4.end(cw, mv, 1, 1);
    }

    /** The live prefix; H1 7: `pop`, `aload_0` 8, the call 9, `return` 12; H2 13: `pop`, `aload_0` 14, the call 15, `return` 18.
     *  Entries [7, 13) to H2 and [13, 19) to H1 (any). */
    static byte[] mutual(String name, boolean s) {
        ClassWriter cw = Probes4.begin(name);
        MethodVisitor mv = ctor(cw);
        Label h1 = new Label(), h2 = new Label(), e = new Label();
        mv.visitTryCatchBlock(h1, h2, h2, null);
        mv.visitTryCatchBlock(h2, e, h1, null);
        live(mv, s);
        mv.visitLabel(h1); mv.visitInsn(POP); mv.visitVarInsn(ALOAD, 0); call(mv); mv.visitInsn(RETURN);
        mv.visitLabel(h2); mv.visitInsn(POP); mv.visitVarInsn(ALOAD, 0); call(mv); mv.visitInsn(RETURN); mv.visitLabel(e);
        return Probes4.end(cw, mv, 1, 1);
    }

    /** The live prefix; `aload_0` 7 (dead) falls into H 8: the call, `return` 11; `return` 12 (dead), under the one entry [12, 13) to H
     *  (any). */
    static byte[] prefixDead(String name, boolean s) {
        ClassWriter cw = Probes4.begin(name);
        MethodVisitor mv = ctor(cw);
        Label h = new Label(), r = new Label(), e = new Label();
        mv.visitTryCatchBlock(r, e, h, null);
        live(mv, s);
        mv.visitVarInsn(ALOAD, 0);
        mv.visitLabel(h); call(mv); mv.visitInsn(RETURN);
        mv.visitLabel(r); mv.visitInsn(RETURN); mv.visitLabel(e);
        return Probes4.end(cw, mv, 1, 1);
    }

    /** The live prefix; 7 (dead): `aload_0`, `astore_0` or `pop` 8, `aload_0` 9, the call 10, `return` 13. No exception table. */
    static byte[] storeBefore(String name, boolean s) {
        ClassWriter cw = Probes4.begin(name);
        MethodVisitor mv = ctor(cw);
        live(mv, s);
        mv.visitVarInsn(ALOAD, 0); storeOrPop(mv, s); mv.visitVarInsn(ALOAD, 0); call(mv); mv.visitInsn(RETURN);
        return Probes4.end(cw, mv, 1, 1);
    }

    /** The live prefix; 7 (dead): `aload_0`, `astore_0` or `pop` 8, `goto` 12 at 9; 12: `aload_0`, the call 13, `return` 16. */
    static byte[] predThis(String name, boolean s) {
        ClassWriter cw = Probes4.begin(name);
        MethodVisitor mv = ctor(cw);
        Label d2 = new Label();
        live(mv, s);
        mv.visitVarInsn(ALOAD, 0); storeOrPop(mv, s); mv.visitJumpInsn(GOTO, d2);
        mv.visitLabel(d2); mv.visitVarInsn(ALOAD, 0); call(mv); mv.visitInsn(RETURN);
        return Probes4.end(cw, mv, 1, 1);
    }

    /** `iconst_1; newarray int` 0, 1 pushed and stored: `astore_0` or `pop`. */
    static void array(MethodVisitor mv, boolean s) { mv.visitInsn(ICONST_1); mv.visitIntInsn(NEWARRAY, T_INT); storeOrPop(mv, s); }

    /** `goto` 7 at 0; 3 (dead): `iconst_1`, `newarray int` 4, `astore_0` or `pop` 6, falling into 7: `aload_0`, the call 8, `return` 11. */
    static byte[] deadPred(String name, boolean s) {
        ClassWriter cw = Probes4.begin(name);
        MethodVisitor mv = ctor(cw);
        Label l = new Label();
        mv.visitJumpInsn(GOTO, l);
        array(mv, s);
        mv.visitLabel(l); mv.visitVarInsn(ALOAD, 0); call(mv); mv.visitInsn(RETURN);
        return Probes4.end(cw, mv, 1, 1);
    }

    /** `iconst_1; iconst_0; idiv; pop` 0 to 3 under [0, 4) to H (any); `aload_0` 4, the call 5, `aload_0` 8, `astore_0` or `pop` 9,
     *  `return` 10; 11 (dead): `iconst_1`, `newarray int` 12, `astore_0` or `pop` 14, `return` 15, under [11, 16) to H (any); H 16:
     *  `pop`, `aload_0` 17, the call 18, `return` 21. */
    static byte[] deadRange(String name, boolean s) {
        ClassWriter cw = Probes4.begin(name);
        MethodVisitor mv = ctor(cw);
        Label a = new Label(), b = new Label(), ds = new Label(), de = new Label(), h = new Label();
        mv.visitTryCatchBlock(a, b, h, null);
        mv.visitTryCatchBlock(ds, de, h, null);
        mv.visitLabel(a); divide(mv); mv.visitLabel(b);
        mv.visitVarInsn(ALOAD, 0); call(mv); mv.visitVarInsn(ALOAD, 0); storeOrPop(mv, s); mv.visitInsn(RETURN);
        mv.visitLabel(ds); array(mv, s); mv.visitInsn(RETURN); mv.visitLabel(de);
        mv.visitLabel(h); mv.visitInsn(POP); mv.visitVarInsn(ALOAD, 0); call(mv); mv.visitInsn(RETURN);
        return Probes4.end(cw, mv, 2, 1);
    }

    static void divide(MethodVisitor mv) { mv.visitInsn(ICONST_1); mv.visitInsn(ICONST_0); mv.visitInsn(IDIV); mv.visitInsn(POP); }

    /** One entry [0, 13) to H (any) over `iconst_1; iconst_0; idiv; pop` 0 to 3, `goto` 13 at 4 and the dead `iconst_1` 7,
     *  `newarray int` 8, `astore_0` or `pop` 10, `iconst_0` 11, `pop` 12 (after the dead store, still in the range); 13 (a jump target,
     *  also the dead code's successor): `aload_0`, the call 14, `aload_0` 17, `astore_0` or `pop` 18, `return` 19; H 20: `pop`, `aload_0`
     *  21, the call 22, `return` 25. */
    static byte[] inRange(String name, boolean s) {
        ClassWriter cw = Probes4.begin(name);
        MethodVisitor mv = ctor(cw);
        Label a = new Label(), m = new Label(), h = new Label();
        mv.visitTryCatchBlock(a, m, h, null);
        mv.visitLabel(a); divide(mv); mv.visitJumpInsn(GOTO, m);
        array(mv, s); mv.visitInsn(ICONST_0); mv.visitInsn(POP);
        mv.visitLabel(m); mv.visitVarInsn(ALOAD, 0); call(mv); mv.visitVarInsn(ALOAD, 0); storeOrPop(mv, s); mv.visitInsn(RETURN);
        mv.visitLabel(h); mv.visitInsn(POP); mv.visitVarInsn(ALOAD, 0); call(mv); mv.visitInsn(RETURN);
        return Probes4.end(cw, mv, 2, 1);
    }

    /** `goto` 9 at 0; `return` 3 (dead) under the one entry [3, 4) to H (any); H 4: `pop`, `iconst_1` 5, `newarray int` 6, `astore_0`
     *  or `pop` 8, falling into 9 (a jump target): `aload_0`, the call 10, `return` 13. */
    static byte[] deadHandFall(String name, boolean s) {
        ClassWriter cw = Probes4.begin(name);
        MethodVisitor mv = ctor(cw);
        Label r = new Label(), h = new Label(), l = new Label();
        mv.visitTryCatchBlock(r, h, h, null);
        mv.visitJumpInsn(GOTO, l);
        mv.visitLabel(r); mv.visitInsn(RETURN);
        mv.visitLabel(h); mv.visitInsn(POP); array(mv, s);
        mv.visitLabel(l); mv.visitVarInsn(ALOAD, 0); call(mv); mv.visitInsn(RETURN);
        return Probes4.end(cw, mv, 1, 1);
    }

    /** Height 1: `aload_0` 0, `goto` T at 1; `return` 4 (dead) under the one entry [4, 5) to T (any); T 5: `astore_0` or `pop`,
     *  `aload_0` 6, the call 7, `return` 10. Height 2: `iconst_0` 0, `aload_0` 1, `goto` T at 2; `return` 5 (dead) under [5, 6) to T;
     *  T 6: `astore_0` or `pop`, `pop` 7, `aload_0` 8, the call 9, `return` 12. */
    static byte[] catchJump(String name, boolean s, boolean two) {
        ClassWriter cw = Probes4.begin(name);
        MethodVisitor mv = ctor(cw);
        Label r = new Label(), e = new Label(), t = new Label();
        mv.visitTryCatchBlock(r, e, t, null);
        if (two) { mv.visitInsn(ICONST_0); }
        mv.visitVarInsn(ALOAD, 0); mv.visitJumpInsn(GOTO, t);
        mv.visitLabel(r); mv.visitInsn(RETURN); mv.visitLabel(e);
        mv.visitLabel(t); storeOrPop(mv, s);
        if (two) { mv.visitInsn(POP); }
        mv.visitVarInsn(ALOAD, 0); call(mv); mv.visitInsn(RETURN);
        return Probes4.end(cw, mv, 2, 1);
    }

    /** `iconst_1; iconst_0; idiv; pop` 0 to 3 under [0, 4) to H (any); `aload_0` 4, the call 5, `aload_0` 8, `astore_0` or `pop` 9,
     *  `return` 10; H 11: `pop`, `aload_0` 12, the call 13, `return` 16; 17 (dead): `aload_0`, the call 18, `return` 21. */
    static byte[] handDeadTail(String name, boolean s) {
        ClassWriter cw = Probes4.begin(name);
        MethodVisitor mv = ctor(cw);
        Label a = new Label(), b = new Label(), h = new Label();
        mv.visitTryCatchBlock(a, b, h, null);
        mv.visitLabel(a); divide(mv); mv.visitLabel(b);
        mv.visitVarInsn(ALOAD, 0); call(mv); mv.visitVarInsn(ALOAD, 0); storeOrPop(mv, s); mv.visitInsn(RETURN);
        mv.visitLabel(h); mv.visitInsn(POP); mv.visitVarInsn(ALOAD, 0); call(mv); mv.visitInsn(RETURN);
        mv.visitVarInsn(ALOAD, 0); call(mv); mv.visitInsn(RETURN);
        return Probes4.end(cw, mv, 2, 1);
    }

    /** `iconst_1; iconst_0; idiv; pop` 0 to 3 under [0, 4) to H (any); `aload_0` 4, the call 5, `aload_0` 8, `astore_0` or `pop` 9,
     *  `return` 10; 11 (dead): `aload_0`, [`aload_0` 12, `astore_0` 13,] falling into H (12, or 14): the call, `return`. */
    static byte[] prefix(String name, boolean s, boolean between) {
        ClassWriter cw = Probes4.begin(name);
        MethodVisitor mv = ctor(cw);
        Label a = new Label(), b = new Label(), h = new Label();
        mv.visitTryCatchBlock(a, b, h, null);
        mv.visitLabel(a); divide(mv); mv.visitLabel(b);
        mv.visitVarInsn(ALOAD, 0); call(mv); mv.visitVarInsn(ALOAD, 0); storeOrPop(mv, s); mv.visitInsn(RETURN);
        mv.visitVarInsn(ALOAD, 0);
        if (between) { mv.visitVarInsn(ALOAD, 0); mv.visitVarInsn(ASTORE, 0); }
        mv.visitLabel(h); call(mv); mv.visitInsn(RETURN);
        return Probes4.end(cw, mv, 2, 1);
    }
}
