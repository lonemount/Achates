package achates.cli;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;

import java.io.PrintWriter;
import java.io.StringWriter;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import picocli.CommandLine;

@Tag("fast")
class VersionTest {
    private record Result(int exit, String out) {}

    private static Result run(String... args) {
        StringWriter out = new StringWriter();
        CommandLine cl = Main.commandLine();
        cl.setOut(new PrintWriter(out, true));
        int exit = cl.execute(args);
        return new Result(exit, out.toString());
    }

    @Test
    void versionPrintsNameAndProjectVersion() {
        Result r = run("--version");
        assertEquals(0, r.exit());
        assertEquals("achates " + AchatesCommand.projectVersion() + System.lineSeparator(), r.out());
        assertTrue(r.out().matches("achates \\d+\\.\\d+\\.\\d+\\R"), r.out());
    }

    @Test
    void helpWorks() {
        Result r = run("--help");
        assertEquals(0, r.exit());
        assertTrue(r.out().contains("Usage: achates"), r.out());
    }
}
