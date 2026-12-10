package achates.lift;

import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.TreeSet;
import java.util.stream.Stream;

/** SCRATCH, M2-T1a: the goldens of M1 on main are the test of "no valid M1 document changes" (section 0). */
final class GoldenCheck {
    public static void main(String[] args) throws Exception {
        Path root = Path.of(args[0]);
        Path goldens = root.resolve("tests/fixtures/expected/ir/javac");
        Path built = root.resolve("build/fixtures/javac");
        List<Path> files;
        try (Stream<Path> s = Files.walk(goldens)) {
            files = s.filter(p -> p.toString().endsWith(".ir.json")).sorted().toList();
        }
        int same = 0, differ = 0, invalid = 0;
        for (Path g : files) {
            String rel = goldens.relativize(g).toString().replace(".ir.json", "");
            String text = Files.readString(g);
            Map<String, Object> doc = Json.m(Json.parse(text));
            List<String> errs = Validator.validate(doc);
            if (!errs.isEmpty()) {
                invalid++;
                System.out.println("INVALID golden " + rel + ": " + errs.stream().limit(2).toList());
            }
            Set<String> ids = new TreeSet<>();
            Set<String> classes = new TreeSet<>();
            for (Object m : Json.l(doc.get("methods"))) {
                String id = (String) Json.m(m).get("id");
                ids.add(id);
                classes.add(id.substring(0, id.indexOf('#')));
            }
            Proto.Run run = Proto.pipeline(built.resolve(rel), new ArrayList<>(classes), "javac", ids);
            String got = Json.write(run.doc);
            if (got.equals(text)) {
                same++;
            } else {
                differ++;
                System.out.println("DIFFERS " + rel);
            }
        }
        System.out.println("goldens " + files.size() + ": same " + same + ", differ " + differ + ", golden invalid " + invalid);
    }
}
