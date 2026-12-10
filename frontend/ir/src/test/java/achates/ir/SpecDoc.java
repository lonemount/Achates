package achates.ir;

import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.fasterxml.jackson.databind.node.ArrayNode;
import com.fasterxml.jackson.databind.node.ObjectNode;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/**
 * The test's reading of {@code docs/ir-spec.md}: the example documents of section 11 (the {@code m2-…}, {@code m3-…} and
 * {@code m4-…} ones too) and the violation patches of the tables in sections 10, 10a, 10b and 10c, and the corpus of
 * files under {@code src/test/resources/ir} that follows from them. The examples of M3 are marked {@code example-m3}, those
 * of M4 {@code example-m4}, and the rows of 10b and 10c have their rule id in backticks, so that the readers that existed
 * before M3 and M4 do not see them ({@code docs/notes/ir-spec-m3.md} section 7, {@code docs/notes/ir-spec-m4.md} section 6).
 */
final class SpecDoc {
    private SpecDoc() {}

    static final ObjectMapper MAPPER = new ObjectMapper();

    /** One violation of the table: {@code example: op pointer json}; {@code section} is the heading's number ({@code 10}, {@code 10a}, {@code 10b}, {@code 10c}). */
    record Patch(String rule, String example, String op, String pointer, String json, int index, String section) {
        String fileName() {
            return rule + "--" + example + "--" + index + ".json";
        }
    }

    static Path spec() {
        return Path.of(System.getProperty("achates.spec"));
    }

    static Path resources() {
        return Path.of(System.getProperty("achates.ir.resources"));
    }

    static boolean regenerate() {
        return Boolean.parseBoolean(System.getProperty("achates.ir.regenerate"));
    }

    /** The example documents by name ({@code valid/add} gives {@code add}), as the bytes of their files. */
    static Map<String, byte[]> examples() throws IOException {
        String text = Files.readString(spec(), StandardCharsets.UTF_8);
        Matcher m = Pattern.compile("<!-- example(?:-m3|-m4)?: valid/([a-z0-9-]+) -->\\n```json\\n(.*?)\\n```\\n", Pattern.DOTALL).matcher(text);
        Map<String, byte[]> out = new LinkedHashMap<>();
        while (m.find()) {
            out.put(m.group(1), (m.group(2) + "\n").getBytes(StandardCharsets.UTF_8));
        }
        return out;
    }

    /** True in the sections whose tables are rule tables: 10 (M1), 10a (M2), 10b (M3) and 10c (M4). */
    private static boolean ruleSection(String heading) {
        return heading.startsWith("## 10.") || heading.startsWith("## 10a.") || heading.startsWith("## 10b.") || heading.startsWith("## 10c.");
    }

    /** The number of a rule section: {@code 10}, {@code 10a}, {@code 10b} or {@code 10c}. */
    private static String sectionNumber(String heading) {
        return heading.substring(3, heading.indexOf('.'));
    }

    /** A row of a rule table: its first cell is a rule id, in backticks in 10b and 10c. */
    private static boolean ruleRow(String line) {
        return line.startsWith("| V-") || line.startsWith("| `V-");
    }

    private static String ruleOf(String line) {
        return line.split(" \\| ")[0].substring(2).replace("`", "");
    }

    /**
     * The patch of section 10 that stops being a violation of its rule under the rules of M3: the first of V-TYP-1
     * ({@code type "B"} for a parameter whose id says {@code I} is a V-SIG-1 now). Section 10b replaces it
     * ({@code docs/ir-spec.md} 10b, notes section 7, item 3), so no file is made of it.
     */
    static boolean replacedByM3(Patch p) {
        return p.rule().equals("V-TYP-1") && p.index() == 1;
    }

    /**
     * The four patches that stop being violations of their rule under the rules of M4 (section 0 and 10c; notes section 6),
     * counted per rule over the tables as the index of a patch is: the third and the fourth of V-CALL-1 (a call with
     * {@code p.A#flag(Z)I} as its target, and one of {@code fill([II)V} with an array and an {@code int}: valid calls now) and
     * the third and the fourth of V-KIND-1 ({@code field} and {@code new} are kinds now, so those documents break V-SYN-2
     * instead). Section 10c replaces each, so no file is made of them.
     */
    static boolean replacedByM4(Patch p) {
        return (p.rule().equals("V-CALL-1") || p.rule().equals("V-KIND-1")) && (p.index() == 3 || p.index() == 4);
    }

    /** A patch of a table that no file is made of: a later section replaces it. */
    static boolean replaced(Patch p) {
        return replacedByM3(p) || replacedByM4(p);
    }

    /** The patches of the "Violation" column of sections 10, 10a, 10b and 10c, in table order (section 10 first). */
    static List<Patch> patches() throws IOException {
        List<String> lines = Files.readAllLines(spec(), StandardCharsets.UTF_8);
        Pattern span = Pattern.compile("`([a-z0-9-]+): (set|delete|insert) (/[^ `]*)(?: ([^`]*))?`");
        List<Patch> out = new ArrayList<>();
        Map<String, Integer> perRule = new LinkedHashMap<>();
        boolean inSection = false;
        String section = "";
        for (String line : lines) {
            if (line.startsWith("## ")) {
                inSection = ruleSection(line);
                section = inSection ? sectionNumber(line) : "";
            }
            if (!inSection || !ruleRow(line)) {
                continue;
            }
            String[] cells = line.split(" \\| ");
            String rule = ruleOf(line);
            String violation = cells[cells.length - 1];
            Matcher m = span.matcher(violation);
            while (m.find()) {
                int index = perRule.merge(rule, 1, Integer::sum);
                out.add(new Patch(rule, m.group(1), m.group(2), m.group(3), m.group(4), index, section));
            }
        }
        return out;
    }

    /** The rules of the tables, in order of first appearance (the second tables of 10a and 10b repeat rules). */
    static List<String> rules() throws IOException {
        List<String> out = new ArrayList<>();
        boolean inSection = false;
        for (String line : Files.readAllLines(spec(), StandardCharsets.UTF_8)) {
            if (line.startsWith("## ")) {
                inSection = ruleSection(line);
            }
            if (inSection && ruleRow(line)) {
                String rule = ruleOf(line);
                if (!out.contains(rule)) {
                    out.add(rule);
                }
            }
        }
        return out;
    }

    /** The patched example, as compact JSON and a final newline. */
    static byte[] apply(Patch p, Map<String, byte[]> examples) throws IOException {
        JsonNode root = MAPPER.readTree(examples.get(p.example()));
        String[] tokens = p.pointer().substring(1).split("/", -1);
        JsonNode parent = root;
        for (int i = 0; i < tokens.length - 1; i++) {
            String token = tokens[i].replace("~1", "/").replace("~0", "~");
            parent = parent.isArray() ? parent.get(Integer.parseInt(token)) : parent.get(token);
        }
        String last = tokens[tokens.length - 1].replace("~1", "/").replace("~0", "~");
        JsonNode value = p.json() == null ? null : MAPPER.readTree(p.json());
        switch (p.op()) {
            case "set" -> {
                if (parent instanceof ObjectNode o) {
                    o.set(last, value);
                } else {
                    ((ArrayNode) parent).set(Integer.parseInt(last), value);
                }
            }
            case "delete" -> {
                if (parent instanceof ObjectNode o) {
                    o.remove(last);
                } else {
                    ((ArrayNode) parent).remove(Integer.parseInt(last));
                }
            }
            default -> ((ArrayNode) parent).insert(Integer.parseInt(last), value);
        }
        return (MAPPER.writeValueAsString(root) + "\n").getBytes(StandardCharsets.UTF_8);
    }

    /**
     * The invalid corpus: one file per patch of the table, the byte-level cases of V-SYN-1, a few shape cases the table
     * does not list (each derived from the {@code add} example) and the files of V-SYN-4. Keyed by file name.
     */
    static Map<String, byte[]> invalidCorpus() throws IOException {
        Map<String, byte[]> examples = examples();
        Map<String, byte[]> out = new LinkedHashMap<>();
        for (Patch p : patches()) {
            if (!replaced(p)) {
                out.put(p.fileName(), apply(p, examples));
            }
        }
        String add = new String(examples.get("add"), StandardCharsets.UTF_8);
        syntax(out, "trailing-comma", add.replace("      ]\n    }\n  ]", "      ],\n    }\n  ]"));
        syntax(out, "duplicate-member", add.replace("\"compiler\": \"javac\",", "\"compiler\": \"javac\",\n      \"id\": \"p.A#add(II)I\","));
        syntax(out, "float-line", add.replace("\"line\":3", "\"line\":3.0"));
        syntax(out, "exponent-line", add.replace("\"line\":3", "\"line\":3e0"));
        syntax(out, "minus-zero-line", add.replace("\"line\":3", "\"line\":-0"));
        syntax(out, "leading-zero-line", add.replace("\"line\":3", "\"line\":03"));
        syntax(out, "nan-line", add.replace("\"line\":3", "\"line\":NaN"));
        syntax(out, "trailing-text", add + "x\n");
        syntax(out, "second-value", add + add);
        syntax(out, "empty", "");
        syntax(out, "unpaired-surrogate", add.replace("\"javac\"", "\"jav\\ud800ac\""));
        out.put("V-SYN-1--byte-order-mark.json", concat(new byte[] {(byte) 0xef, (byte) 0xbb, (byte) 0xbf}, add.getBytes(StandardCharsets.UTF_8)));
        out.put("V-SYN-1--utf-16.json", add.getBytes(StandardCharsets.UTF_16BE));
        byte[] bad = add.getBytes(StandardCharsets.UTF_8);
        bad[bad.length - 2] = (byte) 0xff;
        out.put("V-SYN-1--invalid-utf-8.json", bad);
        // Shape cases the table does not list.
        // V-SYN-4 (decision "IR expression depth"): written by hand, like the byte-level cases of V-SYN-1. Its row in the
        // spec's table has no patch, so these files do not come from the table.
        deep(out, "return-65", DeepDocs.returning(DeepDocs.negs(65, DeepDocs.LOAD_A)));
        deep(out, "assign-65", DeepDocs.assigning(DeepDocs.negs(65, DeepDocs.LOAD_A)));
        deep(out, "divisor-65", DeepDocs.checking(DeepDocs.negs(65, DeepDocs.LOAD_A)));
        deep(out, "binop-left-65", DeepDocs.returning(DeepDocs.add(DeepDocs.negs(64, DeepDocs.LOAD_A), DeepDocs.LOAD_A)));
        deep(out, "binop-right-65", DeepDocs.returning(DeepDocs.add(DeepDocs.LOAD_A, DeepDocs.negs(64, DeepDocs.LOAD_A))));
        // M2: the depth of a condition, a selector and a call, and the nesting of statements (3.5)
        deep(out, "cond-65", DeepDocs.ifNest(1, "{\"k\":\"cmp\",\"op\":\"icmpeq\",\"left\":" + DeepDocs.negs(64, DeepDocs.LOAD_A) + ",\"right\":" + DeepDocs.CONST_0 + "}"));
        deep(out, "selector-65", DeepDocs.switching(DeepDocs.negs(65, DeepDocs.LOAD_A)));
        deep(out, "call-arg-64", DeepDocs.calling(DeepDocs.negs(64, DeepDocs.LOAD_A)));
        out.put("V-NEST-1--body-33.json", DeepDocs.nest(32, false, true).getBytes(StandardCharsets.UTF_8));
        out.put("V-NEST-1--outline-33.json", DeepDocs.nest(32, true, true).getBytes(StandardCharsets.UTF_8));
        deep(out, "nesting-257", DeepDocs.nestedArrays(257));
        deep(out, "nesting-open-300", "[".repeat(300));
        out.put("V-SYN-2--null-line.json", (add.replace("\"line\":3", "\"line\":null")).getBytes(StandardCharsets.UTF_8));
        String refused = new String(examples.get("refused"), StandardCharsets.UTF_8);
        out.put("V-SYN-2--reason-line-without-at.json", refused.replace("\"detail\":\"iflt\",\"at\":1,\"line\":5", "\"detail\":\"iflt\",\"line\":5").getBytes(StandardCharsets.UTF_8));
        out.put("V-SYN-2--root-array.json", "[]\n".getBytes(StandardCharsets.UTF_8));
        out.put("V-SYN-3--line-too-large.json", (add.replace("\"line\":3", "\"line\":65536")).getBytes(StandardCharsets.UTF_8));
        // M5 defines static reads; keep the unknown-place and forbidden-store shape cases.
        out.put("V-KIND-1--unknown-place-global.json", add.replaceFirst("\"place\":\\{\"k\":\"local\"", "\"place\":{\"k\":\"global\"").getBytes(StandardCharsets.UTF_8));
        String objects = new String(examples.get("m4-objects"), StandardCharsets.UTF_8);
        String storeToField = "\"place\":{\"k\":\"field\",\"base\":{\"k\":\"local\",\"name\":\"this\"},\"class\":\"p.A\",\"name\":\"x\"},\"value\"";
        int at = objects.indexOf(storeToField);
        out.put("V-STORE-1--invalid-store-to-static.json", (objects.substring(0, at) + "\"place\":{\"k\":\"static\",\"class\":\"p.A\",\"name\":\"x\"},\"value\"" + objects.substring(at + storeToField.length())).getBytes(StandardCharsets.UTF_8));
        return out;
    }

    private static void deep(Map<String, byte[]> out, String name, String text) {
        out.put("V-SYN-4--" + name + ".json", text.getBytes(StandardCharsets.UTF_8));
    }

    private static void syntax(Map<String, byte[]> out, String name, String text) {
        out.put("V-SYN-1--" + name + ".json", text.getBytes(StandardCharsets.UTF_8));
    }

    private static byte[] concat(byte[] a, byte[] b) {
        byte[] r = new byte[a.length + b.length];
        System.arraycopy(a, 0, r, 0, a.length);
        System.arraycopy(b, 0, r, a.length, b.length);
        return r;
    }
}
