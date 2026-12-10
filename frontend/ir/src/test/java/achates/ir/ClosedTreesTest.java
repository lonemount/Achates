package achates.ir;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertTrue;

import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.node.ObjectNode;
import java.nio.charset.StandardCharsets;
import java.util.List;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/** The record part of ir-spec 2.6.1 and 10f, independently of tests/casts and ownership. */
@Tag("fast")
class ClosedTreesTest {
    private static final String TREE = """
        {"schema":"achates-ir/0.1","methods":[{
          "id":"r.Use#tree(Lr/S;)I","compiler":"assembler",
          "params":[{"name":"s","type":"Lr/S;","nullable":false,"unsigned":false}],
          "ret":{"type":"I","nullable":false,"unsigned":false},"locals":[],
          "body":[{"k":"return","value":{"k":"const","type":"I","value":"0"}}]
        }],"classes":[
          {"name":"r.A","kind":"final","super":"r.M","fields":[]},
          {"name":"r.B","kind":"final","super":"r.S","fields":[]},
          {"name":"r.M","kind":"abstract","super":"r.S","fields":[],"sealed":true,"permitted":["r.A"]},
          {"name":"r.S","kind":"abstract","super":"java.lang.Object","fields":[],"sealed":true,"permitted":["r.M","r.B"]}
        ]}
        """;

    private static byte[] bytes(String s) { return s.getBytes(StandardCharsets.UTF_8); }

    private static void rule(String text, String rule) {
        List<IrError> errors = IrValidator.validate(bytes(text));
        assertTrue(errors.stream().anyMatch(e -> e.rule().equals(rule)), rule + ": " + errors);
    }

    @Test void recordsRoundTripAndListsReachOtherwiseUnusedVariants() throws Exception {
        assertEquals(List.of(), IrValidator.validate(bytes(TREE)));
        Ir.Document doc = IrReader.read(bytes(TREE));
        assertEquals(List.of("r.M", "r.B"), doc.classNamed("r.S").orElseThrow().permitted());
        assertTrue(doc.classNamed("r.M").orElseThrow().isSealed());
        assertFalse(doc.classNamed("r.A").orElseThrow().isSealed());
        assertEquals(doc, IrReader.read(IrWriter.write(doc)));
        String canonical = IrWriter.text(doc);
        assertTrue(canonical.contains("\"sealed\": true,\n      \"permitted\": [\"r.M\",\"r.B\"]"), canonical);
    }

    @Test void eachMarkedRecordMustMeetAllSixChecks() throws Exception {
        rule(TREE.replace("\"name\":\"r.M\",\"kind\":\"abstract\"", "\"name\":\"r.M\",\"kind\":\"final\""), "V-SEAL-1");
        rule(TREE.replace("[\"r.A\"]", "[]"), "V-SEAL-2");
        rule(TREE.replace("[\"r.A\"]", "[\"r.A\",\"r.A\"]"), "V-SEAL-2");
        rule(TREE.replace("[\"r.A\"]", "[\"r.Missing\"]"), "V-SEAL-2");
        rule(TREE.replace("[\"r.M\",\"r.B\"]", "[\"r.M\",\"r.B\",\"r.S\"]"), "V-SEAL-3");
        rule(TREE.replace("\"kind\":\"final\"", "\"kind\":\"class\""), "V-SEAL-4");
        rule(TREE.replace("\"super\":\"java.lang.Object\"", "\"super\":\"r.B\""), "V-SEAL-5");
        ObjectNode doc = (ObjectNode) SpecDoc.MAPPER.readTree(TREE);
        doc.withArray("classes").removeAll().add(SpecDoc.MAPPER.readTree("""
            {"name":"r.S","kind":"abstract","super":"r.S","fields":[],"sealed":true,"permitted":["r.S"]}
            """));
        List<IrError> cycle = IrValidator.validate(SpecDoc.MAPPER.writeValueAsBytes(doc));
        assertEquals(List.of("V-SEAL-6"), cycle.stream().map(IrError::rule).toList(), cycle.toString());
    }

    @Test void markerAndListAreOneSyntaxFormInValidatorAndSchema() throws Exception {
        MiniSchema schema = new MiniSchema(SpecDoc.MAPPER.readTree(getClass().getResourceAsStream("/achates/ir/achates-ir-0.1.schema.json")));
        for (String bad : List.of(TREE.replace("\"sealed\":true,", ""), TREE.replace(",\"permitted\":[\"r.A\"]", ""),
                TREE.replace("\"sealed\":true", "\"sealed\":false"), TREE.replace("[\"r.A\"]", "\"r.A\""),
                TREE.replace("[\"r.A\"]", "[3]"), TREE.replace("[\"r.A\"]", "[\"bad/name\"]"))) {
            rule(bad, "V-SEAL-SYN-1");
            JsonNode parsed = SpecDoc.MAPPER.readTree(bad);
            assertFalse(schema.accepts(parsed), bad);
        }
        assertTrue(schema.accepts(SpecDoc.MAPPER.readTree(TREE)));
    }

    @Test void unmarkedSuperclassCyclesRemainEarlierDocuments() {
        String cycle = TREE.substring(0, TREE.indexOf("\"classes\""))
                + "\"classes\":[{\"name\":\"r.S\",\"kind\":\"abstract\",\"super\":\"r.S\",\"fields\":[]}]}";
        assertEquals(List.of(), IrValidator.validate(bytes(cycle)));
    }
}
