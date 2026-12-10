package achates.cli;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;

import java.io.IOException;
import java.io.PrintWriter;
import java.io.StringWriter;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.List;
import java.util.stream.Stream;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;
import picocli.CommandLine;

@Tag("fast")
class GenCommandTest {
    @TempDir Path tmp;

    private record Result(int exit, String out, String err) {}

    private Result run(String... args) {
        StringWriter out = new StringWriter();
        StringWriter err = new StringWriter();
        CommandLine cl = Main.commandLine();
        cl.setOut(new PrintWriter(out, true));
        cl.setErr(new PrintWriter(err, true));
        // --root keeps the memo cache of the test inside the temporary directory
        List<String> all = new java.util.ArrayList<>(List.of("gen", "--root", tmp.toString()));
        all.addAll(List.of(args));
        int exit = cl.execute(all.toArray(String[]::new));
        return new Result(exit, out.toString(), err.toString());
    }

    private static String dump(Path dir) throws IOException {
        StringBuilder sb = new StringBuilder();
        try (Stream<Path> s = Files.walk(dir)) {
            for (Path p : s.filter(Files::isRegularFile).sorted().toList()) {
                sb.append(dir.relativize(p)).append('\n').append(Files.readString(p));
            }
        }
        return sb.toString();
    }

    @Test
    void theSameSeedGivesTheSameFiles() throws IOException {
        Result a = run("--seed", "1", "--count", "50", "--lang", "java", "--out", tmp.resolve("g1").toString());
        Result b = run("--seed", "1", "--count", "50", "--lang", "java", "--out", tmp.resolve("g2").toString());
        assertEquals(0, a.exit(), a.err());
        assertEquals(0, b.exit(), b.err());
        assertTrue(a.out().matches("(?s).*50 programs, \\d{3} methods.*"), a.out()); // features m2 is the default: four entry methods and helpers
        assertTrue(a.out().contains("histogram: no zero bins"), a.out());
        assertTrue(b.out().contains("(memoized)"), b.out());
        assertEquals(dump(tmp.resolve("g1")), dump(tmp.resolve("g2")));
        assertTrue(Files.isRegularFile(tmp.resolve("g1/histogram.json")));
        assertTrue(Files.isRegularFile(tmp.resolve("g1/src/gen/G0049.java")));
    }

    @Test
    void featuresM1IsStillThereAndHasThreeMethodsAProgram() throws IOException {
        Result a = run("--seed", "1", "--count", "50", "--features", "m1", "--out", tmp.resolve("m1").toString());
        assertEquals(0, a.exit(), a.err());
        assertTrue(a.out().contains("50 programs, 150 methods"), a.out());
        assertTrue(Files.readString(tmp.resolve("m1/gen-manifest.json")).contains("\"features\": \"m1\""));
        Result bad = run("--seed", "1", "--count", "2", "--features", "m7", "--out", tmp.resolve("m7").toString());
        assertEquals(2, bad.exit());
    }

    @Test
    void m5StrictWritesBothLanguagesAndCompleteBins() throws IOException {
        Path dir = tmp.resolve("m5");
        Result result = run("--seed", "20261009", "--count", "50", "--lang", "both", "--features", "m5", "--strict", "--out", dir.toString());
        assertEquals(0, result.exit(), result.out() + result.err());
        assertTrue(result.out().contains("histogram: no zero bins"), result.out());
        assertTrue(Files.isRegularFile(dir.resolve("src/gen/G0049.java")));
        assertTrue(Files.isRegularFile(dir.resolve("src/gen/G0049.kt")));
        assertTrue(Files.readString(dir.resolve("gen-manifest.json")).contains("\"features\": \"m5\""));
    }

    @Test
    void nearMissRequiresM4AndUnknownLanguagesAreRefused() {
        Result l = run("--seed", "1", "--count", "2", "--lang", "scala", "--out", tmp.resolve("l").toString());
        assertEquals(2, l.exit());
        assertTrue(l.err().contains("java, kotlin or both"), l.err());
        Result n = run("--seed", "1", "--count", "2", "--near-miss", "--out", tmp.resolve("n").toString());
        assertEquals(2, n.exit());
        assertTrue(n.err().contains("from M4"), n.err());
        assertTrue(Files.notExists(tmp.resolve("l")) && Files.notExists(tmp.resolve("n")));
    }

    @Test
    void m4NearMissWritesValidSourcesAndIntendedCodes() throws IOException {
        Path dir = tmp.resolve("near");
        Result result = run("--seed", "1", "--count", "11", "--features", "m4", "--near-miss", "--out", dir.toString());
        assertEquals(0, result.exit(), result.err());
        String manifest = Files.readString(dir.resolve("gen-manifest.json"));
        assertTrue(manifest.contains("\"near_misses\""));
        assertTrue(manifest.contains("\"code\": \"UNSUPPORTED_TYPE\""));
        try (var parser = new com.fasterxml.jackson.core.JsonFactory().createParser(manifest)) {
            while (parser.nextToken() != null) { /* require a complete JSON document */ }
        }
        assertTrue(Files.exists(dir.resolve("valid/src/gen/G0000.java")));
    }

    @Test
    void bothWritesTheJavaAndTheKotlinTwinAndKotlinAloneOnlyTheLatter() throws IOException {
        Result a = run("--seed", "1", "--count", "50", "--lang", "both", "--strict", "--out", tmp.resolve("k1").toString());
        assertEquals(0, a.exit(), a.out() + a.err());
        Result b = run("--seed", "1", "--count", "50", "--lang", "both", "--out", tmp.resolve("k2").toString());
        assertEquals(0, b.exit(), b.err());
        assertEquals(dump(tmp.resolve("k1")), dump(tmp.resolve("k2")));
        assertTrue(Files.isRegularFile(tmp.resolve("k1/src/gen/G0049.java")) && Files.isRegularFile(tmp.resolve("k1/src/gen/G0049.kt")));
        assertTrue(Files.isRegularFile(tmp.resolve("k1/histogram-kotlin.json")));
        Result j = run("--seed", "1", "--count", "50", "--lang", "java", "--out", tmp.resolve("j").toString());
        assertEquals(0, j.exit(), j.err());
        assertTrue(Files.notExists(tmp.resolve("j/histogram-kotlin.json")));
        try (Stream<Path> s = Files.walk(tmp.resolve("j"))) {
            assertTrue(s.noneMatch(p -> p.toString().endsWith(".kt")));
        }
        Result k = run("--seed", "1", "--count", "50", "--lang", "kotlin", "--strict", "--out", tmp.resolve("k").toString());
        assertEquals(0, k.exit(), k.out() + k.err());
        try (Stream<Path> s = Files.walk(tmp.resolve("k"))) {
            assertTrue(s.noneMatch(p -> p.toString().endsWith(".java")));
        }
        assertTrue(Files.readString(tmp.resolve("k/gen-manifest.json")).contains("\"lang\": \"kotlin\""));
    }

    @Test
    void strictFailsOnAZeroBin() {
        Result few = run("--seed", "1", "--count", "2", "--strict", "--out", tmp.resolve("few").toString());
        assertEquals(3, few.exit());
        assertTrue(few.out().contains("zero bins"), few.out());
        Result enough = run("--seed", "1", "--count", "40", "--strict", "--out", tmp.resolve("enough").toString());
        assertEquals(0, enough.exit(), enough.out());
    }
}
