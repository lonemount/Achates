package achates.lift;

import static org.junit.jupiter.api.Assertions.assertTrue;

import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.Deque;
import java.util.HashSet;
import java.util.List;
import java.util.Set;
import java.util.function.Consumer;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.objectweb.asm.Label;
import org.objectweb.asm.MethodVisitor;
import org.objectweb.asm.Opcodes;

/**
 * Random methods with control flow, written as bytecode that is valid by construction, lifted into the block form and run in
 * {@link BlockInterp} against the JVM ({@link BlockLift#agree}: sound by {@link BlockCheck}, and the same outcome on edge
 * values). The question the reviewer of M2-T1d asks is which operand values or stack shapes at a join make the blocks compute
 * something other than the bytecode, so the generator goes for them:
 * <ul>
 *   <li>values held on the stack across a join, a loop header and a switch: an expression whose left operand is pending while its
 *       right operand is a ternary, a short circuit, a switch expression, an assignment, or a statement with a loop in it;
 *   <li>the local that a pending entry reads assigned in an arm, before the join, in a loop body or in a switch arm (L3 with L15);
 *   <li>{@code swap}, {@code dup}, {@code dup_x1}, {@code dup2}, {@code pop} over those entries; {@code long} entries under
 *       {@code int} ones;
 *   <li>conditions with {@code &&}, {@code ||}, {@code !} on {@code if<cond>}, {@code if_icmp<cond>} and {@code lcmp};
 *   <li>{@code tableswitch} and {@code lookupswitch} with shared targets, fall-through, a default anywhere, and keys at the ends of
 *       the {@code int} range;
 *   <li>loops that end by a counter and are left by {@code break} (also out of several), {@code continue} or {@code return}, and
 *       {@code do}/{@code while} loops; {@code return} in a nest, with entries below it;
 *   <li>divisions, which throw, and {@code boolean} parameters and results.
 * </ul>
 * A loop is counted by a local that no other statement writes, so every program ends. The generator's own bookkeeping keeps the
 * code free of unreachable instructions (which ASM would replace by {@code nop}) and the stacks at each label equal.
 */
@Tag("fast")
class RandomBranchTest {
    @Test
    void randomMethodsWithBranchesAgreeWithTheJvm() throws Exception {
        Set<Integer> produced = new HashSet<>();
        int runs = run(0, 150, 40, produced);
        assertTrue(runs > 2_000, "runs: " + runs);
        for (int op : new int[] {Opcodes.IFEQ, Opcodes.IFNE, Opcodes.IFLT, Opcodes.IFGE, Opcodes.IFGT, Opcodes.IFLE, Opcodes.IF_ICMPEQ, Opcodes.IF_ICMPNE,
            Opcodes.IF_ICMPLT, Opcodes.IF_ICMPGE, Opcodes.IF_ICMPGT, Opcodes.IF_ICMPLE, Opcodes.LCMP, Opcodes.GOTO, Opcodes.TABLESWITCH, Opcodes.LOOKUPSWITCH,
            Opcodes.SWAP, Opcodes.DUP, Opcodes.DUP_X1, Opcodes.DUP2, Opcodes.POP, Opcodes.IRETURN, Opcodes.LRETURN, Opcodes.IDIV, Opcodes.LDIV, Opcodes.IINC}) {
            assertTrue(produced.contains(op), "the generator never produced " + Refusal.mnemonic(op));
        }
    }

    @Test
    @Tag("deep")
    void manyMoreRandomMethodsWithBranchesAgreeWithTheJvm() throws Exception {
        run(1_000_000, 20_000, 60, new HashSet<>(), false);
    }

    /**
     * The same programs with calls (M2-T1e): the generator also calls the helper methods of the class ({@link #addHelpers}), as an
     * operand, as an argument of a call, in a condition, as a switch selector, with the result dropped by {@code pop} or {@code pop2},
     * under a {@code pop2} that drops an {@code int} below it, with values held across the call, and with callees that throw or
     * recurse (bounded). The question of the reviewer of M2-T1e: can a call be lifted so that an argument is evaluated, or an
     * exception thrown, in another order than the JVM's.
     */
    @Test
    void randomMethodsWithCallsAgreeWithTheJvm() throws Exception {
        Set<Integer> produced = new HashSet<>();
        int runs = run(5_000, 200, 40, produced, true);
        assertTrue(runs > 3_000, "runs: " + runs);
        assertTrue(produced.contains(Opcodes.INVOKESTATIC) && produced.contains(Opcodes.POP2) && produced.contains(Opcodes.LCMP), "the generator's opcodes: " + produced);
    }

    @Test
    @Tag("deep")
    void manyMoreRandomMethodsWithCallsAgreeWithTheJvm() throws Exception {
        run(2_000_000, 20_000, 60, new HashSet<>(), true);
    }

    private static int run(long firstSeed, int count, int cap, Set<Integer> produced) throws Exception {
        return run(firstSeed, count, cap, produced, false);
    }

    private static int run(long firstSeed, int count, int cap, Set<Integer> produced, boolean calls) throws Exception {
        int runs = 0;
        for (long seed = firstSeed; seed < firstSeed + count; seed++) {
            Program p = new Program(seed, calls);
            Asm asm = new Asm("r.R", true).method("m", p.desc, p.body());
            if (calls) {
                addHelpers(asm);
            }
            produced.addAll(p.opcodes);
            try {
                runs += calls ? BlockLift.agreeWithCalls(asm.classes(), asm.id("m", p.desc), cap) : BlockLift.agree(asm.classes(), asm.id("m", p.desc), cap);
            } catch (Throwable t) {
                throw new AssertionError("seed " + seed + " (" + p.desc + "): " + t, t);
            }
        }
        return runs;
    }

    /** The methods a program calls: ints, longs, a {@code boolean} result, a division, a callee that throws, bounded recursion. */
    private record Helper(String name, String desc) {}

    private static final List<Helper> INT_HELPERS = List.of(new Helper("g", "(I)I"), new Helper("h", "(I)I"), new Helper("two", "(II)I"), new Helper("thr", "(IJI)I"),
            new Helper("lc", "(JJ)I"), new Helper("pos", "(I)Z"), new Helper("dv", "(II)I"), new Helper("thrower", "(I)I"), new Helper("none", "()I"),
            new Helper("rec", "(I)I"), new Helper("ev", "(I)Z"), new Helper("od", "(I)Z"));
    private static final List<Helper> LONG_HELPERS = List.of(new Helper("lg", "(J)J"), new Helper("mix", "(IJ)J"), new Helper("ldv", "(JJ)J"), new Helper("lnone", "()J"));

    private static void addHelpers(Asm asm) {
        asm.method("g", "(I)I", mv -> {
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            mv.visitInsn(Opcodes.ICONST_3);
            mv.visitInsn(Opcodes.IMUL);
            mv.visitInsn(Opcodes.ICONST_1);
            mv.visitInsn(Opcodes.IADD);
            mv.visitInsn(Opcodes.IRETURN);
        }).method("h", "(I)I", mv -> {
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            mv.visitInsn(Opcodes.ICONST_2);
            mv.visitInsn(Opcodes.ISUB);
            mv.visitInsn(Opcodes.IRETURN);
        }).method("two", "(II)I", mv -> {
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            mv.visitVarInsn(Opcodes.ILOAD, 1);
            mv.visitInsn(Opcodes.ISUB);
            mv.visitInsn(Opcodes.IRETURN);
        }).method("thr", "(IJI)I", mv -> {
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            mv.visitVarInsn(Opcodes.LLOAD, 1);
            mv.visitInsn(Opcodes.L2I);
            mv.visitVarInsn(Opcodes.ILOAD, 3);
            mv.visitInsn(Opcodes.IMUL);
            mv.visitInsn(Opcodes.IADD);
            mv.visitInsn(Opcodes.IRETURN);
        }).method("lc", "(JJ)I", mv -> {
            mv.visitVarInsn(Opcodes.LLOAD, 0);
            mv.visitVarInsn(Opcodes.LLOAD, 2);
            mv.visitInsn(Opcodes.LCMP);
            mv.visitInsn(Opcodes.IRETURN);
        }).method("pos", "(I)Z", mv -> {
            Label no = new Label();
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            mv.visitJumpInsn(Opcodes.IFLE, no);
            mv.visitInsn(Opcodes.ICONST_1);
            mv.visitInsn(Opcodes.IRETURN);
            mv.visitLabel(no);
            mv.visitInsn(Opcodes.ICONST_0);
            mv.visitInsn(Opcodes.IRETURN);
        }).method("dv", "(II)I", mv -> {
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            mv.visitVarInsn(Opcodes.ILOAD, 1);
            mv.visitInsn(Opcodes.IDIV);
            mv.visitInsn(Opcodes.IRETURN);
        }).method("thrower", "(I)I", mv -> { // a / (a & 3): throws for a quarter of the arguments
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            mv.visitInsn(Opcodes.ICONST_3);
            mv.visitInsn(Opcodes.IAND);
            mv.visitInsn(Opcodes.IDIV);
            mv.visitInsn(Opcodes.IRETURN);
        }).method("none", "()I", mv -> {
            mv.visitIntInsn(Opcodes.BIPUSH, 7);
            mv.visitInsn(Opcodes.IRETURN);
        }).method("lg", "(J)J", mv -> {
            mv.visitVarInsn(Opcodes.LLOAD, 0);
            mv.visitLdcInsn(5L);
            mv.visitInsn(Opcodes.LMUL);
            mv.visitInsn(Opcodes.LRETURN);
        }).method("mix", "(IJ)J", mv -> {
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            mv.visitInsn(Opcodes.I2L);
            mv.visitVarInsn(Opcodes.LLOAD, 1);
            mv.visitInsn(Opcodes.LADD);
            mv.visitInsn(Opcodes.LRETURN);
        }).method("ldv", "(JJ)J", mv -> {
            mv.visitVarInsn(Opcodes.LLOAD, 0);
            mv.visitVarInsn(Opcodes.LLOAD, 2);
            mv.visitInsn(Opcodes.LDIV);
            mv.visitInsn(Opcodes.LRETURN);
        }).method("lnone", "()J", mv -> {
            mv.visitLdcInsn(1L << 40);
            mv.visitInsn(Opcodes.LRETURN);
        }).method("rec", "(I)I", mv -> { // at most 16 levels, for every argument
            Label more = new Label();
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            mv.visitIntInsn(Opcodes.BIPUSH, 15);
            mv.visitInsn(Opcodes.IAND);
            mv.visitJumpInsn(Opcodes.IFNE, more);
            mv.visitInsn(Opcodes.ICONST_0);
            mv.visitInsn(Opcodes.IRETURN);
            mv.visitLabel(more);
            mv.visitInsn(Opcodes.ICONST_1);
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            mv.visitInsn(Opcodes.ICONST_1);
            mv.visitInsn(Opcodes.ISUB);
            mv.visitMethodInsn(Opcodes.INVOKESTATIC, "r/R", "rec", "(I)I", false);
            mv.visitInsn(Opcodes.IADD);
            mv.visitInsn(Opcodes.IRETURN);
        }).method("ev", "(I)Z", mv -> mutual(mv, 1, "od")).method("od", "(I)Z", mv -> mutual(mv, 0, "ev"));
    }

    /** {@code (n & 15) == 0 ? <base> : other(n - 1)}: mutual recursion of at most 16 levels. */
    private static void mutual(MethodVisitor mv, int base, String other) {
        Label more = new Label();
        mv.visitVarInsn(Opcodes.ILOAD, 0);
        mv.visitIntInsn(Opcodes.BIPUSH, 15);
        mv.visitInsn(Opcodes.IAND);
        mv.visitJumpInsn(Opcodes.IFNE, more);
        mv.visitInsn(Opcodes.ICONST_0 + base);
        mv.visitInsn(Opcodes.IRETURN);
        mv.visitLabel(more);
        mv.visitVarInsn(Opcodes.ILOAD, 0);
        mv.visitInsn(Opcodes.ICONST_1);
        mv.visitInsn(Opcodes.ISUB);
        mv.visitMethodInsn(Opcodes.INVOKESTATIC, "r/R", other, "(I)Z", false);
        mv.visitInsn(Opcodes.IRETURN);
    }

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

        boolean chance(int percent) {
            return below(100) < percent;
        }
    }

    private static final int[] INT_CONSTANTS = {-1, 0, 1, 2, 3, 4, 5, 7, 31, 32, 100, 127, 128, -128, 255, 32767, 65536, Integer.MAX_VALUE, Integer.MIN_VALUE};
    private static final long[] LONG_CONSTANTS = {0L, 1L, 2L, -1L, 63L, 64L, 4294967296L, Long.MAX_VALUE, Long.MIN_VALUE};
    private static final int[] IFS = {Opcodes.IFEQ, Opcodes.IFNE, Opcodes.IFLT, Opcodes.IFGE, Opcodes.IFGT, Opcodes.IFLE};
    private static final int[] IF_ICMPS = {Opcodes.IF_ICMPEQ, Opcodes.IF_ICMPNE, Opcodes.IF_ICMPLT, Opcodes.IF_ICMPGE, Opcodes.IF_ICMPGT, Opcodes.IF_ICMPLE};
    private static final int[] INT_OPS = {Opcodes.IADD, Opcodes.ISUB, Opcodes.IMUL, Opcodes.IAND, Opcodes.IOR, Opcodes.IXOR, Opcodes.ISHL, Opcodes.ISHR, Opcodes.IUSHR,
        Opcodes.IDIV, Opcodes.IREM};
    private static final int[] LONG_OPS = {Opcodes.LADD, Opcodes.LSUB, Opcodes.LMUL, Opcodes.LAND, Opcodes.LOR, Opcodes.LXOR, Opcodes.LDIV, Opcodes.LREM};

    /** A loop being generated: where a {@code break} and a {@code continue} go, and the stack that both must have. */
    private record Loop(Label exit, Label cont, List<Character> held, boolean[] continued) {}

    /** One generated method: a signature and a body. */
    private static final class Program {
        final Rng rng;
        final String desc;
        final Set<Integer> opcodes = new HashSet<>();
        private final char ret;
        private final List<Character> params = new ArrayList<>();

        private MethodVisitor mv;
        private final List<Integer> intVars = new ArrayList<>();
        private final List<Integer> longVars = new ArrayList<>();
        private int nextSlot;
        /** The types of the values pending on the operand stack (bottom first) at the point being generated. */
        private final List<Character> held = new ArrayList<>();
        private final Deque<Loop> loops = new ArrayDeque<>();
        private boolean live = true;
        private int budget = 60;
        private final boolean calls;

        Program(long seed, boolean calls) {
            this.calls = calls;
            rng = new Rng(seed);
            int n = rng.below(4);
            StringBuilder d = new StringBuilder("(");
            for (int i = 0; i < n; i++) {
                char t = "IIJZ".charAt(rng.below(4));
                params.add(t);
                d.append(t);
            }
            ret = "IIJZ".charAt(rng.below(4));
            desc = d + ")" + ret;
        }

        Consumer<MethodVisitor> body() {
            return mv -> {
                this.mv = mv;
                for (char t : params) {
                    if (t == 'J') {
                        longVars.add(nextSlot);
                        nextSlot += 2;
                    } else {
                        intVars.add(nextSlot);
                        nextSlot++;
                    }
                }
                for (int i = 0, n = 1 + rng.below(3); i < n; i++) {
                    int slot = nextSlot++;
                    intVars.add(slot);
                    push(INT_CONSTANTS[rng.below(INT_CONSTANTS.length)]);
                    var(Opcodes.ISTORE, slot);
                }
                for (int i = 0, n = rng.below(3); i < n; i++) {
                    int slot = nextSlot;
                    nextSlot += 2;
                    longVars.add(slot);
                    pushLong(LONG_CONSTANTS[rng.below(LONG_CONSTANTS.length)]);
                    var(Opcodes.LSTORE, slot);
                }
                genBlock(0, true);
                if (live) {
                    genReturn();
                }
            };
        }

        // ---- emission

        private void ins(int op) {
            opcodes.add(op);
            mv.visitInsn(op);
        }

        private void var(int op, int slot) {
            opcodes.add(op);
            mv.visitVarInsn(op, slot);
        }

        private void jump(int op, Label l) {
            opcodes.add(op);
            mv.visitJumpInsn(op, l);
        }

        private void push(int v) {
            if (v >= -1 && v <= 5) {
                ins(Opcodes.ICONST_0 + v);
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
            if (v == 0 || v == 1) {
                ins(Opcodes.LCONST_0 + (int) v);
            } else {
                opcodes.add(Opcodes.LDC);
                mv.visitLdcInsn(v);
            }
        }

        private void label(Label l) {
            mv.visitLabel(l);
        }

        // ---- expressions: each pushes one value and leaves `live` true

        private void genInt(int depth) {
            budget--;
            if (calls && depth < 3 && budget > 0 && rng.chance(18)) {
                genCall('I', depth);
                return;
            }
            int k = depth >= 3 || budget <= 0 ? rng.below(2) : rng.below(15);
            switch (k) {
                case 0 -> push(INT_CONSTANTS[rng.below(INT_CONSTANTS.length)]);
                case 1 -> var(Opcodes.ILOAD, intVars.get(rng.below(intVars.size())));
                case 2, 3 -> binary(depth, 'I');
                case 4 -> {
                    genInt(depth + 1);
                    ins(Opcodes.INEG);
                }
                case 5 -> {
                    genLong(depth + 1);
                    ins(Opcodes.L2I);
                }
                case 6, 7 -> ternary(depth, 'I');
                case 8 -> {
                    genInt(depth + 1);
                    ins(Opcodes.DUP);
                    var(Opcodes.ISTORE, assignable(true));
                }
                case 9 -> booleanValue(depth);
                case 10 -> switchValue(depth, 'I');
                case 11 -> {
                    held.add('J');
                    genLong(depth + 1);
                    genLong(depth + 1);
                    held.remove(held.size() - 1);
                    ins(Opcodes.LCMP);
                }
                case 12 -> stackShuffle(depth);
                case 13 -> {
                    genInt(depth + 1);
                    ins(Opcodes.DUP);
                    ins(INT_OPS[rng.below(7)]); // x op x, the copy of a pending tree
                }
                default -> {
                    // an int under a pop: A B pop leaves A
                    genInt(depth + 1);
                    held.add('I');
                    genInt(depth + 1);
                    held.remove(held.size() - 1);
                    ins(Opcodes.POP);
                }
            }
        }

        private void genLong(int depth) {
            budget--;
            if (calls && depth < 3 && budget > 0 && rng.chance(18)) {
                genCall('J', depth);
                return;
            }
            int k = depth >= 3 || budget <= 0 ? rng.below(2) : rng.below(9);
            switch (k) {
                case 0 -> pushLong(LONG_CONSTANTS[rng.below(LONG_CONSTANTS.length)]);
                case 1 -> {
                    if (longVars.isEmpty()) {
                        pushLong(LONG_CONSTANTS[rng.below(LONG_CONSTANTS.length)]);
                    } else {
                        var(Opcodes.LLOAD, longVars.get(rng.below(longVars.size())));
                    }
                }
                case 2, 3 -> binary(depth, 'J');
                case 4 -> {
                    genInt(depth + 1);
                    ins(Opcodes.I2L);
                }
                case 5 -> {
                    genLong(depth + 1);
                    ins(Opcodes.LNEG);
                }
                case 6 -> ternary(depth, 'J');
                case 7 -> {
                    if (longVars.isEmpty()) {
                        pushLong(1);
                    } else {
                        genLong(depth + 1);
                        ins(Opcodes.DUP2);
                        var(Opcodes.LSTORE, assignable(false));
                    }
                }
                default -> switchValue(depth, 'J');
            }
        }

        /** A local that a random store may write: never a loop counter (those are not in the lists). */
        private int assignable(boolean ints) {
            List<Integer> vars = ints ? intVars : longVars;
            return vars.get(rng.below(vars.size()));
        }

        private void binary(int depth, char type) {
            genOperand(depth, type);
            held.add(type);
            if (type == 'J' && rng.chance(25)) { // lshl, lshr, lushr take an int count
                genInt(depth + 1);
                held.remove(held.size() - 1);
                ins(Opcodes.LSHL + rng.below(3) * 2);
                return;
            }
            genOperand(depth, type);
            held.remove(held.size() - 1);
            ins(type == 'I' ? INT_OPS[rng.below(INT_OPS.length)] : LONG_OPS[rng.below(LONG_OPS.length)]);
        }

        private void genOperand(int depth, char type) {
            if (type == 'I') {
                genInt(depth + 1);
            } else {
                genLong(depth + 1);
            }
        }

        /** {@code A B swap op}, {@code A B dup_x1 op op}, {@code A dup2 op} and {@code A B C ... pop}: the entries are pending trees. */
        private void stackShuffle(int depth) {
            switch (rng.below(3)) {
                case 0 -> {
                    genInt(depth + 1);
                    held.add('I');
                    genInt(depth + 1);
                    held.remove(held.size() - 1);
                    ins(Opcodes.SWAP);
                    ins(Opcodes.ISUB);
                }
                case 1 -> {
                    genInt(depth + 1);
                    held.add('I');
                    genInt(depth + 1);
                    held.remove(held.size() - 1);
                    ins(Opcodes.DUP_X1); // B A B
                    ins(Opcodes.ISUB);
                    ins(Opcodes.IADD);
                }
                default -> {
                    genLong(depth + 1);
                    ins(Opcodes.DUP2);
                    ins(Opcodes.LXOR);
                    ins(Opcodes.L2I);
                }
            }
        }

        private void ternary(int depth, char type) {
            Label otherwise = new Label();
            Label end = new Label();
            genCond(otherwise, false, depth + 1);
            armStatements(depth);
            genOperand(depth, type);
            jump(Opcodes.GOTO, end);
            label(otherwise);
            armStatements(depth);
            genOperand(depth, type);
            label(end);
        }

        /** 0 to 2 statements in an arm of an expression, with the pending entries still on the stack. */
        private void armStatements(int depth) {
            if (budget > 0 && rng.chance(35)) {
                genBlock(depth + 1, false);
            }
        }

        /** {@code boolean} from a condition: 1 or 0. */
        private void booleanValue(int depth) {
            Label no = new Label();
            Label end = new Label();
            genCond(no, false, depth + 1);
            ins(Opcodes.ICONST_1);
            jump(Opcodes.GOTO, end);
            label(no);
            ins(Opcodes.ICONST_0);
            label(end);
        }

        // ---- calls (M2-T1e)

        /** A call of a helper whose result has the type {@code type} (an {@code int} or a {@code boolean} for 'I'): the result is pushed. */
        private void genCall(char type, int depth) {
            List<Helper> choices = type == 'I' ? INT_HELPERS : LONG_HELPERS;
            Helper h = choices.get(rng.below(choices.size()));
            call(h, depth);
        }

        /** The arguments, each pending while the next is generated, then the call. */
        private void call(Helper h, int depth) {
            String params = h.desc.substring(1, h.desc.indexOf(')'));
            int pushed = 0;
            for (int i = 0; i < params.length(); i++) {
                if (params.charAt(i) == 'J') {
                    genLong(depth + 1);
                } else {
                    genInt(depth + 1);
                }
                held.add(params.charAt(i));
                pushed++;
            }
            for (int i = 0; i < pushed; i++) {
                held.remove(held.size() - 1);
            }
            opcodes.add(Opcodes.INVOKESTATIC);
            mv.visitMethodInsn(Opcodes.INVOKESTATIC, "r/R", h.name, h.desc, false);
        }

        /** A call whose result is dropped: {@code pop} or {@code pop2}; or an {@code int} under the result, and one {@code pop2} for both. */
        private void droppedCall(int depth) {
            if (rng.chance(25)) {
                genInt(depth + 1); // pending under the call
                held.add('I');
                call(INT_HELPERS.get(rng.below(INT_HELPERS.size())), depth);
                held.remove(held.size() - 1);
                ins(Opcodes.POP2);
            } else if (rng.chance(40)) {
                call(LONG_HELPERS.get(rng.below(LONG_HELPERS.size())), depth);
                ins(Opcodes.POP2);
            } else {
                call(INT_HELPERS.get(rng.below(INT_HELPERS.size())), depth);
                ins(Opcodes.POP);
            }
        }

        // ---- conditions: jump to `target` when the condition is `jumpIfTrue`, else fall through

        private void genCond(Label target, boolean jumpIfTrue, int depth) {
            budget--;
            int k = depth >= 4 || budget <= 0 ? rng.below(3) : rng.below(6);
            switch (k) {
                case 0 -> {
                    genInt(depth + 1);
                    jump(IFS[rng.below(6)], target, jumpIfTrue);
                }
                case 1 -> {
                    genInt(depth + 1);
                    held.add('I');
                    genInt(depth + 1);
                    held.remove(held.size() - 1);
                    jump(IF_ICMPS[rng.below(6)], target, jumpIfTrue);
                }
                case 2 -> {
                    genLong(depth + 1);
                    held.add('J');
                    genLong(depth + 1);
                    held.remove(held.size() - 1);
                    ins(Opcodes.LCMP);
                    jump(IFS[rng.below(6)], target, jumpIfTrue);
                }
                case 3 -> genCond(target, !jumpIfTrue, depth + 1); // !c
                case 4 -> { // a && b
                    if (!jumpIfTrue) {
                        genCond(target, false, depth + 1);
                        genCond(target, false, depth + 1);
                    } else {
                        Label skip = new Label();
                        genCond(skip, false, depth + 1);
                        genCond(target, true, depth + 1);
                        label(skip);
                    }
                }
                default -> { // a || b
                    if (jumpIfTrue) {
                        genCond(target, true, depth + 1);
                        genCond(target, true, depth + 1);
                    } else {
                        Label skip = new Label();
                        genCond(skip, true, depth + 1);
                        genCond(target, false, depth + 1);
                        label(skip);
                    }
                }
            }
        }

        /** The jump instruction {@code op} when {@code jumpIfTrue}, else the one with the opposite condition. */
        private void jump(int op, Label target, boolean jumpIfTrue) {
            jump(jumpIfTrue ? op : negate(op), target);
        }

        private static int negate(int op) {
            return switch (op) {
                case Opcodes.IFEQ -> Opcodes.IFNE;
                case Opcodes.IFNE -> Opcodes.IFEQ;
                case Opcodes.IFLT -> Opcodes.IFGE;
                case Opcodes.IFGE -> Opcodes.IFLT;
                case Opcodes.IFGT -> Opcodes.IFLE;
                case Opcodes.IFLE -> Opcodes.IFGT;
                case Opcodes.IF_ICMPEQ -> Opcodes.IF_ICMPNE;
                case Opcodes.IF_ICMPNE -> Opcodes.IF_ICMPEQ;
                case Opcodes.IF_ICMPLT -> Opcodes.IF_ICMPGE;
                case Opcodes.IF_ICMPGE -> Opcodes.IF_ICMPLT;
                case Opcodes.IF_ICMPGT -> Opcodes.IF_ICMPLE;
                default -> Opcodes.IF_ICMPGT;
            };
        }

        // ---- switches

        /**
         * The labels of a switch with {@code cases} cases; emits the instruction (the selector is on the stack). Every case is the
         * target of at least one key (an arm that no key reaches would be dead code), keys share targets, and the default is
         * {@code dflt}.
         */
        private Label[] switchInstruction(int cases, Label dflt) {
            Label[] arms = new Label[cases];
            for (int i = 0; i < cases; i++) {
                arms[i] = new Label();
            }
            if (rng.chance(50)) { // a tableswitch: consecutive keys from a base, some at the ends of the int range
                int[] bases = {-2, 0, 1, Integer.MIN_VALUE, Integer.MAX_VALUE - cases - 2, 100};
                int low = bases[rng.below(bases.length)];
                int width = cases + rng.below(3);
                Label[] table = assignTargets(arms, width);
                opcodes.add(Opcodes.TABLESWITCH);
                mv.visitTableSwitchInsn(low, low + width - 1, dflt, table);
            } else {
                java.util.TreeSet<Integer> keys = new java.util.TreeSet<>();
                int[] pool = {Integer.MIN_VALUE, -1000, -1, 0, 1, 2, 3, 77, 1000, Integer.MAX_VALUE};
                while (keys.size() < cases + rng.below(2)) {
                    keys.add(rng.chance(30) ? pool[rng.below(pool.length)] : rng.below(20) - 5);
                }
                int[] k = keys.stream().mapToInt(Integer::intValue).toArray();
                Label[] table = assignTargets(arms, k.length);
                opcodes.add(Opcodes.LOOKUPSWITCH);
                mv.visitLookupSwitchInsn(dflt, k, table);
            }
            return arms;
        }

        /** {@code width >= arms.length} targets: each arm once, in a random order, and the rest at random. */
        private Label[] assignTargets(Label[] arms, int width) {
            List<Label> order = new ArrayList<>(List.of(arms));
            java.util.Collections.shuffle(order, new java.util.Random(rng.next()));
            Label[] table = new Label[width];
            for (int i = 0; i < width; i++) {
                table[i] = i < order.size() ? order.get(i) : arms[rng.below(arms.length)];
            }
            return table;
        }

        /** A switch whose arms each push one value: {@code type} is the value's type. */
        private void switchValue(int depth, char type) {
            int cases = 2 + rng.below(3);
            Label dflt = new Label();
            Label end = new Label();
            genInt(depth + 1);
            Label[] arms = switchInstruction(cases, dflt);
            int dfltAt = rng.below(cases + 1); // the default is written before this arm
            for (int i = 0; i <= cases; i++) {
                if (i == dfltAt) {
                    label(dflt);
                    armValue(depth, type, end);
                }
                if (i < cases) {
                    label(arms[i]);
                    armValue(depth, type, end);
                }
            }
            label(end);
        }

        private void armValue(int depth, char type, Label end) {
            armStatements(depth);
            genOperand(depth, type);
            jump(Opcodes.GOTO, end);
        }

        // ---- statements

        /** One to four statements; the last may end the path (a return, a break, a continue) when {@code mayEnd}, and then {@code live} is false. */
        private void genBlock(int depth, boolean mayEnd) {
            int n = 1 + rng.below(4);
            for (int i = 0; i < n && live && budget > 0; i++) {
                genStmt(depth, mayEnd && i == n - 1);
            }
        }

        private void genStmt(int depth, boolean mayEnd) {
            budget--;
            int k = depth >= 3 ? rng.below(5) : rng.below(12);
            if (mayEnd && rng.chance(25)) {
                if (terminate()) {
                    return;
                }
            }
            if (calls && rng.chance(12)) {
                droppedCall(depth);
                return;
            }
            switch (k) {
                case 0, 1 -> {
                    genInt(depth + 1);
                    var(Opcodes.ISTORE, assignable(true));
                }
                case 2 -> {
                    if (longVars.isEmpty()) {
                        genInt(depth + 1);
                        var(Opcodes.ISTORE, assignable(true));
                    } else {
                        genLong(depth + 1);
                        var(Opcodes.LSTORE, assignable(false));
                    }
                }
                case 3 -> {
                    opcodes.add(Opcodes.IINC);
                    int[] deltas = {-1, 1, 5, 127, -128, 128, 1000, -32768};
                    mv.visitIincInsn(assignable(true), deltas[rng.below(deltas.length)]);
                }
                case 4 -> { // evaluated and dropped
                    genInt(depth + 1);
                    ins(Opcodes.POP);
                }
                case 5, 6, 7 -> genIf(depth, mayEnd);
                case 8, 9 -> genLoop(depth);
                default -> genSwitch(depth, mayEnd);
            }
        }

        /** Ends the path with a return, or a break or continue that the stack allows; false if nothing was emitted. */
        private boolean terminate() {
            int k = rng.below(3);
            List<Loop> targets = new ArrayList<>();
            for (Loop l : loops) {
                if (l.held.equals(held)) {
                    targets.add(l);
                }
            }
            if (k == 0 || targets.isEmpty()) {
                if (!held.isEmpty() && rng.chance(50)) {
                    // a return with entries below it: they are dropped
                    return genReturn() || true;
                }
                if (held.isEmpty() || rng.chance(30)) {
                    genReturn();
                    return true;
                }
                return false;
            }
            Loop l = targets.get(rng.below(targets.size()));
            if (k == 1) {
                jump(Opcodes.GOTO, l.exit);
            } else {
                l.continued[0] = true;
                jump(Opcodes.GOTO, l.cont);
            }
            live = false;
            return true;
        }

        private boolean genReturn() {
            switch (ret) {
                case 'J' -> {
                    genLong(1);
                    ins(Opcodes.LRETURN);
                }
                default -> { // I and Z: ireturn
                    genInt(1);
                    ins(Opcodes.IRETURN);
                }
            }
            live = false;
            return true;
        }

        private void genIf(int depth, boolean mayEnd) {
            Label otherwise = new Label();
            genCond(otherwise, false, depth + 1);
            genBlock(depth + 1, true);
            boolean thenLive = live;
            live = true;
            if (rng.chance(60)) {
                Label end = new Label();
                if (thenLive) {
                    jump(Opcodes.GOTO, end);
                }
                label(otherwise);
                genBlock(depth + 1, mayEnd || thenLive);
                boolean elseLive = live;
                if (thenLive || elseLive) {
                    label(end);
                }
                live = thenLive || elseLive;
                if (!live && !mayEnd) {
                    throw new IllegalStateException("generator: both arms ended in a statement that may not end");
                }
            } else {
                label(otherwise);
                live = true;
            }
        }

        private void genLoop(int depth) {
            int counter = nextSlot++;
            boolean doWhile = rng.chance(35);
            Label head = new Label();
            Label exit = new Label();
            Label cont = new Label();
            push(1 + rng.below(4));
            var(Opcodes.ISTORE, counter);
            Loop loop = new Loop(exit, cont, new ArrayList<>(held), new boolean[1]);
            label(head);
            if (!doWhile) {
                var(Opcodes.ILOAD, counter);
                jump(Opcodes.IFLE, exit);
            }
            loops.push(loop);
            genBlock(depth + 1, !doWhile); // a do/while body reaches its bottom, where the test is
            loops.pop();
            boolean bodyLive = live;
            live = true;
            if (bodyLive || loop.continued[0]) {
                label(cont);
                opcodes.add(Opcodes.IINC);
                mv.visitIincInsn(counter, -1);
                if (doWhile) {
                    var(Opcodes.ILOAD, counter);
                    jump(Opcodes.IFGT, head);
                } else {
                    jump(Opcodes.GOTO, head);
                }
            } else if (doWhile) {
                // the body never reaches the bottom: no back edge; the loop is left by a break or a return (a break needs the exit label)
            } else {
                // a while whose body always ends the path before the bottom: its only way round is none, so it runs at most once
            }
            label(exit);
        }

        private void genSwitch(int depth, boolean mayEnd) {
            int cases = 1 + rng.below(4);
            Label dflt = new Label();
            Label end = new Label();
            genInt(depth + 1);
            Label[] arms = switchInstruction(cases, dflt);
            int dfltAt = rng.below(cases + 1);
            boolean endReached = false;
            int total = cases + 1;
            int written = 0;
            for (int i = 0; i <= cases; i++) {
                for (int pass = 0; pass < 2; pass++) {
                    boolean isDefault = pass == 0 && i == dfltAt;
                    boolean isArm = pass == 1 && i < cases;
                    if (!isDefault && !isArm) {
                        continue;
                    }
                    label(isDefault ? dflt : arms[i]);
                    live = true;
                    written++;
                    genBlock(depth + 1, mayEnd || written < total); // the last arm falls out, when the switch may not end the path
                    if (live) {
                        if (written == total) {
                            endReached = true; // falls out of the last arm
                        } else if (rng.chance(60)) {
                            jump(Opcodes.GOTO, end); // break
                            endReached = true;
                        } // else falls through into the next arm
                    }
                }
            }
            if (endReached) {
                label(end);
                live = true;
            } else {
                live = false;
                if (!mayEnd) {
                    // every arm ended the path and none may: make the end reachable by a goto from nowhere is not possible; the generator avoids this by construction
                    throw new IllegalStateException("generator: a switch whose arms all end, where it may not");
                }
            }
        }
    }
}
