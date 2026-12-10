import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/**
 * Reviewer's live judge (M2-S1): the M1-S1 judge ({@link Goldens#one}) applied to what the tool writes today for a fixture
 * that has no golden yet, under one compiler. For each fixture:
 * <ol>
 *   <li>the fixture is compiled alone with the compiler (ECJ or javac, {@link Relift#compile}), and its entries are the
 *       header's selectors or the primary class's methods ({@link Relift#entries});</li>
 *   <li>{@code achates extract --compiler <c>} lifts them and {@code achates check} writes the manifest and {@code achates lean --manifest} emits the package (M3-T3c);</li>
 *   <li>{@link Goldens#one} judges that document and those modules as it judges a golden: the spec's document byte for
 *       byte ({@link Relift}), canonical, valid and in agreement with the JVM on the compiler's own class files (Canon), and
 *       the text docs/naming.md gives (Reemit).</li>
 * </ol>
 * Once triage writes the goldens (M2-T6a), the gate's golden step and the M1-S1 judge cover the same fixtures.
 *
 * <pre>java Live &lt;repo root&gt; &lt;tmp dir&gt; &lt;lean-reserved.txt&gt; &lt;bin/achates&gt; &lt;compiler&gt; &lt;fixture path&gt;...</pre>
 */
public class Live {
    public static void main(String[] a) throws Exception {
        Path root = Path.of(a[0]).toAbsolutePath(), tmp = Path.of(a[1]).toAbsolutePath();
        Path achates = Path.of(a[3]).toAbsolutePath();
        String compiler = a[4];
        System.setProperty("goldens.compiler", compiler);   // read by Goldens at its initialization
        Relift.compiler = compiler;
        Reemit reemit = new Reemit(Path.of(a[2]));
        int judged = 0;
        for (int i = 5; i < a.length; i++) {
            Path java = Path.of(a[i]).toAbsolutePath();
            String rel = root.resolve("tests/fixtures").relativize(java).toString();
            String stem = rel.substring(0, rel.length() - 5);
            Path dir = tmp.resolve(compiler + "_" + stem.replace('/', '_'));
            judged++;
            try { one(java, rel, stem, dir, achates, compiler, reemit); }
            catch (Exception | Error e) { Goldens.fail(rel + " (" + compiler + "): " + e); }
        }
        System.out.println(judged + " fixtures judged live under " + compiler + ", " + Goldens.fails + " failures");
        System.exit(Goldens.fails == 0 ? 0 : 1);
    }

    static void one(Path java, String rel, String stem, Path dir, Path achates, String compiler, Reemit reemit) throws Exception {
        String src = Files.readString(java, StandardCharsets.UTF_8);
        List<String> selectors = new ArrayList<>();
        for (String l : src.split("\n")) {
            if (!l.startsWith("//")) break;
            Matcher m = Pattern.compile("^// method:\\s*(\\S+)\\s*$").matcher(l);
            if (m.matches()) selectors.add(m.group(1));
        }
        Matcher pm = Pattern.compile("(?m)^package\\s+([\\w.]+)\\s*;").matcher(src);
        String pkg = pm.find() ? pm.group(1).replace('.', '/') + "/" : "";
        String name = java.getFileName().toString().replace(".java", "");
        Path classes = dir.resolve("classes");
        Map<String, byte[]> compiled = Relift.compile(java, classes);
        List<String> ids = Relift.entries(compiled, pkg + name, selectors);

        Path ir = dir.resolve("live.ir.json"), pkgDir = dir.resolve("pkg");
        List<String> cmd = new ArrayList<>(List.of(achates.toString(), "extract", "--compiler", compiler, "--classpath", classes.toString(), "--out", ir.toString()));
        for (String id : ids) cmd.add("--entry=" + id);
        run(cmd, dir.resolve("extract.txt"), rel + " (" + compiler + "): achates extract");
        // M3-T3c: the checker runs between extract and lean, and lean takes only the manifest of the document it is given
        Path manifest = dir.resolve("live.manifest.json");
        run(List.of(achates.toString(), "check", ir.toString(), "--out", manifest.toString()), dir.resolve("check.txt"), rel + " (" + compiler + "): achates check");
        run(List.of(achates.toString(), "lean", "--manifest", manifest.toString(), "--out", pkgDir.toString(), ir.toString()), dir.resolve("lean.txt"), rel + " (" + compiler + "): achates lean");
        Goldens.one(java, rel + " (" + compiler + ", live)", ir, pkgDir, dir.resolve("judge"), reemit);
    }

    static void run(List<String> cmd, Path log, String what) throws Exception {
        Process p = new ProcessBuilder(cmd).redirectErrorStream(true).redirectOutput(log.toFile()).start();
        int rc = p.waitFor();
        if (rc != 0) throw new IllegalStateException(what + " exited " + rc + ":\n" + Files.readString(log, StandardCharsets.UTF_8));
    }
}
