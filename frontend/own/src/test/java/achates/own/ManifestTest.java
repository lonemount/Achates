package achates.own;

import static achates.own.T.at;
import static achates.own.T.conv;
import static achates.own.T.get;
import static achates.own.T.iff;
import static achates.own.T.m;
import static achates.own.T.n;
import static achates.own.T.ne;
import static achates.own.T.put;
import static achates.own.T.putRow;
import static achates.own.T.ret;
import static achates.own.T.retVoid;
import static achates.own.T.setCall;
import static achates.own.T.v;
import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertTrue;

import achates.ir.Ir;
import achates.ir.IrWriter;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.security.MessageDigest;
import java.util.HexFormat;
import java.util.List;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/**
 * The manifest of docs/ownership.md section 8: its members, their order, its form byte for byte, the digest of the IR document, and the example of that
 * section as the checker writes it.
 */
@Tag("fast")
class ManifestTest {
    // ---- the example of section 8, byte for byte -----------------------------------------------------------------------------------

    /** The methods that the example's entries are of, from the sources that section 8 gives. */
    private static Ir.Document example() {
        T.M callsTwice = m("callsTwice").p("n", "I").ret("I").local("x", "I").local("y", "I")
                .body(setCall("x", "p.A#twice(I)I", v("n")), setCall("y", "p.A#twice(I)I", v("x")), ret(v("y")));
        T.M twice = m("twice").p("n", "I").ret("I").body(ret(T.add(v("n"), v("n"))));
        // if (f) { a[0] = b[0]; } else { c[0] = (int) h + (int) (w >> 3); }
        Ir.Expr sum = T.add(v("h_c"), conv(Ir.ConvOp.l2i, T.bin(Ir.BinOp.lshr, v("w"), n(3))));
        T.M put = m("put").p("a", "[I").p("b", "[I").p("c", "[I").p("f", "Z").p("h", "C").p("w", "J").local("t", "I")
                .body(iff(ne(v("f_c"), n(0)), T.seq(get("t", "b", n(0)), put("a", n(0), v("t"))), T.seq(put("c", n(0), sum))), retVoid());
        T.M rowAlias = m("rowAlias").p("m", "[[I").local("t1", "[I").body(get("t1", "m", n(1)), at(7, putRow("m", n(0), "t1")), retVoid());
        return T.doc(callsTwice, twice, put, rowAlias);
    }

    private static String exampleOfTheSpec() throws Exception {
        String spec = Files.readString(Path.of(System.getProperty("achates.ownership")), StandardCharsets.UTF_8);
        int at = spec.indexOf("**An example.**");
        assertTrue(at > 0, "no example in section 8");
        Matcher mt = Pattern.compile("```json\\n(.*?)```", Pattern.DOTALL).matcher(spec.substring(at));
        assertTrue(mt.find(), "no json block in the example");
        return mt.group(1);
    }

    @Test
    void theExampleOfSection8IsWhatTheCheckerWrites() throws Exception {
        byte[] ir = IrWriter.write(example());
        Checked c = T.check(example());
        String text = new String(c.manifestBytes(), StandardCharsets.UTF_8);
        String digest = HexFormat.of().formatHex(MessageDigest.getInstance("SHA-256").digest(ir));
        assertTrue(text.contains("\"ir_sha256\": \"" + digest + "\""), "the digest is that of the IR bytes");
        // the example is cut to three entries (`twice` is the callee of the first) and keeps a placeholder for the digest
        String ours = text.replace(digest, "<64 hexadecimal digits>");
        int twice = ours.indexOf("    {\n      \"id\": \"p.A#twice(I)I\"");
        assertTrue(twice > 0);
        int end = ours.indexOf("    }\n", twice) + "    }\n".length();
        String cut = ours.substring(0, twice).replaceAll(",\\n$", "\n") + ours.substring(end);
        assertEquals(exampleOfTheSpec(), cut);
    }

    // ---- the form ----------------------------------------------------------------------------------------------------------------------

    @Test
    void theFormHasNoTabsNoTrailingSpacesNoCarriageReturnsAndOneFinalLineEnd() {
        String text = T.text(T.check(example()));
        assertFalse(text.contains("\t"));
        assertFalse(text.contains("\r"));
        assertFalse(Pattern.compile(" \\n").matcher(text).find(), "a trailing space");
        assertTrue(text.endsWith("}\n") && !text.endsWith("\n\n"));
        assertFalse(text.startsWith("\uFEFF"));
        assertTrue(text.startsWith("{\n  \"schema\": \"achates-manifest/0.1\",\n  \"ir_sha256\": \""));
    }

    @Test
    void theMembersOfAnAcceptedEntryAreInTheOrderOfTheText() {
        String text = T.text(T.check(m("f").p("a", "[I").body(retVoid())));
        List<String> order = List.of("\"id\"", "\"lean\"", "\"status\"", "\"reads\"", "\"writes\"", "\"returns\"", "\"assumes\"", "\"externals\"", "\"callees\"", "\"hazards\"");
        int last = -1;
        for (String k : order) {
            int at = text.indexOf("      " + k + ": ");
            assertTrue(at > last, k + " after " + last);
            last = at;
        }
        assertFalse(text.contains("\"reasons\""));
    }

    @Test
    void anEmptyListIsCompactAndNotExpanded() {
        String text = T.text(T.check(m("f").p("x", "I").body(retVoid())));
        assertTrue(text.contains("      \"reads\": [],\n      \"writes\": [],\n      \"returns\": {\"kind\":\"void\",\"updated\":[]},\n"), text);
        assertTrue(text.contains("      \"externals\": [],\n      \"callees\": [],\n      \"hazards\": []\n    }\n"), text);
    }

    @Test
    void aRejectedEntryHasIdStatusAndReasonsOnly() {
        Checked c = T.check(m("rowAlias").p("m", "[[I").local("t1", "[I").body(get("t1", "m", n(1)), at(7, putRow("m", n(0), "t1")), retVoid()));
        String text = T.text(c);
        assertTrue(text.contains("    {\n      \"id\": \"p.A#rowAlias([[I)V\",\n      \"status\": \"REJECTED\",\n      \"reasons\": [\n        {\"code\":\"ALIAS_STORE\",\"line\":7}\n      ]\n    }\n"), text);
        assertFalse(text.contains("\"lean\""));
    }

    @Test
    void aReasonIsWrittenCompactInTheOrderCodeDetailAtLine() {
        Checked c = T.check(T.doc(
                T.refused("p.A#a(I)I", T.reason("UNSUPPORTED_INSN", "getstatic", 4, 2)),
                T.refused("p.A#b(I)I", T.reason("UNKNOWN_EXTERNAL", "p.B#f(I)I", 3, null)),
                T.refused("p.A#c(I)I", T.reason("MONITOR", null, null, null)),
                T.refused("p.A#d(I)I", T.reason("NULL_ELEMENTS", null, 9, 1))));
        String text = T.text(c);
        assertTrue(text.contains("      \"reasons\": [\n        {\"code\":\"UNSUPPORTED_INSN\",\"detail\":\"getstatic\",\"at\":4,\"line\":2}\n      ]\n"), text);
        assertTrue(text.contains("        {\"code\":\"UNKNOWN_EXTERNAL\",\"detail\":\"p.B#f(I)I\",\"at\":3}\n"), text);
        assertTrue(text.contains("        {\"code\":\"MONITOR\"}\n"), text);
        assertTrue(text.contains("        {\"code\":\"NULL_ELEMENTS\",\"at\":9,\"line\":1}\n"), text);
    }

    @Test
    void aRefusedMethodsReasonsAreCopiedAsTheyAre() {
        Checked c = T.check(T.doc(T.refused("p.A#r(I)I", T.reason("FLOAT", "F", null, null), T.reason("UNSUPPORTED_INSN", "ldc", 8, 2))));
        assertEquals(List.of("FLOAT:F", "UNSUPPORTED_INSN:ldc#8@2"), T.reasons(c, "p.A#r(I)I"));
        String text = T.text(c);
        assertTrue(text.contains("        {\"code\":\"FLOAT\",\"detail\":\"F\"},\n        {\"code\":\"UNSUPPORTED_INSN\",\"detail\":\"ldc\",\"at\":8,\"line\":2}\n"), text);
    }

    @Test
    void aStringIsEscapedAsSection9Rule3Says() {
        // a quote, a backslash, a non-ASCII letter and a character outside the basic plane in a detail: the last two are written as they are, in UTF-8
        Checked c = T.check(T.doc(T.refused("p.A#r(I)I", T.reason("UNSUPPORTED_INSN", "a\"b\\c\u00e9\ud83d\ude00", 1, null))));
        byte[] bytes = c.manifestBytes();
        String text = new String(bytes, StandardCharsets.UTF_8);
        assertTrue(text.contains("{\"code\":\"UNSUPPORTED_INSN\",\"detail\":\"a\\\"b\\\\c\u00e9\ud83d\ude00\",\"at\":1}"), text);
        assertEquals(text, new String(text.getBytes(StandardCharsets.UTF_8), StandardCharsets.UTF_8));
    }

    @Test
    void aStringWithAnUnpairedSurrogateCannotBeWritten() {
        assertThrows(IllegalArgumentException.class, () -> ManifestWriter.string("a\ud800b"));
        assertThrows(IllegalArgumentException.class, () -> ManifestWriter.string("a\udc00"));
        assertEquals("\"\\u001f\"", ManifestWriter.string("\u001f"));
        assertEquals("\"\u007f\"", ManifestWriter.string("\u007f"));
    }

    // ---- the document --------------------------------------------------------------------------------------------------------------------

    @Test
    void theDigestIsThatOfTheBytesOfTheDocumentAsRead() throws Exception {
        byte[] canonical = IrWriter.write(example());
        // a document edited after `achates extract` wrote it (white space only): the same meaning, another digest
        byte[] edited = (new String(canonical, StandardCharsets.UTF_8) + "\n\n").getBytes(StandardCharsets.UTF_8);
        Checked a = OwnChecker.check(canonical);
        Checked b = OwnChecker.check(edited);
        assertEquals(HexFormat.of().formatHex(MessageDigest.getInstance("SHA-256").digest(canonical)), a.manifest().irSha256());
        assertEquals(HexFormat.of().formatHex(MessageDigest.getInstance("SHA-256").digest(edited)), b.manifest().irSha256());
        assertTrue(!a.manifest().irSha256().equals(b.manifest().irSha256()));
        assertEquals(a.manifest().methods(), b.manifest().methods());
        assertTrue(a.manifest().irSha256().matches("[0-9a-f]{64}"));
    }

    @Test
    void theEntriesAreInTheOrderOfTheDocument() {
        Checked c = T.check(example());
        assertEquals(List.of("p.A#callsTwice(I)I", "p.A#put([I[I[IZCJ)V", "p.A#rowAlias([[I)V", "p.A#twice(I)I"),
                c.manifest().methods().stream().map(Manifest.Entry::id).toList());
    }

    @Test
    void theSchemaStringIsExact() {
        assertEquals("achates-manifest/0.1", Manifest.SCHEMA);
        assertTrue(T.text(T.check(example())).contains("\"schema\": \"achates-manifest/0.1\""));
    }

    @Test
    void theLeanNameIsInTheEntryOfAnAcceptedMethodOnly() {
        Checked c = T.check(example());
        assertEquals("p.A.callsTwice", T.accepted(c, "p.A#callsTwice(I)I").lean());
        assertEquals("p.A.put", T.accepted(c, "p.A#put([I[I[IZCJ)V").lean());
    }

    @Test
    void theCheckerNeverSetsAt() {
        Checked c = T.check(m("bad").p("m", "[[I").p("b", "[I").body(at(2, putRow("m", n(0), "b")), retVoid()));
        c.rejected("p.A#bad([[I[I)V").orElseThrow().reasons().forEach(r -> assertEquals(java.util.Optional.empty(), r.at()));
    }

    // ---- the order of the checker's own reasons (section 7) ------------------------------------------------------------------------------

    @Test
    void reasonsAreByLineAscendingNoLineFirstThenCodeThenDetail() {
        // lines 3 (two codes), no line, 1
        Checked c = T.check(m("many").p("m", "[[I").p("b", "[I").p("a", "[I").ret("[I").local("t", "[I")
                .body(at(3, putRow("m", n(0), "b")), put("a", n(0), n(1)), at(1, T.putNull("m", n(1), "[I")), ret(v("a"))));
        // ALIAS_STORE@3, NULL_ELEMENTS@1 (null stored), ALIAS_RETURN with no line: the order is by line, no line first
        assertEquals(List.of("ALIAS_RETURN", "NULL_ELEMENTS@1", "ALIAS_STORE@3"), T.reasons(c, "p.A#many([[I[I[I)[I"));
    }

    @Test
    void twoCodesOnOneLineAreInTheOrderOfTheirBytes() {
        // a row read through a stale path and an alias store of the same line
        Checked c = T.check(m("tie").p("m", "[[I").p("a", "[I").ret("[I").local("t", "[I").local("g", "[I")
                .body(T.get("t", "m", n(0)), T.newArr("g", "[I", n(1)), putRow("m", n(0), "g"),
                        at(5, putRow("m", n(1), "a"), put("t", n(0), n(1))), ret(v("a"))));
        List<String> rs = T.reasons(c, "p.A#tie([[I[I)[I");
        assertEquals(List.of("ALIAS_RETURN", "ALIAS_STORE@5", "AMBIGUOUS_PATH@5"), rs);
    }
}
