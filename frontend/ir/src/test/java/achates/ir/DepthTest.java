package achates.ir;

import static org.junit.jupiter.api.Assertions.assertDoesNotThrow;
import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertNotNull;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertTimeoutPreemptively;
import static org.junit.jupiter.api.Assertions.assertTrue;

import java.nio.charset.StandardCharsets;
import java.time.Duration;
import java.util.ArrayList;
import java.util.List;
import java.util.Optional;
import java.util.concurrent.atomic.AtomicReference;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/**
 * The depth rule V-SYN-4 (decision "IR expression depth"): an expression is at most 64 deep, a text nests at most 256
 * levels, and neither the reader, the validator nor the writer overflows the stack on any input. These cases are
 * written by hand (like the byte-level cases of V-SYN-1), so they hold whether or not the spec's table has the row.
 */
@Tag("fast")
class DepthTest {
    private static List<IrError> validate(String text) {
        return IrValidator.validate(text.getBytes(StandardCharsets.UTF_8));
    }

    private static void assertValid(String text) {
        assertEquals(List.of(), validate(text));
    }

    /** The one error, which must be {@code rule} at {@code pointer} in method {@code method}. */
    private static void assertOnly(List<IrError> errors, String rule, String method, String pointer) {
        assertEquals(1, errors.size(), errors.toString());
        assertEquals(rule, errors.get(0).rule());
        assertEquals(method, errors.get(0).method());
        assertEquals(pointer, errors.get(0).pointer());
    }

    private static final String M = "p.A#f(I)I";

    @Test
    void theBoundIsSixtyFour() {
        assertEquals(64, Ir.MAX_EXPR_DEPTH);
        assertEquals(256, JsonTree.MAX_NESTING);
    }

    @Test
    void returnAtTheBound() {
        assertValid(DeepDocs.returning(DeepDocs.negs(64, DeepDocs.LOAD_A)));
        assertOnly(validate(DeepDocs.returning(DeepDocs.negs(65, DeepDocs.LOAD_A))), "V-SYN-4", M, "/methods/0/body/0/value");
    }

    @Test
    void assignAtTheBound() {
        assertValid(DeepDocs.assigning(DeepDocs.negs(64, DeepDocs.LOAD_A)));
        assertOnly(validate(DeepDocs.assigning(DeepDocs.negs(65, DeepDocs.LOAD_A))), "V-SYN-4", M, "/methods/0/body/0/value");
    }

    @Test
    void divisorAtTheBound() {
        assertValid(DeepDocs.checking(DeepDocs.negs(64, DeepDocs.LOAD_A)));
        assertOnly(validate(DeepDocs.checking(DeepDocs.negs(65, DeepDocs.LOAD_A))), "V-SYN-4", M, "/methods/0/body/0/divisor");
    }

    @Test
    void onTheLeftAndOnTheRightOfABinop() {
        // the binop counts 1, its deeper operand 63 or 64
        assertValid(DeepDocs.returning(DeepDocs.add(DeepDocs.negs(63, DeepDocs.LOAD_A), DeepDocs.LOAD_A)));
        assertValid(DeepDocs.returning(DeepDocs.add(DeepDocs.LOAD_A, DeepDocs.negs(63, DeepDocs.LOAD_A))));
        assertOnly(validate(DeepDocs.returning(DeepDocs.add(DeepDocs.negs(64, DeepDocs.LOAD_A), DeepDocs.LOAD_A))), "V-SYN-4", M, "/methods/0/body/0/value");
        assertOnly(validate(DeepDocs.returning(DeepDocs.add(DeepDocs.LOAD_A, DeepDocs.negs(64, DeepDocs.LOAD_A)))), "V-SYN-4", M, "/methods/0/body/0/value");
        // a left-nested sum a + a + ... + a with 64 and 65 levels of binop and the load below: 65 and 66 deep
        assertValid(DeepDocs.returning(sum(63)));
        assertOnly(validate(DeepDocs.returning(sum(64))), "V-SYN-4", M, "/methods/0/body/0/value");
    }

    /** {@code a + a + ... + a} with {@code terms} binops, left nested: depth terms + 1. */
    private static String sum(int terms) {
        String e = DeepDocs.LOAD_A;
        for (int i = 0; i < terms; i++) {
            e = DeepDocs.add(e, DeepDocs.LOAD_A);
        }
        return e;
    }

    @Test
    void aChainOfConversions() {
        // 63 conversions around a load: depth 64, type J
        assertValid(DeepDocs.document("J", "[]", DeepDocs.ret(DeepDocs.convs(63, DeepDocs.LOAD_A))).replace("p.A#f(I)I", "p.A#f(I)J"));
        // 64: depth 65, type I
        assertOnly(validate(DeepDocs.returning(DeepDocs.convs(64, DeepDocs.LOAD_A))), "V-SYN-4", M, "/methods/0/body/0/value");
    }

    @Test
    void everyTooDeepMemberIsReportedOnce() {
        String deep = DeepDocs.negs(65, DeepDocs.LOAD_A);
        String text = DeepDocs.document("I", "[{\"name\":\"t\",\"type\":\"I\"}]",
                "{\"k\":\"assign\",\"local\":\"t\",\"value\":" + deep + "}",
                "{\"k\":\"check.divisor\",\"divisor\":" + deep + "}",
                DeepDocs.ret(deep));
        List<IrError> errors = validate(text);
        assertEquals(List.of("/methods/0/body/0/value", "/methods/0/body/1/divisor", "/methods/0/body/2/value"), errors.stream().map(IrError::pointer).toList());
        assertTrue(errors.stream().allMatch(e -> e.rule().equals("V-SYN-4")), errors.toString());
    }

    @Test
    void theErrorHasTheShapeOfTheOthers() {
        IrError e = validate(DeepDocs.returning(DeepDocs.negs(65, DeepDocs.LOAD_A))).get(0);
        assertTrue(e.toString().startsWith("V-SYN-4 p.A#f(I)I /methods/0/body/0/value: "), e.toString());
    }

    // ---- nesting of the text ----

    /** A text that nests exactly {@code levels} levels, in a return whose value is a chain of {@code ineg} around a constant. */
    private static String nestingExactly(int levels) {
        // document 1, methods 2, method 3, body 4, statement 5, then one level per expression node (a const has no more)
        return DeepDocs.returning(DeepDocs.negs(levels - 5, DeepDocs.CONST_0));
    }

    @Test
    void exactly256LevelsAreReadAndJudgedByTheOtherRules() {
        String text = nestingExactly(256);
        assertOnly(validate(text), "V-SYN-4", M, "/methods/0/body/0/value");
        // with another fault in the same text: both are reported
        String withFault = text.replace("\"value\":{\"k\":\"unop\"", "\"line\":0,\"value\":{\"k\":\"unop\"");
        List<IrError> errors = validate(withFault);
        assertEquals(List.of("V-SYN-3", "V-SYN-4"), errors.stream().map(IrError::rule).sorted().toList(), errors.toString());
        assertTrue(errors.stream().allMatch(e -> e.method().equals(M)), errors.toString());
    }

    @Test
    void levels257AreRefusedAlone() {
        assertOnly(validate(nestingExactly(257)), "V-SYN-4", "-", "");
        assertOnly(validate(DeepDocs.nestedArrays(257)), "V-SYN-4", "-", "");
        assertEquals(List.of(), validate(DeepDocs.nestedArrays(1)).stream().filter(e -> e.rule().equals("V-SYN-4")).toList());
        assertOnly(validate(DeepDocs.nestedArrays(256)), "V-SYN-2", "-", "");
    }

    @Test
    void theReaderReportsItToo() {
        IrException e = assertThrows(IrException.class, () -> IrReader.read(nestingExactly(257).getBytes(StandardCharsets.UTF_8)));
        assertOnly(e.errors(), "V-SYN-4", "-", "");
        IrException f = assertThrows(IrException.class, () -> IrReader.read(DeepDocs.returning(DeepDocs.negs(65, DeepDocs.LOAD_A)).getBytes(StandardCharsets.UTF_8)));
        assertEquals("V-SYN-4", f.errors().get(0).rule());
    }

    @Test
    void aSyntaxErrorBeforeTheDepthIsV_SYN_1() {
        assertOnly(validate("[[[[[ x"), "V-SYN-1", "-", "");
        assertOnly(validate("[".repeat(300) + " x"), "V-SYN-4", "-", "");
    }

    @Test
    void anOpenNestOfAHundredThousandIsRefusedInLinearTime() {
        for (String open : List.of("[", "{\"a\":", "[{\"a\":")) {
            for (int n : new int[] {100_000, 1_000_000}) {
                String text = open.repeat(n);
                byte[] bytes = text.getBytes(StandardCharsets.UTF_8);
                assertTimeoutPreemptively(Duration.ofSeconds(10), () -> {
                    assertOnly(IrValidator.validate(bytes), "V-SYN-4", "-", "");
                    IrException e = assertThrows(IrException.class, () -> IrReader.read(bytes));
                    assertEquals("V-SYN-4", e.errors().get(0).rule());
                });
            }
        }
    }

    @Test
    void theValidatorOfATreeChecksTheNestingToo() {
        // a JsonTree.Node built in memory, deeper than any text the reader lets through
        JsonTree.Node n = new JsonTree.Arr(List.of());
        for (int i = 0; i < 100_000; i++) {
            n = new JsonTree.Arr(List.of(n));
        }
        assertOnly(IrValidator.validate(n), "V-SYN-4", "-", "");
        assertTrue(JsonTree.nestsDeeperThanAllowed(n));
    }

    // ---- defect 2: a limit of Jackson's reports no position ----

    @Test
    void aJacksonLimitIsAnErrorNotAnException() {
        String longName = "{\"" + "a".repeat(60_000) + "\":1}";
        String longNumber = "{\"line\":" + "1".repeat(2000) + "}";
        for (String text : List.of(longName, longNumber)) {
            List<IrError> errors = assertDoesNotThrow(() -> validate(text));
            assertEquals(1, errors.size(), errors.toString());
            assertEquals("V-SYN-1", errors.get(0).rule());
            assertNotNull(errors.get(0).message());
        }
    }

    // ---- defect 4: pointers are rendered when an error is reported ----

    @Test
    void theDeepPointerIsRight() {
        // the deepest expression that the walk visits (Ir.MAX_EXPR_DEPTH levels) has its error at the bottom
        String leaf = "{\"k\":\"load\",\"place\":{\"k\":\"local\",\"name\":\"zzz\"}}";
        List<IrError> errors = validate(DeepDocs.returning(DeepDocs.negs(Ir.MAX_EXPR_DEPTH, leaf)));
        assertOnly(errors, "V-USE-1", M, "/methods/0/body/0/value" + "/arg".repeat(Ir.MAX_EXPR_DEPTH - 1) + "/place/name");
        // a deeper expression is refused before any walk of it, so the error below it is not reported
        assertOnly(validate(DeepDocs.returning(DeepDocs.negs(200, leaf))), "V-SYN-4", M, "/methods/0/body/0/value");
        // and a pointer of any depth renders without recursion
        IrValidator.Ptr p = IrValidator.Ptr.ROOT;
        for (int i = 0; i < 100_000; i++) {
            p = IrValidator.at(p, "a");
        }
        assertEquals(200_000, p.toString().length());
    }

    @Test
    void pointersCompareByPath() {
        IrValidator.Ptr a = IrValidator.at(IrValidator.at(IrValidator.Ptr.ROOT, "x"), 3);
        IrValidator.Ptr b = IrValidator.at(IrValidator.at(IrValidator.Ptr.ROOT, "x"), 3);
        assertEquals(a, b);
        assertEquals(a.hashCode(), b.hashCode());
        assertEquals("/x/3", a.toString());
        assertEquals("", IrValidator.Ptr.ROOT.toString());
        assertEquals("/a~1b/~0", IrValidator.at(IrValidator.at(IrValidator.Ptr.ROOT, "a/b"), "~").toString());
        assertTrue(!a.equals(IrValidator.at(IrValidator.at(IrValidator.Ptr.ROOT, "x"), 4)));
        assertTrue(!a.equals(IrValidator.Ptr.ROOT));
        assertTrue(!IrValidator.Ptr.ROOT.equals(a));
        assertTrue(!a.equals(IrValidator.at(IrValidator.Ptr.ROOT, 3)));
    }

    // ---- records deeper than any valid document (defects 1 and 3) ----

    /** {@code ineg} applied {@code n} times to a load of {@code a}, as records: built in a loop, so any depth. */
    private static Ir.Expr negsRecords(int n) {
        Ir.Expr e = new Ir.Load(new Ir.LocalPlace("a"));
        for (int i = 0; i < n; i++) {
            e = new Ir.Unop(Ir.UnOp.ineg, e);
        }
        return e;
    }

    private static Ir.Expr sumRecords(int terms) {
        Ir.Expr a = new Ir.Load(new Ir.LocalPlace("a"));
        Ir.Expr e = a;
        for (int i = 0; i < terms; i++) {
            e = new Ir.Binop(Ir.BinOp.iadd, e, a);
        }
        return e;
    }

    private static Ir.Document returning(Ir.Expr value) {
        return new Ir.Document(List.of(new Ir.Lifted("p.A#f(I)I", Ir.Compiler.javac,
                List.of(new Ir.Param("a", Ir.Type.I, false, false)), new Ir.Ret(Ir.Type.I, false, false), List.of(),
                List.of(new Ir.Return(value, Optional.empty())))));
    }

    @Test
    void theWriterWritesAnyDepthAndTheValidatorRefusesIt() {
        for (Ir.Expr e : List.of(negsRecords(64 - 1), sumRecords(63))) {
            byte[] bytes = IrWriter.write(returning(e));
            assertEquals(List.of(), IrValidator.validate(bytes));
        }
        // 65 to about 250: V-SYN-4 (a); more: V-SYN-4 (b); the depth the M1-T2 review used and more
        for (int depth : new int[] {65, 100, 250, 251, 1000, 30_000, 200_000}) {
            for (Ir.Expr e : List.of(negsRecords(depth - 1), sumRecords(depth - 1))) {
                byte[] bytes = IrWriter.write(returning(e));
                List<IrError> errors = IrValidator.validate(bytes);
                assertEquals(1, errors.size(), depth + ": " + errors);
                assertEquals("V-SYN-4", errors.get(0).rule(), depth + "");
                IrException ex = assertThrows(IrException.class, () -> IrReader.read(bytes));
                assertEquals("V-SYN-4", ex.errors().get(0).rule());
            }
        }
    }

    @Test
    void theWriterOutputOfADeepTreeIsTheSameAsOfAShallowOneUpToTheTree() {
        // the iterative writer agrees with the shape of the canonical text on a mixed tree
        Ir.Expr a = new Ir.Load(new Ir.LocalPlace("a"));
        Ir.Expr e = new Ir.Binop(Ir.BinOp.iadd, new Ir.Conv(Ir.ConvOp.l2i, new Ir.Conv(Ir.ConvOp.i2l, a)), new Ir.Unop(Ir.UnOp.ineg, new Ir.Const(Ir.Type.I, "7")));
        String text = IrWriter.text(returning(e));
        assertTrue(text.contains("{\"k\":\"return\",\"value\":{\"k\":\"binop\",\"op\":\"iadd\",\"left\":{\"k\":\"conv\",\"op\":\"l2i\",\"arg\":{\"k\":\"conv\",\"op\":\"i2l\",\"arg\":"
                + "{\"k\":\"load\",\"place\":{\"k\":\"local\",\"name\":\"a\"}}}},\"right\":{\"k\":\"unop\",\"op\":\"ineg\",\"arg\":{\"k\":\"const\",\"type\":\"I\",\"value\":\"7\"}}}}"), text);
    }

    @Test
    void theDocumentsOfTheM1T2ReviewAreRefusedAsV_SYN_4() {
        for (int n : new int[] {500, 1000, 30_000}) {
            String text = DeepDocs.returning(sumText(n));
            assertTrue(validate(text).stream().allMatch(e -> e.rule().equals("V-SYN-4")), n + "");
            assertEquals(1, validate(text).size());
        }
    }

    private static String sumText(int terms) {
        StringBuilder open = new StringBuilder();
        StringBuilder close = new StringBuilder();
        for (int i = 0; i < terms; i++) {
            open.append("{\"k\":\"binop\",\"op\":\"iadd\",\"left\":");
            close.insert(0, ",\"right\":" + DeepDocs.LOAD_A + "}");
        }
        return open + DeepDocs.LOAD_A + close;
    }

    // ---- a small stack ----

    private static void onSmallStack(Runnable r) throws Throwable {
        AtomicReference<Throwable> failure = new AtomicReference<>();
        Thread t = new Thread(null, () -> {
            try {
                r.run();
            } catch (Throwable x) {
                failure.set(x);
            }
        }, "small-stack", 256 * 1024);
        t.start();
        t.join();
        if (failure.get() != null) {
            throw failure.get();
        }
    }

    @Test
    void theBoundsHoldOnA256KiBStack() throws Throwable {
        List<String> texts = new ArrayList<>();
        texts.add(DeepDocs.returning(DeepDocs.negs(64, DeepDocs.LOAD_A)));
        texts.add(DeepDocs.returning(sumText(63)));
        texts.add(DeepDocs.returning(DeepDocs.negs(65, DeepDocs.LOAD_A)));
        texts.add(nestingExactly(256));
        texts.add(nestingExactly(257));
        texts.add(DeepDocs.returning(DeepDocs.negs(250, DeepDocs.LOAD_A)));
        texts.add(DeepDocs.returning(sumText(30_000)));
        onSmallStack(() -> {
            for (String text : texts) {
                byte[] bytes = text.getBytes(StandardCharsets.UTF_8);
                List<IrError> errors = IrValidator.validate(bytes);
                if (errors.isEmpty()) {
                    assertDoesNotThrow(() -> IrReader.read(bytes));
                } else {
                    assertThrows(IrException.class, () -> IrReader.read(bytes));
                }
            }
            Ir.Document deep = returning(negsRecords(200_000));
            IrWriter.write(deep);
        });
    }

    /** The deepest valid document (3.5): 31 switches with one case each in an outline, a call whose argument is 63 deep at the bottom. */
    private static String deepestValid() {
        String call = "{\"k\":\"assign\",\"local\":\"t\",\"value\":{\"k\":\"call\",\"target\":\"" + M + "\",\"args\":[" + DeepDocs.negs(63, DeepDocs.LOAD_A) + "]}}";
        String levels = call + "," + DeepDocs.RETURN_A;
        for (int i = 0; i < 31; i++) {
            levels = "{\"k\":\"switch\",\"selector\":" + DeepDocs.LOAD_A + ",\"cases\":[{\"keys\":[\"1\"],\"body\":[" + levels + "]}],\"default\":[" + DeepDocs.RETURN_A + "]}";
        }
        return "{\"schema\":\"achates-ir/0.1\",\"methods\":[{\"id\":\"" + M + "\",\"compiler\":\"javac\","
                + "\"params\":[{\"name\":\"a\",\"type\":\"I\",\"nullable\":false,\"unsigned\":false}],"
                + "\"ret\":{\"type\":\"I\",\"nullable\":false,\"unsigned\":false},\"locals\":[{\"name\":\"t\",\"type\":\"I\"}],"
                + "\"body\":[{\"k\":\"outlined\",\"outline\":0}],\"outlines\":[{\"id\":0,\"body\":[" + levels + "]}]}]}\n";
    }

    @Test
    void theDeepestValidDocumentIsJudgedOnA256KiBStack() throws Throwable {
        // the validator has no thread of its own: whatever it recurses on is bounded by the 256 levels of the text
        String text = deepestValid();
        int depth = 0;
        int most = 0;
        for (char c : text.toCharArray()) {
            depth += c == '{' || c == '[' ? 1 : c == '}' || c == ']' ? -1 : 0;
            most = Math.max(most, depth);
        }
        assertTrue(most > 190 && most <= 197, "levels of JSON: " + most);
        onSmallStack(() -> {
            byte[] bytes = text.getBytes(StandardCharsets.UTF_8);
            assertEquals(List.of(), IrValidator.validate(bytes));
            assertDoesNotThrow(() -> IrWriter.write(IrReader.read(bytes)));
        });
    }
}
