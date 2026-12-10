package review;

import java.nio.file.Path;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Random;
import java.util.Set;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.Label;
import org.objectweb.asm.MethodVisitor;
import org.objectweb.asm.Opcodes;

/**
 * Random programs for 3.2.3 and L19 (d) (the reviewer's, M4-T2a): each method computes values into four int locals through constants at the
 * edges of the narrow ranges, the parameters ({@code int x, int y, byte b}), conversions, bitwise and arithmetic operations, calls with narrow
 * results, an element of a {@code byte[]} and of a {@code char[]}, joins of two arms and a loop of three rounds, and passes one expression to a
 * callee with a parameter of type {@code Z}, {@code B}, {@code S} or {@code C}. The class is lifted twice: with that callee, and with the same
 * method calling {@code intArg(I)I} instead. The text decides the first from the second: the call is linked exactly when the argument is in
 * range of the type by 3.2.3, which {@link Range2a} reads on the second document's body (the same statements, the call's target aside).
 */
final class Fuzz2a {
    private Fuzz2a() {}

    static final int[] CONSTS = {-65537, -32769, -32768, -129, -128, -2, -1, 0, 1, 2, 3, 127, 128, 254, 255, 256, 32767, 32768, 65535, 65536};
    static final String[] NARROW = {"Z", "B", "S", "C"};
    static final int X = 0, Y = 1, BP = 2, BA = 3, CA = 4, L0 = 5, NL = 4, CNT = 9;

    record Gen(Random r, MethodVisitor mv) {
        /** Pushes a random int expression of depth at most {@code d}. */
        void expr(int d) {
            int k = d <= 0 ? r.nextInt(4) : r.nextInt(13);
            switch (k) {
                case 0 -> mv.visitLdcInsn(CONSTS[r.nextInt(CONSTS.length)]);
                case 1 -> mv.visitVarInsn(Opcodes.ILOAD, r.nextBoolean() ? X : Y);
                case 2 -> mv.visitVarInsn(Opcodes.ILOAD, BP);
                case 3 -> mv.visitVarInsn(Opcodes.ILOAD, L0 + r.nextInt(NL));
                case 4 -> { expr(d - 1); mv.visitInsn(new int[] {Opcodes.I2B, Opcodes.I2S, Opcodes.I2C}[r.nextInt(3)]); }
                case 5, 6, 7 -> { expr(d - 1); expr(d - 1); mv.visitInsn(new int[] {Opcodes.IAND, Opcodes.IOR, Opcodes.IXOR}[k - 5]); }
                case 8 -> { expr(d - 1); mv.visitLdcInsn(CONSTS[r.nextInt(CONSTS.length)]); mv.visitInsn(Opcodes.IAND); }
                case 9 -> { expr(d - 1); expr(d - 1); mv.visitInsn(r.nextBoolean() ? Opcodes.IADD : Opcodes.ISUB); }
                case 10 -> { expr(d - 1); String t = NARROW[r.nextInt(4)]; mv.visitMethodInsn(Opcodes.INVOKESTATIC, "f/N", "ret" + t, "(I)" + t, false); }
                case 11 -> { mv.visitVarInsn(Opcodes.ALOAD, BA); mv.visitInsn(Opcodes.ICONST_0); mv.visitInsn(Opcodes.BALOAD); }
                default -> { mv.visitVarInsn(Opcodes.ALOAD, CA); mv.visitInsn(Opcodes.ICONST_0); mv.visitInsn(Opcodes.CALOAD); }
            }
        }

        /** A statement: an assignment, a two-armed join, or a loop of three rounds that assigns. */
        void stmt(int d) {
            int k = r.nextInt(5);
            if (k <= 2) { expr(d); mv.visitVarInsn(Opcodes.ISTORE, L0 + r.nextInt(NL)); return; }
            if (k == 3) {
                Label els = new Label(), join = new Label();
                mv.visitVarInsn(Opcodes.ILOAD, X);
                mv.visitJumpInsn(Opcodes.IFLE, els);
                int v = L0 + r.nextInt(NL);
                expr(d); mv.visitVarInsn(Opcodes.ISTORE, v);
                mv.visitJumpInsn(Opcodes.GOTO, join);
                mv.visitLabel(els);
                expr(d); mv.visitVarInsn(Opcodes.ISTORE, r.nextBoolean() ? v : L0 + r.nextInt(NL));
                mv.visitLabel(join);
                return;
            }
            Label top = new Label(), end = new Label();
            mv.visitInsn(Opcodes.ICONST_3);
            mv.visitVarInsn(Opcodes.ISTORE, CNT);
            mv.visitLabel(top);
            mv.visitVarInsn(Opcodes.ILOAD, CNT);
            mv.visitJumpInsn(Opcodes.IFLE, end);
            expr(d); mv.visitVarInsn(Opcodes.ISTORE, L0 + r.nextInt(NL));
            mv.visitIincInsn(CNT, -1);
            mv.visitJumpInsn(Opcodes.GOTO, top);
            mv.visitLabel(end);
        }
    }

    /** The two classes ({@code f/N} with the narrow callees, {@code f/M} with the int callee) of {@code count} methods from {@code seed}. */
    static Map<String, byte[]> classes(long seed, int count, List<String> types) {
        ClassWriter narrow = Build2a.begin("f/N", "java/lang/Object", Opcodes.ACC_PUBLIC | Opcodes.ACC_FINAL);
        ClassWriter wide = Build2a.begin("f/M", "java/lang/Object", Opcodes.ACC_PUBLIC | Opcodes.ACC_FINAL);
        for (String t : NARROW) helper(narrow, "arg" + t, "(" + t + ")I", false);
        helper(narrow, "retZ", "(I)Z", true);
        helper(narrow, "retB", "(I)B", true);
        helper(narrow, "retS", "(I)S", true);
        helper(narrow, "retC", "(I)C", true);
        helper(wide, "intArg", "(I)I", false);
        for (int i = 0; i < count; i++) {
            String t = NARROW[new Random(seed * 1_000_003L + i).nextInt(4)];
            types.add(t);
            for (int side = 0; side < 2; side++) {
                ClassWriter cw = side == 0 ? narrow : wide;
                Random r = new Random(seed * 1_000_003L + i);   // the same program on both sides
                r.nextInt(4);
                MethodVisitor mv = cw.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "m" + i, "(IIB[B[C)I", null, null);
                mv.visitCode();
                for (int v = 0; v < NL; v++) { mv.visitInsn(Opcodes.ICONST_0); mv.visitVarInsn(Opcodes.ISTORE, L0 + v); }
                Gen g = new Gen(r, mv);
                int n = 1 + r.nextInt(4);
                for (int s = 0; s < n; s++) g.stmt(1 + r.nextInt(2));
                g.expr(1 + r.nextInt(2));
                if (side == 0) mv.visitMethodInsn(Opcodes.INVOKESTATIC, "f/N", "arg" + t, "(" + t + ")I", false);
                else mv.visitMethodInsn(Opcodes.INVOKESTATIC, "f/M", "intArg", "(I)I", false);
                mv.visitInsn(Opcodes.IRETURN);
                mv.visitMaxs(0, 0);
                mv.visitEnd();
            }
        }
        // f/M's methods call the ret* helpers of f/N, as f/N's do
        return Map.of("f/N", Build2a.done(narrow), "f/M", Build2a.done(wide));
    }

    static void helper(ClassWriter cw, String name, String desc, boolean narrowResult) {
        MethodVisitor mv = cw.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, name, desc, null, null);
        mv.visitCode();
        mv.visitVarInsn(Opcodes.ILOAD, 0);
        if (narrowResult) {
            switch (desc.charAt(desc.length() - 1)) {
                case 'Z' -> { mv.visitInsn(Opcodes.ICONST_1); mv.visitInsn(Opcodes.IAND); }
                case 'B' -> mv.visitInsn(Opcodes.I2B);
                case 'S' -> mv.visitInsn(Opcodes.I2S);
                default -> mv.visitInsn(Opcodes.I2C);
            }
        }
        mv.visitInsn(Opcodes.IRETURN);
        mv.visitMaxs(0, 0);
        mv.visitEnd();
    }

    /** Lifts and judges; returns the problems (empty: every verdict is the text's). */
    @SuppressWarnings("unchecked")
    static List<String> run(Path dir, long seed, int count, int[] tally) throws Exception {
        List<String> types = new ArrayList<>();
        Map<String, byte[]> cls = classes(seed, count, types);
        Build2a.write(dir, cls);
        List<String> nIds = new ArrayList<>(), mIds = new ArrayList<>();
        for (int i = 0; i < count; i++) { nIds.add("f.N#m" + i + "(IIB[B[C)I"); mIds.add("f.M#m" + i + "(IIB[B[C)I"); }
        Review2a.Lift n = Review2a.lift(List.of(dir), nIds, "assembler"), m = Review2a.lift(List.of(dir), mIds, "assembler");
        List<String> problems = new ArrayList<>();
        if (n.failure() != null || m.failure() != null) { problems.add("seed " + seed + ": the lifter fails: " + n.failure() + " / " + m.failure()); return problems; }
        Range2a.Result rn = Range2a.judge(n.json());
        for (String p : rn.problems()) problems.add("seed " + seed + " (linked out of range): " + p);
        var nr = Review2a.records(n.json());
        var mr = Review2a.records(m.json());
        for (int i = 0; i < count; i++) {
            String t = types.get(i);
            Map<String, Object> nRec = nr.get(nIds.get(i)), mRec = mr.get(mIds.get(i));
            if (mRec == null || mRec.containsKey("refused")) { tally[2]++; continue; }   // refused for another reason: nothing to compare
            boolean inRange = argInRange(mRec, t.charAt(0));
            boolean linked = nRec != null && !nRec.containsKey("refused");
            String nv = Review2a.verdict(nRec);
            if (inRange) tally[0]++; else tally[1]++;
            if (inRange && !linked) problems.add("seed " + seed + " m" + i + " (" + t + "): Range2a shows the argument in range (on f.M's body), the product refuses the call: " + nv);
            if (!inRange && linked) problems.add("seed " + seed + " m" + i + " (" + t + "): Range2a does not show the argument in range, the product links the call");
            if (!inRange && !nv.matches("UNKNOWN_EXTERNAL:f\\.N#arg" + t + "\\(" + t + "\\)I@\\d+")) problems.add("seed " + seed + " m" + i + " (" + t + "): out of range, and the product's record is " + nv);
        }
        return problems;
    }

    /** Whether the argument of the method's one {@code intArg} call is in range of {@code t} by 3.2.3, on the int version's body. */
    @SuppressWarnings("unchecked")
    static boolean argInRange(Map<String, Object> rec, char t) {
        // the record of f.M with intArg's call retargeted to a narrow callee is what Range2a judges: it reports the argument when not in range
        Map<String, Object> copy = (Map<String, Object>) deepRetarget(rec, t);
        Map<String, Object> doc = new java.util.LinkedHashMap<>();
        doc.put("methods", List.of(copy));
        return Range2a.judge(doc).problems().isEmpty();
    }

    @SuppressWarnings("unchecked")
    static Object deepRetarget(Object o, char t) {
        if (o instanceof Map<?, ?> m) {
            Map<String, Object> out = new java.util.LinkedHashMap<>();
            for (var e : ((Map<String, Object>) m).entrySet()) {
                Object v = e.getValue();
                if (e.getKey().equals("target") && "f.M#intArg(I)I".equals(v)) v = "f.N#arg" + t + "(" + t + ")I";
                out.put(e.getKey(), deepRetarget(v, t));
            }
            return out;
        }
        if (o instanceof List<?> l) {
            List<Object> out = new ArrayList<>();
            for (Object v : l) out.add(deepRetarget(v, t));
            return out;
        }
        return o;
    }
}
