import java.nio.file.*;
import java.util.*;
import org.objectweb.asm.*;

/**
 * C1-S2-f4 reviewer probes, round 3: L21's round-3 text (main...C1-S2-f4, 1fbbb940) against 2.5 (its walk and its Unique step),
 * L1, L10, L15, L19, L38.3, section 7 and 7.1, at the places the round-3 text and the note's sections 15 to 18 changed. Built and
 * judged as Probes4's are (review/M2-T2b's Nop.stripped, the text's transform; Nop.document; Klass.domain; Klass; Nop.stripCompare),
 * with one more claim:
 * <ul>
 * <li>{@code inside}, {@code outside}, {@code domain}: as in Probes4.</li>
 * <li>{@code derived}: in the domain, inside the class, and both of the product's documents equal the reviewer's derivation
 *     ({@link #DERIVED}, whitespace aside), for a probe whose records differ by a channel the text names that the set's strip
 *     check does not model (Other methods through L38.3).</li>
 * </ul>
 * The probes named F7, F8 and F9 are round 3's findings: each was inside round 3's (i) to (iii), in the domain, and its record
 * changes when its nops go, by no case of the six and by no channel of Other methods. Round 4 (81fdf06b; the note's section 25)
 * places them outside: F7 and F7b by (ii) (a table name t<k>), F8 and F8b by (i) (named <clinit>), F9 and F9b by (iv) (a call that
 * reaches the method), so their claim is now {@code outside} and Klass (round 4) must read them so; their records differ as
 * Elsewhere names it. The rest is what was tried and held. The exit status is 1 while any probe stands.
 * Usage (through probe.sh): Probes5 <out dir> [<probe name> ...]
 */
public class Probes5 {
    static final int PS = Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC;
    record Probe(String name, String claim, Probes4.Mk mk, List<String> ids, String what) {}

    static ClassWriter begin(String internal, int version) {
        ClassWriter cw = Probes4.writer(version);
        cw.visit(version, Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER, internal, null, "java/lang/Object", null);
        return cw;
    }
    static MethodVisitor method(ClassWriter cw, int access, String name, String desc) { MethodVisitor mv = cw.visitMethod(access, name, desc, null, null); mv.visitCode(); return mv; }
    static void end(MethodVisitor mv) { mv.visitMaxs(0, 0); mv.visitEnd(); }
    static Map<String, byte[]> done(ClassWriter cw, String internal) { cw.visitEnd(); return Map.of(internal, cw.toByteArray()); }
    static void g(ClassWriter cw, String desc, int konst, int ret) { MethodVisitor mv = method(cw, PS, "g", desc); mv.visitInsn(konst); mv.visitInsn(ret); end(mv); }
    static void line(MethodVisitor mv, int n) { Label x = new Label(); mv.visitLabel(x); mv.visitLineNumber(n, x); }

    /** The reviewer's derivation of both documents, for the `derived` probes: {with the nops, without them}. */
    static final Map<String, String[]> DERIVED = new HashMap<>();

    static List<Probe> probes() {
        List<Probe> ps = new ArrayList<>();
        // ---- F7: 2.5's Unique step, with case 3's temporary (a name that 2.5 makes unique moves to another variable)
        ps.add(new Probe("F7-case3TempTakesLocalName", "outside", () -> {
            // f(I)I: g(); nop; pop; iconst_5; istore_1; iload_1; ireturn. Slot 1 is `t1` in the LocalVariableTable from the iload_1 (the
            // instruction after the store: 2.5's local entry), which is not right after a nop. With the nop, case 3's `t` is created at
            // the call and named t1 first; the local is needed at the istore_1 and its LocalVariableTable name t1 is taken: Unique gives
            // t1_1. Without the nop there is no `t`, and the local is t1.
            ClassWriter cw = begin("p/F7", 52);
            g(cw, "()I", Opcodes.ICONST_3, Opcodes.IRETURN);
            MethodVisitor mv = method(cw, PS, "f", "(I)I");
            Label from = new Label(), to = new Label();
            mv.visitMethodInsn(Opcodes.INVOKESTATIC, "p/F7", "g", "()I", false);
            mv.visitInsn(Opcodes.NOP); mv.visitInsn(Opcodes.POP);
            mv.visitInsn(Opcodes.ICONST_5); mv.visitVarInsn(Opcodes.ISTORE, 1);
            mv.visitLabel(from); mv.visitVarInsn(Opcodes.ILOAD, 1); mv.visitInsn(Opcodes.IRETURN); mv.visitLabel(to);
            mv.visitLocalVariable("t1", "I", null, from, to, 1);
            end(mv);
            return done(cw, "p/F7");
        }, List.of("p.F7#f(I)I", "p.F7#g()I"), "F7: case 3's t takes the name t1 first, and Unique (2.5, step 3) renames the local t1 of slot 1 to t1_1 with the nop; without it the local is t1. A local's name changes: no case names it"));
        ps.add(new Probe("F7b-case3TempSuffix", "outside", () -> {
            // f(I)I: g(); nop; pop; g(); ireturn, the parameter named t2 (offset 0). With the nop the later temporary is the second,
            // t2, taken by the parameter: t2_1. Without it it is the first, t1.
            ClassWriter cw = begin("p/F7b", 52);
            g(cw, "()I", Opcodes.ICONST_3, Opcodes.IRETURN);
            MethodVisitor mv = method(cw, PS, "f", "(I)I");
            Label from = new Label(), to = new Label();
            mv.visitLabel(from);
            mv.visitMethodInsn(Opcodes.INVOKESTATIC, "p/F7b", "g", "()I", false);
            mv.visitInsn(Opcodes.NOP); mv.visitInsn(Opcodes.POP);
            mv.visitMethodInsn(Opcodes.INVOKESTATIC, "p/F7b", "g", "()I", false);
            mv.visitInsn(Opcodes.IRETURN); mv.visitLabel(to);
            mv.visitLocalVariable("t2", "I", null, from, to, 0);
            end(mv);
            return done(cw, "p/F7b");
        }, List.of("p.F7b#f(I)I", "p.F7b#g()I"), "F7, a temporary: the second temporary's name is t2_1 with the nop (t2 is the parameter's), t1 without: its number is one higher, as case 3 says, and Unique gives it a suffix that the case does not say"));
        // ---- F8: L38.3 reads the method's own code when the method is its class's initializer
        ps.add(new Probe("F8-clinitReadsOwnConstant", "outside", () -> {
            // <clinit>()V of p/F8: nop; getstatic p/F8.K I; pop; return (K public static final int). Requested. With the nop L38.3's
            // grammar fails on this very method, so its read of K is CLINIT_SIDE_EFFECT; without it the grammar holds, extraction
            // gives K, and the method is lifted.
            ClassWriter cw = begin("p/F8", 52);
            cw.visitField(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC | Opcodes.ACC_FINAL, "K", "I", null, null).visitEnd();
            MethodVisitor mv = method(cw, Opcodes.ACC_STATIC, "<clinit>", "()V");
            mv.visitInsn(Opcodes.NOP);
            mv.visitFieldInsn(Opcodes.GETSTATIC, "p/F8", "K", "I");
            mv.visitInsn(Opcodes.POP); mv.visitInsn(Opcodes.RETURN);
            end(mv);
            return done(cw, "p/F8");
        }, List.of("p.F8#<clinit>()V"), "F8: a requested class initializer that reads its own class's constant: refused CLINIT_SIDE_EFFECT with its nop (L38.3 reads this method's code), lifted without; no case, and Other methods speaks of another method's code"));
        ps.add(new Probe("F8b-clinitReadsOwnConstantLater", "outside", () -> {
            // the same with the nop after the read and a branch: iconst_1; ifeq R; getstatic K; pop; R: nop; return
            ClassWriter cw = begin("p/F8b", 52);
            cw.visitField(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC | Opcodes.ACC_FINAL, "K", "I", null, null).visitEnd();
            MethodVisitor mv = method(cw, Opcodes.ACC_STATIC, "<clinit>", "()V");
            Label r = new Label();
            mv.visitInsn(Opcodes.ICONST_1); mv.visitJumpInsn(Opcodes.IFEQ, r);
            mv.visitFieldInsn(Opcodes.GETSTATIC, "p/F8b", "K", "I"); mv.visitInsn(Opcodes.POP);
            mv.visitLabel(r); mv.visitInsn(Opcodes.NOP); mv.visitInsn(Opcodes.RETURN);
            end(mv);
            return done(cw, "p/F8b");
        }, List.of("p.F8b#<clinit>()V"), "F8, the nop elsewhere in the initializer (a block of its own, after the read): the same"));
        // ---- F9: 7.1 through the method's own verdict (a call to itself, or a cycle of calls through it)
        ps.add(new Probe("F9-selfCallDeadNop", "outside", () -> {
            // version 49: f(I)I: iload_0; ifle R; iload_0; iconst_1; isub; invokestatic f(I)I; ireturn; R: iconst_0; ireturn; nop (dead,
            // no table entry at it: in the domain, H1's shape). Case 4 refuses f with the nop, so f is not in M* and its call of
            // itself is UNKNOWN_EXTERNAL:f as well (7.1, step 4). Without the nop f is lifted.
            ClassWriter cw = begin("p/F9", 49);
            MethodVisitor mv = method(cw, PS, "f", "(I)I");
            Label r = new Label();
            mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitJumpInsn(Opcodes.IFLE, r);
            mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitInsn(Opcodes.ICONST_1); mv.visitInsn(Opcodes.ISUB);
            mv.visitMethodInsn(Opcodes.INVOKESTATIC, "p/F9", "f", "(I)I", false); mv.visitInsn(Opcodes.IRETURN);
            mv.visitLabel(r); mv.visitInsn(Opcodes.ICONST_0); mv.visitInsn(Opcodes.IRETURN);
            mv.visitInsn(Opcodes.NOP);
            end(mv);
            return done(cw, "p/F9");
        }, List.of("p.F9#f(I)I"), "F9: case 4 on a method that calls itself: with the nop UNKNOWN_EXTERNAL:p.F9#f(I)I beside UNSUPPORTED_INSN:nop, without it lifted; case 4 names the second reason only, and Other methods is another method's code"));
        ps.add(new Probe("F9b-callCycleDeadNop", "outside", () -> {
            // version 49: f calls h, h calls f; only f has a (dead) nop. With it f is refused (case 4), so h is not in M*, and f's call
            // of h is UNKNOWN_EXTERNAL:h: h's code has no nop, so Other methods does not apply, and no case names it.
            ClassWriter cw = begin("p/F9b", 49);
            MethodVisitor mv = method(cw, PS, "f", "(I)I");
            Label r = new Label();
            mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitJumpInsn(Opcodes.IFLE, r);
            mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitMethodInsn(Opcodes.INVOKESTATIC, "p/F9b", "h", "(I)I", false); mv.visitInsn(Opcodes.IRETURN);
            mv.visitLabel(r); mv.visitInsn(Opcodes.ICONST_0); mv.visitInsn(Opcodes.IRETURN);
            mv.visitInsn(Opcodes.NOP);
            end(mv);
            mv = method(cw, PS, "h", "(I)I");
            mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitInsn(Opcodes.ICONST_1); mv.visitInsn(Opcodes.ISUB);
            mv.visitMethodInsn(Opcodes.INVOKESTATIC, "p/F9b", "f", "(I)I", false); mv.visitInsn(Opcodes.IRETURN);
            end(mv);
            return done(cw, "p/F9b");
        }, List.of("p.F9b#f(I)I", "p.F9b#h(I)I"), "F9 through a cycle: f's record gains UNKNOWN_EXTERNAL:p.F9b#h(I)I with its own nop (h's verdict follows f's); h's change is Other methods'"));

        // ---- what held: the class's boundary under (iii)
        ps.add(new Probe("A1-longBrokenBySecondSlot", "inside", () -> {
            // lconst_0; lstore_1; iconst_0; istore_2 (slot 1 becomes top: the long is broken, none of the parenthesis' three ways);
            // then a nop block at a branch target: iload_0; ifeq M; iinc 2 1; M: nop; iload_2; ireturn
            ClassWriter cw = begin("p/A1", 52);
            MethodVisitor mv = method(cw, PS, "f", "(I)I");
            Label m = new Label();
            mv.visitInsn(Opcodes.LCONST_0); mv.visitVarInsn(Opcodes.LSTORE, 1);
            mv.visitInsn(Opcodes.ICONST_0); mv.visitVarInsn(Opcodes.ISTORE, 2);
            mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitJumpInsn(Opcodes.IFEQ, m);
            mv.visitIincInsn(2, 1);
            mv.visitLabel(m); mv.visitInsn(Opcodes.NOP); mv.visitVarInsn(Opcodes.ILOAD, 2); mv.visitInsn(Opcodes.IRETURN);
            end(mv);
            return done(cw, "p/A1");
        }, List.of("p.A1#f(I)I"), "a long broken by a store into its second slot (top, though not one of (iii)'s three named ways): inside, equal"));
        ps.add(new Probe("A2-longFlushAtNopEnd", "inside", () -> {
            // F5's shape with longs: block 0 (line 10) jumps to C with [J, J]; B (line 12), entered with [s0, s1], pop2; dup2; lconst_1;
            // ladd; dup2_x2; pop2 leaves [s0 + 1, s0], then the nop (line 13) ends B: the flush stores s0 to a temporary first
            ClassWriter cw = begin("p/A2", 52);
            MethodVisitor mv = method(cw, PS, "f", "(JI)J");
            Label c = new Label();
            line(mv, 10); mv.visitVarInsn(Opcodes.LLOAD, 0); mv.visitInsn(Opcodes.LCONST_1); mv.visitVarInsn(Opcodes.ILOAD, 2); mv.visitJumpInsn(Opcodes.IFEQ, c);
            line(mv, 12); mv.visitInsn(Opcodes.POP2); mv.visitInsn(Opcodes.DUP2); mv.visitInsn(Opcodes.LCONST_1); mv.visitInsn(Opcodes.LADD); mv.visitInsn(Opcodes.DUP2_X2); mv.visitInsn(Opcodes.POP2);
            line(mv, 13); mv.visitInsn(Opcodes.NOP);
            mv.visitLabel(c); line(mv, 20); mv.visitInsn(Opcodes.LSUB); mv.visitInsn(Opcodes.LRETURN);
            end(mv);
            return done(cw, "p/A2");
        }, List.of("p.A2#f(JI)J"), "two longs (category 2) across a block's edge at a nop that ends it, the flush storing a temporary first: inside, case 2 with its temporary at 13/12"));
        ps.add(new Probe("A3-narrowParamsNops", "inside", () -> {
            // f(ZBCS)I: L7's entry block; nops at the header and the edges; i2b and i2c at nops
            ClassWriter cw = begin("p/A3", 52);
            MethodVisitor mv = method(cw, PS, "f", "(ZBCS)I");
            Label h = new Label(), x = new Label();
            mv.visitLabel(h); mv.visitInsn(Opcodes.NOP);
            mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitJumpInsn(Opcodes.IFEQ, x);
            mv.visitVarInsn(Opcodes.ILOAD, 1); mv.visitInsn(Opcodes.NOP); mv.visitVarInsn(Opcodes.ILOAD, 2); mv.visitInsn(Opcodes.IADD); mv.visitInsn(Opcodes.I2B);
            mv.visitInsn(Opcodes.NOP); mv.visitVarInsn(Opcodes.ISTORE, 1);
            mv.visitInsn(Opcodes.ICONST_0); mv.visitVarInsn(Opcodes.ISTORE, 0);
            mv.visitJumpInsn(Opcodes.GOTO, h);
            mv.visitLabel(x); mv.visitInsn(Opcodes.NOP);
            mv.visitVarInsn(Opcodes.ILOAD, 1); mv.visitVarInsn(Opcodes.ILOAD, 3); mv.visitInsn(Opcodes.IADD); mv.visitInsn(Opcodes.I2C); mv.visitInsn(Opcodes.IRETURN);
            end(mv);
            return done(cw, "p/A3");
        }, List.of("p.A3#f(ZBCS)I"), "boolean, byte, char and short parameters (ints to the analysis; L7's entry block), nops at the header, an operand and the edges, i2b and i2c: inside, equal"));
        ps.add(new Probe("A4-zCallNopPop", "inside", () -> {
            ClassWriter cw = begin("p/A4", 52);
            g(cw, "()Z", Opcodes.ICONST_1, Opcodes.IRETURN);
            MethodVisitor mv = method(cw, PS, "f", "(I)I");
            mv.visitMethodInsn(Opcodes.INVOKESTATIC, "p/A4", "g", "()Z", false); mv.visitInsn(Opcodes.NOP); mv.visitInsn(Opcodes.POP);
            mv.visitMethodInsn(Opcodes.INVOKESTATIC, "p/A4", "g", "()Z", false); mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitInsn(Opcodes.IADD); mv.visitInsn(Opcodes.IRETURN);
            end(mv);
            return done(cw, "p/A4");
        }, List.of("p.A4#f(I)I", "p.A4#g()Z"), "case 3 on a callee that returns Z (t of type I, L19), the later temporary one number higher: holds"));
        ps.add(new Probe("A6-lineZeroAtNop", "inside", () -> {
            // a LineNumberTable entry of line 0 on a nop, the next instruction with none of its own; an earlier entry 5
            ClassWriter cw = begin("p/A6", 52);
            MethodVisitor mv = method(cw, PS, "f", "(I)I");
            Label m = new Label();
            line(mv, 5); mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitJumpInsn(Opcodes.IFEQ, m);
            mv.visitIincInsn(0, 1);
            mv.visitLabel(m); line(mv, 0); mv.visitInsn(Opcodes.NOP); mv.visitIincInsn(0, 2); mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitInsn(Opcodes.IRETURN);
            end(mv);
            return done(cw, "p/A6");
        }, List.of("p.A6#f(I)I"), "a line-0 entry on a nop that starts a block (L10: no line), moved to the next instruction without it: equal"));
        ps.add(new Probe("A7-twoFramesOnOneInstruction", "inside", () -> {
            // version 52: N (a nop, target of the ifeq with slot 1 set) and K (the iinc after it, target of the goto with slot 1 unset)
            // have two frames, [I, I] and [I, top]; without the nop both fall on the iinc and the last, [I, top], is kept
            ClassWriter cw = begin("p/A7", 52);
            MethodVisitor mv = method(cw, PS, "f", "(I)I");
            Label n = new Label(), k = new Label(), b = new Label();
            mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitJumpInsn(Opcodes.IFLT, b);
            mv.visitInsn(Opcodes.ICONST_1); mv.visitVarInsn(Opcodes.ISTORE, 1);
            mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitJumpInsn(Opcodes.IFEQ, n);
            mv.visitVarInsn(Opcodes.ILOAD, 1); mv.visitInsn(Opcodes.IRETURN);
            mv.visitLabel(b); mv.visitJumpInsn(Opcodes.GOTO, k);
            mv.visitLabel(n); mv.visitInsn(Opcodes.NOP);
            mv.visitLabel(k); mv.visitIincInsn(0, 1); mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitInsn(Opcodes.IRETURN);
            end(mv);
            return done(cw, "p/A7");
        }, List.of("p.A7#f(I)I"), "two StackMapTable frames that fall on one instruction, the last kept (the text's transform; nothing recomputed): in the domain, inside, equal"));
        ps.add(new Probe("A8-case5DeadLdc", "inside", () -> {
            // version 49: iload_0; ireturn; then dead: new ISE; dup; ldc "m"; nop; invokespecial ISE.<init>(String); athrow. With the
            // nop the ldc is refused (step 1); without it it is L35's text entry, and step 2 names the dead new (case 5)
            ClassWriter cw = begin("p/A8", 49);
            MethodVisitor mv = method(cw, PS, "f", "(I)I");
            mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitInsn(Opcodes.IRETURN);
            mv.visitTypeInsn(Opcodes.NEW, "java/lang/IllegalStateException"); mv.visitInsn(Opcodes.DUP); mv.visitLdcInsn("m"); mv.visitInsn(Opcodes.NOP);
            mv.visitMethodInsn(Opcodes.INVOKESPECIAL, "java/lang/IllegalStateException", "<init>", "(Ljava/lang/String;)V", false); mv.visitInsn(Opcodes.ATHROW);
            end(mv);
            return done(cw, "p/A8");
        }, List.of("p.A8#f(I)I"), "case 5 inside the class (the ldc dead): UNSUPPORTED_INSN:ldc with the nop, step 2's dead new without"));
        ps.add(new Probe("A8b-case5LeaderNop", "inside", () -> {
            // the same, the nop a leader (a dead goto targets it): the ldc and the constructor are in two blocks both ways (L29: the
            // next instruction in the same block), so the ldc is refused both ways
            ClassWriter cw = begin("p/A8b", 49);
            MethodVisitor mv = method(cw, PS, "f", "(I)I");
            Label n = new Label();
            mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitInsn(Opcodes.IRETURN);
            mv.visitTypeInsn(Opcodes.NEW, "java/lang/IllegalStateException"); mv.visitInsn(Opcodes.DUP); mv.visitLdcInsn("m");
            mv.visitLabel(n); mv.visitInsn(Opcodes.NOP);
            mv.visitMethodInsn(Opcodes.INVOKESPECIAL, "java/lang/IllegalStateException", "<init>", "(Ljava/lang/String;)V", false); mv.visitInsn(Opcodes.ATHROW);
            mv.visitJumpInsn(Opcodes.GOTO, n);
            end(mv);
            return done(cw, "p/A8b");
        }, List.of("p.A8b#f(I)I"), "case 5's \"in the same block\": with the nop a leader the ldc is refused both ways (equal but at)"));
        ps.add(new Probe("A5-otherReadsClinitNop", "derived", () -> {
            // m()I reads K of its own class; the class initializer (another method) has a nop: Other methods through L38.3
            ClassWriter cw = begin("p/A5", 52);
            cw.visitField(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC | Opcodes.ACC_FINAL, "K", "I", null, null).visitEnd();
            MethodVisitor mv = method(cw, Opcodes.ACC_STATIC, "<clinit>", "()V");
            mv.visitInsn(Opcodes.NOP); mv.visitIntInsn(Opcodes.BIPUSH, 7); mv.visitFieldInsn(Opcodes.PUTSTATIC, "p/A5", "K", "I"); mv.visitInsn(Opcodes.RETURN);
            end(mv);
            mv = method(cw, PS, "m", "()I");
            mv.visitFieldInsn(Opcodes.GETSTATIC, "p/A5", "K", "I"); mv.visitInsn(Opcodes.IRETURN);
            end(mv);
            return done(cw, "p/A5");
        }, List.of("p.A5#m()I"), "Other methods through L38.3: the initializer's nop makes m's read CLINIT_SIDE_EFFECT; without it m is lifted with K = 7"));
        DERIVED.put("A5-otherReadsClinitNop", new String[] {
            // with the nop: L38.1 links the read (D = p/A5 declares K), L38.2 holds, the grammar fails on the nop: CLINIT_SIDE_EFFECT at 0
            "{\"schema\":\"achates-ir/0.1\",\"methods\":[{\"id\":\"p.A5#m()I\",\"compiler\":\"assembler\",\"refused\":[{\"code\":\"CLINIT_SIDE_EFFECT\",\"at\":0}]}]}",
            // without: the grammar holds (bipush, putstatic of D's own static final I, return), extraction gives 7; the read is stored
            // to a temporary as a heap read, then returned (L38, L23's form), and the constant is recorded (2.7)
            "{\"schema\":\"achates-ir/0.1\",\"methods\":[{\"id\":\"p.A5#m()I\",\"compiler\":\"assembler\",\"params\":[],\"ret\":{\"type\":\"I\",\"nullable\":false,\"unsigned\":false},\"locals\":[{\"name\":\"t1\",\"type\":\"I\"}],\"body\":[{\"k\":\"assign\",\"local\":\"t1\",\"value\":{\"k\":\"load\",\"place\":{\"k\":\"static\",\"class\":\"p.A5\",\"name\":\"K\",\"type\":\"I\"}}},{\"k\":\"return\",\"value\":{\"k\":\"load\",\"place\":{\"k\":\"local\",\"name\":\"t1\"}}}]}],\"constants\":[{\"class\":\"p.A5\",\"name\":\"K\",\"type\":\"I\",\"value\":\"7\"}]}"});

        // ---- what held: the domain (the JVM refuses a form; the text says nothing)
        ps.add(new Probe("D1-lvtEntriesBecomeOne", "domain", () -> {
            // x of slot 1 at the nop after the store and x of slot 1 right after it, the same end: one entry without the nop
            ClassWriter cw = begin("p/D1", 52);
            MethodVisitor mv = method(cw, PS, "f", "(I)I");
            Label a = new Label(), b = new Label(), e = new Label();
            mv.visitInsn(Opcodes.ICONST_5); mv.visitVarInsn(Opcodes.ISTORE, 1);
            mv.visitLabel(a); mv.visitInsn(Opcodes.NOP);
            mv.visitLabel(b); mv.visitVarInsn(Opcodes.ILOAD, 1); mv.visitInsn(Opcodes.IRETURN); mv.visitLabel(e);
            mv.visitLocalVariable("x", "I", null, a, e, 1);
            mv.visitLocalVariable("x", "I", null, b, e, 1);
            end(mv);
            return done(cw, "p/D1");
        }, List.of("p.D1#f(I)I"), "two LocalVariableTable entries that become one: the JVM refuses the class without its nop"));
        ps.add(new Probe("D2-v52TrailingDeadNop", "domain", () -> {
            // version 52 (frames): iload_0; ireturn; nop. ASM writes the dead nop as nop; athrow with a frame; build it by hand instead
            ClassWriter cw = new ClassWriter(0);
            cw.visit(52, Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER, "p/D2", null, "java/lang/Object", null);
            MethodVisitor mv = cw.visitMethod(PS, "f", "(I)I", null, null);
            mv.visitCode();
            mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitInsn(Opcodes.IRETURN);
            mv.visitFrame(Opcodes.F_FULL, 1, new Object[] {Opcodes.INTEGER}, 0, new Object[0]);
            mv.visitInsn(Opcodes.NOP);
            mv.visitMaxs(1, 1); mv.visitEnd();
            cw.visitEnd();
            return Map.of("p/D2", cw.toByteArray());
        }, List.of("p.D2#f(I)I"), "a version-52 code that ends with a dead nop and its frame: the JVM refuses it with the nop (it falls off the end of the code)"));
        return ps;
    }

    static String flat(String s) { return s == null ? null : s.replaceAll("\\s+", ""); }

    public static void main(String[] a) throws Exception {
        Path out = Path.of(a[0]);
        Files.createDirectories(out);
        Set<String> only = new HashSet<>(Arrays.asList(a).subList(1, a.length));
        List<String> stands = new ArrayList<>(), holds = new ArrayList<>(), aside = new ArrayList<>();
        for (Probe p : probes()) {
            if (!only.isEmpty() && !only.contains(p.name())) continue;
            Map<String, byte[]> cw = p.mk().make();
            Map<String, byte[]> bare = Nop.stripped(cw);
            for (var e : cw.entrySet()) Files.write(out.resolve(p.name() + "-" + e.getKey().replace('/', '_') + ".class"), e.getValue());
            for (var e : bare.entrySet()) Files.write(out.resolve(p.name() + "-" + e.getKey().replace('/', '_') + "-bare.class"), e.getValue());
            String id = p.ids().get(0);
            System.out.println("== " + p.name() + " (" + String.join(", ", p.ids()) + "; " + Nop.nopCount(cw) + " nops; the text: " + p.claim() + ")");
            String dom;
            try { dom = Klass.domain(cw, bare); } catch (Throwable t) { dom = "the domain check fails: " + t; }
            System.out.println("   the domain (the pinned JVM loads and links both forms): " + (dom == null ? "in it" : "outside: " + dom));
            boolean stand;
            if (p.claim().equals("domain")) stand = dom == null;
            else if (dom != null) stand = true;
            else {
                String d1 = null, d2 = null;
                try { d1 = Nop.document(cw, p.ids(), "assembler"); } catch (Throwable t) { System.out.println("   the product's lift fails with the nops: " + t); }
                try { d2 = Nop.document(bare, p.ids(), "assembler"); } catch (Throwable t) { System.out.println("   the product's lift fails without the nops: " + t); }
                System.out.println("   product with:    " + Probes4.compact(d1));
                System.out.println("   product without: " + Probes4.compact(d2));
                String k;
                try { k = Klass.read(cw, id).describe(); } catch (Throwable t) { k = "fails: " + t; }
                System.out.println("   Klass (the class (i) to (iii), from the class file with its nops), " + id + ": " + k);
                if (d1 == null || d2 == null) stand = true;
                else if (p.claim().equals("derived")) {
                    String[] want = DERIVED.get(p.name());
                    boolean inside = Klass.read(cw, id).inside();
                    stand = !inside || !flat(d1).equals(flat(want[0])) || !flat(d2).equals(flat(want[1]));
                    System.out.println("   the reviewer's derivation: with " + (flat(d1).equals(flat(want[0])) ? "= the product's" : want[0]) + "; without " + (flat(d2).equals(flat(want[1])) ? "= the product's" : want[1]));
                } else {
                    int before = Nop.fails;
                    Map<String, String> claims = new HashMap<>(Map.of("*", p.claim()));
                    if (p.name().startsWith("F7")) claims.put("g()I", "inside");   // round 4: f is outside by (ii); its callee g, no nop, inside
                    Map<String, String> declared = new HashMap<>();
                    for (String x : p.ids()) declared.put(x.substring(x.indexOf('#') + 1), "none");
                    Nop.stripCompare(p.name(), d1, d2, cw, declared, claims);
                    stand = Nop.fails > before;
                }
            }
            String verdict = (stand ? "STANDS " : "holds  ") + p.claim() + ": " + p.what();
            if (p.claim().equals("domain") && !stand) { aside.add(p.name()); System.out.println("   (outside the domain, as claimed) " + verdict); }
            else { (stand ? stands : holds).add(p.name()); System.out.println("   " + verdict); }
        }
        System.out.println("== outside the domain, as claimed: " + aside.size() + " " + aside);
        System.out.println("== judged against the round-4 text: " + stands.size() + " stand " + stands + ", " + holds.size() + " hold " + holds);
        System.exit(stands.isEmpty() ? 0 : 1);
    }
}
