package achates.cli;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;

import achates.ir.JsonTree;
import java.io.PrintWriter;
import java.io.StringWriter;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.List;
import java.util.Map;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;
import picocli.CommandLine;

/**
 * {@code achates eval-corpus} with the differential (docs/scan.md section 8): the accepted methods of a library, on the class path of its dependency, are compared
 * with their models under the monitor, in a Lean package under the run's own directory; the second run reads every result from the memo and builds nothing.
 */
@Tag("gate")
class EvalCorpusDifferentialTest {
    @TempDir Path tmp;

    private record Result(int exit, String out, String err) {}

    private static Result run(String... args) {
        StringWriter out = new StringWriter();
        StringWriter err = new StringWriter();
        CommandLine cl = Main.commandLine();
        cl.setOut(new PrintWriter(out, true));
        cl.setErr(new PrintWriter(err, true));
        int exit = cl.execute(args);
        return new Result(exit, out.toString(), err.toString());
    }

    private static JsonTree.Obj obj(JsonTree.Node n) {
        return (JsonTree.Obj) n;
    }

    private static int number(JsonTree.Obj o, String key) {
        return ((JsonTree.Int) o.members().get(key)).value().intValueExact();
    }

    @Test
    void theAcceptedMethodsOfALibraryPassTheDifferentialAndASecondRunReadsThemFromTheMemo() throws Exception {
        Path jars = Files.createDirectories(tmp.resolve("jars"));
        Path dep = CorpusTestJars.compiledJar(jars, "dep-1.jar", Map.of("q/B.java", """
                package q;
                public class B {
                    public static int twice(int x) { return x + x; }
                    public static int mix(int x, int y) { return (x << 3) ^ (y >>> 2) ^ twice(x); }
                }
                """));
        Path lib = CorpusTestJars.compiledJar(jars, "lib-1.jar", Map.of("p/A.java", """
                package p;
                public class A {
                    public static int add(int a, int b) { return a + b; }
                    public static int viaB(int a, int b) { return q.B.mix(a, b); }
                    public static long widen(int a) { return ((long) a) * 3L; }
                    public static double d(double a) { return a * 2.0; }
                }
                """), dep);
        Path toml = tmp.resolve("libs.toml");
        Files.writeString(toml, CorpusTestJars.libsToml("lib", lib, "dep", dep));
        Path repo = FixturesCommand.findRoot(Path.of("").toAbsolutePath());
        List<String> args = List.of("eval-corpus", "--libs", toml.toString(), "--profile", "smoke", "--report", tmp.resolve("r1/report.md").toString(),
                "--scan-dir", tmp.resolve("r1/scan").toString(), "--out", tmp.resolve("lean").toString(), "--cache", tmp.resolve("cache").toString(), "--root", repo.toString());
        Result first = run(args.toArray(String[]::new));
        assertEquals(0, first.exit(), first.out() + first.err());

        JsonTree.Obj lib1 = obj(((JsonTree.Arr) obj(JsonTree.parse(Files.readAllBytes(tmp.resolve("r1/report.json")))).members().get("libraries")).items().get(0));
        JsonTree.Obj diff = obj(lib1.members().get("differential"));
        JsonTree.Obj results = obj(diff.members().get("results"));
        int accepted = number(obj(lib1.members().get("scan")), "accepted");
        assertTrue(accepted >= 3, "add, viaB and widen are accepted: " + accepted);
        assertEquals(accepted - number(diff, "static_initializers_not_compared"), number(results, "pass"), first.out() + first.err());
        assertEquals(0, number(results, "mismatch") + number(results, "violation") + number(results, "timeout") + number(results, "failure"));
        assertEquals(0, number(diff, "memoized"));
        assertTrue(Files.isDirectory(tmp.resolve("lean/lib/c0000")), "the package is under the run's own directory");
        assertTrue(Files.isRegularFile(tmp.resolve("lean/lib/c0000/Funs.lean")));

        List<String> again = new java.util.ArrayList<>(args);
        again.set(again.indexOf("--report") + 1, tmp.resolve("r2/report.md").toString());
        again.set(again.indexOf("--scan-dir") + 1, tmp.resolve("r2/scan").toString());
        Result second = run(again.toArray(String[]::new));
        assertEquals(0, second.exit(), second.out() + second.err());
        JsonTree.Obj lib2 = obj(((JsonTree.Arr) obj(JsonTree.parse(Files.readAllBytes(tmp.resolve("r2/report.json")))).members().get("libraries")).items().get(0));
        JsonTree.Obj diff2 = obj(lib2.members().get("differential"));
        assertEquals(number(obj(diff2.members().get("results")), "pass"), number(diff2, "memoized"), "every result is read from the memo");
        assertEquals(0, number(obj(lib2.members().get("times_ms")), "lean_builds"), "and no package is built");
    }

    /**
     * M7-T7: a library method whose array count is a parameter is compared on the inputs its {@code [[library.bounds]]} entry allows, and a method whose object
     * parameter's class has neither a {@code gen(int)} hook nor a no-argument constructor is compared on objects allocated without a constructor. Without the
     * bound, {@code make(Integer.MAX_VALUE)} is a JVM out-of-memory the model cannot match (M7-T3's three mismatches); without the option, {@code sum} and
     * {@code bump} are {@code NoSuchMethodException} failures (M7-T3's 106).
     */
    @Test
    void aBoundedArrayCountAndAnObjectWithoutAConstructorPassTheDifferential() throws Exception {
        Path jars = Files.createDirectories(tmp.resolve("jars"));
        Path lib = CorpusTestJars.compiledJar(jars, "lib-1.jar", Map.of("p/Bare.java", """
                package p;
                public final class Bare {
                    public int x;
                    public int[] data;
                    public Bare(int x) { this.x = x; this.data = new int[] {x, x + 1}; }
                }
                """, "p/A.java", """
                package p;
                public class A {
                    public static int[] make(int n) { return new int[n]; }
                    public static int sum(Bare b) { return b.x + b.data[0]; }
                    public static int bump(Bare b, int d) { b.x += d; return b.x; }
                }
                """));
        Path toml = tmp.resolve("libs.toml");
        Files.writeString(toml, CorpusTestJars.libsToml("lib", lib, null, null) + "\n[[library.bounds]]\nmethod = \"p.A#make(I)[I\"\nbound = \"#0 in -65536..65536\"\n");
        Path repo = FixturesCommand.findRoot(Path.of("").toAbsolutePath());
        List<String> args = List.of("eval-corpus", "--libs", toml.toString(), "--profile", "smoke", "--report", tmp.resolve("r/report.md").toString(),
                "--scan-dir", tmp.resolve("r/scan").toString(), "--out", tmp.resolve("lean").toString(), "--cache", tmp.resolve("cache").toString(), "--root", repo.toString());
        Result r = run(args.toArray(String[]::new));
        assertEquals(0, r.exit(), r.out() + r.err());
        JsonTree.Obj lib1 = obj(((JsonTree.Arr) obj(JsonTree.parse(Files.readAllBytes(tmp.resolve("r/report.json")))).members().get("libraries")).items().get(0));
        JsonTree.Obj diff = obj(lib1.members().get("differential"));
        JsonTree.Obj results = obj(diff.members().get("results"));
        int compared = number(obj(lib1.members().get("scan")), "accepted") - number(diff, "static_initializers_not_compared");
        assertTrue(compared >= 3, "make, sum and bump are accepted, and the constructors with them: " + compared);
        assertEquals(compared, number(results, "pass"), r.out() + r.err());
        assertEquals(0, number(results, "mismatch") + number(results, "violation") + number(results, "timeout") + number(results, "failure"));
        JsonTree.Arr bounds = (JsonTree.Arr) diff.members().get("bounds");
        assertEquals(1, bounds.items().size());
        assertEquals("p.A#make(I)[I", ((JsonTree.Str) obj(bounds.items().get(0)).members().get("method")).value());
        String md = Files.readString(tmp.resolve("r/report.md"));
        assertTrue(md.contains("- `p.A#make(I)[I`: `#0 in -65536..65536`"), md);
    }
}
