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
 * Reviewer's driver for the M2-T1a review (docs/ir-spec.md for control flow and static calls).
 *
 * <pre>
 *   java Judge examples <docs/ir-spec.md> <tmp dir>      every example of section 11: strict JSON, canonical bytes (Spec2's
 *                                                        writer, section 9), valid (Spec2's rules), the Java ones compiled
 *                                                        and lifted by Relift2 (sections 6, 7, 13) to the same bytes, and
 *                                                        Spec2's interpreter against the JVM
 *   java Judge patches  <docs/ir-spec.md>                every patch of sections 10 and 10a reports the rule it names
 *   java Judge fixture  <X.java> <expected.ir.json> <tmp> Relift2 on the fixture gives the expected bytes; valid; JVM agrees
 *   java Judge lift     <X.java> <tmp dir>               prints the document Relift2 gives for the fixture (for writing expected/)
 *   java Judge liftasm  <X.asm>                          the same for an assembled listing
 *   java Judge asm      <review dir> <tmp dir>           every Name.asm of the directory against expected/Name.ir.json (tools/Shapes.java)
 *   java Judge deep     <out dir>                        writes the deepest valid documents (3.5) and an outline chain
 *   java Judge validate <doc.ir.json>                    prints Spec2's rule violations of a document
 * </pre>
 * Exit 0 when everything passes. Review evidence, not a tool.
 */
public final class Judge {
    static int fails = 0, oks = 0;
    /** Inputs for each method in the comparison with the JVM: {@code -Dinputs=N} (the gate runs fewer; 300 by default and in the deep tier). */
    static final int INPUTS = Integer.getInteger("inputs", 300);

    static void fail(String m) { System.out.println("FAIL " + m); fails++; }
    static void ok(String m) { System.out.println("ok   " + m); oks++; }

    public static void main(String[] a) throws Exception {
        switch (a[0]) {
            case "examples" -> examples(Path.of(a[1]), Path.of(a[2]));
            case "patches" -> patches(Path.of(a[1]));
            case "fixture" -> fixture(Path.of(a[1]), Path.of(a[2]), Path.of(a[3]));
            case "lift" -> { System.out.print(liftFixture(Path.of(a[1]), Path.of(a[2]))); System.exit(0); }
            case "liftasm" -> {
                String listing = Spec2.readUtf8(Path.of(a[1]));
                Map<String, byte[]> classes = Shapes.assemble(listing);
                String prim = Shapes.primary(listing);
                System.out.print(Spec2.Canonical.document(Relift2.lift(classes, Relift2.entries(classes, prim), "assembler")));
                System.exit(0);
            }
            case "asm" -> Shapes.run(Path.of(a[1]), Path.of(a[2]));
            case "deep" -> Deep.write(Path.of(a[1]));
            case "validate" -> { for (String e : Spec2.Validator.validate(Spec2.readUtf8(Path.of(a[1])))) System.out.println(e); System.exit(0); }
            default -> throw new IllegalArgumentException("examples | patches | fixture | lift | asm | deep");
        }
        System.out.println(oks + " ok, " + fails + " failed");
        System.exit(fails == 0 ? 0 : 1);
    }

    // ---------------------------------------------------------------- section 11

    record Example(String name, String json, String source, boolean javaSource) {}

    static List<Example> examples(String md) {
        List<Example> out = new ArrayList<>();
        Matcher src = Pattern.compile("<!-- source: ([a-z0-9-]+) -->\\n```(java|text)\\n(.*?)```", Pattern.DOTALL).matcher(md);
        Map<String, String[]> sources = new LinkedHashMap<>();
        while (src.find()) sources.put(src.group(1), new String[] {src.group(2), src.group(3)});
        Matcher ex = Pattern.compile("<!-- example: valid/([a-z0-9-]+) -->\\n```json\\n(.*?)```", Pattern.DOTALL).matcher(md);
        while (ex.find()) {
            String name = ex.group(1);
            String[] s = sources.get(name);
            out.add(new Example(name, ex.group(2), s == null ? null : s[1], s != null && s[0].equals("java")));
        }
        return out;
    }

    static void examples(Path spec, Path tmp) throws Exception {
        String md = Spec2.readUtf8(spec);
        List<Example> all = examples(md);
        int m2 = 0;
        for (Example e : all) {
            if (!e.name().startsWith("m2-")) continue;
            m2++;
            Object parsed;
            try { parsed = Spec2.Json.parse(e.json()); }
            catch (IllegalStateException x) { fail(e.name() + ": not strict JSON: " + x.getMessage()); continue; }
            String canon = Spec2.Canonical.document(Spec2.m(parsed));
            if (canon.equals(e.json())) ok(e.name() + ": the example is canonical under this reader's section 9");
            else fail(e.name() + ": the example differs from this reader's canonical bytes at " + Spec2.firstDiff(e.json(), canon));
            List<String> errs = Spec2.Validator.validate(e.json());
            if (errs.isEmpty()) ok(e.name() + ": valid under this reader's rules");
            else fail(e.name() + ": this reader's rules report " + errs);
            int nest = Spec2.Json.nesting(e.json());
            if (nest > 256) fail(e.name() + ": nests " + nest);
            if (e.source() == null) { fail(e.name() + ": no source"); continue; }
            Path dir = tmp.resolve(e.name());
            Map<String, byte[]> classes;
            if (e.javaSource()) {
                Path java = dir.resolve("A.java");
                Files.createDirectories(dir);
                Files.writeString(java, e.source());
                classes = Relift2.compile(java, dir.resolve("classes"));
            } else {
                classes = Shapes.assemble(e.source());
                Files.createDirectories(dir.resolve("classes/p"));
                for (var en : classes.entrySet()) Files.write(dir.resolve("classes").resolve(en.getKey() + ".class"), en.getValue());
            }
            String primary = classes.keySet().stream().filter(c -> c.equals("p/A")).findFirst().orElseThrow();
            List<String> ids = Relift2.entries(classes, primary);
            // Section 0 (M5-T2a): "The historical refusal of Math.abs in m2-calls describes M2's extraction; from M5-T2c a newly
            // extracted call can link by E2." The examples are read as M2 extracted them, without E2 (M5-T2c reviewer step); what E2
            // moves is checked below.
            Relift2.E2 = false;
            String got = Spec2.Canonical.document(Relift2.lift(classes, ids, e.javaSource() ? "javac" : "assembler"));
            Relift2.E2 = true;
            if (got.equals(e.json())) ok(e.name() + ": Relift2 (sections 6, 7, 13) gives the example byte for byte");
            else { fail(e.name() + ": Relift2 differs from the example at " + Spec2.firstDiff(e.json(), got)); Files.writeString(dir.resolve("relift2.json"), got); }
            Map<String, Object> withE2 = Relift2.lift(classes, ids, e.javaSource() ? "javac" : "assembler");
            List<String> moved = new ArrayList<>();
            List<Object> before = Spec2.l(Spec2.m(parsed).get("methods")), after = Spec2.l(withE2.get("methods"));
            for (int i = 0; i < Math.min(before.size(), after.size()); i++) {
                Map<String, Object> b = Spec2.m(before.get(i)), x = Spec2.m(after.get(i));
                if (!Spec2.Canonical.document(Map.of("schema", "achates-ir/0.1", "methods", List.of(b))).equals(Spec2.Canonical.document(Map.of("schema", "achates-ir/0.1", "methods", List.of(x)))))
                    moved.add(x.get("id") + (x.containsKey("refused") ? " refused" : " lifted"));
            }
            List<String> wantMoved = e.name().equals("m2-calls") ? List.of("p.A#hyp(I)I lifted", "p.A#viaHyp(I)I lifted") : List.of();
            if (before.size() == after.size() && moved.equals(wantMoved)) ok(e.name() + ": with E2 of 7.2 (from M5-T2c) the records that move are " + moved);
            else fail(e.name() + ": with E2 of 7.2 the records that move are " + moved + ", wanted " + wantMoved);
            if (!wantMoved.isEmpty()) {
                List<String> errsE2 = Spec2.Validator.validate(Spec2.Canonical.document(withE2));
                if (errsE2.isEmpty()) ok(e.name() + ": the document E2 gives is valid under this reader's rules (V-CALL-2 with the admitted rows)");
                else fail(e.name() + ": the document E2 gives: " + errsE2);
            }
            List<String> cmp = Spec2.compare(Spec2.m(parsed), dir.resolve("classes"), INPUTS, 7, (long[]) null);
            if (cmp.size() == 1 && cmp.get(0).startsWith("agree:")) ok(e.name() + ": section 4 agrees with the JVM (" + cmp.get(0).substring(6) + " runs)");
            else fail(e.name() + ": section 4 against the JVM: " + cmp);
        }
        if (m2 != 8) fail("expected 8 m2- examples, found " + m2);
        // the ten M1 examples: canonical and valid under the M2 reader too (versioning, section 0)
        int m1 = 0;
        for (Example e : all) {
            if (e.name().startsWith("m2-")) continue;
            m1++;
            String canon = Spec2.Canonical.document(Spec2.m(Spec2.Json.parse(e.json())));
            List<String> errs = Spec2.Validator.validate(e.json());
            if (canon.equals(e.json()) && errs.isEmpty()) ok(e.name() + " (M1): canonical and valid under the M2 reader");
            else fail(e.name() + " (M1): " + (canon.equals(e.json()) ? "" : "not canonical; ") + errs);
        }
        if (m1 != 10) fail("expected 10 M1 examples, found " + m1);
    }

    // ---------------------------------------------------------------- sections 10 and 10a

    static void patches(Path spec) throws Exception {
        String md = Spec2.readUtf8(spec);
        Map<String, String> examples = new LinkedHashMap<>();
        for (Example e : examples(md)) examples.put(e.name(), e.json());
        int n = 0, skipped = 0;
        // every table row whose first cell is a rule id: the violation column holds `name: op pointer json` patches
        for (String line : md.split("\n")) {
            if (!line.startsWith("| V-")) continue;
            String[] cells = line.split("\\|");
            if (cells.length < 4) continue;
            String rule = cells[1].trim();
            String viol = cells[3].trim();
            Matcher pm = Pattern.compile("`([a-z0-9-]+): (set|delete|insert) (/[^\\s`]*)(?: (.*?))?`").matcher(viol);
            while (pm.find()) {
                n++;
                String ex = pm.group(1), op = pm.group(2), pointer = pm.group(3), json = pm.group(4);
                String text = examples.get(ex);
                if (text == null) { fail(rule + ": no example " + ex); continue; }
                Object doc = Spec2.Json.parse(text);
                Object value;
                try { value = json == null ? null : Spec2.Json.parse(json); }
                catch (RuntimeException x) { fail(rule + " " + ex + " " + op + " " + pointer + ": the patch's value [" + json + "] does not parse: " + x.getMessage()); continue; }
                try { Spec2.patch(doc, op, pointer, value); }
                catch (RuntimeException x) { fail(rule + " " + ex + " " + op + " " + pointer + ": the patch does not apply: " + x); continue; }
                String patched = Spec2.Canonical.loose(doc);
                List<String> errs = Spec2.Validator.validate(patched);
                boolean hit = errs.stream().anyMatch(s -> s.startsWith(rule + " "));
                if (hit) ok(rule + " " + ex + " " + op + " " + pointer + ": reported");
                else fail(rule + " " + ex + " " + op + " " + pointer + ": not reported; this reader says " + errs);
            }
        }
        System.out.println(n + " patches read from the spec, " + skipped + " skipped");
        if (n != 82) fail("expected 82 patches (44 of section 10 and 38 of 10a), found " + n);
    }

    // ---------------------------------------------------------------- fixtures

    /**
     * The header's bounds (docs/fixture-format.md 9.2): for a method id, its part's `bound` entries (parameter name or #i to
     * {lo, hi}), else the file part's. A part is matched on `name(desc)` or `name` of the selector.
     */
    static java.util.function.Function<String, Map<String, long[]>> bounds(String text) {
        Map<String, long[]> file = new LinkedHashMap<>();
        Map<String, Map<String, long[]>> parts = new LinkedHashMap<>();
        Map<String, long[]> cur = file;
        for (String line : text.split("\n")) {
            if (!line.startsWith("//")) break;
            Matcher mm = Pattern.compile("^// method:\\s*(\\S+)\\s*$").matcher(line);
            if (mm.matches()) { cur = new LinkedHashMap<>(); parts.put(mm.group(1), cur); continue; }
            Matcher bm = Pattern.compile("^// bound:\\s*(.*\\S)\\s*$").matcher(line);
            if (!bm.matches()) continue;
            for (String entry : bm.group(1).split(",\\s*")) {
                Matcher em = Pattern.compile("^(\\S+)\\s+in\\s+(-?\\d+)\\.\\.(-?\\d+)$").matcher(entry.trim());
                if (!em.matches()) throw new IllegalStateException("bad bound entry: " + entry);
                cur.put(em.group(1), new long[] {Long.parseLong(em.group(2)), Long.parseLong(em.group(3))});
            }
        }
        return id -> {
            String rest = id.substring(id.indexOf('#') + 1);
            String name = rest.substring(0, rest.indexOf('('));
            Map<String, long[]> part = parts.containsKey(rest) ? parts.get(rest) : parts.get(name);
            Map<String, long[]> r = new LinkedHashMap<>(file);
            if (part != null) r.putAll(part);
            return r;
        };
    }

    static String liftFixture(Path java, Path tmp) throws Exception {
        Map<String, byte[]> classes = Relift2.compile(java, tmp.resolve("classes"));
        String src = Spec2.readUtf8(java);
        Matcher pm = Pattern.compile("(?m)^package\\s+([\\w.]+)\\s*;").matcher(src);
        String pkg = pm.find() ? pm.group(1).replace('.', '/') + "/" : "";
        String stem = java.getFileName().toString().replace(".java", "");
        List<String> ids = Relift2.entries(classes, pkg + stem);
        return Spec2.Canonical.document(Relift2.lift(classes, ids, "javac"));
    }

    /**
     * The records that E2 of ir-spec 7.2 moves from M5 in each fixture here (M5-T2c reviewer step): the expected documents stay the M2
     * reading they were written as (frontend/lift's and frontend/structure's ExpectedDocumentsTest read them as M3 documents, with no
     * E2), and the reading with E2 must differ from them in exactly these records, each lifted.
     */
    static final Map<String, List<String>> MOVED_BY_E2 = Map.of("Calls2.java",
            List.of("review.Calls2#cyc1(I)I lifted", "review.Calls2#cyc2(I)I lifted", "review.Calls2#viaJdk(I)I lifted", "review.Calls2#viaVia(I)I lifted"));

    static void fixture(Path java, Path expected, Path tmp) throws Exception {
        String rel = java.getFileName().toString();
        String want = Spec2.readUtf8(expected);
        Relift2.E2 = false;
        String got = liftFixture(java, tmp);
        Relift2.E2 = true;
        // M5-T2c reviewer step: the reading with E2, against the M2 reading and the JVM
        Map<String, Object> e2 = Spec2.m(Spec2.Json.parse(liftFixture(java, tmp.resolve("e2"))));
        List<String> moved = new ArrayList<>();
        List<Object> before = Spec2.l(Spec2.m(Spec2.Json.parse(want)).get("methods")), after = Spec2.l(e2.get("methods"));
        for (int i = 0; i < Math.min(before.size(), after.size()); i++) {
            Map<String, Object> b = Spec2.m(before.get(i)), x = Spec2.m(after.get(i));
            if (!Spec2.Canonical.document(Map.of("schema", "achates-ir/0.1", "methods", List.of(b))).equals(Spec2.Canonical.document(Map.of("schema", "achates-ir/0.1", "methods", List.of(x)))))
                moved.add(x.get("id") + (x.containsKey("refused") ? " refused" : " lifted"));
        }
        List<String> wantMoved = MOVED_BY_E2.getOrDefault(rel, List.of());
        if (before.size() == after.size() && moved.equals(wantMoved)) ok(rel + ": with E2 of 7.2 (from M5) the records that move are " + moved);
        else fail(rel + ": with E2 of 7.2 the records that move are " + moved + ", wanted " + wantMoved);
        if (!wantMoved.isEmpty()) {
            List<String> errsE2 = Spec2.Validator.validate(Spec2.Canonical.document(e2));
            if (errsE2.isEmpty()) ok(rel + ": the document with E2 is valid under this reader's rules"); else fail(rel + ": the document with E2: " + errsE2);
            List<String> cmpE2 = Spec2.compare(e2, tmp.resolve("e2").resolve("classes"), INPUTS, 11, bounds(Spec2.readUtf8(java)));
            if (cmpE2.size() == 1 && cmpE2.get(0).startsWith("agree:")) ok(rel + ": section 4 with E2's models (Spec2.jdkScalar) agrees with the JVM (" + cmpE2.get(0).substring(6) + " runs)");
            else fail(rel + ": section 4 with E2 against the JVM: " + cmpE2);
        }
        if (want.equals(got)) ok(rel + ": Relift2 gives expected/" + expected.getFileName() + " byte for byte");
        else { fail(rel + ": Relift2 differs from " + expected.getFileName() + " at " + Spec2.firstDiff(want, got)); Files.writeString(tmp.resolve("relift2.json"), got); }
        Object parsed = Spec2.Json.parse(want);
        String canon = Spec2.Canonical.document(Spec2.m(parsed));
        if (canon.equals(want)) ok(rel + ": the expected document is canonical"); else fail(rel + ": the expected document is not canonical at " + Spec2.firstDiff(want, canon));
        List<String> errs = Spec2.Validator.validate(want);
        if (errs.isEmpty()) ok(rel + ": valid under this reader's rules"); else fail(rel + ": " + errs);
        List<String> cmp = Spec2.compare(Spec2.m(parsed), tmp.resolve("classes"), INPUTS, 11, bounds(Spec2.readUtf8(java)));
        if (cmp.size() == 1 && cmp.get(0).startsWith("agree:")) ok(rel + ": section 4 agrees with the JVM (" + cmp.get(0).substring(6) + " runs)");
        else fail(rel + ": section 4 against the JVM: " + cmp);
    }
}
