package achates.ir;

import static org.junit.jupiter.api.Assertions.*;

import com.fasterxml.jackson.databind.node.ArrayNode;
import com.fasterxml.jackson.databind.node.ObjectNode;
import java.nio.file.Files;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.regex.Pattern;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/** Tests of the approved structured equations, including the cases where a proof must be lost. */
@Tag("fast")
class NarrowingTest {
    private static final String COPY = """
        {"k":"assign","local":"s","value":{"k":"load","place":{"k":"local","name":"a"}}}
        """.strip();
    private static final String NARROW = """
        {"k":"assign","local":"x","value":{"k":"load","place":{"k":"local","name":"s"}},"narrow":true}
        """.strip();
    private static final String RET = "{\"k\":\"return\",\"value\":{\"k\":\"const\",\"type\":\"I\",\"value\":\"0\"}}";
    private static final String TEST = "{\"k\":\"test\",\"class\":\"r.A\",\"arg\":{\"k\":\"load\",\"place\":{\"k\":\"local\",\"name\":\"s\"}}}";

    private static Map<String, byte[]> examples() throws Exception {
        var matcher = Pattern.compile("<!-- example-m6: valid/([a-z0-9-]+) -->\\n```json\\n(.*?)\\n```", Pattern.DOTALL).matcher(Files.readString(SpecDoc.spec()));
        Map<String, byte[]> out = new LinkedHashMap<>();
        while (matcher.find()) out.put(matcher.group(1), matcher.group(2).getBytes(java.nio.charset.StandardCharsets.UTF_8));
        return out;
    }

    private static ObjectNode document(String statements) throws Exception {
        ObjectNode doc = (ObjectNode) SpecDoc.MAPPER.readTree(examples().get("m6-tree"));
        ((ObjectNode) doc.at("/methods/0")).set("body", SpecDoc.MAPPER.readTree("[" + statements + "]"));
        return doc;
    }

    private static String cond(String op, String left, String right) {
        return "{\"k\":\"cmp\",\"op\":\"" + op + "\",\"left\":" + left + ",\"right\":" + right + "}";
    }
    private static String integer(int n) { return "{\"k\":\"const\",\"type\":\"I\",\"value\":\"" + n + "\"}"; }
    private static String branch(String cond, String yes, String no) {
        return "{\"k\":\"if\",\"cond\":" + cond + ",\"then\":[" + yes + "],\"else\":[" + no + "]}";
    }
    private static String proving(String yes) { return branch(cond("icmpne", TEST, integer(0)), yes, RET); }

    private static void valid(ObjectNode doc) throws Exception {
        byte[] bytes = SpecDoc.MAPPER.writeValueAsBytes(doc);
        assertEquals(List.of(), IrValidator.validate(bytes), doc.toString());
        Ir.Document records = IrReader.read(bytes);
        assertEquals(records, IrReader.read(IrWriter.write(records)));
    }
    private static void unproved(ObjectNode doc) throws Exception {
        List<IrError> errors = IrValidator.validate(SpecDoc.MAPPER.writeValueAsBytes(doc));
        assertTrue(errors.stream().anyMatch(e -> e.rule().equals("V-NARROW-1")), errors.toString());
    }

    @Test void mergedExamplesAndEveryPatchOf10f() throws Exception {
        Map<String, byte[]> examples = examples();
        assertEquals(2, examples.size());
        MiniSchema schema = new MiniSchema(SpecDoc.MAPPER.readTree(getClass().getResourceAsStream("/achates/ir/achates-ir-0.1.schema.json")));
        for (byte[] example : examples.values()) {
            assertEquals(List.of(), IrValidator.validate(example));
            assertTrue(schema.accepts(SpecDoc.MAPPER.readTree(example)));
            Ir.Document read = IrReader.read(example);
            assertEquals(read, IrReader.read(IrWriter.write(read)));
        }
        String text = Files.readString(SpecDoc.spec());
        text = text.substring(text.indexOf("## 10f."), text.indexOf("## 11."));
        var patches = Pattern.compile("`([a-z0-9-]+): (set|delete|insert) (/[^ `]*)(?: ([^`]*))?`");
        int count = 0;
        for (String row : text.lines().filter(s -> s.startsWith("| `V-")).toList()) {
            String rule = row.substring(3, row.indexOf('`', 3));
            var matcher = patches.matcher(row);
            while (matcher.find()) {
                count++;
                var patch = new SpecDoc.Patch(rule, matcher.group(1), matcher.group(2), matcher.group(3), matcher.group(4), count, "10f");
                List<IrError> errors = IrValidator.validate(SpecDoc.apply(patch, examples));
                assertTrue(errors.stream().anyMatch(e -> e.rule().equals(rule)), patch + ": " + errors);
            }
        }
        assertEquals(17, count);
    }

    @Test void provingEdgesReadBothValuesAndWrittenOperandOrder() throws Exception {
        // Against zero: ne/gt prove on T, eq/le on F, lt/ge on neither. Reversing operands reverses the order relation.
        for (String op : List.of("icmpeq", "icmpne", "icmplt", "icmpge", "icmpgt", "icmple")) {
            for (boolean reversed : List.of(false, true)) for (boolean taken : List.of(false, true)) {
                String comparison = cond(op, reversed ? integer(0) : TEST, reversed ? TEST : integer(0));
                boolean proves = switch (op) {
                    case "icmpeq" -> !taken;
                    case "icmpne" -> taken;
                    case "icmplt" -> reversed && taken;
                    case "icmpge" -> reversed && !taken;
                    case "icmpgt" -> !reversed && taken;
                    default -> !reversed && !taken;
                };
                ObjectNode doc = document(COPY + "," + branch(comparison, taken ? NARROW + "," + RET : RET, taken ? RET : NARROW + "," + RET));
                if (proves) valid(doc); else unproved(doc);
            }
        }
        valid(document(COPY + "," + branch(cond("icmpeq", TEST, integer(1)), NARROW + "," + RET, RET)));
        unproved(document(COPY + "," + branch(cond("icmpne", TEST, integer(-1)), NARROW + "," + RET, RET)));
        unproved(document(COPY + "," + branch(cond("icmplt", TEST, integer(2)), NARROW + "," + RET, RET)));
    }

    @Test void copiesShareFactsAndOverwritesDetachOnlyTheirTarget() throws Exception {
        ObjectNode copy = document(COPY + "," + COPY.replace("\"local\":\"s\"", "\"local\":\"t\"").replace("\"name\":\"a\"", "\"name\":\"s\"") + ","
                + proving(COPY.replace("\"name\":\"a\"", "\"name\":\"b\"") + "," + NARROW.replace("\"name\":\"s\"", "\"name\":\"t\"") + "," + RET));
        ArrayNode locals = (ArrayNode) copy.at("/methods/0/locals");
        locals.insert(1, SpecDoc.MAPPER.readTree("{\"name\":\"t\",\"type\":\"Lr/S;\"}"));
        valid(copy);
        unproved(document(COPY + "," + proving(COPY.replace("\"name\":\"a\"", "\"name\":\"b\"") + "," + NARROW + "," + RET)));
    }

    @Test void meetingsDoNotRetainFactsFromOneEdgeOrFromStoredIntTests() throws Exception {
        unproved(document(COPY + "," + branch(cond("icmpne", TEST, integer(0)), "", "") + "," + NARROW + "," + RET));
        ObjectNode saved = document(COPY + ",{\"k\":\"assign\",\"local\":\"tag\",\"value\":" + TEST + "},"
                + branch(cond("icmpne", "{\"k\":\"load\",\"place\":{\"k\":\"local\",\"name\":\"tag\"}}", integer(0)), NARROW + "," + RET, RET));
        ((ArrayNode) saved.at("/methods/0/locals")).insert(1, SpecDoc.MAPPER.readTree("{\"name\":\"tag\",\"type\":\"I\"}"));
        unproved(saved);
        unproved(document(COPY + ",{\"k\":\"switch\",\"selector\":" + TEST + ",\"cases\":[{\"keys\":[\"1\"],\"body\":[" + NARROW + "," + RET + "]}],\"default\":[" + RET + "]}"));
    }

    @Test void loopsUseTheGreatestFixpointAndBreaksCarryTheirOwnState() throws Exception {
        String jump = branch(cond("icmpeq", integer(0), integer(0)), "{\"k\":\"break\",\"target\":0}", "{\"k\":\"continue\",\"target\":0}");
        valid(document(COPY + "," + proving("{\"k\":\"loop\",\"id\":0,\"body\":[" + NARROW + "," + jump + "]}," + RET)));
        String killed = jump.replace("{\"k\":\"continue\",\"target\":0}", COPY.replace("\"name\":\"a\"", "\"name\":\"b\"") + ",{\"k\":\"continue\",\"target\":0}");
        unproved(document(COPY + "," + proving("{\"k\":\"loop\",\"id\":0,\"body\":[" + NARROW + "," + killed + "]}," + RET)));
        valid(document(COPY + ",{\"k\":\"block\",\"id\":0,\"body\":[" + branch(cond("icmpne", TEST, integer(0)), "{\"k\":\"break\",\"target\":0}", RET) + "]}," + NARROW + "," + RET));
    }

    @Test void outlinesAreReadAtTheirCallSite() throws Exception {
        ObjectNode doc = document(COPY + "," + proving("{\"k\":\"outlined\",\"outline\":0}"));
        ObjectNode method = (ObjectNode) doc.at("/methods/0");
        method.set("outlines", SpecDoc.MAPPER.readTree("[{\"id\":0,\"body\":[" + NARROW + "," + RET + "]}]"));
        valid(doc);
        ((ObjectNode) doc.at("/methods/0/body/1/cond")).put("op", "icmpeq");
        unproved(doc);
    }

    @Test void heapReadsAndAssigningCallsKillTheirTargetsProofs() throws Exception {
        ObjectNode heap = document(COPY + "," + proving("{\"k\":\"check.nonnull\",\"place\":{\"k\":\"local\",\"name\":\"h\"}},"
                + "{\"k\":\"assign\",\"local\":\"s\",\"value\":{\"k\":\"load\",\"place\":{\"k\":\"field\",\"base\":{\"k\":\"local\",\"name\":\"h\"},\"class\":\"r.H\",\"name\":\"ref\"}}}," + NARROW + "," + RET));
        ((ObjectNode) heap.at("/methods/0")).put("id", "r.Use#tag(Lr/A;Lr/B;Lr/H;)I");
        ((ArrayNode) heap.at("/methods/0/params")).add(SpecDoc.MAPPER.readTree("{\"name\":\"h\",\"type\":\"Lr/H;\",\"nullable\":false,\"unsigned\":false}"));
        heap.withArray("classes").insert(2, SpecDoc.MAPPER.readTree("""
            {"name":"r.H","kind":"final","super":"java.lang.Object","fields":[{"name":"ref","type":"Lr/S;","final":false,"nullable":false,"unsigned":false}]}
            """));
        unproved(heap);
        ObjectNode call = document(COPY + "," + proving("{\"k\":\"assign\",\"local\":\"s\",\"value\":{\"k\":\"call\",\"target\":\"r.Use#get()Lr/S;\",\"args\":[]}}," + NARROW + "," + RET));
        call.withArray("methods").insert(0, SpecDoc.MAPPER.readTree("""
            {"id":"r.Use#get()Lr/S;","compiler":"assembler","params":[],"ret":{"type":"Lr/S;","nullable":false,"unsigned":false},"locals":[],
             "body":[{"k":"return","value":{"k":"const","type":"Lr/S;","value":"null"}}]}
            """));
        unproved(call);
    }

    @Test void aTestTargetDoesNotSeedAnUnrelatedClassRecord() throws Exception {
        ObjectNode doc = document(COPY + "," + NARROW.replace("\"local\":\"x\"", "\"local\":\"tag\"")
                .replace("{\"k\":\"load\",\"place\":{\"k\":\"local\",\"name\":\"s\"}}", TEST.replace("r.A", "r.Z"))
                .replace(",\"narrow\":true", "") + "," + RET);
        ((ObjectNode) doc.at("/methods/0/locals/1")).put("name", "tag").put("type", "I");
        doc.withArray("classes").add(SpecDoc.MAPPER.readTree("{\"name\":\"r.Z\",\"kind\":\"final\",\"super\":\"java.lang.Object\",\"fields\":[]}"));
        List<IrError> errors = IrValidator.validate(SpecDoc.MAPPER.writeValueAsBytes(doc));
        assertTrue(errors.stream().anyMatch(e -> e.rule().equals("V-TEST-1")), errors.toString());
        assertTrue(errors.stream().anyMatch(e -> e.rule().equals("V-CLS-2") && e.pointer().equals("/classes/4")), errors.toString());
    }

    @Test void testOperandsStillObeyDefiniteAssignmentAndDepth() throws Exception {
        ObjectNode doc = document(proving(NARROW + "," + RET) + "," + COPY); // also violates reachability; V-USE-2 must still read through test
        List<IrError> errors = IrValidator.validate(SpecDoc.MAPPER.writeValueAsBytes(doc));
        assertTrue(errors.stream().anyMatch(e -> e.rule().equals("V-USE-2")), errors.toString());
        String deep = TEST;
        for (int i = 0; i < Ir.MAX_EXPR_DEPTH; i++) deep = "{\"k\":\"unop\",\"op\":\"ineg\",\"arg\":" + deep + "}";
        ObjectNode tooDeep = document(COPY + "," + NARROW.replace("\"local\":\"x\"", "\"local\":\"n\"").replace("\"narrow\":true", "\"line\":1").replace("{\"k\":\"load\",\"place\":{\"k\":\"local\",\"name\":\"s\"}}", deep) + "," + RET);
        ((ObjectNode) tooDeep.at("/methods/0/locals/1")).put("name", "n").put("type", "I");
        assertTrue(IrValidator.validate(SpecDoc.MAPPER.writeValueAsBytes(tooDeep)).stream().anyMatch(e -> e.rule().equals("V-SYN-4")));
    }
}
