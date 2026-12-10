import java.io.File;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.lang.reflect.Modifier;
import java.net.URLClassLoader;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashMap;
import java.util.HashSet;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;
import javax.tools.ToolProvider;

/**
 * Reviewer's independent reading of docs/ir-spec.md (M1-T1a): a strict JSON reader, the canonical
 * writer of section 9, the validator rules of section 10, and the interpreter of section 4, compared
 * with the JVM by reflection on the compiled Java source.
 *
 * <p>This reader covers the M1 subset of the spec: flat bodies of {@code assign}, {@code check.divisor}
 * and {@code return}, the expressions of M1 and the refusal records. Since M2-T1a the spec also has
 * the constructs of M2 (3.2.1 {@code lcmp}, 3.3 {@code call if switch loop block break continue
 * outlined}, 3.5 {@code outlines}, the condition {@code cmp}, section 10a). The ten M1 examples and
 * the fixtures here are M1 documents and are checked in full; a document that uses an M2 construct
 * is reported with the tag {@code M2} and checked no further, and the {@code m2-…} examples of
 * section 11 are read as strict JSON only (V-SYN-1, which did not change). The M2 reading is the
 * M2-T1a review's. The rows of section 10 that were reworded for M2 (V-BODY-1, V-LOC-1, V-USE-2,
 * V-DIV-1) say the same on a flat body; V-KIND-1 (section 8's list), V-RSN-3 (eight codes) and
 * V-RSN-4 are read as amended, because an M1 document can violate them.
 *
 * <pre>
 *   java Canon spec    <docs/ir-spec.md> <tmp dir>                    every "example: valid/*" block
 *   java Canon fixture <Fixture.java> <expected.ir.json> <tmp dir>   one review fixture
 *   java Canon patches <docs/ir-spec.md>                             the patches of section 10
 * </pre>
 *
 * Exit 0 when everything passes. Not part of the tool: this is review evidence (PLAN §1.3 forbids
 * Python in the tool; this is Java so that it can stay in the tree and be run by the gate).
 */
public class Canon {
    static int fails = 0;

    static void fail(String m) { System.out.println("FAIL " + m); fails++; }
    static void ok(String m) { System.out.println("ok   " + m); }

    public static void main(String[] a) throws Exception {
        switch (a[0]) {
            case "spec" -> spec(Path.of(a[1]), Path.of(a[2]));
            case "fixture" -> fixture(Path.of(a[1]), Path.of(a[2]), Path.of(a[3]));
            case "golden" -> golden(Path.of(a[1]), Path.of(a[2]), Path.of(a[3]));
            case "patches" -> patches(Path.of(a[1]));
            default -> throw new IllegalArgumentException("spec | fixture | golden | patches");
        }
        System.exit(fails == 0 ? 0 : 1);
    }

    // ---------------------------------------------------------------- modes

    /** An example or a patch target named {@code m2-…} is an M2 document (section 11, "M2 examples"): not this reader's. */
    static boolean isM2(String name) { return name.startsWith("m2-"); }

    static void spec(Path md, Path tmp) throws Exception {
        List<String> lines = Files.readAllLines(md, StandardCharsets.UTF_8);
        Map<String, String> sources = new LinkedHashMap<>(), examples = new LinkedHashMap<>(), m2 = new LinkedHashMap<>();
        for (int i = 0; i < lines.size(); i++) {
            String l = lines.get(i);
            String name = null; Map<String, String> into = null; String fence = null;
            if (l.startsWith("<!-- source: ") && l.endsWith(" -->")) { name = l.substring(13, l.length() - 4); into = sources; fence = "```java"; }
            if (l.startsWith("<!-- example: valid/") && l.endsWith(" -->")) { name = l.substring(20, l.length() - 4); into = examples; fence = "```json"; }
            if (name == null) continue;
            if (isM2(name)) {
                if (into != examples) continue; // an M2 source may be an assembler listing (m2-irreducible): not read
                into = m2;
            }
            if (!lines.get(i + 1).equals(fence)) { fail("spec: " + name + ": expected " + fence + " after the marker at line " + (i + 1)); continue; }
            StringBuilder sb = new StringBuilder();
            int j = i + 2;
            while (!lines.get(j).equals("```")) sb.append(lines.get(j++)).append('\n');
            into.put(name, sb.toString());
        }
        if (examples.isEmpty()) fail("spec: no M1 example found in " + md);
        for (var e : examples.entrySet()) {
            String src = sources.get(e.getKey());
            if (src == null) { fail("spec: example " + e.getKey() + " has no source block"); continue; }
            checkDocument("example " + e.getKey(), e.getValue(), src, tmp.resolve(e.getKey()), null);
        }
        for (var e : m2.entrySet()) {
            try { Json.parse(e.getValue()); ok("example " + e.getKey() + ": strict JSON (V-SYN-1); an M2 document, checked no further by this M1 reader"); }
            catch (RuntimeException ex) { fail("example " + e.getKey() + ": not strict JSON: " + ex.getMessage()); }
        }
        System.out.println(examples.size() + " M1 examples checked; " + m2.size() + " M2 examples read as JSON only (their reading is the M2-T1a review's)");
    }

    /**
     * Section 10, "Violation" column: every `<example>: set|delete|insert <pointer> [<json>]` patch, applied to its example, must make
     * the validator report the rule of its row. Only the table of section 10 is read (the rows between its heading and the next
     * `## ` heading): section 10a holds the rules of M2 and M2 patches of section 10's rules, all on `m2-…` examples. A patch of
     * section 10 that names an `m2-…` example is skipped and counted, not applied: this reader has no M2 validator.
     */
    @SuppressWarnings("unchecked")
    static void patches(Path md) throws Exception {
        List<String> lines = Files.readAllLines(md, StandardCharsets.UTF_8);
        Map<String, String> examples = new LinkedHashMap<>();
        for (int i = 0; i < lines.size(); i++) {
            String l = lines.get(i);
            if (!l.startsWith("<!-- example: valid/") || !l.endsWith(" -->")) continue;
            StringBuilder sb = new StringBuilder();
            int j = i + 2;
            while (!lines.get(j).equals("```")) sb.append(lines.get(j++)).append('\n');
            examples.put(l.substring(20, l.length() - 4), sb.toString());
        }
        java.util.regex.Pattern patch = java.util.regex.Pattern.compile("^([a-z0-9-]+): (set|delete|insert) (/\\S*)(?: (.*))?$");
        int n = 0, skipped = 0, rows = 0;
        boolean inSection10 = false;
        for (String l : lines) {
            if (l.startsWith("## ")) inSection10 = l.startsWith("## 10. ");
            if (!inSection10 || !l.startsWith("| V-")) continue;
            rows++;
            String[] cells = l.split("\\|");
            String rule = cells[1].trim(), viol = cells[cells.length - 1];
            if (rule.equals("V-SYN-1")) continue;
            java.util.regex.Matcher tick = java.util.regex.Pattern.compile("`([^`]*)`").matcher(viol);
            while (tick.find()) {
                java.util.regex.Matcher m = patch.matcher(tick.group(1));
                if (!m.matches()) { fail("patches: " + rule + ": cannot read patch `" + tick.group(1) + "`"); continue; }
                String ex = m.group(1);
                if (isM2(ex)) { skipped++; System.out.println("skip patch " + rule + ": `" + tick.group(1) + "` (an M2 example)"); continue; }
                n++;
                if (!examples.containsKey(ex)) { fail("patches: " + rule + ": no example " + ex); continue; }
                Object doc = Json.parse(examples.get(ex));
                try { apply(doc, m.group(2), m.group(3), m.group(4) == null ? null : Json.parse(m.group(4))); }
                catch (RuntimeException e) { fail("patches: " + rule + ": `" + tick.group(1) + "`: " + e.getMessage()); continue; }
                List<String> errors = new Validator((Map<String, Object>) doc).run();
                boolean hit = errors.stream().anyMatch(e -> e.startsWith(rule + " "));
                if (hit) ok("patch " + rule + ": `" + tick.group(1) + "` reports " + rule);
                else fail("patch " + rule + ": `" + tick.group(1) + "` reports " + (errors.isEmpty() ? "nothing (the document stays valid)" : errors));
            }
        }
        if (rows == 0) fail("patches: no rule row found under '## 10. ' in " + md);
        System.out.println(n + " patches of section 10 applied on M1 examples; " + skipped + " on M2 examples skipped; section 10a (M2) not read");
    }

    @SuppressWarnings("unchecked")
    static void apply(Object doc, String op, String pointer, Object value) {
        String[] parts = pointer.substring(1).split("/");
        Object cur = doc;
        for (int i = 0; i + 1 < parts.length; i++) cur = cur instanceof List<?> l ? l.get(Integer.parseInt(parts[i])) : ((Map<String, Object>) cur).get(parts[i]);
        String last = parts[parts.length - 1];
        if (cur instanceof List<?>) {
            List<Object> l = (List<Object>) cur;
            int idx = Integer.parseInt(last);
            switch (op) { case "set" -> l.set(idx, value); case "delete" -> l.remove(idx); case "insert" -> l.add(idx, value); }
        } else {
            Map<String, Object> m = (Map<String, Object>) cur;
            switch (op) {
                case "set" -> m.put(last, value);
                case "delete" -> { if (m.remove(last) == null) throw new IllegalStateException("no member " + last); }
                case "insert" -> throw new IllegalStateException("insert into an object");
            }
        }
    }

    static void fixture(Path java, Path expected, Path tmp) throws Exception {
        String src = Files.readString(java, StandardCharsets.UTF_8);
        String doc = new String(Files.readAllBytes(expected), StandardCharsets.UTF_8);
        checkDocument("fixture " + java.getFileName(), doc, src, tmp, src.split("\n", -1));
    }

    /**
     * The scope of an expected document since M2-T2c: {@code expected} is the M1 lifter's document for the fixture (what
     * {@code Lifter.lift} writes, which the lifter's GoldenTest compares byte for byte), {@code golden} the tool's document
     * under tests/fixtures/expected (what {@code achates extract} writes: the lifter and the structurer of M2). The two agree
     * on every method but those the header gives to M2 (a method part with {@code milestone: M2} or later): such a method
     * is refused in {@code expected} for an instruction of M2 and must be lifted in {@code golden}; every other record must
     * be the same bytes in both; and the golden holds no record this set does not expect (these fixtures call nothing, so
     * the closure of docs/testing.md section 3 adds none).
     *
     * <pre>java Canon golden &lt;Fixture.java&gt; &lt;expected.ir.json&gt; &lt;golden.ir.json&gt;</pre>
     */
    @SuppressWarnings("unchecked")
    static void golden(Path fixture, Path expected, Path golden) throws Exception {
        String what = "golden " + fixture.getFileName();
        String src = Files.readString(fixture, StandardCharsets.UTF_8);
        int fileMilestone = 1;
        Map<String, Integer> partMilestone = new LinkedHashMap<>();   // selector -> milestone
        String part = null;
        for (String l : src.split("\n")) {
            if (!l.startsWith("//")) break;
            java.util.regex.Matcher mm = java.util.regex.Pattern.compile("^// method:\\s*(\\S+)\\s*$").matcher(l);
            if (mm.matches()) { part = mm.group(1); partMilestone.put(part, fileMilestone); continue; }
            java.util.regex.Matcher ms = java.util.regex.Pattern.compile("^// milestone:\\s*M(\\d+)\\s*$").matcher(l);
            if (!ms.matches()) continue;
            if (part == null) { fileMilestone = Integer.parseInt(ms.group(1)); for (String k : partMilestone.keySet()) partMilestone.put(k, fileMilestone); }
            else partMilestone.put(part, Integer.parseInt(ms.group(1)));
        }
        Map<String, Object> e = (Map<String, Object>) Json.parse(Files.readString(expected, StandardCharsets.UTF_8));
        Map<String, Object> g = (Map<String, Object>) Json.parse(Files.readString(golden, StandardCharsets.UTF_8));
        Map<String, Map<String, Object>> gById = new LinkedHashMap<>();
        for (Map<String, Object> m : (List<Map<String, Object>>) g.get("methods")) gById.put((String) m.get("id"), m);
        for (Map<String, Object> m : (List<Map<String, Object>>) e.get("methods")) {
            String id = (String) m.get("id");
            String rest = id.substring(id.indexOf('#') + 1), name = rest.substring(0, rest.indexOf('('));
            Integer ms = partMilestone.containsKey(rest) ? partMilestone.get(rest) : partMilestone.getOrDefault(name, partMilestone.isEmpty() ? fileMilestone : null);
            if (ms == null) ms = fileMilestone;
            Map<String, Object> gm = gById.remove(id);
            if (gm == null) { fail(what + ": " + id + ": no record in the golden"); continue; }
            if (ms >= 2) {
                if (!m.containsKey("refused")) fail(what + ": " + id + ": the header gives it to M" + ms + ", but the M1 document lifts it");
                else if (gm.containsKey("refused")) {
                    // M3-T1c: a method the header gives to M3 may stay refused with fewer reasons: those of the instructions and types that
                    // section 6 translates from M3 (L22 to L29: aload, astore, areturn, return, ..., an array of a primitive leaf, V) go
                    List<Object> kept = new ArrayList<>();
                    for (Object r : (List<Object>) m.get("refused")) if (!m3Reason((Map<String, Object>) r)) kept.add(r);
                    String want = Canonical.compact(kept, "reason"), got = Canonical.compact(gm.get("refused"), "reason");
                    if (ms >= 3 && want.equals(got)) ok(what + ": " + id + ": refused by the M1 lifter (" + Canonical.compact(m.get("refused"), "reason") + "), and by M3's without the reasons of what M3 translates: " + got);
                    else fail(what + ": " + id + ": the header gives it to M" + ms + ", but the golden refuses it: " + got + (ms >= 3 ? " (the M1 reasons without M3's: " + want + ")" : ""));
                } else ok(what + ": " + id + ": refused by the M1 lifter (" + Canonical.compact(m.get("refused"), "reason") + "), lifted by M" + ms + "'s: the one difference the header names");
            } else {
                String eText = methodText(m), gText;
                try { gText = methodText(gm); } catch (RuntimeException ex) { fail(what + ": " + id + ": the golden's record is not an M1 record (" + ex.getMessage() + "), the header gives it to M" + ms); continue; }
                if (eText.equals(gText)) ok(what + ": " + id + ": the golden's record is the expected document's");
                else fail(what + ": " + id + ": the golden's record differs from the expected document's:\n   expected: " + eText + "\n   golden:   " + gText);
            }
        }
        for (String id : gById.keySet()) fail(what + ": " + id + ": a record of the golden this set does not expect");
    }

    /** M3-T1c: a reason of the M1 lifter that the text of M3 does not give: an instruction section 6 translates since M3, or a type it reads (an array of a primitive leaf, B, S, C, V). */
    static boolean m3Reason(Map<String, Object> r) {
        Object code = r.get("code"), d = r.get("detail");
        if ("UNSUPPORTED_INSN".equals(code) && d != null) return java.util.Set.of("aconst_null", "aload", "astore", "areturn", "return", "ifnull", "ifnonnull", "arraylength",
                "iaload", "laload", "baload", "caload", "saload", "aaload", "iastore", "lastore", "bastore", "castore", "sastore", "aastore", "newarray", "anewarray", "multianewarray", "i2b", "i2s", "i2c").contains(d);
        if ("UNSUPPORTED_TYPE".equals(code) && d instanceof String s) return s.equals("B") || s.equals("S") || s.equals("C") || s.equals("V") || (s.startsWith("[") && s.replace("[", "").matches("[ZBSCIJ]"));
        return false;
    }

    /** The canonical bytes of one method record as it stands in a document (section 9). */
    static String methodText(Map<String, Object> m) {
        Map<String, Object> doc = new LinkedHashMap<>();
        doc.put("schema", "achates-ir/0.1");
        doc.put("methods", new ArrayList<Object>(List.of(m)));
        String text = Canonical.document(doc);
        int from = text.indexOf("  \"methods\": [\n") + "  \"methods\": [\n".length();
        return text.substring(from, text.lastIndexOf("\n  ]\n}\n"));
    }

    // ---------------------------------------------------------------- one document

    @SuppressWarnings("unchecked")
    /** When set, the JVM of section 4 runs these class files instead of a javac compile of the source (the M2-S1 review: ECJ's). */
    static Path classesOverride = null;

    static void checkDocument(String what, String text, String source, Path dir, String[] sourceLines) throws Exception {
        Object parsed;
        try { parsed = Json.parse(text); } catch (RuntimeException ex) { fail(what + ": not strict JSON: " + ex.getMessage()); return; }
        if (!(parsed instanceof Map)) { fail(what + ": document is not an object"); return; }
        Map<String, Object> doc = (Map<String, Object>) parsed;

        // section 9: the text must be the canonical bytes of what it says
        try {
            String canon = Canonical.document(doc);
            if (!canon.equals(text)) {
                String[] a = text.split("\n", -1), b = canon.split("\n", -1);
                int i = 0; while (i < a.length && i < b.length && a[i].equals(b[i])) i++;
                fail(what + ": not canonical (section 9); first difference at line " + (i + 1) + ":\n   text:  " + (i < a.length ? a[i] : "<end>") + "\n   canon: " + (i < b.length ? b[i] : "<end>"));
            } else ok(what + ": canonical bytes");
        } catch (RuntimeException ex) { fail(what + ": canonical writer: " + ex.getMessage()); }

        // section 10 (the M1 reading; an M2 construct is reported with the tag "M2" and its method is not run)
        List<String> errors = new Validator(doc).run();
        if (errors.isEmpty()) ok(what + ": valid (section 10)"); else for (String e : errors) fail(what + ": " + e);
        Set<String> m2Methods = new HashSet<>();
        for (String e : errors) if (e.startsWith("M2 ")) m2Methods.add(e.substring(3, e.indexOf(' ', 3)));

        // section 4 against the JVM
        List<Map<String, Object>> methods = (List<Map<String, Object>>) doc.get("methods");
        Files.createDirectories(dir);
        java.util.regex.Matcher pc = java.util.regex.Pattern.compile("public\\s+(?:final\\s+)?class\\s+([A-Za-z_$][A-Za-z0-9_$]*)").matcher(source);
        Path srcFile = dir.resolve((pc.find() ? pc.group(1) : "Src") + ".java");
        Files.writeString(srcFile, source, StandardCharsets.UTF_8);
        Path classes = classesOverride != null ? classesOverride : dir.resolve("classes");
        if (classesOverride == null) {
            Files.createDirectories(classes);
            var javac = ToolProvider.getSystemJavaCompiler();
            int rc = javac.run(null, null, null, "-g", "--release", "21", "-encoding", "UTF-8", "-d", classes.toString(), srcFile.toString());
            if (rc != 0) { fail(what + ": javac failed"); return; }
        }
        try (URLClassLoader cl = new URLClassLoader(new java.net.URL[]{classes.toUri().toURL()}, null)) {
            for (Map<String, Object> m : methods) {
                String id = (String) m.get("id");
                if (id == null || !id.contains("#")) continue;
                String cls = id.substring(0, id.indexOf('#')), rest = id.substring(id.indexOf('#') + 1);
                String name = rest.substring(0, rest.indexOf('(')), desc = rest.substring(rest.indexOf('('));
                Method found = null;
                try {
                    for (Method jm : cl.loadClass(cls).getDeclaredMethods())
                        if (jm.getName().equals(name) && descriptor(jm).equals(desc)) found = jm;
                } catch (ClassNotFoundException ex) { fail(what + ": " + id + ": class not in the compiled source"); continue; }
                if (found == null) { fail(what + ": " + id + ": no such method in the compiled source"); continue; }
                if (sourceLines != null) checkLines(what, m, name, sourceLines);
                if (m.containsKey("refused")) { ok(what + ": " + id + ": refused, method exists"); continue; }
                if (m2Methods.contains(id)) { fail(what + ": " + id + ": uses a construct of M2, not run against the JVM by this M1 reader"); continue; }
                if (!Modifier.isStatic(found.getModifiers())) { fail(what + ": " + id + ": lifted but not static"); continue; }
                found.setAccessible(true);
                compare(what, m, found);
            }
        }
    }

    static void checkLines(String what, Map<String, Object> m, String name, String[] src) {
        int line = -1, n = 0;
        for (int i = 0; i < src.length; i++) if (src[i].contains(" " + name + "(")) { line = i + 1; n++; }
        if (n != 1) return; // several declarations on several lines: nothing to check
        List<Long> got = new ArrayList<>();
        collectLines(m.get("body"), got); collectLines(m.get("refused"), got);
        for (long l : got) if (l != line) fail(what + ": " + m.get("id") + ": line " + l + " but the method is on line " + line);
    }

    @SuppressWarnings("unchecked")
    static void collectLines(Object arr, List<Long> into) {
        if (!(arr instanceof List)) return;
        for (Object o : (List<Object>) arr) if (o instanceof Map mm && mm.get("line") instanceof Long l) into.add(l);
    }

    static String descriptor(Method m) {
        StringBuilder s = new StringBuilder("(");
        for (Class<?> p : m.getParameterTypes()) s.append(desc(p));
        return s.append(')').append(desc(m.getReturnType())).toString();
    }

    static String desc(Class<?> c) {
        if (c == int.class) return "I"; if (c == long.class) return "J"; if (c == boolean.class) return "Z";
        if (c == void.class) return "V"; if (c == float.class) return "F"; if (c == double.class) return "D";
        if (c == byte.class) return "B"; if (c == short.class) return "S"; if (c == char.class) return "C";
        if (c.isArray()) return "[" + desc(c.getComponentType());
        return "L" + c.getName().replace('.', '/') + ";";
    }

    // ---------------------------------------------------------------- section 4 against the JVM

    static final int[] INTS = {0, 1, -1, 2, -2, 3, 5, 7, 31, 32, 33, 63, 64, 65, 127, 128, 255, 256, 32767, 32768, 65535, 65536,
        Integer.MIN_VALUE, Integer.MIN_VALUE + 1, Integer.MAX_VALUE, Integer.MAX_VALUE - 1, 0x55555555, 0xAAAAAAAA};
    static final long[] LONGS = {0, 1, -1, 2, -2, 3, 31, 32, 33, 63, 64, 65, 0x7fffffffL, 0x80000000L, 0xffffffffL, 0x100000000L, 0x100000001L,
        Long.MIN_VALUE, Long.MIN_VALUE + 1, Long.MAX_VALUE, Long.MAX_VALUE - 1, 0x5555555555555555L, 0xAAAAAAAAAAAAAAAAL, (1L << 53) + 1};
    /** The runs of one method: every step-th tuple of the edge product, at most 120,000. A gate part may ask for fewer with {@code -Dcanon.cap=N}
     *  (review/M1-S1, M4-T2a finding A16; its --deep runs the 120,000): at most N runs, with the least step from total/N up whose tuples give
     *  every parameter each of its edge values ({@link #everyValue}), so that the stride holds no parameter to some of them (step 6 over (III)
     *  tries the even indices of the last parameter only, step 9 all 28). */
    static final int CAP = Integer.getInteger("canon.cap", 120_000);
    static final boolean GATE_CAP = System.getProperty("canon.cap") != null;

    @SuppressWarnings("unchecked")
    static void compare(String what, Map<String, Object> m, Method jm) {
        List<Map<String, Object>> params = (List<Map<String, Object>>) m.get("params");
        int n = params.size();
        Object[][] domain = new Object[n][];
        for (int i = 0; i < n; i++) {
            String t = (String) params.get(i).get("type");
            domain[i] = switch (t) {
                case "I" -> Arrays.stream(INTS).boxed().toArray();
                case "J" -> Arrays.stream(LONGS).boxed().toArray();
                case "Z" -> new Object[]{Boolean.FALSE, Boolean.TRUE};
                default -> null;
            };
            if (domain[i] == null) { fail(what + ": " + m.get("id") + ": parameter type " + t); return; }
        }
        long total = 1; for (Object[] d : domain) total *= d.length;
        long step = Math.max(1, (total + CAP - 1) / CAP);
        if (GATE_CAP && step > 1) {
            long s = step;
            while (!everyValue(total, s, domain) && s < step + 100_000) s++;
            if (everyValue(total, s, domain)) step = s;
            else { fail(what + ": " + m.get("id") + ": no step of at most " + CAP + " runs gives every parameter all its edge values"); return; }
        }
        long runs = 0, mismatches = 0;
        Interp interp = new Interp(m);
        for (long idx = 0; idx < total; idx += step) {
            Object[] args = new Object[n]; long r = idx;
            for (int i = n - 1; i >= 0; i--) { args[i] = domain[i][(int) (r % domain[i].length)]; r /= domain[i].length; }
            String jvm;
            try { jvm = "ok " + jm.invoke(null, args); }
            catch (InvocationTargetException ex) { jvm = "throw " + ex.getCause().getClass().getName(); }
            catch (IllegalAccessException ex) { throw new RuntimeException(ex); }
            String model;
            try { model = interp.run(args); } catch (RuntimeException ex) { model = "MODEL ERROR " + ex.getMessage(); }
            runs++;
            if (!jvm.equals(model) && mismatches++ < 5) fail(what + ": " + m.get("id") + Arrays.toString(args) + ": JVM " + jvm + ", IR " + model);
        }
        if (mismatches == 0) ok(what + ": " + m.get("id") + ": " + runs + " runs agree with the JVM");
        else fail(what + ": " + m.get("id") + ": " + mismatches + " of " + runs + " runs disagree");
    }

    /** The tuples 0, step, 2 step, ... of the edge product give each parameter every one of its values. */
    static boolean everyValue(long total, long step, Object[][] domain) {
        int n = domain.length, left = 0;
        boolean[][] seen = new boolean[n][];
        for (int i = 0; i < n; i++) { seen[i] = new boolean[domain[i].length]; left += domain[i].length; }
        for (long idx = 0; idx < total && left > 0; idx += step) {
            long r = idx;
            for (int i = n - 1; i >= 0; i--) { int v = (int) (r % domain[i].length); r /= domain[i].length; if (!seen[i][v]) { seen[i][v] = true; left--; } }
        }
        return left == 0;
    }

    /** Section 4, literally: state, statements in order, first return or first failing check ends the run. */
    static final class Interp {
        final List<String> names = new ArrayList<>();
        final List<Map<String, Object>> body;

        @SuppressWarnings("unchecked")
        Interp(Map<String, Object> m) {
            for (Map<String, Object> p : (List<Map<String, Object>>) m.get("params")) names.add((String) p.get("name"));
            body = (List<Map<String, Object>>) m.get("body");
        }

        String run(Object[] args) {
            Map<String, Object> st = new HashMap<>();
            for (int i = 0; i < args.length; i++) st.put(names.get(i), args[i]);
            for (Map<String, Object> s : body) {
                switch ((String) s.get("k")) {
                    case "assign" -> st.put((String) s.get("local"), eval(s.get("value"), st));
                    case "check.divisor" -> {
                        Object d = eval(s.get("divisor"), st);
                        boolean zero = d instanceof Integer i ? i == 0 : (Long) d == 0L;
                        if (zero) return "throw java.lang.ArithmeticException";
                    }
                    case "return" -> { return "ok " + eval(s.get("value"), st); }
                    default -> throw new IllegalStateException("statement " + s.get("k"));
                }
            }
            throw new IllegalStateException("body ended without return");
        }

        @SuppressWarnings("unchecked")
        static Object eval(Object o, Map<String, Object> st) {
            Map<String, Object> e = (Map<String, Object>) o;
            switch ((String) e.get("k")) {
                case "const": return e.get("type").equals("I") ? (Object) Integer.parseInt((String) e.get("value")) : (Object) Long.parseLong((String) e.get("value"));
                case "load": {
                    String name = (String) ((Map<String, Object>) e.get("place")).get("name");
                    if (!st.containsKey(name)) throw new IllegalStateException("load of " + name + " which holds nothing");
                    return st.get(name);
                }
                case "unop": {
                    Object a = eval(e.get("arg"), st);
                    return switch ((String) e.get("op")) { case "ineg" -> -(Integer) a; case "lneg" -> -(Long) a; default -> throw new IllegalStateException("unop " + e.get("op")); };
                }
                case "conv": {
                    Object a = eval(e.get("arg"), st);
                    return switch ((String) e.get("op")) {
                        case "i2l" -> (long) (Integer) a;
                        case "l2i" -> (int) (long) (Long) a;
                        case "ofBool" -> ((Boolean) a) ? 1 : 0;
                        case "toBool" -> ((Integer) a & 1) == 1;
                        default -> throw new IllegalStateException("conv " + e.get("op"));
                    };
                }
                case "binop": {
                    Object l = eval(e.get("left"), st), r = eval(e.get("right"), st);
                    String op = (String) e.get("op");
                    if (op.startsWith("i")) {
                        int x = (Integer) l, y = (Integer) r;
                        return switch (op) {
                            case "iadd" -> x + y; case "isub" -> x - y; case "imul" -> x * y;
                            case "idiv" -> { if (y == 0) throw new IllegalStateException("idiv by zero reached"); yield x / y; }
                            case "irem" -> { if (y == 0) throw new IllegalStateException("irem by zero reached"); yield x % y; }
                            case "iand" -> x & y; case "ior" -> x | y; case "ixor" -> x ^ y;
                            case "ishl" -> x << y; case "ishr" -> x >> y; case "iushr" -> x >>> y;
                            default -> throw new IllegalStateException("binop " + op);
                        };
                    }
                    long x = (Long) l;
                    if (op.equals("lshl") || op.equals("lshr") || op.equals("lushr")) {
                        int y = (Integer) r;
                        return switch (op) { case "lshl" -> x << y; case "lshr" -> x >> y; default -> x >>> y; };
                    }
                    long y = (Long) r;
                    return switch (op) {
                        case "ladd" -> x + y; case "lsub" -> x - y; case "lmul" -> x * y;
                        case "ldiv" -> { if (y == 0) throw new IllegalStateException("ldiv by zero reached"); yield x / y; }
                        case "lrem" -> { if (y == 0) throw new IllegalStateException("lrem by zero reached"); yield x % y; }
                        case "land" -> x & y; case "lor" -> x | y; case "lxor" -> x ^ y;
                        default -> throw new IllegalStateException("binop " + op);
                    };
                }
                default: throw new IllegalStateException("expr " + e.get("k"));
            }
        }
    }

    // ---------------------------------------------------------------- section 9: canonical writer

    static final class Canonical {
        static final Map<String, String[]> ORDER = new HashMap<>();
        static {
            ORDER.put("lifted", new String[]{"id", "compiler", "params", "ret", "locals", "body"});
            ORDER.put("refused", new String[]{"id", "compiler", "refused"});
            ORDER.put("param", new String[]{"name", "type", "nullable", "unsigned"});
            ORDER.put("ret", new String[]{"type", "nullable", "unsigned"});
            ORDER.put("local", new String[]{"name", "type"});
            ORDER.put("reason", new String[]{"code", "detail", "at", "line"});
            ORDER.put("assign", new String[]{"k", "local", "value", "line"});
            ORDER.put("check.divisor", new String[]{"k", "divisor", "line"});
            ORDER.put("return", new String[]{"k", "value", "line"});
            ORDER.put("const", new String[]{"k", "type", "value"});
            ORDER.put("load", new String[]{"k", "place"});
            ORDER.put("unop", new String[]{"k", "op", "arg"});
            ORDER.put("conv", new String[]{"k", "op", "arg"});
            ORDER.put("binop", new String[]{"k", "op", "left", "right"});
            ORDER.put("place.local", new String[]{"k", "name"});
        }

        @SuppressWarnings("unchecked")
        static String document(Map<String, Object> doc) {
            StringBuilder sb = new StringBuilder();
            sb.append("{\n  \"schema\": ").append(str(doc.get("schema"))).append(",\n  \"methods\": [\n");
            List<Object> methods = (List<Object>) doc.get("methods");
            for (int i = 0; i < methods.size(); i++) {
                Map<String, Object> m = (Map<String, Object>) methods.get(i);
                String kind = m.containsKey("refused") ? "refused" : "lifted";
                if (m.containsKey("outlines")) throw new IllegalStateException("M2 construct outlines (3.5) in " + m.get("id") + ": outside this M1 reader");
                sb.append("    {\n");
                String[] order = ORDER.get(kind);
                List<String> present = new ArrayList<>();
                for (String key : order) if (m.containsKey(key)) present.add(key);
                for (String key : m.keySet()) if (!Arrays.asList(order).contains(key)) throw new IllegalStateException("member " + key + " has no place in a " + kind + " method");
                for (int j = 0; j < present.size(); j++) {
                    String key = present.get(j);
                    sb.append("      \"").append(key).append("\": ");
                    switch (key) {
                        case "params" -> sb.append(expandedArray((List<Object>) m.get(key), 6, "param"));
                        case "locals" -> sb.append(expandedArray((List<Object>) m.get(key), 6, "local"));
                        case "body" -> sb.append(expandedArray((List<Object>) m.get(key), 6, "node"));
                        case "refused" -> sb.append(expandedArray((List<Object>) m.get(key), 6, "reason"));
                        case "ret" -> sb.append(compact(m.get(key), "ret"));
                        default -> sb.append(str(m.get(key)));
                    }
                    sb.append(j + 1 < present.size() ? ",\n" : "\n");
                }
                sb.append("    }").append(i + 1 < methods.size() ? ",\n" : "\n");
            }
            sb.append("  ]\n}\n");
            return sb.toString();
        }

        static String expandedArray(List<Object> list, int indent, String kind) {
            if (list.isEmpty()) return "[]";
            StringBuilder sb = new StringBuilder("[\n");
            String pad = " ".repeat(indent + 2);
            for (int i = 0; i < list.size(); i++) sb.append(pad).append(compact(list.get(i), kind)).append(i + 1 < list.size() ? ",\n" : "\n");
            return sb.append(" ".repeat(indent)).append(']').toString();
        }

        @SuppressWarnings("unchecked")
        static String compact(Object v, String kind) {
            if (v instanceof String s) return str(s);
            if (v instanceof Long || v instanceof Boolean) return v.toString();
            if (v instanceof List<?> l) {
                StringBuilder sb = new StringBuilder("[");
                for (int i = 0; i < l.size(); i++) { if (i > 0) sb.append(','); sb.append(compact(l.get(i), kind)); }
                return sb.append(']').toString();
            }
            Map<String, Object> m = (Map<String, Object>) v;
            String k = kind;
            if (kind.equals("node")) {
                Object kk = m.get("k");
                if (!(kk instanceof String)) throw new IllegalStateException("node without k");
                k = kk.equals("local") ? "place.local" : (String) kk;
            }
            String[] order = ORDER.get(k);
            if (order == null && Validator.M2_KINDS.contains(k)) throw new IllegalStateException("M2 construct " + k + ": outside this M1 reader");
            if (order == null) throw new IllegalStateException("unknown kind " + k);
            for (String key : m.keySet()) if (!Arrays.asList(order).contains(key)) throw new IllegalStateException("member " + key + " has no place in " + k);
            StringBuilder sb = new StringBuilder("{");
            boolean first = true;
            for (String key : order) {
                if (!m.containsKey(key)) continue;
                if (!first) sb.append(','); first = false;
                sb.append(str(key)).append(':');
                Object val = m.get(key);
                boolean nested = key.equals("value") || key.equals("divisor") || key.equals("left") || key.equals("right") || key.equals("arg") || key.equals("place");
                sb.append(nested && val instanceof Map ? compact(val, "node") : compact(val, k));
            }
            return sb.append('}').toString();
        }

        static String str(Object o) {
            String s = (String) o;
            StringBuilder sb = new StringBuilder("\"");
            for (int i = 0; i < s.length(); i++) {
                char c = s.charAt(i);
                if (c == '"') sb.append("\\\""); else if (c == '\\') sb.append("\\\\");
                else if (c < 0x20) sb.append(String.format("\\u%04x", (int) c)); else sb.append(c);
            }
            return sb.append('"').toString();
        }
    }

    // ---------------------------------------------------------------- strict JSON reader (V-SYN-1)

    static final class Json {
        final String s; int i = 0;
        Json(String s) { this.s = s; }

        static Object parse(String text) {
            if (text.startsWith("﻿")) throw new IllegalStateException("byte-order mark");
            Json j = new Json(text);
            Object v = j.value();
            j.ws();
            if (j.i != text.length()) throw new IllegalStateException("text after the value at " + j.i);
            return v;
        }

        void ws() { while (i < s.length() && " \t\n\r".indexOf(s.charAt(i)) >= 0) i++; }

        Object value() {
            ws();
            if (i >= s.length()) throw new IllegalStateException("unexpected end");
            char c = s.charAt(i);
            if (c == '{') return object();
            if (c == '[') return array();
            if (c == '"') return string();
            if (s.startsWith("true", i)) { i += 4; return Boolean.TRUE; }
            if (s.startsWith("false", i)) { i += 5; return Boolean.FALSE; }
            if (s.startsWith("null", i)) throw new IllegalStateException("null at " + i);
            return number();
        }

        Map<String, Object> object() {
            Map<String, Object> m = new LinkedHashMap<>();
            i++; ws();
            if (s.charAt(i) == '}') { i++; return m; }
            while (true) {
                ws();
                if (s.charAt(i) != '"') throw new IllegalStateException("member name expected at " + i);
                String k = string();
                ws();
                if (s.charAt(i) != ':') throw new IllegalStateException("':' expected at " + i);
                i++;
                Object v = value();
                if (m.put(k, v) != null) throw new IllegalStateException("member " + k + " twice");
                ws();
                char c = s.charAt(i++);
                if (c == '}') return m;
                if (c != ',') throw new IllegalStateException("',' or '}' expected at " + (i - 1));
            }
        }

        List<Object> array() {
            List<Object> l = new ArrayList<>();
            i++; ws();
            if (s.charAt(i) == ']') { i++; return l; }
            while (true) {
                l.add(value());
                ws();
                char c = s.charAt(i++);
                if (c == ']') return l;
                if (c != ',') throw new IllegalStateException("',' or ']' expected at " + (i - 1));
            }
        }

        String string() {
            i++;
            StringBuilder sb = new StringBuilder();
            while (true) {
                char c = s.charAt(i++);
                if (c == '"') return sb.toString();
                if (c < 0x20) throw new IllegalStateException("control character in a string");
                if (c != '\\') { sb.append(c); continue; }
                char e = s.charAt(i++);
                switch (e) {
                    case '"' -> sb.append('"'); case '\\' -> sb.append('\\'); case '/' -> sb.append('/');
                    case 'b' -> sb.append('\b'); case 'f' -> sb.append('\f'); case 'n' -> sb.append('\n'); case 'r' -> sb.append('\r'); case 't' -> sb.append('\t');
                    case 'u' -> { sb.append((char) Integer.parseInt(s.substring(i, i + 4), 16)); i += 4; }
                    default -> throw new IllegalStateException("bad escape \\" + e);
                }
            }
        }

        Long number() {
            int st = i;
            if (s.charAt(i) == '-') i++;
            while (i < s.length() && Character.isDigit(s.charAt(i))) i++;
            String t = s.substring(st, i);
            if (i < s.length() && ".eE".indexOf(s.charAt(i)) >= 0) throw new IllegalStateException("number with fraction or exponent at " + st);
            if (!t.matches("-?(0|[1-9][0-9]*)")) throw new IllegalStateException("bad number '" + t + "' at " + st);
            if (t.equals("-0")) throw new IllegalStateException("-0 at " + st);
            return Long.parseLong(t);
        }
    }

    // ---------------------------------------------------------------- section 10

    static final class Validator {
        final Map<String, Object> doc;
        final List<String> errors = new ArrayList<>();
        /** Section 8's table: the kinds a document may not use (V-KIND-1 "reserved"). The M2 constructs left it at M2-T1a. */
        static final Set<String> RESERVED_K = Set.of("field", "static", "elem", "alen", "new", "newarray", "multianewarray", "store", "throw", "check.nonnull", "check.index", "check.newsize",
                "test");   // M6-T4b reviewer step: 3.2.4's tag test, a kind of M6
        /** The statement kinds of M2 (3.3, 3.5): valid in the spec, outside this M1 reader. */
        static final Set<String> M2_STMT = Set.of("call", "if", "switch", "loop", "block", "break", "continue", "outlined");
        /** Every node kind of M2: the statements, the condition `cmp` (3.2.2), and the `outline` object of 3.5. */
        static final Set<String> M2_KINDS = Set.of("call", "if", "switch", "loop", "block", "break", "continue", "outlined", "cmp", "outline");
        static final Set<String> BIN_II = Set.of("iadd", "isub", "imul", "idiv", "irem", "iand", "ior", "ixor", "ishl", "ishr", "iushr");
        static final Set<String> BIN_JJ = Set.of("ladd", "lsub", "lmul", "ldiv", "lrem", "land", "lor", "lxor");
        static final Set<String> BIN_JI = Set.of("lshl", "lshr", "lushr");
        static final Set<String> DIVS = Set.of("idiv", "irem", "ldiv", "lrem");
        /** Section 7: the codes the lifter and the structurer write, and which take a `detail` (V-RSN-3): the eight of M1 and M2, `NULL_ELEMENTS` (M3), the four
         *  of M4 (`IDENTITY`, `MUTABLE_STATIC`, `STATIC_ARRAY_WRITE`, `UNRESOLVED_DISPATCH`) and, from M5 (L38, the M5-T1d reviewer step), `CLINIT_SIDE_EFFECT`;
         *  the detail is required for the first four and absent for the rest (section 7, "detail"). Section 10's row still counts "thirteen" (a remark of M5-T1d). */
        static final Set<String> CODES = Set.of("UNSUPPORTED_INSN", "UNSUPPORTED_TYPE", "FLOAT", "INVOKEDYNAMIC", "EXCEPTION_HANDLER", "MONITOR", "UNKNOWN_EXTERNAL", "IRREDUCIBLE_CFG",
                "NULL_ELEMENTS", "IDENTITY", "MUTABLE_STATIC", "STATIC_ARRAY_WRITE", "UNRESOLVED_DISPATCH", "CLINIT_SIDE_EFFECT");
        static final Set<String> DETAIL_REQUIRED = Set.of("UNSUPPORTED_INSN", "UNSUPPORTED_TYPE", "FLOAT", "UNKNOWN_EXTERNAL");
        /** V-RSN-4 (10a, on reasons, which an M1 document has): these two carry an `at`, and `UNKNOWN_EXTERNAL`'s detail is a method id. */
        static final Set<String> AT_REQUIRED = Set.of("UNKNOWN_EXTERNAL", "IRREDUCIBLE_CFG");
        /** A method id of 2.2. */
        static final String ID = "[^\\x00-\\x20\\x7f.;\\[/#()<>\"\\\\]+(\\.[^\\x00-\\x20\\x7f.;\\[/#()<>\"\\\\]+)*#([^\\x00-\\x20\\x7f.;\\[/#()<>\"\\\\]+|<init>|<clinit>)\\((\\[*([ZBSCIJFD]|L[^;]+;))*\\)(\\[*([ZBSCIJFD]|L[^;]+;)|V)";

        Validator(Map<String, Object> doc) { this.doc = doc; }

        void err(String rule, String id, String ptr, String text) { errors.add(rule + " " + id + " " + ptr + ": " + text); }

        @SuppressWarnings("unchecked")
        List<String> run() {
            members("V-SYN-2", "-", "", doc, Set.of("schema", "methods"), Set.of());
            if (!"achates-ir/0.1".equals(doc.get("schema"))) err("V-DOC-1", "-", "/schema", "schema is " + doc.get("schema"));
            if (!(doc.get("methods") instanceof List)) { err("V-SYN-2", "-", "/methods", "not an array"); return errors; }
            List<Object> methods = (List<Object>) doc.get("methods");
            if (methods.isEmpty()) err("V-DOC-2", "-", "/methods", "empty");
            byte[] prev = null;
            for (int i = 0; i < methods.size(); i++) {
                if (!(methods.get(i) instanceof Map)) { err("V-SYN-2", "-", "/methods/" + i, "not an object"); continue; }
                Map<String, Object> m = (Map<String, Object>) methods.get(i);
                String id = m.get("id") instanceof String s ? s : "?";
                byte[] b = id.getBytes(StandardCharsets.UTF_8);
                if (prev != null && Arrays.compareUnsigned(prev, b) >= 0) err("V-DOC-2", id, "/methods/" + i + "/id", "not after the previous id");
                prev = b;
                method(m, id, "/methods/" + i);
            }
            return errors;
        }

        void members(String rule, String id, String ptr, Map<String, Object> m, Set<String> required, Set<String> optional) {
            for (String k : required) if (!m.containsKey(k)) err(rule, id, ptr, "missing member " + k);
            for (String k : m.keySet()) if (!required.contains(k) && !optional.contains(k)) err(rule, id, ptr, "unknown member " + k);
        }

        @SuppressWarnings("unchecked")
        void method(Map<String, Object> m, String id, String ptr) {
            boolean refused = m.containsKey("refused");
            boolean lifted = m.containsKey("params") || m.containsKey("ret") || m.containsKey("locals") || m.containsKey("body");
            if (refused && lifted) err("V-METH-1", id, ptr, "both refused and lifted members");
            if (refused) members("V-SYN-2", id, ptr, m, Set.of("id", "compiler", "refused"), Set.of());
            else members("V-SYN-2", id, ptr, m, Set.of("id", "compiler", "params", "ret", "locals", "body"), Set.of("outlines"));
            if (m.containsKey("outlines")) err("M2", id, ptr + "/outlines", "outlines (3.5) is a construct of M2: outside this M1 reader");
            if (!id.matches(ID)) err("V-ID-1", id, ptr + "/id", "malformed id");
            if (!(m.get("compiler") instanceof String c && Set.of("javac", "ecj", "kotlinc", "assembler").contains(c))) err("V-CMP-1", id, ptr + "/compiler", "compiler " + m.get("compiler"));
            if (refused) { reasons(m, id, ptr); return; }
            if (!(m.get("params") instanceof List) || !(m.get("locals") instanceof List) || !(m.get("body") instanceof List) || !(m.get("ret") instanceof Map)) { err("V-SYN-2", id, ptr, "wrong member types"); return; }
            List<Object> params = (List<Object>) m.get("params"), locals = (List<Object>) m.get("locals"), body = (List<Object>) m.get("body");
            Map<String, Object> ret = (Map<String, Object>) m.get("ret");
            Map<String, String> types = new LinkedHashMap<>();
            Set<String> paramNames = new HashSet<>(), zParams = new HashSet<>();
            List<String> zOrder = new ArrayList<>();
            List<String> descTypes = descriptorTypes(id);
            for (int i = 0; i < params.size(); i++) {
                Map<String, Object> p = (Map<String, Object>) params.get(i);
                members("V-SYN-2", id, ptr + "/params/" + i, p, Set.of("name", "type", "nullable", "unsigned"), Set.of());
                String name = String.valueOf(p.get("name")), type = String.valueOf(p.get("type"));
                if (!name.matches("[A-Za-z_][A-Za-z0-9_]*")) err("V-NAME-1", id, ptr + "/params/" + i + "/name", name);
                if (types.containsKey(name)) err("V-NAME-1", id, ptr + "/params/" + i + "/name", "duplicate " + name);
                if (!Set.of("Z", "I", "J").contains(type)) err("V-TYP-1", id, ptr + "/params/" + i + "/type", type);
                if (!Boolean.FALSE.equals(p.get("nullable")) || !Boolean.FALSE.equals(p.get("unsigned"))) err("V-FLAG-1", id, ptr + "/params/" + i, "flag not false");
                if (descTypes != null && (i + 1 >= descTypes.size() || !descTypes.get(i).equals(type))) err("V-SIG-1", id, ptr + "/params/" + i + "/type", "does not match the descriptor");
                types.put(name, type); paramNames.add(name);
                if (type.equals("Z")) { zParams.add(name); zOrder.add(name); }
            }
            if (descTypes != null && descTypes.size() - 1 != params.size()) err("V-SIG-1", id, ptr + "/params", "count differs from the descriptor");
            members("V-SYN-2", id, ptr + "/ret", ret, Set.of("type", "nullable", "unsigned"), Set.of());
            String retType = String.valueOf(ret.get("type"));
            if (!Set.of("Z", "I", "J").contains(retType)) err("V-TYP-1", id, ptr + "/ret/type", retType);
            if (descTypes != null && !descTypes.get(descTypes.size() - 1).equals(retType)) err("V-SIG-1", id, ptr + "/ret/type", "does not match the descriptor");
            if (!Boolean.FALSE.equals(ret.get("nullable")) || !Boolean.FALSE.equals(ret.get("unsigned"))) err("V-FLAG-1", id, ptr + "/ret", "flag not false");
            List<String> localOrder = new ArrayList<>();
            for (int i = 0; i < locals.size(); i++) {
                Map<String, Object> l = (Map<String, Object>) locals.get(i);
                members("V-SYN-2", id, ptr + "/locals/" + i, l, Set.of("name", "type"), Set.of());
                String name = String.valueOf(l.get("name")), type = String.valueOf(l.get("type"));
                if (!name.matches("[A-Za-z_][A-Za-z0-9_]*")) err("V-NAME-1", id, ptr + "/locals/" + i + "/name", name);
                if (types.containsKey(name)) err("V-NAME-1", id, ptr + "/locals/" + i + "/name", "duplicate " + name);
                if (!Set.of("I", "J").contains(type)) err("V-TYP-1", id, ptr + "/locals/" + i + "/type", type);
                types.put(name, type); localOrder.add(name);
            }
            // body
            if (body.isEmpty()) { err("V-BODY-1", id, ptr + "/body", "empty"); return; }
            Set<String> assigned = new HashSet<>();
            List<String> firstAssign = new ArrayList<>();
            for (int i = 0; i < body.size(); i++) {
                if (!(body.get(i) instanceof Map)) { err("V-SYN-2", id, ptr + "/body/" + i, "not an object"); continue; }
                Map<String, Object> s = (Map<String, Object>) body.get(i);
                String sp = ptr + "/body/" + i;
                String k = String.valueOf(s.get("k"));
                boolean last = i == body.size() - 1;
                if (k.equals("return") != last) err("V-BODY-1", id, sp, last ? "body does not end with return" : "return before the end");
                if (s.get("line") instanceof Long ln && (ln < 1 || ln > 65535)) err("V-SYN-3", id, sp + "/line", "line " + ln);
                switch (k) {
                    case "assign" -> {
                        members("V-SYN-2", id, sp, s, Set.of("k", "local", "value"), Set.of("line"));
                        String target = String.valueOf(s.get("local"));
                        String vt = type(s.get("value"), sp + "/value", id, types, assigned, paramNames, zParams);
                        if (!types.containsKey(target)) err("V-ASG-1", id, sp + "/local", "undeclared " + target);
                        else if (zParams.contains(target)) err("V-ASG-1", id, sp + "/local", "Z parameter " + target);
                        else if (!vt.equals("?") && !vt.equals(types.get(target))) err("V-ASG-1", id, sp, "value " + vt + " into " + types.get(target));
                        if (!paramNames.contains(target) && !assigned.contains(target)) firstAssign.add(target);
                        assigned.add(target);
                    }
                    case "check.divisor" -> {
                        members("V-SYN-2", id, sp, s, Set.of("k", "divisor"), Set.of("line"));
                        String dt = type(s.get("divisor"), sp + "/divisor", id, types, assigned, paramNames, zParams);
                        if (!dt.equals("?") && !dt.equals("I") && !dt.equals("J")) err("V-CHK-1", id, sp, "divisor of type " + dt);
                    }
                    case "return" -> {
                        members("V-SYN-2", id, sp, s, Set.of("k", "value"), Set.of("line"));
                        String vt = type(s.get("value"), sp + "/value", id, types, assigned, paramNames, zParams);
                        if (!vt.equals("?") && !vt.equals(retType)) err("V-RET-1", id, sp, "returns " + vt + " in a " + retType + " method");
                        if (retType.equals("Z") && !(s.get("value") instanceof Map v && "conv".equals(v.get("k")) && "toBool".equals(v.get("op")))) err("V-RET-1", id, sp, "Z method does not return through toBool");
                    }
                    default -> {
                        if (M2_STMT.contains(k)) err("M2", id, sp, k + " (3.3, 3.5) is a statement of M2: outside this M1 reader");
                        else err("V-KIND-1", id, sp + "/k", RESERVED_K.contains(k) ? "reserved " + k : "unknown " + k + (k.equals("cmp") ? " (a condition where a statement stands)" : ""));
                    }
                }
                for (Object node : nodes(s)) {
                    Map<String, Object> n = (Map<String, Object>) node;
                    if ("conv".equals(n.get("k")) && "toBool".equals(n.get("op")) && !(k.equals("return") && n == s.get("value"))) err("V-BOOL-1", id, sp, "toBool outside the return value");
                }
                divisions(s, i, body, id, sp);
            }
            if (!firstAssign.equals(localOrder)) err("V-LOC-1", id, ptr + "/locals", "locals " + localOrder + " but first assignments " + firstAssign);
            // V-BOOL-1 (c) and (a): the copies
            for (int i = 0; i < zOrder.size(); i++) {
                if (i >= body.size()) { err("V-BOOL-1", id, ptr + "/body", "no copy statement for " + zOrder.get(i)); break; }
                Map<String, Object> s = (Map<String, Object>) body.get(i);
                boolean okCopy = "assign".equals(s.get("k")) && s.get("value") instanceof Map v && "conv".equals(v.get("k")) && "ofBool".equals(v.get("op"))
                    && v.get("arg") instanceof Map a && "load".equals(a.get("k")) && a.get("place") instanceof Map pl && zOrder.get(i).equals(pl.get("name"))
                    && !paramNames.contains(String.valueOf(s.get("local"))) && "I".equals(types.get(String.valueOf(s.get("local"))));
                if (!okCopy) err("V-BOOL-1", id, ptr + "/body/" + i, "not the copy statement of " + zOrder.get(i));
            }
            for (int i = 0; i < body.size(); i++) {
                for (Object node : nodes(body.get(i))) {
                    Map<String, Object> n = (Map<String, Object>) node;
                    if ("load".equals(n.get("k")) && n.get("place") instanceof Map pl && zParams.contains(String.valueOf(pl.get("name")))) {
                        boolean inCopy = i < zOrder.size() && zOrder.get(i).equals(pl.get("name")) && ((Map<String, Object>) body.get(i)).get("value") instanceof Map v && v.get("arg") == n;
                        if (!inCopy) err("V-BOOL-1", id, ptr + "/body/" + i, "load of Z parameter " + pl.get("name") + " outside its copy");
                    }
                }
            }
        }

        /** Every node of a statement (expression trees, depth first, including the statement itself). */
        @SuppressWarnings("unchecked")
        static List<Object> nodes(Object o) {
            List<Object> out = new ArrayList<>();
            if (!(o instanceof Map)) return out;
            out.add(o);
            Map<String, Object> m = (Map<String, Object>) o;
            for (String key : new String[]{"value", "divisor", "left", "right", "arg", "place"}) if (m.get(key) instanceof Map) out.addAll(nodes(m.get(key)));
            return out;
        }

        /** V-DIV-1 for every division node in statement i. */
        @SuppressWarnings("unchecked")
        void divisions(Map<String, Object> s, int i, List<Object> body, String id, String sp) {
            for (Object node : nodes(s)) {
                Map<String, Object> n = (Map<String, Object>) node;
                if (!"binop".equals(n.get("k")) || !DIVS.contains(String.valueOf(n.get("op")))) continue;
                Object right = n.get("right");
                Set<String> reads = new HashSet<>();
                for (Object r : nodes(right)) if (r instanceof Map rm && "load".equals(rm.get("k")) && rm.get("place") instanceof Map pl) reads.add(String.valueOf(pl.get("name")));
                boolean guarded = false;
                for (int c = i - 1; c >= 0 && !guarded; c--) {
                    Map<String, Object> cs = (Map<String, Object>) body.get(c);
                    if (!"check.divisor".equals(cs.get("k")) || !right.equals(cs.get("divisor"))) continue;
                    boolean clobbered = false;
                    for (int b = c + 1; b < i; b++) {
                        Map<String, Object> bs = (Map<String, Object>) body.get(b);
                        if ("assign".equals(bs.get("k")) && reads.contains(String.valueOf(bs.get("local")))) clobbered = true;
                    }
                    if (!clobbered) guarded = true;
                }
                if (!guarded) err("V-DIV-1", id, sp, n.get("op") + " with divisor " + Canonical.compact(right, "node") + " has no unbroken check.divisor before it");
            }
        }

        /** Type of an expression, with V-TYPE-1, V-USE-1, V-USE-2, V-CONST-1, V-KIND-1 on the way; "?" after an error. */
        @SuppressWarnings("unchecked")
        String type(Object o, String ptr, String id, Map<String, String> types, Set<String> assigned, Set<String> params, Set<String> zParams) {
            if (!(o instanceof Map)) { err("V-SYN-2", id, ptr, "expression is not an object"); return "?"; }
            Map<String, Object> e = (Map<String, Object>) o;
            String k = String.valueOf(e.get("k"));
            switch (k) {
                case "const": {
                    members("V-SYN-2", id, ptr, e, Set.of("k", "type", "value"), Set.of());
                    String t = String.valueOf(e.get("type")), v = String.valueOf(e.get("value"));
                    if (!t.equals("I") && !t.equals("J")) { err("V-CONST-1", id, ptr, "type " + t); return "?"; }
                    if (!v.matches("0|-?[1-9][0-9]*")) { err("V-CONST-1", id, ptr, "value " + v); return t; }
                    try { if (t.equals("I")) Integer.parseInt(v); else Long.parseLong(v); } catch (NumberFormatException ex) { err("V-CONST-1", id, ptr, "out of range " + v); }
                    return t;
                }
                case "load": {
                    members("V-SYN-2", id, ptr, e, Set.of("k", "place"), Set.of());
                    if (!(e.get("place") instanceof Map pl) || !"local".equals(pl.get("k"))) { err("V-KIND-1", id, ptr + "/place", "place kind"); return "?"; }
                    members("V-SYN-2", id, ptr + "/place", (Map<String, Object>) pl, Set.of("k", "name"), Set.of());
                    String name = String.valueOf(pl.get("name"));
                    if (!types.containsKey(name)) { err("V-USE-1", id, ptr, "undeclared " + name); return "?"; }
                    if (!params.contains(name) && !assigned.contains(name)) err("V-USE-2", id, ptr, name + " read before an assignment");
                    return types.get(name);
                }
                case "unop": {
                    members("V-SYN-2", id, ptr, e, Set.of("k", "op", "arg"), Set.of());
                    String op = String.valueOf(e.get("op")), a = type(e.get("arg"), ptr + "/arg", id, types, assigned, params, zParams);
                    if (a.equals("?")) return "?";
                    if (op.equals("ineg") && a.equals("I")) return "I";
                    if (op.equals("lneg") && a.equals("J")) return "J";
                    err("V-TYPE-1", id, ptr, op + " on " + a); return "?";
                }
                case "conv": {
                    members("V-SYN-2", id, ptr, e, Set.of("k", "op", "arg"), Set.of());
                    String op = String.valueOf(e.get("op")), a = type(e.get("arg"), ptr + "/arg", id, types, assigned, params, zParams);
                    if (a.equals("?")) return "?";
                    if (op.equals("i2l") && a.equals("I")) return "J";
                    if (op.equals("l2i") && a.equals("J")) return "I";
                    if (op.equals("ofBool") && a.equals("Z")) return "I";
                    if (op.equals("toBool") && a.equals("I")) return "Z";
                    err("V-TYPE-1", id, ptr, op + " on " + a); return "?";
                }
                case "binop": {
                    members("V-SYN-2", id, ptr, e, Set.of("k", "op", "left", "right"), Set.of());
                    String op = String.valueOf(e.get("op"));
                    if (op.equals("lcmp")) { err("M2", id, ptr, "lcmp (3.2.1) is an operation of M2: outside this M1 reader"); return "?"; }
                    String l = type(e.get("left"), ptr + "/left", id, types, assigned, params, zParams), r = type(e.get("right"), ptr + "/right", id, types, assigned, params, zParams);
                    if (l.equals("?") || r.equals("?")) return "?";
                    if (BIN_II.contains(op) && l.equals("I") && r.equals("I")) return "I";
                    if (BIN_JJ.contains(op) && l.equals("J") && r.equals("J")) return "J";
                    if (BIN_JI.contains(op) && l.equals("J") && r.equals("I")) return "J";
                    err("V-TYPE-1", id, ptr, op + " on " + l + " " + r); return "?";
                }
                case "call":
                    err("M2", id, ptr, "a call node (3.3) is a construct of M2: outside this M1 reader");
                    return "?";
                default:
                    // V-KIND-1 as amended: a kind of another class (a condition or a statement where an expression stands) is unknown
                    err("V-KIND-1", id, ptr + "/k", RESERVED_K.contains(k) ? "reserved " + k : "unknown " + k + (M2_KINDS.contains(k) ? " (a kind of another class where an expression stands)" : ""));
                    return "?";
            }
        }

        @SuppressWarnings("unchecked")
        void reasons(Map<String, Object> m, String id, String ptr) {
            if (!(m.get("refused") instanceof List)) { err("V-SYN-2", id, ptr + "/refused", "not an array"); return; }
            List<Object> rs = (List<Object>) m.get("refused");
            if (rs.isEmpty()) err("V-RSN-1", id, ptr + "/refused", "no reason");
            Map<String, Object> prev = null;
            Set<String> seen = new HashSet<>();
            for (int i = 0; i < rs.size(); i++) {
                Map<String, Object> r = (Map<String, Object>) rs.get(i);
                String rp = ptr + "/refused/" + i;
                members("V-SYN-2", id, rp, r, Set.of("code"), Set.of("detail", "at", "line"));
                String code = String.valueOf(r.get("code"));
                if (!code.matches("[A-Z][A-Z0-9_]*")) err("V-RSN-1", id, rp + "/code", code);
                if (r.containsKey("detail") && (!(r.get("detail") instanceof String d) || d.isEmpty() || d.chars().anyMatch(c -> c < 0x20 || c == 0x7f))) err("V-RSN-1", id, rp + "/detail", "empty or control character");
                if (r.get("at") instanceof Long at && (at < 0 || at > 65535)) err("V-SYN-3", id, rp + "/at", "at " + at);
                if (r.get("line") instanceof Long ln && (ln < 1 || ln > 65535)) err("V-SYN-3", id, rp + "/line", "line " + ln);
                if (r.containsKey("line") && !r.containsKey("at")) err("V-SYN-2", id, rp, "line without at");
                if (!CODES.contains(code)) err("V-RSN-3", id, rp + "/code", "not a code of section 7: " + code);
                else if (DETAIL_REQUIRED.contains(code) != r.containsKey("detail")) err("V-RSN-3", id, rp, "detail " + (r.containsKey("detail") ? "forbidden" : "required") + " for " + code);
                if (AT_REQUIRED.contains(code) && !r.containsKey("at")) err("V-RSN-4", id, rp, "no at for " + code);
                if (code.equals("UNKNOWN_EXTERNAL") && r.get("detail") instanceof String d && !d.matches(ID)) err("V-RSN-4", id, rp + "/detail", "not a method id: " + d);
                String key = code + "\u0000" + r.get("detail") + "\u0000" + r.get("at");
                if (!seen.add(key)) err("V-RSN-2", id, rp, "duplicate reason");
                if (prev != null && compareReasons(prev, r) >= 0) err("V-RSN-2", id, rp, "out of order");
                prev = r;
            }
        }

        static int compareReasons(Map<String, Object> a, Map<String, Object> b) {
            boolean aa = a.containsKey("at"), ba = b.containsKey("at");
            if (aa != ba) return aa ? 1 : -1;
            if (aa) { int c = Long.compare((Long) a.get("at"), (Long) b.get("at")); if (c != 0) return c; }
            int c = Arrays.compareUnsigned(String.valueOf(a.get("code")).getBytes(StandardCharsets.UTF_8), String.valueOf(b.get("code")).getBytes(StandardCharsets.UTF_8));
            if (c != 0) return c;
            boolean ad = a.containsKey("detail"), bd = b.containsKey("detail");
            if (ad != bd) return ad ? 1 : -1;
            if (!ad) return 0;
            return Arrays.compareUnsigned(String.valueOf(a.get("detail")).getBytes(StandardCharsets.UTF_8), String.valueOf(b.get("detail")).getBytes(StandardCharsets.UTF_8));
        }

        /** Parameter types then the return type of the id's descriptor, or null when it is malformed. */
        static List<String> descriptorTypes(String id) {
            int p = id.indexOf('(');
            if (p < 0) return null;
            String d = id.substring(p);
            List<String> out = new ArrayList<>();
            int i = 1;
            while (i < d.length() && d.charAt(i) != ')') {
                int st = i;
                while (d.charAt(i) == '[') i++;
                if (d.charAt(i) == 'L') i = d.indexOf(';', i);
                i++;
                out.add(d.substring(st, i));
            }
            if (i >= d.length()) return null;
            out.add(d.substring(i + 1));
            return out;
        }
    }
}
