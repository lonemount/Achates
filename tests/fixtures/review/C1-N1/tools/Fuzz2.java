package review;

import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import java.util.Random;
import java.util.TreeSet;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.Label;
import org.objectweb.asm.MethodVisitor;
import org.objectweb.asm.Opcodes;

/**
 * Round 2 of review/C1-N1: random constructors over entries carried into blocks, with their records by a second reading of the text.
 * Each class z/Z<k> (major 52, frames by ASM) has fields x:I and y:J, static h(JI)J, g(IJ)I and v(JJ)V, and a constructor ()V: block 0
 * pushes 0 to 4 entries (int, long, or the uninitialized `this`) and jumps to the next instruction, then 1 to 16 random operations, then
 * pops until the top entry is a `this`, or loads one, then java/lang/Object.<init>()V and `return`. The operations: `aload_0`, `iconst_1`,
 * `lconst_1`, `nop`, all nine stack instructions in every form that JVMS 6.5 lists, `iadd`, `ladd`, `lshl`, `l2i`, `i2l`, `lcmp`, the three
 * static calls, `putfield` of x and y (on a `this`, as L32 lifts before the superclass's constructor), `istore_1`/`iload_1`,
 * `lstore_2`/`lload_2`, and a cut (`goto` the next instruction, which starts a block: L14).
 *
 * The oracle keeps the stack of entries with their categories, not words, and applies each form as JVMS 6.5 writes it on entries (a long
 * is one entry: L2). An entry is `F` (pushed by an `aload_0` of the current block: `load this`, L30), `C` (any `this` that a cut carried:
 * `load s_i`, L15), `I` or `J`. The text's record of the constructor: lifted when the call pops an `F` (L33's first case), and
 * UNKNOWN_EXTERNAL:java.lang.Object#<init>()V at the call when it pops a `C` (L33's case of a platform constructor, 7.1); nothing else in
 * these methods is refused (the helpers are lifted callees of the run with --closure). The pinned JVM links, initializes and runs every
 * class before the run (Probes1.verified), so the oracle reads only code that verifies.
 * Usage: Fuzz2 <out dir> <seed> <count>: writes <out>/f3z/z/Z<k>.class, <out>/f3z.entries (one entry a line) and <out>/f3z.records (the
 * text's lines in records.py's form, by ascending id).
 */
public final class Fuzz2 {
    private static final int PS = Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC;
    private final Random rnd;
    private final List<Character> st = new ArrayList<>();
    private MethodVisitor mv;
    private boolean stored1, stored2;
    private final TreeSet<String> callees = new TreeSet<>();
    private String name;

    private Fuzz2(Random rnd) { this.rnd = rnd; }

    public static void main(String[] args) throws Exception {
        Path out = Path.of(args[0]);
        long seed = Long.parseLong(args[1]);
        int count = Integer.parseInt(args[2]);
        Random rnd = new Random(seed);
        TreeSet<String> lines = new TreeSet<>();
        StringBuilder entries = new StringBuilder();
        for (int k = 0; k < count; k++) {
            Fuzz2 f = new Fuzz2(rnd);
            String name = "z/Z" + k;
            byte[] b = f.write(name, lines);
            Path p = out.resolve("f3z").resolve(name + ".class");
            Files.createDirectories(p.getParent());
            Files.write(p, b);
            entries.append(name.replace('/', '.')).append("#<init>()V\n");
        }
        Files.writeString(out.resolve("f3z.entries"), entries.toString(), StandardCharsets.UTF_8);
        StringBuilder r = new StringBuilder();
        for (String l : lines) { r.append("f3z ").append(l).append('\n'); }
        Files.writeString(out.resolve("f3z.records"), r.toString(), StandardCharsets.UTF_8);
        Probes1.verified(out.resolve("f3z"));
    }

    private byte[] write(String name, TreeSet<String> lines) {
        this.name = name;
        ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_FRAMES);
        cw.visit(52, Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER, name, null, "java/lang/Object", null);
        cw.visitField(0, "x", "I", null, null).visitEnd();
        cw.visitField(0, "y", "J", null, null).visitEnd();
        helper(cw, "h", "(JI)J", Opcodes.LLOAD, Opcodes.LRETURN);
        helper(cw, "g", "(IJ)I", Opcodes.ILOAD, Opcodes.IRETURN);
        helper(cw, "v", "(JJ)V", -1, Opcodes.RETURN);
        mv = cw.visitMethod(Opcodes.ACC_PUBLIC, "<init>", "()V", null, null);
        mv.visitCode();
        int carried = rnd.nextInt(5);
        for (int i = 0; i < carried; i++) {
            switch (rnd.nextInt(3)) {
                case 0 -> { mv.visitInsn(Opcodes.ICONST_0); st.add('I'); }
                case 1 -> { mv.visitInsn(Opcodes.LCONST_0); st.add('J'); }
                default -> { mv.visitVarInsn(Opcodes.ALOAD, 0); st.add('F'); }
            }
        }
        cut();
        int ops = 1 + rnd.nextInt(16);
        for (int i = 0; i < ops; i++) {
            while (!step()) { /* draw again: the operation does not apply to this stack */ }
        }
        while (!st.isEmpty() && !isThis(top(0))) {
            if (top(0) == 'J') { mv.visitInsn(Opcodes.POP2); } else { mv.visitInsn(Opcodes.POP); }
            st.remove(st.size() - 1);
        }
        if (st.isEmpty()) { mv.visitVarInsn(Opcodes.ALOAD, 0); st.add('F'); }
        char receiver = top(0);
        Label call = new Label();
        mv.visitLabel(call);
        Probes1.superCall(mv);
        mv.visitInsn(Opcodes.RETURN);
        mv.visitMaxs(0, 0);
        mv.visitEnd();
        cw.visitEnd();
        byte[] bytes = cw.toByteArray();
        String id = name.replace('/', '.');
        lines.add(id + "#<init>()V " + (receiver == 'F' ? "lifted" : "refused UNKNOWN_EXTERNAL:java.lang.Object#<init>()V@" + call.getOffset()));
        for (String c : callees) { lines.add(id + "#" + c + " lifted"); }
        return bytes;
    }

    private static void helper(ClassWriter cw, String n, String desc, int load, int ret) {
        MethodVisitor h = cw.visitMethod(PS, n, desc, null, null);
        h.visitCode();
        if (load >= 0) { h.visitVarInsn(load, 0); }
        h.visitInsn(ret);
        h.visitMaxs(0, 0);
        h.visitEnd();
    }

    private static boolean isThis(char c) { return c == 'F' || c == 'C'; }

    private static int cat(char c) { return c == 'J' ? 2 : 1; }

    private char top(int i) { return st.get(st.size() - 1 - i); }

    private boolean has(int n) { return st.size() >= n; }

    private boolean cats(int... want) {   // the categories of the top entries, top first
        if (!has(want.length)) { return false; }
        for (int i = 0; i < want.length; i++) { if (cat(top(i)) != want[i]) { return false; } }
        return true;
    }

    private void pop(int n) { for (int i = 0; i < n; i++) { st.remove(st.size() - 1); } }

    /** Replace the top {@code n} entries (top first in {@code from}) by {@code to} (bottom first), after the instruction is written. */
    private void rewrite(int opcode, int n, String to) {
        List<Character> top = new ArrayList<>();
        for (int i = 0; i < n; i++) { top.add(top(i)); }        // top.get(0) is v1, the top entry
        pop(n);
        for (char c : to.toCharArray()) { st.add(top.get(c - '1')); }   // '1' names v1, '2' v2, ...
        mv.visitInsn(opcode);
    }

    private void cut() {
        Label l = new Label();
        mv.visitJumpInsn(Opcodes.GOTO, l);
        mv.visitLabel(l);
        for (int i = 0; i < st.size(); i++) { if (st.get(i) == 'F') { st.set(i, 'C'); } }
    }

    private void insn(int opcode, int pops, char push) {
        pop(pops);
        if (push != 0) { st.add(push); }
        mv.visitInsn(opcode);
    }

    private void call(String n, String desc, int pops, char push) {
        pop(pops);
        if (push != 0) { st.add(push); }
        mv.visitMethodInsn(Opcodes.INVOKESTATIC, name, n, desc, false);
        callees.add(n + desc);
    }

    /** One random operation, if it applies; JVMS 6.5's forms, bottom first in the result ('1' is the top entry v1 before the instruction). */
    private boolean step() {
        switch (rnd.nextInt(32)) {
            case 0, 1, 2 -> { mv.visitVarInsn(Opcodes.ALOAD, 0); st.add('F'); return true; }
            case 3 -> { insn(Opcodes.ICONST_1, 0, 'I'); return true; }
            case 4, 28, 29 -> { insn(Opcodes.LCONST_1, 0, 'J'); return true; }
            case 5 -> { mv.visitInsn(Opcodes.NOP); return true; }
            case 6 -> { if (!cats(1)) { return false; } rewrite(Opcodes.POP, 1, ""); return true; }
            case 7 -> {
                if (cats(1, 1)) { rewrite(Opcodes.POP2, 2, ""); return true; }
                if (cats(2)) { rewrite(Opcodes.POP2, 1, ""); return true; }
                return false;
            }
            case 8 -> { if (!cats(1)) { return false; } rewrite(Opcodes.DUP, 1, "11"); return true; }
            case 9 -> { if (!cats(1, 1)) { return false; } rewrite(Opcodes.DUP_X1, 2, "121"); return true; }
            case 10 -> {
                if (cats(1, 1, 1)) { rewrite(Opcodes.DUP_X2, 3, "1321"); return true; }
                if (cats(1, 2)) { rewrite(Opcodes.DUP_X2, 2, "121"); return true; }
                return false;
            }
            case 11 -> {
                if (cats(1, 1)) { rewrite(Opcodes.DUP2, 2, "2121"); return true; }
                if (cats(2)) { rewrite(Opcodes.DUP2, 1, "11"); return true; }
                return false;
            }
            case 12 -> {
                if (cats(1, 1, 1)) { rewrite(Opcodes.DUP2_X1, 3, "21321"); return true; }
                if (cats(2, 1)) { rewrite(Opcodes.DUP2_X1, 2, "121"); return true; }
                return false;
            }
            case 13 -> {
                if (cats(1, 1, 1, 1)) { rewrite(Opcodes.DUP2_X2, 4, "214321"); return true; }
                if (cats(2, 1, 1)) { rewrite(Opcodes.DUP2_X2, 3, "1321"); return true; }
                if (cats(1, 1, 2)) { rewrite(Opcodes.DUP2_X2, 3, "21321"); return true; }
                if (cats(2, 2)) { rewrite(Opcodes.DUP2_X2, 2, "121"); return true; }
                return false;
            }
            case 14 -> { if (!cats(1, 1)) { return false; } rewrite(Opcodes.SWAP, 2, "12"); return true; }
            case 15 -> { if (!has(2) || top(0) != 'I' || top(1) != 'I') { return false; } insn(Opcodes.IADD, 2, 'I'); return true; }
            case 16 -> { if (!has(2) || top(0) != 'J' || top(1) != 'J') { return false; } insn(Opcodes.LADD, 2, 'J'); return true; }
            case 17 -> { if (!has(2) || top(0) != 'I' || top(1) != 'J') { return false; } insn(Opcodes.LSHL, 2, 'J'); return true; }
            case 18 -> {
                if (has(1) && top(0) == 'J') { insn(Opcodes.L2I, 1, 'I'); return true; }
                if (has(1) && top(0) == 'I') { insn(Opcodes.I2L, 1, 'J'); return true; }
                return false;
            }
            case 19 -> { if (!has(2) || top(0) != 'J' || top(1) != 'J') { return false; } insn(Opcodes.LCMP, 2, 'I'); return true; }
            case 20 -> { if (!has(2) || top(0) != 'I' || top(1) != 'J') { return false; } call("h", "(JI)J", 2, 'J'); return true; }
            case 21 -> { if (!has(2) || top(0) != 'J' || top(1) != 'I') { return false; } call("g", "(IJ)I", 2, 'I'); return true; }
            case 22 -> { if (!has(2) || top(0) != 'J' || top(1) != 'J') { return false; } call("v", "(JJ)V", 2, (char) 0); return true; }
            case 23 -> {
                if (!has(2) || !isThis(top(1)) || (top(0) != 'I' && top(0) != 'J')) { return false; }
                boolean wide = top(0) == 'J';
                pop(2);
                mv.visitFieldInsn(Opcodes.PUTFIELD, name, wide ? "y" : "x", wide ? "J" : "I");
                return true;
            }
            case 24 -> { if (!has(1) || top(0) != 'I') { return false; } pop(1); mv.visitVarInsn(Opcodes.ISTORE, 1); stored1 = true; return true; }
            case 25 -> { if (!stored1) { return false; } mv.visitVarInsn(Opcodes.ILOAD, 1); st.add('I'); return true; }
            case 26 -> { if (!has(1) || top(0) != 'J') { return false; } pop(1); mv.visitVarInsn(Opcodes.LSTORE, 2); stored2 = true; return true; }
            case 27 -> { if (!stored2) { return false; } mv.visitVarInsn(Opcodes.LLOAD, 2); st.add('J'); return true; }
            default -> { cut(); return true; }
        }
    }
}
