package achates.cli;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;

import java.io.IOException;
import java.io.PrintWriter;
import java.io.StringWriter;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;
import picocli.CommandLine;

/** {@code achates adapt} on a stand-in checkout and a stand-in repository root (the pin is read from its {@code versions.toml}). */
class AdaptCommandTest {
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

    private void write(String rel, String content) throws IOException {
        Path p = tmp.resolve(rel);
        Files.createDirectories(p.getParent());
        Files.writeString(p, content, StandardCharsets.UTF_8);
    }

    private void tree() throws IOException {
        write("repo/versions.toml", "[sv_benchmarks]\nurl = \"https://example.org/svb\"\ncommit = \"" + "c".repeat(40) + "\"\nsets = \"jbmc-regression\"\n");
        try (var in = AdaptCommandTest.class.getResourceAsStream("/spdx/text/MIT.txt")) {
            write("up/java/jbmc-regression/LICENSE", new String(in.readAllBytes(), StandardCharsets.UTF_8));
        }
        write("up/java/jbmc-regression/Task1/Main.java",
                "import org.sosy_lab.sv_benchmarks.Verifier;\npublic class Main {\n  public static void main(String[] args) {\n    int x = Verifier.nondetInt();\n    assert x != 3;\n  }\n}\n");
    }

    @Test
    void adaptsTheSetsOfThePinAndWritesTheSummary() throws IOException {
        tree();
        Result r = run("adapt", "--root", tmp.resolve("repo").toString(), "--upstream", tmp.resolve("up").toString(), "--no-pin-check", "--out", tmp.resolve("out").toString());
        assertEquals(0, r.exit(), r.err() + r.out());
        assertTrue(r.out().contains("adapted jbmc-regression/Task1 -> jbmc-regression/Task1 (1 parameter(s), 1 assert(s))"), r.out());
        assertTrue(r.out().contains("adapt: 1 adapted, 0 skipped"), r.out());
        assertTrue(Files.isRegularFile(tmp.resolve("out/jbmc-regression/Task1/Task1.java")));
        assertTrue(Files.isRegularFile(tmp.resolve("out/jbmc-regression/Task1/SOURCE.md")));
        assertTrue(Files.isRegularFile(tmp.resolve("out/SKIPPED.md")));
    }

    @Test
    void aCheckoutThatIsNotAtThePinIsRefusedWithExit2() throws IOException {
        tree();
        Result r = run("adapt", "--root", tmp.resolve("repo").toString(), "--upstream", tmp.resolve("up").toString(), "--out", tmp.resolve("out").toString());
        assertEquals(2, r.exit(), r.out());
        assertTrue(r.err().contains("achates adapt:"), r.err());
        assertTrue(!Files.exists(tmp.resolve("out/SKIPPED.md")));
    }

    @Test
    void aSetOfTheCommandLineReplacesTheSetsOfThePin() throws IOException {
        tree();
        Result r = run("adapt", "--root", tmp.resolve("repo").toString(), "--upstream", tmp.resolve("up").toString(), "--no-pin-check", "--set", "nope",
                "--out", tmp.resolve("out").toString());
        assertEquals(2, r.exit());
        assertTrue(r.err().contains("java/nope"), r.err());
    }
}
