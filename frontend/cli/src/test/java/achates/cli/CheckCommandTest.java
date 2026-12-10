package achates.cli;

import static org.junit.jupiter.api.Assertions.assertArrayEquals;
import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertTrue;

import java.io.IOException;
import java.io.PrintWriter;
import java.io.StringWriter;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;
import picocli.CommandLine;

/** {@code achates check} (M3-T3c): the manifest it writes, its exit codes, and that it is the checker's bytes. */
@Tag("fast")
class CheckCommandTest {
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

    private static final String SOURCE =
            "package p;\n"
                    + "public class A {\n"
                    + "  public static int add(int a, int b) { return a + b; }\n"
                    + "  public static int twice(int a) { return add(a, a); }\n"
                    + "  public static double d(double a) { return a * 2.0; }\n"
                    + "}\n";

    /** Compiles {@code p.A} and extracts its three methods to {@code ir.json}. */
    private Path ir() throws IOException {
        Path src = tmp.resolve("src/p/A.java");
        Files.createDirectories(src.getParent());
        Files.writeString(src, SOURCE);
        Path classes = tmp.resolve("classes");
        Files.createDirectories(classes);
        assertEquals(0, javax.tools.ToolProvider.getSystemJavaCompiler().run(null, null, null, "-g", "--release", "21", "-d", classes.toString(), src.toString()));
        Path json = tmp.resolve("ir.json");
        Result r = run("extract", "--compiler", "javac", "--classpath", classes.toString(), "--entry", "p.A#add(II)I", "--entry", "p.A#twice(I)I", "--entry", "p.A#d(D)D",
                "--out", json.toString());
        assertEquals(0, r.exit(), r.err());
        return json;
    }

    @Test
    void writesTheManifestOfTheCheckerForTheBytesItWasGiven() throws Exception {
        Path ir = ir();
        Path m = tmp.resolve("sub/m.json");
        Result r = run("check", ir.toString(), "--out", m.toString());
        assertEquals(0, r.exit(), r.err());
        byte[] want = achates.own.OwnChecker.check(Files.readAllBytes(ir)).manifestBytes();
        assertArrayEquals(want, Files.readAllBytes(m), "the checker's bytes, and the directory is made");
        String text = Files.readString(m);
        assertTrue(text.contains("\"schema\": \"achates-manifest/0.1\""), text);
        assertTrue(text.contains("\"ir_sha256\": \"" + Manifests.sha256(Files.readAllBytes(ir)) + "\""), text);
        assertTrue(text.contains("\"status\": \"ACCEPTED\"") && text.contains("\"status\": \"REJECTED\""), text);
        assertTrue(r.out().contains("3 method(s), 2 accepted, 1 rejected"), r.out());
    }

    @Test
    void twoRunsWriteTheSameBytes() throws IOException {
        Path ir = ir();
        assertEquals(0, run("check", ir.toString(), "--out", tmp.resolve("a.json").toString()).exit());
        assertEquals(0, run("check", ir.toString(), "--out", tmp.resolve("b.json").toString()).exit());
        assertArrayEquals(Files.readAllBytes(tmp.resolve("a.json")), Files.readAllBytes(tmp.resolve("b.json")));
    }

    @Test
    void aRejectedMethodIsAnEntryAndNotAFailure() throws IOException {
        Path ir = ir();
        Result r = run("check", ir.toString(), "--out", tmp.resolve("m.json").toString());
        assertEquals(0, r.exit(), r.err());
        String text = Files.readString(tmp.resolve("m.json"));
        int d = text.indexOf("\"id\": \"p.A#d(D)D\"");
        assertTrue(d >= 0 && text.indexOf("\"status\": \"REJECTED\"", d) > d, text);
        assertTrue(text.contains("\"FLOAT\""), "the lifter's reason is copied: " + text);
    }

    @Test
    void anInvalidDocumentIsExitOneWithItsErrorsAndNoManifest() throws IOException {
        Path bad = tmp.resolve("bad.json");
        Files.writeString(bad, "{\"version\":\"achates-ir/9\"}", StandardCharsets.UTF_8);
        Result r = run("check", bad.toString(), "--out", tmp.resolve("m.json").toString());
        assertEquals(1, r.exit());
        assertTrue(r.err().contains("bad.json") && r.err().contains("no manifest is written"), r.err());
        assertFalse(Files.exists(tmp.resolve("m.json")));
    }

    @Test
    void anUnreadableDocumentIsExitTwo() {
        Result r = run("check", tmp.resolve("nowhere.json").toString(), "--out", tmp.resolve("m.json").toString());
        assertEquals(2, r.exit());
        assertTrue(r.err().contains("cannot read"), r.err());
    }

    @Test
    void noOutIsAUsageError() throws IOException {
        Result r = run("check", ir().toString());
        assertEquals(2, r.exit());
        assertTrue(r.err().contains("--out"), r.err());
    }
}
