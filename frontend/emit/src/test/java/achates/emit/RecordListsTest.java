package achates.emit;

import static org.junit.jupiter.api.Assertions.*;

import achates.ir.Ir;
import achates.ir.IrLeanWriter;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import java.util.regex.Pattern;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

@Tag("fast")
class RecordListsTest {
    // These documents use only these statements. Params are deliberately excluded from F4's count.
    private static final Pattern NODES = Pattern.compile("\\(\\.(?:assign|checkDivisor|ret|switch|outlined)\\b"
            + "|\\(\\[|\\{ id := [0-9]|\\{ name := (?![^}]*, kind := \\.)");
    private static final Pattern NAME = Pattern.compile("«#(?:statements|cases|outlines|locals|fields|classes)[^»]*part[0-9]+»");

    @Test
    void everyKindHasTheSame256NodeBoundaryAndDefinitionsPrecedeTheirUses() {
        for (String kind : List.of("statements", "cases", "outlines", "locals", "fields", "classes")) {
            for (int n : List.of(256, 257)) {
                Ir.Document doc = document(kind, n);
                String text = IrLeanWriter.text(doc, IrLeanWriter.canonicalSha256(doc));
                assertEquals(text, IrLeanWriter.text(doc, IrLeanWriter.canonicalSha256(doc)));
                assertBoundsAndOrder(text);
                var sizes = new ArrayList<Long>();
                for (String block : text.split("\n\n")) {
                    if (block.startsWith("def «#" + kind)) sizes.add(NODES.matcher(block).results().count());
                }
                if (n == 257) {
                    assertEquals(257, sizes.stream().mapToLong(Long::longValue).sum(), kind);
                    assertEquals(2, sizes.size(), kind);
                    assertTrue(text.contains("(_root_.List.flatten [«#" + kind), kind);
                } else {
                    // A containing record may extract the whole 256-node list as one definition.
                    assertTrue(sizes.isEmpty() || sizes.equals(List.of(256L)), kind + sizes);
                }
            }
        }
    }

    @Test
    void aSingleDefinitionIsWrittenByItsNameAlone() {
        // Parent pressure extracts each of these small lists; no flatten wrapper is needed.
        for (String kind : List.of("statements", "cases", "locals", "fields")) {
            Ir.Document doc = kind.equals("locals") ? localsWithBody(256, false) : document(kind, 256);
            if (kind.equals("statements")) {
                var m = (Ir.Lifted) doc.methods().getFirst();
                doc = new Ir.Document(List.of(new Ir.Lifted(m.id(), m.compiler(), m.params(), m.ret(), m.locals(),
                        List.of(new Ir.Block(0, m.code())))));
            }
            String text = IrLeanWriter.text(doc, IrLeanWriter.canonicalSha256(doc));
            var definitions = Pattern.compile("(?m)^def («#" + kind + "[^»]+») : .* :=$").matcher(text);
            assertTrue(definitions.find(), kind);
            String name = definitions.group(1);
            assertFalse(definitions.find(), kind);
            assertEquals(2, text.split(Pattern.quote(name), -1).length - 1, kind);
            assertFalse(text.contains("(_root_.List.flatten [" + name + "])"), kind);
            assertBoundsAndOrder(text);
        }
    }

    @Test
    void methodAndFieldDefinitionsKeepTheirNamesAndTextAcrossDocuments() {
        for (String kind : List.of("statements", "cases", "outlines", "locals", "fields")) {
            Ir.Document own = document(kind, 257);
            var methods = new ArrayList<Ir.Method>();
            methods.add(new Ir.Refused("a.First#f()V", Ir.Compiler.javac,
                    List.of(new Ir.Reason("UNSUPPORTED_INSN", Optional.of("fadd"), Optional.empty(), Optional.empty()))));
            methods.addAll(own.methods());
            String single = IrLeanWriter.text(own, IrLeanWriter.canonicalSha256(own));
            Ir.Document merged = new Ir.Document(methods, own.classes());
            String packed = IrLeanWriter.text(merged, IrLeanWriter.canonicalSha256(merged));
            for (String block : single.split("\n\n")) {
                if (block.startsWith("def «#" + kind)) assertTrue(packed.contains(block), kind);
            }
        }
    }

    private static void assertBoundsAndOrder(String text) {
        for (String block : text.split("\n\n")) {
            assertTrue(NODES.matcher(block).results().count() <= 256, block.substring(0, Math.min(120, block.length())));
        }
        assertFalse(Pattern.compile("\\(_root_\\.List\\.flatten \\[«#[^»]+»\\]\\)").matcher(text).find());
        var declared = new HashSet<String>();
        for (String line : text.lines().toList()) {
            var names = NAME.matcher(line);
            while (names.find()) {
                if (line.startsWith("def ")) assertTrue(declared.add(names.group()), names.group());
                else assertTrue(declared.contains(names.group()), names.group());
            }
        }
    }

    /** Used also by the Lean canonical-printer test: values at every boundary must survive chunking. */
    static Map<String, Ir.Document> documents() {
        var docs = new LinkedHashMap<String, Ir.Document>();
        for (String kind : List.of("statements", "cases", "outlines", "locals", "fields", "classes")) {
            for (int n : List.of(256, 257)) docs.put(kind + n, document(kind, n));
        }
        docs.put("single locals", localsWithBody(256, false));
        return docs;
    }

    private static Ir.Document document(String kind, int n) {
        var body = new ArrayList<Ir.Code>();
        var outlines = new ArrayList<Ir.Outline>();
        if (kind.equals("locals")) return localsWithBody(n, true);
        if (kind.equals("classes") || kind.equals("fields")) {
            var classes = new ArrayList<Ir.ClassRecord>();
            var methods = new ArrayList<Ir.Method>();
            for (int i = 0; i < (kind.equals("classes") ? n : 1); i++) {
                String name = "p.C" + String.format(java.util.Locale.ROOT, "%03d", i);
                var fields = new ArrayList<Ir.FieldRecord>();
                for (int j = 0; j < (kind.equals("fields") ? n : 0); j++) {
                    fields.add(new Ir.FieldRecord("f" + j, "I", false, false, false));
                }
                classes.add(new Ir.ClassRecord(name, Ir.ClassKind.FINAL, "java.lang.Object", fields));
                methods.add(new Ir.Lifted(name + "#f(L" + name.replace('.', '/') + ";)V", Ir.Compiler.javac,
                        List.of(Samples.param("p", new Ir.ClassType(name))), new Ir.Ret(Ir.Type.V, false, false),
                        List.of(), List.of(new Ir.ReturnVoid(Optional.empty()))));
            }
            return new Ir.Document(methods, classes);
        }
        if (kind.equals("statements")) {
            for (int i = 0; i < n - 1; i++) body.add(Samples.set("x", Samples.ci(i)));
        } else if (kind.equals("cases")) {
            var cases = new ArrayList<Ir.Case>();
            // Empty case bodies count one per entry; keys contribute no nodes.
            for (int i = 0; i < n; i++) cases.add(new Ir.Case(List.of(2 * i, 2 * i + 1), List.of()));
            body.add(new Ir.Switch(Samples.load("x"), cases, List.of(), Optional.empty()));
        } else if (kind.equals("outlines")) {
            // 128 outlines, 128 body statements = 256; one extra statement makes 257.
            for (int i = 0; i < 128; i++) {
                var b = new ArrayList<Ir.Code>();
                b.add(Samples.set("x", Samples.ci(i)));
                if (i == 127 && n == 257) b.add(Samples.set("x", Samples.ci(1000)));
                outlines.add(new Ir.Outline(i, b));
                body.add(new Ir.Outlined(i));
            }
        } else throw new IllegalArgumentException(kind);
        body.add(Samples.ret(Samples.load("x")));
        return new Ir.Document(List.of(new Ir.Lifted("p.Lists#f(I)I", Ir.Compiler.javac,
                List.of(Samples.param("x", Ir.Type.I)), new Ir.Ret(Ir.Type.I, false, false), List.of(), body, outlines)));
    }

    private static Ir.Document localsWithBody(int n, boolean chunkBody) {
        var locals = new ArrayList<Ir.Local>();
        var body = new ArrayList<Ir.Code>();
        for (int i = 0; i < n; i++) {
            locals.add(new Ir.Local("v" + i, Ir.Type.I));
            body.add(Samples.set("v" + i, Samples.ci(i)));
        }
        body.add(new Ir.ReturnVoid(Optional.empty()));
        // At 256 locals, a chunked body contributes zero; an outlined body leaves one inline node.
        var outlines = chunkBody ? List.<Ir.Outline>of() : List.of(new Ir.Outline(0, body));
        return new Ir.Document(List.of(new Ir.Lifted("p.Lists#f()V", Ir.Compiler.javac, List.of(),
                new Ir.Ret(Ir.Type.V, false, false), locals,
                chunkBody ? body : List.of(new Ir.Outlined(0)), outlines)));
    }
}
