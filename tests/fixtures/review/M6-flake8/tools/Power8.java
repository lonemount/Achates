package achates.lift;

import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.TreeSet;

/**
 * M6-flake8 review, round 1: does review/M3-T1c's JVM comparison catch, with {@code Judge.jvmFirst}, every wrong model of a count
 * that it caught without it? For one expected document of the set and its compiled class, each plant replaces one count of one
 * multianewarray, in its check and in the allocation alike (so rule 8's shape stays and the charge applies), by a wrong expression,
 * or swaps two counts. Each planted document is run by the kit's harness on the gate's draw (seed 7, -Dinputs, default 25; since
 * C2-T1zs each argument inside the range the file's header states, both ends among them: review/M3-T1a's Bounds) twice:
 * as main's judge runs it (the document itself) and as the branch's does ({@code Judge.jvmFirst} of it). A plant is caught when the
 * run has a mismatch or the charge reports a problem. Usage:
 * {@code Power8 <file.java|file.asm> <expected document> [<plant names, comma-separated>]}; prints a line per plant
 * ({@code plant <name> old <caught|missed> (<summary>) new <caught|missed> (<summary>)}) and, last,
 * {@code power8 <file>: <n> plants, <m> caught by main's judge and missed by the branch's}. Exit 1 when m &gt; 0. With {@code -Dold=false}
 * (run.sh's form) main's way is not run: every plant named must be caught by the branch's judge, and the control ({@code none}) not.
 */
final class Power8 {
    /** The wrong expressions of a count e. */
    static Map<String, Object> mutate(String how, Object e) {
        return switch (how) {
            case "neg" -> Json.o("k", "unop", "op", "ineg", "arg", e);
            case "dec" -> Json.o("k", "binop", "op", "isub", "left", e, "right", i(1));
            case "inc" -> Json.o("k", "binop", "op", "iadd", "left", e, "right", i(1));
            case "zero" -> i(0);
            case "one" -> i(1);
            case "minus1" -> i(-1);
            case "sign" -> Json.o("k", "binop", "op", "ior", "left", e, "right", i(Integer.MIN_VALUE));
            case "abs" -> Json.o("k", "binop", "op", "iand", "left", e, "right", i(Integer.MAX_VALUE));
            case "not" -> Json.o("k", "binop", "op", "ixor", "left", e, "right", i(-1));
            case "twice" -> Json.o("k", "binop", "op", "imul", "left", e, "right", i(2));
            case "shl22" -> Json.o("k", "binop", "op", "ishl", "left", e, "right", i(22));
            case "low8" -> Json.o("k", "binop", "op", "iand", "left", e, "right", i(255));
            default -> throw new IllegalArgumentException(how);
        };
    }

    static final String[] HOW = {"neg", "dec", "inc", "zero", "one", "minus1", "sign", "abs", "not", "twice", "shl22", "low8"};

    static Map<String, Object> i(int v) {
        return Json.o("k", "const", "type", "I", "value", String.valueOf(v));
    }

    /** The multianewarray sites of a body (method id, the list that holds the site, its index): rule 8's shape assumed. */
    record Site(String id, List<Object> list, int at, int k) {}

    static void sites(Object node, String id, List<Site> out) {
        if (node instanceof Map<?, ?> m) {
            for (Object v : m.values()) sites(v, id, out);
        } else if (node instanceof List<?>) {
            List<Object> l = Json.l(node);
            for (Object v : l) sites(v, id, out);
            for (int a = 0; a < l.size(); a++) {
                if (l.get(a) instanceof Map<?, ?> s && "assign".equals(s.get("k")) && s.get("value") instanceof Map<?, ?> v && "multianewarray".equals(v.get("k"))) {
                    out.add(new Site(id, l, a, Json.l(v.get("lengths")).size()));
                }
            }
        }
    }

    @SuppressWarnings("unchecked")
    static Map<String, Object> copy(String text) {
        return (Map<String, Object>) Json.parse(text);
    }

    /** The planted copy: site number s, count c replaced by its mutation (or swapped with count d when how is "swap<d>"). */
    static Map<String, Object> plant(String text, int s, int c, String how) {
        Map<String, Object> doc = copy(text);
        List<Site> all = new ArrayList<>();
        for (Object o : Json.l(doc.get("methods"))) if (!Json.m(o).containsKey("refused")) sites(o, (String) Json.m(o).get("id"), all);
        Site site = all.get(s);
        List<Object> lengths = Json.l(Json.m(Json.m(site.list.get(site.at)).get("value")).get("lengths"));
        int k = site.k;
        Object[] now = lengths.toArray();
        Object[] want = now.clone();
        if (how.startsWith("swap")) {
            int d = Integer.parseInt(how.substring(4));
            want[c] = now[d];
            want[d] = now[c];
        } else {
            want[c] = mutate(how, now[c]);
        }
        for (int i = 0; i < k; i++) {
            lengths.set(i, want[i]);
            Json.m(site.list.get(site.at - k + i)).put("length", want[i]);
        }
        return doc;
    }

    public static void main(String[] a) throws Exception {
        Path src = Path.of(a[0]);
        String text = Files.readString(Path.of(a[1]));
        Set<String> only = a.length > 2 ? Set.of(a[2].split(",")) : null;
        Path dir;
        List<String> classes = new ArrayList<>();
        if (a[0].endsWith(".asm")) {
            Map<String, byte[]> cs = achates.fixture.Assembler.assemble(Files.readString(src));
            dir = Files.createTempDirectory("power8-asm");
            for (Map.Entry<String, byte[]> e : cs.entrySet()) {
                Path f = dir.resolve(e.getKey() + ".class");
                Files.createDirectories(f.getParent());
                Files.write(f, e.getValue());
                classes.add(e.getKey().replace('/', '.'));
            }
            java.util.Collections.sort(classes);
        } else {
            String name = src.getFileName().toString().replaceFirst("\\.java$", "");
            String cls = Judge.className(Files.readString(src), name);
            dir = System.getenv("COMPILER") != null && System.getenv("COMPILER").equals("ecj") ? Ecj.compile(cls, Files.readString(src)) : Proto.compile(cls, Files.readString(src));
            classes.add(cls);
        }
        // the judge's scope: the records of M4 (Judge.m4Ids, against the kit's two lifters) are not run, so the draw is the gate's
        String compiler = a[0].endsWith(".asm") ? "assembler" : System.getenv("COMPILER") != null ? System.getenv("COMPILER") : "javac";
        Set<String> later = new TreeSet<>();
        for (int w = 0; w < 2; w++) {
            try {
                String other = Json.write(w == 0 ? Proto.pipeline(dir, classes, compiler, null).doc : Lift2Run.mine(dir, classes, compiler).doc);
                later.addAll(Judge.m4Ids(copy(other), copy(text), dir, classes));
            } catch (Throwable t) {
                // a kit lifter that fails gives no scope, as in Judge
            }
        }
        Set<String> lifted = new TreeSet<>();
        List<Site> all = new ArrayList<>();
        Map<String, Object> doc0 = copy(text);
        for (Object o : Json.l(doc0.get("methods"))) {
            if (Json.m(o).containsKey("refused") || later.contains((String) Json.m(o).get("id"))) continue;
            lifted.add((String) Json.m(o).get("id"));
            sites(o, (String) Json.m(o).get("id"), all);
        }
        int limit = Integer.getInteger("inputs", 25);
        // C2-T1zs: the gate's draw is inside the bounds of the file's header since then (review/M3-T1a's Bounds, as Judge reads them);
        // a bound that cannot be read, or a parameter that sizes an allocation without one, ends the run before any JVM comparison.
        List<String> bounds = new ArrayList<>(Bounds.read(a[0], Files.readString(src), dir, classes));
        bounds.addAll(Bounds.unbounded(doc0, lifted));
        if (!bounds.isEmpty()) {
            bounds.forEach(System.out::println);
            System.out.println("power8 " + src.getFileName() + ": the bounds of the header are not read");
            System.exit(1);
        }
        int asked = Bounds.calls;
        List<String[]> plants = new ArrayList<>();
        plants.add(new String[] {"none", "-1", "-1", ""});
        for (int s = 0; s < all.size(); s++) {
            for (int c = 0; c < all.get(s).k; c++) {
                for (String how : HOW) plants.add(new String[] {all.get(s).id + "@" + s + ":" + c + ":" + how, "" + s, "" + c, how});
                for (int d = c + 1; d < all.get(s).k; d++) plants.add(new String[] {all.get(s).id + "@" + s + ":" + c + ":swap" + d, "" + s, "" + c, "swap" + d});
            }
        }
        int n = 0, lost = 0;
        boolean withOld = !"false".equals(System.getProperty("old"));   // -Dold=false: the branch's judge alone, and every plant named must be caught
        int from = Integer.getInteger("from", 0), at = 0;   // -Dfrom=N: begin at the plant of that number (to resume a long sweep)
        for (String[] p : plants) {
            if (at++ < from) continue;
            if (only != null && !only.contains(p[0])) continue;
            n++;
            long t0 = System.nanoTime();
            Map<String, Object> old = p[0].equals("none") ? copy(text) : plant(text, Integer.parseInt(p[1]), Integer.parseInt(p[2]), p[3]);
            Map<String, Object> neu = p[0].equals("none") ? copy(text) : plant(text, Integer.parseInt(p[1]), Integer.parseInt(p[2]), p[3]);
            List<String> problems = new ArrayList<>();
            // as Judge does: a harness that throws (a JVM result too big to show, say) is a problem of the file
            String so, sn;
            boolean co, cn;
            List<String> po = List.of();
            try {
                if (!withOld) throw new IllegalStateException("not run");
                Harness.Result ro = Harness.compare(dir, classes, old, lifted, 7, limit);
                co = ro.mismatches > 0;
                so = ro.summary();
                po = ro.problems;
            } catch (Throwable t) {
                co = withOld;
                so = withOld ? "harness: " + t : "not run";
            }
            old = null;
            try {
                Harness.Result rn = Harness.compare(dir, classes, Judge.jvmFirst(neu, problems), lifted, 7, limit);
                cn = rn.mismatches > 0 || !problems.isEmpty();
                sn = rn.summary();
            } catch (Throwable t) {
                cn = true;
                sn = "harness: " + t;
            }
            if (co && !cn || !withOld && !cn && !p[0].equals("none") || p[0].equals("none") && cn) lost++;
            System.out.println("plant " + p[0] + " (" + (System.nanoTime() - t0) / 1_000_000 + " ms) old " + (co ? "caught" : "missed") + " (" + so + ") new " + (cn ? "caught" : "missed") + " (" + sn + ")"
                + (co && !cn ? "   <-- caught by main's judge only: " + po : ""));
        }
        if (n > 0 && Bounds.calls == asked) {
            System.out.println("power8 " + src.getFileName() + ": the harness never asked for the bounds: the kit's Harness.java was compiled without review/M3-T1a's tools/bounded-kit.sh");
            System.exit(1);
        }
        System.out.println("power8 " + src.getFileName() + ": " + n + " plants, " + lost + (withOld ? " caught by main's judge and missed by the branch's" : " missed by the judge (or the control caught)"));
        System.exit(lost == 0 ? 0 : 1);
    }
}
