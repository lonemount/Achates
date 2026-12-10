package achates.cli;

import static org.junit.jupiter.api.Assertions.assertArrayEquals;
import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;

import achates.ir.IrLeanWriter;
import achates.ir.IrReader;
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

@Tag("fast")
class ValidateIrCommandTest {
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

    private static final String ADD =
            "{\"schema\":\"achates-ir/0.1\",\"methods\":[{\"id\":\"p.A#add(II)I\",\"compiler\":\"javac\","
                    + "\"params\":[{\"name\":\"a\",\"type\":\"I\",\"nullable\":false,\"unsigned\":false},"
                    + "{\"name\":\"b\",\"type\":\"I\",\"nullable\":false,\"unsigned\":false}],"
                    + "\"ret\":{\"type\":\"I\",\"nullable\":false,\"unsigned\":false},\"locals\":[],"
                    + "\"body\":[{\"k\":\"return\",\"value\":{\"k\":\"binop\",\"op\":\"iadd\","
                    + "\"left\":{\"k\":\"load\",\"place\":{\"k\":\"local\",\"name\":\"a\"}},"
                    + "\"right\":{\"k\":\"load\",\"place\":{\"k\":\"local\",\"name\":\"b\"}}},\"line\":3}]}]}";

    @Test
    void aValidDocumentExitsZero() throws IOException {
        Path f = tmp.resolve("ok.json");
        Files.writeString(f, ADD);
        Result r = run("validate-ir", f.toString());
        assertEquals(0, r.exit(), r.err());
        assertEquals(f + ": valid, 1 method(s), 0 refused" + System.lineSeparator(), r.out());
        assertEquals("", r.err());
    }

    @Test
    void leanTermIsExactlyTheDirectWritersTextForAFixtureIr() throws Exception {
        Path f = Path.of(System.getProperty("achates.lean.dir"))
                .getParent()
                .resolve("tests/fixtures/expected/ir/javac/java/spec/Arith.ir.json");
        byte[] bytes = Files.readAllBytes(f);
        byte[] expected = IrLeanWriter.text(IrReader.read(bytes), Manifests.sha256(bytes))
                .getBytes(StandardCharsets.UTF_8);

        Result r = run("validate-ir", "--lean-term", f.toString());

        assertEquals(0, r.exit(), r.err());
        assertEquals("", r.err());
        assertArrayEquals(expected, r.out().getBytes(StandardCharsets.UTF_8));
    }

    @Test
    void projectionPrintsTheCanonicalExecutableDocumentAlone() throws IOException {
        Path f = tmp.resolve("projection.json");
        Files.writeString(f, ADD);
        Result r = run("validate-ir", "--projection", f.toString());
        assertEquals(0, r.exit(), r.err());
        assertEquals("", r.err());
        assertTrue(r.out().startsWith("{\n  \"schema\": \"achates-ir/0.1\",\n  \"methods\": ["), r.out());
        assertTrue(r.out().contains("\"id\": \"p.A#add(II)I\""), r.out());
        assertTrue(!r.out().contains("\"compiler\"") && !r.out().contains("\"line\""), r.out());
        assertTrue(!r.out().contains("valid, "), r.out());
    }

    @Test
    void anInvalidDocumentListsEveryErrorAndExitsOne() throws IOException {
        Path f = tmp.resolve("bad.json");
        Files.writeString(f, ADD.replace("\"op\":\"iadd\"", "\"op\":\"ladd\"").replace("\"javac\"", "\"gcc\""));
        Result r = run("validate-ir", f.toString());
        assertEquals(1, r.exit());
        assertTrue(r.err().contains("V-CMP-1 p.A#add(II)I /methods/0/compiler: "), r.err());
        assertTrue(r.err().contains("V-TYPE-1 p.A#add(II)I /methods/0/body/0/value/left: "), r.err());
        assertTrue(r.err().contains("4 error(s)"), r.err());
        assertEquals("", r.out());
    }

    @Test
    void leanTermWritesNothingWhenTheValidatorRefuses() throws IOException {
        Path f = tmp.resolve("bad-lean-term.json");
        Files.writeString(f, ADD.replace("\"op\":\"iadd\"", "\"op\":\"ladd\""));

        Result r = run("validate-ir", "--lean-term", f.toString());

        assertEquals(1, r.exit());
        assertTrue(r.err().contains("V-TYPE-1 p.A#add(II)I /methods/0/body/0/value/left: "), r.err());
        assertEquals("", r.out());
    }

    @Test
    void aTextNestedTooDeepIsV_SYN_4AndExitsOne() throws IOException {
        Path f = tmp.resolve("deep.json");
        Files.writeString(f, "[".repeat(100_000));
        Result r = run("validate-ir", f.toString());
        assertEquals(1, r.exit());
        assertTrue(r.err().contains("V-SYN-4 - (root): "), r.err());
        assertTrue(r.err().contains("1 error(s)"), r.err());
    }

    @Test
    void textThatIsNotJsonExitsOne() throws IOException {
        Path f = tmp.resolve("junk.json");
        Files.writeString(f, "{\"schema\":");
        Result r = run("validate-ir", f.toString());
        assertEquals(1, r.exit());
        assertTrue(r.err().contains("V-SYN-1 - (root): "), r.err());
    }

    @Test
    void aMissingFileExitsTwo() {
        Result r = run("validate-ir", tmp.resolve("nope.json").toString());
        assertEquals(2, r.exit());
        assertTrue(r.err().contains("cannot read"), r.err());
    }

    /** {@code abs} of M2: an {@code if} and two returns. */
    private static final String ABS =
            "{\"schema\":\"achates-ir/0.1\",\"methods\":[{\"id\":\"p.A#abs(I)I\",\"compiler\":\"javac\","
                    + "\"params\":[{\"name\":\"x\",\"type\":\"I\",\"nullable\":false,\"unsigned\":false}],"
                    + "\"ret\":{\"type\":\"I\",\"nullable\":false,\"unsigned\":false},\"locals\":[],\"body\":["
                    + "{\"k\":\"if\",\"cond\":{\"k\":\"cmp\",\"op\":\"icmplt\",\"left\":{\"k\":\"load\",\"place\":{\"k\":\"local\",\"name\":\"x\"}},"
                    + "\"right\":{\"k\":\"const\",\"type\":\"I\",\"value\":\"0\"}},\"then\":[{\"k\":\"return\",\"value\":{\"k\":\"unop\",\"op\":\"ineg\","
                    + "\"arg\":{\"k\":\"load\",\"place\":{\"k\":\"local\",\"name\":\"x\"}}}}],\"else\":[]},"
                    + "{\"k\":\"return\",\"value\":{\"k\":\"load\",\"place\":{\"k\":\"local\",\"name\":\"x\"}}}]}]}";

    @Test
    void aDocumentWithControlFlowIsValid() throws IOException {
        Path f = tmp.resolve("abs.json");
        Files.writeString(f, ABS);
        Result r = run("validate-ir", f.toString());
        assertEquals(0, r.exit(), r.err());
        assertTrue(r.out().contains("valid, 1 method(s), 0 refused"), r.out());
    }

    @Test
    void theRulesOfM2AreReported() throws IOException {
        Path f = tmp.resolve("bad2.json");
        // the cond is not a comparison, and the last return is dropped: the body can complete
        Files.writeString(f, ABS.replace("\"icmplt\"", "\"icmpxx\"").replace(",{\"k\":\"return\",\"value\":{\"k\":\"load\",\"place\":{\"k\":\"local\",\"name\":\"x\"}}}]}]}", "]}]}"));
        Result r = run("validate-ir", f.toString());
        assertEquals(1, r.exit());
        assertTrue(r.err().contains("V-COND-1 p.A#abs(I)I /methods/0/body/0/cond/op: "), r.err());
        assertTrue(r.err().contains("V-BODY-1 p.A#abs(I)I /methods/0/body: "), r.err());
    }
}
