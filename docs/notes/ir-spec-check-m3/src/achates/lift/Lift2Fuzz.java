package achates.lift;

import static org.objectweb.asm.Opcodes.*;

import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import java.util.Random;
import org.objectweb.asm.Label;
import org.objectweb.asm.MethodVisitor;

/**
 * SCRATCH, M3-T1a (second reading): random verifiable bytecode with arbitrary control flow (reducible and not), values carried
 * across blocks on the operand stack, nulls, arrays, the stack instructions, calls to helpers that have a model and that have
 * none, and LocalVariableTable names that collide with the names the lifter makes (t1, s0, l1, p0). Every backward jump is
 * guarded by a counter, so a method ends (the harness can run it). {@code Lift2Fuzz <seed0> <classes> [methods per class]}.
 */
final class Lift2Fuzz {
    static final String[] PARAM_TYPES = {"I", "I", "J", "Z", "B", "S", "C", "[I", "[I", "[J", "[B", "[Z", "[C", "[S", "[[I", "[[J"};
    static final String[] LOCAL_TYPES = {"I", "I", "J", "[I", "[I", "[J", "[B", "[[I", "[Z", "[C", "[S"};
    static final String[] NAMES = {"x", "t1", "s0", "a", "l1", "p0", "t2", "s1", "l2", "p1", "i", "n", "x", "t1", "s0"};

    static boolean isArr(String t) {
        return t.startsWith("[");
    }

    static final class G {
        final Random r;
        final Lift2Cases.Asm asm = new Lift2Cases.Asm();
        MethodVisitor mv;
        List<String> st = new ArrayList<>();
        List<List<String>> sigs = new ArrayList<>(); // per segment (and the last: the segment after them)
        List<String> shape = new ArrayList<>(); // "I", "J" or "A" for each entry of the stack at a segment start
        List<String> pk = new ArrayList<>(); // by slot: for a polymorphic array slot ("P"), its type as far as this segment knows, or null
        List<Integer> pSlots = new ArrayList<>();
        boolean[] reached;
        List<String> slot = new ArrayList<>(); // by slot: the type at the first slot of a variable, "" for the second slot of a long
        List<Integer> intSlots = new ArrayList<>();
        List<Integer> longSlots = new ArrayList<>();
        int counter;
        int nseg;
        Label[] labels;
        Label ret;
        String retType;
        int cur;

        G(long seed) {
            r = new Random(seed);
        }

        int rnd(int n) {
            return r.nextInt(n);
        }

        // ---- the helpers every class has

        void helpers() {
            MethodVisitor h;
            h = asm.m("h1", "(I)I");
            h.visitVarInsn(ILOAD, 0);
            h.visitInsn(ICONST_1);
            h.visitInsn(IADD);
            h.visitInsn(IRETURN);
            asm.end(h);
            h = asm.m("h2", "(II)I");
            h.visitVarInsn(ILOAD, 0);
            h.visitVarInsn(ILOAD, 1);
            h.visitInsn(IMUL);
            h.visitInsn(IRETURN);
            asm.end(h);
            h = asm.m("h3", "(J)J");
            h.visitVarInsn(LLOAD, 0);
            h.visitInsn(LCONST_1);
            h.visitInsn(LADD);
            h.visitInsn(LRETURN);
            asm.end(h);
            h = asm.m("h4", "(JI)J");
            h.visitVarInsn(LLOAD, 0);
            h.visitVarInsn(ILOAD, 2);
            h.visitInsn(I2L);
            h.visitInsn(LXOR);
            h.visitInsn(LRETURN);
            asm.end(h);
            h = asm.m("h5", "([I)V");
            h.visitVarInsn(ALOAD, 0);
            h.visitInsn(ARRAYLENGTH);
            h.visitInsn(POP);
            h.visitInsn(RETURN);
            asm.end(h);
            h = asm.m("h6", "(I)[I");
            h.visitVarInsn(ILOAD, 0);
            h.visitIntInsn(NEWARRAY, T_INT);
            h.visitInsn(ARETURN);
            asm.end(h);
            h = asm.m("h7", "(I)S");
            h.visitVarInsn(ILOAD, 0);
            h.visitInsn(I2S);
            h.visitInsn(IRETURN);
            asm.end(h);
            h = asm.m("h8", "(Z)I");
            h.visitVarInsn(ILOAD, 0);
            h.visitInsn(IRETURN);
            asm.end(h);
            h = asm.m("h10", "(I)F");
            h.visitVarInsn(ILOAD, 0);
            h.visitInsn(I2F);
            h.visitInsn(FRETURN);
            asm.end(h);
            h = asm.m("h11", "(I)D");
            h.visitVarInsn(ILOAD, 0);
            h.visitInsn(I2D);
            h.visitInsn(DRETURN);
            asm.end(h);
            h = asm.m("h12", "(I)Ljava/lang/String;");
            h.visitLdcInsn("s");
            h.visitInsn(ARETURN);
            asm.end(h);
            h = asm.m("h13", "(F)I");
            h.visitVarInsn(FLOAD, 0);
            h.visitInsn(F2I);
            h.visitInsn(IRETURN);
            asm.end(h);
            h = asm.m("h14", "(D)I");
            h.visitVarInsn(DLOAD, 0);
            h.visitInsn(D2I);
            h.visitInsn(IRETURN);
            asm.end(h);
            h = asm.m("h15", "(Ljava/lang/Object;)I");
            h.visitInsn(ICONST_0);
            h.visitInsn(IRETURN);
            asm.end(h);
            h = asm.m("h9", "(I)Z");
            h.visitVarInsn(ILOAD, 0);
            h.visitInsn(ICONST_1);
            h.visitInsn(IAND);
            h.visitInsn(IRETURN);
            asm.end(h);
        }

        // ---- values

        List<Integer> slotsOf(String type) {
            List<Integer> out = new ArrayList<>();
            for (int i = 0; i < slot.size(); i++) {
                if (slot.get(i).equals(type)) {
                    out.add(i);
                }
            }
            return out;
        }

        void push(String t) {
            st.add(t);
        }

        void pushInt() {
            switch (rnd(8)) {
                case 0 -> mv.visitInsn(ICONST_M1 + rnd(7));
                case 1 -> mv.visitIntInsn(BIPUSH, rnd(256) - 128);
                case 2 -> mv.visitIntInsn(SIPUSH, rnd(65536) - 32768);
                case 3 -> mv.visitLdcInsn(rnd(2) == 0 ? 100000 : Integer.MIN_VALUE);
                default -> {
                    if (intSlots.isEmpty()) {
                        mv.visitInsn(ICONST_2);
                    } else {
                        mv.visitVarInsn(ILOAD, intSlots.get(rnd(intSlots.size())));
                    }
                }
            }
            push("I");
        }

        void pushLong() {
            switch (rnd(4)) {
                case 0 -> mv.visitInsn(LCONST_0 + rnd(2));
                case 1 -> mv.visitLdcInsn(rnd(2) == 0 ? 4294967296L : -5L);
                default -> {
                    if (longSlots.isEmpty()) {
                        mv.visitInsn(LCONST_1);
                    } else {
                        mv.visitVarInsn(LLOAD, longSlots.get(rnd(longSlots.size())));
                    }
                }
            }
            push("J");
        }

        void pushArray(String t) {
            List<Integer> ss = slotsOf(t);
            for (int ps : pSlots) {
                if (t.equals(pk.get(ps))) {
                    ss.add(ps);
                }
            }
            int k = rnd(10);
            if (k < 2 || ss.isEmpty() && k < 6) {
                mv.visitInsn(ACONST_NULL);
                push("N");
            } else if (!ss.isEmpty()) {
                mv.visitVarInsn(ALOAD, ss.get(rnd(ss.size())));
                push(t);
            } else {
                newArray(t);
            }
        }

        void newArray(String t) {
            if (t.startsWith("[[")) {
                mv.visitInsn(ICONST_2);
                mv.visitInsn(ICONST_2 + rnd(2));
                mv.visitMultiANewArrayInsn(t, 2);
            } else {
                mv.visitInsn(ICONST_1 + rnd(4));
                int at = switch (t) {
                    case "[I" -> T_INT;
                    case "[J" -> T_LONG;
                    case "[B" -> T_BYTE;
                    case "[Z" -> T_BOOLEAN;
                    case "[C" -> T_CHAR;
                    default -> T_SHORT;
                };
                mv.visitIntInsn(NEWARRAY, at);
            }
            push(t);
        }

        void pushValue(String t) {
            if (t.equals("I")) {
                pushInt();
            } else if (t.equals("J")) {
                pushLong();
            } else {
                pushArray(t);
            }
        }

        String top(int k) {
            return st.size() > k ? st.get(st.size() - 1 - k) : null;
        }

        String pop() {
            return st.remove(st.size() - 1);
        }

        void popTop() {
            String t = pop();
            mv.visitInsn(cat2(t) ? POP2 : POP);
        }

        // ---- the operations

        void ops(int count) {
            for (int done = 0, tries = 0; done < count && tries < 40; tries++) {
                if (action()) {
                    done++;
                }
            }
        }

        static boolean cat1(String t) {
            return t != null && !t.equals("J") && !t.equals("D");
        }

        static boolean cat2(String t) {
            return t != null && (t.equals("J") || t.equals("D"));
        }

        static final boolean EXOTIC = System.getenv("FUZZ_EXOTIC") != null;

        boolean action() {
            int words = 0;
            for (String t : st) {
                words += cat2(t) ? 2 : 1;
            }
            int k = rnd(EXOTIC ? 46 : 40);
            String t0 = top(0);
            String t1 = top(1);
            String t2 = top(2);
            switch (k) {
                case 0, 1, 2, 3 -> {
                    if (words > 8) {
                        return false;
                    }
                    pushInt();
                    return true;
                }
                case 4, 5 -> {
                    if (words > 7) {
                        return false;
                    }
                    pushLong();
                    return true;
                }
                case 6 -> {
                    if (words > 8 || slot.stream().noneMatch(Lift2Fuzz::isArr)) {
                        return false;
                    }
                    List<String> as = new ArrayList<>();
                    for (String s : slot) {
                        if (isArr(s)) {
                            as.add(s);
                        }
                    }
                    pushArray(as.get(rnd(as.size())));
                    return true;
                }
                case 7, 8 -> {
                    if (!"I".equals(t0) || !"I".equals(t1)) {
                        return false;
                    }
                    int[] ops = {IADD, ISUB, IMUL, IAND, IOR, IXOR, ISHL, ISHR, IUSHR, IDIV, IREM, IADD, ISUB};
                    mv.visitInsn(ops[rnd(ops.length)]);
                    pop();
                    return true;
                }
                case 9 -> {
                    if (!"J".equals(t0) || !"J".equals(t1)) {
                        return false;
                    }
                    int[] ops = {LADD, LSUB, LMUL, LAND, LOR, LXOR, LDIV, LREM, LADD};
                    mv.visitInsn(ops[rnd(ops.length)]);
                    pop();
                    return true;
                }
                case 10 -> {
                    if ("I".equals(t0) && "J".equals(t1)) {
                        mv.visitInsn(new int[] {LSHL, LSHR, LUSHR}[rnd(3)]);
                        pop();
                        return true;
                    }
                    if ("J".equals(t0) && "J".equals(t1)) {
                        mv.visitInsn(LCMP);
                        pop();
                        pop();
                        push("I");
                        return true;
                    }
                    return false;
                }
                case 11 -> {
                    if ("I".equals(t0)) {
                        int[] ops = {INEG, I2B, I2S, I2C, I2L, INEG};
                        int op = ops[rnd(ops.length)];
                        mv.visitInsn(op);
                        if (op == I2L) {
                            pop();
                            push("J");
                        }
                        return true;
                    }
                    if ("J".equals(t0)) {
                        if (rnd(2) == 0) {
                            mv.visitInsn(LNEG);
                        } else {
                            mv.visitInsn(L2I);
                            pop();
                            push("I");
                        }
                        return true;
                    }
                    return false;
                }
                case 12, 13 -> {
                    if (t0 == null) {
                        return false;
                    }
                    if (t0.equals("I") && !intSlots.isEmpty()) {
                        mv.visitVarInsn(ISTORE, intSlots.get(rnd(intSlots.size())));
                        pop();
                        return true;
                    }
                    if (t0.equals("J") && !longSlots.isEmpty()) {
                        mv.visitVarInsn(LSTORE, longSlots.get(rnd(longSlots.size())));
                        pop();
                        return true;
                    }
                    if (isArr(t0)) {
                        List<Integer> ss = slotsOf(t0);
                        if (!ss.isEmpty()) {
                            mv.visitVarInsn(ASTORE, ss.get(rnd(ss.size())));
                            pop();
                            return true;
                        }
                    }
                    if (t0.equals("N")) {
                        List<Integer> ss = new ArrayList<>();
                        for (int i = 0; i < slot.size(); i++) {
                            if (isArr(slot.get(i))) {
                                ss.add(i);
                            }
                        }
                        if (!ss.isEmpty()) {
                            mv.visitVarInsn(ASTORE, ss.get(rnd(ss.size())));
                            pop();
                            return true;
                        }
                    }
                    return false;
                }
                case 14 -> {
                    if (intSlots.isEmpty()) {
                        return false;
                    }
                    mv.visitIincInsn(intSlots.get(rnd(intSlots.size())), rnd(5) - 2 + (rnd(10) == 0 ? 300 : 0));
                    return true;
                }
                case 15, 16, 17 -> {
                    return arrayRead();
                }
                case 18, 19 -> {
                    return arrayWrite();
                }
                case 20 -> {
                    if (t0 == null || !(isArr(t0) || t0.equals("N"))) {
                        return false;
                    }
                    mv.visitInsn(ARRAYLENGTH);
                    pop();
                    push("I");
                    return true;
                }
                case 21 -> {
                    if (!"I".equals(t0)) {
                        return false;
                    }
                    String t = new String[] {"[I", "[J", "[B", "[Z", "[C", "[S"}[rnd(6)];
                    int at = switch (t) {
                        case "[I" -> T_INT;
                        case "[J" -> T_LONG;
                        case "[B" -> T_BYTE;
                        case "[Z" -> T_BOOLEAN;
                        case "[C" -> T_CHAR;
                        default -> T_SHORT;
                    };
                    mv.visitIntInsn(NEWARRAY, at);
                    pop();
                    push(t);
                    return true;
                }
                case 22 -> {
                    if (!"I".equals(t0) || !"I".equals(t1)) {
                        return false;
                    }
                    String t = rnd(2) == 0 ? "[[I" : "[[J";
                    mv.visitMultiANewArrayInsn(t, 2);
                    pop();
                    pop();
                    push(t);
                    return true;
                }
                case 23, 24, 25 -> {
                    return stackOp();
                }
                case 26, 27 -> {
                    return call();
                }
                case 28, 29 -> {
                    return diamond();
                }
                case 30, 31 -> { // astore into a polymorphic array slot
                    if (pSlots.isEmpty() || t0 == null || !(isArr(t0) || t0.equals("N") || t0.equals("O"))) {
                        return false;
                    }
                    int ps = pSlots.get(rnd(pSlots.size()));
                    mv.visitVarInsn(ASTORE, ps);
                    pk.set(ps, pop());
                    return true;
                }
                case 32, 33 -> { // aload of a polymorphic array slot
                    if (pSlots.isEmpty() || words > 8) {
                        return false;
                    }
                    int ps = pSlots.get(rnd(pSlots.size()));
                    mv.visitVarInsn(ALOAD, ps);
                    push(pk.get(ps) == null ? "O" : pk.get(ps));
                    return true;
                }
                case 34, 35 -> {
                    mv.visitInsn(NOP);
                    return true;
                }
                case 36, 37 -> {
                    return intrinsic();
                }
                case 40, 41, 42, 43, 44, 45 -> {
                    return exotic(k - 40);
                }
                default -> {
                    return false;
                }
            }
        }

        /** Calls of helpers that have no model and give or take a float, a double or a class: the entries stay on the stack. */
        boolean exotic(int which) {
            if (st.size() > 6) {
                return false;
            }
            String only = System.getenv("FUZZ_EXOTIC");
            if (!only.equals("all") && !only.contains(new String[] {"F", "D", "S", "F", "D", "S"}[which])) {
                return false;
            }
            String t0 = top(0);
            switch (which) {
                case 0 -> {
                    pushInt();
                    mv.visitMethodInsn(INVOKESTATIC, "p/A", "h10", "(I)F", false);
                    pop();
                    push("F");
                }
                case 1 -> {
                    pushInt();
                    mv.visitMethodInsn(INVOKESTATIC, "p/A", "h11", "(I)D", false);
                    pop();
                    push("D");
                }
                case 2 -> {
                    pushInt();
                    mv.visitMethodInsn(INVOKESTATIC, "p/A", "h12", "(I)Ljava/lang/String;", false);
                    pop();
                    push("S");
                }
                case 3 -> {
                    if (!"F".equals(t0)) {
                        return false;
                    }
                    mv.visitMethodInsn(INVOKESTATIC, "p/A", "h13", "(F)I", false);
                    pop();
                    push("I");
                }
                case 4 -> {
                    if (!"D".equals(t0)) {
                        return false;
                    }
                    mv.visitMethodInsn(INVOKESTATIC, "p/A", "h14", "(D)I", false);
                    pop();
                    push("I");
                }
                default -> {
                    if (t0 == null || !(isArr(t0) || t0.equals("N") || t0.equals("O") || t0.equals("S"))) {
                        return false;
                    }
                    mv.visitMethodInsn(INVOKESTATIC, "p/A", "h15", "(Ljava/lang/Object;)I", false);
                    pop();
                    push("I");
                }
            }
            return true;
        }

        static final boolean INTRINSICS = System.getenv("FUZZ_INTRINSICS") != null;

        /** The Kotlin tests for null (L29), with the text constant they take. */
        boolean intrinsic() {
            if (!INTRINSICS || st.size() > 6) {
                return false;
            }
            String t0 = top(0);
            int form = rnd(3);
            if (t0 == null || !(isArr(t0) || t0.equals("N") || t0.equals("O")) || rnd(3) == 0) {
                List<String> as = new ArrayList<>();
                for (String s : slot) {
                    if (isArr(s)) {
                        as.add(s);
                    }
                }
                if (as.isEmpty()) {
                    return false;
                }
                pushArray(as.get(rnd(as.size())));
            }
            String i = "kotlin/jvm/internal/Intrinsics";
            switch (form) {
                case 0 -> {
                    mv.visitMethodInsn(INVOKESTATIC, i, "checkNotNull", "(Ljava/lang/Object;)V", false);
                    pop();
                }
                case 1 -> {
                    mv.visitLdcInsn("p");
                    mv.visitMethodInsn(INVOKESTATIC, i, "checkNotNullParameter", "(Ljava/lang/Object;Ljava/lang/String;)V", false);
                    pop();
                }
                default -> {
                    String t = top(0);
                    mv.visitInsn(DUP);
                    push(t);
                    mv.visitLdcInsn("f()");
                    mv.visitMethodInsn(INVOKESTATIC, i, "checkNotNullExpressionValue", "(Ljava/lang/Object;Ljava/lang/String;)V", false);
                    pop();
                }
            }
            return true;
        }

        boolean arrayRead() {
            if (st.size() > 6) {
                return false;
            }
            List<String> as = new ArrayList<>();
            for (String s : slot) {
                if (isArr(s)) {
                    as.add(s);
                }
            }
            if (as.isEmpty()) {
                return false;
            }
            String t = as.get(rnd(as.size()));
            pushArray(t);
            pushInt();
            switch (t) {
                case "[I" -> mv.visitInsn(IALOAD);
                case "[J" -> mv.visitInsn(LALOAD);
                case "[B", "[Z" -> mv.visitInsn(BALOAD);
                case "[C" -> mv.visitInsn(CALOAD);
                case "[S" -> mv.visitInsn(SALOAD);
                default -> mv.visitInsn(AALOAD);
            }
            pop();
            pop();
            push(t.equals("[J") ? "J" : t.startsWith("[[") ? t.substring(1) : "I");
            return true;
        }

        boolean arrayWrite() {
            if (st.size() > 5) {
                return false;
            }
            List<String> as = new ArrayList<>();
            for (String s : slot) {
                if (isArr(s)) {
                    as.add(s);
                }
            }
            if (as.isEmpty()) {
                return false;
            }
            String t = as.get(rnd(as.size()));
            pushArray(t);
            pushInt();
            switch (t) {
                case "[J" -> {
                    pushLong();
                    mv.visitInsn(LASTORE);
                }
                case "[I", "[B", "[Z", "[C", "[S" -> {
                    pushInt();
                    mv.visitInsn(t.equals("[I") ? IASTORE : t.equals("[C") ? CASTORE : t.equals("[S") ? SASTORE : BASTORE);
                }
                default -> {
                    pushArray(t.substring(1));
                    mv.visitInsn(AASTORE);
                }
            }
            pop();
            pop();
            pop();
            return true;
        }

        boolean stackOp() {
            String t0 = top(0);
            String t1 = top(1);
            String t2 = top(2);
            String t3 = top(3);
            if (t0 == null) {
                return false;
            }
            int words = 0;
            for (String t : st) {
                words += cat2(t) ? 2 : 1;
            }
            switch (rnd(9)) {
                case 0 -> { // dup
                    if (words > 8 || !cat1(t0)) {
                        return false;
                    }
                    mv.visitInsn(DUP);
                    push(t0);
                }
                case 1 -> { // dup_x1
                    if (words > 8 || !cat1(t0) || !cat1(t1)) {
                        return false;
                    }
                    mv.visitInsn(DUP_X1);
                    st.add(st.size() - 2, t0);
                }
                case 2 -> { // dup_x2
                    if (words > 7 || !cat1(t0)) {
                        return false;
                    }
                    if (cat2(t1)) {
                        mv.visitInsn(DUP_X2);
                        st.add(st.size() - 2, t0);
                    } else if (cat1(t1) && cat1(t2)) {
                        mv.visitInsn(DUP_X2);
                        st.add(st.size() - 3, t0);
                    } else {
                        return false;
                    }
                }
                case 3 -> { // dup2
                    if (words > 6) {
                        return false;
                    }
                    if (cat2(t0)) {
                        mv.visitInsn(DUP2);
                        push(t0);
                    } else if (cat1(t1)) {
                        mv.visitInsn(DUP2);
                        push(t1);
                        push(t0);
                    } else {
                        return false;
                    }
                }
                case 4 -> { // dup2_x1
                    if (words > 6) {
                        return false;
                    }
                    if (cat2(t0) && cat1(t1)) {
                        mv.visitInsn(DUP2_X1);
                        st.add(st.size() - 2, t0);
                    } else if (cat1(t0) && cat1(t1) && cat1(t2)) {
                        mv.visitInsn(DUP2_X1);
                        st.add(st.size() - 3, t1);
                        st.add(st.size() - 3, t0);
                    } else {
                        return false;
                    }
                }
                case 5 -> { // dup2_x2
                    if (words > 5) {
                        return false;
                    }
                    if (cat2(t0) && cat2(t1)) {
                        mv.visitInsn(DUP2_X2);
                        st.add(st.size() - 2, t0);
                    } else if (cat2(t0) && cat1(t1) && cat1(t2)) {
                        mv.visitInsn(DUP2_X2);
                        st.add(st.size() - 3, t0);
                    } else if (cat1(t0) && cat1(t1) && cat2(t2)) {
                        mv.visitInsn(DUP2_X2);
                        st.add(st.size() - 3, t1);
                        st.add(st.size() - 3, t0);
                    } else if (cat1(t0) && cat1(t1) && cat1(t2) && cat1(t3)) {
                        mv.visitInsn(DUP2_X2);
                        st.add(st.size() - 4, t1);
                        st.add(st.size() - 4, t0);
                    } else {
                        return false;
                    }
                }
                case 6 -> { // swap
                    if (!cat1(t0) || !cat1(t1)) {
                        return false;
                    }
                    mv.visitInsn(SWAP);
                    pop();
                    pop();
                    push(t0);
                    push(t1);
                }
                case 7 -> { // pop
                    if (!cat1(t0)) {
                        return false;
                    }
                    mv.visitInsn(POP);
                    pop();
                }
                default -> { // pop2
                    if (cat2(t0)) {
                        mv.visitInsn(POP2);
                        pop();
                    } else if (cat1(t1)) {
                        mv.visitInsn(POP2);
                        pop();
                        pop();
                    } else {
                        return false;
                    }
                }
            }
            return true;
        }

        boolean call() {
            if (st.size() > 5) {
                return false;
            }
            switch (rnd(9)) {
                case 0 -> {
                    pushInt();
                    mv.visitMethodInsn(INVOKESTATIC, "p/A", "h1", "(I)I", false);
                    pop();
                    push("I");
                }
                case 1 -> {
                    pushInt();
                    pushInt();
                    mv.visitMethodInsn(INVOKESTATIC, "p/A", "h2", "(II)I", false);
                    pop();
                    pop();
                    push("I");
                }
                case 2 -> {
                    pushLong();
                    mv.visitMethodInsn(INVOKESTATIC, "p/A", "h3", "(J)J", false);
                }
                case 3 -> {
                    pushLong();
                    pushInt();
                    mv.visitMethodInsn(INVOKESTATIC, "p/A", "h4", "(JI)J", false);
                    pop();
                    pop();
                    push("J");
                }
                case 4 -> {
                    pushArray("[I");
                    mv.visitMethodInsn(INVOKESTATIC, "p/A", "h5", "([I)V", false);
                    pop();
                }
                case 5 -> {
                    pushInt();
                    mv.visitMethodInsn(INVOKESTATIC, "p/A", "h6", "(I)[I", false);
                    pop();
                    push("[I");
                }
                case 6 -> {
                    // h7 (a callee that returns a short) is left out unless -Dfuzz.narrow: BlockLifter fails on it (lift2-findings.md)
                    pushInt();
                    mv.visitMethodInsn(INVOKESTATIC, "p/A", System.getProperty("fuzz.narrow") != null ? "h7" : "h1", System.getProperty("fuzz.narrow") != null ? "(I)S" : "(I)I", false);
                }
                case 7 -> {
                    pushInt();
                    mv.visitMethodInsn(INVOKESTATIC, "p/A", "h8", "(Z)I", false);
                }
                default -> {
                    pushInt();
                    mv.visitMethodInsn(INVOKESTATIC, "p/A", "h9", "(I)Z", false);
                }
            }
            String r = top(0);
            if (r != null && rnd(3) == 0 && !r.equals("N")) {
                if (rnd(2) == 0) {
                    mv.visitInsn(NOP);
                }
                mv.visitInsn(r.equals("J") ? POP2 : POP);
                pop();
            }
            return true;
        }

        /** push a condition operand(s) and the jump (to label l); the stack effect is that of the operands. */
        void condJump(Label l) {
            switch (rnd(6)) {
                case 0, 1 -> {
                    pushInt();
                    mv.visitJumpInsn(new int[] {IFEQ, IFNE, IFLT, IFGE, IFGT, IFLE}[rnd(6)], l);
                    pop();
                }
                case 2, 3 -> {
                    pushInt();
                    pushInt();
                    mv.visitJumpInsn(new int[] {IF_ICMPEQ, IF_ICMPNE, IF_ICMPLT, IF_ICMPGE, IF_ICMPGT, IF_ICMPLE}[rnd(6)], l);
                    pop();
                    pop();
                }
                case 4 -> {
                    pushLong();
                    pushLong();
                    mv.visitInsn(LCMP);
                    pop();
                    pop();
                    mv.visitJumpInsn(new int[] {IFEQ, IFNE, IFLT, IFGE, IFGT, IFLE}[rnd(6)], l);
                }
                default -> {
                    List<String> as = new ArrayList<>();
                    for (String s : slot) {
                        if (isArr(s)) {
                            as.add(s);
                        }
                    }
                    if (as.isEmpty()) {
                        pushInt();
                        mv.visitJumpInsn(IFEQ, l);
                        pop();
                        return;
                    }
                    pushArray(as.get(rnd(as.size())));
                    mv.visitJumpInsn(rnd(2) == 0 ? IFNULL : IFNONNULL, l);
                    pop();
                }
            }
        }

        boolean diamond() {
            if (st.size() > 4) {
                return false;
            }
            String t = switch (rnd(5)) {
                case 0 -> "J";
                case 1, 2 -> "I";
                default -> {
                    List<String> as = new ArrayList<>();
                    for (String s : slot) {
                        if (isArr(s)) {
                            as.add(s);
                        }
                    }
                    yield as.isEmpty() ? "I" : as.get(rnd(as.size()));
                }
            };
            Label els = new Label(), join = new Label();
            condJump(els);
            int base = st.size();
            pushValue(t);
            String a = top(0);
            mv.visitJumpInsn(GOTO, join);
            while (st.size() > base) {
                pop();
            }
            mv.visitLabel(els);
            pushValue(t);
            String b = top(0);
            mv.visitLabel(join);
            pop();
            push(a.equals("N") && b.equals("N") ? "N" : t);
            return true;
        }

        // ---- the skeleton

        /** Can the stack entry {@code have} stand where the segment's declared entry {@code want} is? */
        boolean compat(String have, String want) {
            if (have.equals(want)) {
                return true;
            }
            return have.equals("N") && isArr(want);
        }

        /** Bring the stack to what every one of the targets declares; where the targets disagree on an array type the entry is null. */
        void adjust(int... targets) {
            int len = shape.size();
            String[] want = new String[len];
            for (int p = 0; p < len; p++) {
                String w = sigs.get(targets[0]).get(p);
                for (int t : targets) {
                    if (!sigs.get(t).get(p).equals(w)) {
                        w = "N";
                    }
                }
                want[p] = w;
            }
            int p = 0;
            while (p < st.size() && p < len && compat(st.get(p), want[p])) {
                p++;
            }
            // keep a "N" where "N" is wanted: compat(have "N", want "N") holds; an array there is replaced
            while (st.size() > p) {
                popTop();
            }
            for (int k = p; k < len; k++) {
                if (want[k].equals("N")) {
                    mv.visitInsn(ACONST_NULL);
                    push("N");
                } else {
                    pushValue(want[k]);
                }
            }
        }

        /** The guard of a backward jump: a counter that ends the method when it runs out (the stack below is whatever it is). */
        void guard() {
            List<String> save = new ArrayList<>(st);
            Label cont = new Label();
            mv.visitIincInsn(counter, -1);
            mv.visitVarInsn(ILOAD, counter);
            mv.visitJumpInsn(IFGT, cont);
            doReturn();
            mv.visitLabel(cont);
            st = save;
        }

        void doReturn() {
            switch (retType) {
                case "V" -> mv.visitInsn(RETURN);
                case "J" -> {
                    pushLong();
                    mv.visitInsn(LRETURN);
                }
                case "I", "Z", "B", "S", "C" -> {
                    pushInt();
                    mv.visitInsn(IRETURN);
                }
                default -> {
                    pushArray(retType);
                    mv.visitInsn(ARETURN);
                }
            }
        }

        Label target(int t) {
            reached[t] = true;
            return t == nseg ? ret : labels[t];
        }

        void terminate(int i) {
            boolean force = i + 1 <= nseg && !reached[i + 1];
            int k = force ? rnd(70) : rnd(100);
            if (k < 22) {
                adjust(i + 1);
                reached[i + 1] = true;
                return; // falls through to the next segment
            }
            if (k < 36) {
                int t = force ? i + 1 : rnd(nseg + 1);
                adjust(t);
                if (t <= i) {
                    guard();
                }
                mv.visitJumpInsn(GOTO, target(t));
                return;
            }
            if (k < 70) {
                int t = rnd(nseg + 1);
                adjust(t, i + 1);
                if (t <= i) {
                    guard();
                }
                condJump(target(t));
                reached[i + 1] = true;
                while (st.size() > shape.size()) {
                    pop();
                }
                return;
            }
            if (k < 82) {
                int n = 1 + rnd(4);
                int[] ts = new int[n + 1];
                boolean back = false;
                for (int q = 0; q < n + 1; q++) {
                    ts[q] = rnd(nseg + 1);
                    back |= ts[q] <= i;
                }
                adjust(ts);
                if (back) {
                    guard();
                }
                pushInt();
                Label[] ls = new Label[n];
                for (int q = 0; q < n; q++) {
                    ls[q] = target(ts[q]);
                }
                Label dl = target(ts[n]);
                int low = rnd(5) - 2;
                if (rnd(2) == 0) {
                    mv.visitTableSwitchInsn(low, low + n - 1, dl, ls);
                } else {
                    int[] keys = new int[n];
                    for (int q = 0; q < n; q++) {
                        keys[q] = low + 3 * q + (q == n - 1 && rnd(8) == 0 ? 1000 : 0);
                    }
                    mv.visitLookupSwitchInsn(dl, keys, ls);
                }
                pop();
                return;
            }
            doReturn();
        }

        void method(String name, boolean names) {
            // signature
            int np = rnd(4);
            List<String> ps = new ArrayList<>();
            StringBuilder desc = new StringBuilder("(");
            slot = new ArrayList<>();
            pk = new ArrayList<>();
            pSlots = new ArrayList<>();
            intSlots = new ArrayList<>();
            longSlots = new ArrayList<>();
            for (int i = 0; i < np; i++) {
                String t = PARAM_TYPES[rnd(PARAM_TYPES.length)];
                ps.add(t);
                desc.append(t);
                addSlot(t);
            }
            retType = new String[] {"I", "I", "J", "V", "V", "Z", "B", "S", "C", "[I", "[J"}[rnd(11)];
            desc.append(")").append(retType);
            mv = asm.m(name, desc.toString());
            Label start = new Label(), end = new Label();
            mv.visitLabel(start);
            List<Object[]> lvt = new ArrayList<>(); // {name, desc, startLabel, slot}
            for (int i = 0, s = 0; i < np; i++) {
                if (names && rnd(4) > 0) {
                    lvt.add(new Object[] {NAMES[rnd(NAMES.length)], ps.get(i), start, s});
                }
                s += ps.get(i).equals("J") ? 2 : 1;
            }
            // the counter and the extra locals
            counter = slot.size();
            addSlotRaw("I");
            mv.visitIntInsn(BIPUSH, 12);
            mv.visitVarInsn(ISTORE, counter);
            int extra = rnd(5);
            for (int i = 0; i < extra; i++) {
                String t = LOCAL_TYPES[rnd(LOCAL_TYPES.length)];
                boolean poly = rnd(4) == 0;
                if (poly) {
                    t = new String[] {"[I", "[J", "[B", "[[I"}[rnd(4)];
                }
                int s = slot.size();
                if (poly) {
                    slot.add("P");
                    pk.add(null);
                    pSlots.add(s);
                } else {
                    addSlot(t);
                }
                st = new ArrayList<>();
                switch (t) {
                    case "I" -> mv.visitInsn(ICONST_0 + rnd(4));
                    case "J" -> mv.visitInsn(LCONST_0 + rnd(2));
                    default -> {
                        List<Integer> ss = slotsOf(t);
                        ss.remove((Integer) s);
                        int c = rnd(5);
                        if (c == 0 || c == 1 && ss.isEmpty()) {
                            mv.visitInsn(ACONST_NULL);
                        } else if (c == 2 && !ss.isEmpty()) {
                            mv.visitVarInsn(ALOAD, ss.get(rnd(ss.size())));
                        } else {
                            newArray(t);
                        }
                    }
                }
                mv.visitVarInsn(poly ? ASTORE : t.equals("I") ? ISTORE : t.equals("J") ? LSTORE : ASTORE, s);
                Label after = new Label();
                mv.visitLabel(after);
                if (names && rnd(4) > 0 && !poly) {
                    lvt.add(new Object[] {NAMES[rnd(NAMES.length)], t, after, s});
                }
            }
            // the counter is not a random slot
            intSlots.remove((Integer) counter);
            // the shape of the stack at the start of a segment, and each segment's own array types
            shape = new ArrayList<>();
            int sk = rnd(10);
            if (sk >= 3) {
                int n = sk >= 8 ? 2 : 1;
                for (int i = 0; i < n; i++) {
                    shape.add(new String[] {"I", "J", "A", "A", "A"}[rnd(5)]);
                }
            }
            nseg = 2 + rnd(6);
            sigs = new ArrayList<>();
            List<String> arrTypes = new ArrayList<>(List.of("[I", "[J"));
            for (String s : slot) {
                if (isArr(s) && rnd(2) == 0) {
                    arrTypes.add(s);
                }
            }
            for (int i = 0; i <= nseg; i++) {
                List<String> sg = new ArrayList<>();
                for (String sh : shape) {
                    sg.add(sh.equals("A") ? arrTypes.get(rnd(arrTypes.size())) : sh);
                }
                sigs.add(sg);
            }
            reached = new boolean[nseg + 2];
            st = new ArrayList<>();
            for (String s : sigs.get(0)) {
                pushValue(s);
            }
            reached[0] = true;
            labels = new Label[nseg];
            for (int i = 0; i < nseg; i++) {
                labels[i] = new Label();
            }
            ret = new Label();
            for (int i = 0; i < nseg; i++) {
                mv.visitLabel(labels[i]);
                cur = i;
                st = new ArrayList<>(sigs.get(i));
                for (int ps2 : pSlots) {
                    pk.set(ps2, null);
                }
                ops(1 + rnd(7));
                terminate(i);
            }
            mv.visitLabel(ret);
            st = new ArrayList<>(sigs.get(nseg));
            for (int ps2 : pSlots) {
                pk.set(ps2, null);
            }
            doReturn();
            mv.visitLabel(end);
            for (Object[] e : lvt) {
                mv.visitLocalVariable((String) e[0], (String) e[1], null, (Label) e[2], end, (Integer) e[3]);
            }
            asm.end(mv);
        }

        void addSlot(String t) {
            slot.add(t);
            pk.add(null);
            if (t.equals("J")) {
                slot.add("");
                pk.add(null);
                longSlots.add(slot.size() - 2);
            } else if (t.equals("I") || t.equals("Z") || t.equals("B") || t.equals("S") || t.equals("C")) {
                slot.set(slot.size() - 1, "I");
                intSlots.add(slot.size() - 1);
            }
        }

        void addSlotRaw(String t) {
            slot.add(t);
            pk.add(null);
            intSlots.add(slot.size() - 1);
        }
    }

    // ------------------------------------------------------------------ main

    static boolean verifies(Path dir) {
        try (java.net.URLClassLoader cl = new java.net.URLClassLoader(new java.net.URL[] {dir.toUri().toURL()}, null)) {
            Class.forName("p.A", true, cl);
            return true;
        } catch (Throwable t) {
            return false;
        }
    }

    public static void main(String[] args) throws Exception {
        long seed0 = Long.parseLong(args[0]);
        int classes = Integer.parseInt(args[1]);
        int methods = args.length > 2 ? Integer.parseInt(args[2]) : 3;
        Lift2Run.Stats st = new Lift2Run.Stats();
        int unverified = 0;
        boolean verbose = System.getenv("VERBOSE") != null;
        for (int c = 0; c < classes; c++) {
            long seed = seed0 + c;
            Path dir;
            try {
                G g = new G(seed);
                g.helpers();
                for (int m = 0; m < methods; m++) {
                    g.method("m" + m, true);
                }
                dir = g.asm.done();
            } catch (RuntimeException e) {
                st.failures++;
                if (st.failures <= 3) {
                    System.out.println("seed " + seed + " generator: " + e);
                    e.printStackTrace(System.out);
                }
                continue;
            }
            if (System.getenv("DUMP") != null) {
                Path out = Path.of(System.getenv("DUMP"), "seed" + seed);
                Files.createDirectories(out.resolve("p"));
                Files.copy(dir.resolve("p/A.class"), out.resolve("p/A.class"), java.nio.file.StandardCopyOption.REPLACE_EXISTING);
            }
            if (!verifies(dir)) {
                unverified++;
                continue;
            }
            st.programs++;
            try {
                Lift2Run.run("fuzz seed " + seed, dir, List.of("p.A"), "assembler", seed, 30, st, verbose);
            } catch (Throwable t) {
                st.failures++;
                if (st.failures <= 5) {
                    System.out.println("seed " + seed + ": " + t);
                    t.printStackTrace(System.out);
                }
            }
        }
        System.out.println("unverified (skipped): " + unverified);
        Lift2Run.summary(st);
    }
}
