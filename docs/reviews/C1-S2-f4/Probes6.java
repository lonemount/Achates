import java.nio.file.*;
import java.util.*;
import org.objectweb.asm.*;

/**
 * C1-S2-f4 reviewer probes, rounds 4 and 5 (the person's fourth and fifth): L21's round-4 text (81fdf06b) on what round 4 touched
 * (the domain's clause on the tool's links, (i), (ii), (iv), the Why, Elsewhere, walk 2), and, round 5, the round-5 text
 * (4e259a6f) on F10's repair: the domain's condition on the method's code (a frame that the transform drops, or the type state at
 * a nop in a handler's range, names a class; below 50 a reached nop with a reached reference), what it gives (every link that
 * verifies the class's code keeps its outcome and work), walk 3 and the lemma (docs/notes/c1-s2-f4.md, sections 21 to 31). Built
 * and judged as Probes4's and Probes5's are (review/M2-T2b's Nop.stripped, the text's transform; Nop.document; Klass.domain, round
 * 5: L12's form linked both ways and the condition read from the class file, with L38.4's form and L12's definitions as checks of
 * the consequence; Klass, round 4; Nop.stripCompare). Round 5 claims F10, F10b, F10e, F10c, F10d and A9 {@code domain} (the
 * condition leaves them out), adds the architect's R1, M1 and V1 as section 30 places them, and the reviewer's X probes. For
 * every probe the L12-form link of each class with nops is recorded both ways (the names the loader is asked for, in order, and
 * the classes it defines): the text's "loads the same classes" is read on that record. Claims:
 * <ul>
 * <li>{@code inside}, {@code outside}, {@code domain}: as in Probes4 and Probes5, for every method of the probe's ids unless
 *     {@link Probe#per} names a method's own; a {@code domain} probe that the set reads in the domain, or whose consequence
 *     fails ("CONSEQUENCE"), stands;</li>
 * <li>{@code M}: a measurement of the pinned JVM's verifier (the order of its checks), printed apart and not counted;</li>
 * <li>{@code N7}, {@code N8}: the product against a rule that needs no nop (N7: L19 (d) on a caller that only the structurer
 *     refuses, the note's section 24; N8, this round: section 7's step 2 run beside a link row of step 1 when the link itself,
 *     verification or L12's work bound, says not linked, where a load failure stops step 2 as section 7 says), judged by
 *     the reviewer's derivation of the first id's record ({@link #DERIVED}, both ways), printed apart and not counted.</li>
 * </ul>
 * The walk's probes (W1a, W1b, W2a, W2b) are placed as the note's section 25 places them. The probes named F10 were round 4's
 * finding, and stood against the round-4 text; round 5's condition leaves them out of the domain. The rest is what was tried and
 * held. The exit status is 1 while any counted probe stands.
 * Usage (through probe.sh): Probes6 <out dir> [<probe name> ...]
 */
public class Probes6 {
    static final int PS = Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC;
    record Probe(String name, String claim, Probes4.Mk mk, List<String> ids, Map<String, String> per, String what) {
        Probe(String name, String claim, Probes4.Mk mk, List<String> ids, String what) { this(name, claim, mk, ids, Map.of(), what); }
    }

    /** The reviewer's derivation of the first id's record, for the N7 and N8 probes: {with the nops, without them}. */
    static final Map<String, String[]> DERIVED = new HashMap<>();

    static byte[] empty(String internal, String sup, int version, int flags, String... itfs) {
        ClassWriter cw = new ClassWriter(0);
        cw.visit(version, Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER | flags, internal, null, sup, itfs.length == 0 ? null : itfs);
        cw.visitEnd();
        return cw.toByteArray();
    }

    static MethodVisitor method(ClassWriter cw, int access, String name, String desc) { MethodVisitor mv = cw.visitMethod(access, name, desc, null, null); mv.visitCode(); return mv; }

    /** `iload_0; ireturn`, then dead code: a nop with the frame [Lfirst;] and, with the frame [Lsecond;], `iconst_0; ireturn`. */
    static void deadFramesAtNop(MethodVisitor mv, String first, String second) {
        mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitInsn(Opcodes.IRETURN);
        mv.visitFrame(Opcodes.F_FULL, 1, new Object[] {first}, 0, new Object[0]);
        mv.visitInsn(Opcodes.NOP);
        mv.visitFrame(Opcodes.F_FULL, 1, new Object[] {second}, 0, new Object[0]);
        mv.visitInsn(Opcodes.ICONST_0); mv.visitInsn(Opcodes.IRETURN);
        mv.visitMaxs(1, 1); mv.visitEnd();
    }

    /** Dead code with an empty frame after `iload_0; ireturn`: `iconst_0; pop; new <cls>; pop; iconst_0; ireturn`. */
    static void deadNew(MethodVisitor mv, String cls) {
        mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitInsn(Opcodes.IRETURN);
        mv.visitFrame(Opcodes.F_FULL, 0, new Object[0], 0, new Object[0]);
        mv.visitInsn(Opcodes.ICONST_0); mv.visitInsn(Opcodes.POP);
        mv.visitTypeInsn(Opcodes.NEW, cls); mv.visitInsn(Opcodes.POP);
        mv.visitInsn(Opcodes.ICONST_0); mv.visitInsn(Opcodes.IRETURN);
        mv.visitMaxs(1, 1); mv.visitEnd();
    }

    /** The A chain (pk/A0 extends Object, pk/Ai extends pk/A(i-1)) and the T chain below pk/C (pk/T1 extends pk/C), into the map. */
    static void chains(Map<String, byte[]> out, String pk, int n, int m) {
        for (int i = 0; i < n; i++) out.put(pk + "/A" + i, empty(pk + "/A" + i, i == 0 ? "java/lang/Object" : pk + "/A" + (i - 1), 52, 0));
        for (int j = 1; j <= m; j++) out.put(pk + "/T" + j, empty(pk + "/T" + j, j == 1 ? pk + "/C" : pk + "/T" + (j - 1), 52, 0));
    }

    /**
     * F10's classes. pk/S; pk/C extends pk/S, whose f(I)I is `iload_0; ireturn` and then dead code: a nop with the frame
     * [Lpk/A(n-1);] and, with the frame [Lpk/A(n-2);], `iconst_0; pop; new pk/T(m); pop; iconst_0; ireturn`; the A chain of n and the
     * T chain of m below pk/C; and pk/C's k(I)I, `iload_0; ireturn`. The nop's fall-through to the next frame makes the verifier of C check A(n-1) against A(n-2), which
     * loads the A chain; without the nop that check is gone. L12's work W (P(X) = 1 + P of the superclass; Object 1): Link(C)
     * defines S (2) and C (3), and with the nop the A chain, n(n+3)/2; Link(T(m)) defines S, C and the T chain, 3m + m(m+1)/2, and
     * links C on the way (HotSpot links the supertypes first), so with the nop the A chain too.
     */
    static Map<String, byte[]> f10(String pk, int n, int m) {
        Map<String, byte[]> out = new LinkedHashMap<>();
        out.put(pk + "/S", empty(pk + "/S", "java/lang/Object", 52, 0));
        ClassWriter cw = new ClassWriter(0);
        cw.visit(52, Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER, pk + "/C", null, pk + "/S", null);
        MethodVisitor mv = method(cw, PS, "f", "(I)I");
        mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitInsn(Opcodes.IRETURN);
        mv.visitFrame(Opcodes.F_FULL, 1, new Object[] {pk + "/A" + (n - 1)}, 0, new Object[0]);
        mv.visitInsn(Opcodes.NOP);
        mv.visitFrame(Opcodes.F_FULL, 1, new Object[] {pk + "/A" + (n - 2)}, 0, new Object[0]);
        mv.visitInsn(Opcodes.ICONST_0); mv.visitInsn(Opcodes.POP);
        mv.visitTypeInsn(Opcodes.NEW, pk + "/T" + m); mv.visitInsn(Opcodes.POP);
        mv.visitInsn(Opcodes.ICONST_0); mv.visitInsn(Opcodes.IRETURN);
        mv.visitMaxs(1, 1); mv.visitEnd();
        mv = method(cw, PS, "k", "(I)I");   // lifted both ways: the product's own Link(C), which L12 asks before it translates k
        mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitInsn(Opcodes.IRETURN); mv.visitMaxs(1, 1); mv.visitEnd();
        cw.visitEnd();
        out.put(pk + "/C", cw.toByteArray());
        chains(out, pk, n, m);
        return out;
    }


    /** `iload_0; ireturn`, then dead code: a nop with the frame [] [first] and, with the frame [] [second], `pop; iconst_0; ireturn`. */
    static void deadStackAtNop(MethodVisitor mv, Object first, Object second) {
        mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitInsn(Opcodes.IRETURN);
        mv.visitFrame(Opcodes.F_FULL, 0, new Object[0], 1, new Object[] {first});
        mv.visitInsn(Opcodes.NOP);
        mv.visitFrame(Opcodes.F_FULL, 0, new Object[0], 1, new Object[] {second});
        mv.visitInsn(Opcodes.POP); mv.visitInsn(Opcodes.ICONST_0); mv.visitInsn(Opcodes.IRETURN);
        mv.visitMaxs(1, 1); mv.visitEnd();
    }

    /** L12's form of loader (Klass.Loader) that also records every name it is asked for, in order (an image name is answered by the parent and defined by no loader of the tool's). */
    static final class Rec extends ClassLoader {
        final Map<String, byte[]> classes; final List<String> asked = new ArrayList<>(), defined = new ArrayList<>();
        Rec(Map<String, byte[]> classes) { super(ClassLoader.getPlatformClassLoader()); this.classes = classes; }
        @Override protected Class<?> loadClass(String name, boolean resolve) throws ClassNotFoundException { asked.add(name.replace('.', '/')); return super.loadClass(name, resolve); }
        @Override protected Class<?> findClass(String name) throws ClassNotFoundException {
            byte[] b = classes.get(name.replace('.', '/'));
            if (b == null) throw new ClassNotFoundException(name);
            defined.add(name.replace('.', '/'));
            return defineClass(name, b, 0, b.length);
        }
    }

    /** The L12-form link of the class, with what the loader was asked for and what it defined. */
    static String loads(Map<String, byte[]> classes, String internal) {
        Rec r = new Rec(classes);
        String o;
        try { o = Klass.link(new Klass.Loader(classes), internal); } catch (Throwable t) { o = "the tool's: " + t; }
        // the recording loader again, for the record (Klass.link takes its own Loader; the outcomes agree, both fresh)
        Class<?> c = null;
        try { c = Class.forName(internal.replace('/', '.'), false, r); java.lang.invoke.MethodHandles.privateLookupIn(c, java.lang.invoke.MethodHandles.lookup()).findStatic(c, "achates;link", java.lang.invoke.MethodType.methodType(void.class)); } catch (Throwable t) { }
        return o + "; asked " + r.asked + "; defined " + r.defined;
    }

    static String rsn(String code, String detail, int at) { return "{\"code\":\"" + code + "\"" + (detail == null ? "" : ",\"detail\":\"" + detail + "\"") + ",\"at\":" + at + "}"; }

    static List<Probe> probes() {
        List<Probe> ps = new ArrayList<>();
        // ---- the walk's probes (the note's section 24), placed as section 25 places them
        ps.add(new Probe("W1a-narrowArgDeadNop", "outside", () -> {
            // version 49: f(I)I is `iload_0; invokestatic g(Z)I; ireturn` and a dead nop at the end (no table entry at it); g(Z)I is
            // `iload_0; ireturn`. With the nop step 2 refuses f (case 4), so L19 (d) is not asked; without it (d) is, and p0 is not
            // shown in range of Z: UNKNOWN_EXTERNAL
            ClassWriter cw = Probes5.begin("p/W1a", 49);
            MethodVisitor mv = method(cw, PS, "f", "(I)I");
            mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitMethodInsn(Opcodes.INVOKESTATIC, "p/W1a", "g", "(Z)I", false); mv.visitInsn(Opcodes.IRETURN);
            mv.visitInsn(Opcodes.NOP);
            Probes5.end(mv);
            mv = method(cw, PS, "g", "(Z)I"); mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitInsn(Opcodes.IRETURN); Probes5.end(mv);
            return Probes5.done(cw, "p/W1a");
        }, List.of("p.W1a#f(I)I", "p.W1a#g(Z)I"), Map.of("g(Z)I", "inside"), "W1, outside by (iv)'s second clause: UNSUPPORTED_INSN:nop with the nop, UNKNOWN_EXTERNAL:g without (Elsewhere names it)"));
        ps.add(new Probe("W1b-narrowArgBeforeCycle", "outside", () -> {
            // version 52: f(II)I is `iload_1; invokestatic g(Z)I; pop`, then T1's cycle (Probes4): `iload_0; ifeq B; A: nop; B: goto C;
            // C: goto A`. With the nop case 6 (IRREDUCIBLE_CFG, and N7 beside it on the product); without it an empty loop, and (d)
            // gives UNKNOWN_EXTERNAL:g
            ClassWriter cw = Probes5.begin("p/W1b", 52);
            MethodVisitor mv = method(cw, PS, "f", "(II)I");
            Label a = new Label(), b = new Label(), c = new Label();
            mv.visitVarInsn(Opcodes.ILOAD, 1); mv.visitMethodInsn(Opcodes.INVOKESTATIC, "p/W1b", "g", "(Z)I", false); mv.visitInsn(Opcodes.POP);
            mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitJumpInsn(Opcodes.IFEQ, b);
            mv.visitLabel(a); mv.visitInsn(Opcodes.NOP);
            mv.visitLabel(b); mv.visitJumpInsn(Opcodes.GOTO, c);
            mv.visitLabel(c); mv.visitJumpInsn(Opcodes.GOTO, a);
            Probes5.end(mv);
            mv = method(cw, PS, "g", "(Z)I"); mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitInsn(Opcodes.IRETURN); Probes5.end(mv);
            return Probes5.done(cw, "p/W1b");
        }, List.of("p.W1b#f(II)I", "p.W1b#g(Z)I"), Map.of("g(Z)I", "inside"), "W1 at case 6, outside by (iv)'s second clause"));
        ps.add(new Probe("W2a-ownConstantFramesAtNop", "domain", () -> {
            // version 52: p/W2a declares K = 7 (ConstantValue); m()I is `getstatic p/W2a.K I; ireturn`, then dead code: a nop with
            // [Lp/A;] on the stack and `iconst_0; ireturn` with [Lp/B;] (p/A extends p/B, on the class path). L38.4 links p/W2a
            // alone: with the nop the check loads p/B (NoClassDefFoundError), without it the class links
            ClassWriter cw = new ClassWriter(0);
            cw.visit(52, Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER, "p/W2a", null, "java/lang/Object", null);
            cw.visitField(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC | Opcodes.ACC_FINAL, "K", "I", null, 7).visitEnd();
            MethodVisitor mv = method(cw, PS, "m", "()I");
            mv.visitFieldInsn(Opcodes.GETSTATIC, "p/W2a", "K", "I"); mv.visitInsn(Opcodes.IRETURN);
            mv.visitFrame(Opcodes.F_FULL, 0, new Object[0], 1, new Object[] {"p/A"});
            mv.visitInsn(Opcodes.NOP);
            mv.visitFrame(Opcodes.F_FULL, 0, new Object[0], 1, new Object[] {"p/B"});
            mv.visitInsn(Opcodes.ICONST_0); mv.visitInsn(Opcodes.IRETURN);
            mv.visitMaxs(2, 0); mv.visitEnd();
            cw.visitEnd();
            return Map.of("p/W2a", cw.toByteArray(), "p/A", empty("p/A", "p/B", 52, 0), "p/B", empty("p/B", "java/lang/Object", 52, 0));
        }, List.of("p.W2a#m()I"), "W2: L38.4's link of p/W2a differs (outside the domain since round 4): CLINIT_SIDE_EFFECT with the nop, UNSUPPORTED_INSN:iconst_0 without"));
        ps.add(new Probe("W2b-otherReadsFramesAtNop", "domain", () -> {
            // p/E's r()I reads p/W2b.K (= 7); p/W2b's m()I (not requested) has W2a's dead code
            ClassWriter cw = new ClassWriter(0);
            cw.visit(52, Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER, "p/W2b", null, "java/lang/Object", null);
            cw.visitField(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC | Opcodes.ACC_FINAL, "K", "I", null, 7).visitEnd();
            MethodVisitor mv = method(cw, PS, "m", "()I");
            mv.visitFieldInsn(Opcodes.GETSTATIC, "p/W2b", "K", "I"); mv.visitInsn(Opcodes.IRETURN);
            mv.visitFrame(Opcodes.F_FULL, 0, new Object[0], 1, new Object[] {"p/A"});
            mv.visitInsn(Opcodes.NOP);
            mv.visitFrame(Opcodes.F_FULL, 0, new Object[0], 1, new Object[] {"p/B"});
            mv.visitInsn(Opcodes.ICONST_0); mv.visitInsn(Opcodes.IRETURN);
            mv.visitMaxs(2, 0); mv.visitEnd();
            cw.visitEnd();
            ClassWriter ce = Probes5.begin("p/E", 52);
            MethodVisitor me = method(ce, PS, "r", "()I");
            me.visitFieldInsn(Opcodes.GETSTATIC, "p/W2b", "K", "I"); me.visitInsn(Opcodes.IRETURN); Probes5.end(me);
            return Map.of("p/W2b", cw.toByteArray(), "p/E", Probes5.done(ce, "p/E").get("p/E"), "p/A", empty("p/A", "p/B", 52, 0), "p/B", empty("p/B", "java/lang/Object", 52, 0));
        }, List.of("p.E#r()I"), "W2 through another class: p/W2b outside the domain (L38.4's link differs): r is CLINIT_SIDE_EFFECT with the nops, lifted with K = 7 without"));

        // ---- F10 (this round): the domain asks the links of the class; a link of a class below it verifies the class's code too
        ps.add(new Probe("F10-subclassLinkWork", "domain", () -> f10("q", 250, 260), List.of("q.C#f(I)I", "q.C#k(I)I"),
                "F10: f is inside (i) to (iv); its class q/C is in the domain (L12's form links it both ways, W 31,630 and 5, and the product lifts k both ways, which needs that link; the tool cannot ask L38.4's link of it, q/S being its superclass, and alone it fails both ways). Its dead `new q/T260` asks L31's Link(T260), which links q/C first: with the nop W reaches 66,340 > 65,536, not linked, UNSUPPORTED_INSN:new (step 1; the product adds step 2's nop, N8); without it 34,715, linked, and step 2 gives UNSUPPORTED_INSN:iconst_0. No case names it, and the domain asks no link of another class"));
        ps.add(new Probe("F10b-otherMethodSubclassLink", "domain", () -> {
            // the same classes with f in another class, u/E, with no nop: `iload_0; ireturn` and dead `new u/T260`; the nop is in
            // u/C's g (the A frames), not requested
            Map<String, byte[]> out = new LinkedHashMap<>();
            out.put("u/S", empty("u/S", "java/lang/Object", 52, 0));
            ClassWriter cw = new ClassWriter(0);
            cw.visit(52, Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER, "u/C", null, "u/S", null);
            deadFramesAtNop(method(cw, PS, "g", "(I)I"), "u/A249", "u/A248");
            cw.visitEnd();
            out.put("u/C", cw.toByteArray());
            ClassWriter ce = new ClassWriter(0);
            ce.visit(52, Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER, "u/E", null, "java/lang/Object", null);
            deadNew(method(ce, PS, "f", "(I)I"), "u/T260");
            ce.visitEnd();
            out.put("u/E", ce.toByteArray());
            chains(out, "u", 250, 260);
            return out;
        }, List.of("u.E#f(I)I"), "F10 through Other methods: f has no nop and is inside; taking u/C.g's nop out changes f's record (UNSUPPORTED_INSN:new / UNSUPPORTED_INSN:iconst_0) through L31's link of u/T260, which Other methods does not name"));
        ps.add(new Probe("F10e-calleeSubclassLink", "domain", () -> {
            // v/C's f(I)I: `iload_0; invokestatic v/E.g()I; iadd; ireturn`, then the dead nop with the A frames and `iconst_0;
            // ireturn`; v/E's g()I: `new v/T260; pop; iconst_0; ireturn` (reached: g is outside (iii), lifted when T260 links)
            Map<String, byte[]> out = new LinkedHashMap<>();
            out.put("v/S", empty("v/S", "java/lang/Object", 52, 0));
            ClassWriter cw = new ClassWriter(0);
            cw.visit(52, Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER, "v/C", null, "v/S", null);
            MethodVisitor mv = method(cw, PS, "f", "(I)I");
            mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitMethodInsn(Opcodes.INVOKESTATIC, "v/E", "g", "()I", false); mv.visitInsn(Opcodes.IADD); mv.visitInsn(Opcodes.IRETURN);
            mv.visitFrame(Opcodes.F_FULL, 1, new Object[] {"v/A249"}, 0, new Object[0]);
            mv.visitInsn(Opcodes.NOP);
            mv.visitFrame(Opcodes.F_FULL, 1, new Object[] {"v/A248"}, 0, new Object[0]);
            mv.visitInsn(Opcodes.ICONST_0); mv.visitInsn(Opcodes.IRETURN);
            mv.visitMaxs(2, 1); mv.visitEnd();
            cw.visitEnd();
            out.put("v/C", cw.toByteArray());
            ClassWriter ce = new ClassWriter(0);
            ce.visit(52, Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER, "v/E", null, "java/lang/Object", null);
            MethodVisitor me = method(ce, PS, "g", "()I");
            me.visitTypeInsn(Opcodes.NEW, "v/T260"); me.visitInsn(Opcodes.POP); me.visitInsn(Opcodes.ICONST_0); me.visitInsn(Opcodes.IRETURN);
            me.visitMaxs(1, 0); me.visitEnd();
            ce.visitEnd();
            out.put("v/E", ce.toByteArray());
            chains(out, "v", 250, 260);
            return out;
        }, List.of("v.C#f(I)I", "v.E#g()I"), Map.of("g()I", "outside"), "F10 through 7.1, against the Why's \"by (iv) no callee's verdict depends on this method's code\": f is inside and calls nothing that reaches it; g's verdict follows f's nop through L31's link of v/T260, so f has UNKNOWN_EXTERNAL:v.E#g()I with its nop and not without (beside case 4)"));
        ps.add(new Probe("F10c-subclassLinkWorkBelow", "domain", () -> f10("r", 200, 260), List.of("r.C#f(I)I"),
                "F10's control: an A chain of 200 (Link(T260) with the nop: W 55,015): linked both ways, so step 2 runs both ways: the dead nop with it, iconst_0 without (case 4)"));
        ps.add(new Probe("F10d-subclassChainShorter", "domain", () -> f10("s", 250, 200), List.of("s.C#f(I)I"),
                "F10's control: a T chain of 200 (Link(T200) with the nop: W 52,330): linked both ways (case 4)"));

        // ---- what held: the domain's reading of "can ask for"; (iv) through a superclass; a method handle; names near t<k>
        ps.add(new Probe("A9-aloneDiffersNotAskable", "domain", () -> {
            // abstract w/C implements java/lang/Runnable (a superinterface: L38.2's class clauses refuse it before L38.4 links it);
            // its f(I)I is `iload_0; ireturn` and the dead nop with frames [Lw/A;], [Lw/B;] (w/A extends w/B, on the class path):
            // alone it fails with the nop and links without, but the tool cannot ask that link of it. L12's form links it both ways
            ClassWriter cw = new ClassWriter(0);
            cw.visit(52, Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER | Opcodes.ACC_ABSTRACT, "w/C", null, "java/lang/Object", new String[] {"java/lang/Runnable"});
            deadFramesAtNop(method(cw, PS, "f", "(I)I"), "w/A", "w/B");
            cw.visitEnd();
            return Map.of("w/C", cw.toByteArray(), "w/A", empty("w/A", "w/B", 52, 0), "w/B", empty("w/B", "java/lang/Object", 52, 0));
        }, List.of("w.C#f(I)I"), "\"each link of the class that the tool can ask for\" read by L38.2: the tool never asks L38.4's link of a class with a superinterface, so the class is in the domain, and f holds (case 4)"));
        ps.add(new Probe("A10-callThroughSubclassOwner", "inside", () -> {
            // version 49: x/C's f(I)I is `iload_0; ifle R; iload_0; iconst_1; isub; invokestatic x/D.f(I)I; ireturn; R: iconst_0;
            // ireturn` and a dead nop; x/D extends x/C and declares no f. The JVM resolves the call to x/C.f (JVMS 5.4.3.3), but L19
            // looks in x/D alone: no callee, so no call reaches f (iv), and UNKNOWN_EXTERNAL:x.D#f(I)I both ways
            ClassWriter cw = Probes5.begin("x/C", 49);
            MethodVisitor mv = method(cw, PS, "f", "(I)I");
            Label r = new Label();
            mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitJumpInsn(Opcodes.IFLE, r);
            mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitInsn(Opcodes.ICONST_1); mv.visitInsn(Opcodes.ISUB);
            mv.visitMethodInsn(Opcodes.INVOKESTATIC, "x/D", "f", "(I)I", false); mv.visitInsn(Opcodes.IRETURN);
            mv.visitLabel(r); mv.visitInsn(Opcodes.ICONST_0); mv.visitInsn(Opcodes.IRETURN);
            mv.visitInsn(Opcodes.NOP);
            Probes5.end(mv);
            return Map.of("x/C", Probes5.done(cw, "x/C").get("x/C"), "x/D", empty("x/D", "x/C", 49, 0));
        }, List.of("x.C#f(I)I"), "(iv) through a superclass: a call that the JVM resolves to the method itself through a subclass's name has no callee (L19), and the record holds (case 4)"));
        ps.add(new Probe("A11-methodHandleOfSelf", "inside", () -> {
            // version 52: f(I)I is `iload_0; nop; ireturn`, then dead code (an empty frame): `ldc MethodHandle(invokestatic y/C.f);
            // pop; iconst_0; ireturn`. No call (7.1): step 1 refuses the ldc both ways
            ClassWriter cw = new ClassWriter(0);
            cw.visit(52, Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER, "y/C", null, "java/lang/Object", null);
            MethodVisitor mv = method(cw, PS, "f", "(I)I");
            mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitInsn(Opcodes.NOP); mv.visitInsn(Opcodes.IRETURN);
            mv.visitFrame(Opcodes.F_FULL, 0, new Object[0], 0, new Object[0]);
            mv.visitLdcInsn(new Handle(Opcodes.H_INVOKESTATIC, "y/C", "f", "(I)I", false)); mv.visitInsn(Opcodes.POP);
            mv.visitInsn(Opcodes.ICONST_0); mv.visitInsn(Opcodes.IRETURN);
            mv.visitMaxs(1, 1); mv.visitEnd();
            cw.visitEnd();
            return Map.of("y/C", cw.toByteArray());
        }, List.of("y.C#f(I)I"), "(iv) and a method reference: a constant method handle of the method itself is no call; UNSUPPORTED_INSN:ldc both ways"));
        for (String[] nm : new String[][] {{"A12-lvtNameT0", "t0"}, {"A12b-lvtNameT01", "t01"}, {"A12c-lvtNameT1Suffix", "t1_1"}, {"A12d-lvtNameUpperT1", "T1"}}) {
            String pk = "z" + nm[0].replaceAll("[^A-Za-z0-9]", "").toLowerCase(Locale.ROOT);
            ps.add(new Probe(nm[0], "inside", () -> {
                // F7's shape: g(); nop; pop; iconst_5; istore_1; iload_1; g(); iadd; ireturn, slot 1 named by the table from the iload_1:
                // case 3's t and a later temporary, beside a local whose name is near a temporary's form but not of it ((ii))
                ClassWriter cw = Probes5.begin(pk + "/C", 52);
                Probes5.g(cw, "()I", Opcodes.ICONST_3, Opcodes.IRETURN);
                MethodVisitor mv = method(cw, PS, "f", "(I)I");
                Label from = new Label(), to = new Label();
                mv.visitMethodInsn(Opcodes.INVOKESTATIC, pk + "/C", "g", "()I", false);
                mv.visitInsn(Opcodes.NOP); mv.visitInsn(Opcodes.POP);
                mv.visitInsn(Opcodes.ICONST_5); mv.visitVarInsn(Opcodes.ISTORE, 1);
                mv.visitLabel(from); mv.visitVarInsn(Opcodes.ILOAD, 1);
                mv.visitMethodInsn(Opcodes.INVOKESTATIC, pk + "/C", "g", "()I", false); mv.visitInsn(Opcodes.IADD);
                mv.visitInsn(Opcodes.IRETURN); mv.visitLabel(to);
                mv.visitLocalVariable(nm[1], "I", null, from, to, 1);
                Probes5.end(mv);
                return Probes5.done(cw, pk + "/C");
            }, List.of(pk + ".C#f(I)I", pk + ".C#g()I"), "names near (ii): a local named " + nm[1] + " is no temporary's form, and case 3 renumbers the temporaries alone"));
        }


        // ---- round 5: the architect's three (the note's section 30), placed as it places them
        ps.add(new Probe("R1-frameLessNopEndsRange", "domain", () -> {
            // version 52: p5/R1.f(Lp5/C;)I is `aconst_null; astore_1`, then the range `aload_0; astore_1; nop`, then `iconst_0;
            // ireturn`; the handler's frame [Lp5/C; Lp5/S;] [Throwable]; p5/C extends p5/S. The astore's handler check reads the
            // state before the store (slot 1 null: no load); the nop's reads the state after it (slot 1 p5/C against p5/S: loads S,
            // then C), which no other instruction in the range checks: channel (c), outside by the condition's second clause
            Map<String, byte[]> out = new LinkedHashMap<>();
            out.put("p5/S", empty("p5/S", "java/lang/Object", 52, 0));
            out.put("p5/C", empty("p5/C", "p5/S", 52, 0));
            ClassWriter cw = new ClassWriter(0);
            cw.visit(52, Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER, "p5/R1", null, "java/lang/Object", null);
            MethodVisitor mv = method(cw, PS, "f", "(Lp5/C;)I");
            Label s = new Label(), e = new Label(), h = new Label();
            mv.visitTryCatchBlock(s, e, h, null);
            mv.visitInsn(Opcodes.ACONST_NULL); mv.visitVarInsn(Opcodes.ASTORE, 1);
            mv.visitLabel(s); mv.visitVarInsn(Opcodes.ALOAD, 0); mv.visitVarInsn(Opcodes.ASTORE, 1); mv.visitInsn(Opcodes.NOP);
            mv.visitLabel(e); mv.visitInsn(Opcodes.ICONST_0); mv.visitInsn(Opcodes.IRETURN);
            mv.visitLabel(h); mv.visitFrame(Opcodes.F_FULL, 2, new Object[] {"p5/C", "p5/S"}, 1, new Object[] {"java/lang/Throwable"});
            mv.visitInsn(Opcodes.POP); mv.visitInsn(Opcodes.ICONST_1); mv.visitInsn(Opcodes.IRETURN);
            mv.visitMaxs(1, 2); mv.visitEnd(); cw.visitEnd();
            out.put("p5/R1", cw.toByteArray());
            return out;
        }, List.of("p5.R1#f(Lp5/C;)I"), "R1 (section 30): a frameless nop that ends a handler's range after an astore: the state at it names p5/C, outside the domain; L12's form defines S and C with the nop, nothing without; alone, not linked with the nop (S missing), linked without"));
        ps.add(new Probe("M1-movedFrameNamesClass", "inside", () -> {
            // version 52: p5/M1.f(I)I is `iload_0; ireturn`, then dead code: a frame [I Lp5/C;] at `goto N`, and at N a frame
            // [I Lp5/S;] on a nop before `iconst_0; ireturn`, which has no frame. The goto's check (C against S) loads S then C both
            // ways; the frame at the nop moves to the iconst_0 and its checks are the same: in the domain, and case 4's lowest dead
            // instruction is the goto both ways
            Map<String, byte[]> out = new LinkedHashMap<>();
            out.put("p5/S", empty("p5/S", "java/lang/Object", 52, 0));
            out.put("p5/C", empty("p5/C", "p5/S", 52, 0));
            ClassWriter cw = new ClassWriter(0);
            cw.visit(52, Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER, "p5/M1", null, "java/lang/Object", null);
            MethodVisitor mv = method(cw, PS, "f", "(I)I");
            Label n = new Label();
            mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitInsn(Opcodes.IRETURN);
            mv.visitFrame(Opcodes.F_FULL, 2, new Object[] {Opcodes.INTEGER, "p5/C"}, 0, new Object[0]);
            mv.visitJumpInsn(Opcodes.GOTO, n);
            mv.visitLabel(n); mv.visitFrame(Opcodes.F_FULL, 2, new Object[] {Opcodes.INTEGER, "p5/S"}, 0, new Object[0]);
            mv.visitInsn(Opcodes.NOP); mv.visitInsn(Opcodes.ICONST_0); mv.visitInsn(Opcodes.IRETURN);
            mv.visitMaxs(1, 2); mv.visitEnd(); cw.visitEnd();
            out.put("p5/M1", cw.toByteArray());
            return out;
        }, List.of("p5.M1#f(I)I"), "M1 (section 30): a moved frame naming a class changes no check: in the domain and inside, UNSUPPORTED_INSN:goto at 2 both ways (case 4)"));
        ps.add(new Probe("V1-oldVerifierMergeAtNop", "domain", () -> {
            // version 49: p5/V1.f(ILp5/A;Lp5/B;Lp5/I;)I stores I, A and B into slot 4 on three paths; the I path goes to X, the A and
            // B paths to the nop N just before X. Type inference merges A and B at N first (loads A, B and their superclass S2), then
            // the merge with the interface I at X gives Object; without the nop I's state reaches X first and each merge into it
            // gives Object without loading A or B: outside by the condition's below-50 clause (a path reaches the nop and references)
            Map<String, byte[]> out = new LinkedHashMap<>();
            out.put("p5/S2", empty("p5/S2", "java/lang/Object", 49, 0));
            out.put("p5/A", empty("p5/A", "p5/S2", 49, 0));
            out.put("p5/B", empty("p5/B", "p5/S2", 49, 0));
            ClassWriter ci = new ClassWriter(0);
            ci.visit(49, Opcodes.ACC_PUBLIC | Opcodes.ACC_INTERFACE | Opcodes.ACC_ABSTRACT, "p5/I", null, "java/lang/Object", null);
            ci.visitEnd();
            out.put("p5/I", ci.toByteArray());
            ClassWriter cw = Probes5.begin("p5/V1", 49);
            MethodVisitor mv = method(cw, PS, "f", "(ILp5/A;Lp5/B;Lp5/I;)I");
            Label l1 = new Label(), l2 = new Label(), n = new Label(), x = new Label();
            mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitJumpInsn(Opcodes.IFEQ, l1);
            mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitInsn(Opcodes.ICONST_1); mv.visitJumpInsn(Opcodes.IF_ICMPEQ, l2);
            mv.visitVarInsn(Opcodes.ALOAD, 3); mv.visitVarInsn(Opcodes.ASTORE, 4); mv.visitJumpInsn(Opcodes.GOTO, x);
            mv.visitLabel(l1); mv.visitVarInsn(Opcodes.ALOAD, 1); mv.visitVarInsn(Opcodes.ASTORE, 4); mv.visitJumpInsn(Opcodes.GOTO, n);
            mv.visitLabel(l2); mv.visitVarInsn(Opcodes.ALOAD, 2); mv.visitVarInsn(Opcodes.ASTORE, 4);
            mv.visitLabel(n); mv.visitInsn(Opcodes.NOP);
            mv.visitLabel(x); mv.visitInsn(Opcodes.ICONST_0); mv.visitInsn(Opcodes.IRETURN);
            Probes5.end(mv);
            out.put("p5/V1", Probes5.done(cw, "p5/V1").get("p5/V1"));
            return out;
        }, List.of("p5.V1#f(ILp5/A;Lp5/B;Lp5/I;)I"), "V1 (section 30): type inference's merge at a reached nop: outside the domain; L12's form defines A, S2, B, I with the nop and I alone without"));

        // ---- round 5, the reviewer's: a fourth way for a nop to change a link? the lemma's cases; the wording
        ps.add(new Probe("X1-primArrayDroppedFrameCloneable", "inside", () -> {
            // version 52: f(I)I is `iload_0; ireturn`, then dead code: a nop with [I on the stack, then, with java/lang/Cloneable on
            // the stack, `pop; iconst_0; ireturn`. The dropped frame names no class ([I is an array of a primitive type): in the
            // domain. Its check against the next frame ([I against Cloneable) resolves java/lang/Cloneable through the loader with
            // the nop and not without: an image class, defined by no loader of the tool's, so the outcome and W are the same (the
            // lemma's primitive-array case); the record is case 4's
            ClassWriter cw = new ClassWriter(0);
            cw.visit(52, Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER, "x1/C", null, "java/lang/Object", null);
            deadStackAtNop(method(cw, PS, "f", "(I)I"), "[I", "java/lang/Cloneable");
            cw.visitEnd();
            return Map.of("x1/C", cw.toByteArray());
        }, List.of("x1.C#f(I)I"), "the lemma, a primitive array against Cloneable at a dropped frame: an image class is asked of the loader with the nop only; the record holds (case 4), and L12's form defines nothing either way"));
        ps.add(new Probe("X1b-primArrayDroppedFrameSerializable", "inside", () -> {
            ClassWriter cw = new ClassWriter(0);
            cw.visit(52, Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER, "x1b/C", null, "java/lang/Object", null);
            deadStackAtNop(method(cw, PS, "f", "(I)I"), "[J", "java/io/Serializable");
            cw.visitEnd();
            return Map.of("x1b/C", cw.toByteArray());
        }, List.of("x1b.C#f(I)I"), "the lemma, [J against Serializable at a dropped frame: the same, with java/io/Serializable"));
        ps.add(new Probe("X2-primArray2DDroppedFrameObjectArray", "inside", () -> {
            // [[I (element type int, JVMS 2.4: names no class) against [Ljava/lang/Object; at the next frame: no load either way
            ClassWriter cw = new ClassWriter(0);
            cw.visit(52, Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER, "x2/C", null, "java/lang/Object", null);
            deadStackAtNop(method(cw, PS, "f", "(I)I"), "[[I", "[Ljava/lang/Object;");
            cw.visitEnd();
            return Map.of("x2/C", cw.toByteArray());
        }, List.of("x2.C#f(I)I"), "the lemma's enumeration: a two-dimensional primitive array against an array of Object (a target the lemma's list of the kept frame's entries leaves out): in the domain, holds"));
        ps.add(new Probe("X2b-primArray2DDroppedFrameCloneableArray", "inside", () -> {
            ClassWriter cw = new ClassWriter(0);
            cw.visit(52, Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER, "x2b/C", null, "java/lang/Object", null);
            deadStackAtNop(method(cw, PS, "f", "(I)I"), "[[I", "[Ljava/lang/Cloneable;");
            cw.visitEnd();
            return Map.of("x2b/C", cw.toByteArray());
        }, List.of("x2b.C#f(I)I"), "the lemma's enumeration: [[I against [Ljava/lang/Cloneable; (the components compared: [I against Cloneable, an image class): in the domain, holds"));
        ps.add(new Probe("X3-nopAtZeroInRange", "domain", () -> {
            // version 52: x3/C.f(Lx3/A;)I has the range [0, 2): `nop; iconst_0`, then `ireturn`; the handler's frame [Lx3/B;]
            // [Throwable] (x3/A extends x3/B). The nop at offset 0 has no frame and no instruction before it: the text's "the state
            // that the instruction before it leaves" names none, and the state is the method's initial frame (slot 0 x3/A). Its
            // check loads B then A; so does the iconst_0's: the same classes both ways. The set reads the initial frame, outside
            Map<String, byte[]> out = new LinkedHashMap<>();
            out.put("x3/B", empty("x3/B", "java/lang/Object", 52, 0));
            out.put("x3/A", empty("x3/A", "x3/B", 52, 0));
            ClassWriter cw = new ClassWriter(0);
            cw.visit(52, Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER, "x3/C", null, "java/lang/Object", null);
            MethodVisitor mv = method(cw, PS, "f", "(Lx3/A;)I");
            Label s = new Label(), e = new Label(), h = new Label();
            mv.visitTryCatchBlock(s, e, h, null);
            mv.visitLabel(s); mv.visitInsn(Opcodes.NOP); mv.visitInsn(Opcodes.ICONST_0);
            mv.visitLabel(e); mv.visitInsn(Opcodes.IRETURN);
            mv.visitLabel(h); mv.visitFrame(Opcodes.F_FULL, 1, new Object[] {"x3/B"}, 1, new Object[] {"java/lang/Throwable"});
            mv.visitInsn(Opcodes.POP); mv.visitInsn(Opcodes.ICONST_1); mv.visitInsn(Opcodes.IRETURN);
            mv.visitMaxs(1, 1); mv.visitEnd(); cw.visitEnd();
            out.put("x3/C", cw.toByteArray());
            return out;
        }, List.of("x3.C#f(Lx3/A;)I"), "wording: a frameless nop at offset 0 in a range has no instruction before it; its state is the initial frame, which the set reads (outside); the links are the same both ways (the next instruction of the range checks the same locals)"));
        ps.add(new Probe("X4-handlerCheckOrder", "M", () -> {
            // version 52: x4/C.f(Lx4/A;Lx4/A2;)I is `aload_1`, the range `invokestatic x4/Q.m(Lx4/B2;)V`, then `iconst_0; ireturn`;
            // the handler's frame [Lx4/B; Lx4/A2;] [Throwable]; x4/A extends x4/B, x4/A2 extends x4/B2. The instruction's rule
            // checks A2 against B2 (loads B2, A2); its handler check checks slot 0's A against B (loads B, A). The order the loader
            // is asked in says which HotSpot does first at an instruction that is not a store
            Map<String, byte[]> out = new LinkedHashMap<>();
            out.put("x4/B", empty("x4/B", "java/lang/Object", 52, 0)); out.put("x4/A", empty("x4/A", "x4/B", 52, 0));
            out.put("x4/B2", empty("x4/B2", "java/lang/Object", 52, 0)); out.put("x4/A2", empty("x4/A2", "x4/B2", 52, 0));
            ClassWriter cw = new ClassWriter(0);
            cw.visit(52, Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER, "x4/C", null, "java/lang/Object", null);
            MethodVisitor mv = method(cw, PS, "f", "(Lx4/A;Lx4/A2;)I");
            Label s = new Label(), e = new Label(), h = new Label();
            mv.visitTryCatchBlock(s, e, h, null);
            mv.visitVarInsn(Opcodes.ALOAD, 1);
            mv.visitLabel(s); mv.visitMethodInsn(Opcodes.INVOKESTATIC, "x4/Q", "m", "(Lx4/B2;)V", false);
            mv.visitLabel(e); mv.visitInsn(Opcodes.ICONST_0); mv.visitInsn(Opcodes.IRETURN);
            mv.visitLabel(h); mv.visitFrame(Opcodes.F_FULL, 2, new Object[] {"x4/B", "x4/A2"}, 1, new Object[] {"java/lang/Throwable"});
            mv.visitInsn(Opcodes.POP); mv.visitInsn(Opcodes.ICONST_1); mv.visitInsn(Opcodes.IRETURN);
            mv.visitMaxs(1, 2); mv.visitEnd(); cw.visitEnd();
            out.put("x4/C", cw.toByteArray());
            return out;
        }, List.of("x4.C#f(Lx4/A;Lx4/A2;)I"), "walk 3's order: the loads at the invokestatic in a range: B, A before B2, A2 means the handler check comes first; after means it follows the instruction's rule"));
        ps.add(new Probe("X4b-handlerCheckAfterStore", "M", () -> {
            // version 52: x4b/C.f(Lx4b/A;Lx4b/A2;)I is `aload_1`, the range `astore_2`, then `iconst_0; ireturn`; the handler's
            // frame [Lx4b/A; Lx4b/A2; Lx4b/B2;] [Throwable]. Before the store slot 2 is top, which no class type accepts: the class
            // links only if the store's handler check reads the state after it
            Map<String, byte[]> out = new LinkedHashMap<>();
            out.put("x4b/B", empty("x4b/B", "java/lang/Object", 52, 0)); out.put("x4b/A", empty("x4b/A", "x4b/B", 52, 0));
            out.put("x4b/B2", empty("x4b/B2", "java/lang/Object", 52, 0)); out.put("x4b/A2", empty("x4b/A2", "x4b/B2", 52, 0));
            ClassWriter cw = new ClassWriter(0);
            cw.visit(52, Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER, "x4b/C", null, "java/lang/Object", null);
            MethodVisitor mv = method(cw, PS, "f", "(Lx4b/A;Lx4b/A2;)I");
            Label s = new Label(), e = new Label(), h = new Label();
            mv.visitTryCatchBlock(s, e, h, null);
            mv.visitVarInsn(Opcodes.ALOAD, 1);
            mv.visitLabel(s); mv.visitVarInsn(Opcodes.ASTORE, 2);
            mv.visitLabel(e); mv.visitInsn(Opcodes.ICONST_0); mv.visitInsn(Opcodes.IRETURN);
            mv.visitLabel(h); mv.visitFrame(Opcodes.F_FULL, 3, new Object[] {"x4b/A", "x4b/A2", "x4b/B2"}, 1, new Object[] {"java/lang/Throwable"});
            mv.visitInsn(Opcodes.POP); mv.visitInsn(Opcodes.ICONST_1); mv.visitInsn(Opcodes.IRETURN);
            mv.visitMaxs(1, 3); mv.visitEnd(); cw.visitEnd();
            out.put("x4b/C", cw.toByteArray());
            return out;
        }, List.of("x4b.C#f(Lx4b/A;Lx4b/A2;)I"), "walk 3's order at a store: linked means the handler check reads the state after the store; not linked (top against B2) means before it"));
        ps.add(new Probe("X5-v50DroppedFrame", "inside", () -> {
            // A9's shape at class-file version 50: a dead nop with the frames [Lx5/A;], [Lx5/B;] (x5/A extends x5/B): the type
            // checker loads B, A with the nop and not without, but L12 makes every link that would verify a version-50 class the
            // JVM's choice, decided first: VERIFIER_CHOICE both ways, whatever the code (the condition has no clause at 50)
            ClassWriter cw = new ClassWriter(0);
            cw.visit(50, Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER, "x5/C", null, "java/lang/Object", null);
            deadFramesAtNop(method(cw, PS, "f", "(I)I"), "x5/A", "x5/B");
            cw.visitEnd();
            return Map.of("x5/C", cw.toByteArray(), "x5/A", empty("x5/A", "x5/B", 52, 0), "x5/B", empty("x5/B", "java/lang/Object", 52, 0));
        }, List.of("x5.C#f(I)I"), "version 50: the JVM's choice whatever the code; the record is the same both ways"));
        ps.add(new Probe("X5b-v50SubclassLinkWork", "inside", () -> {
            // F10's classes with q/S and q/C at version 50 (the chains at 52): Link(T260)'s V(T) holds C, so it is the JVM's choice
            // before the work bound is applied, both ways; so is Link(C) for k
            Map<String, byte[]> out = new LinkedHashMap<>();
            out.put("x5b/S", empty("x5b/S", "java/lang/Object", 50, 0));
            ClassWriter cw = new ClassWriter(0);
            cw.visit(50, Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER, "x5b/C", null, "x5b/S", null);
            MethodVisitor mv = method(cw, PS, "f", "(I)I");
            mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitInsn(Opcodes.IRETURN);
            mv.visitFrame(Opcodes.F_FULL, 1, new Object[] {"x5b/A249"}, 0, new Object[0]);
            mv.visitInsn(Opcodes.NOP);
            mv.visitFrame(Opcodes.F_FULL, 1, new Object[] {"x5b/A248"}, 0, new Object[0]);
            mv.visitInsn(Opcodes.ICONST_0); mv.visitInsn(Opcodes.POP);
            mv.visitTypeInsn(Opcodes.NEW, "x5b/T260"); mv.visitInsn(Opcodes.POP);
            mv.visitInsn(Opcodes.ICONST_0); mv.visitInsn(Opcodes.IRETURN);
            mv.visitMaxs(1, 1); mv.visitEnd();
            mv = method(cw, PS, "k", "(I)I"); mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitInsn(Opcodes.IRETURN); mv.visitMaxs(1, 1); mv.visitEnd();
            cw.visitEnd();
            out.put("x5b/C", cw.toByteArray());
            chains(out, "x5b", 250, 260);
            return out;
        }, List.of("x5b.C#f(I)I", "x5b.C#k(I)I"), "version 50 below the work bound's shape: Link(T260) and Link(C) are the JVM's choice both ways, so F10's mechanism never runs"));
        ps.add(new Probe("X6-droppedFrameToTop", "domain", () -> {
            // a dropped frame [Lx6/A;] whose next frame has top in that slot: no check loads a class either way, and the links are
            // the same; the condition still leaves it out (it reads the dropped frame, not what it is checked against)
            ClassWriter cw = new ClassWriter(0);
            cw.visit(52, Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER, "x6/C", null, "java/lang/Object", null);
            MethodVisitor mv = method(cw, PS, "f", "(I)I");
            mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitInsn(Opcodes.IRETURN);
            mv.visitFrame(Opcodes.F_FULL, 1, new Object[] {"x6/A"}, 0, new Object[0]);
            mv.visitInsn(Opcodes.NOP);
            mv.visitFrame(Opcodes.F_FULL, 1, new Object[] {Opcodes.TOP}, 0, new Object[0]);
            mv.visitInsn(Opcodes.ICONST_0); mv.visitInsn(Opcodes.IRETURN);
            mv.visitMaxs(1, 1); mv.visitEnd(); cw.visitEnd();
            return Map.of("x6/C", cw.toByteArray(), "x6/A", empty("x6/A", "java/lang/Object", 52, 0));
        }, List.of("x6.C#f(I)I"), "the condition is sufficient, not necessary: a dropped frame naming a class, checked against top, loads nothing; outside the domain as the text reads it, and the records are the same"));
        ps.add(new Probe("X7-frameAtNopEndsRange", "domain", () -> {
            // channel (c) with a frame: dead code `[null] s: iconst_0; ifeq N; iconst_0; pop; N: [Lx7/A;] nop; X: iconst_0; ireturn`,
            // the range [s, X) and the handler's frame [Lx7/B;] [Throwable] (x7/A extends x7/B). The states before N have null in
            // slot 0 (no load against B); the nop's state, its frame, has A: its handler check loads B then A with the nop; without
            // it the frame moves to X, outside the range, and nothing loads
            Map<String, byte[]> out = new LinkedHashMap<>();
            out.put("x7/B", empty("x7/B", "java/lang/Object", 52, 0));
            out.put("x7/A", empty("x7/A", "x7/B", 52, 0));
            ClassWriter cw = new ClassWriter(0);
            cw.visit(52, Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER, "x7/C", null, "java/lang/Object", null);
            MethodVisitor mv = method(cw, PS, "f", "(I)I");
            Label s = new Label(), n = new Label(), x = new Label(), h = new Label();
            mv.visitTryCatchBlock(s, x, h, null);
            mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitInsn(Opcodes.IRETURN);
            mv.visitLabel(s); mv.visitFrame(Opcodes.F_FULL, 1, new Object[] {Opcodes.NULL}, 0, new Object[0]);
            mv.visitInsn(Opcodes.ICONST_0); mv.visitJumpInsn(Opcodes.IFEQ, n); mv.visitInsn(Opcodes.ICONST_0); mv.visitInsn(Opcodes.POP);
            mv.visitLabel(n); mv.visitFrame(Opcodes.F_FULL, 1, new Object[] {"x7/A"}, 0, new Object[0]);
            mv.visitInsn(Opcodes.NOP);
            mv.visitLabel(x); mv.visitInsn(Opcodes.ICONST_0); mv.visitInsn(Opcodes.IRETURN);
            mv.visitLabel(h); mv.visitFrame(Opcodes.F_FULL, 1, new Object[] {"x7/B"}, 1, new Object[] {"java/lang/Throwable"});
            mv.visitInsn(Opcodes.POP); mv.visitInsn(Opcodes.ICONST_1); mv.visitInsn(Opcodes.IRETURN);
            mv.visitMaxs(1, 1); mv.visitEnd(); cw.visitEnd();
            out.put("x7/C", cw.toByteArray());
            return out;
        }, List.of("x7.C#f(I)I"), "channel (c) with a frame at the nop that moves out of the range: outside by the condition's second clause; L12's form defines B, A with the nop and nothing without; alone, the outcomes differ"));
        ps.add(new Probe("X8-oldVerifierDeadNopRefs", "outside", () -> {
            // version 49: x8/C.f(ILx8/A;Lx8/B;)I merges A and B into slot 3 (type inference loads them both ways), then returns; a
            // dead nop follows. No path reaches a nop: in the domain by the first alternative of the below-50 clause; outside (iii)
            Map<String, byte[]> out = new LinkedHashMap<>();
            out.put("x8/S", empty("x8/S", "java/lang/Object", 49, 0));
            out.put("x8/A", empty("x8/A", "x8/S", 49, 0));
            out.put("x8/B", empty("x8/B", "x8/S", 49, 0));
            ClassWriter cw = Probes5.begin("x8/C", 49);
            MethodVisitor mv = method(cw, PS, "f", "(ILx8/A;Lx8/B;)I");
            Label l = new Label(), x = new Label();
            mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitJumpInsn(Opcodes.IFEQ, l);
            mv.visitVarInsn(Opcodes.ALOAD, 1); mv.visitVarInsn(Opcodes.ASTORE, 3); mv.visitJumpInsn(Opcodes.GOTO, x);
            mv.visitLabel(l); mv.visitVarInsn(Opcodes.ALOAD, 2); mv.visitVarInsn(Opcodes.ASTORE, 3);
            mv.visitLabel(x); mv.visitInsn(Opcodes.ICONST_0); mv.visitInsn(Opcodes.IRETURN);
            mv.visitInsn(Opcodes.NOP);
            Probes5.end(mv);
            out.put("x8/C", Probes5.done(cw, "x8/C").get("x8/C"));
            return out;
        }, List.of("x8.C#f(ILx8/A;Lx8/B;)I"), "below 50, a dead nop in code with references: in the domain (no path reaches a nop), the same definitions both ways; outside (iii)"));
        ps.add(new Probe("X9-oldVerifierReachedNopInts", "inside", () -> {
            // version 49: f(II)I: `iload_0; ifeq N; iload_1; istore_0; N: nop; iload_0; ireturn`: a reached nop, ints only
            ClassWriter cw = Probes5.begin("x9/C", 49);
            MethodVisitor mv = method(cw, PS, "f", "(II)I");
            Label n = new Label();
            mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitJumpInsn(Opcodes.IFEQ, n); mv.visitVarInsn(Opcodes.ILOAD, 1); mv.visitVarInsn(Opcodes.ISTORE, 0);
            mv.visitLabel(n); mv.visitInsn(Opcodes.NOP); mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitInsn(Opcodes.IRETURN);
            Probes5.end(mv);
            return Probes5.done(cw, "x9/C");
        }, List.of("x9.C#f(II)I"), "below 50, a reached nop with no reference where a path reaches: in the domain and inside, the same record"));
        ps.add(new Probe("X10-uninitializedAtDroppedFrame", "inside", () -> {
            // version 52: `iload_0; ireturn`, then dead code: `new x10/K`, a nop with the frame [I] [uninitialized(the new)], then
            // with the same frame `dup; invokespecial x10/K.<init>()V; pop; iconst_0; ireturn`. The dropped frame names no class
            // (an uninitialized type); the offset its uninitialized type names moves with the new
            Map<String, byte[]> out = new LinkedHashMap<>();
            out.put("x10/K", empty("x10/K", "java/lang/Object", 52, 0));
            ClassWriter cw = new ClassWriter(0);
            cw.visit(52, Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER, "x10/C", null, "java/lang/Object", null);
            MethodVisitor mv = method(cw, PS, "f", "(I)I");
            Label nw = new Label();
            mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitInsn(Opcodes.IRETURN);
            mv.visitFrame(Opcodes.F_FULL, 1, new Object[] {Opcodes.INTEGER}, 0, new Object[0]);
            mv.visitLabel(nw); mv.visitTypeInsn(Opcodes.NEW, "x10/K");
            mv.visitFrame(Opcodes.F_FULL, 1, new Object[] {Opcodes.INTEGER}, 1, new Object[] {nw});
            mv.visitInsn(Opcodes.NOP);
            mv.visitFrame(Opcodes.F_FULL, 1, new Object[] {Opcodes.INTEGER}, 1, new Object[] {nw});
            mv.visitInsn(Opcodes.DUP); mv.visitMethodInsn(Opcodes.INVOKESPECIAL, "x10/K", "<init>", "()V", false); mv.visitInsn(Opcodes.POP);
            mv.visitInsn(Opcodes.ICONST_0); mv.visitInsn(Opcodes.IRETURN);
            mv.visitMaxs(2, 1); mv.visitEnd(); cw.visitEnd();
            out.put("x10/C", cw.toByteArray());
            return out;
        }, List.of("x10.C#f(I)I"), "an uninitialized type in a dropped frame, and its offset: in the domain, the same record (case 4's lowest dead instruction is the new)"));
        ps.add(new Probe("X12-incomingCheckAtDroppedFrame", "domain", () -> {
            // dead code: `[] [Lx12/A2;] goto N; N: [] [Lx12/A;] nop; X: [] [Object] pop; iconst_0; ireturn` (x12/A2 extends x12/A).
            // The dropped frame's check against the next (A against Object) loads nothing; the goto's check into it (A2 against A)
            // loads A then A2 with the nop, and without it (A2 against Object) nothing: the channel is the check into the dropped
            // frame, which the JVM sentence's last clause does not name; the condition covers it (the frame names A)
            Map<String, byte[]> out = new LinkedHashMap<>();
            out.put("x12/A", empty("x12/A", "java/lang/Object", 52, 0));
            out.put("x12/A2", empty("x12/A2", "x12/A", 52, 0));
            ClassWriter cw = new ClassWriter(0);
            cw.visit(52, Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER, "x12/C", null, "java/lang/Object", null);
            MethodVisitor mv = method(cw, PS, "f", "(I)I");
            Label n = new Label();
            mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitInsn(Opcodes.IRETURN);
            mv.visitFrame(Opcodes.F_FULL, 0, new Object[0], 1, new Object[] {"x12/A2"});
            mv.visitJumpInsn(Opcodes.GOTO, n);
            mv.visitLabel(n); mv.visitFrame(Opcodes.F_FULL, 0, new Object[0], 1, new Object[] {"x12/A"});
            mv.visitInsn(Opcodes.NOP);
            mv.visitFrame(Opcodes.F_FULL, 0, new Object[0], 1, new Object[] {"java/lang/Object"});
            mv.visitInsn(Opcodes.POP); mv.visitInsn(Opcodes.ICONST_0); mv.visitInsn(Opcodes.IRETURN);
            mv.visitMaxs(1, 1); mv.visitEnd(); cw.visitEnd();
            out.put("x12/C", cw.toByteArray());
            return out;
        }, List.of("x12.C#f(I)I"), "wording: the check into a dropped frame (a branch's state against it) is the channel here, not the frame's check against the next; outside by the condition"));
        // ---- apart: N7 (the note's section 24), N8 (this round), both without a nop
        ps.add(new Probe("N7-narrowArgIrreducible", "N7", () -> {
            // f(II)I: `iload_1; invokestatic g(Z)I; pop; iload_0; ifeq B; A: iinc 0 1; goto B; B: iinc 0 -1; iload_0; ifne A; iload_0;
            // ireturn` (offsets 0, 1, 4, 5, 6, A 9, 12, B 15, 18, 19, 22, 23). Blocks 0 (0-6), 1 (A), 2 (B), 3 (22); rpo 0, 1, 2, 3;
            // 2 -> 1 retreats and 1 does not dominate 2: IRREDUCIBLE_CFG at 9 (13.2). Steps 1 to 3 refuse f, so L19 (d) is not asked
            // and the call links by (a) to (c): IRREDUCIBLE_CFG alone
            ClassWriter cw = Probes5.begin("p/N7", 52);
            MethodVisitor mv = method(cw, PS, "f", "(II)I");
            Label a = new Label(), b = new Label();
            mv.visitVarInsn(Opcodes.ILOAD, 1); mv.visitMethodInsn(Opcodes.INVOKESTATIC, "p/N7", "g", "(Z)I", false); mv.visitInsn(Opcodes.POP);
            mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitJumpInsn(Opcodes.IFEQ, b);
            mv.visitLabel(a); mv.visitIincInsn(0, 1); mv.visitJumpInsn(Opcodes.GOTO, b);
            mv.visitLabel(b); mv.visitIincInsn(0, -1); mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitJumpInsn(Opcodes.IFNE, a);
            mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitInsn(Opcodes.IRETURN);
            Probes5.end(mv);
            mv = method(cw, PS, "g", "(Z)I"); mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitInsn(Opcodes.IRETURN); Probes5.end(mv);
            return Probes5.done(cw, "p/N7");
        }, List.of("p.N7#f(II)I", "p.N7#g(Z)I"), "N7: L19 (d) is decided only for a caller that steps 1 to 3 do not refuse; the structurer refuses f, so IRREDUCIBLE_CFG alone"));
        String n7 = "{\"id\":\"p.N7#f(II)I\",\"compiler\":\"assembler\",\"refused\":[" + rsn("IRREDUCIBLE_CFG", null, 9) + "]}";
        DERIVED.put("N7-narrowArgIrreducible", new String[] {n7, n7});
        ps.add(new Probe("N7c-inRangeArgIrreducible", "N7", () -> {
            // N7's control: the same with `iconst_1` (in range of Z, 3.2.3) for `iload_1`, one byte too: the offsets stay
            ClassWriter cw = Probes5.begin("p/N7c", 52);
            MethodVisitor mv = method(cw, PS, "f", "(II)I");
            Label a = new Label(), b = new Label();
            mv.visitInsn(Opcodes.ICONST_1); mv.visitMethodInsn(Opcodes.INVOKESTATIC, "p/N7c", "g", "(Z)I", false); mv.visitInsn(Opcodes.POP);
            mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitJumpInsn(Opcodes.IFEQ, b);
            mv.visitLabel(a); mv.visitIincInsn(0, 1); mv.visitJumpInsn(Opcodes.GOTO, b);
            mv.visitLabel(b); mv.visitIincInsn(0, -1); mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitJumpInsn(Opcodes.IFNE, a);
            mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitInsn(Opcodes.IRETURN);
            Probes5.end(mv);
            mv = method(cw, PS, "g", "(Z)I"); mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitInsn(Opcodes.IRETURN); Probes5.end(mv);
            return Probes5.done(cw, "p/N7c");
        }, List.of("p.N7c#f(II)I", "p.N7c#g(Z)I"), "N7's control: an argument in range: IRREDUCIBLE_CFG alone (so N7's UNKNOWN_EXTERNAL is (d)'s)"));
        String n7c = "{\"id\":\"p.N7c#f(II)I\",\"compiler\":\"assembler\",\"refused\":[" + rsn("IRREDUCIBLE_CFG", null, 9) + "]}";
        DERIVED.put("N7c-inRangeArgIrreducible", new String[] {n7c, n7c});
        ps.add(new Probe("N8-deadNewOverWork", "N8", () -> {
            // no nop: f(I)I is `iload_0; ireturn` and dead `iconst_0; pop; new p/Z360; pop; iconst_0; ireturn`; p/Z360 ends a chain of
            // 361 classes (Z0 extends Object): L12's W is 361 * 364 / 2 = 65,702 > 65,536, so Link(Z360) is not linked, a link row
            // of step 1 (L31), and step 2 does not run: UNSUPPORTED_INSN:new alone
            Map<String, byte[]> m = new LinkedHashMap<>();
            ClassWriter cw = new ClassWriter(0);
            cw.visit(52, Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER, "p/N8", null, "java/lang/Object", null);
            deadNew(method(cw, PS, "f", "(I)I"), "p/Z360");
            cw.visitEnd();
            m.put("p/N8", cw.toByteArray());
            for (int i = 0; i <= 360; i++) m.put("p/Z" + i, empty("p/Z" + i, i == 0 ? "java/lang/Object" : "p/Z" + (i - 1), 52, 0));
            return m;
        }, List.of("p.N8#f(I)I"), "N8: section 7, step 2 runs only if step 1 found nothing; a link that L12's work bound ends is not linked (L31: UNSUPPORTED_INSN:new, step 1)"));
        String n8 = "{\"id\":\"p.N8#f(I)I\",\"compiler\":\"assembler\",\"refused\":[" + rsn("UNSUPPORTED_INSN", "new", 4) + "]}";
        DERIVED.put("N8-deadNewOverWork", new String[] {n8, n8});
        ps.add(new Probe("N8c-deadNewNotLinked", "N8", () -> {
            // N8's control: p/N8c's dead `new p/N8x`, p/N8x extends p/N8gone, which is not on the class path: not linked by the load
            ClassWriter cw = new ClassWriter(0);
            cw.visit(52, Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER, "p/N8c", null, "java/lang/Object", null);
            deadNew(method(cw, PS, "f", "(I)I"), "p/N8x");
            cw.visitEnd();
            return Map.of("p/N8c", cw.toByteArray(), "p/N8x", empty("p/N8x", "p/N8gone", 52, 0));
        }, List.of("p.N8c#f(I)I"), "N8's control: a link that the load ends (p/N8gone is not on the class path): UNSUPPORTED_INSN:new alone, as section 7 says, and so the product"));
        String n8c = "{\"id\":\"p.N8c#f(I)I\",\"compiler\":\"assembler\",\"refused\":[" + rsn("UNSUPPORTED_INSN", "new", 4) + "]}";
        DERIVED.put("N8c-deadNewNotLinked", new String[] {n8c, n8c});
        ps.add(new Probe("N8b-deadNewVerifyError", "N8", () -> {
            // N8 by verification: p/N8b's dead `new p/N8y`, an object class whose static bad()V is `aconst_null; areturn`: the
            // verifier refuses p/N8y when Link(N8y) links it (not linked by the link, not by the load)
            ClassWriter cw = new ClassWriter(0);
            cw.visit(52, Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER, "p/N8b", null, "java/lang/Object", null);
            deadNew(method(cw, PS, "f", "(I)I"), "p/N8y");
            cw.visitEnd();
            ClassWriter cy = new ClassWriter(0);
            cy.visit(52, Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER, "p/N8y", null, "java/lang/Object", null);
            MethodVisitor mv = method(cy, PS, "bad", "()V");
            mv.visitInsn(Opcodes.ACONST_NULL); mv.visitInsn(Opcodes.ARETURN); mv.visitMaxs(1, 0); mv.visitEnd();
            cy.visitEnd();
            return Map.of("p/N8b", cw.toByteArray(), "p/N8y", cy.toByteArray());
        }, List.of("p.N8b#f(I)I"), "N8 by verification: Link(N8y) is not linked (VerifyError), a link row of step 1, so step 2 does not run: UNSUPPORTED_INSN:new alone"));
        String n8b = "{\"id\":\"p.N8b#f(I)I\",\"compiler\":\"assembler\",\"refused\":[" + rsn("UNSUPPORTED_INSN", "new", 4) + "]}";
        DERIVED.put("N8b-deadNewVerifyError", new String[] {n8b, n8b});
        return ps;
    }

    static String flat(String s) { return s == null ? null : s.replaceAll("\\s+", ""); }

    public static void main(String[] a) throws Exception {
        Path out = Path.of(a[0]);
        Files.createDirectories(out);
        Set<String> only = new HashSet<>(Arrays.asList(a).subList(1, a.length));
        List<String> stands = new ArrayList<>(), holds = new ArrayList<>(), aside = new ArrayList<>(), apart = new ArrayList<>();
        for (Probe p : probes()) {
            if (!only.isEmpty() && !only.contains(p.name())) continue;
            long t0 = System.nanoTime();
            Map<String, byte[]> cw = p.mk().make();
            Map<String, byte[]> bare = Nop.stripped(cw);
            Path dir = out.resolve(p.name());
            Files.createDirectories(dir);
            for (var e : cw.entrySet()) if (Nop.nopCount(Map.of(e.getKey(), e.getValue())) > 0 || cw.size() < 8) {
                Files.write(dir.resolve(e.getKey().replace('/', '_') + ".class"), e.getValue());
                Files.write(dir.resolve(e.getKey().replace('/', '_') + "-bare.class"), bare.get(e.getKey()));
            }
            String id = p.ids().get(0);
            System.out.println("== " + p.name() + " (" + String.join(", ", p.ids()) + "; " + cw.size() + " class(es), " + Nop.nopCount(cw) + " nops; the text: " + p.claim() + (p.per().isEmpty() ? "" : ", " + p.per()) + ")");
            String dom;
            try { dom = Klass.domain(cw, bare); } catch (Throwable t) { dom = "the domain check fails: " + t; }
            System.out.println("   the domain (round 5: L12's form linked both ways, and the condition on the code; L38.4's form and L12's definitions as the consequence): " + (dom == null ? "in it" : dom.startsWith("CONSEQUENCE") ? "in it, and " + dom : "outside: " + dom));
            for (String n : Klass.notes) System.out.println("   note: " + n);
            for (String c : cw.keySet()) if (cw.size() <= 8 || Nop.nopCount(Map.of(c, cw.get(c))) > 0) {
                System.out.println("   L12's form of " + c + " with the nops:    " + loads(cw, c));
                System.out.println("   L12's form of " + c + " without them:     " + loads(bare, c));
            }
            boolean stand;
            String d1 = null, d2 = null;
            try { d1 = Nop.document(cw, p.ids(), "assembler"); } catch (Throwable t) { System.out.println("   the product's lift fails with the nops: " + t); }
            try { d2 = Nop.document(bare, p.ids(), "assembler"); } catch (Throwable t) { System.out.println("   the product's lift fails without the nops: " + t); }
            System.out.println("   product with:    " + (d1 == null ? null : Probes4.compact(d1)));
            System.out.println("   product without: " + (d2 == null ? null : Probes4.compact(d2)));
            if (d1 != null && d2 != null) System.out.println("   the records, `at` apart: " + (Probes4.compact(d1).replaceAll("\"at\":\\d+", "").equals(Probes4.compact(d2).replaceAll("\"at\":\\d+", "")) ? "equal" : "differ"));
            for (String x : p.ids()) {
                String k;
                try { k = Klass.read(cw, x).describe(); } catch (Throwable t) { k = "fails: " + t; }
                System.out.println("   Klass (the class (i) to (iv), round 4, from the class file with its nops), " + x + ": " + k);
            }
            if (p.claim().equals("domain")) stand = dom == null || dom.startsWith("CONSEQUENCE");
            else if (p.claim().equals("M")) stand = false;
            else if (p.claim().startsWith("N")) {
                String[] want = DERIVED.get(p.name());
                boolean w1 = d1 != null && flat(d1).contains(flat(want[0])), w2 = d2 != null && flat(d2).contains(flat(want[1]));
                stand = !w1 || !w2;
                System.out.println("   the reviewer's derivation of " + id + ": with " + (w1 ? "= the product's" : want[0]) + "; without " + (w2 ? "= the product's" : want[1]));
            }
            else if (dom != null || d1 == null || d2 == null) stand = true;
            else {
                int before = Nop.fails;
                Map<String, String> declared = new HashMap<>(), claims = new HashMap<>(p.per());
                for (String x : p.ids()) declared.put(x.substring(x.indexOf('#') + 1), "none");
                if (p.name().startsWith("W1b")) declared.put("f(II)I", "member");
                claims.put("*", p.claim());
                Nop.stripCompare(p.name(), d1, d2, cw, declared, claims);
                stand = Nop.fails > before;
            }
            String verdict = (stand ? "STANDS " : "holds  ") + p.claim() + ": " + p.what() + String.format(" (%.1f s)", (System.nanoTime() - t0) / 1e9);
            if (p.claim().startsWith("N")) { apart.add(p.name() + (stand ? " STANDS" : " holds")); System.out.println("   (apart, not counted) " + verdict); }
            else if (p.claim().equals("M")) { apart.add(p.name() + " measured"); System.out.println("   (a measurement, not counted) " + verdict); }
            else if (p.claim().equals("domain") && !stand) { aside.add(p.name()); System.out.println("   (outside the domain, as claimed) " + verdict); }
            else { (stand ? stands : holds).add(p.name()); System.out.println("   " + verdict); }
        }
        System.out.println("== apart, not counted (N7 and N8, the product against L19 (d) and section 7, for the person after step 7; the measurements): " + apart);
        System.out.println("== outside the domain, as claimed: " + aside.size() + " " + aside);
        System.out.println("== judged against the round-5 text: " + stands.size() + " stand " + stands + ", " + holds.size() + " hold " + holds);
        System.exit(stands.isEmpty() ? 0 : 1);
    }
}
