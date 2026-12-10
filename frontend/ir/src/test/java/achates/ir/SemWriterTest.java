package achates.ir;

import static org.junit.jupiter.api.Assertions.*;

import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.node.ObjectNode;
import java.net.URL;
import java.net.URLClassLoader;
import java.util.ArrayList;
import java.util.List;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

@Tag("fast")
class SemWriterTest {
    @Test
    void initializationHasNoOrderDependency() throws Exception {
        // Every run gets new static state. Prim-first reproduced m8-t5t's null Type.I/ConvOp.arg.
        for (String first : List.of("Prim", "Type", "ConvOp", "BinOp", "UnOp", "CmpOp", "ArrayType", "ClassType")) {
            URL classes = Ir.class.getProtectionDomain().getCodeSource().getLocation();
            try (var loader = new URLClassLoader(new URL[]{classes}, ClassLoader.getPlatformClassLoader())) {
                Class.forName("achates.ir.Ir$" + first, true, loader);
                Class<?> type = Class.forName("achates.ir.Ir$Type", true, loader);
                for (String p : List.of("I", "J", "Z", "B", "S", "C", "V")) {
                    Object value = type.getField(p).get(null);
                    assertNotNull(value, first + " then " + p);
                    assertEquals(p, type.getMethod("descriptor").invoke(value));
                }
                Class<?> conv = Class.forName("achates.ir.Ir$ConvOp", true, loader);
                for (Object op : conv.getEnumConstants()) {
                    assertNotNull(conv.getMethod("arg").invoke(op), first + " " + op);
                    assertNotNull(conv.getMethod("result").invoke(op), first + " " + op);
                }
            }
        }
    }

    @Test
    void projectionRemovesOnlySourceMetadataFromEverySpecExample() throws Exception {
        for (var example : SpecDoc.examples().entrySet()) {
            Ir.Document doc = IrReader.read(example.getValue());
            JsonNode expected = SpecDoc.MAPPER.readTree(IrWriter.write(doc));
            removeMetadata(expected);
            assertEquals(expected, SpecDoc.MAPPER.readTree(IrWriter.projection(doc)), example.getKey());
            String lean = IrLeanWriter.text(doc, digest(doc));
            assertEquals(lean, IrLeanWriter.text(doc, digest(doc)), example.getKey());
            assertTrue(lean.contains("def doc : _root_.Sem.Ir.Doc"));
        }
    }

    private static String digest(Ir.Document doc) throws Exception {
        return java.util.HexFormat.of().formatHex(java.security.MessageDigest.getInstance("SHA-256").digest(IrWriter.write(doc)));
    }

    private static void removeMetadata(JsonNode n) {
        if (n instanceof ObjectNode o) o.remove(List.of("compiler", "line", "at"));
        n.forEach(SemWriterTest::removeMetadata);
    }

    @Test
    void invalidDocumentsAreRefusedBeforeATermIsReturned() throws Exception {
        Ir.Document good = IrReader.read(SpecDoc.examples().get("add"));
        var methods = new ArrayList<>(good.methods());
        methods.add(good.methods().getFirst());
        assertThrows(IllegalArgumentException.class, () -> IrLeanWriter.text(new Ir.Document(methods), digest(good)));
    }

    @Test
    void digestIsSuppliedAndMustBeExactlyLowerCaseHex() throws Exception {
        Ir.Document doc = IrReader.read(SpecDoc.examples().get("add"));
        String supplied = "0123456789abcdef".repeat(4);
        assertTrue(IrLeanWriter.text(doc, supplied).contains("def sha256 : _root_.String := \"" + supplied + "\""));
        for (String bad : List.of("", "a".repeat(63), "a".repeat(65), "A".repeat(64), "g".repeat(64), supplied + "\n")) {
            assertThrows(IllegalArgumentException.class, () -> IrLeanWriter.text(doc, bad), bad);
        }
        assertThrows(IllegalArgumentException.class, () -> IrLeanWriter.text(doc, null));
    }

    @Test
    void anEscapeEndingInAHexLetterEscapesTheFollowingAsciiLetter() throws Exception {
        var doc = new Ir.Document(List.of(new Ir.Refused("p.A#Kxiom()V", Ir.Compiler.javac,
                List.of(new Ir.Reason("UNSUPPORTED_INSN", java.util.Optional.of("KXIOM Kzxiom ſoo K1"),
                        java.util.Optional.empty(), java.util.Optional.empty())))));
        String term = IrLeanWriter.text(doc, digest(doc));
        assertTrue(term.contains("\\u212a\\x78iom"), term);
        assertTrue(term.contains("\\u212a\\x58IOM"), term);
        assertTrue(term.contains("\\u212a\\x7a\\x78iom"), term);
        assertTrue(term.contains("\\u017f\\x6f\\x6f"), term);
        assertTrue(term.contains("\\u212a1"), term);
    }
}
