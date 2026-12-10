package achates.lift;

import java.nio.file.Path;
import java.util.List;
import java.util.Map;
import java.util.TreeMap;

/**
 * SCRATCH, M3-T1a: RunArr &lt;seed0&gt; &lt;programs&gt; &lt;methods&gt; [limit]: random array programs (GenArr), compiled with javac or (COMPILER=ecj) ECJ, lifted,
 * validated, and run against the JVM by the interpreter of section 4 (Harness). Prints the counts, the refusal reasons and the first problems.
 */
final class RunArr {
    public static void main(String[] a) throws Exception {
        long seed0 = Long.parseLong(a[0]);
        int programs = Integer.parseInt(a[1]);
        int methods = Integer.parseInt(a[2]);
        int limit = a.length > 3 ? Integer.parseInt(a[3]) : 120;
        String compiler = System.getenv("COMPILER") != null ? System.getenv("COMPILER") : "javac";
        int skipped = 0, lifted = 0, refused = 0, failures = 0, invalid = 0, nesting = 0;
        Harness.Result total = new Harness.Result();
        Map<String, Integer> reasons = new TreeMap<>();
        for (int k = 0; k < programs; k++) {
            long seed = seed0 + k;
            String src = new GenArr(seed).program(methods);
            Path dir;
            try {
                dir = compiler.equals("ecj") ? Ecj.compile("p.A", src) : Proto.compile("p.A", src);
            } catch (java.io.IOException e) {
                skipped++;
                if (System.getenv("SHOWSKIP") != null) {
                    System.out.println("seed " + seed + " does not compile: " + e.getMessage().lines().limit(6).toList());
                }
                continue;
            }
            try {
                Proto.Run run = Proto.pipeline(dir, List.of("p.A"), compiler, null);
                lifted += run.lifted.size();
                for (Object m : Json.l(run.doc.get("methods"))) {
                    Map<String, Object> mm = Json.m(m);
                    if (mm.containsKey("refused")) {
                        refused++;
                        for (Object r : Json.l(mm.get("refused"))) {
                            Map<String, Object> rr = Json.m(r);
                            reasons.merge(rr.get("code") + ":" + rr.get("detail"), 1, Integer::sum);
                        }
                    }
                }
                List<String> errs = Proto.check(run.doc, false);
                nesting = Math.max(nesting, Json.nesting(run.doc));
                if (!errs.isEmpty()) {
                    invalid++;
                    if (invalid <= 3) {
                        System.out.println("seed " + seed + " INVALID " + errs.stream().limit(4).toList());
                    }
                }
                Harness.Result c = Harness.compare(dir, List.of("p.A"), run.doc, run.lifted, seed, limit);
                total.runs += c.runs;
                total.skipped += c.skipped;
                total.skippedDiverge += c.skippedDiverge;
                total.skippedJvm += c.skippedJvm;
                total.mismatches += c.mismatches;
                total.nullRuns += c.nullRuns;
                total.aliasRuns += c.aliasRuns;
                total.returned += c.returned;
                total.threw += c.threw;
                total.arrayResults += c.arrayResults;
                total.voidResults += c.voidResults;
                if (c.mismatches > 0 && total.problems.size() < 5) {
                    for (String p : c.problems) {
                        total.problems.add("seed " + seed + " " + p);
                    }
                }
            } catch (Throwable t) {
                failures++;
                if (failures <= 3) {
                    System.out.println("seed " + seed + ": " + t);
                    t.printStackTrace(System.out);
                }
            }
        }
        System.out.println("programs " + programs + " skipped(compile) " + skipped + " lifted " + lifted + " refused " + refused + " invalid " + invalid + " failures " + failures
                + " maxNesting " + nesting);
        System.out.println(total.summary());
        total.problems.forEach(System.out::println);
        reasons.forEach((k, v) -> System.out.println("  " + v + " " + k));
    }
}
