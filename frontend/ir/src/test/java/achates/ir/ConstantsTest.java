package achates.ir;

import static org.junit.jupiter.api.Assertions.*;
import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import java.nio.charset.StandardCharsets;
import java.util.List;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/** Hand-written 2.7 records and adversarial violations of every 9a row; no lifter is involved. */
@Tag("fast")
class ConstantsTest {
    private static final ObjectMapper JSON = new ObjectMapper();
    private static final String ROWS = "{\"class\":\"p.T\",\"name\":\"F\",\"type\":\"[[I\",\"root\":2,\"arrays\":[{\"id\":0,\"type\":\"[I\",\"elements\":[\"1\",\"-2\"]},{\"id\":1,\"type\":\"[I\",\"elements\":[]},{\"id\":2,\"type\":\"[[I\",\"elements\":[0,1]}]}";

    static String scalar(String type, String value) {
        return "{\"class\":\"p.T\",\"name\":\"F\",\"type\":\"" + type + "\",\"value\":\"" + value + "\"}";
    }

    static String array(String type, String elements) {
        return "{\"class\":\"p.T\",\"name\":\"F\",\"type\":\"" + type + "\",\"root\":0,\"arrays\":[{\"id\":0,\"type\":\"" + type + "\",\"elements\":[" + elements + "]}]}";
    }

    static String doc(String... records) throws Exception {
        StringBuilder locals = new StringBuilder(), body = new StringBuilder();
        for (int i = 0; i < records.length; i++) {
            JsonNode r = JSON.readTree(records[i]);
            String t = r.path("type").asText("I");
            String access = t.startsWith("[") || t.equals("J") ? t : "I";
            if (i > 0) { locals.append(','); body.append(','); }
            locals.append("{\"name\":\"x").append(i).append("\",\"type\":\"").append(access).append("\"}");
            body.append("{\"k\":\"assign\",\"local\":\"x").append(i).append("\",\"value\":{\"k\":\"load\",\"place\":{\"k\":\"static\",\"class\":")
                .append(r.path("class")).append(",\"name\":").append(r.path("name")).append(",\"type\":").append(r.path("type")).append("}}}");
        }
        if (records.length > 0) { body.append(','); }
        body.append("{\"k\":\"return\",\"value\":{\"k\":\"const\",\"type\":\"I\",\"value\":\"0\"}}");
        return "{\"schema\":\"achates-ir/0.1\",\"methods\":[{\"id\":\"p.R#f()I\",\"compiler\":\"javac\",\"params\":[],\"ret\":{\"type\":\"I\",\"nullable\":false,\"unsigned\":false},\"locals\":[" + locals + "],\"body\":[" + body + "]}]" + (records.length == 0 ? "" : ",\"constants\":[" + String.join(",", records) + "]") + "}";
    }

    static byte[] bytes(String s) { return s.getBytes(StandardCharsets.UTF_8); }
    static void valid(String s) throws Exception {
        assertEquals(List.of(), IrValidator.validate(bytes(s)), s);
        Ir.Document d = IrReader.read(bytes(s));
        assertEquals(d, IrReader.read(IrWriter.write(d)));
        MiniSchema schema = new MiniSchema(JSON.readTree(ConstantsTest.class.getResourceAsStream("/achates/ir/achates-ir-0.1.schema.json")));
        assertTrue(schema.accepts(JSON.readTree(s)), "schema rejects valid constant document");
    }
    static void invalid(String s, String rule) {
        var errors = IrValidator.validate(bytes(s));
        assertTrue(errors.stream().anyMatch(e -> e.rule().equals(rule)), errors.toString());
        assertThrows(IrException.class, () -> IrReader.read(bytes(s)));
    }

    @Test void everyScalarAndLeafWidthHasExactRanges() throws Exception {
        String[] types = {"Z", "B", "S", "C", "I", "J"};
        String[] lo = {"0", "-128", "-32768", "0", "-2147483648", "-9223372036854775808"};
        String[] hi = {"1", "127", "32767", "65535", "2147483647", "9223372036854775807"};
        for (int i = 0; i < types.length; i++) {
            valid(doc(scalar(types[i], lo[i]))); valid(doc(scalar(types[i], hi[i])));
            valid(doc(array("[" + types[i], "\"" + lo[i] + "\",\"" + hi[i] + "\"")));
            invalid(doc(scalar(types[i], new java.math.BigInteger(lo[i]).subtract(java.math.BigInteger.ONE).toString())), "V-CST-2");
            invalid(doc(array("[" + types[i], "\"" + new java.math.BigInteger(hi[i]).add(java.math.BigInteger.ONE) + "\"")), "V-CST-2");
        }
        for (String value : List.of("01", "-0", "+1", "1.0", "null", "")) { invalid(doc(scalar("I", value)), "V-CST-2"); }
        invalid(doc(scalar("I", "0")).replace("\"value\":\"0\"}", "\"value\":0}"), "V-SYN-2");
    }

    @Test void treeOrderTypesAndIdentityAreValidatedBeforeTraversal() throws Exception {
        valid(doc(ROWS)); valid(doc(array("[I", "")));
        invalid(doc(ROWS.replace("\"root\":2", "\"root\":0")), "V-CST-3");
        invalid(doc(ROWS.replace("[0,1]", "[0,0]")), "V-CST-3");
        invalid(doc(ROWS.replace("[0,1]", "[1,0]")), "V-CST-3");
        invalid(doc(ROWS.replace("[0,1]", "[0]")), "V-CST-3");
        invalid(doc(ROWS.replace("[0,1]", "[0,2]")), "V-CST-3");
        invalid(doc(ROWS.replace("[0,1]", "[0,999999999999999999999999]")), "V-CST-3");
        invalid(doc(ROWS.replace("\"id\":1", "\"id\":0")), "V-CST-3");
        invalid(doc(ROWS.replace("\"type\":\"[I\"", "\"type\":\"[J\"")), "V-CST-3");
        invalid(doc(ROWS.replace("[0,1]", "[0,null]")), "V-SYN-2");
        invalid(doc(array("[I", "null")), "V-SYN-2");
        invalid(doc(array("[I", "\"null\"")), "V-CST-2");
    }

    @Test void dimensionsAreFlatAndBoundIsPerDeclaringClass() throws Exception {
        StringBuilder ns = new StringBuilder();
        for (int i = 0; i < 255; i++) {
            if (i > 0) { ns.append(','); }
            ns.append("{\"id\":").append(i).append(",\"type\":\"").append("[".repeat(i + 1)).append("I\",\"elements\":[").append(i == 0 ? "" : Integer.toString(i - 1)).append("]}");
        }
        valid(doc("{\"class\":\"p.T\",\"name\":\"F\",\"type\":\"" + "[".repeat(255) + "I\",\"root\":254,\"arrays\":[" + ns + "]}"));
        String thousand = String.join(",", java.util.Collections.nCopies(1024, "\"0\""));
        valid(doc(array("[I", thousand)));
        invalid(doc(array("[I", thousand + ",\"0\"")), "V-CST-4");
        String six = array("[I", String.join(",", java.util.Collections.nCopies(600, "\"0\"")));
        invalid(doc(six, six.replace("\"F\"", "\"G\"")), "V-CST-4");
        valid(doc(six, six.replace("p.T", "p.U")));
    }

    @Test void keysUseAllThreeComponentsAndUtf8Ordering() throws Exception {
        valid(doc(scalar("I", "1"), scalar("J", "2")));
        valid(doc(scalar("I", "1").replace("p.T", "p.\uE000"), scalar("I", "2").replace("p.T", "p.\uD800\uDC00")));
        invalid(doc(scalar("I", "1").replace("p.T", "p.\uD800\uDC00"), scalar("I", "2").replace("p.T", "p.\uE000")), "V-CST-1");
        invalid(doc(scalar("I", "1"), scalar("I", "1")), "V-CST-1");
        invalid(doc(scalar("I", "1").replace("\"F\"", "\"<clinit>\"")), "V-CST-1");
        invalid(doc(scalar("I", "1")).replace("\"constants\":[", "\"constants\":[],\"unexpected\":["), "V-CST-1");
        invalid(doc(scalar("I", "1")).replace(",\"constants\":[" + scalar("I", "1") + "]", ""), "V-STATIC-1");
        invalid(doc(scalar("I", "1")).replace("\"k\":\"static\",\"class\":\"p.T\"", "\"k\":\"static\",\"class\":\"p.U\""), "V-STATIC-1");
        String s = doc(scalar("I", "1"));
        int at = s.indexOf(",\"constants\"");
        invalid(s.substring(0, at) + s.substring(at).replace(scalar("I", "1"), scalar("I", "1") + "," + scalar("J", "2")), "V-CST-1");
    }

    @Test void canonicalConstantsAndStaticPlacesAreCompactAndOrdered() throws Exception {
        String s = doc(ROWS);
        String canonical = IrWriter.text(IrReader.read(bytes(s)));
        assertTrue(canonical.endsWith("  \"constants\": [" + ROWS + "]\n}\n"), canonical);
        assertTrue(canonical.contains("\"place\":{\"k\":\"static\",\"class\":\"p.T\",\"name\":\"F\",\"type\":\"[[I\"}"), canonical);
        String place = "{\"k\":\"static\",\"class\":\"p.T\",\"name\":\"F\",\"type\":\"[[I\"}";
        String oldReturn = "{\"k\":\"return\",\"value\":{\"k\":\"const\",\"type\":\"I\",\"value\":\"0\"}}";
        invalid(s.replace(oldReturn, "{\"k\":\"check.nonnull\",\"place\":" + place + "}," + oldReturn), "V-STATIC-1");
        invalid(s.replace(oldReturn, "{\"k\":\"store\",\"place\":" + place + ",\"value\":{\"k\":\"load\",\"place\":{\"k\":\"local\",\"name\":\"x0\"}}}," + oldReturn), "V-STATIC-1");
    }

    @Test void staticIsOnlyAWholeAssignmentReadAndClinitReasonNeedsAnOffset() throws Exception {
        String s = doc(scalar("I", "1"));
        String load = "{\"k\":\"load\",\"place\":{\"k\":\"static\",\"class\":\"p.T\",\"name\":\"F\",\"type\":\"I\"}}";
        invalid(s.replace(load, "{\"k\":\"unop\",\"op\":\"ineg\",\"arg\":" + load + "}"), "V-STATIC-1");
        String r = "{\"schema\":\"achates-ir/0.1\",\"methods\":[{\"id\":\"p.R#f()I\",\"compiler\":\"javac\",\"refused\":[{\"code\":\"CLINIT_SIDE_EFFECT\",\"at\":0}]}]}";
        valid(r); invalid(r.replace(",\"at\":0", ""), "V-RSN-4");
    }
}
