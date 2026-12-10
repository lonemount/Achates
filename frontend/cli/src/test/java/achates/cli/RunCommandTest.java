package achates.cli;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;

import java.io.IOException;
import java.io.PrintWriter;
import java.io.StringWriter;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.List;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;
import picocli.CommandLine;

/**
 * {@code achates run} on a stand-in for the generated executable: a script that follows the registry protocol of docs/naming.md.
 * Includes subprocess timeout and termination checks.
 */
@Tag("fast")
@Tag("gate")
class RunCommandTest {
    @TempDir Path tmp;

    private record Result(int exit, String out, String err) {}

    private static final String V = "{\"v\":\"achates-value/0.1\",";
    private static final String METHOD = "ex.Q#q(II)I";

    /** Lists {@code ex.Q#q(II)I}; answers {@code ok 1} to every line, hangs on a line whose first argument is 13, dies on one whose is 14. */
    private Path exe() throws IOException {
        Path f = tmp.resolve("main");
        Files.writeString(f, """
                #!/usr/bin/env bash
                if [ "$1" = "--list" ]; then echo 'ex.Q#q(II)I'; exit 0; fi
                [ "$1" = 'ex.Q#q(II)I' ] || { echo "unknown method: $1" >&2; exit 2; }
                while IFS= read -r l; do
                  case "$l" in
                    *'"args":[13,'*) exec sleep infinity;;
                    *'"args":[14,'*) exit 3;;
                  esac
                  echo '{"v":"achates-value/0.1","ok":1,"post":[]}'
                done
                """);
        assertTrue(f.toFile().setExecutable(true));
        return f;
    }

    private Result run(String... args) {
        StringWriter out = new StringWriter();
        StringWriter err = new StringWriter();
        CommandLine cl = Main.commandLine();
        cl.setOut(new PrintWriter(out, true));
        cl.setErr(new PrintWriter(err, true));
        String[] all = new String[args.length + 1];
        all[0] = "run";
        System.arraycopy(args, 0, all, 1, args.length);
        int exit = cl.execute(all);
        return new Result(exit, out.toString(), err.toString());
    }

    private Path inputs(String... lines) throws IOException {
        Path f = tmp.resolve("in.ndjson");
        Files.writeString(f, lines.length == 0 ? "" : String.join("\n", lines) + "\n");
        return f;
    }

    private static String in(String a, String b) {
        return V + "\"args\":[" + a + "," + b + "]}";
    }

    @Test
    void oneOutcomeLinePerInputLineInOrder() throws IOException {
        Result r = run("--lean-exe", exe().toString(), "--method", METHOD, "--inputs", inputs(in("1", "2"), in("3", "4"), in("5", "0")).toString());
        assertEquals(0, r.exit, r.err);
        assertEquals((V + "\"ok\":1,\"post\":[]}\n").repeat(3), r.out);
    }

    @Test
    void aCallThatTimesOutDoesNotHideTheOutcomesAfterIt() throws IOException {
        Result r = run("--lean-exe", exe().toString(), "--method", METHOD, "--timeout", "300",
                "--inputs", inputs(in("1", "2"), in("13", "0"), in("3", "4"), in("14", "1"), in("5", "6")).toString());
        assertEquals(0, r.exit, r.err);
        String ok = V + "\"ok\":1,\"post\":[]}";
        assertEquals(List.of(ok, V + "\"timeout\":true}", ok, V + "\"fail\":\"crash\"}", ok), List.of(r.out.split("\n")));
        assertTrue(r.err.contains("1 call(s) timed out, 1 crashed"), r.err);
    }

    @Test
    void manyTimeoutsStillGiveEveryCallItsOwnOutcome() throws IOException {
        String[] lines = new String[12];
        for (int i = 0; i < lines.length; i++) {
            lines[i] = i % 2 == 0 ? in("13", "0") : in("1", "1");
        }
        Result r = run("--lean-exe", exe().toString(), "--method", METHOD, "--timeout", "100", "--inputs", inputs(lines).toString());
        assertEquals(0, r.exit, r.err);
        String[] out = r.out.split("\n");
        assertEquals(12, out.length);
        for (int i = 0; i < out.length; i++) {
            assertEquals(i % 2 == 0 ? V + "\"timeout\":true}" : V + "\"ok\":1,\"post\":[]}", out[i], "line " + (i + 1));
        }
    }

    @Test
    void aLineThatIsNotAnInputOfTheMethodRunsNothing() throws IOException {
        Result r = run("--lean-exe", exe().toString(), "--method", METHOD, "--inputs", inputs(in("1", "2"), V + "\"args\":[1]}").toString());
        assertEquals(1, r.exit);
        assertEquals("", r.out);
        assertTrue(r.err.contains("line 2") && r.err.contains("arity"), r.err);
    }

    @Test
    void anExecutableThatDoesNotModelTheMethodIsAUsageError() throws IOException {
        Result r = run("--lean-exe", exe().toString(), "--method", "ex.Q#other(II)I", "--inputs", inputs(in("1", "2")).toString());
        assertEquals(2, r.exit);
        assertEquals("", r.out);
        assertTrue(r.err.contains("does not model ex.Q#other(II)I"), r.err);
        Result missing = run("--lean-exe", tmp.resolve("nope").toString(), "--method", METHOD, "--inputs", inputs(in("1", "2")).toString());
        assertEquals(2, missing.exit);
        assertEquals(2, run("--lean-exe", exe().toString(), "--method", "not-an-id", "--inputs", inputs().toString()).exit);
    }

    @Test
    void anEmptyInputFileGivesNoOutput() throws IOException {
        Result r = run("--lean-exe", exe().toString(), "--method", METHOD, "--inputs", inputs().toString());
        assertEquals(0, r.exit, r.err);
        assertEquals("", r.out);
    }
}
