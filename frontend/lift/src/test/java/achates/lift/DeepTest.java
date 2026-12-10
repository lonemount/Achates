package achates.lift;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertTrue;

import achates.ir.Ir;
import achates.ir.IrError;
import java.util.List;
import java.util.Optional;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.objectweb.asm.MethodVisitor;
import org.objectweb.asm.Opcodes;

/**
 * Depth ({@code docs/ir-spec.md} 3.4, L13). A left-nested sum of n terms is n pairs of {@code iload_0; iadd}, and a class
 * file holds about 32,700 of them; a chain of {@code ineg} is one byte each, about 65,500. The bytecode builds a tree as
 * deep as the chain, and the lifter must keep every expression of the document at most 64 deep by storing, never by
 * refusing: a popped entry of depth 64 is stored to a temporary before the node is built over it, at the 64th instruction
 * of the chain and then at every 63rd. Each document is checked here by a depth count of the test's own, is valid, and
 * agrees with the JVM.
 */
@Tag("fast")
class DeepTest {
    private static final String ID = "a.D#m(I)I";

    /** x + x + ... + x with {@code terms} terms: iload, then (terms - 1) times iload, iadd. */
    private static Asm sum(int terms) {
        return new Asm("a.D").method("m", "(I)I", mv -> {
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            for (int i = 1; i < terms; i++) {
                mv.visitVarInsn(Opcodes.ILOAD, 0);
                mv.visitInsn(Opcodes.IADD);
            }
            mv.visitInsn(Opcodes.IRETURN);
        });
    }

    /** The load of the first parameter, then {@code count} times {@code op} (a unary instruction), then the return. */
    private static Asm chain(String desc, int load, int[] ops, int count, int ret) {
        return new Asm("a.D").method("m", desc, mv -> {
            mv.visitVarInsn(load, 0);
            for (int i = 0; i < count; i++) {
                mv.visitInsn(ops[i % ops.length]);
            }
            mv.visitInsn(ret);
        });
    }

    private static Ir.Lifted lift(Asm asm, String desc) throws Exception {
        Ir.Document doc = Lift.document(asm.classes(), asm.id("m", desc));
        return (Ir.Lifted) doc.methods().get(0);
    }

    // ---- shapes: the temporaries of a chain ----

    /** The innermost operand of a chain of {@code step} nodes, and the number of steps. */
    private record Chain(int steps, Ir.Expr base) {}

    /** Walks down the left operand of {@code iadd} whose right operand is a load of {@code right}. */
    private static Optional<Chain> sumChain(Ir.Expr e, String right) {
        int steps = 0;
        while (e instanceof Ir.Binop b && b.op() == Ir.BinOp.iadd) {
            if (!isLoad(b.right(), right)) {
                return Optional.empty();
            }
            steps++;
            e = b.left();
        }
        return Optional.of(new Chain(steps, e));
    }

    /** Walks down the operand of a chain of unary or conversion nodes. */
    private static Chain unaryChain(Ir.Expr e) {
        int steps = 0;
        while (true) {
            if (e instanceof Ir.Unop u) {
                e = u.arg();
            } else if (e instanceof Ir.Conv c) {
                e = c.arg();
            } else {
                return new Chain(steps, e);
            }
            steps++;
        }
    }

    private static boolean isLoad(Ir.Expr e, String name) {
        return e instanceof Ir.Load l && l.place() instanceof Ir.LocalPlace p && p.name().equals(name);
    }

    /**
     * The body is the temporaries {@code t1 ... tk}, each a chain of depth exactly 64 over the one before (the first over
     * {@code p0}), then a return that is at most 64 deep; {@code steps} counts the nodes of the chains (every node of the
     * tree the bytecode built appears once), and {@code temporaries} is k.
     */
    private static void assertChainShape(Ir.Lifted m, boolean sums, long nodes, int temporaries) {
        String expectedBase = "p0";
        long total = 0;
        int count = m.body().size();
        assertEquals(temporaries + 1, count, "temporaries and the return: " + Lift.locals(m));
        for (int j = 0; j < count; j++) {
            final int at = j;
            Ir.Stmt s = m.body().get(j);
            Ir.Expr value = s instanceof Ir.Assign a ? a.value() : ((Ir.Return) s).value();
            Chain c = sums ? sumChain(value, "p0").orElseThrow(() -> new AssertionError("statement " + at + " is not a sum of loads")) : unaryChain(value);
            assertTrue(isLoad(c.base, expectedBase), "statement " + j + " is built over " + expectedBase);
            total += c.steps;
            if (s instanceof Ir.Assign a) {
                assertEquals("t" + (j + 1), a.local());
                assertEquals(64, Depth.of(s), "a temporary of L13 holds exactly the depth of the bound: " + a.local());
                expectedBase = a.local();
            } else {
                assertEquals(count - 1, j, "the return ends the body");
                assertTrue(Depth.of(s) <= 64);
            }
        }
        assertEquals(nodes, total, "every node of the tree appears once");
        assertEquals(temporaries, m.locals().size());
    }

    // ---- sums: the fixture of the review (sum500, sum1000) at every depth the class file holds ----

    /** n terms: n - 1 additions; the 64th pops an entry of depth 64, so there are floor((n - 2) / 63) temporaries. */
    @Test
    void aSumOfAnyNumberOfTermsIsLiftedWithTemporariesOfDepth64() throws Exception {
        for (int terms : new int[] {2, 3, 63, 64, 65, 66, 127, 128, 129, 130, 500, 1000, 1001, 1100, 3000, 30000}) {
            Asm asm = sum(terms);
            Ir.Lifted m = lift(asm, "(I)I");
            assertChainShape(m, true, terms - 1, Math.max(0, (terms - 2) / 63));
            Jvm.agree(asm.classes(), ID, 40);
        }
    }

    /** The boundary of the rule, exactly: 64 terms build a return of depth 64 and store nothing; 65 store one temporary. */
    @Test
    void theBoundIsReachedAndNotPassed() throws Exception {
        Ir.Lifted at64 = lift(sum(64), "(I)I");
        assertEquals(1, at64.body().size());
        assertEquals(64, Depth.of(at64.body().get(0)));
        Ir.Lifted at65 = lift(sum(65), "(I)I");
        assertEquals(2, at65.body().size());
        assertEquals(64, Depth.of(at65.body().get(0)));
        assertEquals(2, Depth.of(at65.body().get(1)));
    }

    // ---- chains of unary instructions: one byte each, so the deepest tree a class file can build ----

    /** n nodes over the parameter: a temporary at the 64th and every 63rd after it, floor((n - 1) / 63) of them. */
    private static int temporariesOfAChain(int n) {
        return Math.max(0, (n - 1) / 63);
    }

    @Test
    void aChainOfIntNegationsIsLiftedToTheLimitOfTheClassFile() throws Exception {
        // code_length is at most 65,535: iload_0, n times ineg, ireturn
        for (int n : new int[] {1, 62, 63, 64, 65, 126, 127, 128, 190, 191, 1000, 65_000, 65_533}) {
            Asm asm = chain("(I)I", Opcodes.ILOAD, new int[] {Opcodes.INEG}, n, Opcodes.IRETURN);
            Ir.Lifted m = lift(asm, "(I)I");
            assertChainShape(m, false, n, temporariesOfAChain(n));
            Jvm.agree(asm.classes(), ID, 40);
        }
    }

    @Test
    void aChainOfLongNegationsAndOfConversionsIsLifted() throws Exception {
        for (int n : new int[] {63, 64, 190, 5000}) {
            Asm longs = chain("(J)J", Opcodes.LLOAD, new int[] {Opcodes.LNEG}, n, Opcodes.LRETURN);
            assertChainShape(lift(longs, "(J)J"), false, n, temporariesOfAChain(n));
            Jvm.agree(longs.classes(), "a.D#m(J)J", 40);
            // i2l, l2i, i2l, ...: every node a conversion; an even count ends at int
            int even = n + (n % 2);
            Asm conversions = chain("(I)I", Opcodes.ILOAD, new int[] {Opcodes.I2L, Opcodes.L2I}, even, Opcodes.IRETURN);
            assertChainShape(lift(conversions, "(I)I"), false, even, temporariesOfAChain(even));
            Jvm.agree(conversions.classes(), ID, 40);
        }
    }

    /** L7's {@code toBool} is a node over the returned entry: depth 64 under it is stored, depth 63 is not. */
    @Test
    void aBooleanReturnOverADeepEntryStoresIt() throws Exception {
        Asm shallow = chain("(I)Z", Opcodes.ILOAD, new int[] {Opcodes.INEG}, 62, Opcodes.IRETURN);
        Ir.Lifted m62 = lift(shallow, "(I)Z");
        assertEquals(1, m62.body().size(), Lift.show(m62));
        assertEquals(64, Depth.of(m62.body().get(0)), "toBool over a tree of 63");
        Jvm.agree(shallow.classes(), "a.D#m(I)Z", 40);

        Asm deep = chain("(I)Z", Opcodes.ILOAD, new int[] {Opcodes.INEG}, 63, Opcodes.IRETURN);
        Ir.Lifted m63 = lift(deep, "(I)Z");
        assertEquals(2, m63.body().size(), Lift.show(m63));
        assertEquals(64, Depth.of(m63.body().get(0)));
        assertTrue(Lift.show(m63).endsWith("; return toBool(t1)"), Lift.show(m63));
        Jvm.agree(deep.classes(), "a.D#m(I)Z", 40);

        // a boolean parameter is copied at entry (L7), and the copy is what the chain is built over
        Asm both = chain("(Z)Z", Opcodes.ILOAD, new int[] {Opcodes.INEG}, 200, Opcodes.IRETURN);
        Ir.Lifted mz = lift(both, "(Z)Z");
        assertTrue(Lift.show(mz).startsWith("p0_1 := ofBool(p0); t1 := "), Lift.show(mz));
        Jvm.agree(both.classes(), "a.D#m(Z)Z", 40);
    }

    /** A {@code const} is depth 1 like a {@code load}: 63 negations over a constant are depth 64 and the 64th stores them. */
    @Test
    void aChainOverAConstantCountsLikeOneOverALoad() throws Exception {
        for (int n : new int[] {63, 64}) {
            Asm ints = new Asm("a.D").method("m", "()I", mv -> {
                mv.visitIntInsn(Opcodes.BIPUSH, 7);
                for (int i = 0; i < n; i++) {
                    mv.visitInsn(Opcodes.INEG);
                }
                mv.visitInsn(Opcodes.IRETURN);
            });
            assertEquals(n == 63 ? "return " + negs(63, "7") : "t1 := " + negs(63, "7") + "; return ineg(t1)", Lift.show(lift(ints, "()I")));
            Jvm.agree(ints.classes(), "a.D#m()I", 10);
            Asm longs = new Asm("a.D").method("m", "()J", mv -> {
                mv.visitInsn(Opcodes.LCONST_1);
                for (int i = 0; i < n; i++) {
                    mv.visitInsn(Opcodes.LNEG);
                }
                mv.visitInsn(Opcodes.LRETURN);
            });
            assertEquals(n == 63 ? "return " + lnegs(63, "1L") : "t1 := " + lnegs(63, "1L") + "; return lneg(t1)", Lift.show(lift(longs, "()J")));
            Jvm.agree(longs.classes(), "a.D#m()J", 10);
        }
    }

    // ---- where the stores go ----

    private static String negs(int count, String base) {
        String s = base;
        for (int i = 0; i < count; i++) {
            s = "ineg(" + s + ")";
        }
        return s;
    }

    private static String lnegs(int count, String base) {
        String s = base;
        for (int i = 0; i < count; i++) {
            s = "lneg(" + s + ")";
        }
        return s;
    }

    private static void deep(MethodVisitor mv, int op, int load, int slot, int count) {
        mv.visitVarInsn(load, slot);
        for (int i = 0; i < count; i++) {
            mv.visitInsn(op);
        }
    }

    /**
     * Where an operand is 63 negations deep (depth 64), the stores come first, the left one first, and the check of a
     * division then tests the stored divisor, which is also the node's right operand (V-DIV-1, L13).
     */
    @Test
    void theStoresOfADivisionComeBeforeItsCheck() throws Exception {
        int[][] divisions = {{Opcodes.IDIV, 0}, {Opcodes.IREM, 0}, {Opcodes.LDIV, 1}, {Opcodes.LREM, 1}};
        for (int[] d : divisions) {
            boolean longs = d[1] == 1;
            String desc = longs ? "(JJ)J" : "(II)I";
            String symbol = d[0] == Opcodes.IDIV || d[0] == Opcodes.LDIV ? "/" : "%";
            int load = longs ? Opcodes.LLOAD : Opcodes.ILOAD;
            int neg = longs ? Opcodes.LNEG : Opcodes.INEG;
            int ret = longs ? Opcodes.LRETURN : Opcodes.IRETURN;
            int second = longs ? 2 : 1;
            for (int shape = 0; shape < 4; shape++) {
                boolean dividendDeep = (shape & 1) != 0;
                boolean divisorDeep = (shape & 2) != 0;
                Asm asm = new Asm("a.D").method("m", desc, mv -> {
                    deep(mv, neg, load, 0, dividendDeep ? 63 : 0);
                    deep(mv, neg, load, second, divisorDeep ? 63 : 0);
                    mv.visitInsn(d[0]);
                    mv.visitInsn(ret);
                });
                Ir.Lifted m = lift(asm, desc);
                String deepA = longs ? lnegs(63, "p0") : negs(63, "p0");
                String deepB = longs ? lnegs(63, "p1") : negs(63, "p1");
                String expected = switch (shape) {
                    case 0 -> "check.divisor(p1); return (p0 " + symbol + " p1)";
                    case 1 -> "t1 := " + deepA + "; check.divisor(p1); return (t1 " + symbol + " p1)";
                    case 2 -> "t1 := " + deepB + "; check.divisor(t1); return (p0 " + symbol + " t1)";
                    default -> "t1 := " + deepA + "; t2 := " + deepB + "; check.divisor(t2); return (t1 " + symbol + " t2)";
                };
                assertEquals(expected, Lift.show(m), "shape " + shape + " of " + symbol + (longs ? " on long" : " on int"));
                Jvm.agree(asm.classes(), asm.id("m", desc), 900);
                // the divisor is 0 exactly when the deep divisor is: both throw
                if (divisorDeep) {
                    Jvm.assertArithmetic(asm.classes(), asm.id("m", desc), longs ? new Object[] {5L, 0L} : new Object[] {5, 0});
                }
                assertTrue(m.body().get(m.body().size() - 2) instanceof Ir.CheckDivisor, "the check is the statement before the return");
            }
        }
    }

    /** A division inside a deep entry was checked when it was lifted; the store of the entry comes after that check. */
    @Test
    void aDivisionInsideAStoredEntryKeepsItsCheckBeforeTheStore() throws Exception {
        Asm asm = new Asm("a.D").method("m", "(II)I", mv -> {
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            mv.visitVarInsn(Opcodes.ILOAD, 1);
            mv.visitInsn(Opcodes.IDIV); // depth 2
            for (int i = 0; i < 63; i++) { // the 63rd negation is applied to depth 64 and stores
                mv.visitInsn(Opcodes.INEG);
            }
            mv.visitInsn(Opcodes.IRETURN);
        });
        Ir.Lifted m = lift(asm, "(II)I");
        assertEquals("check.divisor(p1); t1 := " + negs(62, "(p0 / p1)") + "; return ineg(t1)", Lift.show(m));
        Jvm.agree(asm.classes(), asm.id("m", "(II)I"), 900);
    }

    /** Both operands of the last instruction are the same deep entry (dup): each popped copy is stored, the left one first. */
    @Test
    void aCopyOfADeepEntryIsStoredOnceForEachOperand() throws Exception {
        for (int op : new int[] {Opcodes.IADD, Opcodes.ISUB, Opcodes.IMUL, Opcodes.IXOR}) {
            Asm asm = new Asm("a.D").method("m", "(I)I", mv -> {
                deep(mv, Opcodes.INEG, Opcodes.ILOAD, 0, 63);
                mv.visitInsn(Opcodes.DUP);
                mv.visitInsn(op);
                mv.visitInsn(Opcodes.IRETURN);
            });
            Ir.Lifted m = lift(asm, "(I)I");
            String e = negs(63, "p0");
            String symbol = op == Opcodes.IADD ? "+" : op == Opcodes.ISUB ? "-" : op == Opcodes.IMUL ? "*" : "^";
            assertEquals("t1 := " + e + "; t2 := " + e + "; return (t1 " + symbol + " t2)", Lift.show(m));
            Jvm.agree(asm.classes(), ID, 40);
        }
    }

    /** Two different deep operands: the left (pushed first) is stored first. */
    @Test
    void twoDeepOperandsAreStoredLeftFirst() throws Exception {
        Asm asm = new Asm("a.D").method("m", "(II)I", mv -> {
            deep(mv, Opcodes.INEG, Opcodes.ILOAD, 0, 63);
            deep(mv, Opcodes.INEG, Opcodes.ILOAD, 1, 63);
            mv.visitInsn(Opcodes.ISUB);
            mv.visitInsn(Opcodes.IRETURN);
        });
        Ir.Lifted m = lift(asm, "(II)I");
        assertEquals("t1 := " + negs(63, "p0") + "; t2 := " + negs(63, "p1") + "; return (t1 - t2)", Lift.show(m));
        Jvm.agree(asm.classes(), asm.id("m", "(II)I"), 900);
    }

    /** L13 stores for the node that is built, and for nothing else: a store or a return takes a tree of depth 64 whole. */
    @Test
    void aDeepEntryThatNoNodeIsBuiltOverIsNotStored() throws Exception {
        Asm asm = new Asm("a.D").method("m", "(I)I", mv -> {
            deep(mv, Opcodes.INEG, Opcodes.ILOAD, 0, 63);
            mv.visitVarInsn(Opcodes.ISTORE, 1);
            mv.visitVarInsn(Opcodes.ILOAD, 1);
            mv.visitInsn(Opcodes.IRETURN);
        });
        Ir.Lifted m = lift(asm, "(I)I");
        assertEquals("l1 := " + negs(63, "p0") + "; return l1", Lift.show(m));
        assertEquals(List.of("l1:I"), Lift.locals(m));
    }

    /**
     * L3 stores an entry that reads a local about to be assigned, deep or not; the entry becomes a load, so L13 has nothing
     * to store after it, and the two rules do not store the same entry twice.
     */
    @Test
    void anEntryStoredByL3IsNotStoredAgainByL13() throws Exception {
        Asm asm = new Asm("a.D").method("m", "(I)I", mv -> {
            deep(mv, Opcodes.INEG, Opcodes.ILOAD, 0, 63);
            mv.visitIincInsn(0, 1);
            mv.visitInsn(Opcodes.INEG);
            mv.visitInsn(Opcodes.IRETURN);
        });
        Ir.Lifted m = lift(asm, "(I)I");
        assertEquals("t1 := " + negs(63, "p0") + "; p0 := (p0 + 1); return ineg(t1)", Lift.show(m));
        Jvm.agree(asm.classes(), ID, 40);
    }

    /**
     * L3's store and L13's stores in one chain, with a pending entry below it that L3 stores and that the chain's stores must
     * not disturb: 100 negations (L13 at the 64th), {@code iinc} of the slot the entry below reads (L3), 100 more (L13 at
     * the 27th of them, and again 63 later), and the entry below is added to the result.
     */
    @Test
    void storesOfBothRulesInOneDeepChain() throws Exception {
        Asm asm = new Asm("a.D").method("m", "(II)I", mv -> {
            mv.visitVarInsn(Opcodes.ILOAD, 1);
            deep(mv, Opcodes.INEG, Opcodes.ILOAD, 0, 100);
            mv.visitIincInsn(1, 5);
            for (int i = 0; i < 100; i++) {
                mv.visitInsn(Opcodes.INEG);
            }
            mv.visitInsn(Opcodes.IADD);
            mv.visitVarInsn(Opcodes.ILOAD, 1);
            mv.visitInsn(Opcodes.IADD);
            mv.visitInsn(Opcodes.IRETURN);
        });
        Ir.Lifted m = lift(asm, "(II)I");
        // after the 100th: ineg^37(t1); the 27th of the next 100 pops depth 64 (ineg^63(t1)) and stores t3; the 90th stores t4
        assertEquals("t1 := " + negs(63, "p0") + "; t2 := p1; p1 := (p1 + 5); t3 := " + negs(63, "t1") + "; t4 := " + negs(63, "t3")
                + "; return ((t2 + " + negs(11, "t4") + ") + p1)", Lift.show(m));
        assertEquals(List.of("t1:I", "t2:I", "t3:I", "t4:I"), Lift.locals(m));
        Jvm.agree(asm.classes(), asm.id("m", "(II)I"), 900);
    }

    // ---- the lifter over every depth a class file can build ----

    /**
     * Replaces the test that waited for {@code achates.ir} to accept the depth the lifter lifts. The lifter never gives the
     * writer or the validator an expression deeper than 64, so what they do with deeper trees is not its concern: whatever
     * the bytecode builds, a valid document comes back, and a method is never refused or failed for its depth.
     */
    @Test
    void whateverTheBytecodeBuildsAValidDocumentComesBack() throws Exception {
        for (int n : new int[] {2, 500, 999, 1000, 1001, 1100, 3000, 30000}) {
            Asm asm = sum(n);
            Ir.Document doc = Lifter.lift(ClassPath.ofClasses(asm.classes()), List.of(ID), Ir.Compiler.assembler);
            assertTrue(doc.methods().get(0) instanceof Ir.Lifted, "no method is refused for its depth");
            assertTrue(Depth.assertBounded(doc) <= Ir.MAX_EXPR_DEPTH);
        }
        Asm negations = chain("(I)I", Opcodes.ILOAD, new int[] {Opcodes.INEG}, 65_000, Opcodes.IRETURN);
        Ir.Document doc = Lifter.lift(ClassPath.ofClasses(negations.classes()), List.of(ID), Ir.Compiler.assembler);
        assertEquals(64, Depth.assertBounded(doc), "the deepest statement of a long chain is a temporary of exactly 64");
    }

    // ---- the naming of a failure, with a stand-in for the writer and the validator of achates.ir ----

    private static Ir.Method stub(String id) {
        return new Ir.Lifted(id, Ir.Compiler.assembler, List.of(), new Ir.Ret(Ir.Type.I, false, false), List.of(),
                List.of(new Ir.Return(new Ir.Const(Ir.Type.I, "0"), Optional.empty())));
    }

    private static final Ir.Document THREE = new Ir.Document(List.of(stub("a.A#a()I"), stub("a.A#b()I"), stub("a.A#c()I")));

    private static boolean has(Ir.Document doc, String id) {
        return doc.methods().stream().anyMatch(m -> m.id().equals(id));
    }

    /** A check that throws {@code what} on any document that holds the method {@code id}. */
    private static Lifter.Check throwsOn(String id, Throwable what) {
        return doc -> {
            if (has(doc, id)) {
                if (what instanceof RuntimeException r) {
                    throw r;
                }
                throw (Error) what;
            }
            return List.of();
        };
    }

    @Test
    void anExceptionOfTheWriterNamesTheMethodThatCauses() {
        for (Throwable what : new Throwable[] {new NullPointerException("a null location"), new IllegalStateException("x")}) {
            LiftFailure f = assertThrows(LiftFailure.class, () -> Lifter.validate(THREE, throwsOn("a.A#b()I", what)));
            assertEquals("a.A#b()I", f.methodId(), what.toString());
            assertTrue(f.getMessage().startsWith("a.A#b()I: "), f.getMessage());
            assertTrue(f.getCause() == what, "the cause is kept");
        }
    }

    @Test
    void aVmErrorOfTheWriterStopsAtOnceWithTheDocumentsFirstId() {
        // J4 of M5-T2-f1, T2-N3: nothing more runs after a VirtualMachineError, so no culprit is searched for.
        for (Throwable what : new Throwable[] {new StackOverflowError(), new OutOfMemoryError("planted"), new InternalError("planted")}) {
            int[] calls = {0};
            Lifter.Check check = doc -> {
                calls[0]++;
                return throwsOn("a.A#b()I", what).errors(doc);
            };
            LiftFailure f = assertThrows(LiftFailure.class, () -> Lifter.validate(THREE, check));
            assertEquals("a.A#a()I", f.methodId(), what.toString());
            assertTrue(f.internal());
            assertTrue(f.getCause() == what, "the cause is kept");
            assertEquals(1, calls[0], "the check ran once");
        }
    }

    @Test
    void theFirstMethodThatFailsAloneIsNamed() {
        Lifter.Check both = doc -> {
            if (has(doc, "a.A#b()I") || has(doc, "a.A#c()I")) {
                throw new NullPointerException();
            }
            return List.of();
        };
        assertEquals("a.A#b()I", assertThrows(LiftFailure.class, () -> Lifter.validate(THREE, both)).methodId());
    }

    @Test
    void anExceptionThatNoOneMethodCausesNamesTheFirst() {
        Lifter.Check wholeOnly = doc -> {
            if (doc.methods().size() > 1) {
                throw new IllegalStateException("only the whole document");
            }
            return List.of();
        };
        assertEquals("a.A#a()I", assertThrows(LiftFailure.class, () -> Lifter.validate(THREE, wholeOnly)).methodId());
    }

    @Test
    void anErrorThatNamesAMethodKeepsItsName() {
        Lifter.Check error = doc -> List.of(new IrError("V-TYPE-1", "a.A#c()I", "/methods/2", "a bug"), new IrError("V-TYPE-2", "a.A#a()I", "/methods/0", "another"));
        LiftFailure f = assertThrows(LiftFailure.class, () -> Lifter.validate(THREE, error));
        assertEquals("a.A#c()I", f.methodId());
        assertTrue(f.getMessage().contains("(and 1 more)"), f.getMessage());
    }

    /** An error about the text as a whole has "-" in the method column (V-SYN-1, as a nesting bound of the reader gives): no method of ours. */
    @Test
    void anErrorThatNamesNoMethodIsGivenToTheMethodThatFailsAlone() {
        Lifter.Check syntax = doc -> has(doc, "a.A#c()I") ? List.of(new IrError("V-SYN-1", "-", "", "nesting too deep")) : List.of();
        LiftFailure f = assertThrows(LiftFailure.class, () -> Lifter.validate(THREE, syntax));
        assertEquals("a.A#c()I", f.methodId());
    }

    @Test
    void aValidDocumentPasses() throws Exception {
        Lifter.validate(THREE, doc -> List.of());
    }
}
