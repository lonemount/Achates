package review;

import achates.own.Checked;
import achates.own.Manifest;
import achates.own.OwnChecker;
import java.lang.management.ManagementFactory;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.TreeMap;

/**
 * Round 1 of M4-T2a, the checker's repair of F1 (docs/ownership.md 5.1 rule 2, section 3): the class-flow reasons of a method that names an
 * open class are now found by the flow analysis of section 5, run on that method too. Section 3 says why a class on a cycle of field types is
 * open ("a list node: no finite tree has a non-null field of its own type"), and section 1, "Limits", says that a loop whose head never
 * settles is not expected: the store of a fresh array is "the only reason to expect one", and the limits are "far above what a compiler writes
 * for source that a person wrote". So a method that walks a list is rejected with the open class's {@code UNSUPPORTED_TYPE} (no line; no flow:
 * {@code h = h.next} takes a Node into a Node), the document's other methods keep their verdicts, and the document has a manifest, at about
 * the cost of the same document before the repair (0.1 s).
 *
 * <p>The check is the last of the set: the checker runs in a thread, and the process's CPU time is read while it runs. Past 10 CPU seconds
 * (about a hundred times the cost before the repair) the check fails and leaves the thread running until {@link Review2a#main} exits.
 */
final class Checker2a {
    private Checker2a() {}

    static final long CPU_BUDGET_NANOS = 10_000_000_000L;
    static final long WALL_BACKSTOP_MILLIS = 180_000L;

    static final String LIST = """
            package p;
            public final class Lst {
              public static class Node { public Node next; public int v; }
              public static int count(Node h) {
                int c = 0;
                while (h != null) { c++; h = h.next; }
                return c;
              }
              public static int build(int n) {
                Node h = null;
                for (int i = 0; i < n; i++) { Node k = new Node(); k.next = h; k.v = i; h = k; }
                int s = 0;
                for (Node q = h; q != null; q = q.next) { s += q.v; }
                return s;
              }
              public static int plain(int x) { return x + 1; }
            }
            """;

    static void listWalk() throws Exception {
        Path d = Review2a.scratch.resolve("checker-list");
        Build2a.javac(d, Map.of("p/Lst.java", LIST), List.of());
        String count = "p.Lst#count(Lp/Lst$Node;)I", build = "p.Lst#build(I)I", plain = "p.Lst#plain(I)I";
        Review2a.Lift l = Review2a.lift(List.of(d), List.of(count, build, plain), "javac");
        String tag = "checker F1 repair, a list walk";
        if (l.failure() != null) { Review2a.fail(tag + ": the lifter fails: " + l.failure()); return; }
        // the lifter's part, from the text: each method is lifted (Node is an object class of kind class; its type is an IR type)
        for (String id : List.of(count, build, plain)) {
            String v = Review2a.verdict(Review2a.records(l.json()).get(id));
            if (!"lifted".equals(v)) { Review2a.fail(tag + ": " + id + " is " + v + ", the text lifts it"); return; }
        }
        var os = (com.sun.management.OperatingSystemMXBean) ManagementFactory.getOperatingSystemMXBean();
        Object[] result = new Object[1];
        Thread t = new Thread(() -> {
            try { result[0] = OwnChecker.check(l.doc()); } catch (Throwable e) { result[0] = e; }
        }, "checker-list");
        t.setDaemon(true);
        long cpu0 = os.getProcessCpuTime(), wall0 = System.currentTimeMillis();
        t.start();
        while (t.isAlive() && os.getProcessCpuTime() - cpu0 < CPU_BUDGET_NANOS && System.currentTimeMillis() - wall0 < WALL_BACKSTOP_MILLIS) {
            t.join(100);
        }
        double cpu = (os.getProcessCpuTime() - cpu0) / 1e9;
        if (t.isAlive()) {
            Review2a.fail(String.format("%s (F10, fixed in round 2): the checker has not ended after %.1f CPU s (%.1f s wall) on a document of three methods, one of"
                    + " which walks a list (while (h != null) h = h.next): the repair of F1 runs section 5's analysis on a method of an open class,"
                    + " whose paths along next never settle at the loop's head; before the repair (867cd9f0) the document is checked in 0.1 s,"
                    + " count REJECTED [UNSUPPORTED_TYPE:Lp/Lst$Node;], plain ACCEPTED", tag, cpu, (System.currentTimeMillis() - wall0) / 1e3));
            return;
        }
        if (!(result[0] instanceof Checked c)) { Review2a.fail(tag + " (F10, fixed in round 2): the checker gives no manifest: " + result[0]); return; }
        Map<String, String> got = new TreeMap<>();
        for (Manifest.Entry e : c.manifest().methods()) {
            if (e instanceof Manifest.Accepted a) got.put(a.id(), "ACCEPTED");
            else if (e instanceof Manifest.Rejected r) {
                List<String> rs = new ArrayList<>();
                for (var reason : r.reasons()) rs.add(reason.code() + reason.detail().map(x -> ":" + x).orElse("") + reason.line().map(x -> "@" + x).orElse(""));
                got.put(r.id(), "REJECTED " + rs);
            }
        }
        Map<String, String> want = Map.of(count, "REJECTED [UNSUPPORTED_TYPE:Lp/Lst$Node;]", build, "REJECTED [UNSUPPORTED_TYPE:Lp/Lst$Node;]", plain, "ACCEPTED");
        boolean good = true;
        for (var e : want.entrySet()) {
            if (!e.getValue().equals(got.get(e.getKey()))) { Review2a.fail(tag + ": " + e.getKey() + " is " + got.get(e.getKey()) + ", the text gives " + e.getValue()); good = false; }
        }
        if (good) Review2a.ok(String.format("%s: a manifest within the bound, count and build REJECTED [UNSUPPORTED_TYPE:Lp/Lst$Node;], plain ACCEPTED", tag));   // no time (M5-T10b R6)
    }
}
