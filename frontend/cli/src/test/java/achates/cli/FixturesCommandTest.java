package achates.cli;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;

import java.io.IOException;
import java.io.PrintWriter;
import java.io.StringWriter;
import java.nio.file.Files;
import java.nio.file.Path;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;
import picocli.CommandLine;

@Tag("fast")
class FixturesCommandTest {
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

    private static final String FIXTURE =
            "// achates-fixture\n// source: jvm-spec\n// feature: Arith\n// compilers: javac\n// milestone: M%d\n"
                    + "// verdict: ACCEPT\n// evidence: diff+monitor\n\npackage spec;\n\npublic final class Arith {\n    static int add(int a, int b) { return a + b; }\n}\n";

    private Path root(int milestone) throws IOException {
        Files.writeString(tmp.resolve("STATUS.md"), "**Milestone:** M1 (plan)\n");
        Path dir = Files.createDirectories(tmp.resolve("tests/fixtures/java/spec"));
        Files.writeString(dir.resolve("Arith.java"), FIXTURE.formatted(milestone));
        return tmp;
    }

    @Test
    void lintOfAnEmptyTreeIsGreen() throws IOException {
        Files.writeString(tmp.resolve("STATUS.md"), "**Milestone:** M1\n");
        Result r = run("fixtures", "lint", "--root", tmp.toString());
        assertEquals(0, r.exit(), r.err());
        assertTrue(r.out().contains("0 fixture file(s), 0 valid, 0 error(s), milestone M1"), r.out());
    }

    @Test
    void lintPrintsFileLineRuleAndExitsOne() throws IOException {
        root(1);
        Files.writeString(tmp.resolve("tests/fixtures/java/spec/Arith.java"), FIXTURE.formatted(1).replace("ACCEPT", "MAYBE"));
        Result r = run("fixtures", "lint", "--root", tmp.toString());
        assertEquals(1, r.exit());
        assertTrue(r.err().contains("tests/fixtures/java/spec/Arith.java:6: bad-verdict: "), r.err());
    }

    @Test
    void lintListsDeferredParts() throws IOException {
        root(3);
        Result r = run("fixtures", "lint", "--root", tmp.toString());
        assertEquals(0, r.exit(), r.err());
        assertTrue(r.out().contains("deferred java/spec/Arith.java::* (M3)\n1 deferred part(s)"), r.out());
        r = run("fixtures", "lint", "--root", tmp.toString(), "--milestone", "M3");
        assertTrue(r.out().contains("0 deferred part(s)"), r.out());
        assertEquals(2, run("fixtures", "lint", "--root", tmp.toString(), "--milestone", "three").exit());
    }

    @Test
    void buildThenList() throws IOException {
        root(1);
        Path out = tmp.resolve("build/fixtures");
        Result b = run("fixtures", "build", "--root", tmp.toString(), "--out", out.toString());
        assertEquals(0, b.exit(), b.err());
        assertTrue(b.out().contains("built javac java/spec/Arith.java: 1 class file(s), 1 judged method(s)"), b.out());
        assertTrue(Files.isRegularFile(out.resolve("javac/java/spec/Arith/spec/Arith.class")));
        Result l = run("fixtures", "list", "--json", "--root", tmp.toString());
        assertEquals(0, l.exit(), l.err());
        assertTrue(l.out().contains("\"id\": \"spec.Arith#add(II)I\""), l.out());
    }

    @Test
    void dumpWritesTheDocumentTheManifestAndTheModulesOfAFixture() throws Exception {
        root(1);
        Path built = tmp.resolve("build/fixtures");
        assertEquals(0, run("fixtures", "build", "--root", tmp.toString(), "--out", built.toString()).exit());
        Path out = tmp.resolve("dump");
        Result d = run("fixtures", "dump", "--root", tmp.toString(), "--built", built.toString(), "--out", out.toString(), "--generated", "3", "--gen-chunk", "2");
        assertEquals(0, d.exit(), d.err());
        // the modules are the ones the emitter writes for the dumped document, each as the emitter wrote it
        assertTrue(Files.isRegularFile(out.resolve("javac/java/spec/Arith.ir.json")));
        achates.emit.Emitted emitted = EmittedPackage.of(out.resolve("javac/java/spec/Arith.ir.json"));
        assertTrue(d.out().contains("1 document(s), 1 manifest(s), " + emitted.files().size() + " module(s), 0 error(s) written to "), d.out());
        assertTrue(Files.isRegularFile(out.resolve("javac/java/spec/Arith.manifest.json")));
        assertTrue(Files.isRegularFile(out.resolve("javac/java/spec/Arith/Funs.lean")));
        for (var module : emitted.files().entrySet()) {
            assertEquals(module.getValue(), Files.readString(out.resolve("javac/java/spec/Arith/" + module.getKey())), module.getKey());
        }
        Path again = tmp.resolve("dump2");
        assertEquals(0, run("fixtures", "dump", "--root", tmp.toString(), "--built", built.toString(), "--out", again.toString(), "--generated", "3", "--gen-chunk", "2").exit());
        assertEquals(Files.readString(out.resolve("javac/java/spec/Arith.ir.json")), Files.readString(again.resolve("javac/java/spec/Arith.ir.json")));
    }

    @Test
    void dumpWritesAnErrorFileForAFixtureThatFailsAndExitsZero() throws IOException {
        root(1);
        Path out = tmp.resolve("dump");
        Result d = run("fixtures", "dump", "--root", tmp.toString(), "--built", tmp.resolve("nothing-built").toString(), "--out", out.toString(), "--generated", "3", "--gen-chunk", "2");
        assertEquals(0, d.exit(), d.err());
        assertTrue(d.out().contains("0 document(s), 0 manifest(s), 0 module(s), 1 error(s) written to "), d.out());
        String error = Files.readString(out.resolve("javac/java/spec/Arith.error"));
        assertTrue(error.startsWith("not-built: javac: no build output"), error);
    }

    @Test
    void dumpStopsOnAHeaderError() throws IOException {
        root(1);
        Files.writeString(tmp.resolve("tests/fixtures/java/spec/Arith.java"), FIXTURE.formatted(1).replace("ACCEPT", "MAYBE"));
        Result d = run("fixtures", "dump", "--root", tmp.toString(), "--out", tmp.resolve("o").toString());
        assertEquals(1, d.exit());
        assertTrue(d.err().contains("bad-verdict"), d.err());
    }

    @Test
    void buildStopsOnAHeaderError() throws IOException {
        root(1);
        Files.writeString(tmp.resolve("tests/fixtures/java/spec/Arith.java"), FIXTURE.formatted(1).replace("ACCEPT", "MAYBE"));
        Result b = run("fixtures", "build", "--root", tmp.toString(), "--out", tmp.resolve("o").toString());
        assertEquals(1, b.exit());
        assertTrue(b.out().contains("not building"), b.out());
    }
}
