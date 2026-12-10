package achates.cli;   // Reviewer step 2 (M5-mutdeep-f2) T plant: copied into frontend/cli/src/test/java/achates/cli/ for one run of tseries.sh, then removed

import static org.junit.jupiter.api.Assertions.*;

import java.nio.file.*;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

import java.io.PrintWriter;
import java.io.StringWriter;
import org.junit.jupiter.api.io.TempDir;
import picocli.CommandLine;

/** T5: a fast test that runs fixtures build in process with no --cache, on a stand-in root: the private store, scratch, no red row. */
@Tag("fast")
class PlantRv2T5Test {
    @TempDir Path tmp;
    @Test void buildsWithNoCache() throws Exception {
        Files.writeString(tmp.resolve("STATUS.md"), "**Milestone:** M1 (plan)\n");
        Path dir = Files.createDirectories(tmp.resolve("tests/fixtures/java/spec"));
        Files.writeString(dir.resolve("Sub.java"), "// achates-fixture\n// source: jvm-spec\n// feature: Arith\n// compilers: javac\n// milestone: M1\n"
                + "// verdict: ACCEPT\n// evidence: diff+monitor\n\npackage spec;\n\npublic final class Sub {\n    static int sub(int a, int b) { return a - b; }\n}\n");
        StringWriter out = new StringWriter(), err = new StringWriter();
        CommandLine cl = Main.commandLine(); cl.setOut(new PrintWriter(out, true)); cl.setErr(new PrintWriter(err, true));
        int exit = cl.execute("fixtures", "build", "--root", tmp.toString(), "--out", tmp.resolve("build/fixtures").toString());
        assertEquals(0, exit, err.toString());
        assertTrue(out.toString().contains("1 class file(s), 1 judged method(s)"), out.toString());
    }
}
