package achates.cli;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertTrue;

import achates.coverage.Coverage;
import achates.diff.Unit;
import achates.fixture.FixtureSet;
import java.io.IOException;
import java.io.PrintWriter;
import java.io.StringWriter;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;
import picocli.CommandLine;

/** Fixtures that wait for a task (STATUS.md "Waiting fixtures", docs/fixture-format.md section 3.1) in every command that reads the active set. */
@Tag("fast")
class WaitingCommandTest {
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

    private static final String HEADER =
            "// achates-fixture\n// source: jvm-spec\n// feature: %s\n// compilers: javac\n// milestone: M%d\n// verdict: ACCEPT\n// evidence: diff+monitor\n%s\npackage spec;\n\n";

    private static final String BODY = "public final class %s {\n    static int add(int a, int b) { return a + b; }\n}\n";

    private void fixture(String name, int milestone) throws IOException {
        fixture(name, milestone, "");
    }

    private void fixture(String name, int milestone, String extra) throws IOException {
        Path dir = Files.createDirectories(tmp.resolve("tests/fixtures/java/spec"));
        Files.writeString(dir.resolve(name + ".java"), HEADER.formatted(name, milestone, extra) + BODY.formatted(name));
    }

    /** STATUS.md at M2 with the given "Waiting fixtures" lines and "Done this milestone" lines. */
    private void status(List<String> waiting, List<String> done) throws IOException {
        String text = "**Milestone:** M2 (plan)\n\n## M2 task list\n- M2-T2c · untrusted · builder · -\n- M2-T3b · trusted · builder-trusted · -\n\n## Tasks in progress\n<!-- none -->\n\n"
                + "## Done this milestone\n<!-- one line each -->\n" + String.join("\n", done) + "\n\n## Waiting fixtures\n<!-- the form -->\n" + String.join("\n", waiting) + "\n\n## Blockers\n- M2-T9 · x · y\n";
        Files.writeString(tmp.resolve("STATUS.md"), text);
    }

    private static final String ENTRY = "- `tests/fixtures/java/spec/` · M2-T2c, M2-T3b · architect, 2026-10-01";

    private String root() {
        return tmp.toString();
    }

    private Result lint(String... more) {
        List<String> a = new ArrayList<>(List.of("fixtures", "lint", "--root", root()));
        a.addAll(List.of(more));
        return run(a.toArray(String[]::new));
    }

    private Result build(String... more) {
        List<String> a = new ArrayList<>(List.of("fixtures", "build", "--root", root(), "--out", tmp.resolve("build/fixtures").toString()));
        a.addAll(List.of(more));
        return run(a.toArray(String[]::new));
    }

    @Test
    void aWaitingFixtureIsListedAndNothingElseReadsIt() throws IOException {
        fixture("Arith", 2);
        status(List.of(ENTRY), List.of());
        Result l = lint();
        assertEquals(0, l.exit(), l.err());
        assertTrue(l.out().contains("waiting java/spec/Arith.java::* (M2-T2c, M2-T3b)\n1 waiting part(s)"), l.out());
        assertTrue(l.out().contains("0 deferred part(s)"), l.out());

        Result b = build();
        assertEquals(0, b.exit(), b.err());
        assertTrue(b.out().contains("waiting java/spec/Arith.java::* (M2-T2c, M2-T3b)"), b.out());
        assertTrue(b.out().contains("0 built, 0 deferred part(s), 1 waiting part(s)"), b.out());
        assertFalse(Files.exists(tmp.resolve("build/fixtures/javac/java/spec/Arith")));

        String built = tmp.resolve("build/fixtures").toString();
        Result list = run("fixtures", "list", "--json", "--root", root());
        assertEquals(0, list.exit(), list.err());
        assertTrue(list.out().contains("\"active\": false"), list.out());
        assertTrue(list.out().contains("\"waiting\": [\"M2-T2c\", \"M2-T3b\"]") || list.out().contains("\"M2-T2c\""), list.out());

        Result g = run("fixtures", "golden", "--root", root(), "--built", built);
        assertEquals(0, g.exit(), g.out() + g.err());
        assertTrue(g.out().contains("golden IR: 0 document(s)"), g.out());
        Result ir = run("fixtures", "ir", "--root", root(), "--built", built, "--out", tmp.resolve("ir").toString());
        assertEquals(0, ir.exit(), ir.err());
        assertTrue(ir.out().contains("0 document(s) written"), ir.out());
        Result lean = run("fixtures", "lean", "--root", root(), "--built", built, "--out", tmp.resolve("lean-out").toString(), "--lean-dir", tmp.toString());
        assertEquals(0, lean.exit(), lean.err());
        assertTrue(lean.out().contains("0 package(s) written"), lean.out());

        // the differential: no unit, and no "not built" error for the fixture
        List<Unit> units = new ArrayList<>();
        StringWriter err = new StringWriter();
        int code = new DiffUnits(tmp, 2, tmp.resolve("build/fixtures"), List.of(), 1, 0, 1, null).fixtures(units, new ArrayList<>(), new PrintWriter(err, true));
        assertEquals(0, code, err.toString());
        assertEquals(List.of(), units);
    }

    @Test
    void coverageDoesNotCountAWaitingFixtureUntilItsTasksAreDone() throws IOException {
        fixture("Arith", 2);
        status(List.of(ENTRY), List.of());
        Files.createDirectories(tmp.resolve("plan"));
        Files.writeString(tmp.resolve("plan/coverage.toml"), "[M2]\ncompilers = [\"javac\"]\nopcodes = [\"IADD\"]\n");
        Path built = tmp.resolve("build/fixtures");
        assertEquals(0, build().exit());
        Coverage.Report r = Coverage.check(tmp, 2, false, built, tmp.resolve("plan/coverage.toml"));
        assertEquals(List.of("missing opcode IADD (javac)"), r.pending(), r.lines().toString());
        assertTrue(r.lines().stream().anyMatch(l -> l.contains("0 active judged part(s)")), r.lines().toString());

        status(List.of(ENTRY), List.of("- M2-T2c · branch x", "- M2-T3b · branch y"));
        assertEquals(0, build().exit());
        r = Coverage.check(tmp, 2, false, built, tmp.resolve("plan/coverage.toml"));
        assertEquals(List.of(), r.pending(), r.lines().toString());
        assertTrue(r.lines().stream().anyMatch(l -> l.contains("1 active judged part(s)")), r.lines().toString());

        // --with-waiting: the same before the Done lines
        status(List.of(ENTRY), List.of());
        assertEquals(0, build("--with-waiting").exit());
        r = Coverage.check(tmp, 2, false, built, tmp.resolve("plan/coverage.toml"), true);
        assertEquals(List.of(), r.pending(), r.lines().toString());
        r = Coverage.check(tmp, 2, false, built, tmp.resolve("plan/coverage.toml"), false);
        assertEquals(List.of("missing opcode IADD (javac)"), r.pending(), r.lines().toString());
    }

    @Test
    void oneTaskDoneStillWaitsBothDoneIsActive() throws IOException {
        fixture("Arith", 2);
        status(List.of(ENTRY), List.of("- M2-T2c · branch x · done"));
        Result l = lint();
        assertTrue(l.out().contains("waiting java/spec/Arith.java::* (M2-T3b)\n"), l.out());
        status(List.of(ENTRY), List.of("- M2-T2c · branch x · done", "- M2-T3b · branch y: done"));
        l = lint();
        assertEquals(0, l.exit(), l.err());
        assertFalse(l.out().contains("waiting java"), l.out());
        assertTrue(l.out().contains("0 waiting part(s)"), l.out());
        Result b = build();
        assertTrue(b.out().contains("built javac java/spec/Arith.java"), b.out());
        assertTrue(b.out().contains("1 built, 0 deferred part(s), 0 waiting part(s)"), b.out());
    }

    @Test
    void onlyAnExactDoneLineCounts() throws IOException {
        fixture("Arith", 2);
        // a review line, a line of the task list and a line in the wrong section are not Done lines
        String text = "**Milestone:** M2\n\n## M2 task list\n- M2-T2c · untrusted · builder\n- M2-T3b · untrusted · builder\n\n## Done this milestone\n- M2-T2c review · branch x (reviewer)\n- M2-T3bx · branch y\n\n## Blockers\n- M2-T3b · z\n\n## Waiting fixtures\n"
                + ENTRY + "\n";
        Files.writeString(tmp.resolve("STATUS.md"), text);
        Result l = lint();
        assertTrue(l.out().contains("waiting java/spec/Arith.java::* (M2-T2c, M2-T3b)"), l.out());
    }

    @Test
    void aTaskOfAnEarlierMilestoneIsDone() throws IOException {
        fixture("Arith", 2);
        status(List.of("- `tests/fixtures/java/spec/` · M1-T9, M2-T2c · architect"), List.of());
        Result l = lint();
        assertTrue(l.out().contains("waiting java/spec/Arith.java::* (M2-T2c)"), l.out());
        // at a later milestone every M2 task is done
        l = lint("--milestone", "M3");
        assertFalse(l.out().contains("waiting java"), l.out());
    }

    @Test
    void aFileEntryAddsToADirectoryEntry() throws IOException {
        fixture("Arith", 2);
        fixture("Other", 2);
        status(List.of(ENTRY, "- `tests/fixtures/java/spec/Arith.java` · M2-T5a · test writer"), List.of("- M2-T2c · x", "- M2-T3b · y"));
        Result l = lint();
        assertTrue(l.out().contains("waiting java/spec/Arith.java::* (M2-T5a)"), l.out());
        assertFalse(l.out().contains("waiting java/spec/Other.java"), l.out());
        assertTrue(l.out().contains("1 waiting part(s)"), l.out());
    }

    @Test
    void aDeferredPartIsDeferredNotWaiting() throws IOException {
        fixture("Arith", 2, "// method: add(II)I\n// method: other(II)I\n// milestone: M3\n");
        Path f = tmp.resolve("tests/fixtures/java/spec/Arith.java");
        Files.writeString(f, Files.readString(f).replace("}\n", "    static int other(int a, int b) { return a - b; }\n}\n"));
        status(List.of(ENTRY), List.of());
        Result l = lint();
        assertEquals(0, l.exit(), l.err());
        assertTrue(l.out().contains("deferred java/spec/Arith.java::other(II)I (M3)"), l.out());
        assertTrue(l.out().contains("waiting java/spec/Arith.java::add(II)I (M2-T2c, M2-T3b)"), l.out());
        assertTrue(l.out().contains("1 deferred part(s)") && l.out().contains("1 waiting part(s)"), l.out());
    }

    @Test
    void anEntryThatMatchesNoFixtureIsListedNotAnError() throws IOException {
        fixture("Arith", 2);
        status(List.of(ENTRY, "- `tests/fixtures/review/M2-T1a/` · M2-T2c · architect"), List.of());
        Result l = lint();
        assertEquals(0, l.exit(), l.err());
        assertTrue(l.out().contains("waiting entry matches no fixture: tests/fixtures/review/M2-T1a/"), l.out());
        assertTrue(build().out().contains("waiting entry matches no fixture: tests/fixtures/review/M2-T1a/"));
    }

    @Test
    void noSectionNothingWaits() throws IOException {
        fixture("Arith", 2);
        Files.writeString(tmp.resolve("STATUS.md"), "**Milestone:** M2\n\n## Done this milestone\n");
        Result l = lint();
        assertEquals(0, l.exit(), l.err());
        assertTrue(l.out().contains("0 waiting part(s)") && !l.out().contains("waiting java"), l.out());
        assertTrue(build().out().contains("built javac java/spec/Arith.java"));
    }

    @Test
    void withWaitingJudgesTheFixture() throws IOException {
        fixture("Arith", 2);
        status(List.of(ENTRY), List.of());
        Result b = build("--with-waiting");
        assertEquals(0, b.exit(), b.err());
        assertTrue(b.out().contains("built javac java/spec/Arith.java"), b.out());
        assertTrue(b.out().contains("0 waiting part(s)"), b.out());
        Result g = run("fixtures", "golden", "--root", root(), "--built", tmp.resolve("build/fixtures").toString(), "--with-waiting");
        assertEquals(0, g.exit(), g.out() + g.err());
        assertTrue(g.out().contains("golden IR: 1 document(s)"), g.out());
        // the differential reads the fixture too: it is not built for the plain run, so it fails the build check
        StringWriter err = new StringWriter();
        List<Unit> units = new ArrayList<>();
        int code = new DiffUnits(tmp, 2, tmp.resolve("nowhere"), List.of(), 1, 0, 1, null).withWaiting(true).fixtures(units, new ArrayList<>(), new PrintWriter(err, true));
        assertEquals(1, code);
        assertTrue(err.toString().contains("not-built"), err.toString());
        assertEquals(1, FixtureSet.load(tmp, List.of(), true).fixtures().stream().filter(f -> f.active(2)).count());
        assertEquals(0, FixtureSet.load(tmp, List.of()).fixtures().stream().filter(f -> f.active(2)).count());
    }

    // ---- the guards ----------------------------------------------------------------------------------------------

    @Test
    void aWaitingFixtureWithAGoldenIsAnError() throws IOException {
        fixture("Arith", 2);
        status(List.of(ENTRY), List.of());
        Path golden = tmp.resolve("tests/fixtures/expected/ir/javac/java/spec/Arith.ir.json");
        Files.createDirectories(golden.getParent());
        Files.writeString(golden, "{}\n");
        Result l = lint();
        assertEquals(1, l.exit(), l.out());
        assertTrue(l.err().contains("tests/fixtures/java/spec/Arith.java:0: waiting-active: it waits for M2-T2c, M2-T3b and has a golden (ir/javac/java/spec/Arith.ir.json)"), l.err());
        // the same for a Lean golden under another compiler, and a reviewer's expected/ beside the fixture is no golden
        Files.delete(golden);
        Path lean = tmp.resolve("tests/fixtures/expected/lean/ecj/java/spec/Arith/Funs.lean");
        Files.createDirectories(lean.getParent());
        Files.writeString(lean, "x\n");
        assertTrue(lint().err().contains("waiting-active"), "a Lean golden");
        Files.delete(lean);
        Path review = tmp.resolve("tests/fixtures/java/spec/expected/ir/javac/java/spec");
        Files.createDirectories(review);
        Files.writeString(review.resolve("Arith.ir.json"), "{}\n");
        assertEquals(0, lint().exit(), lint().err());
    }

    @Test
    void aPartOfAnEarlierMilestoneCannotWait() throws IOException {
        // the entry names a task of M2, so for the M1 part it is waiting-later as well (the guard of FixtureSet.guards is tested in WaitingTest)
        fixture("Arith", 1);
        status(List.of(ENTRY), List.of());
        Result l = lint();
        assertEquals(1, l.exit(), l.out());
        assertTrue(l.err().contains("tests/fixtures/java/spec/Arith.java:0: waiting-later: a part of M1 waits for M2-T2c"), l.err());
        assertTrue(build().out().contains("not building"));
    }

    @Test
    void anEntryNamingALaterTaskThanThePartIsAnError() throws IOException {
        fixture("Arith", 2);
        status(List.of("- `tests/fixtures/java/spec/Arith.java` · M2-T2c, M3-T1 · architect"), List.of());
        Result l = lint();
        assertEquals(1, l.exit(), l.out());
        assertTrue(l.err().contains("tests/fixtures/java/spec/Arith.java:0: waiting-later: "), l.err());
        assertTrue(l.err().contains("M3-T1"), l.err());
    }

    @Test
    void aBadEntryIsASyntaxErrorAtItsLine() throws IOException {
        fixture("Arith", 2);
        status(
                List.of(
                        "- `tests/fixtures/java/spec/Arith.java` M2-T2c",
                        "- `tests/fixtures/java/spec/Arith.java` · T2c",
                        "- `docs/x.md` · M2-T2c",
                        "- `tests/fixtures/java/spec/Arith.java` · M2-T2c, ",
                        "- tests/fixtures/java/spec/ · M2-T2c",
                        "- `tests/fixtures/java/spec/Arith.java` · M2-T2c · fine",
                        "not an entry, ignored",
                        ""),
                List.of());
        Result l = lint();
        assertEquals(1, l.exit(), l.out());
        String[] want = {"STATUS.md:16: waiting-syntax", "STATUS.md:17: waiting-syntax", "STATUS.md:18: waiting-syntax", "STATUS.md:19: waiting-syntax", "STATUS.md:20: waiting-syntax"};
        for (String w : want) {
            assertTrue(l.err().contains(w), w + " in " + l.err());
        }
        assertFalse(l.err().contains("STATUS.md:21"), l.err());
        assertTrue(l.out().contains("5 error(s)"), l.out());
    }
}
