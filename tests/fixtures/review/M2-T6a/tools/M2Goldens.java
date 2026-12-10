import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.TreeMap;
import java.util.TreeSet;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import java.util.stream.Stream;
import achates.fixture.Milestone;
import org.objectweb.asm.ClassReader;
import org.objectweb.asm.Opcodes;
import org.objectweb.asm.tree.ClassNode;
import org.objectweb.asm.tree.MethodNode;

/**
 * Reviewer's judge of the M2 goldens (M2-T6a): every golden IR document under {@code tests/fixtures/expected/ir/<compiler>/}
 * is read a second time from the class files the fixture build wrote ({@code build/fixtures/<compiler>/<fixture>/}, the
 * output {@code achates fixtures golden} lifts, docs/testing.md section 3):
 * <ol>
 *   <li>the entries are the judged methods of the fixture's header (docs/fixture-format.md sections 4 and 8, read here, not by
 *       the harness), the run set is 7.1's closure of them ({@link Linked#runSet}), and the document is the second reading of
 *       the M2-T1e review ({@link Linked#second}: Relift2's steps 1 to 3, then 7.1 with L19's linking, from the text): it must
 *       equal the golden byte for byte;</li>
 *   <li>the golden is canonical (section 9) and valid (sections 10 and 10a) under Spec2, and its records are exactly the run set;</li>
 *   <li>each judged method's record has the header's verdict: a body for {@code ACCEPT}, and for {@code REJECT} a refusal whose
 *       codes and details are the header's {@code reason:} as fixture-format 3.2 compares them;</li>
 *   <li>(with {@code -Djvm=all}, or {@code -Djvm=sample:<k>} for every k-th golden) section 4 on the golden agrees with the JVM on
 *       the class files, with the header's bounds ({@link Spec2#compare}, {@code -Dinputs} inputs a method).</li>
 * </ol>
 * The Lean modules of each golden are {@link Reemit2}'s business (the same driver, {@code lean} mode).
 *
 * <pre>java M2Goldens ir|lean|both &lt;repo root&gt; &lt;tmp dir&gt; &lt;lean-reserved.txt&gt; [--compilers c1,c2] [--m2-only] [&lt;fixture path&gt;...]</pre>
 * Exit 0 when nothing failed. Review evidence, not a tool: the trusted code is never called; the goldens are judged against the
 * documents and the JVM alone.
 */
public final class M2Goldens {
    static int fails = 0, oks = 0, judged = 0, missing = 0, jvmRuns = 0;
    static final String TEMPLATE = "JdkExternal_Template.lean";   // docs/naming.md, "The external template (M5)": outside the seven modules
    /** docs/naming.md "The package" since M12-T4: the package's two modules this reader does not write (its five are judged byte for byte); each golden holds them. */
    static final List<String> SEM_MODULES = List.of("Ir", "Tv");
    static int templates = 0, noTemplate = 0;   // M5-T2c reviewer step: the external templates judged (JdkTemplate), the packages with none
    static int m3BodyGoldens = 0;   // goldens with a body of M3, judged block by block (M3-T4b)
    static final Map<String, Integer> perCompiler = new TreeMap<>();
    static final int INPUTS = Integer.getInteger("inputs", 300);
    /** Where the documents and modules under judgment are: the goldens, or (`-Dexpected.ir`, `-Dexpected.lean`) what the tool wrote live for a fixture without goldens. */
    static final String EXPECTED_IR = System.getProperty("expected.ir", "tests/fixtures/expected/ir"), EXPECTED_LEAN = System.getProperty("expected.lean", "tests/fixtures/expected/lean");
    static final String EXPECTED_MANIFEST = System.getProperty("expected.manifest", "tests/fixtures/expected/manifest");
    static final String JVM = System.getProperty("jvm", "none");
    /** M6-G3 (reviewer's step on the sets): the stop fixtures (docs/fixture-format.md 14), one path under tests/fixtures a line
     *  ({@code -Dstops=<file>}; run.sh writes it from the `stop` field of `achates fixtures list --json` alone and passes it to every call).
     *  A stop fixture has no golden (SF6): none is listed missing or judged, and a golden IR, Lean package or manifest at its path fails. */
    static final Set<String> STOPS = stops(System.getProperty("stops"));
    static int stopPairs = 0;
    static Set<String> stops(String file) {
        Set<String> out = new TreeSet<>();
        if (file == null || file.isEmpty()) return out;   // -Dstops= : the reading before M6-G3 (check 8 runs it to show what the field changes)
        try {
            for (String l : Files.readAllLines(Path.of(file), StandardCharsets.UTF_8)) if (!l.isBlank()) out.add(l.strip());
        } catch (java.io.IOException e) { throw new java.io.UncheckedIOException(e); }
        return out;
    }

    static void fail(String m) { System.out.println("FAIL " + m); fails++; }
    static void ok(String m) { System.out.println("ok   " + m); oks++; }
    static void note(String m) { System.out.println("note " + m); }

    public static void main(String[] a) throws Exception {
        String mode = a[0];
        Path root = Path.of(a[1]).toAbsolutePath(), tmp = Path.of(a[2]).toAbsolutePath();
        Reemit2 reemit = mode.equals("ir") ? null : new Reemit2(Path.of(a[3]));
        Set<String> compilers = new LinkedHashSet<>(List.of("javac", "ecj", "kotlinc", "assembler"));
        boolean m2Only = false;
        List<Path> fixtures = new ArrayList<>();
        for (int i = 4; i < a.length; i++) {
            if (a[i].equals("--compilers")) compilers = new LinkedHashSet<>(List.of(a[++i].split(",")));
            else if (a[i].equals("--m2-only")) m2Only = true;
            else fixtures.add(Path.of(a[i]).toAbsolutePath());
        }
        boolean walked = fixtures.isEmpty();
        if (walked) for (String dir : List.of("tests/fixtures/java", "tests/fixtures/kotlin", "tests/fixtures/review")) {
            if (!Files.isDirectory(root.resolve(dir))) continue;
            try (Stream<Path> s = Files.walk(root.resolve(dir))) {
                s.filter(p -> p.toString().endsWith(".java") || p.toString().endsWith(".kt") || p.toString().endsWith(".asm"))
                        .filter(M2Goldens::isFixture).sorted().forEach(fixtures::add);
            }
        }
        Files.createDirectories(tmp);
        Header.readMilestone(root);
        // the (fixture, compiler) pairs, in the order of the fixtures and of each header's compilers; the gate's rule picks among them
        record Pair(Path f, Header h, String c) {}
        List<Pair> pairs = new ArrayList<>();
        for (Path f : fixtures) {
            Header h = Header.read(f);
            if (m2Only && !h.milestone.equals("M2")) continue;
            for (String c : h.compilers) if (compilers.contains(c)) pairs.add(new Pair(f, h, c));
        }
        if (walked && PICK >= 0) {
            Set<String> picked = new java.util.HashSet<>(pick(pairs.stream().map(p -> p.c() + ":" + rel(root, p.f()).replace('\\', '/')).toList()));
            System.out.println("pairs listed " + pairs.size() + ", picked " + Math.min(PICK, pairs.size()) + " by the gate's rule");
            pairs = pairs.stream().filter(p -> picked.contains(p.c() + ":" + rel(root, p.f()).replace('\\', '/'))).toList();
        }
        int n = 0;
        for (Pair p : pairs) {
            Path f = p.f(); Header h = p.h(); String c = p.c();
            n++;
            boolean jvm = JVM.equals("all") || (JVM.startsWith("sample:") && n % Integer.parseInt(JVM.substring(7)) == 0);
            try { one(root, tmp, f, h, c, mode, jvm, reemit); }
            catch (Exception | Error e) { fail(rel(root, f) + " (" + c + "): " + e); if (System.getProperty("trace") != null) e.printStackTrace(System.out); }
        }
        StringBuilder per = new StringBuilder();
        for (var e : perCompiler.entrySet()) per.append(per.length() == 0 ? "" : ", ").append(e.getKey()).append(' ').append(e.getValue());
        System.out.println("templates (M5-T2c reviewer step): " + templates + " JdkExternal_Template.lean judged byte for byte, " + noTemplate + " Lean package(s) that need none and have none");
        System.out.println("the stop fixtures (M6-G3): " + stopPairs + " pair(s) with no golden wanted, " + STOPS.size() + " stop fixture(s) listed");
        System.out.println(judged + " goldens judged (" + per + "), " + missing + " missing, " + jvmRuns + " JVM runs, " + fails + " failures");
        System.exit(fails == 0 ? 0 : 1);
    }

    static String rel(Path root, Path f) { return root.resolve("tests/fixtures").relativize(f).toString(); }

    /** The pairs the gate judges when the judge walks the tree (M5-t0cost-f2: -Dpick on run.sh's JVM, without --deep); -1: every one. */
    static final int PICK = Integer.getInteger("pick", -1);

    /**
     * The gate's rule (M5-t0cost-f2): of the (fixture, compiler) pairs the walk lists, each named {@code <compiler>:<path under tests/fixtures>},
     * the {@link #PICK} whose SHA-256 of {@code "M2-T6a:" + name} (UTF-8, '/' between names) is the smallest in unsigned byte order; every
     * one when there are no more than PICK. The set's name in the hash lets another set that samples the tree by the same rule read others.
     */
    static List<String> pick(List<String> names) throws Exception {
        if (names.size() <= PICK) return names;
        java.security.MessageDigest sha = java.security.MessageDigest.getInstance("SHA-256");
        record Keyed(byte[] key, String name) {}
        List<Keyed> keyed = new ArrayList<>();
        for (String x : names) keyed.add(new Keyed(sha.digest(("M2-T6a:" + x).getBytes(StandardCharsets.UTF_8)), x));
        keyed.sort((x, y) -> java.util.Arrays.compareUnsigned(x.key(), y.key()));
        return keyed.subList(0, PICK).stream().map(Keyed::name).toList();
    }

    static boolean isFixture(Path p) {
        try (var r = Files.newBufferedReader(p, StandardCharsets.UTF_8)) { return "// achates-fixture".equals(r.readLine()); }
        catch (Exception e) { return false; }
    }

    // ------------------------------------------------------------------ the header (docs/fixture-format.md sections 2 to 4)

    /** One part of a header: the selector (null for the file part) and its fields after the merge with the file part. */
    record Part(String selector, Map<String, String> fields) {
        String verdict() { return fields.get("verdict"); }
        String milestone() { return fields.getOrDefault("milestone", "M2"); }
    }

    record Header(String text, List<String> compilers, String milestone, Part file, List<Part> parts) {
        static Header read(Path f) throws Exception {
            String text = Files.readString(f, StandardCharsets.UTF_8);
            Map<String, String> file = new LinkedHashMap<>();
            List<Part> parts = new ArrayList<>();
            Map<String, String> cur = file;
            String sel = null;
            for (String l : text.split("\n")) {
                if (!l.startsWith("//")) break;
                Matcher m = Pattern.compile("^//\\s*([a-z]+):\\s*(.*?)\\s*$").matcher(l);
                if (!m.matches()) continue;
                if (m.group(1).equals("method")) {
                    if (sel != null) parts.add(new Part(sel, cur));
                    sel = m.group(2); cur = new LinkedHashMap<>();
                } else cur.put(m.group(1), m.group(2));
            }
            if (sel != null) parts.add(new Part(sel, cur));
            List<Part> merged = new ArrayList<>();
            for (Part p : parts) { Map<String, String> fs = new LinkedHashMap<>(file); fs.putAll(p.fields); merged.add(new Part(p.selector, fs)); }
            List<String> compilers = new ArrayList<>();
            for (String c : file.getOrDefault("compilers", "").split(",")) if (!c.isBlank()) compilers.add(c.trim());
            return new Header(text, compilers, file.getOrDefault("milestone", "?"), new Part(null, file), merged);
        }

        /** The current milestone (docs/fixture-format.md 3.1): {@code -Dmilestone=M<n>}, else the first {@code M<n>} after
         *  {@code **Milestone:**} in the root's STATUS.md (the one line of it a review set reads: scripts/gate.sh review_milestone);
         *  M2 when neither says (the judge was written at M2). Set once by main.
         *  <p>C2-S1-r: tokens are ordered by PLAN section 14's road (M0 to M8, M12, M10, M11, M14, M13, M9), never by number. The road is
         *  written once, in {@code achates.fixture.Milestone} of the install on this judge's class path (C2-T7a): its {@code parse} says
         *  which tokens are on the road and its comparisons order them here, so no copy of the list is kept. run.sh holds that list
         *  against the sentence of docs/fixture-format.md 3.1 (review/C2-S1-r/tools/road.sh). */
        static int current = 2;
        static void readMilestone(Path root) throws Exception {
            String m = System.getProperty("milestone");
            if (m == null) {
                Path status = root.resolve("STATUS.md");
                if (Files.isRegularFile(status)) {
                    Matcher x = Pattern.compile("(?m)^\\*\\*Milestone:\\*\\* M([1-9][0-9]*)").matcher(Files.readString(status, StandardCharsets.UTF_8));
                    if (x.find()) m = "M" + x.group(1);
                }
            }
            if (m != null) current = token(m, "milestone " + m);
            note("the current milestone is M" + current + ": parts of it or earlier are judged; a golden that does not exist is listed for a fixture of M" + current
                    + " or later and fails for one of an earlier milestone (the gate's rule: a milestone's own goldens come while it runs; a waiting fixture has none)");
        }
        /** The number of a token on the road. A token off the road (or no token at all) is refused, as Milestone.parse refuses it: it is
         *  never read as a later milestone, which would leave its part out of the judged ones without a word. */
        static int token(String text, String what) {
            int n = Milestone.parse(text);
            if (n < 0) throw new IllegalArgumentException(what + " is not a token on PLAN section 14's road");
            return n;
        }
        /** At or before the current milestone on the road (M12 is before M10). */
        static boolean isActive(String milestone) { return Milestone.isAtMost(token(milestone, "the header's milestone '" + milestone + "'"), current); }

        /** The fixture's milestone for the rule on a golden that does not exist: its first part's (the file part's field, or the first method
         *  part's override), as {@code achates fixtures golden} reads it ({@code header.parts().get(0).milestone()} in frontend/cli GoldenIr). */
        int fixtureMilestone() {
            String m = parts.isEmpty() ? file.milestone() : parts.get(0).milestone();
            return token(m, "the header's milestone '" + m + "'");
        }

        /** The parts that are active: milestone at or before the current one on the road (docs/fixture-format.md 3.1; nothing waits, see readMilestone). */
        List<Part> active() {
            List<Part> out = new ArrayList<>();
            for (Part p : parts) if (isActive(p.milestone())) out.add(p);
            return out;
        }

        /** The names a witness line of any part names (`Class#method` or `kind=Class#method, ...`), as (class, method). */
        List<String[]> witnesses() {
            List<String[]> out = new ArrayList<>();
            List<Part> all = new ArrayList<>(parts); all.add(file);
            for (Part p : all) {
                String w = p.fields.get("witness");
                if (w == null) continue;
                for (String e : w.split(",")) {
                    String x = e.contains("=") ? e.substring(e.indexOf('=') + 1).trim() : e.trim();
                    out.add(new String[] {x.substring(0, x.indexOf('#')), x.substring(x.indexOf('#') + 1)});
                }
            }
            return out;
        }
    }

    // ------------------------------------------------------------------ classes, primary and entries (sections 4 and 8)

    static Map<String, byte[]> classes(Path dir) throws Exception {
        Map<String, byte[]> out = new TreeMap<>();
        try (Stream<Path> s = Files.walk(dir)) {
            for (Path p : (Iterable<Path>) s.filter(x -> x.toString().endsWith(".class"))::iterator) {
                String rel = dir.relativize(p).toString().replace(java.io.File.separatorChar, '/');
                out.put(rel.substring(0, rel.length() - 6), Files.readAllBytes(p));
            }
        }
        return out;
    }

    /**
     * M6-F1b reviewer step: the flags of a kotlinc document (docs/ir-spec.md 6a, KN1 to KN3) are its metadata's, which this M2 reading does
     * not read. {@code -Dflags=<tsv>} names review/M6-T1c's pin of the reader on the fixtures' class files (expected/flags-fx.tsv: that set
     * holds every golden to it, and holds the pin to the text: probes, and tools/decl1b.py on M6-F1b's fixtures). The second reading's lifted
     * records of fixture {@code stem} get the pin's flags, placed after the IR's {@code this} (`p<i>` counts the descriptor's parameters),
     * so that the document is compared byte for byte, flags included. Without the property every flag stays false (Relift2's).
     */
    static Map<String, Map<String, Set<String>>> flagPin;

    static String withFlags(String second, String stem) throws java.io.IOException {
        String pin = System.getProperty("flags");
        if (pin == null) return second;
        if (flagPin == null) {
            flagPin = new HashMap<>();
            for (String line : Files.readAllLines(Path.of(pin), StandardCharsets.UTF_8)) {
                if (line.isEmpty()) continue;
                String[] f = line.split("\t");
                flagPin.computeIfAbsent(f[0], k -> new HashMap<>()).put(f[1], new TreeSet<>(List.of(f[2].split(","))));
            }
        }
        Map<String, Object> doc = Spec2.m(Spec2.Json.parse(second));
        boolean changed = false;
        for (Object o : Spec2.l(doc.get("methods"))) {
            Map<String, Object> mm = Spec2.m(o);
            if (!mm.containsKey("params")) continue;
            String id = (String) mm.get("id");
            String member = id.substring(0, id.indexOf('#')).replace('.', '/') + id.substring(id.indexOf('#'));
            Set<String> flags = new TreeSet<>();
            for (var e : flagPin.entrySet()) if (e.getKey().startsWith(stem + "/") && e.getValue().containsKey(member)) flags.addAll(e.getValue().get(member));
            if (flags.isEmpty()) continue;
            List<Object> ps = Spec2.l(mm.get("params"));
            int recv = ps.size() - Spec2.Validator.argTypes(id.substring(id.indexOf('('))).size();
            for (String fl : flags) {
                String slot = fl.substring(0, fl.indexOf(':')), which = fl.substring(fl.indexOf(':') + 1);
                Map<String, Object> target = slot.equals("ret") ? Spec2.m(mm.get("ret")) : slot.startsWith("p") ? Spec2.m(ps.get(recv + Integer.parseInt(slot.substring(1)))) : null;
                if (target == null) throw new IllegalStateException("flag " + fl + " of " + member + ": no such slot of a method");
                target.put(which, Boolean.TRUE);
                changed = true;
            }
        }
        return changed ? Spec2.Canonical.document(doc) : second;
    }

    /** `-Dkotlin.stdlib=<jar>`: the pinned kotlin-stdlib (the one the CLI runs with, fixture-format section 5). */
    static final Path STDLIB = Path.of(System.getProperty("kotlin.stdlib", "kotlin-stdlib.jar"));
    static Map<String, byte[]> stdlibClasses;

    static Map<String, byte[]> stdlib() throws Exception {
        if (stdlibClasses != null) return stdlibClasses;
        if (!Files.isRegularFile(STDLIB)) throw new IllegalStateException("no kotlin-stdlib jar at " + STDLIB + " (-Dkotlin.stdlib)");
        stdlibClasses = new TreeMap<>();
        try (var zip = new java.util.zip.ZipFile(STDLIB.toFile())) {
            for (var it = zip.entries(); it.hasMoreElements();) {
                java.util.zip.ZipEntry en = it.nextElement();
                if (!en.getName().endsWith(".class") || en.getName().startsWith("META-INF/")) continue;
                try (var in = zip.getInputStream(en)) { stdlibClasses.put(en.getName().substring(0, en.getName().length() - 6), in.readAllBytes()); }
            }
        }
        return stdlibClasses;
    }

    static ClassNode node(byte[] b) { ClassNode cn = new ClassNode(); new ClassReader(b).accept(cn, ClassReader.SKIP_CODE); return cn; }

    /** The primary class, as an internal name (section 8): Java `<pkg>/<Name>`; Kotlin `<Name>` if declared, else `<Name>Kt`; `.asm` the first `.class`. */
    static String primary(Path f, String text, Map<String, byte[]> classes) {
        String name = f.getFileName().toString();
        if (name.endsWith(".asm")) return Shapes.primary(text);
        String stem = name.substring(0, name.lastIndexOf('.'));
        Matcher pm = Pattern.compile("(?m)^package\\s+([\\w.]+)\\s*;?\\s*$").matcher(text);
        String pkg = pm.find() ? pm.group(1).replace('.', '/') + "/" : "";
        if (name.endsWith(".java")) return pkg + stem;
        return classes.containsKey(pkg + stem) ? pkg + stem : pkg + stem + "Kt";
    }

    /** The judged methods of the active parts (section 4), in header order; a method without code is left out (docs/testing.md 3). */
    static List<String> entries(Header h, Map<String, byte[]> classes, String primary, List<String> notes) {
        List<String> ids = new ArrayList<>();
        ClassNode pc = node(classes.get(primary));
        List<Part> active = h.active();
        if (h.parts.isEmpty()) {
            if (!Header.isActive(h.file.milestone())) return ids;
            List<String[]> witnesses = h.witnesses();
            for (MethodNode m : pc.methods) {
                if (m.name.startsWith("<") || (m.access & (Opcodes.ACC_SYNTHETIC | Opcodes.ACC_BRIDGE)) != 0) continue;
                boolean witness = false;
                for (String[] w : witnesses) if (w[1].equals(m.name) && (w[0].equals(simple(primary)) || w[0].replace('.', '/').equals(primary))) witness = true;
                if (witness) continue;
                if (m.name.equals("gen") && m.desc.equals("(I)L" + primary + ";") && (m.access & Opcodes.ACC_STATIC) != 0) continue;
                if ((m.access & (Opcodes.ACC_ABSTRACT | Opcodes.ACC_NATIVE)) != 0) { notes.add("the implicit entry leaves out " + m.name + m.desc + " (no code)"); continue; }
                ids.add(pc.name.replace('/', '.') + "#" + m.name + m.desc);
            }
            return ids;
        }
        String pkg = primary.contains("/") ? primary.substring(0, primary.lastIndexOf('/') + 1) : "";
        for (Part p : active) {
            String sel = p.selector, cls = primary, rest = sel;
            if (sel.contains("#")) {
                String c = sel.substring(0, sel.indexOf('#'));
                cls = c.contains(".") ? c.replace('.', '/') : pkg + c;
                rest = sel.substring(sel.indexOf('#') + 1);
            }
            String name = rest.contains("(") ? rest.substring(0, rest.indexOf('(')) : rest;
            String desc = rest.contains("(") ? rest.substring(rest.indexOf('(')) : null;
            byte[] b = classes.get(cls);
            if (b == null) throw new IllegalStateException("selector " + sel + ": no class " + cls + " among " + classes.keySet());
            ClassNode cn = node(b);
            List<MethodNode> hits = new ArrayList<>();
            for (MethodNode m : cn.methods) if (nameMatches(name, m.name) && (desc == null || m.desc.equals(desc))) hits.add(m);
            if (hits.size() != 1) throw new IllegalStateException("selector " + sel + " matches " + hits.size() + " methods of " + cls);
            MethodNode m = hits.get(0);
            if ((m.access & (Opcodes.ACC_ABSTRACT | Opcodes.ACC_NATIVE)) != 0) { notes.add("selector " + sel + " names a method without code: left out"); continue; }
            ids.add(cn.name.replace('/', '.') + "#" + m.name + m.desc);
        }
        return ids;
    }

    /** Exact, or the one wildcard of section 4: a last part `-*` or `$*` stands for the rest after the first `-` or `$` that follows the prefix. */
    static boolean nameMatches(String sel, String real) {
        if (sel.endsWith("-*") || sel.endsWith("$*")) {
            String prefix = sel.substring(0, sel.length() - 2);
            char sep = sel.charAt(sel.length() - 2);
            return real.startsWith(prefix) && real.length() > prefix.length() && real.charAt(prefix.length()) == sep;
        }
        return sel.equals(real);
    }

    static String simple(String internal) { return internal.substring(internal.lastIndexOf('/') + 1); }

    // ------------------------------------------------------------------ one golden

    @SuppressWarnings("unchecked")
    static void one(Path root, Path tmp, Path f, Header h, String compiler, String mode, boolean jvm, Reemit2 reemit) throws Exception {
        String rel = rel(root, f);
        String stem = rel.substring(0, rel.lastIndexOf('.'));
        String name = rel + " (" + compiler + ")";
        Path golden = root.resolve(EXPECTED_IR).resolve(compiler).resolve(stem + ".ir.json");
        Path leanDir = root.resolve(EXPECTED_LEAN).resolve(compiler).resolve(stem);
        if (STOPS.contains(rel)) {   // M6-G3: a stop fixture has no golden, none is wanted, and one at its path is stale
            stopPairs++;
            boolean stale = false;
            for (Path g : List.of(golden, leanDir, root.resolve(EXPECTED_MANIFEST).resolve(compiler).resolve(stem + ".manifest.json")))
                if (Files.exists(g)) { fail(name + ": a golden for the stop fixture: " + shown(root, g) + " (stale: a stop fixture has none, docs/fixture-format.md 14)"); stale = true; }
            if (!stale) System.out.println("stop " + name + ": no golden, none wanted (a stop fixture, docs/fixture-format.md 14)");
            return;
        }
        if (!Files.isRegularFile(golden)) { listOrFail(h, name, "golden IR", shown(root, golden)); return; }
        judged++;
        perCompiler.merge(compiler, 1, Integer::sum);
        Path classDir = root.resolve("build/fixtures/" + compiler).resolve(stem);
        if (!Files.isDirectory(classDir)) { fail(name + ": no build output " + root.relativize(classDir) + " (run `achates fixtures build --out build/fixtures`)"); return; }
        Map<String, byte[]> classes = classes(classDir);
        String primary = primary(f, h.text, classes);
        if (compiler.equals("kotlinc")) {
            // the pinned kotlin-stdlib is on the class path of a kotlinc extract (fixture-format section 5), so 7.1's closure reaches it
            Set<String> platform = new TreeSet<>();
            for (var e : stdlib().entrySet()) if (classes.putIfAbsent(e.getKey(), e.getValue()) == null) platform.add(e.getKey());
            Spec2.extraClassPath = List.of(STDLIB);
            Linked.PLATFORM = platform;   // M4-T2a reviewer step: 7.1's platform (2.6: read from the pinned standard library), no callee of the run
            Spec2.platform = platform;    // M6-F1b reviewer step: KU2, a K row links on a platform owner
        } else { Spec2.extraClassPath = List.of(); Linked.PLATFORM = Set.of(); Spec2.platform = Set.of(); }
        if (!classes.containsKey(primary)) { fail(name + ": no primary class " + primary + " among " + classes.keySet()); return; }
        List<String> notes = new ArrayList<>();
        List<String> entries = entries(h, classes, primary, notes);
        for (String nt : notes) note(name + ": " + nt);
        if (entries.isEmpty()) { fail(name + ": the header selects no judged method with code"); return; }
        String want = Files.readString(golden, StandardCharsets.UTF_8);
        Map<String, Object> parsed;
        try { parsed = Spec2.m(Spec2.Json.parse(want)); }
        catch (RuntimeException e) { fail(name + ": the golden is not strict JSON: " + e.getMessage()); return; }

        if (!mode.equals("lean")) {
            // 1. the second reading
            List<String> run = Linked.runSet(classes, entries, true);
            String second;
            try { second = Linked.second(classes, run, compiler); if (compiler.equals("kotlinc")) second = withFlags(second, stem); }
            catch (Throwable t) { second = null; fail(name + ": the second reading cannot lift the run: " + t); if (System.getProperty("trace") != null) t.printStackTrace(System.out); }
            Set<String> m3 = new TreeSet<>();   // M3-T1c: the records of M3 are outside the M2 readings (Linked.m3Ids)
            if (second != null) {
                m3 = Linked.m3Ids(second, want, classes);
                String why = Linked.compareScoped(second, want, m3, classes);
                if (why == null) ok(name + ": the golden IR is the second reading's document byte for byte (" + (run.size() - m3.size()) + " record(s), " + entries.size() + " judged"
                        + (m3.isEmpty() ? ")" : "; " + m3.size() + " record(s) of M3 outside this reader: " + m3 + ")"));
                else {
                    Path out = tmp.resolve(stem.replace('/', '_') + "." + compiler + ".second.ir.json");
                    Files.writeString(out, second);
                    fail(name + ": the golden IR differs from the second reading at " + why + " (the second reading is in " + out + ")");
                }
            }
            // 2. canonical, valid, the run set (the records of M3 left out: Spec2 reads sections 10 and 10a)
            String m2Part = m3.isEmpty() ? want : Linked.stripped(want, m3);
            if (!m3.isEmpty() && m3.size() == Spec2.l(parsed.get("methods")).size()) note(name + ": every record is M3's: Spec2's rules are not asked (the M3-T1c review's validator is)");
            else {
                List<String> errs = Spec2.Validator.validate(m2Part);
                if (!errs.isEmpty()) fail(name + ": Spec2 reports " + errs);
                String canon = m3.isEmpty() ? Spec2.Canonical.document(parsed) : Linked.stripped(want, m3);
                if (!canon.equals(m2Part)) fail(name + ": not canonical at " + Spec2.firstDiff(m2Part, canon));
            }
            List<String> recorded = new ArrayList<>();
            for (Object x : Spec2.l(parsed.get("methods"))) recorded.add((String) Spec2.m(x).get("id"));
            String extra = recorded.containsAll(run) && !recorded.equals(run) ? Linked.m4Callees(classes, recorded, run) : "";   // M4-T2a reviewer step: L33 and L34's callees
            if (!recorded.equals(run) && !(extra == null && recorded.containsAll(run))) fail(name + ": the records are " + recorded + ", the run set of 7.1 is " + run
                    + (extra != null && !extra.isEmpty() ? " (not an instance callee of L33 or L34: " + extra + ")" : ""));
            // 3. the header's verdicts (M3-T1c: not for a record of M3, whose header the M3 readers judge; until M3-T4b a method M3 lifts that
            // an earlier fixture holds keeps M2's REJECT, docs/reviews/M3-T1c.md)
            verdicts(name, h, entries, parsed, m3, root.resolve(EXPECTED_MANIFEST).resolve(compiler).resolve(stem + ".manifest.json"));
            // 4. the JVM
            if (jvm) {
                Map<String, Object> m2Doc = m3.isEmpty() ? parsed : Spec2.m(Spec2.Json.parse(Linked.stripped(want, m3)));   // M3-T1c: section 4 as Spec2 reads it, on the records of M2
                boolean anyLifted = Spec2.l(m2Doc.get("methods")).stream().anyMatch(x -> !Spec2.m(x).containsKey("refused"));
                if (anyLifted) {
                    List<String> cmp = Spec2.compare(m2Doc, classDir, INPUTS, 11, Judge.bounds(h.text));
                    if (cmp.size() == 1 && cmp.get(0).startsWith("agree:")) { ok(name + ": section 4 on the golden agrees with the JVM (" + cmp.get(0).substring(6) + " runs, " + INPUTS + " inputs a method)"); jvmRuns += Integer.parseInt(cmp.get(0).substring(6)); }
                    else fail(name + ": section 4 on the golden against the JVM: " + cmp);
                }
            }
        }
        if (!mode.equals("ir")) {
            if (!Files.isDirectory(leanDir)) { listOrFail(h, name, "golden Lean package", shown(root, leanDir)); return; }
            // M3-T4b: the checker's rejections come from the manifest golden; a record with a body of M3 is outside this reader (Reemit.m3Body:
            // its function needs the checker's resolution and is the M3-T4b review set's), so such a golden is judged block by block
            Path manifestPath = root.resolve(EXPECTED_MANIFEST).resolve(compiler).resolve(stem + ".manifest.json");
            List<Object> manifestEntries = Files.isRegularFile(manifestPath) ? Spec2.l(Spec2.m(Spec2.Json.parse(Files.readString(manifestPath, StandardCharsets.UTF_8))).get("methods")) : null;
            reemit.setManifest(manifestEntries);
            // M5-T2c reviewer step: the external template of docs/ir-spec.md 7.2 and docs/naming.md, from the golden IR and the manifest golden
            // (JdkTemplate, this review's second reading): byte for byte when a key is selected, and no file when none is
            String template = JdkTemplate.render(parsed, manifestEntries);
            Path templatePath = leanDir.resolve(TEMPLATE);
            if (template == null) {
                if (Files.exists(templatePath)) fail(name + ": a " + TEMPLATE + " where the text selects no key");
                else noTemplate++;
            } else if (!Files.isRegularFile(templatePath)) fail(name + ": no golden " + TEMPLATE + " where the text selects " + template.split("\n-- callee detail: ", -1).length + " - 1 key(s)");
            else if (!Files.readString(templatePath, StandardCharsets.UTF_8).equals(template)) {
                Path out = tmp.resolve(stem.replace('/', '_') + "." + compiler + "." + TEMPLATE);
                Files.writeString(out, template);
                fail(name + ": " + TEMPLATE + " differs from the text's at " + Spec2.firstDiff(Files.readString(templatePath, StandardCharsets.UTF_8), template) + " (the text's is in " + out + ")");
            } else templates++;
            List<String> m3Bodies = new ArrayList<>();
            for (Object x : Spec2.l(parsed.get("methods"))) if (Reemit.m3Body(Spec2.m(x))) m3Bodies.add((String) Spec2.m(x).get("id"));
            Map<String, String> modules;
            try { modules = reemit.emit(parsed); }
            catch (RuntimeException e) { fail(name + ": docs/naming.md refuses this document: " + e.getMessage()); if (System.getProperty("trace") != null) e.printStackTrace(System.out); return; }
            int bad = 0;
            if (!m3Bodies.isEmpty()) {
                List<String> problems = new ArrayList<>(Reemit.judgeBlocks(modules, mod -> { try { Path g = leanDir.resolve(mod + ".lean"); return Files.isRegularFile(g) ? Files.readString(g, StandardCharsets.UTF_8) : null; } catch (java.io.IOException e) { return null; } }));
                // M4-T16e reviewer step: a block of this reader's functions and methods it does not write (a cycle through a body of M3 or M4), as a whole group
                Path funsGolden = leanDir.resolve("Funs.lean");
                problems.addAll(reemit.judgeMixed(Files.isRegularFile(funsGolden) ? Files.readString(funsGolden, StandardCharsets.UTF_8) : null));
                for (String pr : problems) { fail(name + ": " + pr); bad++; }
                if (bad == 0) ok(name + ": the heads and the " + (Spec2.l(parsed.get("methods")).size() - m3Bodies.size()) + " record(s) this reader writes stand in the five Lean modules; " + m3Bodies.size() + " body(ies) of M3 are the M3-T4b review set's: " + m3Bodies);
                m3BodyGoldens++;
                return;
            }
            for (var e : modules.entrySet()) {
                Path g = leanDir.resolve(e.getKey() + ".lean");
                if (!Files.isRegularFile(g)) { fail(name + ": no golden " + root.relativize(g)); bad++; continue; }
                String text = Files.readString(g, StandardCharsets.UTF_8);
                if (!text.equals(e.getValue())) {
                    Path out = tmp.resolve(stem.replace('/', '_') + "." + compiler + "." + e.getKey() + ".lean");
                    Files.writeString(out, e.getValue());
                    fail(name + ": " + e.getKey() + ".lean differs from docs/naming.md's text at " + Spec2.firstDiff(text, e.getValue()) + " (naming's text is in " + out + ")");
                    bad++;
                }
            }
            try (Stream<String> s = Files.list(leanDir).map(p -> p.getFileName().toString())) {
                for (String extra : (Iterable<String>) s.filter(x -> x.endsWith(".lean") && !x.equals(TEMPLATE) && !modules.containsKey(x.substring(0, x.length() - 5))
                        && !SEM_MODULES.contains(x.substring(0, x.length() - 5)))::iterator) { fail(name + ": a module that is not one of the seven: " + extra); bad++; }
            }
            for (String m : SEM_MODULES) if (!Files.isRegularFile(leanDir.resolve(m + ".lean"))) { fail(name + ": no golden " + root.relativize(leanDir.resolve(m + ".lean")) + " (the seven-module package)"); bad++; }
            if (bad == 0) ok(name + ": the five Lean modules this reader writes are what docs/naming.md gives, byte for byte; Ir and Tv are there");
        }
    }

    /** The gate's rule on a golden that does not exist (scripts/gate.sh's golden step, `achates fixtures golden`: frontend/cli GoldenIr.compare;
     *  docs/fixture-format.md 3.1): for a fixture of the current milestone or a later one on the road it is listed and does not fail (a milestone's own
     *  goldens come while it runs; a fixture under a waiting entry has none), for a fixture of an earlier milestone it fails. A golden that
     *  exists is judged whatever the milestone (a Lean package that exists with a module missing is judged, and fails). */
    static Path shown(Path root, Path p) { return p.startsWith(root) ? root.relativize(p) : p; }   // a golden tree outside the root (-Dexpected.*) is shown whole
    static void listOrFail(Header h, String name, String what, Path missingPath) {
        int m = h.fixtureMilestone();
        if (Milestone.isAtLeast(m, Header.current)) { System.out.println("missing " + name + ": no " + what + " " + missingPath + " (listed, not failed: a fixture of M" + m + ", the current milestone is M" + Header.current + "; its goldens come while M" + m + " runs)"); missing++; }
        else fail(name + ": no " + what + " " + missingPath + " (a fixture of M" + m + ", earlier than the current milestone M" + Header.current + ": the gate's golden step fails it too)");
    }

    /** Section 3.2: an ACCEPT part's method has a body; a REJECT part's is refused with the header's codes and details. */
    @SuppressWarnings("unchecked")
    static void verdicts(String name, Header h, List<String> entries, Map<String, Object> doc, Set<String> m3, Path manifestPath) throws java.io.IOException {
        Map<String, Map<String, Object>> records = new HashMap<>();
        for (Object x : Spec2.l(doc.get("methods"))) records.put((String) Spec2.m(x).get("id"), Spec2.m(x));
        List<Part> active = h.active();
        int bad = 0, checked = 0, bound = 0;
        for (int i = 0; i < entries.size(); i++) {
            String id = entries.get(i);
            Part p = h.parts.isEmpty() ? h.file : partOf(active, id);
            if (p == null) continue;
            if (m3.contains(id)) { note(name + ": " + id + ": a record of M3 (lifted, or refused by M3's rows): its verdict is the M3 readers'"); continue; }
            Map<String, Object> rec = records.get(id);
            if (rec == null) { fail(name + ": no record of the judged method " + id); bad++; continue; }
            checked++;
            String verdict = p.verdict();
            boolean refused = rec.containsKey("refused");
            if ("ACCEPT".equals(verdict)) {
                if (refused) { fail(name + ": " + id + " is ACCEPT in the header, refused in the golden with " + Spec2.Canonical.compact(new ArrayList<>(Spec2.l(rec.get("refused"))), "reason")); bad++; }
            } else if ("REJECT".equals(verdict)) {
                if (!refused) {
                    // C2-T1x reviewer step: the one rejection of a lifted record of M2 (docs/ownership.md section 7, the mutual-block bound)
                    String why = boundRejection(id, p.fields.getOrDefault("reason", ""), records, manifestPath);
                    if (why != null) { fail(name + ": " + id + " is REJECT in the header (" + p.fields.get("reason") + "), lifted in the golden" + why); bad++; }
                    else bound++;
                    continue;
                }
                String why = reasonsMatch(p.fields.getOrDefault("reason", ""), (List<Object>) rec.get("refused"));
                if (why != null) { fail(name + ": " + id + ": the golden's refusal is not the header's reason (" + why + ")"); bad++; }
            } else { fail(name + ": " + id + ": no verdict in the header"); bad++; }
        }
        if (bad == 0) ok(name + ": the " + checked + " judged method(s) have the header's verdict (bodies for ACCEPT, the reason codes and details of 3.2 for REJECT)"
                + (bound == 0 ? "" : "; " + bound + " lifted and REJECTED in the manifest golden by the mutual-block bound (docs/ownership.md section 7)"));
    }

    /**
     * C2-T1x reviewer step. docs/ownership.md section 7, "Mutual-block bound (FIXPOINT_BLOCK, C2-T1w)": "A method with a function in a block
     * above the bound is rejected with FIXPOINT_BLOCK; its detail names the first function and gives n, R, N, Q, P and A. S* is computed
     * again without it, and callers leave by UNKNOWN_EXTERNAL." The code is the checker's (its row: "the mutual-block bound below, without
     * at or line"), a judgement on methods the lifter lifted: so a REJECT part with the bound's codes stands with a lifted record, and its
     * rejection is in the manifest golden. Null when it stands: the manifest's entry is REJECTED, its reasons fit the header's (3.2), and
     * each is FIXPOINT_BLOCK in the row's form or the UNKNOWN_EXTERNAL of a lifted record of the document that the method calls and that
     * is itself rejected so. Else what to add to the failure: the empty text when the header's reason holds another code or none (no
     * rejection of a lifted record of M2 but the bound's: the failure reads as before), or why the bound's does not stand. The count of
     * the block (that it is above the bound) is review/M3-T3c's reading (Manifests3c.blocksOf).
     */
    @SuppressWarnings("unchecked")
    static String boundRejection(String id, String reason, Map<String, Map<String, Object>> records, Path manifestPath) throws java.io.IOException {
        Set<String> codes = new TreeSet<>();
        for (String e : reason.split(",\\s*")) if (!e.isBlank()) codes.add(e.contains(":") ? e.substring(0, e.indexOf(':')) : e);
        if (codes.isEmpty() || !Set.of("FIXPOINT_BLOCK", "UNKNOWN_EXTERNAL").containsAll(codes)) return "";
        if (!Files.isRegularFile(manifestPath)) return "; the mutual-block bound's rejection is the checker's, and there is no manifest golden " + manifestPath.getFileName();
        Map<String, Map<String, Object>> entries = new HashMap<>();
        for (Object x : Spec2.l(Spec2.m(Spec2.Json.parse(Files.readString(manifestPath, StandardCharsets.UTF_8))).get("methods"))) entries.put((String) Spec2.m(x).get("id"), Spec2.m(x));
        Map<String, Object> e = entries.get(id);
        if (e == null || !"REJECTED".equals(e.get("status"))) {
            return "; the manifest golden has " + (e == null ? "no entry of it" : "it " + e.get("status")) + ": no rejection by the mutual-block bound stands behind the header's";
        }
        String why = reasonsMatch(reason, (List<Object>) e.get("reasons"));
        if (why != null) return "; the manifest golden's reasons are not the header's (" + why + ")";
        why = boundReasons(id, entries, records, new java.util.HashSet<>());
        return why == null ? null : "; not a rejection by the mutual-block bound: " + why;
    }

    /** Null when every reason of {@code id}'s manifest entry is the bound's own or the closure's down to it (boundRejection), else why not. */
    static String boundReasons(String id, Map<String, Map<String, Object>> entries, Map<String, Map<String, Object>> records, Set<String> seen) {
        if (!seen.add(id)) return null;
        Map<String, Object> e = entries.get(id), rec = records.get(id);
        if (rec == null || rec.containsKey("refused")) return id + " is " + (rec == null ? "no record of the document" : "refused by the lifter");
        if (e == null || !"REJECTED".equals(e.get("status")) || Spec2.l(e.get("reasons")).isEmpty()) return id + " is not REJECTED with a reason in the manifest golden";
        for (Object x : Spec2.l(e.get("reasons"))) {
            Map<String, Object> r = Spec2.m(x);
            String code = (String) r.get("code");
            if ("FIXPOINT_BLOCK".equals(code)) {
                if (r.containsKey("at") || r.containsKey("line")) return id + ": a FIXPOINT_BLOCK reason with an at or a line";
                if (!(r.get("detail") instanceof String d) || !d.matches(".+: n=[0-9]+, R=[0-9]+, N=[0-9]+, Q=[0-9]+, P=[0-9]+, A=[0-9]+")) {
                    return id + ": a FIXPOINT_BLOCK detail that does not name a first function and give n, R, N, Q, P and A";
                }
            } else if ("UNKNOWN_EXTERNAL".equals(code)) {
                if (!(r.get("detail") instanceof String callee) || !records.containsKey(callee)) return id + ": UNKNOWN_EXTERNAL of " + r.get("detail") + ", no record of the document";
                if (!callsTarget(rec, callee)) return id + ": UNKNOWN_EXTERNAL of " + callee + ", which it does not call";
                String below = boundReasons(callee, entries, records, seen);
                if (below != null) return below;
            } else {
                return id + ": the manifest golden's reason " + code + " is none the bound gives";
            }
        }
        return null;
    }

    /** A call of {@code target} anywhere in a record (body and outlines). */
    static boolean callsTarget(Object node, String target) {
        if (node instanceof Map<?, ?> mp) {
            if (target.equals(mp.get("target"))) return true;
            for (Object v : mp.values()) if (callsTarget(v, target)) return true;
        } else if (node instanceof List<?> ls) {
            for (Object v : ls) if (callsTarget(v, target)) return true;
        }
        return false;
    }

    static Part partOf(List<Part> parts, String id) {
        String rest = id.substring(id.indexOf('#') + 1), cls = id.substring(0, id.indexOf('#'));
        String nm = rest.substring(0, rest.indexOf('('));
        for (Part p : parts) {
            String sel = p.selector, r = sel.contains("#") ? sel.substring(sel.indexOf('#') + 1) : sel;
            String sname = r.contains("(") ? r.substring(0, r.indexOf('(')) : r, sdesc = r.contains("(") ? r.substring(r.indexOf('(')) : null;
            if (!nameMatches(sname, nm)) continue;
            if (sdesc != null && !sdesc.equals(rest.substring(rest.indexOf('(')))) continue;
            if (sel.contains("#")) {
                String c = sel.substring(0, sel.indexOf('#'));
                if (c.contains(".") ? !c.equals(cls) : !cls.endsWith("." + c) && !cls.equals(c)) continue;
            }
            return p;
        }
        return null;
    }

    /** Null when the manifest's reasons fit the header's `reason` by rules 1 to 3 of fixture-format 3.2, else why not. */
    static String reasonsMatch(String reason, List<Object> reasons) {
        Map<String, Set<String>> want = new LinkedHashMap<>();   // code -> details listed (empty set: bare)
        for (String e : reason.split(",\\s*")) {
            if (e.isBlank()) continue;
            String code = e.contains(":") ? e.substring(0, e.indexOf(':')) : e, detail = e.contains(":") ? e.substring(e.indexOf(':') + 1) : null;
            Set<String> ds = want.computeIfAbsent(code, k -> new LinkedHashSet<>());
            if (detail != null) ds.add(detail);
        }
        Map<String, Set<String>> got = new LinkedHashMap<>();
        for (Object x : reasons) {
            Map<String, Object> r = Spec2.m(x);
            got.computeIfAbsent((String) r.get("code"), k -> new LinkedHashSet<>()).add(r.containsKey("detail") ? (String) r.get("detail") : "");
        }
        if (!want.keySet().equals(got.keySet())) return "the header's codes are " + want.keySet() + ", the golden's " + got.keySet();
        for (var e : want.entrySet()) {
            if (e.getValue().isEmpty()) continue;
            if (!e.getValue().equals(got.get(e.getKey()))) return e.getKey() + ": the header lists the details " + e.getValue() + ", the golden has " + got.get(e.getKey());
        }
        return null;
    }
}
