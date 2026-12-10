package achates.cli;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;

import java.io.IOException;
import java.io.PrintWriter;
import java.io.StringWriter;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.List;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;
import picocli.CommandLine;

/** {@code achates affected} and the {@code --affected} options of {@code diff}, {@code conformance} and {@code fixtures golden}, on a scratch repository. */
@Tag("fast")
class AffectedCommandTest {
    @TempDir Path tmp;

    private record Result(int exit, String out, String err) {}

    private Result run(String command, String... args) {
        StringWriter out = new StringWriter();
        StringWriter err = new StringWriter();
        CommandLine cl = Main.commandLine();
        cl.setOut(new PrintWriter(out, true));
        cl.setErr(new PrintWriter(err, true));
        boolean milestone = !command.equals("conformance");
        String[] all = new String[args.length + (milestone ? 5 : 3)];
        all[0] = command;
        all[1] = "--root";
        all[2] = tmp.toString();
        if (milestone) {
            all[3] = "--milestone";
            all[4] = "M1";
        }
        System.arraycopy(args, 0, all, milestone ? 5 : 3, args.length);
        int exit = cl.execute(all);
        return new Result(exit, out.toString(), err.toString());
    }

    private void git(String... args) throws IOException, InterruptedException {
        List<String> command = new java.util.ArrayList<>(List.of("git"));
        command.addAll(List.of(args));
        ProcessBuilder pb = new ProcessBuilder(command).directory(tmp.toFile()).redirectErrorStream(true);
        pb.environment().keySet().removeIf(k -> k.startsWith("GIT_"));   // set by a hook: this is another repository
        Process p = pb.start();
        String out = new String(p.getInputStream().readAllBytes());
        if (p.waitFor() != 0) {
            throw new IOException(String.join(" ", command) + ": " + out);
        }
    }

    @BeforeEach
    void repository() throws IOException, InterruptedException {
        Files.writeString(tmp.resolve("versions.toml"), "");
        Files.createDirectories(tmp.resolve("lean/AchatesExec"));
        Files.writeString(tmp.resolve("lean/lean-toolchain"), "leanprover/lean4:v4.0.0\n");
        Files.writeString(tmp.resolve("lean/AchatesExec.lean"), "import AchatesExec.A\n");
        Files.writeString(tmp.resolve("lean/AchatesExec/A.lean"), "def f := 1\n");
        git("init", "-q", ".");
        git("config", "user.email", "t@example.org");
        git("config", "user.name", "t");
        git("config", "commit.gpgsign", "false");
        git("add", "-A");
        git("commit", "-q", "-m", "base");
    }

    @Test
    void runtimeKeyPrintsTheKeyOfTheWholeRuntimeAndNothingElse() throws IOException {
        Result first = run("affected", "--runtime-key");
        assertEquals(0, first.exit, first.err);
        assertTrue(first.out.matches("[0-9a-f]{64}\n"), first.out);
        assertEquals(achates.verify.RuntimeKey.of(tmp.resolve("lean")), first.out.strip(), "the one function");
        Files.writeString(tmp.resolve("lean/AchatesExec/A.lean"), "def f := 2\n");
        String second = run("affected", "--runtime-key").out;
        assertTrue(!first.out.equals(second), "a change to the runtime moves it");
        Files.writeString(tmp.resolve("lean/Conformance.lean"), "def runner := 1\n");
        assertEquals(second, run("affected", "--runtime-key").out, "a file outside the runtime does not");
        Path other = Files.createDirectories(tmp.resolve("other-lean/AchatesExec"));
        Files.writeString(other.resolve("A.lean"), "def f := 2\n");
        Result elsewhere = run("affected", "--runtime-key", "--lean-dir", other.getParent().toString());
        assertEquals(0, elsewhere.exit, elsewhere.err);
        assertEquals(achates.verify.RuntimeKey.of(other.getParent()), elsewhere.out.strip());
    }

    @Test
    void aCleanTreeListsNothing() {
        for (String what : List.of("operations", "methods", "units", "tv-units", "modules", "files")) {
            Result r = run("affected", "--list", what);
            assertEquals(0, r.exit, r.err);
            assertEquals("", r.out, what);
        }
        Result text = run("affected");
        assertEquals(0, text.exit, text.err);
        assertTrue(text.out.contains("0 changed file(s)"), text.out);
        assertTrue(text.out.contains("operations (conformance --ops): none"), text.out);
        assertTrue(text.out.contains("value vectors: no"), text.out);
    }

    @Test
    void aChangedToolchainPinListsEveryOperation() throws IOException {
        Files.writeString(tmp.resolve("lean/lean-toolchain"), "leanprover/lean4:v4.1.0\n");
        Result r = run("affected", "--list", "operations");
        assertEquals(0, r.exit, r.err);
        assertTrue(r.out.lines().count() >= 36, r.out);
        assertTrue(r.out.lines().anyMatch("iadd"::equals), r.out);
        assertEquals("lean/lean-toolchain", run("affected", "--list", "files").out.strip());
    }

    @Test
    void aRevisionThatIsNoCommitAndAnUnknownListAreUsageErrors() {
        Result r = run("affected", "--since", "no-such-rev");
        assertEquals(2, r.exit);
        assertTrue(r.err.contains("not a commit"), r.err);
        assertEquals(2, run("affected", "--list", "everything").exit);
    }

    @Test
    void theOptionsOfTheOtherCommandsRunNothingWhenNothingChanged() {
        Result diff = run("diff", "--method", "all", "--affected");
        assertEquals(0, diff.exit, diff.err);
        assertTrue(diff.out.contains("nothing affected since HEAD"), diff.out);
        Result conformance = run("conformance", "--ops", "all", "--affected");
        assertEquals(0, conformance.exit, conformance.err);
        assertTrue(conformance.out.contains("0 of " + (achates.conformance.Ops.all().size() + 1) + " operation(s)"), conformance.out);
    }

    @Test
    void goldenAffectedRunsNothingWhenNothingChanged() {
        StringWriter out = new StringWriter();
        CommandLine cl = Main.commandLine();
        cl.setOut(new PrintWriter(out, true));
        cl.setErr(new PrintWriter(new StringWriter(), true));
        int exit = cl.execute("fixtures", "golden", "--root", tmp.toString(), "--milestone", "M1", "--affected");
        assertEquals(0, exit);
        assertTrue(out.toString().contains("golden --affected since HEAD: 0 of 0 fixture(s)"), out.toString());
    }

    @Test
    void goldenAffectedAcceptsARelativeRootWithAnExistingFixture() throws IOException, InterruptedException {
        Path source = Files.createDirectories(tmp.resolve("tests/fixtures/java/spec")).resolve("Add.java");
        Files.writeString(source, """
                // achates-fixture
                // source: jvm-spec
                // feature: Arith
                // compilers: javac
                // milestone: M1
                // verdict: ACCEPT
                // evidence: diff+monitor

                package spec;
                public final class Add { static int add(int a, int b) { return a + b; } }
                """);
        git("add", "-A");
        git("commit", "-q", "-m", "fixture");
        StringWriter out = new StringWriter();
        StringWriter err = new StringWriter();
        CommandLine cl = Main.commandLine();
        cl.setOut(new PrintWriter(out, true));
        cl.setErr(new PrintWriter(err, true));
        String relativeRoot = Path.of("").toAbsolutePath().relativize(tmp).toString();
        int exit = cl.execute("fixtures", "golden", "--root", relativeRoot, "--milestone", "M1", "--affected");
        assertEquals(0, exit, err.toString());
        assertTrue(out.toString().contains("golden --affected since HEAD: 0 of 1 fixture(s)"), out.toString());
    }

    @Test
    void conformanceAffectedNamesWhatItRuns() throws IOException {
        Files.writeString(tmp.resolve("lean/lean-toolchain"), "leanprover/lean4:v4.1.0\n");
        Result bad = run("conformance", "--ops", "iadd", "--affected", "--since", "no-such-rev");
        assertEquals(2, bad.exit);
        assertTrue(bad.err.contains("--affected"), bad.err);
    }

    @Test
    void anAffectedDiffNeedsTheBuiltFixtures() throws IOException {
        Files.writeString(tmp.resolve("lean/lean-toolchain"), "leanprover/lean4:v4.1.0\n");
        Result r = run("diff", "--method", "all", "--affected", "--no-fixtures", "--generated", "0");
        assertEquals(0, r.exit, r.err);
        assertTrue(r.out.contains("diff --affected since HEAD: 0 of 0 method(s) in 0 unit(s)") || r.out.contains("nothing affected"), r.out);
    }
}
