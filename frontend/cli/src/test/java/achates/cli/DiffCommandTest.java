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

/** The options of {@code achates diff}. The run itself, with Lean, is the gate's step "diff --profile quick, fixtures + generated". */
@Tag("fast")
class DiffCommandTest {
    @TempDir Path tmp;

    private record Result(int exit, String out, String err) {}

    private Result run(String... args) {
        StringWriter out = new StringWriter();
        StringWriter err = new StringWriter();
        CommandLine cl = Main.commandLine();
        cl.setOut(new PrintWriter(out, true));
        cl.setErr(new PrintWriter(err, true));
        String[] all = new String[args.length + 5];
        all[0] = "diff";
        all[1] = "--root";
        all[2] = tmp.toString();
        all[3] = "--milestone";
        all[4] = "M1";
        System.arraycopy(args, 0, all, 5, args.length);
        int exit = cl.execute(all);
        return new Result(exit, out.toString(), err.toString());
    }

    private void leanDir() throws IOException {
        Files.createDirectories(tmp.resolve("lean"));
        Files.writeString(tmp.resolve("lean/lean-toolchain"), "leanprover/lean4:v4.0.0\n");
    }

    @Test
    void anUnknownProfileOrAMissingLibraryIsAUsageError() throws IOException {
        Result noMethod = run();
        assertEquals(2, noMethod.exit);
        assertTrue(noMethod.err.contains("--method is required unless --sem"), noMethod.err);
        assertTrue(!Files.exists(tmp.resolve("build/gen")), noMethod.err);
        Result noLean = run("--method", "all");
        assertEquals(2, noLean.exit);
        assertTrue(noLean.err.contains("no lean/lean-toolchain"), noLean.err);
        leanDir();
        Result profile = run("--method", "all", "--profile", "thorough");
        assertEquals(2, profile.exit);
        assertTrue(profile.err.contains("unknown profile"), profile.err);
        assertEquals(2, run("--method", "all", "--generated", "-1").exit);
    }

    @Test
    void aMethodNoFixtureOrGeneratedProgramHasIsAUsageError() throws IOException {
        leanDir();
        Result r = run("--method", "ex.Q#q(II)I", "--no-fixtures", "--generated", "0");
        assertEquals(2, r.exit, r.err);
        assertTrue(r.err.contains("no judged ACCEPT method or generated method has the id ex.Q#q(II)I"), r.err);
    }

    @Test
    void withNothingToCompareTheRunSaysSoAndPasses() throws IOException {
        leanDir();
        Result r = run("--method", "all", "--no-fixtures", "--generated", "0");
        assertEquals(0, r.exit, r.err);
        assertTrue(r.out.contains("no judged ACCEPT method to compare"), r.out);
        Result sem = run("--sem", "--no-fixtures");
        assertEquals(0, sem.exit, sem.err);
        assertTrue(sem.out.contains("no judged ACCEPT method to compare"), sem.out);
    }

    @Test
    void aGeneratedMethodDoesNotLoadOrBuildUnrelatedFixtures() throws IOException {
        leanDir();
        Path fixtures = Files.createDirectories(tmp.resolve("tests/fixtures/java/spec"));
        Files.writeString(fixtures.resolve("Bad.java"), "// achates-fixture\n// invalid: header\nclass Bad {}\n");
        Result r = run("--method", "gen.G0001#f()I", "--generated", "1");
        assertEquals(2, r.exit, r.err);
        assertTrue(r.err.contains("no judged ACCEPT method or generated method"), r.err);
        assertTrue(!Files.exists(tmp.resolve("build/fixtures")));
    }
}
