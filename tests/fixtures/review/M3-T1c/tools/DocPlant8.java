package achates.lift;

import java.nio.file.Files;
import java.nio.file.Path;
import java.util.*;

/**
 * M6-flake8 reviewer: the kit's harness on a planted copy of an expected Depth document, through {@link Judge#jvmFirst}, on the gate's
 * draw (seed 7, -Dinputs=25; since C2-T1zs each argument inside the range Depth's header states). Not run by run.sh. Compile it with the kit and Judge (as run.sh does) and run
 * {@code achates.lift.DocPlant8 Depth.java expected/javac/Depth.ir.json <plant>}, a plant of {@code none},
 * {@code middle-check-dropped}, {@code later-checks-dropped} or {@code checks-after} (the later checks after the allocation).
 */
final class DocPlant8 {
    public static void main(String[] a) throws Exception {
        String src = Files.readString(Path.of(a[0]));            // Depth.java
        String plant = a[2];
        @SuppressWarnings("unchecked") Map<String, Object> doc = (Map<String, Object>) Json.parse(Files.readString(Path.of(a[1])));
        for (Object o : Json.l(doc.get("methods"))) {
            Map<String, Object> m = Json.m(o);
            if (!((String) m.get("id")).contains("#cubeMiddle(") && !((String) m.get("id")).contains("#gridSecond(")) continue;
            List<Object> body = Json.l(m.get("body"));
            for (int i = 0; i < body.size(); i++) {
                Map<String, Object> s = Json.m(body.get(i));
                if (!"assign".equals(s.get("k")) || !"multianewarray".equals(Json.k(s.get("value")))) continue;
                int k = Json.l(Json.m(s.get("value")).get("lengths")).size();
                switch (plant) {
                    case "none" -> {}
                    case "middle-check-dropped" -> body.remove(i - k + 1);          // the check of the second count
                    case "later-checks-dropped" -> { for (int j = 1; j < k; j++) body.remove(i - k + 1); }
                    case "checks-after" -> { List<Object> cs = new ArrayList<>(body.subList(i - k + 1, i)); body.subList(i - k + 1, i).clear();
                                             body.addAll(i - k + 2, cs); }   // the later checks after the allocation (the JVM's order)
                    default -> throw new IllegalArgumentException(plant);
                }
                break;
            }
        }
        List<String> problems = new ArrayList<>();
        Path dir = Proto.compile("review.Depth", src);
        Set<String> lifted = new TreeSet<>();
        for (Object o : Json.l(doc.get("methods"))) lifted.add((String) Json.m(o).get("id"));
        // C2-T1zs: on the draw that run.sh makes since then: each argument inside the range Depth's header states (review/M3-T1a's Bounds)
        problems.addAll(Bounds.read(a[0], src, dir, List.of("review.Depth")));
        problems.addAll(Bounds.unbounded(doc, lifted));
        Harness.Result r = Harness.compare(dir, List.of("review.Depth"), Judge.jvmFirst(doc, problems), lifted, 7, Integer.getInteger("inputs", 25));
        System.out.println(plant + ": " + r.summary());
        problems.forEach(p -> System.out.println("   judge: " + p));
        r.problems.forEach(p -> System.out.println("   " + (p.length() > 200 ? p.substring(0, 200) : p)));
    }
}
