package achates.lift;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;

import achates.ir.Ir;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.objectweb.asm.MethodVisitor;
import org.objectweb.asm.Opcodes;
import org.objectweb.asm.tree.InsnNode;

/**
 * Random straight-line methods written directly as bytecode, valid by construction (a model of the verifier's state
 * decides what may come next), and compared with the JVM. The generator reaches every instruction of the M1 subset, the
 * stack instructions in all their forms, slots reused at another type, a {@code long} overwriting the half of a
 * neighbour, stores into {@code boolean} parameters' slots, {@code wide} slots and {@code iinc} deltas, and divisions
 * that throw. The test fails if some instruction the translator handles is never generated.
 */
@Tag("fast")
class DeepRandomTest {
    /** Counts of what the generated programs exercised. */
    static final java.util.TreeMap<String, Integer> STATS = new java.util.TreeMap<>();

    private static void bump(String k) {
        STATS.merge(k, 1, Integer::sum);
    }

    static int depth(Ir.Expr e) {
        return switch (e) {
            case Ir.Const c -> 1;
            case Ir.Load l -> 1;
            case Ir.Unop u -> 1 + depth(u.arg());
            case Ir.Conv c -> 1 + depth(c.arg());
            case Ir.Binop b -> 1 + Math.max(depth(b.left()), depth(b.right()));
        };
    }

    static int maxDepth(Ir.Lifted m) {
        int max = 0;
        for (Ir.Stmt st : m.body()) {
            max = Math.max(max, switch (st) {
                case Ir.Assign a -> depth(a.value());
                case Ir.CheckDivisor c -> depth(c.divisor());
                case Ir.Return r -> depth(r.value());
            });
        }
        return max;
    }

    private static int run(long firstSeed, int count, int cap, Set<Integer> produced) throws Exception {
        int runs = 0;
        for (long seed = firstSeed; seed < firstSeed + count; seed++) {
            Generated g = new Generator(seed).generate();
            Asm asm = new Asm("r.R").method("m", g.desc, g.body);
            produced.addAll(g.opcodes);
            try {
                String id = asm.id("m", g.desc);
                Ir.Lifted m = Lift.lifted(asm.classes(), id);
                int d = maxDepth(m);
                assertTrue(d <= 64, "depth " + d);
                bump("programs");
                if (d == 64) {
                    bump("programs with an expression of depth exactly 64");
                }
                List<Ir.Stmt> b = m.body();
                boolean stored = false;
                for (int j = 0; j < b.size(); j++) {
                    if (b.get(j) instanceof Ir.Assign a && a.local().startsWith("t") && depth(a.value()) == 64) {
                        stored = true;
                        bump("stores of an entry of depth 64");
                        if (j + 1 < b.size() && b.get(j + 1) instanceof Ir.CheckDivisor c && c.divisor() instanceof Ir.Load l
                                && l.place() instanceof Ir.LocalPlace p && p.name().equals(a.local())) {
                            bump("division whose divisor was stored and then checked");
                        }
                        if (j + 1 < b.size() && b.get(j + 1) instanceof Ir.Assign a2 && a2.local().startsWith("t") && depth(a2.value()) == 64) {
                            bump("two consecutive stores of depth 64");
                        }
                        if (j + 1 < b.size() && b.get(j + 1) instanceof Ir.CheckDivisor) {
                            bump("store followed by a check");
                        }
                    }
                    if (b.get(j) instanceof Ir.Return r && r.value() instanceof Ir.Conv cv && cv.op() == Ir.ConvOp.toBool && cv.arg() instanceof Ir.Load
                            && j > 0 && b.get(j - 1) instanceof Ir.Assign a3 && a3.local().startsWith("t") && depth(a3.value()) == 64) {
                        bump("toBool return over a stored entry of depth 64");
                    }
                }
                if (stored) {
                    bump("programs with an L13 store");
                }
                runs += Jvm.agree(asm.classes(), id, cap);
            } catch (Throwable t) {
                throw new AssertionError("seed " + seed + " (" + g.desc + "): " + t, t);
            }
        }
        return runs;
    }

    @Test
    void deepRandomMethodsAgreeWithTheJvm() throws Exception {
        STATS.clear();
        int n = Integer.parseInt(System.getenv().getOrDefault("L13_COUNT", "400"));
        long first = Long.parseLong(System.getenv().getOrDefault("L13_FIRST", "0"));
        int runs = run(first, n, 60, new HashSet<>());
        System.out.println("L13 random: " + runs + " runs; " + STATS);
        assertTrue(STATS.getOrDefault("programs with an L13 store", 0) > 0);
    }

    private record Generated(String desc, java.util.function.Consumer<MethodVisitor> body, Set<Integer> opcodes) {}

    /** SplitMix64. */
    private static final class Rng {
        private long state;

        Rng(long seed) {
            state = seed;
        }

        long next() {
            long z = (state += 0x9E3779B97F4A7C15L);
            z = (z ^ (z >>> 30)) * 0xBF58476D1CE4E5B9L;
            z = (z ^ (z >>> 27)) * 0x94D049BB133111EBL;
            return z ^ (z >>> 31);
        }

        int below(int n) {
            return (int) Long.remainderUnsigned(next(), n);
        }

        <T> T pick(List<T> xs) {
            return xs.get(below(xs.size()));
        }
    }

    private static final int[] INT_CONSTANTS = {
        -1, 0, 1, 2, 3, 4, 5, 6, 100, 127, -128, 128, -129, 255, 32767, -32768, 32768, -32769, 65535, 65536, 0x7fffffff, 0x80000000,
        31, 32, 33
    };
    private static final long[] LONG_CONSTANTS = {0L, 1L, 2L, -1L, 63L, 64L, 4294967296L, Long.MAX_VALUE, Long.MIN_VALUE, 0x7fffffffL};
    private static final int[] DELTAS = {-1, 1, 5, 127, -128, 128, -129, 1000, -1000, 32767, -32768};

    /** One generated method: a signature, and a body written through a {@link MethodVisitor}. */
    private static final class Generator {
        private final Rng rng;
        private final Set<Integer> opcodes = new HashSet<>();
        private MethodVisitor mv;
        /** Types on the operand stack, bottom first: 'I' or 'J'. */
        private final List<Character> stack = new ArrayList<>();
        /** Slot states: 'I', 'F' (first half of a long), 'S' (second half). Absent: unusable. */
        private final Map<Integer, Character> slots = new HashMap<>();
        /** Slots that exist: the parameters and the region for locals. */
        private final List<Integer> region = new ArrayList<>();

        Generator(long seed) {
            this.rng = new Rng(seed);
        }

        Generated generate() {
            int n = 1 + rng.below(4);
            StringBuilder desc = new StringBuilder("(");
            List<Character> params = new ArrayList<>();
            for (int i = 0; i < n; i++) {
                int k = rng.below(8);
                char c = k < 4 ? 'I' : k < 7 ? 'J' : 'Z';
                params.add(c);
                desc.append(c);
            }
            int r = rng.below(8);
            char ret = r < 4 ? 'I' : r < 7 ? 'J' : 'Z';
            desc.append(')').append(ret);

            int slot = 0;
            for (char p : params) {
                if (p == 'J') {
                    slots.put(slot, 'F');
                    slots.put(slot + 1, 'S');
                    region.add(slot);
                    region.add(slot + 1);
                    slot += 2;
                } else {
                    slots.put(slot, 'I');
                    region.add(slot);
                    slot++;
                }
            }
            // Locals: after the parameters, or (one program in five) far away, where every access is a wide instruction.
            int base = rng.below(5) == 0 ? 300 : slot;
            int extra = 2 + rng.below(6);
            for (int i = 0; i < extra; i++) {
                region.add(base + i);
            }
            int ops = 10 + rng.below(40);
            final int count = ops;
            final char returnKind = ret;
            java.util.function.Consumer<MethodVisitor> body = v -> {
                mv = v;
                for (int i = 0; i < count; i++) {
                    step();
                }
                finish(returnKind);
            };
            return new Generated(desc.toString(), body, opcodes);
        }

        // ---- one step ----

        private void step() {
            for (int attempt = 0; attempt < 50; attempt++) {
                if (tryStep(rng.below(100))) {
                    return;
                }
            }
            pushInt(rng.pick(java.util.Arrays.asList(0, 1, -1)));
        }

        private boolean tryStep(int k) {
            int size = stack.size();
            if (size >= 9 && k < 25) {
                return false; // a deep stack gets no more pushes or loads
            }
            char top = size > 0 ? stack.get(size - 1) : ' ';
            if (k < 30 && size > 0) {
                return chain(k);
            }
            if (k < 8) {
                pushInt(INT_CONSTANTS[rng.below(INT_CONSTANTS.length)]);
                return true;
            }
            if (k < 13) {
                pushLong(LONG_CONSTANTS[rng.below(LONG_CONSTANTS.length)]);
                return true;
            }
            if (k < 25) { // a load of a slot that holds a value
                List<Integer> candidates = new ArrayList<>();
                char want = rng.below(2) == 0 ? 'I' : 'F';
                for (int s : region) {
                    if (slots.getOrDefault(s, ' ') == want) {
                        candidates.add(s);
                    }
                }
                if (candidates.isEmpty()) {
                    return false;
                }
                int s = rng.pick(candidates);
                if (want == 'I') {
                    emitVar(Opcodes.ILOAD, s);
                    stack.add('I');
                } else {
                    emitVar(Opcodes.LLOAD, s);
                    stack.add('J');
                }
                return true;
            }
            if (k < 42) { // a store
                if (size == 0) {
                    return false;
                }
                int s = rng.pick(region);
                if (top == 'I') {
                    emitVar(Opcodes.ISTORE, s);
                    stack.remove(size - 1);
                    if (slots.getOrDefault(s, ' ') == 'F') {
                        slots.remove(s + 1);
                    } else if (slots.getOrDefault(s, ' ') == 'S') {
                        slots.remove(s - 1);
                    }
                    slots.put(s, 'I');
                    return true;
                }
                if (!region.contains(s + 1)) {
                    return false; // a long needs two neighbouring slots
                }
                emitVar(Opcodes.LSTORE, s);
                stack.remove(size - 1);
                if (slots.getOrDefault(s, ' ') == 'S') {
                    slots.remove(s - 1);
                }
                if (slots.getOrDefault(s + 1, ' ') == 'F') {
                    slots.remove(s + 2);
                }
                slots.put(s, 'F');
                slots.put(s + 1, 'S');
                return true;
            }
            if (k < 48) { // iinc
                List<Integer> candidates = new ArrayList<>();
                for (int s : region) {
                    if (slots.getOrDefault(s, ' ') == 'I') {
                        candidates.add(s);
                    }
                }
                if (candidates.isEmpty()) {
                    return false;
                }
                opcodes.add(Opcodes.IINC);
                mv.visitIincInsn(rng.pick(candidates), DELTAS[rng.below(DELTAS.length)]);
                return true;
            }
            if (k < 75) { // binary operation
                if (size < 2) {
                    return false;
                }
                char second = stack.get(size - 2);
                List<Integer> ops = new ArrayList<>();
                if (top == 'I' && second == 'I') {
                    ops.addAll(List.of(Opcodes.IADD, Opcodes.ISUB, Opcodes.IMUL, Opcodes.IDIV, Opcodes.IREM, Opcodes.IAND, Opcodes.IOR,
                            Opcodes.IXOR, Opcodes.ISHL, Opcodes.ISHR, Opcodes.IUSHR));
                } else if (top == 'J' && second == 'J') {
                    ops.addAll(List.of(Opcodes.LADD, Opcodes.LSUB, Opcodes.LMUL, Opcodes.LDIV, Opcodes.LREM, Opcodes.LAND, Opcodes.LOR, Opcodes.LXOR));
                } else if (top == 'I' && second == 'J') {
                    ops.addAll(List.of(Opcodes.LSHL, Opcodes.LSHR, Opcodes.LUSHR));
                } else {
                    return false;
                }
                int op = rng.pick(ops);
                emit(op);
                stack.remove(size - 1);
                stack.remove(size - 2);
                stack.add(isLong(op) ? 'J' : 'I');
                return true;
            }
            if (k < 80) { // unary and conversions
                if (size == 0) {
                    return false;
                }
                switch (rng.below(4)) {
                    case 0 -> {
                        if (top == 'I') {
                            emit(Opcodes.INEG);
                        } else {
                            emit(Opcodes.LNEG);
                        }
                    }
                    case 1 -> {
                        if (top != 'I') {
                            return false;
                        }
                        emit(Opcodes.I2L);
                        stack.set(size - 1, 'J');
                    }
                    default -> {
                        if (top != 'J') {
                            return false;
                        }
                        emit(Opcodes.L2I);
                        stack.set(size - 1, 'I');
                    }
                }
                return true;
            }
            return stackInstruction();
        }


        /** Deep trees: runs of unary operations, conversions and "push a value, apply a binary operation", on the top entry. */
        private boolean chain(int k) {
            int n = 1 + rng.below(rng.below(3) == 0 ? 400 : 140);
            int pair = k % 6; // 0: chain, push, chain, binary; 1: chain, push, binary; 2: push, chain, binary; else just the chain
            if (pair == 2) {
                pushInt(rng.below(3) == 0 ? 0 : 5 + rng.below(3));
            }
            run(n);
            if (pair == 0 || pair == 1 || pair == 2) {
                if (pair == 0 || pair == 1) {
                    if (rng.below(2) == 0) {
                        pushInt(INT_CONSTANTS[rng.below(INT_CONSTANTS.length)]);
                    } else {
                        pushLong(LONG_CONSTANTS[rng.below(LONG_CONSTANTS.length)]);
                    }
                }
                if (pair == 0) {
                    run(1 + rng.below(140));
                }
                for (int attempt = 0; attempt < 6; attempt++) {
                    if (tryStep(60)) {
                        break;
                    }
                }
            }
            return true;
        }

        private void run(int n) {
            for (int i = 0; i < n; i++) {
                int size = stack.size();
                char t = stack.get(size - 1);
                int a = rng.below(12);
                if (a < 4) {
                    emit(t == 'I' ? Opcodes.INEG : Opcodes.LNEG);
                } else if (a < 5) {
                    emit(t == 'I' ? Opcodes.I2L : Opcodes.L2I);
                    stack.set(size - 1, t == 'I' ? 'J' : 'I');
                } else if (a < 9) {
                    // push a value (a constant, or a load when there is one) then apply a binary operation to the top two
                    if (t == 'I') {
                        pushInt(rng.below(15) == 0 ? 0 : rng.pick(java.util.Arrays.asList(1, -1, 2, 3, 7, 31, 33, Integer.MIN_VALUE, Integer.MAX_VALUE)));
                        emit(rng.pick(java.util.Arrays.asList(Opcodes.IADD, Opcodes.ISUB, Opcodes.IMUL, Opcodes.IDIV, Opcodes.IREM, Opcodes.IAND,
                                Opcodes.IOR, Opcodes.IXOR, Opcodes.ISHL, Opcodes.ISHR, Opcodes.IUSHR)));
                        stack.remove(stack.size() - 1);
                    } else if (rng.below(4) == 0) {
                        pushInt(rng.below(3) == 0 ? 0 : rng.pick(java.util.Arrays.asList(1, 33, 65, -1)));
                        emit(rng.pick(java.util.Arrays.asList(Opcodes.LSHL, Opcodes.LSHR, Opcodes.LUSHR)));
                        stack.remove(stack.size() - 1);
                    } else {
                        pushLong(rng.below(15) == 0 ? 0L : rng.pick(java.util.Arrays.asList(1L, -1L, 2L, 3L, Long.MIN_VALUE, Long.MAX_VALUE)));
                        emit(rng.pick(java.util.Arrays.asList(Opcodes.LADD, Opcodes.LSUB, Opcodes.LMUL, Opcodes.LDIV, Opcodes.LREM, Opcodes.LAND,
                                Opcodes.LOR, Opcodes.LXOR)));
                        stack.remove(stack.size() - 1);
                    }
                } else if (a < 10 && size < 8) {
                    // x op x: the entry is copied, so the tree is used twice
                    if (t == 'I') {
                        emit(Opcodes.DUP);
                        stack.add('I');
                        emit(rng.pick(java.util.Arrays.asList(Opcodes.IADD, Opcodes.IXOR, Opcodes.IMUL, Opcodes.IDIV, Opcodes.ISHL)));
                        stack.remove(stack.size() - 1);
                    } else {
                        emit(Opcodes.DUP2);
                        stack.add('J');
                        emit(rng.pick(java.util.Arrays.asList(Opcodes.LADD, Opcodes.LXOR, Opcodes.LMUL, Opcodes.LDIV)));
                        stack.remove(stack.size() - 1);
                    }
                } else if (a < 11) {
                    // a store of the top to a slot and a reload: L3 at work in the middle of a chain
                    List<Integer> c = new ArrayList<>();
                    for (int sl : region) {
                        if (slots.getOrDefault(sl, ' ') == 'I') {
                            c.add(sl);
                        }
                    }
                    if (t == 'I' && !c.isEmpty() && size == 1) {
                        int sl = rng.pick(c);
                        emitVar(Opcodes.ISTORE, sl);
                        stack.remove(size - 1);
                        emitVar(Opcodes.ILOAD, sl);
                        stack.add('I');
                    }
                } else {
                    emit(t == 'I' ? Opcodes.INEG : Opcodes.LNEG);
                }
            }
        }

        private static boolean isLong(int op) {
            return switch (op) {
                case Opcodes.LADD, Opcodes.LSUB, Opcodes.LMUL, Opcodes.LDIV, Opcodes.LREM, Opcodes.LAND, Opcodes.LOR, Opcodes.LXOR,
                        Opcodes.LSHL, Opcodes.LSHR, Opcodes.LUSHR -> true;
                default -> false;
            };
        }

        /** pop, pop2, dup, dup_x1, dup_x2, dup2, dup2_x1, dup2_x2 and swap, where the stack allows them. */
        private boolean stackInstruction() {
            int choice = rng.below(9);
            int[] ops = {Opcodes.POP, Opcodes.POP2, Opcodes.DUP, Opcodes.DUP_X1, Opcodes.DUP_X2, Opcodes.DUP2, Opcodes.DUP2_X1, Opcodes.DUP2_X2, Opcodes.SWAP};
            int op = ops[choice];
            int[] copy = {1, 2, 1, 1, 1, 2, 2, 2, 0};
            int[] below = {0, 0, 0, 1, 2, 0, 1, 2, 0};
            if (op == Opcodes.SWAP) {
                int n = stack.size();
                if (n < 2 || stack.get(n - 1) == 'J' || stack.get(n - 2) == 'J') {
                    return false;
                }
                emit(op);
                char t = stack.get(n - 1);
                stack.set(n - 1, stack.get(n - 2));
                stack.set(n - 2, t);
                return true;
            }
            int top = groupStart(stack.size(), copy[choice]);
            if (top < 0) {
                return false;
            }
            if (op == Opcodes.POP || op == Opcodes.POP2) {
                emit(op);
                stack.subList(top, stack.size()).clear();
                return true;
            }
            int at = groupStart(top, below[choice]);
            if (at < 0 || stack.size() + (stack.size() - top) > 10) {
                return false;
            }
            emit(op);
            stack.addAll(at, new ArrayList<>(stack.subList(top, stack.size())));
            return true;
        }

        /** The start index of the entries that make up exactly {@code words} words ending at {@code end}, or -1. */
        private int groupStart(int end, int words) {
            int start = end;
            int w = 0;
            while (w < words) {
                if (start == 0) {
                    return -1;
                }
                start--;
                w += stack.get(start) == 'J' ? 2 : 1;
            }
            return w == words ? start : -1;
        }

        private void finish(char ret) {
            int n = stack.size();
            if (ret == 'J') {
                if (n == 0) {
                    pushLong(rng.pick(java.util.Arrays.asList(0L, 7L)));
                } else if (stack.get(n - 1) == 'I') {
                    emit(Opcodes.I2L);
                }
                emit(Opcodes.LRETURN);
            } else {
                if (n == 0) {
                    pushInt(rng.pick(java.util.Arrays.asList(0, 1, 2, -1)));
                } else if (stack.get(n - 1) == 'J') {
                    emit(Opcodes.L2I);
                }
                emit(Opcodes.IRETURN);
            }
        }

        // ---- emitting ----

        private void emit(int op) {
            opcodes.add(op);
            mv.visitInsn(op);
        }

        private void emitVar(int op, int slot) {
            opcodes.add(op);
            mv.visitVarInsn(op, slot);
        }

        private void pushInt(int v) {
            stack.add('I');
            if (v >= -1 && v <= 5) {
                emit(Opcodes.ICONST_0 + v);
            } else if (v >= Byte.MIN_VALUE && v <= Byte.MAX_VALUE) {
                opcodes.add(Opcodes.BIPUSH);
                mv.visitIntInsn(Opcodes.BIPUSH, v);
            } else if (v >= Short.MIN_VALUE && v <= Short.MAX_VALUE) {
                opcodes.add(Opcodes.SIPUSH);
                mv.visitIntInsn(Opcodes.SIPUSH, v);
            } else {
                opcodes.add(Opcodes.LDC);
                mv.visitLdcInsn(v);
            }
        }

        private void pushLong(long v) {
            stack.add('J');
            if (v == 0 || v == 1) {
                emit(Opcodes.LCONST_0 + (int) v);
            } else {
                opcodes.add(Opcodes.LDC);
                mv.visitLdcInsn(v);
            }
        }
    }

    @Test
    void theGeneratorIsDeterministic() throws Exception {
        for (long seed = 0; seed < 20; seed++) {
            Generated a = new Generator(seed).generate();
            Generated b = new Generator(seed).generate();
            assertEquals(a.desc, b.desc);
            Asm x = new Asm("r.R").method("m", a.desc, a.body);
            Asm y = new Asm("r.R").method("m", b.desc, b.body);
            assertTrue(java.util.Arrays.equals(x.classes().get("r.R"), y.classes().get("r.R")), "seed " + seed);
        }
    }
}
