package achates.ir;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;

import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.List;
import java.util.Set;
import java.util.TreeSet;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/**
 * The rules of {@code docs/ir-spec.md} section 10b, case by case, on documents written here (M3-T1b): where the guards
 * stop guarding (an assignment of the array, of the index, of a count; another array; an outline), where a heap node may
 * stand, the types of the places, the boundary types of M3, the depth of every new node and the nesting of the worst
 * documents of 3.5. The examples and the patches of the spec are {@code SpecExamplesTest} and
 * {@code InvalidDocumentsTest}; these are the cases the patches do not reach.
 */
@Tag("fast")
class HeapRulesTest {
    // ---- builders ----

    private static String q(String s) {
        return "\"" + s + "\"";
    }

    private static String arr(String... xs) {
        return "[" + String.join(",", xs) + "]";
    }

    private static String place(String name) {
        return "{\"k\":\"local\",\"name\":" + q(name) + "}";
    }

    private static String load(String name) {
        return "{\"k\":\"load\",\"place\":" + place(name) + "}";
    }

    private static String num(String type, long v) {
        return "{\"k\":\"const\",\"type\":" + q(type) + ",\"value\":" + q("" + v) + "}";
    }

    private static String i(long v) {
        return num("I", v);
    }

    private static String nul(String type) {
        return "{\"k\":\"const\",\"type\":" + q(type) + ",\"value\":\"null\"}";
    }

    private static String elem(String array, String index) {
        return "{\"k\":\"elem\",\"array\":" + place(array) + ",\"index\":" + index + "}";
    }

    private static String read(String array, String index) {
        return "{\"k\":\"load\",\"place\":" + elem(array, index) + "}";
    }

    private static String alen(String array) {
        return "{\"k\":\"alen\",\"array\":" + place(array) + "}";
    }

    private static String binop(String op, String l, String r) {
        return "{\"k\":\"binop\",\"op\":" + q(op) + ",\"left\":" + l + ",\"right\":" + r + "}";
    }

    private static String conv(String op, String a) {
        return "{\"k\":\"conv\",\"op\":" + q(op) + ",\"arg\":" + a + "}";
    }

    private static String assign(String local, String value) {
        return "{\"k\":\"assign\",\"local\":" + q(local) + ",\"value\":" + value + "}";
    }

    private static String store(String place, String value) {
        return "{\"k\":\"store\",\"place\":" + place + ",\"value\":" + value + "}";
    }

    private static String nn(String array) {
        return "{\"k\":\"check.nonnull\",\"place\":" + place(array) + "}";
    }

    private static String ci(String array, String index) {
        return "{\"k\":\"check.index\",\"array\":" + place(array) + ",\"index\":" + index + "}";
    }

    private static String ns(String length) {
        return "{\"k\":\"check.newsize\",\"length\":" + length + "}";
    }

    private static String cd(String divisor) {
        return "{\"k\":\"check.divisor\",\"divisor\":" + divisor + "}";
    }

    private static String newarray(String type, String length) {
        return "{\"k\":\"newarray\",\"type\":" + q(type) + ",\"length\":" + length + "}";
    }

    private static String multi(String type, String... counts) {
        return "{\"k\":\"multianewarray\",\"type\":" + q(type) + ",\"lengths\":" + arr(counts) + "}";
    }

    private static String ret(String value) {
        return "{\"k\":\"return\",\"value\":" + value + "}";
    }

    private static final String RETV = "{\"k\":\"return\"}";

    private static String iff(String cond, String then, String els) {
        return "{\"k\":\"if\",\"cond\":" + cond + ",\"then\":" + then + ",\"else\":" + els + "}";
    }

    private static String nullcmp(String op, String arg) {
        return "{\"k\":\"nullcmp\",\"op\":" + q(op) + ",\"arg\":" + arg + "}";
    }

    /** A parameter or local list {@code name:type,…} as JSON members. */
    private static List<String> members(String spec, boolean flags) {
        List<String> out = new ArrayList<>();
        if (!spec.isEmpty()) {
            for (String p : spec.split(",")) {
                String[] nt = p.split(":");
                out.add("{\"name\":" + q(nt[0]) + ",\"type\":" + q(nt[1]) + (flags ? ",\"nullable\":false,\"unsigned\":false" : "") + "}");
            }
        }
        return out;
    }

    /** The method {@code p.A#f<descriptor>} with the given parameters ({@code name:type,…}), return type, locals and body, and the outlines member (or empty). */
    private static String method(String params, String ret, String locals, String outlines, String... body) {
        StringBuilder desc = new StringBuilder("(");
        if (!params.isEmpty()) {
            for (String p : params.split(",")) {
                desc.append(p.split(":")[1]);
            }
        }
        desc.append(')').append(ret);
        return "{\"id\":" + q("p.A#f" + desc) + ",\"compiler\":\"javac\",\"params\":" + arr(members(params, true).toArray(String[]::new))
                + ",\"ret\":{\"type\":" + q(ret) + ",\"nullable\":false,\"unsigned\":false},\"locals\":" + arr(members(locals, false).toArray(String[]::new))
                + ",\"body\":" + arr(body) + outlines + "}";
    }

    private static String document(String... methods) {
        return "{\"schema\":\"achates-ir/0.1\",\"methods\":" + arr(methods) + "}\n";
    }

    private static String doc(String params, String ret, String locals, String... body) {
        return document(method(params, ret, locals, "", body));
    }

    private static List<IrError> validate(String text) {
        return IrValidator.validate(text.getBytes(StandardCharsets.UTF_8));
    }

    private static Set<String> rules(String text) {
        Set<String> out = new TreeSet<>();
        validate(text).forEach(e -> out.add(e.rule()));
        return out;
    }

    private static List<String> pointers(String text) {
        return validate(text).stream().map(IrError::pointer).toList();
    }

    private static void valid(String text) {
        assertEquals(List.of(), validate(text));
    }

    private static void only(String rule, String text) {
        assertEquals(Set.of(rule), rules(text), validate(text).toString());
    }

    /** The rule is reported (a fault can break more than one rule, section 10). */
    private static void reports(String rule, String text) {
        assertTrue(rules(text).contains(rule), rule + " expected, got " + validate(text));
    }

    /** V-HEAP-1 is reported, and none of the guards' rules: a node out of place is judged by V-HEAP-1 alone (10b). */
    private static void heapOnly(String text) {
        Set<String> r = rules(text);
        assertTrue(r.contains("V-HEAP-1"), validate(text).toString());
        assertTrue(!r.contains("V-NN-1") && !r.contains("V-IDX-1") && !r.contains("V-NEW-1"), validate(text).toString());
    }

    // ---- guards: what guards, and what makes a check stale ----

    @Test
    void anElementReadNeedsItsTwoChecksBeforeIt() {
        valid(doc("a:[I,i:I", "I", "t:I", nn("a"), ci("a", load("i")), assign("t", read("a", load("i"))), ret(load("t"))));
        only("V-IDX-1", doc("a:[I,i:I", "I", "t:I", nn("a"), assign("t", read("a", load("i"))), ret(load("t"))));
        only("V-NN-1", doc("a:[I,i:I", "I", "t:I", ci("a", load("i")), assign("t", read("a", load("i"))), ret(load("t"))));
    }

    @Test
    void anAssignmentOfTheArrayMakesTheNullCheckStale() {
        valid(doc("a:[I", "I", "", nn("a"), ret(alen("a"))));
        only("V-NN-1", doc("a:[I,b:[I", "I", "", nn("a"), assign("a", load("b")), ret(alen("a"))));
        valid(doc("a:[I", "I", "t:I", nn("a"), assign("t", i(1)), ret(alen("a"))));
    }

    @Test
    void anAssignmentOfTheIndexMakesTheIndexCheckStale() {
        valid(doc("a:[I,i:I", "I", "u:I,t:I", nn("a"), ci("a", load("i")), assign("u", i(1)), assign("t", read("a", load("i"))), ret(load("t"))));
        only("V-IDX-1", doc("a:[I,i:I", "I", "t:I", nn("a"), ci("a", load("i")), assign("i", i(1)), assign("t", read("a", load("i"))), ret(load("t"))));
        // the array local is read by the index check too: both guards are stale
        String text = doc("a:[I,b:[I,i:I", "I", "t:I", nn("a"), ci("a", load("i")), assign("a", load("b")), assign("t", read("a", load("i"))), ret(load("t")));
        reports("V-NN-1", text);
        reports("V-IDX-1", text);
    }

    @Test
    void aCheckOfAnotherIndexOrAnotherArrayGuardsNothing() {
        only("V-IDX-1", doc("a:[I,i:I,j:I", "I", "t:I", nn("a"), ci("a", load("j")), assign("t", read("a", load("i"))), ret(load("t"))));
        only("V-NN-1", doc("a:[I,b:[I", "I", "", nn("b"), ret(alen("a"))));
    }

    @Test
    void aCheckInAnEnclosingArrayGuardsNothingInsideAnIf() {
        String guarded = arr(nn("a"), ci("a", load("i")), assign("t", read("a", load("i"))), ret(load("t")));
        valid(doc("a:[I,i:I", "I", "t:I", nn("a"), iff(nullcmp("isnull", load("a")), arr(ret(i(0))), guarded)));
        String text = doc("a:[I,i:I", "I", "t:I", nn("a"), ci("a", load("i")),
                iff(nullcmp("isnull", load("a")), arr(ret(i(0))), arr(assign("t", read("a", load("i"))), ret(load("t")))));
        reports("V-NN-1", text);
        reports("V-IDX-1", text);
    }

    @Test
    void aWriteInsideAnIfOrAnOutlineMakesTheCheckStale() {
        String inner = iff(nullcmp("isnull", load("b")), arr(assign("a", load("b"))), arr());
        only("V-NN-1", doc("a:[I,b:[I", "I", "", nn("a"), inner, ret(alen("a"))));
        // an outline: the check of the body does not guard the statements of the outline's body
        String outlines = ",\"outlines\":[{\"id\":0,\"body\":[" + ret(alen("a")) + "]}]";
        only("V-NN-1", document(method("a:[I", "I", "", outlines, nn("a"), "{\"k\":\"outlined\",\"outline\":0}")));
        // the check inside the outline does
        String own = ",\"outlines\":[{\"id\":0,\"body\":[" + nn("a") + "," + ret(alen("a")) + "]}]";
        valid(document(method("a:[I", "I", "", own, "{\"k\":\"outlined\",\"outline\":0}")));
    }

    @Test
    void theCheckOfACountIsStaleWhenTheCountLocalChanges() {
        valid(doc("n:I", "[I", "t:[I", ns(load("n")), assign("t", newarray("[I", load("n"))), ret(load("t"))));
        only("V-NEW-1", doc("n:I", "[I", "t:[I", ns(load("n")), assign("n", i(3)), assign("t", newarray("[I", load("n"))), ret(load("t"))));
        only("V-NEW-1", doc("n:I", "[I", "t:[I", ns(i(2)), assign("t", newarray("[I", i(3))), ret(load("t"))));
        valid(doc("n:I", "[I", "t:[I", ns(i(2)), assign("t", newarray("[I", i(2))), ret(load("t"))));
    }

    @Test
    void everyCountOfAMultianewarrayIsCheckedAndTheTypeHasThatManyDimensions() {
        valid(doc("n:I,m:I", "[[I", "t:[[I", ns(load("n")), ns(load("m")), assign("t", multi("[[I", load("n"), load("m"))), ret(load("t"))));
        only("V-NEW-1", doc("n:I,m:I", "[[I", "t:[[I", ns(load("n")), assign("t", multi("[[I", load("n"), load("m"))), ret(load("t"))));
        only("V-NEW-1", doc("n:I", "[[I", "t:[[I", ns(load("n")), assign("t", multi("[[I", load("n"))), ret(load("t"))));
        only("V-NEW-1", doc("n:I,m:I", "[I", "t:[I", ns(load("n")), ns(load("m")), assign("t", multi("[I", load("n"), load("m"))), ret(load("t"))));
        valid(doc("n:I,m:I,k:I", "[[[J", "t:[[[J", ns(load("n")), ns(load("m")), ns(load("k")),
                assign("t", multi("[[[J", load("n"), load("m"), load("k"))), ret(load("t"))));
    }

    @Test
    void aDivisorThatReadsALengthIsGuardedLikeAnyOther() {
        only("V-NN-1", doc("a:[I", "I", "", ret(binop("iadd", alen("a"), i(1)))));
        valid(doc("a:[I", "I", "", nn("a"), ret(binop("iadd", alen("a"), i(1)))));
        valid(doc("a:[I,x:I", "I", "", nn("a"), cd(alen("a")), ret(binop("idiv", load("x"), alen("a")))));
        only("V-DIV-1", doc("a:[I,b:[I,x:I", "I", "", nn("a"), cd(alen("a")), assign("a", load("b")), nn("a"), ret(binop("idiv", load("x"), alen("a")))));
    }

    // ---- where a heap node may stand (V-HEAP-1) ----

    @Test
    void aHeapReadOrAnAllocationIsTheWholeValueOfAnAssignAndNothingElse() {
        only("V-HEAP-1", doc("a:[I,i:I", "I", "", nn("a"), ci("a", load("i")), ret(read("a", load("i")))));
        only("V-HEAP-1", doc("a:[I,i:I", "I", "t:I", nn("a"), ci("a", load("i")), assign("t", binop("iadd", read("a", load("i")), i(1))), ret(load("t"))));
        only("V-HEAP-1", doc("a:[I,i:I", "V", "", nn("a"), ci("a", load("i")), store(elem("a", load("i")), read("a", load("i"))), RETV));
        only("V-HEAP-1", doc("n:I", "[I", "", ns(load("n")), ret(newarray("[I", load("n")))));
        heapOnly(doc("n:I", "V", "", ns(load("n")), ns(newarray("[I", load("n"))), RETV));
    }

    @Test
    void aHeapNodeInAnotherPlaceIsReportedByV_HEAP_1AloneNotByTheGuards() {
        only("V-HEAP-1", doc("a:[I,i:I", "I", "t:I", assign("t", binop("iadd", read("a", load("i")), i(1))), ret(load("t"))));
        heapOnly(doc("n:I", "I", "t:I", assign("t", binop("iadd", newarray("[I", load("n")), i(1))), ret(load("t"))));
        heapOnly(doc("n:I,m:I", "I", "t:I", assign("t", binop("iadd", multi("[[I", load("n"), load("m")), i(1))), ret(load("t"))));
    }

    // ---- types of the places and of the nodes ----

    @Test
    void theArrayOfAnElemAnAlenAndACheckIsALocalOfAnArrayType() {
        reports("V-ELEM-1", doc("a:I,i:I", "I", "t:I", assign("t", read("a", load("i"))), ret(load("t"))));
        reports("V-ELEM-1", doc("a:I", "I", "", ret(alen("a"))));
        only("V-ELEM-1", doc("a:I", "V", "", nn("a"), RETV));
        // an index of type J
        reports("V-ELEM-1", doc("a:[I,i:J", "V", "", nn("a"), ci("a", load("i")), RETV));
    }

    @Test
    void theTypeOfAReadIsTheAccessTypeOfTheElement() {
        valid(doc("a:[J,i:I", "J", "t:J", nn("a"), ci("a", load("i")), assign("t", read("a", load("i"))), ret(load("t"))));
        only("V-ASG-1", doc("a:[J,i:I", "I", "t:I", nn("a"), ci("a", load("i")), assign("t", read("a", load("i"))), ret(load("t"))));
        valid(doc("a:[[I,i:I", "[I", "t:[I", nn("a"), ci("a", load("i")), assign("t", read("a", load("i"))), ret(load("t"))));
        for (String t : List.of("[Z", "[B", "[S", "[C", "[I")) {
            valid(doc("a:" + t + ",i:I", "I", "t:I", nn("a"), ci("a", load("i")), assign("t", read("a", load("i"))), ret(load("t"))));
        }
    }

    @Test
    void aStoreWritesTheTypeOfItsPlace() {
        valid(doc("a:[J,i:I,v:J", "V", "", nn("a"), ci("a", load("i")), store(elem("a", load("i")), load("v")), RETV));
        only("V-STORE-1", doc("a:[J,i:I,v:I", "V", "", nn("a"), ci("a", load("i")), store(elem("a", load("i")), load("v")), RETV));
        valid(doc("m:[[I,i:I,r:[I", "V", "", nn("m"), ci("m", load("i")), store(elem("m", load("i")), load("r")), RETV));
        only("V-STORE-1", doc("m:[[I,i:I,r:[J", "V", "", nn("m"), ci("m", load("i")), store(elem("m", load("i")), load("r")), RETV));
        valid(doc("m:[[I,i:I", "V", "", nn("m"), ci("m", load("i")), store(elem("m", load("i")), nul("[I")), RETV));
        only("V-STORE-1", doc("a:[I,v:I", "V", "", store(place("a"), load("v")), RETV));
    }

    @Test
    void aNullHasItsOwnGrammarAndTheTypeOfItsConsumer() {
        valid(doc("", "[I", "t:[I", assign("t", nul("[I")), ret(load("t"))));
        only("V-ASG-1", doc("", "[J", "t:[J", assign("t", nul("[I")), ret(load("t"))));
        only("V-CONST-1", doc("", "[I", "t:[I", assign("t", "{\"k\":\"const\",\"type\":\"[I\",\"value\":\"0\"}"), ret(load("t"))));
        only("V-CONST-1", doc("", "[I", "t:[I", assign("t", "{\"k\":\"const\",\"type\":\"[F\",\"value\":\"null\"}"), ret(load("t"))));
        only("V-CONST-1", doc("", "I", "t:I", assign("t", "{\"k\":\"const\",\"type\":\"I\",\"value\":\"null\"}"), ret(load("t"))));
    }

    @Test
    void aNullTestTakesAnArrayAndNothingElse() {
        valid(doc("a:[I", "I", "", iff(nullcmp("isnull", load("a")), arr(ret(i(0))), arr(ret(i(1))))));
        valid(doc("a:[[J", "I", "", iff(nullcmp("notnull", nul("[[J")), arr(ret(i(0))), arr(ret(i(1))))));
        only("V-NULL-1", doc("a:I", "I", "", iff(nullcmp("isnull", load("a")), arr(ret(i(0))), arr(ret(i(1))))));
        only("V-NULL-1", doc("a:[I", "I", "", iff(nullcmp("isnil", load("a")), arr(ret(i(0))), arr(ret(i(1))))));
    }

    @Test
    void theTypesOfParametersReturnsAndLocals() {
        // a parameter: the six leaves and an array of any of them, up to 255 dimensions
        String deepest = "[".repeat(255) + "J";
        for (String t : List.of("Z", "B", "S", "C", "I", "J", "[Z", "[[B", "[[[C", "[[J", deepest)) {
            // a boundary type needs its copy at entry (V-BOOL-1): what matters here is that the type is one
            Set<String> r = rules(document(method("x:" + t, "V", "", "", RETV)));
            assertTrue(!r.contains("V-TYP-1") && !r.contains("V-SIG-1"), t + " " + r);
        }
        for (String t : List.of("F", "D", "V", "[F", "[D", "[V", "Ljava/lang/Object;", "[Ljava/lang/String;", "[".repeat(256) + "I", "[", "")) {
            String text = document(method("x:I", "I", "", "", ret(i(0)))).replace("\"params\":[{\"name\":\"x\",\"type\":\"I\"", "\"params\":[{\"name\":\"x\",\"type\":" + q(t));
            assertTrue(rules(text).contains("V-TYP-1"), "a parameter of type " + t);
        }
        only("V-TYP-1", doc("x:I", "I", "t:B", assign("t", i(0)), ret(i(0))));
        only("V-TYP-1", doc("x:I", "I", "t:Z", assign("t", i(0)), ret(i(0))));
        assertTrue(rules(doc("x:I", "I", "t:V", ret(i(0)))).contains("V-TYP-1"));
        valid(doc("x:I", "I", "t:[[J", assign("t", nul("[[J")), ret(i(0))));
    }

    // ---- the boundary types (V-BOOL-1, V-RET-1) ----

    @Test
    void aNarrowParameterIsCopiedAtEntryByItsOwnConversion() {
        valid(doc("b:B", "I", "x:I", assign("x", conv("ofByte", load("b"))), ret(load("x"))));
        valid(doc("s:S,c:C", "I", "x:I,y:I", assign("x", conv("ofShort", load("s"))), assign("y", conv("ofChar", load("c"))), ret(binop("iadd", load("x"), load("y")))));
        reports("V-BOOL-1", doc("b:B", "I", "x:I", assign("x", conv("ofShort", load("b"))), ret(load("x"))));
        only("V-BOOL-1", doc("c:C", "I", "x:I", assign("x", conv("ofChar", load("c"))), ret(binop("iadd", load("x"), conv("ofChar", load("c"))))));
        // a body that does not start with the copy
        only("V-BOOL-1", doc("b:B", "I", "", ret(i(0))));
        // an array parameter has no copy
        valid(doc("a:[B", "I", "", nn("a"), ret(alen("a"))));
    }

    @Test
    void aMethodThatReturnsANarrowTypeReturnsItsOwnConversion() {
        String[][] ops = {{"Z", "toBool"}, {"B", "toByte"}, {"S", "toShort"}, {"C", "toChar"}};
        for (String[] t : ops) {
            valid(doc("x:I", t[0], "", ret(conv(t[1], load("x")))));
            for (String[] other : ops) {
                if (!other[1].equals(t[1])) {
                    assertTrue(rules(doc("x:I", t[0], "", ret(conv(other[1], load("x"))))).contains("V-BOOL-1"), t[0] + " returns " + other[1]);
                }
            }
            assertTrue(rules(doc("x:I", t[0], "", ret(load("x")))).contains("V-RET-1"), t[0]);
            assertTrue(rules(doc("x:I", "I", "", ret(conv(t[1], load("x"))))).contains("V-BOOL-1"), t[1]);
        }
        // a narrowing that is not the whole value of the return
        assertTrue(rules(doc("x:I", "I", "", ret(binop("iadd", conv("toByte", load("x")), i(1))))).contains("V-BOOL-1"));
    }

    @Test
    void i2bI2sAndI2cAreOperationsOfAnIntInsideABody() {
        for (String op : List.of("i2b", "i2s", "i2c")) {
            valid(doc("x:I", "I", "", ret(conv(op, load("x")))));
            valid(doc("x:I", "I", "", ret(conv(op, conv(op, load("x"))))));
            only("V-TYPE-1", doc("x:I", "I", "", ret(conv(op, num("J", 1)))));
        }
    }

    @Test
    void returnHasAValueExactlyWhenTheMethodReturnsAType() {
        valid(doc("", "V", "", RETV));
        only("V-RET-1", doc("", "V", "", ret(i(0))));
        only("V-RET-1", doc("", "I", "", RETV));
        only("V-RET-1", doc("a:[I", "[J", "", ret(load("a"))));
        valid(doc("a:[I", "[I", "", ret(load("a"))));
        valid(doc("", "[I", "", ret(nul("[I"))));
    }

    // ---- use before assignment, now through places ----

    @Test
    void aPlaceOrAnAlenOfALocalThatIsNotAssignedIsAUseBeforeAssignment() {
        only("V-USE-2", doc("n:I", "I", "t:[I", nn("t"), assign("t", nul("[I")), ret(i(0))));
        valid(doc("n:I", "I", "t:[I", assign("t", nul("[I")), nn("t"), ret(i(0))));
    }

    @Test
    void aLoadOfAnUnassignedLocalInsideAPlaceOrACountIsReported() {
        // `u` is read by the index of a heap read before it is assigned
        String text = doc("a:[I", "I", "u:I,t:I", nn("a"), ci("a", load("u")), assign("t", read("a", load("u"))), assign("u", i(0)), ret(load("t")));
        assertTrue(rules(text).contains("V-USE-2"), rules(text).toString());
        // a count that reads it
        assertTrue(rules(doc("", "[I", "n:I,t:[I", ns(load("n")), assign("t", newarray("[I", load("n"))), assign("n", i(1)), ret(load("t")))).contains("V-USE-2"));
        // the array of a check that is only assigned afterwards
        assertTrue(rules(doc("", "V", "t:[I", nn("t"), assign("t", nul("[I")), RETV)).contains("V-USE-2"));
        valid(doc("n:I", "I", "t:[I", ns(load("n")), assign("t", newarray("[I", load("n"))), nn("t"), ret(alen("t"))));
    }

    // ---- reasons ----

    @Test
    void nullElementsHasAnAtAndNoDetail() {
        String refused = "{\"schema\":\"achates-ir/0.1\",\"methods\":[{\"id\":\"p.A#f(I)[[I\",\"compiler\":\"javac\",\"refused\":[{\"code\":\"NULL_ELEMENTS\",\"at\":3,\"line\":5}]}]}\n";
        valid(refused);
        assertEquals(Set.of("V-RSN-4"), rules(refused.replace(",\"at\":3,\"line\":5", "")));
        // a line stays only with its at (section 7): without the at, the reason breaks V-RSN-4 and V-SYN-2
        assertEquals(Set.of("V-RSN-4", "V-SYN-2"), rules(refused.replace("\"at\":3,", "")));
        assertEquals(Set.of("V-RSN-3"), rules(refused.replace("\"at\":3,", "\"detail\":\"anewarray\",\"at\":3,")));
    }

    // ---- depth (3.4) ----

    private static final String LOAD_I = load("i");
    private static final String LOAD_N = load("n");

    /** {@code depth} levels of {@code ineg} around {@code leaf}. */
    private static String negs(int depth, String leaf) {
        return DeepDocs.negs(depth, leaf);
    }

    private static String reading(String index) {
        return doc("a:[I,i:I", "I", "t:I", nn("a"), ci("a", index), assign("t", read("a", index)), ret(load("t")));
    }

    @Test
    void aHeapReadCountsOneLevelAboveItsIndex() {
        valid(reading(negs(63, LOAD_I)));
        // the check.index holds the index at its own depth (64 is allowed), the read one level more (65 is not)
        assertEquals(List.of("/methods/0/body/2/value"), pointers(reading(negs(64, LOAD_I))));
        assertEquals(Set.of("V-SYN-4"), rules(reading(negs(64, LOAD_I))));
    }

    @Test
    void aStoreHasTheLargerDepthOfItsIndexAndItsValue() {
        valid(doc("a:[I,i:I", "V", "", nn("a"), ci("a", negs(64, LOAD_I)), store(elem("a", negs(64, LOAD_I)), negs(64, LOAD_I)), RETV));
        assertEquals(List.of("/methods/0/body/1/index", "/methods/0/body/2/place/index"),
                pointers(doc("a:[I,i:I", "V", "", nn("a"), ci("a", negs(65, LOAD_I)), store(elem("a", negs(65, LOAD_I)), i(0)), RETV)));
        assertEquals(List.of("/methods/0/body/2/value"),
                pointers(doc("a:[I,i:I", "V", "", nn("a"), ci("a", load("i")), store(elem("a", load("i")), negs(65, LOAD_I)), RETV)));
    }

    @Test
    void anAllocationAndACheckCountOneLevelAboveTheirCounts() {
        valid(doc("n:I", "[I", "t:[I", ns(negs(63, LOAD_N)), assign("t", newarray("[I", negs(63, LOAD_N))), ret(load("t"))));
        assertEquals(List.of("/methods/0/body/0/length"), pointers(doc("n:I", "V", "", ns(negs(65, LOAD_N)), RETV)));
        valid(doc("n:I", "V", "", ns(negs(64, LOAD_N)), RETV));
        assertEquals(List.of("/methods/0/body/1/value"),
                pointers(doc("n:I", "[I", "t:[I", ns(negs(64, LOAD_N)), assign("t", newarray("[I", negs(64, LOAD_N))), ret(load("t")))));
        assertEquals(List.of("/methods/0/body/2/value"),
                pointers(doc("n:I", "[[I", "t:[[I", ns(load("n")), ns(negs(64, LOAD_N)), assign("t", multi("[[I", load("n"), negs(64, LOAD_N))), ret(load("t")))));
        // an alen is a leaf
        valid(doc("a:[I", "I", "", iff(nullcmp("isnull", load("a")), arr(ret(i(0))), arr(nn("a"), ret(alen("a"))))));
    }

    @Test
    void aNullTestCountsOneLevelAboveItsArgument() {
        // the argument is an int expression of depth 64, so the test is 65 deep (and nothing else of it is checked)
        assertEquals(List.of("/methods/0/body/0/cond"), pointers(doc("i:I", "I", "", iff(nullcmp("isnull", negs(64, LOAD_I)), arr(ret(i(0))), arr(ret(i(1)))))));
        assertEquals(Set.of("V-NULL-1"), rules(doc("i:I", "I", "", iff(nullcmp("isnull", negs(63, LOAD_I)), arr(ret(i(0))), arr(ret(i(1)))))));
    }

    // ---- the nesting of the worst documents of 3.5 ----

    private static int jsonNesting(String text) {
        int depth = 0;
        int max = 0;
        boolean inString = false;
        for (int k = 0; k < text.length(); k++) {
            char c = text.charAt(k);
            if (inString) {
                if (c == '\\') {
                    k++;
                } else if (c == '"') {
                    inString = false;
                }
            } else if (c == '"') {
                inString = true;
            } else if (c == '{' || c == '[') {
                max = Math.max(max, ++depth);
            } else if (c == '}' || c == ']') {
                depth--;
            }
        }
        return max;
    }

    @Test
    void theWorstNodesOfM3NestSixtySixLevelsBelowTheirStatement() {
        String i63 = negs(63, LOAD_I);
        String n63 = negs(63, LOAD_N);
        String read = reading(i63);
        String multi = doc("n:I", "[[I", "t:[[I", ns(load("n")), ns(n63), assign("t", multi("[[I", load("n"), n63)), ret(load("t")));
        String store = doc("a:[I,i:I", "V", "", nn("a"), ci("a", negs(64, LOAD_I)), store(elem("a", negs(64, LOAD_I)), load("i")), RETV);
        int deepest = 0;
        for (String text : List.of(read, multi, store)) {
            valid(text);
            deepest = Math.max(deepest, jsonNesting(text));
        }
        // a statement of level 1 in a body is at JSON level 5 and the deepest leaf is a place 66 levels below it (3.5)
        assertEquals(5 + 66, deepest);
    }
}
