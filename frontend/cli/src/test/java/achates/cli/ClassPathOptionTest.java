package achates.cli;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertTrue;

import java.io.PrintWriter;
import java.io.StringWriter;
import java.nio.file.Path;
import java.util.List;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import picocli.CommandLine;

@Tag("fast")
class ClassPathOptionTest {
    @Test
    void refusesAFirstEmptyElement() {
        refuses(":right", 1);
    }

    @Test
    void refusesAMiddleEmptyElement() {
        refuses("left::right", 2);
    }

    @Test
    void refusesALastEmptyElement() {
        refuses("left:", 2);
    }

    @Test
    void refusesTwoSeparatorsAlone() {
        refuses("::", 1);
    }

    @Test
    void joinsSeparatedAndRepeatedValuesInOrder() {
        assertEquals(List.of(Path.of("a"), Path.of("b"), Path.of("c")), ClassPathOption.parse(List.of("a:b", "c"), "--classpath", ":"));
    }

    @Test
    void everyClassPathOptionExitsTwoWithoutAStackTrace() {
        String[][] commands = {
            {"extract", "--compiler", "javac", "--classpath", ":right", "--entry", "p.A#f()V", "--out", "out.json"},
            {"scan", "--compiler", "javac", "--classpath", "left::right", "--all"},
            {"jvm-run", "--classpath", "left:", "--method", "p.A#f()V", "--inputs", "in.ndjson"},
            {"counterexample", "--class-path", "::", "--method", "p.A#f()V"}
        };
        int[] positions = {1, 2, 2, 1};
        for (int i = 0; i < commands.length; i++) {
            StringWriter out = new StringWriter();
            StringWriter err = new StringWriter();
            CommandLine cli = Main.commandLine();
            cli.setOut(new PrintWriter(out, true));
            cli.setErr(new PrintWriter(err, true));
            assertEquals(2, cli.execute(commands[i]), String.join(" ", commands[i]));
            assertTrue(err.toString().contains("empty class-path element at position " + positions[i] + " (positions are 1-based)"), err.toString());
            assertFalse(err.toString().contains("\tat "), err.toString());
            assertEquals("", out.toString());
        }
    }

    private static void refuses(String value, int position) {
        IllegalArgumentException error =
                assertThrows(IllegalArgumentException.class, () -> ClassPathOption.parse(List.of(value), "--classpath", ":"));
        assertEquals("--classpath has an empty class-path element at position " + position + " (positions are 1-based)", error.getMessage());
    }
}
