package achates.lift;

import java.nio.file.Path;
import java.util.List;
import java.util.Map;

/**
 * SCRATCH, M3-T1a: expressions as deep as 3.4 allows, in the places where M3 builds a node over a popped entry (L13: the index of
 * a heap read, the count of a {@code newarray}, the counts of a {@code multianewarray}) and where it does not (the index and the
 * value of a {@code store}, the index of a {@code check.index}). {@code DeepArr [lo hi]}: for each number of negations from lo to hi
 * (default 58 to 70) a class with seven methods is compiled, lifted, validated and compared with the JVM.
 */
final class DeepArr {
    static String neg(int n, String leaf) {
        String s = leaf;
        for (int i = 0; i < n; i++) {
            s = "-(" + s + ")";
        }
        return s;
    }

    static String program(int n) {
        String e = neg(n, "x");
        return "package p;\npublic class A {\n"
                + "    public static int read(int[] a, int x) { return a[" + e + "]; }\n"
                + "    public static void write(int[] a, int x) { a[" + e + "] = " + e + "; }\n"
                + "    public static void add(int[] a, int x) { a[" + e + "] += 1; }\n"
                + "    public static int[] make(int x) { return new int[" + e + "]; }\n"
                + "    public static int[][] grid(int x) { return new int[" + e + "][" + e + "]; }\n"
                + "    public static int rowRead(int[][] g, int x) { return g[" + e + "][" + e + "]; }\n"
                + "    public static long longs(long[] a, int x) { return a[" + e + "] + (long) " + e + "; }\n"
                + "}\n";
    }

    public static void main(String[] args) throws Exception {
        int lo = args.length > 0 ? Integer.parseInt(args[0]) : 58;
        int hi = args.length > 1 ? Integer.parseInt(args[1]) : 70;
        int bad = 0;
        for (int n = lo; n <= hi; n++) {
            Path dir = Proto.compile("p.A", program(n));
            Proto.Run run = Proto.pipeline(dir, List.of("p.A"), "javac", null);
            List<String> errs = Proto.check(run.doc, false);
            Harness.Result c = Harness.compare(dir, List.of("p.A"), run.doc, run.lifted, n, 200);
            int temps = 0;
            for (Object m : Json.l(run.doc.get("methods"))) {
                Map<String, Object> mm = Json.m(m);
                if (!mm.containsKey("refused")) {
                    for (Object l : Json.l(mm.get("locals"))) {
                        if (((String) Json.m(l).get("name")).startsWith("t")) {
                            temps++;
                        }
                    }
                }
            }
            System.out.println("negations " + n + " (depth " + (n + 1) + "): lifted " + run.lifted.size() + " temporaries " + temps + " invalid=" + errs.size() + " " + c.summary());
            errs.stream().limit(2).forEach(x -> System.out.println("   " + x));
            c.problems.forEach(x -> System.out.println("   " + x));
            if (!errs.isEmpty() || c.mismatches > 0) {
                bad++;
            }
        }
        System.out.println(bad == 0 ? "ALL OK" : bad + " not ok");
    }
}
