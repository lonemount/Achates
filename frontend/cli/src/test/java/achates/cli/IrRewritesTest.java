package achates.cli;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;

import achates.ir.Ir;
import achates.ir.IrException;
import achates.ir.IrReader;
import achates.ir.IrValidator;
import achates.ir.IrWriter;
import java.util.List;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/**
 * The rewrites of {@code docs/notes/mutation.md}, each on a document written here by hand: it changes what it should and nothing else, and what
 * it makes is a valid document (the expected text is the input's canonical text with the edit made at one place).
 */
@Tag("fast")
class IrRewritesTest {
    @Test
    void dropElseOnTwoMethodsValidatesAgainstEarlierRewritesAndKeepsTheConstant() {
        var key = new Ir.FieldKey("p.Tables", "T", Ir.Type.I);
        var constant = new Ir.ScalarConstant(key, "7");
        var methods = new java.util.ArrayList<Ir.Method>();
        for (String name : List.of("f", "g")) {
            var line = java.util.Optional.<Integer>empty();
            methods.add(new Ir.Lifted("p.A#" + name + "(I)I", Ir.Compiler.javac,
                    List.of(new Ir.Param("n", Ir.Type.I, false, false)), new Ir.Ret(Ir.Type.I, false, false),
                    List.of(new Ir.Local("r", Ir.Type.I)), List.of(
                        new Ir.Assign("r", new Ir.Const(Ir.Type.I, "0"), line),
                        new Ir.If(new Ir.Cmp(Ir.CmpOp.icmpgt, new Ir.Load(new Ir.LocalPlace("n")), new Ir.Const(Ir.Type.I, "0")),
                            List.of(new Ir.Assign("r", new Ir.Const(Ir.Type.I, "1"), line)),
                            List.of(new Ir.Assign("r", new Ir.Load(new Ir.StaticPlace(key)), line)), line),
                        new Ir.Return(new Ir.Load(new Ir.LocalPlace("r")), line)), List.of()));
        }
        var before = new Ir.Document(methods, List.of(), List.of(constant));
        assertValid(before);
        var after = IrRewrites.apply(before, "drop-else");
        assertEquals(1, after.places());
        assertEquals(1, after.skipped());
        assertEquals(before.constants(), after.document().constants());
        assertEquals(before.methods().get(1), after.document().methods().get(1));
        assertValid(after.document());
    }

    @Test
    void rewritesKeepClassRecordsWhenValidatingAndReturning() throws Exception {
        String method = """
                {"id":"p.A#f(Lp/Box;I)I","compiler":"javac",
                 "params":[{"name":"b","type":"Lp/Box;","nullable":false,"unsigned":false},
                           {"name":"n","type":"I","nullable":false,"unsigned":false}],
                 "ret":{"type":"I","nullable":false,"unsigned":false},"locals":[],
                 "body":[{"k":"if","cond":{"k":"cmp","op":"icmplt",
                   "left":{"k":"load","place":{"k":"local","name":"n"}},
                   "right":{"k":"const","type":"I","value":"0"}},
                   "then":[{"k":"return","value":{"k":"const","type":"I","value":"1"}}],
                   "else":[{"k":"return","value":{"k":"const","type":"I","value":"2"}}]}]}
                """;
        Ir.Document parsed = IrReader.read(("{\"schema\":\"achates-ir/0.1\",\"classes\":["
                + "{\"name\":\"p.Box\",\"kind\":\"final\",\"super\":\"java.lang.Object\",\"fields\":[]}],\"methods\":["
                + method + "]}").getBytes(java.nio.charset.StandardCharsets.UTF_8));
        IrRewrites.Applied changed = IrRewrites.apply(parsed, "cmp-strict");
        assertEquals(1, changed.places(), "the candidate's validation needs the class set too");
        assertEquals(parsed.classes(), changed.document().classes());
        assertValid(changed.document());
    }
    // ---- the documents

    private static String load(String x) {
        return "{\"k\":\"load\",\"place\":{\"k\":\"local\",\"name\":\"" + x + "\"}}";
    }

    private static String c(int v) {
        return "{\"k\":\"const\",\"type\":\"I\",\"value\":\"" + v + "\"}";
    }

    private static String add(String l, String r) {
        return "{\"k\":\"binop\",\"op\":\"iadd\",\"left\":" + l + ",\"right\":" + r + "}";
    }

    private static String cmp(String op, String l, String r) {
        return "{\"k\":\"cmp\",\"op\":\"" + op + "\",\"left\":" + l + ",\"right\":" + r + "}";
    }

    private static String set(String x, String v) {
        return "{\"k\":\"assign\",\"local\":\"" + x + "\",\"value\":" + v + "}";
    }

    private static String ret(String v) {
        return "{\"k\":\"return\",\"value\":" + v + "}";
    }

    private static String iff(String cond, String then, String els) {
        return "{\"k\":\"if\",\"cond\":" + cond + ",\"then\":[" + then + "],\"else\":[" + els + "]}";
    }

    private static String loop(int id, String... body) {
        return "{\"k\":\"loop\",\"id\":" + id + ",\"body\":[" + String.join(",", body) + "]}";
    }

    private static String block(int id, String... body) {
        return "{\"k\":\"block\",\"id\":" + id + ",\"body\":[" + String.join(",", body) + "]}";
    }

    private static String brk(int t) {
        return "{\"k\":\"break\",\"target\":" + t + "}";
    }

    private static String cont(int t) {
        return "{\"k\":\"continue\",\"target\":" + t + "}";
    }

    private static String sw(String sel, String keys, String body, String dflt) {
        return "{\"k\":\"switch\",\"selector\":" + sel + ",\"cases\":[{\"keys\":[" + keys + "],\"body\":[" + body + "]}],\"default\":[" + dflt + "]}";
    }

    /** A method {@code p.A#<name>(II)I} with the parameters {@code n} and {@code m}; its locals are those of {@code i}, {@code s} and {@code r} that it assigns, in the order of the first assignment (V-LOC-1). */
    private static String method(String name, String body, String outlines) {
        java.util.TreeMap<Integer, String> first = new java.util.TreeMap<>();
        for (String x : List.of("i", "s", "r")) {
            int at = body.indexOf("\"local\":\"" + x + "\"");
            if (at >= 0) {
                first.put(at, "{\"name\":\"" + x + "\",\"type\":\"I\"}");
            }
        }
        return "{\"id\":\"p.A#" + name + "(II)I\",\"compiler\":\"javac\","
                + "\"params\":[{\"name\":\"n\",\"type\":\"I\",\"nullable\":false,\"unsigned\":false},{\"name\":\"m\",\"type\":\"I\",\"nullable\":false,\"unsigned\":false}],"
                + "\"ret\":{\"type\":\"I\",\"nullable\":false,\"unsigned\":false},"
                + "\"locals\":[" + String.join(",", first.values()) + "],"
                + "\"body\":[" + body + "]" + (outlines.isEmpty() ? "" : ",\"outlines\":[" + outlines + "]") + "}";
    }

    private static Ir.Document doc(String... methods) throws IrException {
        byte[] bytes = ("{\"schema\":\"achates-ir/0.1\",\"methods\":[" + String.join(",", methods) + "]}").getBytes(java.nio.charset.StandardCharsets.UTF_8);
        List<?> errors = IrValidator.validate(bytes);
        assertTrue(errors.isEmpty(), "the document of the test is valid: " + errors);
        return IrReader.read(bytes);
    }

    private static String text(Ir.Document d) {
        return IrWriter.text(d);
    }

    /** The text of {@code before} with the {@code n}-th (from 0) occurrence of {@code from} replaced by {@code to}. */
    private static String edit(String before, String from, int n, String to) {
        int at = -1;
        for (int k = 0; k <= n; k++) {
            at = before.indexOf(from, at + 1);
            assertTrue(at >= 0, "no occurrence " + n + " of " + from);
        }
        return before.substring(0, at) + to + before.substring(at + from.length());
    }

    private static void assertValid(Ir.Document d) {
        assertTrue(IrValidator.validate(IrWriter.write(d)).isEmpty(), IrValidator.validate(IrWriter.write(d)).toString());
    }

    private static final String S0 = set("s", c(0));
    private static final String I0 = set("i", c(0));
    private static final String R0 = set("r", c(0));

    /** An outer loop with an inner loop that has two breaks. */
    private static final String NEST = method("nest", S0 + "," + I0 + ","
            + loop(0,
                iff(cmp("icmpge", load("i"), load("n")), brk(0), ""),
                loop(1,
                    iff(cmp("icmpge", load("s"), c(100)), brk(1), ""),
                    set("s", add(load("s"), c(1))),
                    iff(cmp("icmpeq", load("s"), c(7)), brk(1), "")),
                set("i", add(load("i"), c(1))))
            + "," + ret(load("s")), "");

    // ---- break-outer

    @Test
    void breakOuterRetargetsTheLaterBreaksOfAnInnerLoopAndKeepsTheFirst() throws Exception {
        Ir.Document before = doc(NEST);
        IrRewrites.Applied a = IrRewrites.apply(before, "break-outer");
        assertEquals(1, a.places());
        assertEquals(1, a.methods());
        assertEquals(0, a.skipped());
        // the first `break 1` stays, the second is `break 0`, the outer loop's own break and everything else stay
        assertEquals(edit(text(before), "\"target\":1", 1, "\"target\":0"), text(a.document()));
        assertValid(a.document());
    }

    @Test
    void breakOuterLeavesALoopWithOneBreakAndAnOuterLoopAlone() throws Exception {
        String inner = loop(1, iff(cmp("icmpge", load("s"), c(100)), brk(1), ""), set("s", add(load("s"), c(1))));
        String outer = loop(0, iff(cmp("icmpge", load("i"), load("n")), brk(0), ""), inner, set("i", add(load("i"), c(1))));
        Ir.Document one = doc(method("one", S0 + "," + I0 + "," + outer + "," + ret(load("s")), ""));
        IrRewrites.Applied a = IrRewrites.apply(one, "break-outer");
        assertEquals(0, a.places());
        assertEquals(text(one), text(a.document()));
    }

    @Test
    void breakOuterGoesThroughAnOutlineAndTheBlocksBetween() throws Exception {
        // the second break of loop 1 is in outline 0, which stands where `outlined 0` stands, inside a block of loop 1
        String body = S0 + "," + I0 + ","
                + loop(0, iff(cmp("icmpge", load("i"), load("n")), brk(0), ""),
                    loop(1, iff(cmp("icmpge", load("s"), c(100)), brk(1), ""),
                        block(2, "{\"k\":\"outlined\",\"outline\":0}"),
                        set("s", add(load("s"), c(1)))),
                    set("i", add(load("i"), c(1))))
                + "," + ret(load("s"));
        String outline = "{\"id\":0,\"body\":[" + iff(cmp("icmpeq", load("s"), c(7)), brk(1), "") + "]}";
        Ir.Document before = doc(method("outl", body, outline));
        IrRewrites.Applied a = IrRewrites.apply(before, "break-outer");
        assertEquals(1, a.places());
        assertEquals(edit(text(before), "\"target\":1", 1, "\"target\":0"), text(a.document()));
        assertValid(a.document());
    }

    // ---- continue-as-break

    @Test
    void continueAsBreakTurnsEveryContinueIntoABreakOfTheSameLoop() throws Exception {
        String body = S0 + "," + I0 + ","
                + loop(0, iff(cmp("icmpge", load("i"), load("n")), brk(0), ""),
                    set("i", add(load("i"), c(1))),
                    iff(cmp("icmpeq", load("i"), c(3)), cont(0), ""),
                    iff(cmp("icmpeq", load("i"), c(5)), cont(0), ""),
                    set("s", add(load("s"), load("i"))))
                + "," + ret(load("s"));
        Ir.Document before = doc(method("cont", body, ""));
        IrRewrites.Applied a = IrRewrites.apply(before, "continue-as-break");
        assertEquals(2, a.places());
        String want = edit(edit(text(before), "\"k\":\"continue\"", 0, "\"k\":\"break\""), "\"k\":\"continue\"", 0, "\"k\":\"break\"");
        assertEquals(want, text(a.document()));
        assertValid(a.document());
    }

    @Test
    void continueAsBreakDoesNotApplyWhereTheLoopCouldNotEndAndTheMethodWouldFallOffItsEnd() throws Exception {
        // the loop has no break: with `continue` as `break` it would complete and the body of the method would end normally, which no valid method does
        String body = loop(0, set("i", add(load("i"), c(1))), iff(cmp("icmpeq", load("i"), c(3)), cont(0), ""));
        Ir.Document before = doc(method("spin", I0 + "," + body, ""));
        IrRewrites.Applied a = IrRewrites.apply(before, "continue-as-break");
        assertEquals(0, a.places());
        assertEquals(1, a.skipped());
        assertEquals(text(before), text(a.document()));
    }

    // ---- drop-else

    private static final String DIAMOND = iff(cmp("icmplt", load("n"), load("m")), set("r", c(1)), set("r", c(2)));

    @Test
    void dropElseEmptiesTheElseOfAnIfThatHasOne() throws Exception {
        Ir.Document before = doc(method("diamond", R0 + "," + DIAMOND + "," + ret(load("r")), ""));
        IrRewrites.Applied a = IrRewrites.apply(before, "drop-else");
        assertEquals(1, a.places());
        Ir.Lifted m = (Ir.Lifted) a.document().methods().get(0);
        Ir.If s = (Ir.If) m.code().get(1);
        assertEquals(1, s.then().size());
        assertEquals(List.of(), s.els());
        assertEquals(3, m.code().size());
        assertValid(a.document());
    }

    @Test
    void dropElseTakesOnlyThePlacesThatKeepTheDocumentValid() throws Exception {
        // the second `if` ends the method with a `return` in both arms: it cannot lose its else
        String tail = iff(cmp("icmpgt", load("r"), c(0)), ret(c(1)), ret(c(2)));
        Ir.Document before = doc(method("both", R0 + "," + DIAMOND + "," + tail, ""));
        IrRewrites.Applied a = IrRewrites.apply(before, "drop-else");
        assertEquals(1, a.places());
        assertEquals(1, a.skipped());
        Ir.Lifted m = (Ir.Lifted) a.document().methods().get(0);
        assertEquals(List.of(), ((Ir.If) m.code().get(1)).els());
        assertEquals(1, ((Ir.If) m.code().get(2)).els().size());
        assertValid(a.document());
    }

    // ---- swap-arms

    @Test
    void swapArmsExchangesTheArmsAndKeepsTheCondition() throws Exception {
        String empty = iff(cmp("icmpeq", load("n"), load("m")), "", "");
        Ir.Document before = doc(method("swap", R0 + "," + DIAMOND + "," + empty + "," + ret(load("r")), ""));
        IrRewrites.Applied a = IrRewrites.apply(before, "swap-arms");
        assertEquals(1, a.places(), "an if whose arms are equal is no place");
        Ir.Lifted was = (Ir.Lifted) before.methods().get(0);
        Ir.Lifted now = (Ir.Lifted) a.document().methods().get(0);
        Ir.If s0 = (Ir.If) was.code().get(1);
        Ir.If s1 = (Ir.If) now.code().get(1);
        assertEquals(s0.cond(), s1.cond());
        assertEquals(s0.then(), s1.els());
        assertEquals(s0.els(), s1.then());
        assertEquals(was.code().get(0), now.code().get(0));
        assertEquals(was.code().get(2), now.code().get(2));
        assertEquals(was.code().get(3), now.code().get(3));
    }

    @Test
    void swapArmsAlsoReachesTheIfsInsideTheArmsThatItExchanges() throws Exception {
        String inner = iff(cmp("icmplt", load("r"), c(5)), set("r", c(3)), set("r", c(4)));
        Ir.Document before = doc(method("nested", R0 + "," + iff(cmp("icmplt", load("n"), load("m")), inner, set("r", c(2))) + "," + ret(load("r")), ""));
        IrRewrites.Applied a = IrRewrites.apply(before, "swap-arms");
        assertEquals(2, a.places());
        Ir.If outer = (Ir.If) ((Ir.Lifted) a.document().methods().get(0)).code().get(1);
        assertEquals(1, outer.then().size());
        Ir.If in = (Ir.If) outer.els().get(0);
        assertEquals(set4(), in.then().get(0));
        assertValid(a.document());
    }

    private static Ir.Code set4() {
        return new Ir.Assign("r", new Ir.Const(Ir.Type.I, "4"), java.util.Optional.empty());
    }

    // ---- cmp-strict

    @Test
    void cmpStrictFlipsLtLeGtGeAndLeavesEqAndNe() throws Exception {
        StringBuilder body = new StringBuilder(R0);
        for (String op : List.of("icmplt", "icmple", "icmpgt", "icmpge", "icmpeq", "icmpne")) {
            body.append(",").append(iff(cmp(op, load("n"), load("m")), set("r", c(1)), ""));
        }
        body.append(",").append(ret(load("r")));
        Ir.Document before = doc(method("cmps", body.toString(), ""));
        IrRewrites.Applied a = IrRewrites.apply(before, "cmp-strict");
        assertEquals(4, a.places());
        Ir.Lifted m = (Ir.Lifted) a.document().methods().get(0);
        List<Ir.CmpOp> got = new java.util.ArrayList<>();
        for (int k = 1; k <= 6; k++) {
            got.add(((Ir.Cmp) ((Ir.If) m.code().get(k)).cond()).op());
        }
        assertEquals(List.of(Ir.CmpOp.icmple, Ir.CmpOp.icmplt, Ir.CmpOp.icmpge, Ir.CmpOp.icmpgt, Ir.CmpOp.icmpeq, Ir.CmpOp.icmpne), got);
        // everything but the four operators is as it was
        String t = text(before);
        for (String[] e : new String[][] {{"icmplt", "icmple"}, {"icmple", "icmplt"}, {"icmpgt", "icmpge"}, {"icmpge", "icmpgt"}}) {
            t = t.replace("\"" + e[0] + "\"", "\"@" + e[1] + "\"");
        }
        assertEquals(t.replace("\"@", "\""), text(a.document()));
    }

    // ---- fallthrough-break

    /** Case 1 of the switch runs {@code r += 1} and leaves its block, as case 2 does: the code after the block (r += 2) is what case 1 falls into. */
    private static final String FALL = block(0,
            block(1,
                "{\"k\":\"switch\",\"selector\":" + load("n") + ",\"cases\":[{\"keys\":[\"1\"],\"body\":[" + set("r", add(load("r"), c(1))) + "," + brk(1) + "]},{\"keys\":[\"2\"],\"body\":[" + brk(1) + "]}],\"default\":[]}",
                set("r", add(load("r"), c(5))),
                brk(0)),
            set("r", add(load("r"), c(2))));

    @Test
    void fallthroughBreakMakesTheCaseLeaveTheEnclosingBlockInsteadOfFallingIntoTheNextCode() throws Exception {
        Ir.Document before = doc(method("fall", R0 + "," + FALL + "," + ret(load("r")), ""));
        IrRewrites.Applied a = IrRewrites.apply(before, "fallthrough-break");
        assertEquals(1, a.places());
        assertEquals(1, a.skipped(), "taking the second break too would leave no break of block 1, and the code after it would be dead");
        assertEquals(edit(text(before), "\"target\":1", 0, "\"target\":0"), text(a.document()));
        assertValid(a.document());
    }

    @Test
    void fallthroughBreakNeedsCodeAfterTheBlockAndSomethingAroundIt() throws Exception {
        // block 0 is the outermost statement (nothing encloses it); block 1 of the second method is the last of its array (no code follows)
        String outermost = block(0, sw(load("n"), "\"1\"", set("r", c(1)) + "," + brk(0), ""), set("r", c(2)));
        String last = block(0, block(1, sw(load("n"), "\"1\"", set("r", c(1)) + "," + brk(1), "")));
        Ir.Document before = doc(method("a", R0 + "," + outermost + "," + ret(load("r")), ""), method("b", R0 + "," + last + "," + ret(load("r")), ""));
        IrRewrites.Applied a = IrRewrites.apply(before, "fallthrough-break");
        assertEquals(0, a.places());
        assertEquals(text(before), text(a.document()));
    }

    // ---- all of them

    @Test
    void everyRewriteKeepsStaticTablesDuringCandidateValidationAndInTheResult() throws Exception {
        String continued = method("continued", I0 + "," + loop(0,
                iff(cmp("icmpge", load("i"), load("n")), brk(0), ""),
                set("i", add(load("i"), c(1))), cont(0)) + "," + ret(load("i")), "");
        Ir.Document bodies = doc(continued, method("fall", R0 + "," + FALL + "," + ret(load("r")), ""), NEST,
                method("swap", R0 + "," + DIAMOND + "," + ret(load("r")), ""));
        Ir.Document table = DocumentDerivationTest.tableDocument();
        var methods = new java.util.ArrayList<>(table.methods());
        methods.addAll(bodies.methods());
        Ir.Document before = new Ir.Document(methods, table.classes(), table.constants());
        assertValid(before);
        for (String name : IrRewrites.NAMES) {
            IrRewrites.Applied changed = IrRewrites.apply(before, name);
            assertTrue(changed.places() > 0, name + " must plant a rewrite, not skip candidates due to missing constants");
            assertEquals(before.constants(), changed.document().constants(), name);
            assertEquals(before.classes(), changed.document().classes(), name);
            assertEquals(before.methods().getFirst(), changed.document().methods().getFirst(), name + " keeps the static read");
            assertValid(changed.document());
        }
    }

    @Test
    void aRewriteChangesNothingButItsOwnPlacesAndRefusedMethodsPassThrough() throws Exception {
        Ir.Document before = doc(method("a", R0 + "," + DIAMOND + "," + ret(load("r")), ""), method("b", R0 + "," + ret(load("r")), ""));
        for (String name : IrRewrites.NAMES) {
            Ir.Document after = IrRewrites.apply(before, name).document();
            assertEquals(before.methods().size(), after.methods().size(), name);
            assertEquals(before.methods().get(1), after.methods().get(1), name + ": a method with no place is not touched");
        }
    }

    @Test
    void theRewritesAreDeterministicAndAnUnknownNameIsRefused() throws Exception {
        Ir.Document before = doc(NEST);
        for (String name : IrRewrites.NAMES) {
            assertEquals(text(IrRewrites.apply(before, name).document()), text(IrRewrites.apply(before, name).document()), name);
        }
        try {
            IrRewrites.apply(before, "no-such");
            throw new AssertionError("an unknown rewrite is refused");
        } catch (IllegalArgumentException e) {
            assertTrue(e.getMessage().contains("no ir-rewrite no-such"), e.getMessage());
        }
    }
}
