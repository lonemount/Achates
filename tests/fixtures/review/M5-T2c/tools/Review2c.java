import achates.emit.Emitted;
import achates.ir.IrError;
import achates.ir.IrValidator;
import com.fasterxml.jackson.databind.ObjectMapper;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Deque;
import java.util.HashSet;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.TreeMap;
import java.util.TreeSet;
import java.util.stream.Stream;

/**
 * The M5-T2c reviewer's driver, round 1 (docs/reviews/M5-T2c.md). Not product code; it reaches the trusted code only through
 * {@code IrValidator.validate} and {@code Emitted.writeTo}, and reads the documents and manifests that {@code achates fixtures ir} writes.
 * <pre>
 *   java Review2c fixtures &lt;docs dir&gt; &lt;pin&gt; [--update]   every IR document under the dir (achates fixtures ir --out) valid in the
 *                                                     process, its manifest's entries as pin lines, `externals` read again from the IR
 *   java Review2c validator &lt;cases dir&gt;                 each &lt;rule&gt;--&lt;name&gt;.ir.json reported with that rule, each ok--&lt;name&gt; valid
 *   java Review2c templates &lt;root&gt; [--plant &lt;p&gt;]       every IR golden with its manifest golden: JdkExternal_Template.lean is the
 *                                                     text's (../M2-T6a/tools/JdkTemplate.java) byte for byte, or absent with no key
 *   java Review2c product &lt;label&gt;=&lt;ir&gt;,&lt;manifest&gt;,&lt;pkg dir&gt; ...   the template `achates lean` wrote against the text's
 *   java Review2c writeTo &lt;tmp&gt;                         Emitted.writeTo keeps an existing template (a user's file, an earlier one)
 * </pre>
 * Lines {@code ok}/{@code FAIL}/{@code note} and a summary; exit 1 on a failure.
 */
public final class Review2c {
    static int oks, fails;
    static void ok(String s) { System.out.println("ok   " + s); oks++; }
    static void fail(String s) { System.out.println("FAIL " + s); fails++; }
    static final ObjectMapper JSON = new ObjectMapper();

    public static void main(String[] args) throws Exception {
        // several commands in one JVM, separated by `--then` (a set's JVMs one at a time: the CPU cap)
        List<List<String>> cmds = new ArrayList<>();
        cmds.add(new ArrayList<>());
        for (String x : args) { if (x.equals("--then")) cmds.add(new ArrayList<>()); else cmds.get(cmds.size() - 1).add(x); }
        for (List<String> c : cmds) run(c.toArray(new String[0]));
        System.out.println("Review2c: " + oks + " ok, " + fails + " failed");
        System.exit(fails == 0 ? 0 : 1);
    }

    static void run(String[] a) throws Exception {
        switch (a[0]) {
            case "fixtures" -> fixtures(Path.of(a[1]), Path.of(a[2]), a.length > 3 && a[3].equals("--update"));
            case "validator" -> validator(Path.of(a[1]));
            case "templates" -> templates(Path.of(a[1]), null);
            case "templatePlants" -> {
                // the wrong readings that the goldens can show: every reason is listed twice (the refused record, its REJECTED entry)
                for (int i = 2; i < a.length; i++) {
                    JdkTemplate.PLANT = a[i];
                    int before = fails;
                    String line = templatesCount(Path.of(a[1]));
                    JdkTemplate.PLANT = null;
                    if (line.contains(" 0 differ,")) fail("plant " + a[i] + " is not seen on the goldens: " + line); else ok("plant " + a[i] + " is seen on the goldens: " + line);
                    fails = Math.max(fails, before + (line.contains(" 0 differ,") ? 1 : 0));
                }
            }
            case "product" -> { for (int i = 1; i < a.length; i++) product(a[i]); }
            case "productPlants" -> {
                // a[1]: the plants, comma-separated; then the specs: each plant must make some package's template differ
                List<String> specs = List.of(a).subList(2, a.length);
                for (String pl : a[1].split(",")) {
                    JdkTemplate.PLANT = pl;
                    List<String> seen = new ArrayList<>();
                    for (String spec : specs) if (!productSame(spec)) seen.add(spec.substring(0, spec.indexOf('=')));
                    JdkTemplate.PLANT = null;
                    if (seen.isEmpty()) fail("plant " + pl + ": achates lean's templates still equal the planted reading");
                    else ok("plant " + pl + ": seen on " + seen);
                }
            }
            case "writeTo" -> writeTo(Path.of(a[1]));
            default -> throw new IllegalArgumentException(a[0]);
        }
    }

    @SuppressWarnings("unchecked")
    static Map<String, Object> read(Path p) throws Exception { return JSON.readValue(Files.readString(p, StandardCharsets.UTF_8), LinkedHashMap.class); }
    @SuppressWarnings("unchecked") static List<Object> l(Object o) { return o == null ? List.of() : (List<Object>) o; }
    @SuppressWarnings("unchecked") static Map<String, Object> m(Object o) { return (Map<String, Object>) o; }

    // ------------------------------------------------------------------ 5.2: the admitted rows and their E3 body closures

    static final String COPY = "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V";
    /** docs/ownership.md 5.2, "Callee acceptance and the manifest": each admitted row with the admitted E1 methods of its body closure. */
    static final Map<String, List<String>> CLOSURE = closure();

    static Map<String, List<String>> closure() {
        Map<String, List<String>> out = new LinkedHashMap<>();
        out.put(COPY, List.of(COPY));
        for (String t : List.of("I", "J")) for (String n : List.of("abs", "min", "max")) {
            String id = "java.lang.Math#" + n + "(" + (n.equals("abs") ? t : t + t) + ")" + t;
            out.put(id, List.of(id));
        }
        for (String c : List.of("Integer", "Long")) {
            String t = c.equals("Integer") ? "I" : "J";
            for (String n : List.of("numberOfLeadingZeros", "numberOfTrailingZeros", "bitCount")) {
                String id = "java.lang." + c + "#" + n + "(" + t + ")I";
                out.put(id, c.equals("Long") && !n.equals("bitCount") ? List.of(id, "java.lang.Integer#" + n + "(I)I") : List.of(id));
            }
            for (String n : List.of("rotateLeft", "rotateRight")) { String id = "java.lang." + c + "#" + n + "(" + t + "I)" + t; out.put(id, List.of(id)); }
        }
        for (String e : List.of("I", "J", "B", "S", "C", "Z")) {
            String f = "java.util.Arrays#fill([" + e + e + ")V", c = "java.util.Arrays#copyOf([" + e + "I)[" + e;
            out.put(f, List.of(f));
            out.put(c, List.of(c, "java.lang.Math#min(II)I", COPY));
        }
        if (out.size() != 29) throw new IllegalStateException("29 rows");
        return out;
    }

    static void targets(Object node, Set<String> out) {
        if (node instanceof Map<?, ?> x) {
            if ("call".equals(x.get("k")) && x.get("target") instanceof String t) out.add(t);
            for (Object v : x.values()) targets(v, out);
        } else if (node instanceof List<?> xs) for (Object v : xs) targets(v, out);
    }

    static final java.util.Comparator<String> UTF8 = (x, y) -> Arrays.compareUnsigned(x.getBytes(StandardCharsets.UTF_8), y.getBytes(StandardCharsets.UTF_8));

    // ------------------------------------------------------------------ fixtures

    static void fixtures(Path dir, Path pin, boolean update) throws Exception {
        List<Path> irs;
        try (Stream<Path> s = Files.walk(dir)) { irs = s.filter(p -> p.toString().endsWith(".ir.json")).sorted().toList(); }
        List<String> lines = new ArrayList<>();
        for (Path ir : irs) {
            String rel = dir.relativize(ir).toString();
            String stem = rel.substring(0, rel.length() - ".ir.json".length());
            List<IrError> errs = IrValidator.validate(Files.readAllBytes(ir));
            if (errs.isEmpty()) ok(stem + ": the document is valid (IrValidator, in the process)"); else fail(stem + ": " + errs);
            Map<String, Object> doc = read(ir);
            Map<String, Object> man = read(Path.of(ir.toString().replace(".ir.json", ".manifest.json")));
            Map<String, Map<String, Object>> byId = new LinkedHashMap<>();
            for (Object o : l(doc.get("methods"))) byId.put((String) m(o).get("id"), m(o));
            for (Object o : l(man.get("methods"))) {
                Map<String, Object> e = m(o);
                String id = (String) e.get("id");
                StringBuilder sb = new StringBuilder(stem).append(' ').append(id).append(' ').append(e.get("status"));
                if ("ACCEPTED".equals(e.get("status"))) {
                    sb.append(" reads=").append(e.get("reads")).append(" writes=").append(e.get("writes")).append(" returns=").append(m(e.get("returns")).get("kind"))
                            .append(" externals=").append(e.get("externals")).append(" callees=").append(e.get("callees"));
                    // 5.2: the admitted rows called by the method or by its transitive lifted callees, reachable or not, with their closures
                    TreeSet<String> want = new TreeSet<>(UTF8), callees = new TreeSet<>(UTF8);
                    Deque<String> todo = new ArrayDeque<>(List.of(id));
                    Set<String> seen = new HashSet<>();
                    while (!todo.isEmpty()) {
                        String x = todo.pop();
                        if (!seen.add(x) || byId.get(x) == null || byId.get(x).containsKey("refused")) continue;
                        Set<String> ts = new TreeSet<>();
                        targets(byId.get(x), ts);
                        for (String t : ts) {
                            if (!byId.containsKey(t) && CLOSURE.containsKey(t)) want.addAll(CLOSURE.get(t));
                            else { todo.push(t); if (x.equals(id)) callees.add(t); }
                        }
                    }
                    if (new ArrayList<>(want).equals(e.get("externals"))) ok(stem + " " + id + ": externals " + want + " (5.2, read again from the IR)");
                    else fail(stem + " " + id + ": externals " + e.get("externals") + ", 5.2 gives " + want);
                    if (new ArrayList<>(callees).equals(e.get("callees"))) ok(stem + " " + id + ": callees are the lifted targets only");
                    else fail(stem + " " + id + ": callees " + e.get("callees") + ", the lifted targets are " + callees);
                } else {
                    List<String> rs = new ArrayList<>();
                    for (Object r : l(e.get("reasons"))) rs.add(m(r).get("code") + (m(r).containsKey("detail") ? ":" + m(r).get("detail") : ""));
                    sb.append(" reasons=").append(rs);
                }
                lines.add(sb.toString());
            }
        }
        String got = String.join("\n", lines) + "\n";
        if (update) { Files.writeString(pin, got); System.out.println("wrote " + pin + " (" + lines.size() + " lines)"); return; }
        String want = Files.readString(pin, StandardCharsets.UTF_8);
        if (want.equals(got)) ok("the manifests' entries equal " + pin.getFileName() + " (" + lines.size() + " entries)");
        else {
            List<String> w = List.of(want.split("\n")), g = List.of(got.split("\n"));
            for (String x : w) if (!g.contains(x)) System.out.println("   pin: " + x);
            for (String x : g) if (!w.contains(x)) System.out.println("   now: " + x);
            fail("the manifests' entries differ from " + pin.getFileName() + " (above)");
        }
    }

    // ------------------------------------------------------------------ validator

    static void validator(Path dir) throws Exception {
        List<Path> cases;
        try (Stream<Path> s = Files.list(dir)) { cases = s.filter(p -> p.toString().endsWith(".ir.json")).sorted().toList(); }
        int valid = 0, invalid = 0;
        for (Path c : cases) {
            String name = c.getFileName().toString().replace(".ir.json", "");
            String rule = name.substring(0, name.indexOf("--"));
            List<IrError> errs = IrValidator.validate(Files.readAllBytes(c));
            Set<String> rules = new TreeSet<>();
            for (IrError e : errs) rules.add(e.rule());
            if (rule.equals("ok")) {
                if (errs.isEmpty()) { ok(name + ": valid"); valid++; } else fail(name + ": reported " + errs);
            } else if (rules.contains(rule)) { ok(name + ": reported " + rule + (rules.size() > 1 ? " (with " + rules + ")" : "")); invalid++; }
            else fail(name + ": " + (rules.isEmpty() ? "valid" : "reported " + rules) + ", the text names " + rule);
        }
        System.out.println("validator cases: " + valid + " valid, " + invalid + " reported with their rule, of " + cases.size());
    }

    // ------------------------------------------------------------------ templates

    static String key(Path ir, Path root) { return root.resolve("tests/fixtures/expected/ir").relativize(ir).toString().replace(".ir.json", ""); }

    static void templates(Path root, String plant) throws Exception {
        if (plant != null) JdkTemplate.PLANT = plant;
        Path irRoot = root.resolve("tests/fixtures/expected/ir");
        List<Path> irs;
        try (Stream<Path> s = Files.walk(irRoot)) { irs = s.filter(p -> p.toString().endsWith(".ir.json")).sorted().toList(); }
        int same = 0, none = 0, differ = 0, entries = 0;
        for (Path ir : irs) {
            String k = key(ir, root);
            Path man = root.resolve("tests/fixtures/expected/manifest").resolve(k + ".manifest.json");
            Path tpl = root.resolve("tests/fixtures/expected/lean").resolve(k).resolve(JdkTemplate.FILE);
            Path leanDir = tpl.getParent();
            List<Object> manEntries = Files.isRegularFile(man) ? l(read(man).get("methods")) : null;
            String want = JdkTemplate.render(read(ir), manEntries);
            boolean has = Files.isRegularFile(tpl);
            if (!Files.isDirectory(leanDir)) continue;
            if (want == null && !has) { none++; continue; }
            if (want != null && has && Files.readString(tpl, StandardCharsets.UTF_8).equals(want)) { same++; entries += want.split("\n-- callee detail: ", -1).length - 1; continue; }
            differ++;
            if (plant == null) fail(k + ": " + (want == null ? "a template where the text selects no key" : !has ? "no template where the text selects a key" : "the template differs from the text's"));
        }
        System.out.println("templates" + (plant == null ? "" : " (plant " + plant + ")") + ": " + same + " equal (" + entries + " entries), " + none + " packages with no key and no file, " + differ + " differ, of " + irs.size() + " goldens");
        if (plant == null && differ == 0 && same > 0) ok("every golden's template is the text's (" + same + " files, " + entries + " entries; " + none + " packages need none and have none)");
    }

    /** The summary line of {@link #templates} under the current plant, without FAIL lines. */
    static String templatesCount(Path root) throws Exception {
        java.io.ByteArrayOutputStream buf = new java.io.ByteArrayOutputStream();
        java.io.PrintStream saved = System.out;
        int savedFails = fails, savedOks = oks;
        System.setOut(new java.io.PrintStream(buf, true, StandardCharsets.UTF_8));
        try { templates(root, JdkTemplate.PLANT == null ? null : JdkTemplate.PLANT); } finally { System.setOut(saved); fails = savedFails; oks = savedOks; }
        for (String line : buf.toString(StandardCharsets.UTF_8).split("\n")) if (line.startsWith("templates")) return line;
        return "?";
    }

    static boolean productSame(String spec) throws Exception {
        String[] p = spec.substring(spec.indexOf('=') + 1).split(",");
        String want = JdkTemplate.render(read(Path.of(p[0])), l(read(Path.of(p[1])).get("methods")));
        Path tpl = Path.of(p[2]).resolve(JdkTemplate.FILE);
        return want == null ? !Files.exists(tpl) : Files.isRegularFile(tpl) && Files.readString(tpl, StandardCharsets.UTF_8).equals(want);
    }

    /** The template `achates lean` wrote into a package, against the text's rendering of its document and manifest. */
    static void product(String spec) throws Exception {
        String label = spec.substring(0, spec.indexOf('='));
        String[] p = spec.substring(spec.indexOf('=') + 1).split(",");
        String want = JdkTemplate.render(read(Path.of(p[0])), l(read(Path.of(p[1])).get("methods")));
        Path tpl = Path.of(p[2]).resolve(JdkTemplate.FILE);
        if (want == null) { if (Files.exists(tpl)) fail(label + ": achates lean wrote a template where the text selects no key"); else ok(label + ": no key, no template file"); return; }
        if (!Files.isRegularFile(tpl)) { fail(label + ": no template file where the text selects a key"); return; }
        String got = Files.readString(tpl, StandardCharsets.UTF_8);
        if (got.equals(want)) ok(label + ": achates lean's template is the text's (" + (want.split("\n").length) + " lines)");
        else fail(label + ": achates lean's template differs from the text's:\n--- lean\n" + got + "--- text\n" + want);
    }

    // ------------------------------------------------------------------ Emitted.writeTo

    static void writeTo(Path tmp) throws Exception {
        Map<String, String> files = new LinkedHashMap<>();
        files.put("Funs.lean", "-- funs\n");
        files.put(JdkTemplate.FILE, JdkTemplate.HEADER + "-- callee detail: p.X#f(I)I\n");
        Emitted e = new Emitted(files, List.of(), List.of());
        Path fresh = tmp.resolve("fresh"), user = tmp.resolve("user"), again = tmp.resolve("again");
        e.writeTo(fresh);
        if (Files.readString(fresh.resolve(JdkExternal()), StandardCharsets.UTF_8).equals(files.get(JdkTemplate.FILE))) ok("writeTo: a new template is written");
        else fail("writeTo: the new template is not the emitted text");
        Files.createDirectories(user);
        String mine = "def userModel (x : Nat) : Nat := x\n";
        Files.writeString(user.resolve(JdkExternal()), mine);
        e.writeTo(user);
        if (Files.readString(user.resolve(JdkExternal()), StandardCharsets.UTF_8).equals(mine)) ok("writeTo: a user's template file is kept byte for byte");
        else fail("writeTo: a user's template file is overwritten");
        e.writeTo(again);
        Map<String, String> other = new LinkedHashMap<>(files);
        other.put(JdkTemplate.FILE, JdkTemplate.HEADER + "-- callee detail: p.Y#g(J)J\n");
        new Emitted(other, List.of(), List.of()).writeTo(again);
        if (Files.readString(again.resolve(JdkExternal()), StandardCharsets.UTF_8).equals(files.get(JdkTemplate.FILE))) ok("writeTo: an earlier generated template is kept, not regenerated");
        else fail("writeTo: an earlier generated template is replaced");
        if (Files.readString(again.resolve("Funs.lean"), StandardCharsets.UTF_8).equals("-- funs\n")) ok("writeTo: the modules are written as before");
        else fail("writeTo: Funs.lean");
    }

    static String JdkExternal() { return JdkTemplate.FILE; }
}
