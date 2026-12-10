package achates.ir;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertTrue;

import java.nio.charset.StandardCharsets;
import java.util.List;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/** KN5 / V-FLAG-1: flags widen only the specified slots of an entirely Kotlin document. */
@Tag("fast")
class FlagsTest {
    private static String method(String type, String name, String flag) {
        return """
                {"id":"p.A#f(%s)V","compiler":"kotlinc","params":[
                {"name":"%s","type":"%s","nullable":%s,"unsigned":%s}],
                "ret":{"type":"V","nullable":false,"unsigned":false},"locals":%s,"body":[%s{"k":"return"}]}
                """.formatted(type, name, type, flag.equals("nullable"), flag.equals("unsigned"),
                        List.of("Z", "B", "S", "C").contains(type) ? "[{\"name\":\"copy\",\"type\":\"I\"}]" : "[]",
                        List.of("Z", "B", "S", "C").contains(type) ? "{\"k\":\"assign\",\"local\":\"copy\",\"value\":{\"k\":\"conv\",\"op\":\"of"
                                + (type.equals("Z") ? "Bool" : type.equals("B") ? "Byte" : type.equals("S") ? "Short" : "Char")
                                + "\",\"arg\":{\"k\":\"load\",\"place\":{\"k\":\"local\",\"name\":\"" + name + "\"}}}}," : "");
    }

    private static String doc(String methods) {
        return "{\"schema\":\"achates-ir/0.1\","
                + (methods.contains("Lp/A;") ? "\"classes\":[{\"name\":\"p.A\",\"kind\":\"final\",\"super\":\"java.lang.Object\",\"fields\":[]}]," : "")
                + "\"methods\":[" + methods + "]}";
    }

    private static List<IrError> errors(String json) {
        return IrValidator.validate(json.getBytes(StandardCharsets.UTF_8));
    }

    private static void flagError(String json) {
        assertTrue(errors(json).stream().anyMatch(e -> e.rule().equals("V-FLAG-1")), errors(json).toString());
    }

    @Test
    void allowedParameterTypesAndStaticParameterNamedThis() throws Exception {
        for (String type : List.of("[I", "[[Z", "Lp/A;")) {
            String json = doc(method(type, "this", "nullable"));
            assertEquals(List.of(), errors(json), type);
            assertTrue(((Ir.Lifted) IrReader.read(json.getBytes(StandardCharsets.UTF_8)).methods().get(0)).params().get(0).nullable());
        }
        for (String type : List.of("B", "S", "I", "J")) {
            assertEquals(List.of(), errors(doc(method(type, "n", "unsigned"))), type);
        }
    }

    @Test
    void everyOtherCompilerAndMixedRefusedMethodsForbidTrueFlags() {
        String m = method("[I", "a", "nullable");
        for (String compiler : List.of("javac", "ecj", "assembler")) {
            flagError(doc(m.replace("kotlinc", compiler)));
            flagError(doc(m + ", {\"id\":\"p.A#z()V\",\"compiler\":\"" + compiler
                    + "\",\"refused\":[{\"code\":\"MONITOR\"}]}"));
        }
        assertEquals(List.of(), errors(doc(m + ", {\"id\":\"p.A#z()V\",\"compiler\":\"kotlinc\",\"refused\":[{\"code\":\"MONITOR\"}]}")));
    }

    @Test
    void forbiddenDescriptorSlotsAndReceiver() {
        for (String type : List.of("Z", "B", "S", "C", "I", "J")) flagError(doc(method(type, "n", "nullable")));
        for (String type : List.of("Z", "C", "[I", "Lp/A;")) flagError(doc(method(type, "n", "unsigned")));
        String receiver = method("Lp/A;", "this", "nullable").replace("#f(Lp/A;)V", "#f()V");
        flagError(doc(receiver));
        flagError(doc(method("I", "n", "").replace("\"type\":\"V\",\"nullable\":false", "\"type\":\"V\",\"nullable\":true")));
    }

    @Test
    void fieldFlagsReadTheWholeDocumentAndRetainsBooleanShape() throws Exception {
        String m = method("Lp/A;", "this", "").replace("#f(Lp/A;)V", "#f()V");
        String prefix = "{\"schema\":\"achates-ir/0.1\",\"classes\":[{\"name\":\"p.A\",\"kind\":\"final\",\"super\":\"java.lang.Object\",\"fields\":["
                + "{\"name\":\"w\",\"type\":\"[I\",\"final\":false,\"nullable\":true,\"unsigned\":false}]}],\"methods\":[";
        assertEquals(List.of(), errors(prefix + m + "]}"));
        flagError(prefix + m.replace("kotlinc", "javac") + "]}");
        flagError(prefix.replace("\"type\":\"[I\"", "\"type\":\"I\"") + m + "]}");
        String invalid = doc(method("[I", "a", "nullable")).replace("\"nullable\":true", "\"nullable\":1");
        assertTrue(errors(invalid).stream().anyMatch(e -> e.rule().equals("V-SYN-2")));
        assertFalse(errors(invalid).isEmpty());
    }
}
