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
 *
 * <p>Every document is checked by {@link Jvm#agree}: valid, no statement deeper than 64 (3.4, L13), and equal to the JVM.
 * The plain generator writes short methods whose trees stay shallow, so a second mode ({@code deep}) writes long methods
 * that mostly grow the entry on top of the stack, with stores, {@code iinc}, stack instructions and divisions among the
 * steps; its trees pass the bound over and over, and the test fails if too few of its documents reach a statement of
 * depth exactly 64.
 */
@Tag("fast")
class RandomProgramTest {
    @Test
    void randomMethodsAgreeWithTheJvm() throws Exception {
        Set<Integer> produced = new HashSet<>();
        int runs = run(0, 600, 200, produced, false, null);
        assertTrue(runs > 20_000, "runs: " + runs);
        // The generator and the translator agree on the subset: every instruction the translator handles was produced.
        for (int op = 0; op < 200; op++) {
            boolean handled = op == Opcodes.LDC ? true : Refusal.translatable(new InsnNode(op));
            if (handled) {
                assertTrue(produced.contains(op), "the generator never produced " + Refusal.mnemonic(op));
            }
        }
        assertTrue(produced.contains(Opcodes.LDC));
    }

    @Test
    @Tag("deep")
    void manyMoreRandomMethodsAgreeWithTheJvm() throws Exception {
        run(1_000_000, 30_000, 400, new HashSet<>(), false, null);
    }

    /** Long methods that grow trees past the bound: L13's stores, mixed with L3's, agree with the JVM and stay at most 64 deep. */
    @Test
    void randomDeepMethodsAreBoundedAndAgreeWithTheJvm() throws Exception {
        int[] reached = new int[2]; // methods with a statement of depth exactly 64, methods in all
        int runs = run(5_000, 150, 60, new HashSet<>(), true, reached);
        assertTrue(runs > 3_000, "runs: " + runs);
        assertTrue(reached[0] >= 100, "only " + reached[0] + " of " + reached[1] + " deep methods reached depth 64: the generator does not grow trees enough");
    }

    @Test
    @Tag("deep")
    void manyMoreRandomDeepMethodsAgreeWithTheJvm() throws Exception {
        run(2_000_000, 5_000, 100, new HashSet<>(), true, new int[2]);
    }

    /** {@code reached[0]} counts the documents whose deepest statement is exactly 64 deep, {@code reached[1]} all of them. */
    private static int run(long firstSeed, int count, int cap, Set<Integer> produced, boolean deep, int[] reached) throws Exception {
        int runs = 0;
        for (long seed = firstSeed; seed < firstSeed + count; seed++) {
            Generated g = new Generator(seed, deep).generate();
            Asm asm = new Asm("r.R").method("m", g.desc, g.body); // writing the body is what fills g.opcodes
            produced.addAll(g.opcodes);
            try {
                runs += Jvm.agree(asm.classes(), asm.id("m", g.desc), cap);
                if (reached != null) {
                    reached[1]++;
                    if (Depth.max(Lift.method(asm.classes(), asm.id("m", g.desc))) == Ir.MAX_EXPR_DEPTH) {
                        reached[0]++;
                    }
                }
            } catch (Throwable t) {
                throw new AssertionError("seed " + seed + " (" + g.desc + (deep ? ", deep" : "") + "): " + t, t);
            }
        }
        return runs;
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

        private final boolean deep;

        Generator(long seed, boolean deep) {
            this.rng = new Rng(seed);
            this.deep = deep;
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
            int ops = 6 + rng.below(40);
            final int count = ops;
            final char returnKind = ret;
            java.util.function.Consumer<MethodVisitor> body = v -> {
                mv = v;
                if (deep) {
                    deepBody();
                } else {
                    for (int i = 0; i < count; i++) {
                        step();
                    }
                }
                finish(returnKind);
            };
            return new Generated(desc.toString(), body, opcodes);
        }

        /**
         * The deep mode: rounds of a long burst that grows the entry on top (it passes depth 64 once or twice or more) and a few
         * ordinary steps (stores, {@code iinc}, stack instructions, pushes, divisions) that act on the stack the burst left.
         */
        private void deepBody() {
            int rounds = 2 + rng.below(5);
            for (int round = 0; round < rounds; round++) {
                int burst = 20 + rng.below(150);
                for (int i = 0; i < burst; i++) {
                    if (!grow()) { // the stack is empty
                        pushLeaf(rng.below(2) == 0 ? 'I' : 'J');
                    }
                }
                int plain = 1 + rng.below(10);
                for (int i = 0; i < plain; i++) {
                    step();
                }
            }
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

        /**
         * The deep mode's step: make the entry on top of the stack one level deeper, or a few more (a unary node, or a leaf and
         * a binary node whose left operand is the top; or, with the leaf first, a swap that makes the top the right operand, so
         * a divisor can be deep; or a copy of the top and a binary node over both). Returns false when the stack does not allow it.
         */
        private boolean grow() {
            int size = stack.size();
            if (size == 0) {
                return false;
            }
            char top = stack.get(size - 1);
            int k = stack.size() >= 9 ? 0 : rng.below(100); // a full stack only grows the top
            if (k < 60) { // a unary node on the top (a conversion now and then)
                switch (rng.below(5)) {
                    case 0 -> {
                        if (top == 'I') {
                            emit(Opcodes.I2L);
                            stack.set(size - 1, 'J');
                        } else {
                            emit(Opcodes.L2I);
                            stack.set(size - 1, 'I');
                        }
                    }
                    default -> emit(top == 'I' ? Opcodes.INEG : Opcodes.LNEG);
                }
                return true;
            }
            if (k < 96) { // a leaf of the top's type and a binary node over the two, the deep entry on the left or (swapped) the right
                boolean swapped = top == 'I' && rng.below(3) == 0;
                if (top == 'I') {
                    pushLeaf('I');
                    if (swapped) {
                        emit(Opcodes.SWAP);
                    }
                    emit(rng.pick(List.of(Opcodes.IADD, Opcodes.ISUB, Opcodes.IMUL, Opcodes.IDIV, Opcodes.IREM, Opcodes.IAND, Opcodes.IOR,
                            Opcodes.IXOR, Opcodes.ISHL, Opcodes.ISHR, Opcodes.IUSHR)));
                } else {
                    pushLeaf('J');
                    emit(rng.pick(List.of(Opcodes.LADD, Opcodes.LSUB, Opcodes.LMUL, Opcodes.LDIV, Opcodes.LREM, Opcodes.LAND, Opcodes.LOR, Opcodes.LXOR)));
                }
                stack.remove(stack.size() - 1);
                return true;
            }
            // dup and a binary node over the two copies: both operands as deep as the top (rare: it doubles the tree, and
            // the bound on copies of L3 stores a tree of more than 256 nodes, which ends the chain of levels)
            if (top == 'I') {
                emit(Opcodes.DUP);
                emit(rng.pick(List.of(Opcodes.IADD, Opcodes.ISUB, Opcodes.IMUL, Opcodes.IDIV, Opcodes.IREM, Opcodes.IAND, Opcodes.IXOR)));
            } else {
                emit(Opcodes.DUP2);
                emit(rng.pick(List.of(Opcodes.LADD, Opcodes.LSUB, Opcodes.LMUL, Opcodes.LDIV, Opcodes.LREM, Opcodes.LAND, Opcodes.LXOR)));
            }
            return true;
        }

        /** Pushes a load of a slot that holds a value of the kind, or a constant when none does; the model's stack grows by one. */
        private void pushLeaf(char kind) {
            List<Integer> candidates = new ArrayList<>();
            for (int s : region) {
                if (slots.getOrDefault(s, ' ') == (kind == 'I' ? 'I' : 'F')) {
                    candidates.add(s);
                }
            }
            if (!candidates.isEmpty() && rng.below(3) != 0) {
                emitVar(kind == 'I' ? Opcodes.ILOAD : Opcodes.LLOAD, rng.pick(candidates));
                stack.add(kind);
            } else if (kind == 'I') {
                pushInt(INT_CONSTANTS[rng.below(INT_CONSTANTS.length)]);
            } else {
                pushLong(LONG_CONSTANTS[rng.below(LONG_CONSTANTS.length)]);
            }
        }

        private boolean tryStep(int k) {
            int size = stack.size();
            if (size >= 9 && k < 25) {
                return false; // a deep stack gets no more pushes or loads
            }
            char top = size > 0 ? stack.get(size - 1) : ' ';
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

    /** A sanity check of the generator itself: the same seed gives the same method. */
    @Test
    void theGeneratorIsDeterministic() throws Exception {
        for (long seed = 0; seed < 20; seed++) {
            Generated a = new Generator(seed, false).generate();
            Generated b = new Generator(seed, false).generate();
            assertEquals(a.desc, b.desc);
            Asm x = new Asm("r.R").method("m", a.desc, a.body);
            Asm y = new Asm("r.R").method("m", b.desc, b.body);
            assertTrue(java.util.Arrays.equals(x.classes().get("r.R"), y.classes().get("r.R")), "seed " + seed);
        }
    }
}
