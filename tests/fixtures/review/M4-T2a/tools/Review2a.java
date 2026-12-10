package review;

import achates.ir.Ir;
import achates.ir.IrWriter;
import achates.lift.ClassPath;
import achates.lift.LiftFailure;
import achates.lift.Lifter;
import achates.own.Checked;
import achates.own.Manifest;
import achates.own.OwnChecker;
import achates.structure.Structurer;
import com.fasterxml.jackson.databind.ObjectMapper;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.net.URLClassLoader;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.TreeMap;
import java.util.TreeSet;
import java.util.stream.Stream;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.MethodVisitor;
import org.objectweb.asm.Opcodes;
import org.objectweb.asm.tree.ClassNode;
import org.objectweb.asm.tree.FieldNode;

/**
 * The reviewer's judge for M4-T2a (docs/reviews/M4-T2a.md): the product's lifter ({@code Lifter.liftDocument} with the closure and the
 * structurer over {@code ClassPath.of}, what {@code achates extract} runs) on class paths built here, against the text and the JVM.
 * Usage: {@code java review.Review2a <repo root> <scratch dir> [--write]} ({@code --write} writes the pins under {@code expected/}: the
 * reviewer's step, never the gate's). Lines: {@code ok …}, {@code FAIL …}, {@code FAIL FINDING <F> …} (a finding of the review, red until
 * fixed), {@code note …}.
 *
 * <ol>
 *   <li>Rule 4 of the class set (2.6) on class paths with an analysed subclass that no method reaches, in the same root, in another
 *       directory or jar, nested, anonymous, local, behind a chain, shadowed by an earlier root or shadowing a later one, abstract,
 *       reached from a member of rule 2 or 3; and with a subclass that cannot be written (its name, two fields of one name, two levels
 *       up), one beyond a class that is not on the path, and the multi-release jar. Each document: its class set is
 *       {@link Index2a}'s (an independent reading of 2.6), no record of kind {@code class} is a false leaf, each record's members are
 *       what the class file says, the methods have the verdicts the text gives, {@link Range2a} finds nothing, and the bytes are the pin.</li>
 *   <li>L34's dispatch against the JVM: classes whose methods return distinct constants, a caller {@code call(Owner)}; for each concrete
 *       class that the JVM can make a receiver of, what {@code call} returns on the JVM must be what the IR's target returns when the
 *       call is lifted; the verdicts are the text's (exact, cha, UNRESOLVED_DISPATCH, UNKNOWN_EXTERNAL).</li>
 *   <li>3.2.3 and L19 (d): methods that pass narrow arguments built so that the text decides each (linked or not), and {@link Range2a}
 *       over every IR golden of the repository and every document here.</li>
 *   <li>The index's failures: a class file that cannot be parsed is a failure of the run; {@code module-info.class} is no class.</li>
 *   <li>Round 1: the checker's repair of F1 on a document with a method that walks a list ({@link Checker2a}), under a CPU budget.</li>
 * </ol>
 */
public final class Review2a {
    static Path root, scratch, here;
    static boolean write;
    static int oks, fails, findings;
    static final ObjectMapper JSON = new ObjectMapper();

    /** The findings of this review (docs/reviews/M4-T2a.md): a check that fails for one prints {@code FAIL FINDING <id>}. */
    static final Map<String, String> FINDINGS = new LinkedHashMap<>();

    public static void main(String[] a) throws Exception {
        root = Path.of(a[0]).toAbsolutePath();
        scratch = Path.of(a[1]).toAbsolutePath();
        here = root.resolve("tests/fixtures/review/M4-T2a");
        write = List.of(a).contains("--write");
        Files.createDirectories(scratch);
        System.out.println("== 1. rule 4 of the class set: the class path's every analysed class");
        Scenarios.classSets();
        System.out.println("== 2. L34: the targets of dispatch against the JVM's selection");
        Scenarios.dispatch();
        System.out.println("== 3. 3.2.3 and L19 (d): narrow arguments");
        Scenarios.narrow();
        fuzz();
        goldensInRange();
        System.out.println("== 4. the index: a class file that cannot be parsed, module-info, a file at another place");
        Scenarios.index();
        System.out.println("== 5. round 1: the checker's repair of F1 on a method of an open class (the last check: Checker2a)");
        Checker2a.listWalk();
        System.out.println(oks + " ok, " + fails + " FAIL (" + findings + " of them FAIL FINDING)");
        System.exit(fails == 0 ? 0 : 1);
    }

    static void ok(String m) { System.out.println("ok   " + m); oks++; }
    static void note(String m) { System.out.println("note " + m); }
    static void fail(String m) { System.out.println("FAIL " + m); fails++; }
    static void finding(String id, String m) { System.out.println("FAIL FINDING " + id + " " + m); fails++; findings++; }

    // ------------------------------------------------------------------ lifting

    /** The product's document, as {@code achates extract --closure} writes it, or the failure. */
    record Lift(Ir.Document doc, String text, Map<String, Object> json, String failure) {}

    static Lift lift(List<Path> roots, List<String> entries, String compiler) {
        try {
            Ir.Document doc = Lifter.liftDocument(ClassPath.of(roots), entries, Ir.Compiler.valueOf(compiler), true, Structurer::structure);
            String text = IrWriter.text(doc);
            @SuppressWarnings("unchecked")
            Map<String, Object> json = JSON.readValue(text, Map.class);
            return new Lift(doc, text, json, null);
        } catch (LiftFailure e) {
            return new Lift(null, null, null, "LiftFailure: " + e.getMessage());
        } catch (Exception | StackOverflowError e) {
            return new Lift(null, null, null, e.toString());
        }
    }

    @SuppressWarnings("unchecked")
    static Map<String, Map<String, Object>> records(Map<String, Object> json) {
        Map<String, Map<String, Object>> out = new LinkedHashMap<>();
        for (Object m : (List<Object>) json.get("methods")) out.put((String) ((Map<String, Object>) m).get("id"), (Map<String, Object>) m);
        return out;
    }

    @SuppressWarnings("unchecked")
    static List<Map<String, Object>> classRecords(Map<String, Object> json) {
        Object c = json.get("classes");
        return c == null ? List.of() : (List<Map<String, Object>>) c;
    }

    /** The reasons of a refused record as {@code CODE[:detail]@at}, or {@code lifted}. */
    @SuppressWarnings("unchecked")
    static String verdict(Map<String, Object> rec) {
        if (rec == null) return "no record";
        if (!rec.containsKey("refused")) return "lifted";
        List<String> rs = new ArrayList<>();
        for (Object r : (List<Object>) rec.get("refused")) {
            Map<String, Object> m = (Map<String, Object>) r;
            rs.add(m.get("code") + (m.containsKey("detail") ? ":" + m.get("detail") : "") + (m.containsKey("at") ? "@" + m.get("at") : ""));
        }
        return String.join(", ", rs);
    }

    /** The checker's status of a method in the document's manifest ({@code ACCEPTED}/{@code REJECTED [reasons]}), or the checker's failure. */
    static String status(Ir.Document doc, String id) {
        try {
            Checked c = OwnChecker.check(doc);
            for (Manifest.Entry e : c.manifest().methods()) {
                if (e instanceof Manifest.Accepted acc && acc.id().equals(id)) return "ACCEPTED " + acc.assumes();
                if (e instanceof Manifest.Rejected rej && rej.id().equals(id)) {
                    List<String> rs = new ArrayList<>();
                    for (Ir.Reason r : rej.reasons()) rs.add(r.code() + r.detail().map(d -> ":" + d).orElse(""));
                    return "REJECTED " + rs;
                }
            }
            return "no entry";
        } catch (Exception e) {
            return "the checker fails: " + e;
        }
    }

    // ------------------------------------------------------------------ the class set (section 1)

    /** Rule 1's names of a document: the analysed classes its lifted methods name (internal names; Index2a keeps the analysed ones). */
    @SuppressWarnings("unchecked")
    static Set<String> named(Map<String, Object> json) {
        Set<String> out = new TreeSet<>();
        for (Map<String, Object> rec : records(json).values()) {
            if (rec.containsKey("refused")) continue;
            collect(rec, out);
        }
        return out;
    }

    @SuppressWarnings("unchecked")
    static void collect(Object node, Set<String> out) {
        if (node instanceof Map<?, ?> m) {
            Map<String, Object> mm = (Map<String, Object>) m;
            Object t = mm.get("type");
            if (t instanceof String s && s.startsWith("L") && s.endsWith(";")) out.add(s.substring(1, s.length() - 1));
            Object k = mm.get("k");
            if (("field".equals(k) || "new".equals(k) || "throw".equals(k)) && mm.get("class") instanceof String c) out.add(c.replace('.', '/'));
            for (Object v : mm.values()) collect(v, out);
        } else if (node instanceof List<?> l) {
            for (Object v : l) collect(v, out);
        }
    }

    /**
     * A class-set scenario: the product's document for {@code entries} on {@code roots}; the class set must be {@code wantClasses} (by hand
     * from the text) and {@link Index2a}'s; {@code wantVerdicts} gives each method's verdict ({@code lifted}, or its reasons as
     * {@link #verdict} writes them); {@code wantStatus} the checker's status prefix of a method ({@code ACCEPTED} or {@code REJECTED [...]}).
     */
    static void classSet(String name, List<Path> roots, List<String> entries, List<String> wantClasses, Map<String, String> wantVerdicts,
            Map<String, String> wantStatus, String finding) throws Exception {
        Lift l = lift(roots, entries, "javac");
        String tag = "class set " + name;
        if (l.failure() != null) { report(finding, tag + ": the lifter fails: " + l.failure()); return; }
        Index2a ix = Index2a.of(roots, null);
        if (ix.stopped != null) { report(finding, tag + ": Index2a's reading of 2.6 stops the run at " + ix.stopped + ", the product writes a document"); return; }
        List<String> mine = ix.classSet(named(l.json()));
        List<String> got = new ArrayList<>();
        Map<String, String> kindOf = new TreeMap<>(), superOf = new TreeMap<>();
        for (Map<String, Object> c : classRecords(l.json())) {
            got.add((String) c.get("name"));
            kindOf.put((String) c.get("name"), (String) c.get("kind"));
            superOf.put((String) c.get("name"), (String) c.get("super"));
        }
        boolean good = true;
        if (!got.equals(wantClasses)) { report(finding, tag + ": the document's classes are " + got + ", the text's " + wantClasses); good = false; }
        if (!got.equals(mine)) { report(finding, tag + ": the document's classes are " + got + ", Index2a's reading of 2.6 gives " + mine); good = false; }
        List<String> leaves = ix.falseLeaves(kindOf, superOf);
        if (!leaves.isEmpty()) { report(finding, tag + ": a record of kind class that no record names as super has an analysed subclass (a false leaf): " + leaves); good = false; }
        String members = membersAgree(ix, classRecords(l.json()));
        if (members != null) { report(finding, tag + ": " + members); good = false; }
        Map<String, Map<String, Object>> recs = records(l.json());
        for (var e : wantVerdicts.entrySet()) {
            String v = verdict(recs.get(e.getKey()));
            if (!v.equals(e.getValue())) { report(finding, tag + ": " + e.getKey() + " is " + v + ", the text gives " + e.getValue()); good = false; }
        }
        for (var e : wantStatus.entrySet()) {
            String s = status(l.doc(), e.getKey());
            if (!s.startsWith(e.getValue())) { report(finding, tag + ": the checker says " + e.getKey() + " " + s + ", the text gives " + e.getValue()); good = false; }
        }
        Range2a.Result r = Range2a.judge(l.json());
        if (!r.problems().isEmpty()) { report(finding, tag + ": " + r.problems()); good = false; }
        good &= pin(name, l.text(), finding);
        if (good) ok(tag + ": classes " + got + " (Index2a agrees, no false leaf), " + wantVerdicts.size() + " verdict(s) and " + wantStatus.size() + " status(es) of the text, the pin");
    }

    /**
     * M6-T2g's reviewer step: a class path that 2.6's index stops (CP1 to CP4, P2k; "Stops and their order", since M6-T2a's text). The
     * lifter fails with the decided failure of the class path naming the rule, the element and the entry, writes no document, and
     * Index2a's reading of 2.6 ({@link Index2a#stop}) stops at the same place.
     */
    static void stop(String name, List<Path> roots, List<String> entries, String rule, Path element, String entry) throws Exception {
        Lift l = lift(roots, entries, "javac");
        String tag = "class path " + name;
        String want = "LiftFailure: class path: " + rule + ": " + element + "!/" + entry + ": ";
        String mine = Index2a.stop(roots, null);
        String mineWant = rule + " " + element + "!/" + entry;
        if (l.failure() == null) { fail(tag + ": a document is written, classes " + classRecords(l.json()).stream().map(c -> c.get("name")).toList() + "; the text's " + rule + " stops the run at " + entry); return; }
        if (!l.failure().startsWith(want)) { fail(tag + ": the lifter fails with " + l.failure() + "; the text's " + want + "..."); return; }
        if (!mineWant.equals(mine)) { fail(tag + ": Index2a's reading of 2.6 " + (mine == null ? "reads the class path through" : "stops at " + mine) + ", the product at " + mineWant); return; }
        ok(tag + ": the run stops, " + l.failure().replace(scratch.toString(), "<scratch>") + " (Index2a agrees)");
    }

    /** Each record's kind, super and fields are what its class file says (2.6's table). Null when they are. */
    @SuppressWarnings("unchecked")
    static String membersAgree(Index2a ix, List<Map<String, Object>> recs) {
        for (Map<String, Object> c : recs) {
            String n = ((String) c.get("name")).replace('.', '/');
            Index2a.Cls k = ix.classes.get(n);
            if (k == null) return c.get("name") + " has a record and is no analysed class of the path";
            ClassNode cn = k.node();
            if (!Index2a.kind(cn).equals(c.get("kind"))) return c.get("name") + ": kind " + c.get("kind") + ", the class file's " + Index2a.kind(cn);
            String sup = cn.superName == null ? "java.lang.Object" : cn.superName.replace('/', '.');
            if (!sup.equals(c.get("super"))) return c.get("name") + ": super " + c.get("super") + ", the class file's " + sup;
            List<String> want = new ArrayList<>(), have = new ArrayList<>();
            for (FieldNode f : cn.fields) if ((f.access & Opcodes.ACC_STATIC) == 0) want.add(f.name + ":" + f.desc + ":" + ((f.access & Opcodes.ACC_FINAL) != 0));
            for (Object f : (List<Object>) c.get("fields")) {
                Map<String, Object> fm = (Map<String, Object>) f;
                have.add(fm.get("name") + ":" + fm.get("type") + ":" + fm.get("final"));
                if (!Boolean.FALSE.equals(fm.get("nullable")) || !Boolean.FALSE.equals(fm.get("unsigned"))) return c.get("name") + ": a field with nullable or unsigned true";
            }
            if (!want.equals(have)) return c.get("name") + ": fields " + have + ", the class file's " + want;
        }
        return null;
    }

    static void report(String finding, String m) {
        if (finding != null) finding(finding, m);
        else fail(m);
    }

    /** The document is {@code expected/<name>.ir.json} byte for byte ({@code --write} writes it). */
    static boolean pin(String name, String text, String finding) throws Exception {
        Path p = here.resolve("expected").resolve(name + ".ir.json");
        if (write && finding == null) { Files.createDirectories(p.getParent()); Files.writeString(p, text); note("wrote expected/" + name + ".ir.json"); return true; }
        if (!Files.isRegularFile(p)) {
            if (finding != null) { note("no expected/" + name + ".ir.json: a finding's document is pinned when it is fixed"); return true; }
            fail("class set " + name + ": no expected/" + name + ".ir.json");
            return false;
        }
        String want = Files.readString(p, StandardCharsets.UTF_8);
        if (want.equals(text)) return true;
        fail("class set " + name + ": the document differs from expected/" + name + ".ir.json" + firstDiff(want, text));
        return false;
    }

    static String firstDiff(String a, String b) {
        String[] x = a.split("\n", -1), y = b.split("\n", -1);
        for (int i = 0; i < Math.max(x.length, y.length); i++) {
            String p = i < x.length ? x[i] : "<end>", q = i < y.length ? y[i] : "<end>";
            if (!p.equals(q)) return ": line " + (i + 1) + ":\n     expected: " + p + "\n     actual:   " + q;
        }
        return "";
    }

    // ------------------------------------------------------------------ dispatch against the JVM (section 2)

    /**
     * A dispatch scenario: {@code classes} (ASM, internal name -> bytes) in one root with the caller {@code p/Caller} whose {@code call(param)}
     * makes the call (the instruction may name another class or interface than {@code param}, {@link Scenarios#caller}); {@code constants} gives what each method returns ({@code p.A#m()I -> 1}); {@code want} the text's verdict of
     * {@code call} ({@code lifted exact p.A#m()I}, {@code lifted cha …}, or the reasons). The JVM runs {@code call} on an object of every
     * concrete class of the root that is the owner or below it (no constructor runs): if the call is lifted, each run must return what the
     * target returns.
     */
    @SuppressWarnings("unchecked")
    static void dispatch(String name, Map<String, byte[]> classes, String param, Map<String, Integer> constants, String want, String finding) throws Exception {
        Path dir = scratch.resolve("dispatch-" + name);
        Build2a.write(dir, classes);
        String owner = param;   // the parameter's type: the receivers are the concrete classes it is assignable from
        String entry = "p.Caller#call(L" + param + ";)I";
        Lift l = lift(List.of(dir), List.of(entry), "assembler");
        String tag = "dispatch " + name;
        if (l.failure() != null) { report(finding, tag + ": the lifter fails: " + l.failure()); return; }
        Map<String, Object> rec = records(l.json()).get(entry);
        String got = verdict(rec);
        String target = null;
        if ("lifted".equals(got)) {
            List<Object> body = (List<Object>) rec.get("body");
            for (Object s : body) {
                Map<String, Object> st = (Map<String, Object>) s;
                Map<String, Object> v = "assign".equals(st.get("k")) ? (Map<String, Object>) st.get("value") : st;
                if ("call".equals(v.get("k"))) { target = (String) v.get("target"); got = "lifted " + v.get("dispatch") + " " + target; }
            }
        }
        // the JVM: each concrete class of the root that the owner is assignable from
        Map<String, String> jvm = new TreeMap<>();
        try (URLClassLoader cl = Build2a.loader(List.of(dir))) {
            Class<?> ownerClass, caller;
            try { ownerClass = Class.forName(owner.replace('/', '.'), false, cl); caller = Class.forName("p.Caller", true, cl); }
            catch (Throwable t) { jvm.put("(load)", t.getClass().getName()); ownerClass = null; caller = null; }
            if (caller != null) {
                Method call = caller.getMethod("call", ownerClass);
                for (String c : classes.keySet()) {
                    Class<?> k;
                    try { k = Class.forName(c.replace('/', '.'), false, cl); } catch (Throwable t) { jvm.put(c, "load: " + t.getClass().getSimpleName()); continue; }
                    if (k.isInterface() || java.lang.reflect.Modifier.isAbstract(k.getModifiers()) || !ownerClass.isAssignableFrom(k) || c.equals("p/Caller")) continue;
                    try { jvm.put(c, String.valueOf(call.invoke(null, Build2a.allocate(k)))); }
                    catch (InvocationTargetException e) { jvm.put(c, e.getCause().getClass().getSimpleName()); }
                    catch (Throwable t) { jvm.put(c, t.getClass().getSimpleName()); }
                }
            }
        }
        boolean good = true;
        if (!got.equals(want)) { report(finding, tag + ": call is " + got + ", the text gives " + want + " (the JVM: " + jvm + ")"); good = false; }
        if (target != null) {
            Integer k = constants.get(target);
            for (var e : jvm.entrySet()) {
                if (!String.valueOf(k).equals(e.getValue())) { report(finding, tag + ": the IR's target " + target + " returns " + k + ", the JVM's call on a " + e.getKey() + " gives " + e.getValue()); good = false; }
            }
        }
        if (good) ok(tag + ": " + got + " (the JVM: " + jvm + ")");
    }

    // ------------------------------------------------------------------ 3.2.3 (section 3)

    /**
     * Fuzz2a: random narrow arguments, the product's linking against Range2a's reading (seeds 1 to 3, 120 methods each; N seeds by the
     * environment variable ACHATES_REVIEW_FUZZ_SEEDS, a harness channel of L38.4, since a -D outside its list makes every link the tool's).
     */
    static void fuzz() throws Exception {
        String n = System.getenv("ACHATES_REVIEW_FUZZ_SEEDS");
        int seeds = n == null || n.isEmpty() ? 3 : Integer.parseInt(n);
        int[] tally = new int[3];
        List<String> problems = new ArrayList<>();
        for (int s = 1; s <= seeds; s++) problems.addAll(Fuzz2a.run(scratch.resolve("fuzz" + s), s, 120, tally));
        for (String p : problems.subList(0, Math.min(problems.size(), 12))) fail("fuzz: " + p);
        if (problems.size() > 12) fail("fuzz: " + (problems.size() - 12) + " more");
        if (problems.isEmpty()) ok("fuzz: " + seeds + " seeds of 120 random methods: " + tally[0] + " narrow arguments in range and linked, " + tally[1] + " not in range and "
                + "UNKNOWN_EXTERNAL, " + tally[2] + " refused for another reason (Range2a on the int twin's body against the product's verdict)");
        if (tally[0] == 0 || tally[1] == 0) fail("fuzz: a side of the comparison is empty (" + tally[0] + " in range, " + tally[1] + " not): the generator is vacuous");
    }

    /** Range2a over every IR golden of the repository: no lifted call passes a narrow argument that 3.2.3 does not show in range. */
    @SuppressWarnings("unchecked")
    static void goldensInRange() throws Exception {
        Path dir = root.resolve("tests/fixtures/expected/ir");
        List<Path> docs;
        try (Stream<Path> s = Files.walk(dir)) { docs = s.filter(p -> p.toString().endsWith(".ir.json")).sorted().toList(); }
        int calls = 0;
        List<String> problems = new ArrayList<>();
        for (Path p : docs) {
            Range2a.Result r = Range2a.judge(JSON.readValue(Files.readString(p, StandardCharsets.UTF_8), Map.class));
            calls += r.calls();
            for (String x : r.problems()) problems.add(dir.relativize(p) + ": " + x);
        }
        if (problems.isEmpty()) ok("3.2.3 on the " + docs.size() + " IR goldens: " + calls + " argument(s) for a narrow parameter, each in range (Range2a)");
        else for (String x : problems) fail("3.2.3 on the goldens: " + x);
        if (calls == 0) fail("3.2.3 on the goldens: no call with a narrow parameter was judged (the reading is vacuous)");
    }
}
