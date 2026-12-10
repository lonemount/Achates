package achates.lift;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;

import achates.ir.Ir;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import org.junit.jupiter.api.BeforeAll;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.objectweb.asm.Label;
import org.objectweb.asm.MethodVisitor;
import org.objectweb.asm.Opcodes;

/**
 * Static calls, as {@code javac} and ASM write them, lifted into the block form ({@code docs/ir-spec.md} L19, section 5 rule 5):
 * the statement for each call and its place among the statements of the instructions around it, the temporaries and their
 * names, the arguments (order, L3, L13), the dropped result (the statement form with {@code pop} or {@code pop2}), a {@code boolean}
 * result, divisions around a call, and every method run against the JVM with its callees lifted for the run (the closure). The
 * methods with no call of their own stay in the source on purpose: a callee that throws, one that does not end under a bound, and
 * a callee deeper in the chain are the cases where a wrong order of effects shows.
 */
@Tag("fast")
class CallsTest {
    static final String SOURCE = """
            package p;
            public class C {
                static int g(int x) { return x * 3 + 1; }
                static int h(int x) { return x - 2; }
                static long lg(long x) { return x * 5; }
                static boolean pos(int x) { return x > 0; }
                static int two(int a, int b) { return a - b; }
                static int thr(int a, long b, int c) { return a + (int) b * c; }
                static int div(int a, int b) { return a / b; }
                static long ldiv(long a, long b) { return a / b; }
                static int none() { return 7; }
                static long lnone() { return 1L << 40; }

                public static int chain(int a) { return g(h(g(a))); }
                public static int order(int a, int b) { return two(g(a), h(b)); }
                public static int storeBetween(int x) { return two(x, x = g(x)) + x; }
                public static int dropped(int x) { g(x); return x; }
                public static int droppedLong(long x) { lg(x); return (int) x; }
                public static int droppedBoolean(int x) { pos(x); return x; }
                public static long longResult(long x) { return lg(x) + lg(x + 1); }
                public static int mixed(int a, long b) { return thr(a, b, a); }
                public static int noArguments(int a) { return a + none() + (int) lnone(); }
                public static int boolCallee(int x) { if (pos(x)) { return 1; } return pos(-x) ? 2 : 3; }
                public static boolean boolOut(int x) { return pos(x); }
                public static boolean boolBoth(int x, int y) { return pos(x) & !pos(y); }
                public static int inCondition(int n) { int i = 0; while (i < (n & 15) && g(i) < n) { i++; } return i; }
                public static int asSelector(int x) { switch (g(x)) { case 1: return 1; case 4: return 4; default: return 0; } }
                public static int inLoopBody(int n) { int s = 0; for (int i = 0; i < (n & 15); i++) { s += g(i); } return s; }
                public static int divInArgument(int a, int b) { return g(a / b); }
                public static int callThenDivide(int a, int b) { return g(a) / b; }
                public static int divideThenCall(int a, int b) { return a / b + g(a); }
                public static long longDivInArgument(long a, long b) { return lg(a / b); }
                public static int calleeThrows(int a) { return h(div(a, 0)); }
                public static int throwOrder(int a, int b) { return g(a) + div(a, b) + g(b); }
                public static int twoThrows(int a, int b) { return div(a, b) + div(b, a); }
                public static int heldAcrossCall(int a, int b) { int t = a * b; return t + g(a) + t; }
                public static int heldAndAssigned(int a) { int k = a; return k + g(k = a + 1) + k; }
                public static int nestedArgs(int a, int b) { return two(two(a, b), two(b, g(a))); }
                public static int selfInArgument(int a) { return g(g(g(g(a)))); }
                public static int ternaryArgument(int a, int b) { return two(a > b ? a : b, a < b ? g(a) : h(b)); }
                public static int shortCircuitArgument(int a, int b) { return g(a > 0 && b > 0 ? 1 : 0); }
                public static int rec(int n) { return n <= 0 ? 0 : 1 + rec(n - 1); }
                public static int boundedRec(int n) { return rec(n & 63); }
                public static int fib(int n) { return n < 2 ? n : fib(n - 1) + fib(n - 2); }
                public static int boundedFib(int n) { return fib(n & 15); }
                public static boolean even(int n) { return n == 0 || odd(n - 1); }
                public static boolean odd(int n) { return n != 0 && even(n - 1); }
                public static boolean boundedEven(int n) { return even(n & 63); }
                public static int gcd(int a, int b) { return b == 0 ? a : gcd(b, a % b); }
                public static int boundedGcd(int a, int b) { return gcd(a & 0xffff, b & 0xffff); }
                public static long power(long b, int e) { return e <= 0 ? 1 : b * power(b, e - 1); }
                public static long boundedPower(long b, int e) { return power(b, e & 31); }
            }
            """;

    /**
     * The methods of {@link #SOURCE} and of the Kotlin counterpart ({@code kotlin/Calls.kt}) that end on every argument, as the
     * tests below run them against the JVM with their callees; {@code OtherCompilersTest} runs them for ECJ and kotlinc (M2-T2b).
     */
    static final List<String> BOUNDED = List.of("calleeThrows(I)I", "throwOrder(II)I", "twoThrows(II)I", "nestedArgs(II)I", "selfInArgument(I)I",
            "ternaryArgument(II)I", "shortCircuitArgument(II)I", "mixed(IJ)I", "boolCallee(I)I", "boolOut(I)Z", "boolBoth(II)Z", "inLoopBody(I)I",
            "asSelector(I)I", "inCondition(I)I", "noArguments(I)I", "chain(I)I", "order(II)I", "dropped(I)I", "droppedLong(J)I", "droppedBoolean(I)I",
            "longResult(J)J", "divInArgument(II)I", "callThenDivide(II)I", "divideThenCall(II)I", "longDivInArgument(JJ)J", "heldAcrossCall(II)I",
            "boundedRec(I)I", "boundedFib(I)I", "boundedEven(I)Z", "boundedGcd(II)I", "boundedPower(JI)J");

    private static Map<String, byte[]> classes;

    @BeforeAll
    static void compile() {
        classes = Compile.java("p.C", SOURCE);
    }

    private static String id(String name, String desc) {
        return "p.C#" + name + desc;
    }

    private static String shown(String name, String desc) throws Exception {
        List<BlockForm.Method> run = BlockLift.closure(classes, id(name, desc));
        return BlockLift.show((BlockForm.Lifted) BlockLift.of(run, id(name, desc)));
    }

    // ---- the statement of a call and where it stands ----

    @Test
    void aChainOfCallsGivesEachResultItsTemporaryInOrder() throws Exception {
        assertEquals("0: t1 := call p.C#g(I)I(a); t2 := call p.C#h(I)I(t1); t3 := call p.C#g(I)I(t2); return t3 -> exit\n", shown("chain", "(I)I"));
    }

    @Test
    void theArgumentsAreEvaluatedLeftToRightEachCallBeforeTheNextAndTheOuterCallLast() throws Exception {
        assertEquals("0: t1 := call p.C#g(I)I(a); t2 := call p.C#h(I)I(b); t3 := call p.C#two(II)I(t1, t2); return t3 -> exit\n", shown("order", "(II)I"));
    }

    @Test
    void anArgumentThatReadsALocalAnotherArgumentAssignsIsStoredFirstL3() throws Exception {
        // iload x; iload x; g; dup; istore x; two; iload x; iadd: the first x is stored before x is assigned
        assertEquals("0: t1 := call p.C#g(I)I(x); t2 := x; x := t1; t3 := call p.C#two(II)I(t2, t1); return (t3 + x) -> exit\n", shown("storeBetween", "(I)I"));
    }

    @Test
    void aDroppedResultIsTheStatementFormAndTheInstructionThatDropsItWritesNothing() throws Exception {
        assertEquals("0: call p.C#g(I)I(x); return x -> exit\n", shown("dropped", "(I)I"));
        assertEquals("0: call p.C#lg(J)J(x); return l2i(x) -> exit\n", shown("droppedLong", "(J)I"));
        assertEquals("0: call p.C#pos(I)Z(x); return x -> exit\n", shown("droppedBoolean", "(I)I"));
    }

    @Test
    void aLongResultAndLongArgumentsKeepTheirTypes() throws Exception {
        BlockForm.Lifted m = (BlockForm.Lifted) BlockLift.of(BlockLift.closure(classes, id("longResult", "(J)J")), id("longResult", "(J)J"));
        assertEquals("0: t1 := call p.C#lg(J)J(x); t2 := call p.C#lg(J)J((x + 1L)); return (t1 + t2) -> exit\n", BlockLift.show(m));
        assertEquals(List.of("t1:J", "t2:J"), m.locals().stream().map(l -> l.name() + ":" + l.type()).toList());
        assertEquals("0: t1 := call p.C#thr(IJI)I(a, b, a); return t1 -> exit\n", shown("mixed", "(IJ)I"));
    }

    @Test
    void aCallWithNoArgumentsHasNoneAndTheResultsAreStillTemporaries() throws Exception {
        assertEquals("0: t1 := call p.C#none()I(); t2 := call p.C#lnone()J(); return ((a + t1) + l2i(t2)) -> exit\n", shown("noArguments", "(I)I"));
    }

    @Test
    void aBooleanResultIsAnIntegerAndAMethodThatReturnsItNarrowsItAgain() throws Exception {
        BlockForm.Lifted m = (BlockForm.Lifted) BlockLift.of(BlockLift.closure(classes, id("boolOut", "(I)Z")), id("boolOut", "(I)Z"));
        assertEquals("0: t1 := call p.C#pos(I)Z(x); return toBool(t1) -> exit\n", BlockLift.show(m));
        assertEquals(List.of("t1:I"), m.locals().stream().map(l -> l.name() + ":" + l.type()).toList());
        assertEquals(Ir.Type.Z, m.ret().type());
    }

    @Test
    void aCallInAConditionIsTheLastStatementBeforeItsBranchAndASelectorIsTheCallsTemporary() throws Exception {
        BlockForm.Lifted cond = (BlockForm.Lifted) BlockLift.of(BlockLift.closure(classes, id("inCondition", "(I)I")), id("inCondition", "(I)I"));
        // the loop header is the block that makes the call and tests its result against n
        assertTrue(BlockLift.show(cond).contains("t1 := call p.C#g(I)I(i) -> branch (t1 >= n)"), BlockLift.show(cond));
        BlockForm.Lifted sel = (BlockForm.Lifted) BlockLift.of(BlockLift.closure(classes, id("asSelector", "(I)I")), id("asSelector", "(I)I"));
        assertTrue(BlockLift.show(sel).startsWith("0: t1 := call p.C#g(I)I(x) -> switch t1 ["), BlockLift.show(sel));
    }

    // ---- divisions and calls (V-DIV-1, section 5 rules 1, 5, 6) ----

    @Test
    void aDivisionInAnArgumentIsCheckedBeforeTheCall() throws Exception {
        assertEquals("0: check.divisor(b); t1 := call p.C#g(I)I((a / b)); return t1 -> exit\n", shown("divInArgument", "(II)I"));
        assertEquals("0: check.divisor(b); t1 := call p.C#lg(J)J((a / b)); return t1 -> exit\n", shown("longDivInArgument", "(JJ)J"));
    }

    @Test
    void aDivisionThatTheJvmRunsBeforeACallIsCheckedBeforeItAndEvaluatedAfter() throws Exception {
        // a / b is on the stack when g runs: its check is the first statement, the division is computed with the result
        assertEquals("0: check.divisor(b); t1 := call p.C#g(I)I(a); return ((a / b) + t1) -> exit\n", shown("divideThenCall", "(II)I"));
        assertEquals("0: t1 := call p.C#g(I)I(a); check.divisor(b); return (t1 / b) -> exit\n", shown("callThenDivide", "(II)I"));
    }

    @Test
    void aCalleeThatThrowsEndsTheCallerAndNothingAfterItRuns() throws Exception {
        int runs = 0;
        for (String m : List.of("calleeThrows(I)I", "throwOrder(II)I", "twoThrows(II)I")) {
            runs += BlockLift.agreeWithCalls(classes, id(m.substring(0, m.indexOf('(')), m.substring(m.indexOf('('))), 1000);
        }
        assertTrue(runs > 700, "runs: " + runs);
        // calleeThrows: div(a, 0) divides by zero for every a
        assertEquals(IrInterp.Outcome.throwsClass("java.lang.ArithmeticException"), Jvm.invoke(Jvm.method(classes, id("calleeThrows", "(I)I")), 5));
    }

    // ---- stack entries around a call ----

    @Test
    void aValueHeldOnTheStackAcrossACallStaysAnExpressionOverTheLocalsItReads() throws Exception {
        // t = a * b is a local; t + g(a) + t: the call touches no local of the caller
        assertEquals("0: t := (a * b); t1 := call p.C#g(I)I(a); return ((t + t1) + t) -> exit\n", shown("heldAcrossCall", "(II)I"));
    }

    @Test
    void aHeldEntryThatReadsALocalTheCallsArgumentAssignsIsStoredBeforeTheAssignment() throws Exception {
        // k + g(k = a + 1) + k: iload k; iload a; iconst_1; iadd; dup; istore k; invokestatic g ...
        String text = shown("heldAndAssigned", "(I)I");
        assertTrue(text.contains("t1 := k"), text); // the held first k is stored before k is assigned (L3)
        BlockLift.agreeWithCalls(classes, id("heldAndAssigned", "(I)I"), 1000);
    }

    @Test
    void nestedAndRepeatedCallsAgreeWithTheJvm() throws Exception {
        int runs = 0;
        for (String m : List.of("nestedArgs(II)I", "selfInArgument(I)I", "ternaryArgument(II)I", "shortCircuitArgument(II)I", "mixed(IJ)I",
                "boolCallee(I)I", "boolOut(I)Z", "boolBoth(II)Z", "inLoopBody(I)I", "asSelector(I)I", "inCondition(I)I", "noArguments(I)I", "chain(I)I",
                "order(II)I", "storeBetween(I)I", "dropped(I)I", "droppedLong(J)I", "droppedBoolean(I)I", "longResult(J)J", "divInArgument(II)I",
                "callThenDivide(II)I", "divideThenCall(II)I", "longDivInArgument(JJ)J", "heldAcrossCall(II)I", "heldAndAssigned(I)I")) {
            runs += BlockLift.agreeWithCalls(classes, id(m.substring(0, m.indexOf('(')), m.substring(m.indexOf('('))), 800);
        }
        assertTrue(runs > 8_000, "runs: " + runs);
    }

    // ---- recursion ----

    @Test
    void directAndMutualRecursionAreLiftedAndRunWithTheirCallees() throws Exception {
        int runs = 0;
        for (String m : List.of("boundedRec(I)I", "boundedFib(I)I", "boundedEven(I)Z", "boundedGcd(II)I", "boundedPower(JI)J")) {
            runs += BlockLift.agreeWithCalls(classes, id(m.substring(0, m.indexOf('(')), m.substring(m.indexOf('('))), 800);
        }
        assertTrue(runs > 1000, "runs: " + runs);
        List<BlockForm.Method> run = BlockLift.closure(classes, id("even", "(I)Z"));
        // the closure of even is even and odd: each calls the other, and both are in M*
        assertEquals(List.of(id("even", "(I)Z"), id("odd", "(I)Z")), run.stream().map(BlockForm.Method::id).toList());
        assertTrue(run.stream().allMatch(m -> m instanceof BlockForm.Lifted));
    }

    // ---- the run, and what is deterministic ----

    @Test
    void theRunIsTheEntriesAndWithTheClosureWhatTheyCallInTheOrderOfTheIds() throws Exception {
        List<BlockForm.Method> alone = BlockLift.run(classes, id("chain", "(I)I"));
        assertEquals(List.of(id("chain", "(I)I")), alone.stream().map(BlockForm.Method::id).toList());
        // g and h are not entries, so chain has no model
        assertEquals(List.of("UNKNOWN_EXTERNAL:p.C#g(I)I@1", "UNKNOWN_EXTERNAL:p.C#h(I)I@4", "UNKNOWN_EXTERNAL:p.C#g(I)I@7"), BlockLift.reasonsOf(alone, id("chain", "(I)I")));
        List<BlockForm.Method> closure = BlockLift.closure(classes, id("chain", "(I)I"));
        assertEquals(List.of(id("chain", "(I)I"), id("g", "(I)I"), id("h", "(I)I")), closure.stream().map(BlockForm.Method::id).toList());
        assertTrue(closure.stream().allMatch(m -> m instanceof BlockForm.Lifted));
    }

    @Test
    void theResultDoesNotDependOnTheOrderOrRepetitionOfTheEntries() throws Exception {
        ClassPath cp = ClassPath.ofClasses(classes);
        List<String> ids = List.of(id("order", "(II)I"), id("chain", "(I)I"), id("even", "(I)Z"), id("rec", "(I)I"));
        List<String> reversed = new ArrayList<>(ids);
        java.util.Collections.reverse(reversed);
        reversed.add(ids.get(0));
        for (boolean closure : new boolean[] {false, true}) {
            List<BlockForm.Method> a = Lifter.liftBlocks(cp, ids, Ir.Compiler.javac, closure);
            List<BlockForm.Method> b = Lifter.liftBlocks(cp, reversed, Ir.Compiler.javac, closure);
            List<BlockForm.Method> c = Lifter.liftBlocks(cp, ids, Ir.Compiler.javac, closure);
            assertEquals(a, b, "closure " + closure);
            assertEquals(a, c, "closure " + closure);
            List<String> sorted = a.stream().map(BlockForm.Method::id).sorted(MethodIds::compareUtf8).toList();
            assertEquals(sorted, a.stream().map(BlockForm.Method::id).toList(), "the order of 2.1");
        }
    }

    // ---- L13: a call counts one level ----

    @Test
    void anArgumentOfDepth63IsKeptAndOneOfDepth64IsStoredFirst() throws Exception {
        for (int depth : new int[] {62, 63, 64}) {
            Asm asm = new Asm("a.D", true).method("f", "(I)I", mv -> {
                mv.visitVarInsn(Opcodes.ILOAD, 0);
                for (int k = 1; k < depth; k++) {
                    mv.visitInsn(Opcodes.INEG); // x under depth - 1 negations is depth deep
                }
                mv.visitMethodInsn(Opcodes.INVOKESTATIC, "a/D", "g", "(I)I", false);
                mv.visitInsn(Opcodes.IRETURN);
            }).method("g", "(I)I", mv -> {
                mv.visitVarInsn(Opcodes.ILOAD, 0);
                mv.visitInsn(Opcodes.IRETURN);
            });
            BlockForm.Lifted m = (BlockForm.Lifted) BlockLift.of(BlockLift.closure(asm.classes(), asm.id("f", "(I)I")), asm.id("f", "(I)I"));
            List<String> text = BlockLift.statements(m.blocks().get(0));
            if (depth <= 63) {
                assertEquals(2, text.size(), "depth " + depth + ": " + text); // the call and the return: no store
            } else {
                assertEquals(3, text.size(), "depth " + depth + ": " + text); // t1 := the argument; t2 := call g(t1); return t2
                assertTrue(text.get(0).startsWith("t1 := ineg("), text.get(0));
                assertEquals("t2 := call a.D#g(I)I(t1)", text.get(1));
            }
            BlockLift.agreeWithCalls(asm.classes(), asm.id("f", "(I)I"), 100);
        }
    }

    @Test
    void theArgumentsOfOneCallAreStoredLeftToRightWhenBothAreDeep() throws Exception {
        Asm asm = new Asm("a.D", true).method("f", "(II)I", mv -> {
            for (int slot = 0; slot < 2; slot++) {
                mv.visitVarInsn(Opcodes.ILOAD, slot);
                for (int k = 1; k < 64; k++) {
                    mv.visitInsn(Opcodes.INEG);
                }
            }
            mv.visitMethodInsn(Opcodes.INVOKESTATIC, "a/D", "g", "(II)I", false);
            mv.visitInsn(Opcodes.IRETURN);
        }).method("g", "(II)I", mv -> {
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            mv.visitVarInsn(Opcodes.ILOAD, 1);
            mv.visitInsn(Opcodes.ISUB);
            mv.visitInsn(Opcodes.IRETURN);
        });
        BlockForm.Lifted m = (BlockForm.Lifted) BlockLift.of(BlockLift.closure(asm.classes(), asm.id("f", "(II)I")), asm.id("f", "(II)I"));
        List<String> text = BlockLift.statements(m.blocks().get(0));
        assertEquals(4, text.size(), text.toString());
        assertTrue(text.get(0).startsWith("t1 := ineg(") && text.get(0).contains("p0"), text.get(0)); // the left argument reads p0
        assertTrue(text.get(1).startsWith("t2 := ineg(") && text.get(1).contains("p1"), text.get(1));
        assertEquals("t3 := call a.D#g(II)I(t1, t2)", text.get(2));
        BlockLift.agreeWithCalls(asm.classes(), asm.id("f", "(II)I"), 100);
    }

    // ---- pop and pop2 that are not the statement form (L19: "only then") ----

    @Test
    void aPop2AfterAnIntCallIsL2sPop2AndTheCallKeepsItsTemporary() throws Exception {
        // push 5; call g (an int); pop2 drops both the int result and the 5: the call is an assign, the pop2 writes nothing more
        Asm asm = new Asm("a.P", true).method("f", "(I)I", mv -> {
            mv.visitInsn(Opcodes.ICONST_5);
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            mv.visitMethodInsn(Opcodes.INVOKESTATIC, "a/P", "g", "(I)I", false);
            mv.visitInsn(Opcodes.POP2);
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            mv.visitInsn(Opcodes.IRETURN);
        }).method("g", "(I)I", mv -> {
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            mv.visitInsn(Opcodes.IRETURN);
        });
        BlockForm.Lifted m = (BlockForm.Lifted) BlockLift.of(BlockLift.closure(asm.classes(), asm.id("f", "(I)I")), asm.id("f", "(I)I"));
        assertEquals("0: t1 := call a.P#g(I)I(p0); return p0 -> exit\n", BlockLift.show(m));
        BlockLift.agreeWithCalls(asm.classes(), asm.id("f", "(I)I"), 50);
    }

    @Test
    void aPopThatAJumpTargetsIsNotPartOfTheCall() throws Exception {
        // g; goto L; ... L: pop: the pop starts a block, the result crosses the join through s0
        Asm asm = new Asm("a.P", true).method("f", "(I)I", mv -> {
            org.objectweb.asm.Label l = new org.objectweb.asm.Label();
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            mv.visitMethodInsn(Opcodes.INVOKESTATIC, "a/P", "g", "(I)I", false);
            mv.visitJumpInsn(Opcodes.GOTO, l);
            mv.visitLabel(l);
            mv.visitInsn(Opcodes.POP);
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            mv.visitInsn(Opcodes.IRETURN);
        }).method("g", "(I)I", mv -> {
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            mv.visitInsn(Opcodes.IRETURN);
        });
        BlockForm.Lifted m = (BlockForm.Lifted) BlockLift.of(BlockLift.closure(asm.classes(), asm.id("f", "(I)I")), asm.id("f", "(I)I"));
        assertEquals("0: t1 := call a.P#g(I)I(p0); s0 := t1 -> goto 1\n1: return p0 -> exit\n", BlockLift.show(m));
    }

    @Test
    void aPopThatStartsTheNextBlockIsNotPartOfACallThatFallsIntoIt() throws Exception {
        // 0 iconst_5; ifeq L with the 5 on the stack; the fall-through path pops it and calls g; L: pop. L is a leader that two paths reach, each
        // with one int on the stack, so the call is the last instruction of its block and the pop belongs to the next one.
        Asm asm = new Asm("a.P", true).method("f", "(I)I", mv -> {
            Label l = new Label();
            mv.visitInsn(Opcodes.ICONST_5);
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            mv.visitJumpInsn(Opcodes.IFEQ, l);
            mv.visitInsn(Opcodes.POP);
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            mv.visitMethodInsn(Opcodes.INVOKESTATIC, "a/P", "g", "(I)I", false);
            mv.visitLabel(l);
            mv.visitInsn(Opcodes.POP);
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            mv.visitInsn(Opcodes.IRETURN);
        }).method("g", "(I)I", mv -> {
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            mv.visitInsn(Opcodes.IRETURN);
        });
        BlockForm.Lifted m = (BlockForm.Lifted) BlockLift.of(BlockLift.closure(asm.classes(), asm.id("f", "(I)I")), asm.id("f", "(I)I"));
        // the call ends block 1 with its result held in s0, which the pop of block 2 drops: the pop is not the call's statement form
        assertEquals("0: s0 := 5 -> branch (p0 == 0) 2 1\n1: t1 := call a.P#g(I)I(p0); s0 := t1 -> goto 2\n2: return p0 -> exit\n", BlockLift.show(m));
        BlockLift.agreeWithCalls(asm.classes(), asm.id("f", "(I)I"), 50);
    }

    @Test
    void aPopAfterAnIntCallInTheSameBlockButNotNextToItIsL2sPop() throws Exception {
        // g; iload 0; swap; pop: the call is not followed by the pop
        Asm asm = new Asm("a.P", true).method("f", "(I)I", mv -> {
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            mv.visitMethodInsn(Opcodes.INVOKESTATIC, "a/P", "g", "(I)I", false);
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            mv.visitInsn(Opcodes.SWAP);
            mv.visitInsn(Opcodes.POP);
            mv.visitInsn(Opcodes.IRETURN);
        }).method("g", "(I)I", mv -> {
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            mv.visitInsn(Opcodes.IRETURN);
        });
        BlockForm.Lifted m = (BlockForm.Lifted) BlockLift.of(BlockLift.closure(asm.classes(), asm.id("f", "(I)I")), asm.id("f", "(I)I"));
        assertEquals("0: t1 := call a.P#g(I)I(p0); return p0 -> exit\n", BlockLift.show(m));
    }

    // ---- lines and names ----

    @Test
    void aCallStatementHasTheLineOfItsInstructionAndAnArgumentStoreTheLineOfTheCall() throws Exception {
        String source = """
                package p;
                public class L {
                    static int g(int x) { return x; }
                    public static int f(int a) {
                        g(a);
                        int b = g(a)
                            + g(a + 1);
                        return b;
                    }
                }
                """;
        Map<String, byte[]> c = Compile.java("p.L", source);
        BlockForm.Lifted m = (BlockForm.Lifted) BlockLift.of(BlockLift.closure(c, "p.L#f(I)I"), "p.L#f(I)I");
        List<Integer> lines = m.blocks().get(0).statements().stream().map(s -> s.line().orElse(-1)).toList();
        // g(a); t1 := g(a) at 6; t2 := g(a+1) at 7; b := t1 + t2 at 7, where javac puts the entry of the operator (L10: the last entry before the instruction)
        assertEquals(List.of(5, 6, 7, 7), lines.subList(0, 4), BlockLift.show(m));
    }

    // ---- what the verifier and the scan say first ----

    @Test
    void aCallInsideAMethodWithAnUnsupportedInstructionIsStillScannedForItsCallee() throws Exception {
        // the float is step 1, the call to something off the class path is step 4: both reasons, in the order of V-RSN-2
        Asm asm = new Asm("a.R", true).method("f", "(I)I", mv -> {
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            mv.visitMethodInsn(Opcodes.INVOKESTATIC, "java/lang/Math", "abs", "(I)I", false);
            mv.visitInsn(Opcodes.I2F);
            mv.visitInsn(Opcodes.F2I);
            mv.visitInsn(Opcodes.IRETURN);
        });
        BlockLift.expectReasons(asm.classes(), asm.id("f", "(I)I"), "UNKNOWN_EXTERNAL:java.lang.Math#abs(I)I@1", "FLOAT:i2f@4", "FLOAT:f2i@5");
    }
}
