package achates.lift;

import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;

/** SCRATCH, M2-T1a: runs every example of docs/ir-spec.md section 11 through the prototype pipeline. */
final class SpecCheck {
    static Map<String, String> blocks(List<String> lines, String marker, String fence) {
        Map<String, String> out = new LinkedHashMap<>();
        for (int i = 0; i < lines.size(); i++) {
            String l = lines.get(i);
            if (l.startsWith(marker) && l.endsWith(" -->")) {
                String name = l.substring(marker.length(), l.length() - 4);
                StringBuilder sb = new StringBuilder();
                int j = i + 2;
                while (!lines.get(j).startsWith("```")) {
                    sb.append(lines.get(j)).append('\n');
                    j++;
                }
                out.put(name, sb.toString());
            }
        }
        return out;
    }

    public static void main(String[] args) throws Exception {
        List<String> lines = Files.readAllLines(Path.of(args[0]));
        Map<String, String> sources = blocks(lines, "<!-- source: ", "java");
        Map<String, String> examples = blocks(lines, "<!-- example: valid/", "json");
        boolean m2only = args.length > 1 && args[1].equals("m2");
        int bad = 0;
        for (var e : examples.entrySet()) {
            String name = e.getKey();
            boolean isM2 = name.startsWith("m2-");
            if (m2only != isM2) {
                continue;
            }
            String src = sources.get(name);
            if (src == null) {
                System.out.println("NO SOURCE " + name);
                continue;
            }
            if (src.startsWith(".class")) {
                System.out.println("listing  " + name + " (assembler: checked by AsmCases)");
                continue;
            }
            Path dir = Proto.compile("p.A", src);
            Proto.Run run = Proto.pipeline(dir, List.of("p.A"), "javac", null);
            String got = Json.write(run.doc);
            List<String> errs = Proto.check(run.doc, false);
            Proto.Compare c = Proto.compare(dir, List.of("p.A"), run.doc, run.lifted, 7, 300);
            boolean same = got.equals(e.getValue());
            System.out.println((same ? "same     " : "DIFFERS  ") + name + "  valid=" + errs.isEmpty() + " runs=" + c.runs + " skipped=" + c.skipped + " mismatches=" + c.mismatches
                    + " nesting=" + Json.nesting(run.doc));
            if (!errs.isEmpty()) {
                errs.forEach(x -> System.out.println("   " + x));
            }
            if (!same && !isM2 && args.length > 2) {
                Files.writeString(Path.of("/tmp/m2spec/got-" + name + ".json"), got);
                Files.writeString(Path.of("/tmp/m2spec/want-" + name + ".json"), e.getValue());
            }
            if (!same || !errs.isEmpty() || c.mismatches > 0) {
                bad++;
            }
            c.problems.forEach(x -> System.out.println("   " + x));
        }
        System.out.println(bad == 0 ? "ALL OK" : bad + " not ok");
    }
}
