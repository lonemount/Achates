package achates.ir;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertNotNull;
import static org.junit.jupiter.api.Assertions.assertNull;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertTrue;

import java.nio.charset.StandardCharsets;
import java.util.List;
import java.util.Optional;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/** Method ids and descriptors (section 2.2), the canonical writer's strings (section 9) and a hand-edited document. */
@Tag("fast")
class IdAndWriterTest {
    @Test
    void wellFormedIds() {
        for (String id : List.of("p.A#add(II)I", "Limbs#norm()J", "p.Outer$Inner#f(Lp/A;[[I)V", "a.b.C#<init>()V", "a.C#<clinit>()V", "a.C#f([Ljava/lang/String;)[J", "𝑥.Ａ#𝑥(Z)Z")) {
            assertNotNull(IrValidator.parseId(id), id);
        }
        assertEquals(List.of("I", "[[I", "Lp/A;", "V"), IrValidator.parseId("p.Outer$Inner#f(I[[ILp/A;)V"));
    }

    @Test
    void malformedIds() {
        for (String id : List.of("", "p.A.add(II)I", "#f()V", "p.A#(II)I", "p.A#add", "p.A#add(II", "p.A#add(II)", "p.A#add(II)II", "p.A#add(Q)I", "p.A#add(L;)I", "p.A#add(Lp//A;)I", "p.A#add(Lp/A)I",
                "p..A#f()V", ".A#f()V", "p.A.#f()V", "p.A#a b()V", "p.A#a;b()V", "p.A#<foo>()V", "p.A#f<>()V", "p/A#f()V", "p.A#f(II)I\n", "p.A#f(V)V", "p.A#add(" + "[".repeat(256) + "I)I")) {
            assertNull(IrValidator.parseId(id), "[" + id + "]");
        }
    }

    @Test
    void namesAreCompared() {
        assertFalse(IrValidator.validPart(""));
        assertFalse(IrValidator.validPart("a\u007f"));
        assertTrue(IrValidator.validPart("a$b"));
    }

    @Test
    void theOrderOfIdsIsTheOrderOfUtf8Bytes() {
        // U+FF21 (3 bytes, EF BC A1) sorts before U+1D465 (4 bytes, F0 9D 91 A5); UTF-16 order says the opposite.
        assertTrue(IrValidator.compareUtf8("Ａ", "𝑥") < 0);
        assertTrue("Ａ".compareTo("𝑥") > 0);
    }

    @Test
    void stringsAreEscapedAsSectionNineSays() {
        StringBuilder sb = new StringBuilder();
        IrWriter.string(sb, "a\"b\\c/d\u0001\u001f\n é 𝑥\u007f");
        assertEquals("\"a\\\"b\\\\c/d\\u0001\\u001f\\u000a é 𝑥\u007f\"", sb.toString());
    }

    private static Ir.Document refusedWithDetail(String id, String detail) {
        return new Ir.Document(List.of(new Ir.Refused(id, Ir.Compiler.javac, List.of(
                new Ir.Reason("UNSUPPORTED_TYPE", Optional.of(detail), Optional.empty(), Optional.empty())))));
    }

    @Test
    void aStringWithAnUnpairedSurrogateCannotBeWritten() {
        // section 9, rule 3: String.getBytes would write each of these as "?", the bytes of another string
        char hi = '\uD835';
        char lo = '\uDC65';
        for (String detail : List.of("Lp/A\uD800;", "\uDC00", "x\uDBFF", String.valueOf(lo) + hi, "" + hi + hi + lo, "" + hi + 'x' + lo, "" + lo + lo)) {
            IllegalArgumentException e = assertThrows(IllegalArgumentException.class, () -> IrWriter.write(refusedWithDetail("p.A#f()V", detail)), detail);
            assertTrue(e.getMessage().contains("unpaired surrogate") && e.getMessage().contains("section 9"), e.getMessage());
            assertThrows(IllegalArgumentException.class, () -> IrWriter.text(refusedWithDetail("p.A#f()V", detail)), detail);
            assertThrows(IllegalArgumentException.class, () -> IrWriter.string(new StringBuilder(), detail), detail);
        }
        // in an id too (a lifted method's id is written the same way)
        assertThrows(IllegalArgumentException.class, () -> IrWriter.write(refusedWithDetail("p.A#f\uDC00(I)I", "I")));
        assertThrows(IllegalArgumentException.class, () -> IrWriter.write(refusedWithDetail("p.A\uD800#f(I)I", "I")));
    }

    @Test
    void aSurrogatePairIsWrittenAsOneCharacterAndReadBackEqual() throws Exception {
        String pair = "" + '\uD835' + '\uDC65';
        Ir.Document doc = refusedWithDetail("p." + pair + "#f(I)I", "L" + pair + pair + ";");
        byte[] bytes = IrWriter.write(doc);
        assertTrue(new String(bytes, StandardCharsets.UTF_8).contains("\"L" + pair + pair + ";\""), new String(bytes, StandardCharsets.UTF_8));
        // U+1D465 is F0 9D 91 A5 in UTF-8
        assertTrue(indexOf(bytes, new byte[] {(byte) 0xf0, (byte) 0x9d, (byte) 0x91, (byte) 0xa5}) >= 0);
        assertEquals(doc, IrReader.read(bytes));
        assertEquals(List.of(), IrValidator.validate(bytes));
    }

    private static int indexOf(byte[] a, byte[] x) {
        outer:
        for (int i = 0; i + x.length <= a.length; i++) {
            for (int j = 0; j < x.length; j++) {
                if (a[i + j] != x[j]) {
                    continue outer;
                }
            }
            return i;
        }
        return -1;
    }

    @Test
    void aReasonHasALineOnlyWithAnAt() {
        // section 7: line "is absent when at is absent"
        String head = "{\"schema\":\"achates-ir/0.1\",\"methods\":[{\"id\":\"p.A#f()V\",\"compiler\":\"javac\",\"refused\":[";
        String tail = "]}]}\n";
        for (String reason : List.of("{\"code\":\"MONITOR\",\"line\":5}", "{\"code\":\"UNSUPPORTED_INSN\",\"detail\":\"iflt\",\"line\":1}", "{\"code\":\"INVOKEDYNAMIC\",\"line\":65535}")) {
            List<IrError> errors = IrValidator.validate((head + reason + tail).getBytes(StandardCharsets.UTF_8));
            assertEquals(1, errors.size(), errors.toString());
            assertEquals("V-SYN-2", errors.get(0).rule());
            assertEquals("/methods/0/refused/0/line", errors.get(0).pointer());
            assertThrows(IrException.class, () -> IrReader.read((head + reason + tail).getBytes(StandardCharsets.UTF_8)));
        }
        for (String reason : List.of("{\"code\":\"MONITOR\",\"at\":0,\"line\":5}", "{\"code\":\"MONITOR\",\"at\":3}", "{\"code\":\"MONITOR\"}")) {
            assertEquals(List.of(), IrValidator.validate((head + reason + tail).getBytes(StandardCharsets.UTF_8)), reason);
        }
    }

    @Test
    void aHandEditedDocumentIsReadAndWrittenCanonically() throws Exception {
        String edited = "\t{ \"methods\" : [ { \"body\" : [ {\"value\": {\"right\": {\"place\": {\"name\": \"b\", \"k\": \"local\"}, \"k\": \"load\"}, \"op\": \"iadd\","
                + " \"left\": {\"k\": \"load\", \"place\": {\"k\": \"local\", \"name\": \"a\"}}, \"k\": \"binop\"}, \"k\": \"return\"} ],"
                + " \"locals\": [], \"ret\": {\"unsigned\": false, \"type\": \"I\", \"nullable\": false},"
                + " \"params\": [ {\"name\": \"a\", \"type\": \"I\", \"nullable\": false, \"unsigned\": false}, {\"type\": \"I\", \"name\": \"b\", \"nullable\": false, \"unsigned\": false} ],"
                + " \"compiler\": \"javac\", \"id\": \"p.A#add(II)I\" } ], \"schema\": \"achates-ir/0.1\" }\r\n";
        Ir.Document doc = IrReader.read(edited.getBytes(StandardCharsets.UTF_8));
        Ir.Lifted m = (Ir.Lifted) doc.methods().get(0);
        assertEquals(Optional.empty(), m.body().get(0).line());
        String text = IrWriter.text(doc);
        assertTrue(text.startsWith("{\n  \"schema\": \"achates-ir/0.1\",\n  \"methods\": [\n    {\n      \"id\": \"p.A#add(II)I\",\n      \"compiler\": \"javac\",\n      \"params\": [\n        {\"name\":\"a\""), text);
        assertTrue(text.endsWith("      \"body\": [\n        {\"k\":\"return\",\"value\":{\"k\":\"binop\",\"op\":\"iadd\",\"left\":{\"k\":\"load\",\"place\":{\"k\":\"local\",\"name\":\"a\"}},\"right\":{\"k\":\"load\",\"place\":{\"k\":\"local\",\"name\":\"b\"}}}}\n      ]\n    }\n  ]\n}\n"), text);
        assertEquals(doc, IrReader.read(text.getBytes(StandardCharsets.UTF_8)));
    }

    @Test
    void theReaderRefusesAnInvalidDocumentWithEveryError() {
        IrException e = assertThrows(IrException.class, () -> IrReader.read("{\"schema\":\"achates-ir/0.1\",\"methods\":[]}".getBytes(StandardCharsets.UTF_8)));
        assertEquals("V-DOC-2", e.errors().get(0).rule());
        assertTrue(e.getMessage().startsWith("V-DOC-2 - /methods: "), e.getMessage());
    }

    @Test
    void aDocumentOfAnotherSchemaStopsAtTheSchemaError() {
        List<IrError> errors = IrValidator.validate("{\"schema\":\"achates-ir/0.2\",\"methods\":[{\"nonsense\":1}]}".getBytes(StandardCharsets.UTF_8));
        assertEquals(1, errors.size());
        assertEquals("V-DOC-1", errors.get(0).rule());
        assertTrue(errors.get(0).message().contains("achates-ir/0.2") && errors.get(0).message().contains("achates-ir/0.1"));
    }
}
