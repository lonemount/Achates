package achates.ir;

import static org.junit.jupiter.api.Assertions.*;

import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import java.util.regex.Pattern;
import java.util.stream.IntStream;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/** Decision C2-T1r: inspect the emitted list graph independently of the writer's chunking. */
@Tag("fast")
class BoundedDocumentListsTest {
    private static final int LIMIT = 256;
    private static final int[] SIZES = {0, 1, LIMIT, LIMIT + 1, LIMIT * LIMIT + 1};
    private static final Pattern DEFINITION = Pattern.compile("(?m)^def («[^»]+») : [^\\n]+ :=\\n  ([^\\n]+)$");

    @Test
    void methodsKeepTheirOrderAcrossEveryLevel() {
        for (int n : SIZES) {
            List<Ir.Method> methods = IntStream.range(0, n).mapToObj(i -> (Ir.Method) new Ir.Refused(
                    "p.T#m" + index(i) + "()V", Ir.Compiler.javac, List.of(new Ir.Reason("FLOAT",
                    Optional.of("F"), Optional.empty(), Optional.empty())))).toList();
            if (n == 0) {
                var error = assertThrows(IllegalArgumentException.class,
                        () -> IrLeanWriter.text(new Ir.Document(methods), "0".repeat(64)));
                assertTrue(error.getMessage().contains("V-DOC-2"), "empty methods remains invalid");
            } else {
                check(new Ir.Document(methods), "methods", IntStream.range(0, n)
                        .mapToObj(i -> "«#method" + i + "»").toList());
            }
        }
    }

    @Test
    void constantsKeepTheirOrderAcrossEveryLevel() {
        for (int n : SIZES) {
            List<Ir.Constant> constants = IntStream.range(0, n).mapToObj(i -> (Ir.Constant)
                    new Ir.ScalarConstant(new Ir.FieldKey("p.T", "f" + index(i), Ir.Type.I), Integer.toString(i))).toList();
            List<Ir.Code> reads = constants.stream().map(c -> (Ir.Code) new Ir.Assign("x",
                    new Ir.Load(new Ir.StaticPlace(c.key())), Optional.empty())).toList();
            var doc = new Ir.Document(List.of(method(n == 0 ? List.of() : List.of(new Ir.Local("x", Ir.Type.I)), reads)),
                    List.of(), constants);
            String text = IrLeanWriter.text(doc, "0".repeat(64));
            // The existing individual definitions are the leaves, in document order.
            var definitions = DEFINITION.matcher(text).results().filter(m -> m.group(2).startsWith("(.scalar ")).toList();
            var leaves = definitions.stream().map(m -> m.group(1)).toList();
            assertEquals(n, definitions.size());
            for (int i = 0; i < n; i++) {
                assertEquals("(.scalar \"p.T\" \"f" + index(i) + "\" .I \"" + i + "\")", definitions.get(i).group(2));
            }
            check(text, "constants", leaves);
        }
    }

    @Test
    void classesAndTheirPartNamesKeepTheirOrderAcrossEveryLevel() {
        for (int n : SIZES) {
            List<Ir.ClassRecord> classes = IntStream.range(0, n).mapToObj(i -> new Ir.ClassRecord(
                    "p.C" + index(i), Ir.ClassKind.FINAL, "java.lang.Object", List.of())).toList();
            // One small root per class avoids making the boundary depend on validation of
            // a single method with tens of thousands of locals.
            List<Ir.Method> roots = classes.stream().map(c -> {
                var type = new Ir.ClassType(c.name());
                return (Ir.Method) new Ir.Lifted(c.name() + "#m(" + type.descriptor() + ")V", Ir.Compiler.javac,
                        List.of(new Ir.Param("x", type, false, false)), new Ir.Ret(Ir.Type.V, false, false),
                        List.of(), List.of(new Ir.ReturnVoid(Optional.empty())), List.of());
            }).toList();
            check(new Ir.Document(n == 0 ? List.of(method(List.of(), List.of())) : roots, classes), "classes", IntStream.range(0, n).mapToObj(i ->
                    "{ name := \"p.C" + index(i) + "\", kind := \"final\", super := \"java.lang.Object\", fields := [], «sealed» := none }").toList());
        }
    }

    private static String index(int i) {
        return String.format(java.util.Locale.ROOT, "%05d", i);
    }

    private static Ir.Method method(List<Ir.Local> locals, List<Ir.Code> code) {
        var body = new ArrayList<>(code);
        body.add(new Ir.ReturnVoid(Optional.empty()));
        return new Ir.Lifted("p.T#m()V", Ir.Compiler.javac, List.of(), new Ir.Ret(Ir.Type.V, false, false),
                locals, body, List.of());
    }

    private static void check(Ir.Document doc, String field, List<String> expected) {
        check(IrLeanWriter.text(doc, "0".repeat(64)), field, expected);
    }

    private static void check(String text, String field, List<String> expected) {
        Map<String, String> parts = new LinkedHashMap<>();
        DEFINITION.matcher(text).results().filter(m -> m.group(1).startsWith("«#" + field + field + "part"))
                .forEach(m -> assertNull(parts.put(m.group(1), m.group(2)), "duplicate part"));
        // Each declaration's literal is bounded, including parents whose entries are names.
        for (String term : parts.values()) assertTrue(entries(term).size() <= LIMIT, "oversized part");
        String root = text.lines().filter(l -> l.startsWith("  " + field + " := ")).findFirst().orElseThrow()
                .substring(("  " + field + " := ").length());
        if (expected.size() <= LIMIT) {
            assertTrue(parts.isEmpty());
            assertEquals("[" + String.join(", ", expected) + "]", root, "unchanged inline literal");
        }
        var actual = new ArrayList<String>();
        expand(root, parts, actual);
        assertEquals(expected, actual, "flattened list, including order and multiplicity");
        assertTrue(parts.isEmpty(), "every part is used exactly once");
    }

    private static void expand(String term, Map<String, String> parts, List<String> out) {
        if (term.startsWith("«#")) {
            String body = parts.remove(term);
            assertNotNull(body, "missing, repeated, or cyclic part: " + term);
            expand(body, parts, out);
        } else if (term.startsWith("(_root_.List.flatten ")) {
            List<String> names = entries(term);
            assertTrue(names.size() <= LIMIT, "oversized list of part names");
            for (String name : names) expand(name, parts, out);
        } else {
            List<String> leaves = entries(term);
            assertTrue(leaves.size() <= LIMIT, "oversized literal");
            out.addAll(leaves);
        }
    }

    /** Split a list literal, ignoring commas in strings and nested record fields. */
    private static List<String> entries(String term) {
        String s = term.startsWith("(_root_.List.flatten ")
                ? term.substring("(_root_.List.flatten ".length(), term.length() - 1) : term;
        assertTrue(s.startsWith("[") && s.endsWith("]"), "not a list: " + s);
        if (s.equals("[]")) return List.of();
        var entries = new ArrayList<String>();
        int depth = 0, start = 1;
        boolean quoted = false;
        for (int i = 1; i < s.length() - 1; i++) {
            char c = s.charAt(i);
            if (c == '"') quoted = !quoted;
            if (quoted) continue;
            if (c == '[' || c == '(' || c == '{') depth++;
            if (c == ']' || c == ')' || c == '}') depth--;
            if (c == ',' && depth == 0) {
                entries.add(s.substring(start, i).strip());
                start = i + 1;
            }
        }
        entries.add(s.substring(start, s.length() - 1).strip());
        return entries;
    }
}
