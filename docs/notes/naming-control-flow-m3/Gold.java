import java.nio.file.Files;
import java.nio.file.Path;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;
import java.util.stream.Stream;

/**
 * M3-T4a: Reemit2 against every Lean golden. For each IR golden under <expected>/ir that has a Lean package under
 * <expected>/lean, the five modules of Reemit2 must equal the package byte for byte (what the M2-T6a review's judge does,
 * without its other checks).
 *
 * usage: Gold <tests/fixtures/expected> <lean-reserved.txt>
 */
public final class Gold {
    public static void main(String[] a) throws Exception {
        Path root = Path.of(a[0]);
        Reemit2 second = new Reemit2(Path.of(a[1]));
        int ok = 0, bad = 0, skipped = 0;
        List<Path> irs;
        try (Stream<Path> st = Files.walk(root.resolve("ir"))) {
            irs = st.filter(p -> p.toString().endsWith(".ir.json")).sorted().collect(Collectors.toList());
        }
        for (Path ir : irs) {
            String rel = root.resolve("ir").relativize(ir).toString();
            rel = rel.substring(0, rel.length() - ".ir.json".length());
            Path lean = root.resolve("lean").resolve(rel);
            if (!Files.isDirectory(lean)) {
                skipped++;
                continue;
            }
            Map<String, String> out;
            try {
                out = second.emit(Spec2.m(Spec2.Json.parse(Files.readString(ir))));
            } catch (RuntimeException e) {
                System.out.println("EXC " + rel + ": " + e);
                bad++;
                continue;
            }
            boolean same = true;
            for (var e : out.entrySet()) {
                Path g = lean.resolve(e.getKey() + ".lean");
                if (!Files.isRegularFile(g) || !Files.readString(g).equals(e.getValue())) {
                    same = false;
                    System.out.println("DIFF " + rel + " " + e.getKey());
                    break;
                }
            }
            if (same) {
                ok++;
            } else {
                bad++;
            }
        }
        System.out.println("goldens same " + ok + ", different " + bad + ", skipped " + skipped);
    }
}
