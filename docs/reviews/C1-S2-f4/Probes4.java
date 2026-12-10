import java.nio.file.*;
import java.util.*;
import org.objectweb.asm.*;

/**
 * C1-S2-f4 reviewer probes, rounds 2 and 3: L21's first bullet (main...C1-S2-f4; round 3's text 1fbbb940) against 2.5, L14, L15,
 * L19, L22, L29, L35, section 7, 13.1 to 13.5 and the note's sections 9, 10, 13 and 15 to 19. Each probe is a class built with
 * ASM, with its nops; "without" is review/M2-T2b's Nop.stripped of it (the text's transform, round 3: every NOP node removed,
 * labels, line numbers, the local variable table and the exception table kept, the last frame of those that fall on one
 * instruction kept, nothing recomputed). For each: the product's documents both ways (Lifter.liftDocument with
 * Structurer::structure, as review/M2-T2b's Nop.document calls it), Relift2's where it reads, and the set's readings from the class
 * file with its nops: the domain (Klass.domain: the pinned JVM loads and links both forms, in L12's form), the class (i) to (iii)
 * (Klass) and the cycle class (Cycles).
 * <p>Each probe states what the round-3 text says of it (the note's section 19 places each; round 4's text, 81fdf06b, keeps every
 * place, the note's section 25, and Klass reads round 4's class), and is judged by review/M2-T2b's strip
 * check (Nop.stripCompare):
 * <ul>
 * <li>{@code inside}: in the domain, Klass must read it inside (i) to (iii), and the two records must be equal but for the six
 *     cases, each as it is stated (the cycle class as {@link #CYCLE} declares it). A probe that fails is a place where the text
 *     claims the same record and the nops change it: it STANDS.</li>
 * <li>{@code outside}: in the domain, Klass must read it outside; the text claims nothing but "can differ".</li>
 * <li>{@code domain}: the JVM must refuse one of its classes with or without the nops (the text says nothing of it): set aside,
 *     not counted; it STANDS when the JVM links both.</li>
 * <li>{@code N1}: the lifter against L30 and L33 (decision "C1-S2-f4, round 1", item 5): judged as inside (those rules give the
 *     same record both ways), printed apart, not counted.</li>
 * </ul>
 * A probe in the domain whose class without its nops the product cannot read (a tool failure) STANDS too. The exit status is 1
 * while any counted probe stands, 0 when none does.
 * Usage (through probe.sh): Probes4 <out dir> [<probe name> ...]
 */
public class Probes4 {
    interface Body { void write(MethodVisitor mv, Map<String, Label> l); }
    interface Mk { Map<String, byte[]> make(); }
    record Probe(String name, String claim, Mk mk, List<String> ids, String what) {}

    static Label L(Map<String, Label> l, String n) { return l.computeIfAbsent(n, k -> new Label()); }
    static void at(MethodVisitor mv, Map<String, Label> l, String n) { mv.visitLabel(L(l, n)); }
    static void line(MethodVisitor mv, int line) { Label x = new Label(); mv.visitLabel(x); mv.visitLineNumber(line, x); }
    static void i(MethodVisitor mv, int op) { mv.visitInsn(op); }
    static void j(MethodVisitor mv, int op, Map<String, Label> l, String n) { mv.visitJumpInsn(op, L(l, n)); }
    static final int PS = Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC;

    record M(String name, String desc, int access, Body body) {}

    static ClassWriter writer(int version) {
        return new ClassWriter(version >= 50 ? ClassWriter.COMPUTE_FRAMES | ClassWriter.COMPUTE_MAXS : ClassWriter.COMPUTE_MAXS) {
            @Override protected String getCommonSuperClass(String a, String b) { return "java/lang/Object"; }
        };
    }

    static byte[] cls(String internal, int version, int flags, List<M> ms) {
        ClassWriter cw = writer(version);
        cw.visit(version, Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER | flags, internal, null, "java/lang/Object", null);
        for (M m : ms) {
            MethodVisitor mv = cw.visitMethod(m.access(), m.name(), m.desc(), null, null);
            mv.visitCode(); m.body().write(mv, new HashMap<>()); mv.visitMaxs(0, 0); mv.visitEnd();
        }
        cw.visitEnd();
        return cw.toByteArray();
    }

    /** One method of a version-52 class (a final class for a constructor), as round 1 built them. */
    static void one(List<Probe> ps, String name, String claim, String internal, String method, String desc, int access, Body body, boolean ctor) {
        String id = internal.replace('/', '.') + "#" + method + desc;
        ps.add(new Probe(name, claim, () -> Map.of(internal, cls(internal, 52, ctor ? Opcodes.ACC_FINAL : 0, List.of(new M(method, desc, access, body)))), List.of(id), WHAT.getOrDefault(name, "")));
    }

    static void many(List<Probe> ps, String name, String claim, Mk mk, String... ids) { ps.add(new Probe(name, claim, mk, List.of(ids), WHAT.getOrDefault(name, ""))); }

    /** The cycle class (case 6) as the text gives it for each probe: member, both (refused both ways), none (the default). */
    static final Map<String, String> CYCLE = Map.of("T1-branchArms", "member", "T2-switchKeys", "member", "T2b-switchKeyAndDefault", "member",
            "T3-gotosFromTwoBlocks", "member", "T4-threeOverTwoNops", "member", "T5-nopsAndAnInstruction", "both",
            "T9-gotoCycleAdjacentEntries", "both", "T9b-nopCycleGotoAdjacentEntries", "both");

    static final Map<String, String> WHAT = new HashMap<>();
    static {
        WHAT.put("F1-nullEntryNopBlock", "F1 (round 1): outside (iii), a null at a nop that starts a block; the text names the flush that moves");
        WHAT.put("F1b-nullEntryOnePred", "F1, one predecessor: outside (iii)");
        WHAT.put("F1c-nullEntryTwoTypes", "F1: outside (iii)");
        WHAT.put("F1d-nullEntryRefusedWithout", "F1d: outside (iii); lifted with the nop, refused without (the text names it)");
        WHAT.put("F2-typeRowNamesNop", "F2 (round 1): outside (iii), another reference at a nop that starts a block");
        WHAT.put("F2b-exceptionEntryAtNopBlock", "F2b: outside (iii), exception entries at nops that start and end blocks");
        WHAT.put("T9b-nopCycleGotoAdjacentEntries", "F3 (round 1): no member of case 6 (a goto among the instructions); refused both ways, the same reasons");
        WHAT.put("N1c-ctorNopLabelBetween", "N1's neighbour: outside (iii), `this` (uninitialized, its class's type) on the stack at a nop that starts and ends a block");
        WHAT.put("N1-ctorNopBeforeSuper", "N1: aload_0; nop; invokespecial Object.<init>: UNKNOWN_EXTERNAL with the nop, lifted without; L30, L33 and L21 give the same record");
        WHAT.put("S13-nullStoreReadsNopFrame", "the note's section 13, L22: outside (iii), [I in slot 1 at a nop that ends its block");
        WHAT.put("S13-lvtLocalAfterNop", "the note's section 13, 2.5's local: outside (ii)");
        WHAT.put("S13-lvtParamAfterNop", "the note's section 13, 2.5's parameter: outside (ii) (no label at offset 0)");
        WHAT.put("F4-floatAtNopBlock", "F4 (round 2): a float at a nop that starts a block (a callee's result): outside (iii) since round 3; L15's entry row names the nop (nop / pop), as Elsewhere says");
        WHAT.put("F4b-doubleAtNopBlock", "F4 (round 2): a double: outside (iii), nop / pop2");
        WHAT.put("F4c-floatAtNopGroup", "F4 (round 2): a float at a group of nops alone: outside (iii), two reasons with the nop, one without");
        WHAT.put("F5-flushTempNopLine", "F5 (round 2): a flush that needs a temporary in a block that ends with a nop: inside; the temporary takes the nop's line (L15), as case 2 says since round 3");
        WHAT.put("F6-trailingNopLine", "F6: a dead nop after the last other instruction, with a LineNumberTable entry (version 49): inside; without the nop the entry has no instruction (JVMS 4.7.12), and the product cannot read the class");
        WHAT.put("F6c-trailingNopInANewedClass", "F6 through another method: f has no nop; it news C6, whose g ends with such a nop: without the nops C6 does not load, and L31's link of it changes f's record (a channel the bullet Other methods does not name)");
        WHAT.put("F6b-trailingNopLvtStart", "F6: the same with a LocalVariableTable entry that starts at it (JVMS 4.7.13): the class without the nop does not link");
    }

    static List<Probe> probes() {
        List<Probe> ps = new ArrayList<>();
        // ---- the class and its neighbours (M2 shapes: ints, gotos, branches, switches)
        one(ps, "T1-branchArms", "inside", "p/T1", "f", "(II)I", PS, (mv, l) -> {      // MinCycle: 0 iload_0; 1 ifeq B; A 4 nop; B 5 goto C; C 8 goto A
            mv.visitVarInsn(Opcodes.ILOAD, 0); j(mv, Opcodes.IFEQ, l, "B");
            at(mv, l, "A"); i(mv, Opcodes.NOP);
            at(mv, l, "B"); j(mv, Opcodes.GOTO, l, "C");
            at(mv, l, "C"); j(mv, Opcodes.GOTO, l, "A");
        }, false);
        one(ps, "T2-switchKeys", "inside", "p/T2", "f", "(II)I", PS, (mv, l) -> {      // keys 0 -> A, 1 -> B, default -> R
            mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitTableSwitchInsn(0, 1, L(l, "R"), L(l, "A"), L(l, "B"));
            at(mv, l, "A"); i(mv, Opcodes.NOP);
            at(mv, l, "B"); j(mv, Opcodes.GOTO, l, "C");
            at(mv, l, "C"); j(mv, Opcodes.GOTO, l, "A");
            at(mv, l, "R"); mv.visitVarInsn(Opcodes.ILOAD, 1); i(mv, Opcodes.IRETURN);
        }, false);
        one(ps, "T2b-switchKeyAndDefault", "inside", "p/T2b", "f", "(II)I", PS, (mv, l) -> {   // key 0 -> A, default -> B: without the nop key 0 goes where the default goes
            mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitTableSwitchInsn(0, 0, L(l, "B"), L(l, "A"));
            at(mv, l, "A"); i(mv, Opcodes.NOP);
            at(mv, l, "B"); j(mv, Opcodes.GOTO, l, "C");
            at(mv, l, "C"); j(mv, Opcodes.GOTO, l, "A");
        }, false);
        one(ps, "T3-gotosFromTwoBlocks", "inside", "p/T3", "f", "(II)I", PS, (mv, l) -> {
            mv.visitVarInsn(Opcodes.ILOAD, 0); j(mv, Opcodes.IFEQ, l, "X");
            mv.visitIincInsn(1, 1); j(mv, Opcodes.GOTO, l, "A");
            at(mv, l, "X"); mv.visitIincInsn(1, 2); j(mv, Opcodes.GOTO, l, "B");
            at(mv, l, "A"); i(mv, Opcodes.NOP);
            at(mv, l, "B"); j(mv, Opcodes.GOTO, l, "C");
            at(mv, l, "C"); j(mv, Opcodes.GOTO, l, "A");
        }, false);
        one(ps, "T4-threeOverTwoNops", "inside", "p/T4", "f", "(II)I", PS, (mv, l) -> {   // keys 0 -> A, 1 -> B, 2 -> C; A nop, B nop, C goto D, D goto A
            mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitTableSwitchInsn(0, 2, L(l, "R"), L(l, "A"), L(l, "B"), L(l, "C"));
            at(mv, l, "A"); i(mv, Opcodes.NOP);
            at(mv, l, "B"); i(mv, Opcodes.NOP);
            at(mv, l, "C"); j(mv, Opcodes.GOTO, l, "D");
            at(mv, l, "D"); j(mv, Opcodes.GOTO, l, "A");
            at(mv, l, "R"); mv.visitVarInsn(Opcodes.ILOAD, 1); i(mv, Opcodes.IRETURN);
        }, false);
        one(ps, "T5-nopsAndAnInstruction", "inside", "p/T5", "f", "(II)I", PS, (mv, l) -> {   // keys reach A, B (nop apart) and D (a goto apart): refused both ways
            mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitTableSwitchInsn(0, 2, L(l, "R"), L(l, "A"), L(l, "B"), L(l, "D"));
            at(mv, l, "A"); i(mv, Opcodes.NOP);
            at(mv, l, "B"); j(mv, Opcodes.GOTO, l, "D");
            at(mv, l, "D"); j(mv, Opcodes.GOTO, l, "A");
            at(mv, l, "R"); mv.visitVarInsn(Opcodes.ILOAD, 1); i(mv, Opcodes.IRETURN);
        }, false);
        one(ps, "T6-reachedOnceNopsInside", "inside", "p/T6", "f", "(II)I", PS, (mv, l) -> {
            mv.visitVarInsn(Opcodes.ILOAD, 0); j(mv, Opcodes.IFLT, l, "A");
            mv.visitVarInsn(Opcodes.ILOAD, 1); i(mv, Opcodes.IRETURN);
            at(mv, l, "A"); i(mv, Opcodes.NOP); i(mv, Opcodes.NOP);
            at(mv, l, "B"); i(mv, Opcodes.NOP); j(mv, Opcodes.GOTO, l, "C");
            at(mv, l, "C"); i(mv, Opcodes.NOP); j(mv, Opcodes.GOTO, l, "A");
        }, false);
        one(ps, "T7-groupOutsideCycles", "inside", "p/T7", "f", "(II)I", PS, (mv, l) -> {
            mv.visitVarInsn(Opcodes.ILOAD, 0); j(mv, Opcodes.IFEQ, l, "B");
            at(mv, l, "A"); i(mv, Opcodes.NOP);
            at(mv, l, "B"); i(mv, Opcodes.NOP);
            at(mv, l, "C"); mv.visitIincInsn(1, 3); mv.visitVarInsn(Opcodes.ILOAD, 1); i(mv, Opcodes.IRETURN);
        }, false);
        one(ps, "T7b-groupIntoAnotherCycle", "inside", "p/T7b", "f", "(II)I", PS, (mv, l) -> {   // A nop, B goto C: C, D a cycle the group threads into at C
            mv.visitVarInsn(Opcodes.ILOAD, 0); j(mv, Opcodes.IFEQ, l, "B");
            at(mv, l, "A"); i(mv, Opcodes.NOP);
            at(mv, l, "B"); j(mv, Opcodes.GOTO, l, "C");
            at(mv, l, "C"); j(mv, Opcodes.GOTO, l, "D");
            at(mv, l, "D"); j(mv, Opcodes.GOTO, l, "C");
        }, false);
        one(ps, "T8-startsWithNops", "inside", "p/T8", "f", "(II)I", PS, (mv, l) -> {
            i(mv, Opcodes.NOP); i(mv, Opcodes.NOP);
            at(mv, l, "H"); mv.visitIincInsn(0, -1); mv.visitVarInsn(Opcodes.ILOAD, 0); j(mv, Opcodes.IFGT, l, "H");
            mv.visitVarInsn(Opcodes.ILOAD, 0); i(mv, Opcodes.IRETURN);
        }, false);
        one(ps, "T8b-startsWithNopsIntoCycle", "inside", "p/T8b", "f", "(II)I", PS, (mv, l) -> {   // 0 nop; A 1 nop; B 2 goto C; C goto A
            i(mv, Opcodes.NOP);
            at(mv, l, "A"); i(mv, Opcodes.NOP);
            at(mv, l, "B"); j(mv, Opcodes.GOTO, l, "C");
            at(mv, l, "C"); j(mv, Opcodes.GOTO, l, "A");
        }, false);
        one(ps, "T9-gotoCycleAdjacentEntries", "inside", "p/T9", "f", "(II)I", PS, (mv, l) -> {   // no nop: A 4 goto C, B 7 goto A, C 10 goto B; entered at A and B
            mv.visitVarInsn(Opcodes.ILOAD, 0); j(mv, Opcodes.IFEQ, l, "B");
            at(mv, l, "A"); j(mv, Opcodes.GOTO, l, "C");
            at(mv, l, "B"); j(mv, Opcodes.GOTO, l, "A");
            at(mv, l, "C"); j(mv, Opcodes.GOTO, l, "B");
        }, false);
        one(ps, "T9b-nopCycleGotoAdjacentEntries", "inside", "p/T9b", "f", "(II)I", PS, (mv, l) -> {   // A 4 goto C; B 7 nop; B2 8 goto A; C 11 goto B: entered at A and B, nothing between 4 and 7 but A's goto
            mv.visitVarInsn(Opcodes.ILOAD, 0); j(mv, Opcodes.IFEQ, l, "B");
            at(mv, l, "A"); j(mv, Opcodes.GOTO, l, "C");
            at(mv, l, "B"); i(mv, Opcodes.NOP);
            at(mv, l, "B2"); j(mv, Opcodes.GOTO, l, "A");
            at(mv, l, "C"); j(mv, Opcodes.GOTO, l, "B2");
        }, false);
        one(ps, "T14-nopBetweenBranchAndTarget", "inside", "p/T14", "f", "(II)I", PS, (mv, l) -> {
            mv.visitVarInsn(Opcodes.ILOAD, 0); j(mv, Opcodes.IFEQ, l, "T");
            i(mv, Opcodes.NOP);
            at(mv, l, "T"); mv.visitVarInsn(Opcodes.ILOAD, 1); i(mv, Opcodes.IRETURN);
        }, false);
        // ---- F1 (round 1): a block of nops alone entered with a null entry that the next block's frame types [I (L15, L22)
        one(ps, "F1-nullEntryNopBlock", "outside", "p/F1", "f", "(II)[I", PS, (mv, l) -> {
            line(mv, 10); mv.visitVarInsn(Opcodes.ILOAD, 0); j(mv, Opcodes.IFEQ, l, "A");
            line(mv, 11); mv.visitVarInsn(Opcodes.ILOAD, 1); j(mv, Opcodes.IFEQ, l, "P2");
            line(mv, 12); i(mv, Opcodes.ACONST_NULL); j(mv, Opcodes.GOTO, l, "N");
            at(mv, l, "P2"); line(mv, 13); i(mv, Opcodes.ACONST_NULL); j(mv, Opcodes.GOTO, l, "N");
            at(mv, l, "A"); line(mv, 14); i(mv, Opcodes.ICONST_1); mv.visitIntInsn(Opcodes.NEWARRAY, Opcodes.T_INT); j(mv, Opcodes.GOTO, l, "K");
            at(mv, l, "N"); line(mv, 15); i(mv, Opcodes.NOP);
            at(mv, l, "K"); line(mv, 16); i(mv, Opcodes.ARETURN);
        }, false);
        one(ps, "F1b-nullEntryOnePred", "outside", "p/F1b", "f", "(II)[I", PS, (mv, l) -> {
            line(mv, 10); mv.visitVarInsn(Opcodes.ILOAD, 0); j(mv, Opcodes.IFEQ, l, "A");
            line(mv, 12); i(mv, Opcodes.ACONST_NULL); j(mv, Opcodes.GOTO, l, "N");
            at(mv, l, "A"); line(mv, 14); i(mv, Opcodes.ICONST_1); mv.visitIntInsn(Opcodes.NEWARRAY, Opcodes.T_INT); j(mv, Opcodes.GOTO, l, "K");
            at(mv, l, "N"); line(mv, 15); i(mv, Opcodes.NOP);
            at(mv, l, "K"); line(mv, 16); i(mv, Opcodes.ARETURN);
        }, false);
        one(ps, "F1c-nullEntryTwoTypes", "outside", "p/F1c", "f", "(II)I", PS, (mv, l) -> {   // P branches with null on the stack to N (nop; then K: [I) and to J ([J)
            mv.visitVarInsn(Opcodes.ILOAD, 0); j(mv, Opcodes.IFEQ, l, "A");
            mv.visitVarInsn(Opcodes.ILOAD, 1); j(mv, Opcodes.IFEQ, l, "B");
            i(mv, Opcodes.ACONST_NULL); mv.visitVarInsn(Opcodes.ILOAD, 1); j(mv, Opcodes.IFLT, l, "N");
            j(mv, Opcodes.GOTO, l, "J");
            at(mv, l, "B"); i(mv, Opcodes.ICONST_1); mv.visitIntInsn(Opcodes.NEWARRAY, Opcodes.T_LONG); j(mv, Opcodes.GOTO, l, "J");
            at(mv, l, "A"); i(mv, Opcodes.ICONST_1); mv.visitIntInsn(Opcodes.NEWARRAY, Opcodes.T_INT); j(mv, Opcodes.GOTO, l, "K");
            at(mv, l, "N"); i(mv, Opcodes.NOP);
            at(mv, l, "K"); mv.visitVarInsn(Opcodes.ASTORE, 2); mv.visitVarInsn(Opcodes.ILOAD, 1); i(mv, Opcodes.IRETURN);
            at(mv, l, "J"); mv.visitVarInsn(Opcodes.ASTORE, 3); mv.visitVarInsn(Opcodes.ILOAD, 0); i(mv, Opcodes.IRETURN);
        }, false);
        one(ps, "F1d-nullEntryRefusedWithout", "outside", "p/F1d", "f", "(II)I", PS, (mv, l) -> {   // P: null on the stack, taken -> N (nop; K: [I), fall -> J ([J): lifted with the nop, two types without
            mv.visitVarInsn(Opcodes.ILOAD, 0); j(mv, Opcodes.IFEQ, l, "A");
            mv.visitVarInsn(Opcodes.ILOAD, 1); j(mv, Opcodes.IFEQ, l, "B");
            i(mv, Opcodes.ACONST_NULL); mv.visitVarInsn(Opcodes.ILOAD, 1); j(mv, Opcodes.IFLT, l, "N");
            at(mv, l, "J"); mv.visitVarInsn(Opcodes.ASTORE, 3); mv.visitVarInsn(Opcodes.ILOAD, 0); i(mv, Opcodes.IRETURN);
            at(mv, l, "B"); i(mv, Opcodes.ICONST_1); mv.visitIntInsn(Opcodes.NEWARRAY, Opcodes.T_LONG); j(mv, Opcodes.GOTO, l, "J");
            at(mv, l, "A"); i(mv, Opcodes.ICONST_1); mv.visitIntInsn(Opcodes.NEWARRAY, Opcodes.T_INT); j(mv, Opcodes.GOTO, l, "K");
            at(mv, l, "N"); i(mv, Opcodes.NOP);
            at(mv, l, "K"); mv.visitVarInsn(Opcodes.ASTORE, 2); mv.visitVarInsn(Opcodes.ILOAD, 1); i(mv, Opcodes.IRETURN);
        }, false);
        // ---- F2 (round 1): a type row of step 3 that names the first instruction of a block, a reached nop
        one(ps, "F2-typeRowNamesNop", "outside", "p/F2", "f", "(II)I", PS, (mv, l) -> {
            mv.visitVarInsn(Opcodes.ILOAD, 0); j(mv, Opcodes.IFEQ, l, "A");
            i(mv, Opcodes.ICONST_1); mv.visitIntInsn(Opcodes.NEWARRAY, Opcodes.T_INT); j(mv, Opcodes.GOTO, l, "M");
            at(mv, l, "A"); i(mv, Opcodes.ICONST_1); mv.visitIntInsn(Opcodes.NEWARRAY, Opcodes.T_LONG);
            at(mv, l, "M"); i(mv, Opcodes.NOP); i(mv, Opcodes.POP); mv.visitVarInsn(Opcodes.ILOAD, 1); i(mv, Opcodes.IRETURN);
        }, false);
        one(ps, "F2b-exceptionEntryAtNopBlock", "outside", "p/F2b", "f", "(II)I", PS, (mv, l) -> {   // an exception entry on the stack at a block that starts with a nop (L35)
            mv.visitTypeInsn(Opcodes.NEW, "java/lang/IllegalStateException"); i(mv, Opcodes.DUP);
            mv.visitVarInsn(Opcodes.ILOAD, 0); j(mv, Opcodes.IFEQ, l, "M");
            i(mv, Opcodes.NOP);
            at(mv, l, "M"); i(mv, Opcodes.NOP); mv.visitMethodInsn(Opcodes.INVOKESPECIAL, "java/lang/IllegalStateException", "<init>", "()V", false); i(mv, Opcodes.ATHROW);
        }, false);
        // ---- N1: aload_0; nop; invokespecial java/lang/Object.<init>()V in a constructor (L30, L33)
        one(ps, "N1-ctorNopBeforeSuper", "N1", "p/N1", "<init>", "()V", Opcodes.ACC_PUBLIC, (mv, l) -> {
            mv.visitVarInsn(Opcodes.ALOAD, 0); i(mv, Opcodes.NOP); mv.visitMethodInsn(Opcodes.INVOKESPECIAL, "java/lang/Object", "<init>", "()V", false); i(mv, Opcodes.RETURN);
        }, true);
        one(ps, "N1b-ctorNopBeforeAload", "outside", "p/N1b", "<init>", "()V", Opcodes.ACC_PUBLIC, (mv, l) -> {
            i(mv, Opcodes.NOP); mv.visitVarInsn(Opcodes.ALOAD, 0); mv.visitMethodInsn(Opcodes.INVOKESPECIAL, "java/lang/Object", "<init>", "()V", false); i(mv, Opcodes.RETURN);
        }, true);
        one(ps, "N1c-ctorNopLabelBetween", "outside", "p/N1c", "<init>", "(I)V", Opcodes.ACC_PUBLIC, (mv, l) -> {   // aload_0; iload_1; ifeq L; nop; L: invokespecial: the receiver across a block boundary
            mv.visitVarInsn(Opcodes.ALOAD, 0); mv.visitVarInsn(Opcodes.ILOAD, 1); j(mv, Opcodes.IFEQ, l, "L"); i(mv, Opcodes.NOP);
            at(mv, l, "L"); mv.visitMethodInsn(Opcodes.INVOKESPECIAL, "java/lang/Object", "<init>", "()V", false); i(mv, Opcodes.RETURN);
        }, true);
        // ---- L35's text entry: ldc; nop; invokespecial E.<init>(String)V
        one(ps, "T15-ldcNopExceptionCtor", "outside", "p/T15", "f", "(II)I", PS, (mv, l) -> {
            mv.visitVarInsn(Opcodes.ILOAD, 0); j(mv, Opcodes.IFEQ, l, "R");
            mv.visitTypeInsn(Opcodes.NEW, "java/lang/IllegalStateException"); i(mv, Opcodes.DUP); mv.visitLdcInsn("x"); i(mv, Opcodes.NOP);
            mv.visitMethodInsn(Opcodes.INVOKESPECIAL, "java/lang/IllegalStateException", "<init>", "(Ljava/lang/String;)V", false); i(mv, Opcodes.ATHROW);
            at(mv, l, "R"); mv.visitVarInsn(Opcodes.ILOAD, 1); i(mv, Opcodes.IRETURN);
        }, false);
        // ---- a handler whose range holds only nops
        one(ps, "T13-handlerRangeOfNops", "domain", "p/T13", "f", "(II)I", PS, (mv, l) -> {
            mv.visitTryCatchBlock(L(l, "S"), L(l, "E"), L(l, "H"), "java/lang/Throwable");
            at(mv, l, "S"); i(mv, Opcodes.NOP);
            at(mv, l, "E"); mv.visitVarInsn(Opcodes.ILOAD, 0); i(mv, Opcodes.IRETURN);
            at(mv, l, "H"); i(mv, Opcodes.POP); mv.visitVarInsn(Opcodes.ILOAD, 1); i(mv, Opcodes.IRETURN);
        }, false);
        // ---- round 2: the note's section 13 shapes
        one(ps, "S13-nullStoreReadsNopFrame", "outside", "p/S13a", "f", "(I)I", PS, (mv, l) -> {
            mv.visitVarInsn(Opcodes.ILOAD, 0); j(mv, Opcodes.IFEQ, l, "A");
            i(mv, Opcodes.ICONST_1); mv.visitIntInsn(Opcodes.NEWARRAY, Opcodes.T_INT); mv.visitVarInsn(Opcodes.ASTORE, 1); i(mv, Opcodes.NOP);
            at(mv, l, "L"); i(mv, Opcodes.ACONST_NULL); mv.visitVarInsn(Opcodes.ASTORE, 1); mv.visitVarInsn(Opcodes.ILOAD, 0); i(mv, Opcodes.IRETURN);
            at(mv, l, "A"); i(mv, Opcodes.ICONST_1); mv.visitIntInsn(Opcodes.NEWARRAY, Opcodes.T_LONG); mv.visitVarInsn(Opcodes.ASTORE, 1); j(mv, Opcodes.GOTO, l, "L");
        }, false);
        one(ps, "S13-lvtLocalAfterNop", "outside", "p/S13b", "f", "(I)I", PS, (mv, l) -> {
            i(mv, Opcodes.ICONST_5); mv.visitVarInsn(Opcodes.ISTORE, 1); i(mv, Opcodes.NOP);
            at(mv, l, "S"); mv.visitVarInsn(Opcodes.ILOAD, 1); mv.visitVarInsn(Opcodes.ILOAD, 0); i(mv, Opcodes.IADD); i(mv, Opcodes.IRETURN); at(mv, l, "E");
            mv.visitLocalVariable("x", "I", null, L(l, "S"), L(l, "E"), 1);
        }, false);
        one(ps, "S13-lvtParamAfterNop", "outside", "p/S13c", "f", "(I)I", PS, (mv, l) -> {
            i(mv, Opcodes.NOP); at(mv, l, "S"); mv.visitVarInsn(Opcodes.ILOAD, 0); i(mv, Opcodes.IRETURN); at(mv, l, "E");
            mv.visitLocalVariable("a", "I", null, L(l, "S"), L(l, "E"), 0);
        }, false);
        // ---- round 2: F4, a float or a double at a nop that starts a block (inside (iii) as written: no reference)
        many(ps, "F4-floatAtNopBlock", "outside", () -> Map.of("p/F4", cls("p/F4", 52, 0, List.of(
            new M("g", "()F", PS, (mv, l) -> { i(mv, Opcodes.FCONST_1); i(mv, Opcodes.FRETURN); }),
            new M("f", "(I)I", PS, (mv, l) -> {
                mv.visitVarInsn(Opcodes.ILOAD, 0); j(mv, Opcodes.IFEQ, l, "A");
                mv.visitMethodInsn(Opcodes.INVOKESTATIC, "p/F4", "g", "()F", false); j(mv, Opcodes.GOTO, l, "M");
                at(mv, l, "A"); mv.visitMethodInsn(Opcodes.INVOKESTATIC, "p/F4", "g", "()F", false);
                at(mv, l, "M"); i(mv, Opcodes.NOP); i(mv, Opcodes.POP); mv.visitVarInsn(Opcodes.ILOAD, 0); i(mv, Opcodes.IRETURN);
            })))), "p.F4#f(I)I");
        many(ps, "F4b-doubleAtNopBlock", "outside", () -> Map.of("p/F4b", cls("p/F4b", 52, 0, List.of(
            new M("g", "()D", PS, (mv, l) -> { i(mv, Opcodes.DCONST_1); i(mv, Opcodes.DRETURN); }),
            new M("f", "(I)I", PS, (mv, l) -> {
                mv.visitVarInsn(Opcodes.ILOAD, 0); j(mv, Opcodes.IFEQ, l, "A");
                mv.visitMethodInsn(Opcodes.INVOKESTATIC, "p/F4b", "g", "()D", false); j(mv, Opcodes.GOTO, l, "M");
                at(mv, l, "A"); mv.visitMethodInsn(Opcodes.INVOKESTATIC, "p/F4b", "g", "()D", false);
                at(mv, l, "M"); i(mv, Opcodes.NOP); i(mv, Opcodes.POP2); mv.visitVarInsn(Opcodes.ILOAD, 0); i(mv, Opcodes.IRETURN);
            })))), "p.F4b#f(I)I");
        many(ps, "F4c-floatAtNopGroup", "outside", () -> Map.of("p/F4c", cls("p/F4c", 52, 0, List.of(
            new M("g", "()F", PS, (mv, l) -> { i(mv, Opcodes.FCONST_1); i(mv, Opcodes.FRETURN); }),
            new M("f", "(I)I", PS, (mv, l) -> {
                mv.visitMethodInsn(Opcodes.INVOKESTATIC, "p/F4c", "g", "()F", false); mv.visitVarInsn(Opcodes.ILOAD, 0); j(mv, Opcodes.IFEQ, l, "K");
                at(mv, l, "N"); i(mv, Opcodes.NOP);
                at(mv, l, "K"); i(mv, Opcodes.POP); mv.visitVarInsn(Opcodes.ILOAD, 0); i(mv, Opcodes.IRETURN);
            })))), "p.F4c#f(I)I");
        // ---- round 2: F5, the temporaries a flush needs, in a block that ends with a nop (L15: they take the block's last line)
        one(ps, "F5-flushTempNopLine", "inside", "p/F5", "f", "(II)I", PS, (mv, l) -> {
            line(mv, 10); mv.visitVarInsn(Opcodes.ILOAD, 0); i(mv, Opcodes.ICONST_2); mv.visitVarInsn(Opcodes.ILOAD, 1); j(mv, Opcodes.IFEQ, l, "C");
            line(mv, 12); i(mv, Opcodes.POP); i(mv, Opcodes.DUP); i(mv, Opcodes.ICONST_1); i(mv, Opcodes.IADD); i(mv, Opcodes.SWAP);
            line(mv, 13); i(mv, Opcodes.NOP);
            at(mv, l, "C"); line(mv, 20); i(mv, Opcodes.IADD); i(mv, Opcodes.IRETURN);
        }, false);
        // ---- round 2: F6, a nop after the last other instruction (dead; version 49 keeps it) where a table entry starts
        many(ps, "F6-trailingNopLine", "domain", () -> Map.of("p/F6", cls("p/F6", 49, 0, List.of(new M("f", "(I)I", PS, (mv, l) -> {
                line(mv, 1); mv.visitVarInsn(Opcodes.ILOAD, 0); i(mv, Opcodes.IRETURN); line(mv, 2); i(mv, Opcodes.NOP); })))), "p.F6#f(I)I");
        many(ps, "F6b-trailingNopLvtStart", "domain", () -> Map.of("p/F6b", cls("p/F6b", 49, 0, List.of(new M("f", "(I)I", PS, (mv, l) -> {
                mv.visitVarInsn(Opcodes.ILOAD, 0); i(mv, Opcodes.IRETURN); at(mv, l, "S"); i(mv, Opcodes.NOP); at(mv, l, "E");
                mv.visitLocalVariable("y", "I", null, L(l, "S"), L(l, "E"), 1); })))), "p.F6b#f(I)I");
        many(ps, "F6c-trailingNopInANewedClass", "domain", () -> Map.of(   // F6 through another method: L31 links C6, whose g has the trailing nop
                "p/F6c", cls("p/F6c", 52, 0, List.of(new M("f", "(I)I", PS, (mv, l) -> {
                    mv.visitTypeInsn(Opcodes.NEW, "p/C6"); i(mv, Opcodes.DUP); mv.visitMethodInsn(Opcodes.INVOKESPECIAL, "p/C6", "<init>", "()V", false);
                    mv.visitVarInsn(Opcodes.ASTORE, 1); mv.visitVarInsn(Opcodes.ILOAD, 0); i(mv, Opcodes.IRETURN); }))),
                "p/C6", cls("p/C6", 49, Opcodes.ACC_FINAL, List.of(
                    new M("<init>", "()V", Opcodes.ACC_PUBLIC, (mv, l) -> { mv.visitVarInsn(Opcodes.ALOAD, 0); mv.visitMethodInsn(Opcodes.INVOKESPECIAL, "java/lang/Object", "<init>", "()V", false); i(mv, Opcodes.RETURN); }),
                    new M("g", "(I)I", PS, (mv, l) -> { line(mv, 1); mv.visitVarInsn(Opcodes.ILOAD, 0); i(mv, Opcodes.IRETURN); line(mv, 2); i(mv, Opcodes.NOP); })))),
            "p.F6c#f(I)I");
        // ---- round 2: the boundaries that hold (each inside, and equal but for the six cases)
        many(ps, "H1-trailingNopNoLine", "inside", () -> Map.of("p/H1", cls("p/H1", 49, 0, List.of(new M("f", "(I)I", PS, (mv, l) -> {
                line(mv, 1); mv.visitVarInsn(Opcodes.ILOAD, 0); i(mv, Opcodes.IRETURN); i(mv, Opcodes.NOP); })))), "p.H1#f(I)I");
        one(ps, "H2-lvtAtTheNop", "inside", "p/H2", "f", "(I)I", PS, (mv, l) -> {
            i(mv, Opcodes.ICONST_5); mv.visitVarInsn(Opcodes.ISTORE, 1); at(mv, l, "S"); i(mv, Opcodes.NOP);
            mv.visitVarInsn(Opcodes.ILOAD, 1); mv.visitVarInsn(Opcodes.ILOAD, 0); i(mv, Opcodes.IADD); i(mv, Opcodes.IRETURN); at(mv, l, "E");
            mv.visitLocalVariable("x", "I", null, L(l, "S"), L(l, "E"), 1);
        }, false);
        one(ps, "H3-lvtOnlyTheNop", "inside", "p/H3", "f", "(I)I", PS, (mv, l) -> {
            i(mv, Opcodes.ICONST_5); mv.visitVarInsn(Opcodes.ISTORE, 1); at(mv, l, "S"); i(mv, Opcodes.NOP); at(mv, l, "E");
            mv.visitVarInsn(Opcodes.ILOAD, 1); mv.visitVarInsn(Opcodes.ILOAD, 0); i(mv, Opcodes.IADD); i(mv, Opcodes.IRETURN);
            mv.visitLocalVariable("x", "I", null, L(l, "S"), L(l, "E"), 1);
        }, false);
        one(ps, "H4-paramLvtOnlyTheNop", "inside", "p/H4", "f", "(I)I", PS, (mv, l) -> {
            at(mv, l, "S"); i(mv, Opcodes.NOP); at(mv, l, "E"); mv.visitVarInsn(Opcodes.ILOAD, 0); i(mv, Opcodes.IRETURN);
            mv.visitLocalVariable("a", "I", null, L(l, "S"), L(l, "E"), 0);
        }, false);
        one(ps, "H5-lineTableOutOfOrder", "inside", "p/H5", "f", "(I)I", PS, (mv, l) -> {   // the table lists [X: 20] before [nop: 10]
            line(mv, 5); i(mv, Opcodes.ICONST_1); mv.visitVarInsn(Opcodes.ISTORE, 1);
            at(mv, l, "N"); i(mv, Opcodes.NOP); at(mv, l, "X"); mv.visitLineNumber(20, L(l, "X")); mv.visitLineNumber(10, L(l, "N"));
            mv.visitIincInsn(1, 1); mv.visitVarInsn(Opcodes.ILOAD, 1); i(mv, Opcodes.IRETURN);
        }, false);
        for (int k = 0; k < 4; k++) {
            final int nk = k;
            one(ps, "H6-switchPadding" + k, "inside", "p/H6" + k, "f", "(I)I", PS, (mv, l) -> {
                mv.visitVarInsn(Opcodes.ILOAD, 0); for (int q = 0; q < nk; q++) i(mv, Opcodes.NOP);
                mv.visitTableSwitchInsn(0, 2, L(l, "D"), L(l, "A"), L(l, "B"), L(l, "A"));
                at(mv, l, "A"); i(mv, Opcodes.NOP); mv.visitVarInsn(Opcodes.ILOAD, 0); for (int q = 0; q < nk; q++) i(mv, Opcodes.NOP);
                mv.visitLookupSwitchInsn(L(l, "D"), new int[] {-5, 7}, new Label[] {L(l, "B"), L(l, "D")});
                at(mv, l, "B"); i(mv, Opcodes.ICONST_1); i(mv, Opcodes.IRETURN);
                at(mv, l, "D"); i(mv, Opcodes.NOP); i(mv, Opcodes.ICONST_2); i(mv, Opcodes.IRETURN);
            }, false);
        }
        one(ps, "H7-wideForms", "inside", "p/H7", "f", "(I)I", PS, (mv, l) -> {
            mv.visitVarInsn(Opcodes.ILOAD, 0); i(mv, Opcodes.NOP); mv.visitVarInsn(Opcodes.ISTORE, 300); i(mv, Opcodes.NOP);
            mv.visitIincInsn(300, 1000); i(mv, Opcodes.NOP); mv.visitVarInsn(Opcodes.ILOAD, 300); i(mv, Opcodes.IRETURN);
        }, false);
        one(ps, "H8-dupNopStore", "inside", "p/H8", "f", "(I)I", PS, (mv, l) -> {
            mv.visitVarInsn(Opcodes.ILOAD, 0); i(mv, Opcodes.DUP); i(mv, Opcodes.NOP); mv.visitVarInsn(Opcodes.ISTORE, 0);
            mv.visitIincInsn(0, 3); i(mv, Opcodes.DUP); i(mv, Opcodes.NOP); mv.visitVarInsn(Opcodes.ISTORE, 1); mv.visitVarInsn(Opcodes.ILOAD, 0); i(mv, Opcodes.IADD);
            mv.visitVarInsn(Opcodes.ILOAD, 1); i(mv, Opcodes.IADD); i(mv, Opcodes.IRETURN);
        }, false);
        one(ps, "H9-longAtNopGroup", "inside", "p/H9", "f", "(I)I", PS, (mv, l) -> {
            mv.visitVarInsn(Opcodes.ILOAD, 0); i(mv, Opcodes.I2L); mv.visitVarInsn(Opcodes.ILOAD, 0); j(mv, Opcodes.IFEQ, l, "K");
            i(mv, Opcodes.LCONST_1); i(mv, Opcodes.LADD); j(mv, Opcodes.GOTO, l, "N");
            at(mv, l, "N"); i(mv, Opcodes.NOP);
            at(mv, l, "K"); i(mv, Opcodes.L2I); i(mv, Opcodes.IRETURN);
        }, false);
        many(ps, "H10-jsrReturnAddressAtNop", "outside", () -> Map.of("p/H10", cls("p/H10", 49, 0, List.of(new M("f", "(I)I", PS, (mv, l) -> {
                mv.visitVarInsn(Opcodes.ILOAD, 0); j(mv, Opcodes.JSR, l, "S"); i(mv, Opcodes.IRETURN);
                at(mv, l, "S"); mv.visitVarInsn(Opcodes.ASTORE, 1); j(mv, Opcodes.GOTO, l, "N");
                at(mv, l, "N"); i(mv, Opcodes.NOP); mv.visitVarInsn(Opcodes.RET, 1); })))), "p.H10#f(I)I");
        many(ps, "H11-newNopDupException", "outside", () -> Map.of(
                "p/H11", cls("p/H11", 52, 0, List.of(
                    new M("f", "(I)I", PS, (mv, l) -> {
                        mv.visitTypeInsn(Opcodes.NEW, "p/C11"); i(mv, Opcodes.NOP); i(mv, Opcodes.DUP); i(mv, Opcodes.NOP);
                        mv.visitMethodInsn(Opcodes.INVOKESPECIAL, "p/C11", "<init>", "()V", false); i(mv, Opcodes.NOP); mv.visitVarInsn(Opcodes.ASTORE, 1);
                        mv.visitVarInsn(Opcodes.ILOAD, 0); i(mv, Opcodes.IRETURN);
                    }),
                    new M("e", "(I)I", PS, (mv, l) -> {
                        mv.visitVarInsn(Opcodes.ILOAD, 0); j(mv, Opcodes.IFEQ, l, "R");
                        mv.visitTypeInsn(Opcodes.NEW, "java/lang/IllegalStateException"); i(mv, Opcodes.NOP); i(mv, Opcodes.DUP); i(mv, Opcodes.NOP);
                        mv.visitMethodInsn(Opcodes.INVOKESPECIAL, "java/lang/IllegalStateException", "<init>", "()V", false); i(mv, Opcodes.NOP); i(mv, Opcodes.ATHROW);
                        at(mv, l, "R"); mv.visitVarInsn(Opcodes.ILOAD, 0); i(mv, Opcodes.IRETURN);
                    }))),
                "p/C11", cls("p/C11", 52, Opcodes.ACC_FINAL, List.of(new M("<init>", "()V", Opcodes.ACC_PUBLIC, (mv, l) -> {
                    mv.visitVarInsn(Opcodes.ALOAD, 0); mv.visitMethodInsn(Opcodes.INVOKESPECIAL, "java/lang/Object", "<init>", "()V", false); i(mv, Opcodes.RETURN); })))),
            "p.C11#<init>()V", "p.H11#e(I)I", "p.H11#f(I)I");
        many(ps, "H12-thisNopFieldAndCalls", "outside", () -> {
            ClassWriter cw = writer(52);
            cw.visit(52, Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER | Opcodes.ACC_FINAL, "p/H12", null, "java/lang/Object", null);
            cw.visitField(Opcodes.ACC_PUBLIC, "x", "I", null, null).visitEnd();
            MethodVisitor mv = cw.visitMethod(Opcodes.ACC_PUBLIC, "<init>", "(I)V", null, null); mv.visitCode();   // a putfield before super, nops between
            mv.visitVarInsn(Opcodes.ALOAD, 0); mv.visitInsn(Opcodes.NOP); mv.visitVarInsn(Opcodes.ILOAD, 1); mv.visitInsn(Opcodes.NOP); mv.visitFieldInsn(Opcodes.PUTFIELD, "p/H12", "x", "I");
            mv.visitVarInsn(Opcodes.ALOAD, 0); mv.visitMethodInsn(Opcodes.INVOKESPECIAL, "java/lang/Object", "<init>", "()V", false); mv.visitInsn(Opcodes.RETURN); mv.visitMaxs(0, 0); mv.visitEnd();
            mv = cw.visitMethod(Opcodes.ACC_PUBLIC, "g", "()I", null, null); mv.visitCode(); mv.visitInsn(Opcodes.ICONST_3); mv.visitInsn(Opcodes.IRETURN); mv.visitMaxs(0, 0); mv.visitEnd();
            mv = cw.visitMethod(Opcodes.ACC_PUBLIC, "f", "(I)I", null, null); mv.visitCode();
            mv.visitVarInsn(Opcodes.ALOAD, 0); mv.visitInsn(Opcodes.NOP); mv.visitFieldInsn(Opcodes.GETFIELD, "p/H12", "x", "I");
            mv.visitVarInsn(Opcodes.ALOAD, 0); mv.visitInsn(Opcodes.NOP); mv.visitMethodInsn(Opcodes.INVOKEVIRTUAL, "p/H12", "g", "()I", false); mv.visitInsn(Opcodes.IADD);
            mv.visitVarInsn(Opcodes.ALOAD, 0); mv.visitMethodInsn(Opcodes.INVOKEVIRTUAL, "p/H12", "g", "()I", false); mv.visitInsn(Opcodes.NOP); mv.visitInsn(Opcodes.POP);   // case 3, an instance call
            mv.visitVarInsn(Opcodes.ALOAD, 0); mv.visitInsn(Opcodes.NOP); mv.visitVarInsn(Opcodes.ILOAD, 1); mv.visitInsn(Opcodes.NOP); mv.visitFieldInsn(Opcodes.PUTFIELD, "p/H12", "x", "I");
            mv.visitInsn(Opcodes.IRETURN); mv.visitMaxs(0, 0); mv.visitEnd();
            cw.visitEnd();
            return Map.of("p/H12", cw.toByteArray());
        }, "p.H12#<init>(I)V", "p.H12#f(I)I", "p.H12#g()I");
        one(ps, "H13-acmpCheckcastNullNop", "outside", "p/H13", "f", "([I)I", PS, (mv, l) -> {
            mv.visitVarInsn(Opcodes.ALOAD, 0); i(mv, Opcodes.NOP); mv.visitTypeInsn(Opcodes.CHECKCAST, "[I"); i(mv, Opcodes.NOP); i(mv, Opcodes.ACONST_NULL); i(mv, Opcodes.NOP);
            j(mv, Opcodes.IF_ACMPEQ, l, "Z"); mv.visitVarInsn(Opcodes.ALOAD, 0); i(mv, Opcodes.NOP); i(mv, Opcodes.ARRAYLENGTH); i(mv, Opcodes.IRETURN);
            at(mv, l, "Z"); i(mv, Opcodes.ICONST_0); i(mv, Opcodes.IRETURN);
        }, false);
        one(ps, "H14-nullNopStoreAndReturn", "outside", "p/H14", "f", "(I)[I", PS, (mv, l) -> {
            i(mv, Opcodes.ICONST_2); mv.visitIntInsn(Opcodes.NEWARRAY, Opcodes.T_INT); mv.visitVarInsn(Opcodes.ASTORE, 1);
            i(mv, Opcodes.ACONST_NULL); i(mv, Opcodes.NOP); mv.visitVarInsn(Opcodes.ASTORE, 1);
            mv.visitVarInsn(Opcodes.ILOAD, 0); j(mv, Opcodes.IFEQ, l, "Z"); mv.visitVarInsn(Opcodes.ALOAD, 1); i(mv, Opcodes.ARETURN);
            at(mv, l, "Z"); i(mv, Opcodes.ACONST_NULL); i(mv, Opcodes.NOP); i(mv, Opcodes.ARETURN);
        }, false);
        many(ps, "H15-callNopPopLaterTemps", "inside", () -> Map.of("p/H15", cls("p/H15", 52, 0, List.of(
            new M("g", "(I)I", PS, (mv, l) -> { mv.visitVarInsn(Opcodes.ILOAD, 0); i(mv, Opcodes.IRETURN); }),
            new M("f", "(I)I", PS, (mv, l) -> {
                mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitMethodInsn(Opcodes.INVOKESTATIC, "p/H15", "g", "(I)I", false); i(mv, Opcodes.NOP); i(mv, Opcodes.POP);
                mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitMethodInsn(Opcodes.INVOKESTATIC, "p/H15", "g", "(I)I", false);
                mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitMethodInsn(Opcodes.INVOKESTATIC, "p/H15", "g", "(I)I", false); i(mv, Opcodes.IADD); i(mv, Opcodes.IRETURN);
            })))), "p.H15#f(I)I", "p.H15#g(I)I");
        one(ps, "H16-backEdgeToNopAt0", "inside", "p/H16", "f", "(I)I", PS, (mv, l) -> {
            at(mv, l, "H"); i(mv, Opcodes.NOP); mv.visitIincInsn(0, -1); mv.visitVarInsn(Opcodes.ILOAD, 0); j(mv, Opcodes.IFGT, l, "H");
            mv.visitVarInsn(Opcodes.ILOAD, 0); i(mv, Opcodes.IRETURN);
        }, false);
        one(ps, "H17-boolParamNopsAtHeader", "inside", "p/H17", "f", "(ZI)I", PS, (mv, l) -> {
            i(mv, Opcodes.NOP); at(mv, l, "H"); i(mv, Opcodes.NOP); mv.visitIincInsn(1, -1); mv.visitVarInsn(Opcodes.ILOAD, 0); j(mv, Opcodes.IFEQ, l, "E");
            mv.visitVarInsn(Opcodes.ILOAD, 1); j(mv, Opcodes.IFGT, l, "H");
            at(mv, l, "E"); mv.visitVarInsn(Opcodes.ILOAD, 1); i(mv, Opcodes.IRETURN);
        }, false);
        many(ps, "H18-deadNopThenTypeRow", "outside", () -> Map.of("p/H18", cls("p/H18", 49, 0, List.of(new M("f", "(I)I", PS, (mv, l) -> {
                mv.visitVarInsn(Opcodes.ILOAD, 0); j(mv, Opcodes.IFEQ, l, "A");
                i(mv, Opcodes.ICONST_1); mv.visitIntInsn(Opcodes.NEWARRAY, Opcodes.T_INT); j(mv, Opcodes.GOTO, l, "K");
                at(mv, l, "A"); i(mv, Opcodes.ICONST_1); mv.visitIntInsn(Opcodes.NEWARRAY, Opcodes.T_LONG);
                at(mv, l, "K"); i(mv, Opcodes.POP); mv.visitVarInsn(Opcodes.ILOAD, 0); i(mv, Opcodes.IRETURN);
                i(mv, Opcodes.NOP); i(mv, Opcodes.ICONST_0); i(mv, Opcodes.IRETURN); })))), "p.H18#f(I)I");
        many(ps, "H19-otherMethodsCallee", "inside", () -> Map.of("p/H19", cls("p/H19", 49, 0, List.of(   // "Other methods": the callee's dead nop goes, its verdict changes (7.1)
            new M("g", "(I)I", PS, (mv, l) -> { mv.visitVarInsn(Opcodes.ILOAD, 0); i(mv, Opcodes.IRETURN); i(mv, Opcodes.NOP); }),
            new M("f", "(I)I", PS, (mv, l) -> { mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitMethodInsn(Opcodes.INVOKESTATIC, "p/H19", "g", "(I)I", false); i(mv, Opcodes.IRETURN); })))),
            "p.H19#f(I)I", "p.H19#g(I)I");
        one(ps, "H20-otherRefLocalAtNopEnd", "outside", "p/H20", "f", "(I)I", PS, (mv, l) -> {   // String in slot 1 only at a nop that ends a block; L22 counts array and class types only
            i(mv, Opcodes.ICONST_1); mv.visitIntInsn(Opcodes.NEWARRAY, Opcodes.T_INT); mv.visitVarInsn(Opcodes.ASTORE, 1);
            mv.visitVarInsn(Opcodes.ILOAD, 0); j(mv, Opcodes.IFEQ, l, "B");
            mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitMethodInsn(Opcodes.INVOKESTATIC, "java/lang/String", "valueOf", "(I)Ljava/lang/String;", false); mv.visitVarInsn(Opcodes.ASTORE, 1); i(mv, Opcodes.NOP);
            at(mv, l, "J"); i(mv, Opcodes.ACONST_NULL); mv.visitVarInsn(Opcodes.ASTORE, 1); mv.visitVarInsn(Opcodes.ILOAD, 0); i(mv, Opcodes.IRETURN);
            at(mv, l, "B"); i(mv, Opcodes.ICONST_0); mv.visitVarInsn(Opcodes.ISTORE, 1); j(mv, Opcodes.GOTO, l, "J");
        }, false);
        return ps;
    }

    static String compact(String doc) { return doc.replaceAll("\\s*\n\\s*", "").replace("\"schema\":\"achates-ir/0.1\",", ""); }

    public static void main(String[] a) throws Exception {
        Path out = Path.of(a[0]);
        Files.createDirectories(out);
        Set<String> only = new HashSet<>(Arrays.asList(a).subList(1, a.length));
        List<String> stands = new ArrayList<>(), holds = new ArrayList<>(), apart = new ArrayList<>(), aside = new ArrayList<>(), ins = new ArrayList<>(), outs = new ArrayList<>();
        for (Probe p : probes()) {
            if (!only.isEmpty() && !only.contains(p.name())) continue;
            Map<String, byte[]> cw = p.mk().make();
            Map<String, byte[]> bare = Nop.stripped(cw);
            for (var e : cw.entrySet()) Files.write(out.resolve(p.name() + "-" + e.getKey().replace('/', '_') + ".class"), e.getValue());
            for (var e : bare.entrySet()) Files.write(out.resolve(p.name() + "-" + e.getKey().replace('/', '_') + "-bare.class"), e.getValue());
            String id = p.ids().get(p.ids().size() - 1).contains("#f(") ? p.ids().get(p.ids().size() - 1) : p.ids().get(0);
            for (String x : p.ids()) if (x.contains("#f(")) id = x;
            System.out.println("== " + p.name() + " (" + String.join(", ", p.ids()) + "; " + Nop.nopCount(cw) + " nops; the text: " + p.claim() + ")");
            boolean stand;
            String d1 = null, d2 = null;
            try { d1 = Nop.document(cw, p.ids(), "assembler"); }
            catch (Throwable t) { System.out.println("   the product's lift fails with the nops (the probe is not a class the text speaks of): " + t); stands.add(p.name()); continue; }
            try { d2 = Nop.document(bare, p.ids(), "assembler"); }
            catch (Throwable t) { System.out.println("   the product cannot read the class without its nops: " + t); }
            System.out.println("   product with:    " + compact(d1));
            if (d2 != null) {
                System.out.println("   product without: " + compact(d2));
                System.out.println("   equal: " + d1.equals(d2) + "; equal with every \"at\" masked: " + d1.replaceAll("\"at\":\\d+", "\"at\":_").equals(d2.replaceAll("\"at\":\\d+", "\"at\":_")));
            }
            for (String side : List.of("with", "without")) {
                try {
                    String r = Spec2.Canonical.document(Relift2.lift(side.equals("with") ? cw : bare, p.ids(), "assembler"));
                    String d = side.equals("with") ? d1 : d2;
                    System.out.println("   Relift2 " + side + ": " + (r.equals(d) ? "= the product's" : compact(r)));
                } catch (Throwable t) { System.out.println("   Relift2 " + side + ": does not read it (" + t.getClass().getSimpleName() + ")"); }
            }
            String k;
            try { k = Klass.read(cw, id).describe(); } catch (Throwable t) { k = "fails: " + t; }
            System.out.println("   Klass (the class (i) to (iii), from the class file with its nops), " + id + ": " + k);
            try { System.out.println("   Cycles (case 6): " + Cycles.member(cw, id)); } catch (Throwable t) { System.out.println("   Cycles fails: " + t); }
            String dom;
            try { dom = Klass.domain(cw, bare); } catch (Throwable t) { dom = "the domain check fails: " + t; }
            System.out.println("   the domain (the pinned JVM loads and links both forms): " + (dom == null ? "in it" : "outside: " + dom));
            if (p.claim().equals("domain")) stand = dom == null;
            else if (dom != null) stand = true;
            else if (d2 == null) stand = true;
            else {
                int before = Nop.fails;
                Map<String, String> claims = new HashMap<>();
                claims.put("*", p.claim().equals("outside") ? "outside" : "inside");
                Map<String, String> declared = new HashMap<>();
                for (String x : p.ids()) declared.put(x.substring(x.indexOf('#') + 1), x.equals(id) ? CYCLE.getOrDefault(p.name(), "none") : "none");
                Nop.stripCompare(p.name(), d1, d2, cw, declared, claims);
                stand = Nop.fails > before;
            }
            String verdict = (stand ? "STANDS " : "holds  ") + p.claim() + (p.what().isEmpty() ? "" : ": " + p.what());
            if (p.claim().equals("N1")) { apart.add(p.name() + (stand ? " STANDS" : " holds")); System.out.println("   (apart, not counted) " + verdict); }
            else if (p.claim().equals("domain") && !stand) { aside.add(p.name()); System.out.println("   (set aside, not counted) " + verdict); }
            else { (stand ? stands : holds).add(p.name()); if (!stand) (p.claim().equals("inside") ? ins : outs).add(p.name()); System.out.println("   " + verdict); }
        }
        System.out.println("== N1, the lifter against L30 and L33 (decision \"C1-S2-f4, round 1\", item 5; for the person after step 7; not counted): " + apart);
        System.out.println("== outside the domain, set aside (the JVM refuses a form; the text says nothing): " + aside.size() + " " + aside);
        System.out.println("== judged against the round-4 text (section 19's places, which the note's section 25 keeps): " + stands.size() + " stand " + stands + ", " + holds.size() + " hold (" + ins.size() + " inside, " + outs.size() + " outside)");
        System.exit(stands.isEmpty() ? 0 : 1);
    }
}
