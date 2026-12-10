import java.util.ArrayList;
import java.util.List;
import java.util.Random;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.Label;
import org.objectweb.asm.MethodVisitor;
import org.objectweb.asm.Opcodes;

/**
 * Random verifiable methods for the M2-T1d review: one static method {@code f} per class, in the subset of the block form
 * (ints, longs, the stack instructions, branches, {@code lcmp}, {@code goto}, switches, returns), built so that values are
 * held on the operand stack across joins, loop headers and switch arms: every join is generated with a target stack
 * signature and each path is coerced to it. No dead code is written (ASM would turn it into {@code nop}/{@code athrow} for
 * version 50 and later, and the lifter refuses it), and every loop ends: a counter slot that no random code stores to is
 * decremented at every back edge. Division by zero, overflow and shifts happen as they may; the judge compares outcomes.
 */
final class Gen {
    static long instructions = 0, blocks = 0;

    final Random r;
    final int version;
    MethodVisitor mv;
    List<Character> stack = new ArrayList<>();   // 'I' or 'J', bottom first
    char[] slotType;                              // the type each slot holds (every slot is initialized in the prologue)
    int[] slotOf;                                 // slot index of each local variable (a long takes two)
    int counter;                                  // the loop counter's slot
    int budget;
    char retType;
    String desc;

    Gen(Random r, int version) { this.r = r; this.version = version; }

    byte[] generate(String internalName) {
        ClassWriter cw = new ClassWriter(version >= 50 ? ClassWriter.COMPUTE_FRAMES | ClassWriter.COMPUTE_MAXS : ClassWriter.COMPUTE_MAXS);
        cw.visit(version, Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER, internalName, null, "java/lang/Object", null);
        int nParams = 1 + r.nextInt(3);
        StringBuilder d = new StringBuilder("(");
        List<Character> types = new ArrayList<>();
        for (int i = 0; i < nParams; i++) { char t = r.nextInt(4) == 0 ? 'J' : 'I'; d.append(t); types.add(t); }
        retType = r.nextInt(5) == 0 ? 'J' : 'I';
        d.append(')').append(retType);
        desc = d.toString();
        int extra = 1 + r.nextInt(3);
        for (int i = 0; i < extra; i++) types.add(r.nextInt(4) == 0 ? 'J' : 'I');
        types.add('I');  // the counter
        slotOf = new int[types.size()];
        int slot = 0;
        for (int i = 0; i < types.size(); i++) { slotOf[i] = slot; slot += types.get(i) == 'J' ? 2 : 1; }
        slotType = new char[slot];
        for (int i = 0; i < types.size(); i++) slotType[slotOf[i]] = types.get(i);
        counter = slotOf[types.size() - 1];
        mv = cw.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "f", desc, null, null);
        mv.visitCode();
        // the prologue: every non-parameter slot gets a value, the counter a small one
        for (int i = nParams; i < types.size() - 1; i++) {
            if (types.get(i) == 'J') { pushJ(); mv.visitVarInsn(Opcodes.LSTORE, slotOf[i]); } else { pushI(); mv.visitVarInsn(Opcodes.ISTORE, slotOf[i]); }
            pop();
        }
        mv.visitIntInsn(Opcodes.BIPUSH, 2 + r.nextInt(3));
        mv.visitVarInsn(Opcodes.ISTORE, counter);
        instructions += 2;
        budget = 20 + r.nextInt(70);
        while (budget > 0) { budget--; step(0); }
        finish();
        mv.visitMaxs(0, 0);
        mv.visitEnd();
        cw.visitEnd();
        return cw.toByteArray();
    }

    // ---- the stack model

    int top() { return stack.size() - 1; }
    char peek(int fromTop) { return stack.get(top() - fromTop); }
    boolean has(int n) { return stack.size() >= n; }
    void push(char t) { stack.add(t); }
    char pop() { return stack.remove(top()); }
    void insn(int op) { mv.visitInsn(op); instructions++; }

    void pushI() {
        switch (r.nextInt(6)) {
            case 0 -> insn(Opcodes.ICONST_0);
            case 1 -> insn(Opcodes.ICONST_1 + r.nextInt(5));
            case 2 -> insn(Opcodes.ICONST_M1);
            case 3 -> { mv.visitIntInsn(Opcodes.BIPUSH, r.nextInt(256) - 128); instructions++; }
            case 4 -> { mv.visitIntInsn(Opcodes.SIPUSH, r.nextInt(65536) - 32768); instructions++; }
            default -> { mv.visitLdcInsn(switch (r.nextInt(4)) { case 0 -> Integer.MIN_VALUE; case 1 -> Integer.MAX_VALUE; case 2 -> 1 << 20; default -> r.nextInt(); }); instructions++; }
        }
        push('I');
    }

    void pushJ() {
        switch (r.nextInt(3)) {
            case 0 -> insn(Opcodes.LCONST_0);
            case 1 -> insn(Opcodes.LCONST_1);
            default -> { mv.visitLdcInsn(switch (r.nextInt(5)) { case 0 -> Long.MIN_VALUE; case 1 -> Long.MAX_VALUE; case 2 -> 1L << 40; case 3 -> (long) r.nextInt(); default -> r.nextLong(); }); instructions++; }
        }
        push('J');
    }

    /** A load of a random slot of the type, counting the counter too (reads are fine). */
    boolean load(char t) {
        List<Integer> slots = new ArrayList<>();
        for (int i = 0; i < slotOf.length; i++) if (slotType[slotOf[i]] == t) slots.add(slotOf[i]);
        if (slots.isEmpty()) return false;
        int s = slots.get(r.nextInt(slots.size()));
        mv.visitVarInsn(t == 'J' ? Opcodes.LLOAD : Opcodes.ILOAD, s);
        instructions++;
        push(t);
        return true;
    }

    /** A store of the top to a slot of its type, never the counter. */
    boolean store() {
        if (!has(1)) return false;
        char t = peek(0);
        List<Integer> slots = new ArrayList<>();
        for (int i = 0; i < slotOf.length; i++) if (slotType[slotOf[i]] == t && slotOf[i] != counter) slots.add(slotOf[i]);
        if (slots.isEmpty()) return false;
        int s = slots.get(r.nextInt(slots.size()));
        mv.visitVarInsn(t == 'J' ? Opcodes.LSTORE : Opcodes.ISTORE, s);
        instructions++;
        pop();
        return true;
    }

    boolean iinc() {
        List<Integer> slots = new ArrayList<>();
        for (int i = 0; i < slotOf.length; i++) if (slotType[slotOf[i]] == 'I' && slotOf[i] != counter) slots.add(slotOf[i]);
        if (slots.isEmpty()) return false;
        mv.visitIincInsn(slots.get(r.nextInt(slots.size())), r.nextInt(7) - 3);
        instructions++;
        return true;
    }

    void pushAny() { if (r.nextInt(3) == 0) pushJ(); else pushI(); }

    /** The stack becomes exactly {@code target}: the top is dropped down to the common prefix, then constants and loads fill the rest. */
    void coerce(List<Character> target) {
        int common = 0;
        while (common < stack.size() && common < target.size() && stack.get(common).equals(target.get(common))) common++;
        while (stack.size() > common) {
            char t = peek(0);
            if (t == 'J') { insn(Opcodes.POP2); pop(); }
            else if (has(2) && peek(1) == 'I' && stack.size() - 1 > common && r.nextBoolean()) { insn(Opcodes.POP2); pop(); pop(); }
            else { insn(Opcodes.POP); pop(); }
        }
        for (int i = common; i < target.size(); i++) {
            char t = target.get(i);
            if (r.nextBoolean() && load(t)) continue;
            if (t == 'J') pushJ(); else pushI();
        }
    }

    void ensureInt() { if (!has(1) || peek(0) != 'I') { if (r.nextBoolean() && load('I')) return; pushI(); } }

    // ---- sequences

    void seq(int depth) {
        int n = 1 + r.nextInt(6);
        for (int k = 0; k < n && budget > 0; k++) {
            budget--;
            step(depth);
        }
    }

    void step(int depth) {
        int big = stack.size() >= 5 ? 1 : 0;
        int choice = r.nextInt(100);
        if (depth < 4 && choice < 18) {
            switch (r.nextInt(5)) {
                case 0, 1 -> ifBranch(depth);
                case 2 -> loop(depth);
                case 3 -> switch_(depth);
                default -> gotoChain();
            }
            return;
        }
        if (big == 1 && choice < 60) { if (has(2) && binop()) return; if (store()) return; }
        switch (r.nextInt(14)) {
            case 0 -> pushAny();
            case 1 -> { if (!load(r.nextInt(3) == 0 ? 'J' : 'I')) pushAny(); }
            case 2 -> { if (!store()) pushAny(); }
            case 3 -> { if (!iinc()) pushI(); }
            case 4, 5, 6 -> { if (!binop()) pushAny(); }
            case 7 -> unary();
            case 8, 9 -> stackOp();
            case 10 -> { if (has(2) && peek(0) == 'J' && peek(1) == 'J') { insn(Opcodes.LCMP); pop(); pop(); push('I'); } else { pushJ(); pushJ(); insn(Opcodes.LCMP); pop(); pop(); push('I'); } }
            case 11 -> { if (!load('I')) pushI(); }
            default -> { if (has(2) && !binop()) pushI(); else if (!has(2)) pushI(); }
        }
    }

    boolean binop() {
        if (!has(2)) return false;
        char a = peek(1), b = peek(0);
        if (a == 'I' && b == 'I') {
            int op = switch (r.nextInt(11)) {
                case 0 -> Opcodes.IADD; case 1 -> Opcodes.ISUB; case 2 -> Opcodes.IMUL; case 3 -> Opcodes.IDIV; case 4 -> Opcodes.IREM;
                case 5 -> Opcodes.IAND; case 6 -> Opcodes.IOR; case 7 -> Opcodes.IXOR; case 8 -> Opcodes.ISHL; case 9 -> Opcodes.ISHR; default -> Opcodes.IUSHR;
            };
            insn(op); pop(); pop(); push('I');
            return true;
        }
        if (a == 'J' && b == 'J') {
            int op = switch (r.nextInt(9)) {
                case 0 -> Opcodes.LADD; case 1 -> Opcodes.LSUB; case 2 -> Opcodes.LMUL; case 3 -> Opcodes.LDIV; case 4 -> Opcodes.LREM;
                case 5 -> Opcodes.LAND; case 6 -> Opcodes.LOR; case 7 -> Opcodes.LXOR; default -> Opcodes.LCMP;
            };
            insn(op); pop(); pop(); push(op == Opcodes.LCMP ? 'I' : 'J');
            return true;
        }
        if (a == 'J' && b == 'I') {
            int op = switch (r.nextInt(3)) { case 0 -> Opcodes.LSHL; case 1 -> Opcodes.LSHR; default -> Opcodes.LUSHR; };
            insn(op); pop(); pop(); push('J');
            return true;
        }
        return false;
    }

    void unary() {
        if (!has(1)) { pushAny(); }
        char t = peek(0);
        if (t == 'I') {
            if (r.nextBoolean()) insn(Opcodes.INEG); else { insn(Opcodes.I2L); pop(); push('J'); }
        } else {
            if (r.nextBoolean()) insn(Opcodes.LNEG); else { insn(Opcodes.L2I); pop(); push('I'); }
        }
    }

    void stackOp() {
        if (!has(1)) { pushAny(); return; }
        char v1 = peek(0);
        List<Runnable> ops = new ArrayList<>();
        if (v1 == 'I') {
            ops.add(() -> { insn(Opcodes.DUP); push('I'); });
            ops.add(() -> { insn(Opcodes.POP); pop(); });
            if (has(2)) {
                char v2 = peek(1);
                if (v2 == 'I') {
                    ops.add(() -> { insn(Opcodes.SWAP); });
                    ops.add(() -> { insn(Opcodes.DUP_X1); stack.add(stack.size() - 2, 'I'); });
                    ops.add(() -> { insn(Opcodes.DUP2); push('I'); push('I'); });
                    ops.add(() -> { insn(Opcodes.POP2); pop(); pop(); });
                    if (has(3)) {
                        char v3 = peek(2);
                        if (v3 == 'I') {
                            ops.add(() -> { insn(Opcodes.DUP_X2); stack.add(stack.size() - 3, 'I'); });
                            ops.add(() -> { insn(Opcodes.DUP2_X1); stack.add(stack.size() - 3, 'I'); stack.add(stack.size() - 3, 'I'); });
                            if (has(4) && peek(3) == 'I') ops.add(() -> { insn(Opcodes.DUP2_X2); stack.add(stack.size() - 4, 'I'); stack.add(stack.size() - 4, 'I'); });
                            if (has(4) && peek(3) == 'J') { /* form 3 of dup2_x2 needs v3 cat2: not this shape */ }
                        } else {
                            ops.add(() -> { insn(Opcodes.DUP2_X2); stack.add(stack.size() - 3, 'I'); stack.add(stack.size() - 3, 'I'); });  // form 3: v1 v2 cat1 over v3 cat2
                        }
                    }
                } else {
                    ops.add(() -> { insn(Opcodes.DUP_X2); stack.add(stack.size() - 2, 'I'); });   // form 2: v1 cat1 over v2 cat2
                }
            }
        } else {
            ops.add(() -> { insn(Opcodes.DUP2); push('J'); });
            ops.add(() -> { insn(Opcodes.POP2); pop(); });
            if (has(2)) {
                char v2 = peek(1);
                if (v2 == 'I') {
                    ops.add(() -> { insn(Opcodes.DUP2_X1); stack.add(stack.size() - 2, 'J'); });   // form 2
                    if (has(3) && peek(2) == 'I') ops.add(() -> { insn(Opcodes.DUP2_X2); stack.add(stack.size() - 3, 'J'); });  // form 2
                } else {
                    ops.add(() -> { insn(Opcodes.DUP2_X2); stack.add(stack.size() - 2, 'J'); });   // form 4
                }
            }
        }
        ops.get(r.nextInt(ops.size())).run();
    }

    // ---- control flow

    int cond() {
        if (r.nextBoolean()) {
            if (!(has(1) && peek(0) == 'I')) { if (!(r.nextBoolean() && load('I'))) pushI(); }
            if (!(has(2) && peek(1) == 'I')) { if (!(r.nextBoolean() && load('I'))) pushI(); }
            // the top two are ints now
            pop(); pop();
            return Opcodes.IF_ICMPEQ + r.nextInt(6);
        }
        ensureInt();
        pop();
        return Opcodes.IFEQ + r.nextInt(6);
    }

    void ifBranch(int depth) {
        int op = cond();
        Label taken = new Label(), join = new Label();
        mv.visitJumpInsn(op, taken);
        instructions++;
        blocks += 2;
        List<Character> s0 = new ArrayList<>(stack);
        // the fall arm
        seq(depth + 1);
        boolean fallReturns = r.nextInt(6) == 0;
        List<Character> target;
        if (fallReturns) { ret(); target = null; }
        else { target = new ArrayList<>(stack); mv.visitJumpInsn(Opcodes.GOTO, join); instructions++; }
        // the taken arm
        stack = new ArrayList<>(s0);
        mv.visitLabel(taken);
        seq(depth + 1);
        if (target == null) {
            // the fall arm returned: whatever this arm leaves is the stack after the join
            target = new ArrayList<>(stack);
        } else {
            if (!fallReturns && r.nextInt(6) == 0) { ret(); stack = new ArrayList<>(target); mv.visitLabel(join); return; }
            coerce(target);
        }
        mv.visitLabel(join);
        stack = new ArrayList<>(target);
    }

    /** A do-while or a while shape, the stack at the header as it stands now (possibly non-empty), one exit, and sometimes a break. */
    void loop(int depth) {
        List<Character> s = new ArrayList<>(stack);
        Label head = new Label(), test = new Label(), exit = new Label();
        boolean whileShape = r.nextBoolean();
        if (whileShape) { mv.visitJumpInsn(Opcodes.GOTO, test); instructions++; }
        mv.visitLabel(head);
        blocks += 2;
        seq(depth + 1);
        boolean withBreak = r.nextInt(3) == 0;
        if (withBreak) {
            // a break: coerce to s, test a fresh int, jump to exit (the stack there is s)
            coerce(s);
            if (!load('I')) pushI();
            pop();
            int op = Opcodes.IFEQ + r.nextInt(6);
            mv.visitJumpInsn(op, exit);
            instructions++;
            seq(depth + 1);
        }
        coerce(s);
        mv.visitLabel(test);
        mv.visitIincInsn(counter, -1);
        mv.visitVarInsn(Opcodes.ILOAD, counter);
        mv.visitJumpInsn(Opcodes.IFGT, head);
        instructions += 3;
        mv.visitLabel(exit);
        stack = new ArrayList<>(s);
    }

    void switch_(int depth) {
        ensureInt();
        pop();
        List<Character> s0 = new ArrayList<>(stack);
        int nArms = 1 + r.nextInt(4);
        Label[] arms = new Label[nArms];
        for (int i = 0; i < nArms; i++) arms[i] = new Label();
        Label dflt = new Label(), end = new Label();
        // keys: dense (tableswitch) or sparse (lookupswitch), some to a shared arm, some to the default
        boolean dense = r.nextBoolean();
        int nKeys = 1 + r.nextInt(5);
        int[] keys = new int[nKeys];
        Label[] targets = new Label[nKeys];
        if (dense) {
            int low = switch (r.nextInt(5)) { case 0 -> Integer.MIN_VALUE; case 1 -> Integer.MAX_VALUE - nKeys + 1; case 2 -> -2; default -> r.nextInt(7) - 3; };
            for (int i = 0; i < nKeys; i++) keys[i] = low + i;
        } else {
            java.util.TreeSet<Integer> set = new java.util.TreeSet<>();
            while (set.size() < nKeys) set.add(switch (r.nextInt(6)) { case 0 -> Integer.MIN_VALUE; case 1 -> Integer.MAX_VALUE; case 2 -> r.nextInt(); default -> r.nextInt(21) - 10; });
            int i = 0;
            for (int k : set) keys[i++] = k;
        }
        for (int i = 0; i < nKeys; i++) targets[i] = r.nextInt(5) == 0 ? dflt : arms[r.nextInt(nArms)];
        if (dense) { mv.visitTableSwitchInsn(keys[0], keys[nKeys - 1], dflt, targets); }
        else mv.visitLookupSwitchInsn(dflt, keys, targets);
        instructions++;
        // the arms in a random order, the default among them; an arm with no key is still emitted (reached by fall-through only, or dead: so give it a key)
        List<Label> order = new ArrayList<>();
        for (Label a : arms) { boolean used = false; for (Label t : targets) if (t == a) used = true; if (used) order.add(a); }
        order.add(r.nextInt(order.size() + 1), dflt);
        blocks += order.size() + 1;
        List<Character> target = null;
        for (int i = 0; i < order.size(); i++) {
            mv.visitLabel(order.get(i));
            stack = new ArrayList<>(s0);
            seq(depth + 1);
            boolean last = i == order.size() - 1;
            int what = r.nextInt(5);
            if (!last && what == 0) { ret(); continue; }                       // the arm returns
            if (!last && what == 1) { coerce(s0); continue; }                  // falls through into the next arm
            if (target == null) target = new ArrayList<>(stack);
            coerce(target);
            if (!last) { mv.visitJumpInsn(Opcodes.GOTO, end); instructions++; }
        }
        mv.visitLabel(end);
        stack = new ArrayList<>(target);
    }

    /** A goto to a goto: trivial blocks for the structurer's threading, no statement between. */
    void gotoChain() {
        Label a = new Label(), b = new Label();
        mv.visitJumpInsn(Opcodes.GOTO, a);
        mv.visitLabel(a);
        mv.visitJumpInsn(Opcodes.GOTO, b);
        mv.visitLabel(b);
        instructions += 2;
        blocks += 2;
    }

    /** Returns from here: the top becomes a value of the return type. */
    void ret() {
        if (retType == 'J') {
            if (!has(1) || peek(0) != 'J') { if (has(1) && peek(0) == 'I' && r.nextBoolean()) { insn(Opcodes.I2L); pop(); push('J'); } else pushJ(); }
            insn(Opcodes.LRETURN);
        } else {
            if (!has(1) || peek(0) != 'I') { if (has(1) && peek(0) == 'J' && r.nextBoolean()) { insn(Opcodes.L2I); pop(); push('I'); } else pushI(); }
            insn(Opcodes.IRETURN);
        }
        pop();
    }

    void finish() {
        // a last expression over what is there, then the return
        if (has(2)) binop();
        ret();
    }
}
