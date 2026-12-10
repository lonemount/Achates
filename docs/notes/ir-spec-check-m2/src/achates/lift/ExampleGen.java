package achates.lift;

import java.nio.file.Files;
import java.nio.file.Path;
import java.util.List;

/** SCRATCH, M2-T1a: documents of the M2 examples from their Java sources. */
final class ExampleGen {
    public static void main(String[] args) throws Exception {
        for (String name : args) {
            String src = Files.readString(Path.of(System.getProperty("ach.ex", "/tmp/m2spec/ex") + "/" + name + ".java"));
            Path dir = Proto.compile("p.A", src);
            Proto.Run run = Proto.pipeline(dir, List.of("p.A"), "javac", null);
            String text = Json.write(run.doc);
            Files.writeString(Path.of(System.getProperty("ach.ex", "/tmp/m2spec/ex") + "/" + name + ".json"), text);
            List<String> errs = Proto.check(run.doc, false);
            Proto.Compare c = Proto.compare(dir, List.of("p.A"), run.doc, run.lifted, 11, 400);
            System.out.println(name + ": " + text.lines().count() + " lines, lifted " + run.lifted.size() + ", invalid=" + errs + ", runs=" + c.runs + " skipped=" + c.skipped + " mismatches=" + c.mismatches + " nesting=" + Json.nesting(run.doc));
            c.problems.forEach(System.out::println);
        }
    }
}
