package achates.ir;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertTrue;

import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.List;
import java.util.Optional;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/**
 * The rules of M2 on documents written by hand (section 10a, and the amended rows of section 10): the cases of the
 * table are in the corpus of the spec; these are the boundaries, the control-flow rules (what holds on every path)
 * and the structures the table cannot reach.
 */
@Tag("fast")
class ControlFlowTest {
    private static final String LOAD_A = DeepDocs.LOAD_A;
    private static final String LOAD_X = load("x");
    private static final String ZERO = DeepDocs.CONST_0;
    private static final String ONE = "{\"k\":\"const\",\"type\":\"I\",\"value\":\"1\"}";

    static String load(String name) {
        return "{\"k\":\"load\",\"place\":{\"k\":\"local\",\"name\":\"" + name + "\"}}";
    }

    static String ret(String value) {
        return "{\"k\":\"return\",\"value\":" + value + "}";
    }

    static String assign(String local, String value) {
        return "{\"k\":\"assign\",\"local\":\"" + local + "\",\"value\":" + value + "}";
    }

    static String cmp(String op, String l, String r) {
        return "{\"k\":\"cmp\",\"op\":\"" + op + "\",\"left\":" + l + ",\"right\":" + r + "}";
    }

    static String iff(String cond, String then, String els) {
        return "{\"k\":\"if\",\"cond\":" + cond + ",\"then\":[" + then + "],\"else\":[" + els + "]}";
    }

    static String loop(int id, String... body) {
        return "{\"k\":\"loop\",\"id\":" + id + ",\"body\":[" + String.join(",", body) + "]}";
    }

    static String block(int id, String... body) {
        return "{\"k\":\"block\",\"id\":" + id + ",\"body\":[" + String.join(",", body) + "]}";
    }

    static String brk(int t) {
        return "{\"k\":\"break\",\"target\":" + t + "}";
    }

    static String cont(int t) {
        return "{\"k\":\"continue\",\"target\":" + t + "}";
    }

    static String outlined(int n) {
        return "{\"k\":\"outlined\",\"outline\":" + n + "}";
    }

    static String sw(String selector, String cases, String dflt) {
        return "{\"k\":\"switch\",\"selector\":" + selector + ",\"cases\":[" + cases + "],\"default\":[" + dflt + "]}";
    }

    static String kase(String keys, String... body) {
        return "{\"keys\":[" + keys + "],\"body\":[" + String.join(",", body) + "]}";
    }

    static String param(String name, String type) {
        return "{\"name\":\"" + name + "\",\"type\":\"" + type + "\",\"nullable\":false,\"unsigned\":false}";
    }

    static String locals(String... names) {
        List<String> l = new ArrayList<>();
        for (String n : names) {
            l.add("{\"name\":\"" + n + "\",\"type\":\"I\"}");
        }
        return "[" + String.join(",", l) + "]";
    }

    /** {@code p.A#f(I)I} with the parameter {@code a}, the locals, the body and the outlines (the member is absent when empty). */
    static String method(String locals, String body, String... outlines) {
        return methodOf("p.A#f(I)I", "[" + param("a", "I") + "]", "I", locals, body, outlines);
    }

    static String methodOf(String id, String params, String ret, String locals, String body, String... outlines) {
        String out = outlines.length == 0 ? "" : ",\"outlines\":[" + String.join(",", outlines) + "]";
        return "{\"id\":\"" + id + "\",\"compiler\":\"javac\",\"params\":" + params + ",\"ret\":{\"type\":\"" + ret
                + "\",\"nullable\":false,\"unsigned\":false},\"locals\":" + locals + ",\"body\":[" + body + "]" + out + "}";
    }

    static String outline(int id, String... body) {
        return "{\"id\":" + id + ",\"body\":[" + String.join(",", body) + "]}";
    }

    static String doc(String... methods) {
        return "{\"schema\":\"achates-ir/0.1\",\"methods\":[" + String.join(",", methods) + "]}\n";
    }

    static List<IrError> validate(String text) {
        return IrValidator.validate(text.getBytes(StandardCharsets.UTF_8));
    }

    static List<String> rules(String text) {
        return validate(text).stream().map(IrError::rule).distinct().sorted().toList();
    }

    static void valid(String text) {
        assertEquals(List.of(), validate(text));
        // and the reader and the writer agree with the validator
        try {
            Ir.Document d = IrReader.read(text.getBytes(StandardCharsets.UTF_8));
            assertEquals(d, IrReader.read(IrWriter.write(d)));
            assertEquals(List.of(), IrValidator.validate(IrWriter.write(d)));
        } catch (IrException e) {
            throw new AssertionError(e.errors().toString());
        }
    }

    static void invalid(String text, String rule) {
        assertTrue(rules(text).contains(rule), rule + " expected, got " + validate(text));
    }

    // ---- the model ----

    @Test
    void aBodyWithOnlyM1StatementsIsReadAsBody() throws Exception {
        Ir.Lifted m = (Ir.Lifted) IrReader.read(DeepDocs.returning(LOAD_A).getBytes(StandardCharsets.UTF_8)).methods().get(0);
        assertEquals(1, m.body().size());
        assertEquals(m.code(), m.body());
        assertEquals(List.of(), m.outlines());
    }

    @Test
    void bodyFailsLoudlyOnAMethodWithControlFlow() throws Exception {
        Ir.Lifted m = (Ir.Lifted) IrReader.read(doc(method(locals(), iff(cmp("icmpeq", LOAD_A, ZERO), ret(ONE), "") + "," + ret(LOAD_A))).getBytes(StandardCharsets.UTF_8)).methods().get(0);
        IllegalStateException e = assertThrows(IllegalStateException.class, m::body);
        assertTrue(e.getMessage().contains("code()"), e.getMessage());
        Ir.Lifted o = (Ir.Lifted) IrReader.read(doc(method(locals(), outlined(0), outline(0, ret(LOAD_A)))).getBytes(StandardCharsets.UTF_8)).methods().get(0);
        assertThrows(IllegalStateException.class, o::body);
    }

    @Test
    void negateIsAnInvolutionAndTheOpposite() {
        for (Ir.CmpOp op : Ir.CmpOp.values()) {
            assertEquals(op, op.negate().negate());
            assertTrue(op != op.negate());
        }
        assertEquals(Ir.CmpOp.icmpge, Ir.CmpOp.icmplt.negate());
        assertEquals(Ir.CmpOp.icmple, Ir.CmpOp.icmpgt.negate());
        assertEquals(Ir.CmpOp.icmpne, Ir.CmpOp.icmpeq.negate());
    }

    @Test
    void everyNodeKindWritesAndReadsBack() throws Exception {
        Ir.Expr a = new Ir.Load(new Ir.LocalPlace("a"));
        Ir.Expr one = new Ir.Const(Ir.Type.I, "1");
        Ir.Call g = new Ir.Call("p.A#g(I)I", List.of(a));
        List<Ir.Code> body = List.of(
                new Ir.AssignCall("t", g, Optional.of(3)),
                new Ir.CallStmt(g, Optional.of(4)),
                new Ir.CallStmt(g, Optional.empty()),
                new Ir.Block(0, List.of(
                        new Ir.Loop(1, List.of(
                                new Ir.If(new Ir.Cmp(Ir.CmpOp.icmpge, a, one), List.of(new Ir.Break(1)), List.of(), Optional.of(5)),
                                new Ir.Switch(a, List.of(new Ir.Case(List.of(-5, 0, 7), List.of(new Ir.Break(0)))), List.of(new Ir.Continue(1)), Optional.empty()))),
                        new Ir.Outlined(0))),
                new Ir.Return(a, Optional.empty()));
        Ir.Lifted f = new Ir.Lifted("p.A#f(I)I", Ir.Compiler.javac, List.of(new Ir.Param("a", Ir.Type.I, false, false)),
                new Ir.Ret(Ir.Type.I, false, false), List.of(new Ir.Local("t", Ir.Type.I)), body, List.of(new Ir.Outline(0, List.of(new Ir.Return(a, Optional.empty())))));
        Ir.Lifted g2 = new Ir.Lifted("p.A#g(I)I", Ir.Compiler.javac, List.of(new Ir.Param("a", Ir.Type.I, false, false)),
                new Ir.Ret(Ir.Type.I, false, false), List.of(), List.of(new Ir.Return(a, Optional.empty())));
        Ir.Document d = new Ir.Document(List.of(f, g2));
        byte[] bytes = IrWriter.write(d);
        assertEquals(List.of(), IrValidator.validate(bytes), new String(bytes, StandardCharsets.UTF_8));
        assertEquals(d, IrReader.read(bytes));
        assertEquals(new String(bytes, StandardCharsets.UTF_8), IrWriter.text(IrReader.read(bytes)));
    }

    // ---- depth (3.4) and nesting (3.5) ----

    @Test
    void theDepthOfACmpASelectorAndACall() {
        String c64 = DeepDocs.ifNest(1, cmp("icmpeq", DeepDocs.negs(63, LOAD_A), ZERO));
        String c65 = DeepDocs.ifNest(1, cmp("icmpeq", DeepDocs.negs(64, LOAD_A), ZERO));
        valid(c64);
        assertEquals(List.of("V-SYN-4"), rules(c65));
        valid(DeepDocs.switching(DeepDocs.negs(64, LOAD_A)));
        assertEquals(List.of("V-SYN-4"), rules(DeepDocs.switching(DeepDocs.negs(65, LOAD_A))));
        // the call counts one level: an argument of depth 63 is the most
        valid(DeepDocs.calling(DeepDocs.negs(63, LOAD_A)));
        assertEquals(List.of("V-SYN-4"), rules(DeepDocs.calling(DeepDocs.negs(64, LOAD_A))));
        // in the value of an assign too
        String callValue = "{\"k\":\"call\",\"target\":\"p.A#g(I)I\",\"args\":[" + DeepDocs.negs(64, LOAD_A) + "]}";
        String two = doc(method(locals("t"), assign("t", callValue) + "," + ret(load("t"))), methodOf("p.A#g(I)I", "[" + param("a", "I") + "]", "I", locals(), ret(LOAD_A)));
        assertEquals(List.of("V-SYN-4"), rules(two));
        assertEquals("/methods/0/body/0/value", validate(two).get(0).pointer());
    }

    @Test
    void thirtyTwoLevelsAreValidAndThirtyThreeAreNot() {
        valid(DeepDocs.nest(31, false, false));
        valid(DeepDocs.nest(31, true, false));
        assertEquals(List.of("V-NEST-1"), rules(DeepDocs.nest(32, false, true)));
        assertEquals(List.of("V-NEST-1"), rules(DeepDocs.nest(32, true, true)));
        // one error for the nest, at the statement of level 33
        List<IrError> errors = validate(DeepDocs.nest(40, false, true));
        assertEquals(1, errors.size(), errors.toString());
        assertEquals("/methods/0/body/0" + "/then/0".repeat(32), errors.get(0).pointer());
    }

    @Test
    void aSwitchCaseCountsAsALevel() {
        String inner = ret(LOAD_A);
        for (int i = 0; i < 31; i++) {
            inner = sw(LOAD_A, kase("\"1\"", inner), ret(ZERO));
        }
        valid(doc(method(locals(), inner)));
        String tooDeep = sw(LOAD_A, kase("\"1\"", inner), ret(ZERO));
        assertEquals(List.of("V-NEST-1"), rules(doc(method(locals(), tooDeep))));
    }

    @Test
    void theDeepestValidDocumentNests197Levels() throws Exception {
        // 3.5: 32 levels of switch cases (4 levels of JSON each), a call whose argument is 63 deep, in an outline
        Ir.Expr deepArg = new Ir.Load(new Ir.LocalPlace("a"));
        for (int i = 0; i < 62; i++) {
            deepArg = new Ir.Unop(Ir.UnOp.ineg, deepArg);
        }
        Ir.Code inner = new Ir.AssignCall("t", new Ir.Call("p.A#g(I)I", List.of(deepArg)), Optional.empty());
        List<Ir.Code> tail = List.of(inner, new Ir.Return(new Ir.Load(new Ir.LocalPlace("a")), Optional.empty()));
        // the call is statement of level 32; the 31 outer levels are switches whose first case holds the next level
        List<Ir.Code> level = tail;
        for (int i = 0; i < 31; i++) {
            Ir.Code s = new Ir.Switch(new Ir.Load(new Ir.LocalPlace("a")), List.of(new Ir.Case(List.of(1), level)), List.of(new Ir.Return(new Ir.Const(Ir.Type.I, "0"), Optional.empty())), Optional.empty());
            level = List.of(s);
        }
        Ir.Param p = new Ir.Param("a", Ir.Type.I, false, false);
        Ir.Lifted f = new Ir.Lifted("p.A#f(I)I", Ir.Compiler.javac, List.of(p), new Ir.Ret(Ir.Type.I, false, false), List.of(new Ir.Local("t", Ir.Type.I)),
                List.of(new Ir.Outlined(0)), List.of(new Ir.Outline(0, level)));
        Ir.Lifted g = new Ir.Lifted("p.A#g(I)I", Ir.Compiler.javac, List.of(p), new Ir.Ret(Ir.Type.I, false, false), List.of(),
                List.of(new Ir.Return(new Ir.Load(new Ir.LocalPlace("a")), Optional.empty())));
        byte[] bytes = IrWriter.write(new Ir.Document(List.of(f, g)));
        assertEquals(List.of(), IrValidator.validate(bytes));
        int deepest = nesting(new String(bytes, StandardCharsets.UTF_8));
        assertEquals(197, deepest);
        assertTrue(deepest < JsonTree.MAX_NESTING);
    }

    /** The deepest nesting of objects and arrays in a JSON text without strings that hold brackets. */
    private static int nesting(String text) {
        int depth = 0;
        int max = 0;
        boolean inString = false;
        for (int i = 0; i < text.length(); i++) {
            char c = text.charAt(i);
            if (c == '"' && (i == 0 || text.charAt(i - 1) != '\\')) {
                inString = !inString;
            } else if (!inString && (c == '{' || c == '[')) {
                max = Math.max(max, ++depth);
            } else if (!inString && (c == '}' || c == ']')) {
                depth--;
            }
        }
        return max;
    }

    // ---- outlines (3.5, V-OUT-1) ----

    @Test
    void aChainOfOutlinesIsValidAtAnyLength() {
        for (int n : new int[] {1, 50, 3000}) {
            String[] outlines = new String[n];
            for (int i = 0; i < n; i++) {
                outlines[i] = outline(i, i + 1 < n ? outlined(i + 1) : ret(LOAD_A));
            }
            valid(doc(method(locals(), outlined(0), outlines)));
        }
    }

    /** Outline ids are 0 to 65535 (V-SYN-3), so a chain of outlines is at most 65,536 long; the validator follows all of it. */
    @Test
    void theLongestChainOfOutlinesIsFollowed() {
        int n = 65_536;
        String[] outlines = new String[n];
        for (int i = 0; i < n; i++) {
            outlines[i] = outline(i, i + 1 < n ? outlined(i + 1) : ret(LOAD_A));
        }
        assertEquals(List.of(), validate(doc(method(locals(), outlined(0), outlines))));
        // one more has the id 65536: V-SYN-3 (and what follows from it)
        String[] more = java.util.Arrays.copyOf(outlines, n + 1);
        more[n - 1] = outline(n - 1, outlined(n));
        more[n] = outline(n, ret(LOAD_A));
        invalid(doc(method(locals(), outlined(0), more)), "V-SYN-3");
    }

    @Test
    void anOutlineHasExactlyOneOutlinedStatement() {
        invalid(doc(method(locals(), iff(cmp("icmpeq", LOAD_A, ZERO), outlined(0), "") + "," + outlined(0), outline(0, ret(LOAD_A)))), "V-OUT-1");
        invalid(doc(method(locals(), ret(LOAD_A), outline(0, ret(LOAD_A)))), "V-OUT-1");
        invalid(doc(method(locals(), outlined(3), outline(0, ret(LOAD_A)))), "V-OUT-1");
    }

    @Test
    void anOutlineThatBodyDoesNotReachIsRefused() {
        // outline 0 runs outline 1 and outline 1 runs outline 0: each has one outlined statement, none is in body
        invalid(doc(method(locals(), ret(LOAD_A), outline(0, outlined(1)), outline(1, outlined(0)))), "V-OUT-1");
        // a loop through one outline
        invalid(doc(method(locals(), outlined(0), outline(0, outlined(0)))), "V-OUT-1");
    }

    @Test
    void anOutlineOfTheWrongShape() {
        invalid(doc(method(locals(), outlined(0), "{\"id\":0,\"body\":[]}")), "V-OUT-1");
        invalid(doc(method(locals(), ret(LOAD_A)).replace("]}", "],\"outlines\":[]}")), "V-OUT-1");
    }

    // ---- what holds on every path (V-USE-2, V-BODY-1, V-LBL-2) ----

    private static final String COND = cmp("icmpgt", LOAD_A, ZERO);

    @Test
    void anAssignmentInOneArmDoesNotReachTheJoin() {
        String one = assign("x", ONE);
        invalid(doc(method(locals("x"), iff(COND, one, "") + "," + ret(LOAD_X))), "V-USE-2");
        valid(doc(method(locals("x"), iff(COND, one, assign("x", ZERO)) + "," + ret(LOAD_X))));
        // the other arm leaves the method
        valid(doc(method(locals("x"), iff(COND, one, ret(ZERO)) + "," + ret(LOAD_X))));
    }

    @Test
    void aSwitchJoinsAllItsArms() {
        String cases = kase("\"1\"", assign("x", ONE)) + "," + kase("\"2\"", assign("x", ZERO));
        valid(doc(method(locals("x"), sw(LOAD_A, cases, assign("x", ONE)) + "," + ret(LOAD_X))));
        invalid(doc(method(locals("x"), sw(LOAD_A, cases, "") + "," + ret(LOAD_X))), "V-USE-2");
        invalid(doc(method(locals("x"), sw(LOAD_A, kase("\"1\"", assign("x", ONE)) + "," + kase("\"2\"", ""), assign("x", ONE)) + "," + ret(LOAD_X))), "V-USE-2");
    }

    @Test
    void aBreakHandsOverTheSetBeforeIt() {
        // x is assigned before the break that leaves the loop: assigned after it
        valid(doc(method(locals("x"), loop(0, assign("x", ONE), iff(COND, brk(0), "")) + "," + ret(LOAD_X))));
        // a break before the assignment: not assigned after
        invalid(doc(method(locals("x"), loop(0, iff(COND, brk(0), ""), assign("x", ONE)) + "," + ret(LOAD_X))), "V-USE-2");
        // a block: the set after is the meet of the end of the body and the breaks
        invalid(doc(method(locals("x"), block(0, iff(COND, brk(0), ""), assign("x", ONE)) + "," + ret(LOAD_X))), "V-USE-2");
        valid(doc(method(locals("x"), block(0, assign("x", ONE), iff(COND, brk(0), ""), assign("x", ZERO)) + "," + ret(LOAD_X))));
    }

    @Test
    void aLoopWithoutABreakNeverCompletesAndNothingMayFollow() {
        invalid(doc(method(locals(), loop(0, iff(COND, ret(ONE), "")) + "," + ret(LOAD_A))), "V-BODY-1");
        valid(doc(method(locals(), loop(0, iff(COND, ret(ONE), "")))));
        // the loop that a break leaves can be followed
        valid(doc(method(locals(), loop(0, iff(COND, brk(0), "")) + "," + ret(LOAD_A))));
    }

    @Test
    void aBodyThatCanCompleteIsRefused() {
        invalid(doc(method(locals("x"), assign("x", ONE))), "V-BODY-1");
        invalid(doc(method(locals(), iff(COND, ret(ONE), ""))), "V-BODY-1");
        invalid(doc(method(locals(), block(0, ret(ONE)) + "," + ret(ZERO))), "V-BODY-1");
        valid(doc(method(locals(), block(0, iff(COND, brk(0), ret(ONE))) + "," + ret(ZERO))));
    }

    @Test
    void labelsAreInScopeOnlyWhereTheyEnclose() {
        invalid(doc(method(locals(), block(0, ret(ONE)) + "," + loop(1, brk(0)))), "V-LBL-2");
        invalid(doc(method(locals(), loop(0, iff(COND, cont(1), ""), brk(0)))), "V-LBL-2");
        invalid(doc(method(locals(), block(0, cont(0)))), "V-LBL-2");
        valid(doc(method(locals(), loop(0, loop(1, iff(COND, cont(0), ""), brk(1)), brk(0)) + "," + ret(LOAD_A))));
    }

    @Test
    void anOutlinedStatementEnclosesTheBodyOfItsOutline() {
        // the break in the outline names the loop that holds the outlined statement
        valid(doc(method(locals(), loop(0, outlined(0)) + "," + ret(LOAD_A), outline(0, iff(COND, brk(0), cont(0))))));
        // and an outline cannot name a label of another place
        invalid(doc(method(locals(), loop(0, brk(0)) + "," + outlined(0), outline(0, brk(0)))), "V-LBL-2");
    }

    @Test
    void anAssignmentInAnOutlineIsOnTheOutlinedPath() {
        valid(doc(method(locals("x"), outlined(0) + "," + ret(LOAD_X), outline(0, assign("x", ONE)))));
        invalid(doc(method(locals("x"), iff(COND, outlined(0), "") + "," + ret(LOAD_X), outline(0, assign("x", ONE)))), "V-USE-2");
    }

    @Test
    void labelIdsAreNumberedBodyThenOutlines() {
        valid(doc(method(locals(), block(0, outlined(0), brk(0)) + "," + loop(1, brk(1)) + "," + ret(LOAD_A), outline(0, loop(2, brk(2))))));
        invalid(doc(method(locals(), loop(1, brk(1)) + "," + ret(LOAD_A))), "V-LBL-1");
        invalid(doc(method(locals(), loop(0, brk(0)) + "," + loop(0, brk(0)) + "," + ret(LOAD_A))), "V-LBL-1");
    }

    // ---- V-DIV-1 across arrays ----

    private static final String Q = "{\"k\":\"binop\",\"op\":\"idiv\",\"left\":" + LOAD_A + ",\"right\":" + load("b") + "}";
    private static final String CHECK_B = "{\"k\":\"check.divisor\",\"divisor\":" + load("b") + "}";

    private static String two(String body, String... outlines) {
        return doc(methodOf("p.A#f(II)I", "[" + param("a", "I") + "," + param("b", "I") + "]", "I", body.contains("\"local\":\"x\"") ? locals("x") : locals(), body, outlines));
    }

    @Test
    void theCheckIsAnEarlierStatementOfTheSameArray() {
        valid(two(CHECK_B + "," + assign("x", Q) + "," + ret(LOAD_X)));
        // a check in the enclosing array does not guard the nested one
        invalid(two(CHECK_B + "," + iff(COND, assign("x", Q), assign("x", ZERO)) + "," + ret(LOAD_X)), "V-DIV-1");
        valid(two(iff(COND, CHECK_B + "," + assign("x", Q), assign("x", ZERO)) + "," + ret(LOAD_X)));
    }

    @Test
    void aStatementThatHoldsAnAssignmentOfTheDivisorBreaksTheGuard() {
        String setB = "{\"k\":\"assign\",\"local\":\"b\",\"value\":" + ZERO + "}";
        invalid(two(CHECK_B + "," + iff(COND, setB, "") + "," + assign("x", Q) + "," + ret(LOAD_X)), "V-DIV-1");
        invalid(two(CHECK_B + "," + outlined(0) + "," + assign("x", Q) + "," + ret(LOAD_X), outline(0, setB)), "V-DIV-1");
        valid(two(CHECK_B + "," + iff(COND, assign("x", ZERO), "") + "," + assign("x", Q) + "," + ret(LOAD_X)));
    }

    @Test
    void aDivisionInAConditionNeedsTheCheckBeforeTheIf() {
        String cond = cmp("icmpgt", Q, ZERO);
        valid(two(CHECK_B + "," + iff(cond, ret(ONE), "") + "," + ret(ZERO)));
        invalid(two(iff(cond, ret(ONE), "") + "," + ret(ZERO)), "V-DIV-1");
        invalid(two(sw(Q, "", ret(ZERO))), "V-DIV-1");
    }

    // ---- Z parameters under control flow, calls, conditions ----

    @Test
    void theCopiesOfZParametersComeFirstAndOnlyThere() {
        String zp = "[" + param("p", "Z") + "," + param("a", "I") + "]";
        String copy = "{\"k\":\"assign\",\"local\":\"p_1\",\"value\":{\"k\":\"conv\",\"op\":\"ofBool\",\"arg\":" + load("p") + "}}";
        String test = iff(cmp("icmpeq", load("p_1"), ZERO), ret(LOAD_A), "");
        valid(doc(methodOf("p.A#f(ZI)I", zp, "I", locals("p_1"), copy + "," + test + "," + ret(ZERO))));
        // the copy after an if is not the first statement
        invalid(doc(methodOf("p.A#f(ZI)I", zp, "I", locals("p_1"), test + "," + copy + "," + ret(ZERO))), "V-BOOL-1");
        // a load of p in a branch
        invalid(doc(methodOf("p.A#f(ZI)I", zp, "I", locals("p_1"), copy + "," + iff(cmp("icmpeq", load("p"), ZERO), ret(LOAD_A), "") + "," + ret(ZERO))), "V-BOOL-1");
    }

    @Test
    void aBooleanMethodReturnsToBoolInEveryReturn() {
        String toBool = "{\"k\":\"conv\",\"op\":\"toBool\",\"arg\":" + ONE + "}";
        String id = "p.A#f(I)Z";
        valid(doc(methodOf(id, "[" + param("a", "I") + "]", "Z", locals(), iff(COND, ret(toBool), "") + "," + ret(toBool))));
        invalid(doc(methodOf(id, "[" + param("a", "I") + "]", "Z", locals(), iff(COND, ret(ONE), "") + "," + ret(toBool))), "V-RET-1");
        invalid(doc(methodOf(id, "[" + param("a", "I") + "]", "Z", locals(), iff(COND, assign("x", toBool), "") + "," + ret(toBool))), "V-BOOL-1");
    }

    @Test
    void aCmpIsOnlyAConditionAndACallIsNotAnExpression() {
        String cmpAsValue = cmp("icmpeq", LOAD_A, ZERO);
        invalid(doc(method(locals(), ret(cmpAsValue))), "V-KIND-1");
        String callAsOperand = "{\"k\":\"binop\",\"op\":\"iadd\",\"left\":{\"k\":\"call\",\"target\":\"p.A#f(I)I\",\"args\":[" + LOAD_A + "]},\"right\":" + ONE + "}";
        invalid(doc(method(locals(), ret(callAsOperand))), "V-KIND-1");
        invalid(doc(method(locals(), "{\"k\":\"if\",\"cond\":" + LOAD_A + ",\"then\":[],\"else\":[]}," + ret(ZERO))), "V-KIND-1");
    }

    @Test
    void recursionIsValid() {
        String callF = "{\"k\":\"call\",\"target\":\"p.A#f(I)I\",\"args\":[" + LOAD_A + "]}";
        valid(doc(method(locals("x"), iff(COND, assign("x", callF) + "," + ret(LOAD_X), ret(ZERO)))));
    }

    @Test
    void aCallToARefusedMethodIsV_CALL_2() {
        String refused = "{\"id\":\"p.A#g(I)I\",\"compiler\":\"javac\",\"refused\":[{\"code\":\"UNSUPPORTED_INSN\",\"detail\":\"jsr\",\"at\":0}]}";
        String callG = "{\"k\":\"call\",\"target\":\"p.A#g(I)I\",\"args\":[" + LOAD_A + "]}";
        invalid(doc(method(locals("x"), assign("x", callG) + "," + ret(LOAD_X)), refused), "V-CALL-2");
    }

    @Test
    void aSwitchWithNegativeAndExtremeKeys() {
        String cases = kase("\"-2147483648\"", ret(ONE)) + "," + kase("\"-1\",\"0\"", ret(ZERO)) + "," + kase("\"2147483647\"", ret(ONE));
        valid(doc(method(locals(), sw(LOAD_A, cases, ret(ZERO)))));
        // as signed integers: -1 is less than 0 and 10 is greater than 9
        invalid(doc(method(locals(), sw(LOAD_A, kase("\"0\"", ret(ONE)) + "," + kase("\"-1\"", ret(ZERO)), ret(ZERO)))), "V-SWITCH-1");
        invalid(doc(method(locals(), sw(LOAD_A, kase("\"10\",\"9\"", ret(ONE)), ret(ZERO)))), "V-SWITCH-1");
        valid(doc(method(locals(), sw(LOAD_A, kase("\"9\",\"10\"", ret(ONE)), ret(ZERO)))));
    }

    @Test
    void reasonsOfM2() {
        String ok = "[{\"code\":\"UNKNOWN_EXTERNAL\",\"detail\":\"java.lang.Math#abs(I)I\",\"at\":3,\"line\":4},{\"code\":\"IRREDUCIBLE_CFG\",\"at\":9}]";
        String m = "{\"id\":\"p.A#g(I)I\",\"compiler\":\"javac\",\"refused\":" + ok + "}";
        valid(doc(m));
        invalid(doc(m.replace("\"at\":9", "\"line\":9")), "V-RSN-4");
        invalid(doc(m.replace("\"detail\":\"java.lang.Math#abs(I)I\"", "\"detail\":\"abs\"")), "V-RSN-4");
        invalid(doc(m.replace("{\"code\":\"IRREDUCIBLE_CFG\"", "{\"code\":\"IRREDUCIBLE_CFG\",\"detail\":\"x\"")), "V-RSN-3");
        invalid(doc(m.replace("\"at\":3,", "")), "V-RSN-4");
    }
}
