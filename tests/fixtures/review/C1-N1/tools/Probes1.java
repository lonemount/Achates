package review;

import java.nio.file.Files;
import java.nio.file.Path;
import java.util.LinkedHashMap;
import java.util.Map;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.ConstantDynamic;
import org.objectweb.asm.Handle;
import org.objectweb.asm.Label;
import org.objectweb.asm.MethodVisitor;
import org.objectweb.asm.Opcodes;

/**
 * review/C1-N1's classes, written with the pinned ASM into one directory per run of `achates extract` (run.sh says which entries and
 * what the text gives each). No class is written with COMPUTE_MAXS: a descriptor that 2.2 refuses must reach the lifter as written.
 * The classes of round 1 (F3, n7j, rec) verify on the pinned JVM; ASM computes their frames.
 * Usage: Probes1 <out dir>
 */
public final class Probes1 {
    private static final int PS = Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC;

    interface Body { void write(MethodVisitor mv); }

    public static void main(String[] args) throws Exception {
        Path out = Path.of(args[0]);
        // n1a and n1b: one class p/K, with and without the nop between `aload_0` and the call (L21, L30, L33): the same document
        write(out.resolve("n1a"), Map.of("p/K", ctorClass("p/K", 52, 1, mv -> {
            mv.visitVarInsn(Opcodes.ALOAD, 0); mv.visitInsn(Opcodes.NOP); superCall(mv); mv.visitInsn(Opcodes.RETURN); })));
        write(out.resolve("n1b"), Map.of("p/K", ctorClass("p/K", 52, 1, mv -> {
            mv.visitVarInsn(Opcodes.ALOAD, 0); superCall(mv); mv.visitInsn(Opcodes.RETURN); })));
        Map<String, byte[]> n1 = new LinkedHashMap<>();
        // the receiver moved by stack operations with no statement: two nops, `aload_0; dup; pop`, an int pushed and popped above it
        n1.put("p/Nops", ctorClass("p/Nops", 52, 1, mv -> {
            mv.visitVarInsn(Opcodes.ALOAD, 0); mv.visitInsn(Opcodes.NOP); mv.visitInsn(Opcodes.NOP); superCall(mv); mv.visitInsn(Opcodes.RETURN); }));
        n1.put("p/DupPop", ctorClass("p/DupPop", 52, 2, mv -> {
            mv.visitVarInsn(Opcodes.ALOAD, 0); mv.visitInsn(Opcodes.DUP); mv.visitInsn(Opcodes.POP); superCall(mv); mv.visitInsn(Opcodes.RETURN); }));
        n1.put("p/IntAbove", ctorClass("p/IntAbove", 52, 2, mv -> {
            mv.visitVarInsn(Opcodes.ALOAD, 0); mv.visitInsn(Opcodes.ICONST_1); mv.visitInsn(Opcodes.POP); superCall(mv); mv.visitInsn(Opcodes.RETURN); }));
        // the receiver in another local (L30: `aload 1` is `load` of that local, not `load this`): UNKNOWN_EXTERNAL at the call
        n1.put("p/Alias", ctorClass("p/Alias", 52, 1, 2, mv -> {
            mv.visitVarInsn(Opcodes.ALOAD, 0); mv.visitVarInsn(Opcodes.ASTORE, 1); mv.visitVarInsn(Opcodes.ALOAD, 1); superCall(mv);
            mv.visitInsn(Opcodes.RETURN); }));
        write(out.resolve("n1"), n1);
        // F1: a constructor whose Object.<init>()V has the receiver `this`, beside an instruction that a step-1 row refuses for its
        // descriptor (7: the row of 2.2 for `invokestatic`; a `getstatic` that L38 does not link). One directory each: a stop ends the run.
        write(out.resolve("f1-ret"), Map.of("p/BadRet", ctorClass("p/BadRet", 52, 1, mv -> {
            mv.visitVarInsn(Opcodes.ALOAD, 0); superCall(mv);
            mv.visitMethodInsn(Opcodes.INVOKESTATIC, "p/BadRet", "q", "()X", false); mv.visitInsn(Opcodes.RETURN); })));
        write(out.resolve("f1-first"), Map.of("p/BadFirst", ctorClass("p/BadFirst", 52, 1, mv -> {
            mv.visitMethodInsn(Opcodes.INVOKESTATIC, "p/BadFirst", "q", "()X", false);
            mv.visitVarInsn(Opcodes.ALOAD, 0); superCall(mv); mv.visitInsn(Opcodes.RETURN); })));
        write(out.resolve("f1-paren"), Map.of("p/NoParen", ctorClass("p/NoParen", 52, 1, mv -> {
            mv.visitVarInsn(Opcodes.ALOAD, 0); superCall(mv);
            mv.visitMethodInsn(Opcodes.INVOKESTATIC, "p/NoParen", "q", "(I", false); mv.visitInsn(Opcodes.RETURN); })));
        write(out.resolve("f1-field"), Map.of("p/BadField", ctorClass("p/BadField", 52, 1, mv -> {
            mv.visitVarInsn(Opcodes.ALOAD, 0); superCall(mv);
            mv.visitFieldInsn(Opcodes.GETSTATIC, "p/BadField", "f", "X"); mv.visitInsn(Opcodes.POP); mv.visitInsn(Opcodes.RETURN); })));
        // F1's repair read (docs/reviews/C1-N1.md, "Step before round 1"): a block of more than 65,536 stack values (ASM Frame's
        // default bound) in a constructor that a row of step 1 (MONITOR) or step 2 (dead code) refuses; max_stack is the u2 maximum
        // and the code exceeds it, as a refused method may. Offsets: aload_0 0, invokespecial 1, aload_0 4 and 5, dup2 from 6.
        write(out.resolve("f1-deep"), Map.of("p/Deep", ctorClass("p/Deep", 52, 65535, mv -> {          // 32,768 dup2, monitorenter 32,774
            mv.visitVarInsn(Opcodes.ALOAD, 0); superCall(mv); mv.visitVarInsn(Opcodes.ALOAD, 0); mv.visitVarInsn(Opcodes.ALOAD, 0);
            dup2(mv, 32768); mv.visitInsn(Opcodes.MONITORENTER); mv.visitInsn(Opcodes.RETURN); })));
        write(out.resolve("f1-deepj"), Map.of("p/DeepJ", ctorClass("p/DeepJ", 52, 65535, mv -> {       // two ints, 32,768 dup2 at 2 to
            mv.visitInsn(Opcodes.ICONST_0); mv.visitInsn(Opcodes.ICONST_0); dup2(mv, 32768);            // 32,769, aconst_null 32,770,
            mv.visitInsn(Opcodes.ACONST_NULL); mv.visitInsn(Opcodes.MONITOREXIT);                       // monitorexit 32,771, then the
            mv.visitVarInsn(Opcodes.ALOAD, 0); superCall(mv); mv.visitInsn(Opcodes.RETURN); })));       // receiver and the call
        write(out.resolve("f1-dead"), Map.of("p/DeadD", ctorClass("p/DeadD", 52, 65535, mv -> {        // the deep block dead after the
            mv.visitVarInsn(Opcodes.ALOAD, 0); superCall(mv); mv.visitInsn(Opcodes.RETURN);             // return (iconst_0 at 5)
            mv.visitInsn(Opcodes.ICONST_0); mv.visitInsn(Opcodes.ICONST_0); dup2(mv, 32768); mv.visitInsn(Opcodes.RETURN); })));
        write(out.resolve("c-deep"), Map.of("p/DeepC", ctorClass("p/DeepC", 52, 65535, mv -> {         // the control: 65,536 values,
            mv.visitVarInsn(Opcodes.ALOAD, 0); superCall(mv); mv.visitVarInsn(Opcodes.ALOAD, 0); mv.visitVarInsn(Opcodes.ALOAD, 0);
            dup2(mv, 32767); mv.visitInsn(Opcodes.MONITORENTER); mv.visitInsn(Opcodes.RETURN); })));    // monitorenter 32,773
        write(out.resolve("f1-max"), Map.of("p/Max", ctorClass("p/Max", 52, 65535, mv -> {             // code_length 65,535: 65,527
            mv.visitVarInsn(Opcodes.ALOAD, 0); superCall(mv); mv.visitVarInsn(Opcodes.ALOAD, 0); mv.visitVarInsn(Opcodes.ALOAD, 0);
            dup2(mv, 65527); mv.visitInsn(Opcodes.MONITORENTER); mv.visitInsn(Opcodes.RETURN); })));    // dup2, monitorenter 65,533
        // F2: between `aload_0` and the call, an instruction whose descriptor JVMS 4.3 reads (4.2.1 and 4.2.2 allow the class name),
        // so its stack effect is defined and the receiver entry stays `load this`, and whose class name 2.2 cannot write, so a row of
        // step 1 refuses it. Offsets: aload_0 0, the instruction 1 (or 2 after a second load), invokespecial after it.
        write(out.resolve("f2-lt"), Map.of("p/Lt", ctorClass("p/Lt", 52, 2, mv -> {                    // `<` in the result's class
            mv.visitVarInsn(Opcodes.ALOAD, 0);
            mv.visitMethodInsn(Opcodes.INVOKESTATIC, "p/Lt", "q", "()Lp/A<B;", false); mv.visitInsn(Opcodes.POP);
            superCall(mv); mv.visitInsn(Opcodes.RETURN); })));
        write(out.resolve("f2-lts"), Map.of("p/Lts", ctorClass("p/Lts", 52, 2, mv -> {                 // a space in a parameter's
            mv.visitVarInsn(Opcodes.ALOAD, 0); mv.visitVarInsn(Opcodes.ALOAD, 0);                       // class; the second load is
            mv.visitMethodInsn(Opcodes.INVOKESTATIC, "p/Lts", "q", "(Lp/A B;)V", false);                // its argument
            superCall(mv); mv.visitInsn(Opcodes.RETURN); })));
        write(out.resolve("f2-ltg"), Map.of("p/Ltg", ctorClass("p/Ltg", 52, 2, mv -> {                 // getstatic, popped
            mv.visitVarInsn(Opcodes.ALOAD, 0);
            mv.visitFieldInsn(Opcodes.GETSTATIC, "p/Ltg", "f", "Lp/A<B;"); mv.visitInsn(Opcodes.POP);
            superCall(mv); mv.visitInsn(Opcodes.RETURN); })));
        write(out.resolve("f2-ltf"), Map.of("p/Ltf", ctorClass("p/Ltf", 52, 2, mv -> {                 // putstatic of a null
            mv.visitVarInsn(Opcodes.ALOAD, 0); mv.visitInsn(Opcodes.ACONST_NULL);
            mv.visitFieldInsn(Opcodes.PUTSTATIC, "p/Ltf", "f", "Lp/A<B;");
            superCall(mv); mv.visitInsn(Opcodes.RETURN); })));
        Handle bsm = new Handle(Opcodes.H_INVOKESTATIC, "p/Ltd", "b",
                "(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;", false);
        write(out.resolve("f2-ltd"), Map.of("p/Ltd", ctorClass("p/Ltd", 55, 2, mv -> {                 // ldc of a dynamic constant
            mv.visitVarInsn(Opcodes.ALOAD, 0);                                                          // (major 55), popped
            mv.visitLdcInsn(new ConstantDynamic("c", "Lp/A<B;", bsm)); mv.visitInsn(Opcodes.POP);
            superCall(mv); mv.visitInsn(Opcodes.RETURN); })));
        write(out.resolve("f2-par"), Map.of("p/Par", ctorClass("p/Par", 52, 3, mv -> {                 // `)` in a parameter's class:
            mv.visitVarInsn(Opcodes.ALOAD, 0); mv.visitVarInsn(Opcodes.ALOAD, 0);                       // one parameter, `Lp/A);`
            mv.visitMethodInsn(Opcodes.INVOKESTATIC, "p/Par", "q", "(Lp/A);)V", false);
            superCall(mv); mv.visitInsn(Opcodes.RETURN); })));
        write(out.resolve("f2-d255"), Map.of("p/D255", ctorClass("p/D255", 52, 2, mv -> {              // 255 dimensions, JVMS 4.3.2's
            mv.visitVarInsn(Opcodes.ALOAD, 0);                                                          // most: getstatic, popped
            mv.visitFieldInsn(Opcodes.GETSTATIC, "p/D255", "f", "[".repeat(255) + "I"); mv.visitInsn(Opcodes.POP);
            superCall(mv); mv.visitInsn(Opcodes.RETURN); })));
        write(out.resolve("c-lt"), Map.of("p/Ltok", ctorClass("p/Ltok", 52, 2, mv -> {                 // the control: f2-lt with a
            mv.visitVarInsn(Opcodes.ALOAD, 0);                                                          // result 2.2 can write
            mv.visitMethodInsn(Opcodes.INVOKESTATIC, "p/Ltok", "q", "()Lp/A;", false); mv.visitInsn(Opcodes.POP);
            superCall(mv); mv.visitInsn(Opcodes.RETURN); })));
        // N7 (Probes6's shape): f is refused by the structurer alone, so L19 (d) is not asked of its call; N7c the argument in range;
        // R7 a reducible caller with the same argument, for which (d) is asked and fails; R7c in range, lifted
        Map<String, byte[]> n7 = new LinkedHashMap<>();
        n7.put("p/N7", irreducible("p/N7", false));
        n7.put("p/N7c", irreducible("p/N7c", true));
        n7.put("p/R7", reducible("p/R7", false));
        n7.put("p/R7c", reducible("p/R7c", true));
        write(out.resolve("n7"), n7);
        // N8 (Probes6's shapes): f(I)I is `iload_0; ireturn` and dead `iconst_0; pop; new T; pop; iconst_0; ireturn` (new at 4)
        Map<String, byte[]> n8 = new LinkedHashMap<>();
        n8.put("p/N8b", deadNew("p/N8b", "p/N8y", 52));                 // Link(N8y) fails: the verifier refuses N8y
        n8.put("p/N8y", badVerify("p/N8y"));
        n8.put("p/N8c", deadNew("p/N8c", "p/N8x", 52));                 // N8x's superclass is not on the class path
        n8.put("p/N8x", empty("p/N8x", "p/N8gone", 52));
        n8.put("p/N8ok", deadNew("p/N8ok", "p/N8z", 52));               // N8z links: step 1 finds nothing, step 2 names iconst_0 at 2
        n8.put("p/N8z", empty("p/N8z", "java/lang/Object", 52));
        n8.put("p/N8v", deadReturn("p/N8v", 50));                       // a class at 50: step 1's class row, VERIFIER_CHOICE alone
        n8.put("p/N8w", deadReturn("p/N8w", 52));                       // its control at 52: step 2's iconst_0 at 2
        write(out.resolve("n8"), n8);
        // Round 1, F3: a block entered with ints on the stack (`iconst_0; goto L; L:`; L15: the entries are `load s0`, `load s1`), `this`
        // loaded in the block and moved across them by stack instructions (L2), so the call's receiver is still the entry `load this`
        // (L30, L33). One directory each: the finding is pinned per run. Offsets: iconst_0 0, goto 1, aload_0 4 (5 after two ints).
        write(out.resolve("f3-swap"), Map.of("p/InSwap", carried("p/InSwap", 1, mv -> {                 // swap 5, pop 6, call 7
            mv.visitVarInsn(Opcodes.ALOAD, 0); mv.visitInsn(Opcodes.SWAP); mv.visitInsn(Opcodes.POP); superCall(mv); })));
        write(out.resolve("f3-dupx1"), Map.of("p/InDupX1", carried("p/InDupX1", 1, mv -> {              // dup_x1 5, pops, call 8
            mv.visitVarInsn(Opcodes.ALOAD, 0); mv.visitInsn(Opcodes.DUP_X1); mv.visitInsn(Opcodes.POP); mv.visitInsn(Opcodes.POP);
            superCall(mv); })));
        write(out.resolve("f3-dup2"), Map.of("p/InDup2", carried("p/InDup2", 1, mv -> {                 // dup2 5, pop2 6, call 7,
            mv.visitVarInsn(Opcodes.ALOAD, 0); mv.visitInsn(Opcodes.DUP2); mv.visitInsn(Opcodes.POP2); superCall(mv);  // then the
            mv.visitInsn(Opcodes.POP); })));                                                            // carried int popped
        write(out.resolve("f3-dupx2"), Map.of("p/InDupX2", carried("p/InDupX2", 2, mv -> {              // dup_x2 6 (form 1: four
            mv.visitVarInsn(Opcodes.ALOAD, 0); mv.visitInsn(Opcodes.DUP_X2); mv.visitInsn(Opcodes.POP);  // one-word entries), three
            mv.visitInsn(Opcodes.POP); mv.visitInsn(Opcodes.POP); superCall(mv); })));                    // pops, call 10
        // F3's controls: the call before the carried int is touched; the carried int popped before the load; the same swap with the int
        // pushed in the block; two receivers, one popped after the call; slot 0 rewritten as an int (L1: another local) after the load
        Map<String, byte[]> f3c = new LinkedHashMap<>();
        f3c.put("p/In0", carried("p/In0", 1, mv -> { mv.visitVarInsn(Opcodes.ALOAD, 0); superCall(mv); mv.visitInsn(Opcodes.POP); }));
        f3c.put("p/InPopFirst", carried("p/InPopFirst", 1, mv -> { mv.visitInsn(Opcodes.POP); mv.visitVarInsn(Opcodes.ALOAD, 0); superCall(mv); }));
        f3c.put("p/SwapIn", carried("p/SwapIn", 0, mv -> { mv.visitInsn(Opcodes.ICONST_0); mv.visitVarInsn(Opcodes.ALOAD, 0);
            mv.visitInsn(Opcodes.SWAP); mv.visitInsn(Opcodes.POP); superCall(mv); }));
        f3c.put("p/TwoThis", carried("p/TwoThis", 0, mv -> { mv.visitVarInsn(Opcodes.ALOAD, 0); mv.visitVarInsn(Opcodes.ALOAD, 0);
            superCall(mv); mv.visitInsn(Opcodes.POP); }));
        f3c.put("p/Ist0", carried("p/Ist0", 0, mv -> { mv.visitVarInsn(Opcodes.ALOAD, 0); mv.visitInsn(Opcodes.ICONST_0);
            mv.visitVarInsn(Opcodes.ISTORE, 0); superCall(mv); }));
        write(out.resolve("f3c"), f3c);
        // Round 1, N7 with an admitted JDK row (7.2, E2): f(II)I calls java/util/Arrays.fill([BB)V with `iload_1` (not shown in range of
        // B) or `iconst_1`, on a fresh one-element byte array; N7j and N7jc then have N7's irreducible loop (block A at 11), R7j and R7jc
        // return. Offsets: iconst_1 0, newarray 1, the byte 3, invokestatic 4.
        Map<String, byte[]> n7j = new LinkedHashMap<>();
        n7j.put("p/N7j", fill("p/N7j", true, false));
        n7j.put("p/N7jc", fill("p/N7jc", true, true));
        n7j.put("p/R7j", fill("p/R7j", false, false));
        n7j.put("p/R7jc", fill("p/R7jc", false, true));
        write(out.resolve("n7j"), n7j);
        // Round 1, N1 for java/lang/Record.<init>()V (L33's second class): a record class's constructor with and without a nop
        Map<String, byte[]> rec = new LinkedHashMap<>();
        rec.put("p/RecN", record("p/RecN", true));
        rec.put("p/RecA", record("p/RecA", false));
        write(out.resolve("rec"), rec);
        // The derivations of round 1 assume that the pinned JVM verifies these classes (L12: else the text's answer is the tool's
        // failure): each is linked and initialized in a fresh loader, and each constructor run.
        for (String d : new String[] {"f3-swap", "f3-dupx1", "f3-dup2", "f3-dupx2", "f3c", "n7j", "rec"}) {
            verified(out.resolve(d));
        }
    }

    static void verified(Path dir) throws Exception {
        try (java.net.URLClassLoader loader = new java.net.URLClassLoader(new java.net.URL[] {dir.toUri().toURL()}, ClassLoader.getPlatformClassLoader());
                var files = Files.walk(dir)) {
            for (Path f : files.filter(f -> f.toString().endsWith(".class")).sorted().toList()) {
                String name = dir.relativize(f).toString().replace(java.io.File.separatorChar, '.').replaceAll("\\.class$", "");
                Class<?> c = Class.forName(name, true, loader);
                for (var k : c.getDeclaredConstructors()) {
                    if (k.getParameterCount() == 0) { k.newInstance(); }
                }
            }
        }
    }

    /** A constructor of major 52 (frames by ASM) whose code is {@code ints} times `iconst_0` and `goto L; L:` (none when 0), the body, `return`. */
    static byte[] carried(String name, int ints, Body body) {
        ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_FRAMES);
        cw.visit(52, Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER, name, null, "java/lang/Object", null);
        MethodVisitor mv = cw.visitMethod(Opcodes.ACC_PUBLIC, "<init>", "()V", null, null);
        mv.visitCode();
        if (ints > 0) {
            Label l = new Label();
            for (int k = 0; k < ints; k++) { mv.visitInsn(k == 0 ? Opcodes.ICONST_0 : Opcodes.ICONST_1); }
            mv.visitJumpInsn(Opcodes.GOTO, l); mv.visitLabel(l);
        }
        body.write(mv);
        mv.visitInsn(Opcodes.RETURN);
        mv.visitMaxs(0, 0); mv.visitEnd(); cw.visitEnd();
        return cw.toByteArray();
    }

    /** f(II)I: `iconst_1; newarray byte`, `iload_1` or `iconst_1`, `invokestatic java/util/Arrays.fill([BB)V`, N7's loop or none, `iload_0; ireturn`. */
    static byte[] fill(String name, boolean irreducible, boolean inRange) {
        ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_FRAMES);
        cw.visit(52, Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER, name, null, "java/lang/Object", null);
        MethodVisitor mv = cw.visitMethod(PS, "f", "(II)I", null, null);
        mv.visitCode();
        mv.visitInsn(Opcodes.ICONST_1); mv.visitIntInsn(Opcodes.NEWARRAY, Opcodes.T_BYTE);
        if (inRange) { mv.visitInsn(Opcodes.ICONST_1); } else { mv.visitVarInsn(Opcodes.ILOAD, 1); }
        mv.visitMethodInsn(Opcodes.INVOKESTATIC, "java/util/Arrays", "fill", "([BB)V", false);
        if (irreducible) {
            Label a = new Label(), b = new Label();
            mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitJumpInsn(Opcodes.IFEQ, b);
            mv.visitLabel(a); mv.visitIincInsn(0, 1); mv.visitJumpInsn(Opcodes.GOTO, b);
            mv.visitLabel(b); mv.visitIincInsn(0, -1); mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitJumpInsn(Opcodes.IFNE, a);
        }
        mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitInsn(Opcodes.IRETURN);
        mv.visitMaxs(0, 0); mv.visitEnd(); cw.visitEnd();
        return cw.toByteArray();
    }

    /** A final record class of major 61 with no components: `aload_0; [nop;] invokespecial java/lang/Record.<init>()V; return`. */
    static byte[] record(String name, boolean nop) {
        ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_FRAMES);
        cw.visit(61, Opcodes.ACC_PUBLIC | Opcodes.ACC_FINAL | Opcodes.ACC_SUPER | Opcodes.ACC_RECORD, name, null, "java/lang/Record", null);
        MethodVisitor mv = cw.visitMethod(Opcodes.ACC_PUBLIC, "<init>", "()V", null, null);
        mv.visitCode(); mv.visitVarInsn(Opcodes.ALOAD, 0);
        if (nop) { mv.visitInsn(Opcodes.NOP); }
        mv.visitMethodInsn(Opcodes.INVOKESPECIAL, "java/lang/Record", "<init>", "()V", false);
        mv.visitInsn(Opcodes.RETURN); mv.visitMaxs(0, 0); mv.visitEnd(); cw.visitEnd();
        return cw.toByteArray();
    }

    static void dup2(MethodVisitor mv, int n) { for (int k = 0; k < n; k++) { mv.visitInsn(Opcodes.DUP2); } }

    static void superCall(MethodVisitor mv) { mv.visitMethodInsn(Opcodes.INVOKESPECIAL, "java/lang/Object", "<init>", "()V", false); }

    static byte[] ctorClass(String name, int version, int stack, Body body) { return ctorClass(name, version, stack, 1, body); }

    static byte[] ctorClass(String name, int version, int stack, int locals, Body body) {
        ClassWriter cw = new ClassWriter(0);
        cw.visit(version, Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER, name, null, "java/lang/Object", null);
        MethodVisitor mv = cw.visitMethod(Opcodes.ACC_PUBLIC, "<init>", "()V", null, null);
        mv.visitCode();
        body.write(mv);
        mv.visitMaxs(stack, locals);
        mv.visitEnd();
        cw.visitEnd();
        return cw.toByteArray();
    }

    /** Probes6's N7: f(II)I with the call g(Z)I of `iload_1` (not shown in range) or `iconst_1`, then an irreducible loop (13.2, at 9). */
    static byte[] irreducible(String name, boolean inRange) {
        ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_FRAMES);
        cw.visit(52, Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER, name, null, "java/lang/Object", null);
        MethodVisitor mv = cw.visitMethod(PS, "f", "(II)I", null, null);
        mv.visitCode();
        Label a = new Label(), b = new Label();
        if (inRange) { mv.visitInsn(Opcodes.ICONST_1); } else { mv.visitVarInsn(Opcodes.ILOAD, 1); }
        mv.visitMethodInsn(Opcodes.INVOKESTATIC, name, "g", "(Z)I", false); mv.visitInsn(Opcodes.POP);
        mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitJumpInsn(Opcodes.IFEQ, b);
        mv.visitLabel(a); mv.visitIincInsn(0, 1); mv.visitJumpInsn(Opcodes.GOTO, b);
        mv.visitLabel(b); mv.visitIincInsn(0, -1); mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitJumpInsn(Opcodes.IFNE, a);
        mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitInsn(Opcodes.IRETURN);
        mv.visitMaxs(2, 2); mv.visitEnd();
        g(cw);
        cw.visitEnd();
        return cw.toByteArray();
    }

    /** f(II)I: `iload_1` or `iconst_1`; `invokestatic g(Z)I; ireturn`: straight line, so steps 1 to 3 accept it. */
    static byte[] reducible(String name, boolean inRange) {
        ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_FRAMES);
        cw.visit(52, Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER, name, null, "java/lang/Object", null);
        MethodVisitor mv = cw.visitMethod(PS, "f", "(II)I", null, null);
        mv.visitCode();
        if (inRange) { mv.visitInsn(Opcodes.ICONST_1); } else { mv.visitVarInsn(Opcodes.ILOAD, 1); }
        mv.visitMethodInsn(Opcodes.INVOKESTATIC, name, "g", "(Z)I", false); mv.visitInsn(Opcodes.IRETURN);
        mv.visitMaxs(1, 2); mv.visitEnd();
        g(cw);
        cw.visitEnd();
        return cw.toByteArray();
    }

    static void g(ClassWriter cw) {
        MethodVisitor mv = cw.visitMethod(PS, "g", "(Z)I", null, null);
        mv.visitCode(); mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitInsn(Opcodes.IRETURN); mv.visitMaxs(1, 1); mv.visitEnd();
    }

    static byte[] deadNew(String name, String target, int version) {
        ClassWriter cw = new ClassWriter(0);
        cw.visit(version, Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER, name, null, "java/lang/Object", null);
        MethodVisitor mv = cw.visitMethod(PS, "f", "(I)I", null, null);
        mv.visitCode();
        mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitInsn(Opcodes.IRETURN);
        mv.visitInsn(Opcodes.ICONST_0); mv.visitInsn(Opcodes.POP);
        mv.visitTypeInsn(Opcodes.NEW, target); mv.visitInsn(Opcodes.POP);
        mv.visitInsn(Opcodes.ICONST_0); mv.visitInsn(Opcodes.IRETURN);
        mv.visitMaxs(1, 1); mv.visitEnd();
        cw.visitEnd();
        return cw.toByteArray();
    }

    /** f(I)I: `iload_0; ireturn` and dead `iconst_0; ireturn`. */
    static byte[] deadReturn(String name, int version) {
        ClassWriter cw = new ClassWriter(0);
        cw.visit(version, Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER, name, null, "java/lang/Object", null);
        MethodVisitor mv = cw.visitMethod(PS, "f", "(I)I", null, null);
        mv.visitCode();
        mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitInsn(Opcodes.IRETURN);
        mv.visitInsn(Opcodes.ICONST_0); mv.visitInsn(Opcodes.IRETURN);
        mv.visitMaxs(1, 1); mv.visitEnd();
        cw.visitEnd();
        return cw.toByteArray();
    }

    /** An object class whose static bad()V is `aconst_null; areturn`: the verifier refuses the class. */
    static byte[] badVerify(String name) {
        ClassWriter cw = new ClassWriter(0);
        cw.visit(52, Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER, name, null, "java/lang/Object", null);
        MethodVisitor mv = cw.visitMethod(PS, "bad", "()V", null, null);
        mv.visitCode(); mv.visitInsn(Opcodes.ACONST_NULL); mv.visitInsn(Opcodes.ARETURN); mv.visitMaxs(1, 0); mv.visitEnd();
        cw.visitEnd();
        return cw.toByteArray();
    }

    static byte[] empty(String name, String sup, int version) {
        ClassWriter cw = new ClassWriter(0);
        cw.visit(version, Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER, name, null, sup, null);
        cw.visitEnd();
        return cw.toByteArray();
    }

    static void write(Path dir, Map<String, byte[]> classes) throws Exception {
        for (Map.Entry<String, byte[]> e : classes.entrySet()) {
            Path f = dir.resolve(e.getKey() + ".class");
            Files.createDirectories(f.getParent());
            Files.write(f, e.getValue());
        }
    }
}
