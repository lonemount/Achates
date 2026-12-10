package achates.cli;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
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

/**
 * {@code achates evidence}: the options, the results under {@code tests/fixtures/expected/evidence} and the exit codes. The fixtures here are all rejects with
 * evidence {@code none}, except an ACCEPT header contradicted by its manifest; no Lean run is needed. The judging itself is {@link EvidenceJudgeTest}'s.
 */
@Tag("fast")
class EvidenceCommandTest {
    @TempDir Path tmp;

    @Test void mutationRecordsAreSeparateAndLeaveJudgedResultsAndStandardOutputUnchanged() throws IOException {
        String[] common = repo(3, "FLOAT");
        Result plain = evidence(common, "--all");
        Result rows = evidence(common, "--all", "--mutation-rows");
        assertEquals(plain.exit(), rows.exit());
        assertEquals(plain.out(), rows.out().lines().filter(l -> !l.startsWith("mutation-close\t"))
                .collect(java.util.stream.Collectors.joining("\n", "", "\n")));
        assertTrue(rows.out().endsWith("mutation-close\tevidence\tpass\t0\t1\t1\t0\t0\t\n"), rows.out());
        // A passing `none` judgment is an MC7 unit without either kind of cacheable result.
        assertFalse(Files.exists(tmp.resolve("cache/diff")));
        assertFalse(Files.exists(tmp.resolve("cache/evidence")));
        assertEquals(1, rows.err().lines().filter(l -> l.startsWith("mutation-judged\t")).count());
        assertEquals(1, rows.err().lines().filter(l -> l.startsWith("mutation-progress\tjudged\t")).count());
        assertEquals(1, rows.err().lines().filter(l -> l.startsWith("mutation-unit\tevidence\t") && l.endsWith("\tpass\t")).count());
        assertFalse(rows.err().contains("mutation-hit\t"), "none judges with no result");
        assertEquals(plain.err(), rows.err().lines().filter(l -> !l.startsWith("mutation-"))
                .collect(java.util.stream.Collectors.joining("\n", "", plain.err().isEmpty() ? "" : "\n")));
    }

    @Test void closingCountsArtifactFailuresAsHarnessUnitsBesidePassingMethods() throws IOException {
        String[] good = repo(3, "FLOAT");
        assertEquals(0, evidence(good, "--all", "--update").exit());
        Files.writeString(tmp.resolve(RESULT), "stale bytes\n");
        Result artifact = evidence(good, "--all", "--mutation-rows");
        assertEquals(1, artifact.exit());
        assertTrue(artifact.out().endsWith("mutation-close\tevidence\terror\t1\t2\t1\t0\t1\t\n"), artifact.out());
        assertEquals(1, artifact.err().lines().filter(l -> l.startsWith("mutation-unit\tevidence\tartifact|")).count());
        Files.delete(tmp.resolve(RESULT));
        // An older-milestone result missing outright is a failed artifact too.
        Files.writeString(tmp.resolve("STATUS.md"), "**Milestone:** M4 (plan)\n");
        Result missing = evidence(good, "--all", "--mutation-rows");
        assertEquals(1, missing.exit());
        assertTrue(missing.out().endsWith("mutation-close\tevidence\terror\t1\t2\t1\t0\t1\t\n"), missing.out());
        Files.writeString(tmp.resolve("STATUS.md"), "**Milestone:** M3 (plan)\n");
        Path stale = tmp.resolve("tests/fixtures/expected/evidence/javac/java/spec/Gone.evidence.json");
        Files.writeString(stale, "{}\n");
        Result extra = evidence(good, "--all", "--mutation-rows");
        assertEquals(1, extra.exit());
        assertTrue(extra.out().endsWith("mutation-close\tevidence\terror\t1\t2\t1\t0\t1\t\n"), extra.out());
        Files.delete(stale);
        Result listed = evidence(good, "--all", "--mutation-rows");
        assertEquals(0, listed.exit());
        assertTrue(listed.out().endsWith("mutation-close\tevidence\tpass\t0\t1\t1\t0\t0\t\n"), listed.out());
    }

    @Test void closingCountsManifestFailuresAsFailedMethods() throws IOException {
        String[] wrong = repo(3, "INVOKEDYNAMIC");
        Result failed = evidence(wrong, "--all", "--update", "--mutation-rows");
        assertEquals(1, failed.exit(), failed.err());
        assertTrue(failed.out().endsWith("mutation-close\tevidence\tfail\t1\t1\t0\t1\t0\t\n"), failed.out());
    }

    @Test void closingCountsEachUnresolvedSelectorAsAHarnessUnit() throws IOException {
        String[] good = repo(3, "FLOAT");
        Path fixture = tmp.resolve("tests/fixtures/java/spec/Flt.java");
        String header = Files.readString(fixture).replace("// evidence: none", "// evidence: none\n// method: absent()V");
        Files.writeString(fixture, header);
        Result result = evidence(good, "--all", "--mutation-rows");
        assertEquals(1, result.exit(), result.out() + result.err());
        assertTrue(result.out().endsWith("mutation-close\tevidence\terror\t1\t1\t0\t0\t1\t\n"), result.out() + result.err());
        assertEquals(1, result.err().lines().filter(l -> l.startsWith("mutation-unit\tevidence\tselector|")).count());
    }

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

    private static final String FLT = "// achates-fixture\n// source: jvm-spec\n// feature: Flt\n// compilers: javac\n// milestone: M%d\n// verdict: REJECT\n"
            + "// reason: %s\n// evidence: none\n\npackage spec;\n\npublic final class Flt {\n    static double twice(double d) { return d * 2.0; }\n}\n";

    private static final String RESULT = "tests/fixtures/expected/evidence/javac/java/spec/Flt.evidence.json";

    /** A repository at milestone M3 with the fixture {@code Flt} of milestone {@code fixtureMilestone}, built; the arguments every call takes. */
    private String[] repo(int fixtureMilestone, String reason) throws IOException {
        Files.writeString(tmp.resolve("STATUS.md"), "**Milestone:** M3 (plan)\n");
        LakeTree.plant(tmp, "leanprover/lean4:v4.0.0\n");
        Path dir = Files.createDirectories(tmp.resolve("tests/fixtures/java/spec"));
        Files.writeString(dir.resolve("Flt.java"), FLT.formatted(fixtureMilestone, reason));
        Result b = run("fixtures", "build", "--root", tmp.toString(), "--out", tmp.resolve("build/fixtures").toString());
        assertEquals(0, b.exit(), b.err());
        return new String[] {"--root", tmp.toString(), "--built", tmp.resolve("build/fixtures").toString(), "--cache", tmp.resolve("cache").toString()};
    }

    private static Result evidence(String[] common, String... more) {
        String[] args = new String[common.length + more.length + 1];
        args[0] = "evidence";
        System.arraycopy(more, 0, args, 1, more.length);
        System.arraycopy(common, 0, args, 1 + more.length, common.length);
        return run(args);
    }

    @Test
    void youNameTheFixturesOrAllAndTheRepositoryHasALibrary() throws IOException {
        String[] c = repo(3, "FLOAT");
        assertEquals(2, evidence(c).exit());
        assertTrue(evidence(c).err().contains("--all or the fixtures"), evidence(c).err());
        assertEquals(2, evidence(c, "--all", "tests/fixtures/java/spec/Flt.java").exit());
        assertEquals(2, evidence(c, "--all", "--profile", "thorough").exit());
        Files.delete(tmp.resolve("lean/lean-toolchain"));
        assertTrue(evidence(c, "--all").err().contains("no lean/lean-toolchain"));
    }

    @Test
    void aFixtureOfTheCurrentMilestoneWithNoResultIsListedAndDoesNotFail() throws IOException {
        Result r = evidence(repo(3, "FLOAT"), "--all");
        assertEquals(0, r.exit(), r.err());
        assertTrue(r.out().contains("missing evidence result (listed, not failing: a fixture of M3): javac/java/spec/Flt.evidence.json"), r.out());
        assertTrue(r.out().contains("1 method(s) judged, 1 pass, 0 pending, 0 fail, milestone M3"), r.out());
    }

    @Test
    void aFixtureOfAnEarlierMilestoneWithNoResultFails() throws IOException {
        Result r = evidence(repo(2, "FLOAT"), "--all");
        assertEquals(1, r.exit());
        assertTrue(r.out().contains("MISSING evidence result: javac/java/spec/Flt.evidence.json (fixture of M2; `achates evidence --all --update`)"), r.out());
    }

    @Test
    void updateWritesTheResultAndTheNextRunFindsItEqual() throws IOException {
        String[] c = repo(3, "FLOAT");
        Result u = evidence(c, "--all", "--update");
        assertEquals(0, u.exit(), u.err());
        assertTrue(u.out().contains("wrote javac/java/spec/Flt.evidence.json"), u.out());
        String text = Files.readString(tmp.resolve(RESULT));
        assertEquals("""
                {
                  "schema": "achates-evidence/0.1",
                  "fixture": "java/spec/Flt.java",
                  "compiler": "javac",
                  "methods": [
                    {"id": "spec.Flt#twice(D)D", "verdict": "REJECT", "manifest": "REJECTED", "reasons": ["FLOAT:D", "FLOAT:dload", "FLOAT:ldc", "FLOAT:dmul", "FLOAT:dreturn"], "evidence": [{"kind": "none", "status": "pass"}]}
                  ]
                }
                """, text);
        Result again = evidence(c, "--all");
        assertEquals(0, again.exit(), again.err() + again.out());
        assertTrue(again.out().contains("1 equal to tests/fixtures/expected/evidence, 0 differ or are stale or missing, 0 missing"), again.out());
        assertEquals(0, evidence(c, "tests/fixtures/java/spec/Flt.java").exit());
    }

    @Test
    void aChangedStoredResultIsReportedAndSoIsAStaleOne() throws IOException {
        String[] c = repo(3, "FLOAT");
        assertEquals(0, evidence(c, "--all", "--update").exit());
        Files.writeString(tmp.resolve(RESULT), Files.readString(tmp.resolve(RESULT)).replace("\"REJECTED\"", "\"ACCEPTED\""));
        Result differs = evidence(c, "--all");
        assertEquals(1, differs.exit());
        assertTrue(differs.out().contains("DIFFERS from the evidence result: javac/java/spec/Flt.evidence.json: line "), differs.out());
        assertEquals(0, evidence(c, "--all", "--update").exit());
        Path stale = tmp.resolve("tests/fixtures/expected/evidence/javac/java/spec/Gone.evidence.json");
        Files.writeString(stale, "{}\n");
        Result s = evidence(c, "--all");
        assertEquals(1, s.exit());
        assertTrue(s.out().contains("STALE evidence result: javac/java/spec/Gone.evidence.json"), s.out());
        assertEquals(0, evidence(c, "tests/fixtures/java/spec/Flt.java").exit(), "a run for some fixtures leaves the other results alone");
        assertTrue(Files.exists(stale));
        assertEquals(0, evidence(c, "--all", "--update").exit());
        assertFalse(Files.exists(stale));
    }

    @Test
    void aWrongReasonFailsAndNoResultIsWrittenForIt() throws IOException {
        String[] c = repo(3, "INVOKEDYNAMIC");
        Files.createDirectories(tmp.resolve(RESULT).getParent());
        Files.writeString(tmp.resolve(RESULT), "old result\n");
        Result r = evidence(c, "--all", "--update");
        assertEquals(1, r.exit());
        assertTrue(r.err().contains("java/spec/Flt.java [javac] spec.Flt#twice(D)D: the header lists INVOKEDYNAMIC, the manifest does not"), r.err());
        assertTrue(r.err().contains("the manifest has FLOAT"), r.err());
        assertFalse(Files.exists(tmp.resolve(RESULT)));
        assertTrue(r.out().contains("1 method(s) judged, 0 pass, 0 pending, 1 fail"), r.out());

        Files.writeString(tmp.resolve(RESULT), "old result\n");
        Result stale = evidence(c, "--all");
        assertEquals(1, stale.exit());
        assertTrue(stale.err().contains("STALE evidence result: javac/java/spec/Flt.evidence.json (an active fixture's method failed, so this run produced no result)"), stale.err());
    }

    @Test
    void aRejectedOpenClassParameterReportsTheAcceptMismatchAndJudgesTheRemainingMethods() throws IOException {
        String[] c = repo(3, "FLOAT");
        Files.writeString(tmp.resolve("STATUS.md"), "**Milestone:** M4 (plan)\n");
        Files.writeString(tmp.resolve("tests/fixtures/java/spec/Broken.java"), """
                // achates-fixture
                // source: jvm-spec
                // feature: Broken
                // compilers: javac
                // milestone: M4
                // method: bad(Lspec/Shadow;)I
                // verdict: ACCEPT
                // evidence: diff+monitor
                // method: twice(D)D
                // verdict: REJECT
                // reason: FLOAT
                // evidence: none

                package spec;

                public final class Broken {
                    static int bad(Shadow s) { return ((Plain) s).x + s.x; }
                    static double twice(double d) { return d * 2.0; }
                }
                class Plain { int x; }
                class Shadow extends Plain { int x; }
                """);
        Result b = run("fixtures", "build", "--root", tmp.toString(), "--out", tmp.resolve("build/fixtures").toString());
        assertEquals(0, b.exit(), b.err());

        Result r = evidence(c, "--all", "--update");
        assertEquals(1, r.exit(), r.out() + r.err());
        assertTrue(r.err().contains("java/spec/Broken.java [javac] spec.Broken#bad(Lspec/Shadow;)I: the header says ACCEPT, the manifest says REJECTED (UNSUPPORTED_TYPE:Lspec/Shadow;)"), r.err());
        assertFalse(r.err().contains("IllegalStateException"), r.err());
        assertTrue(r.out().contains("3 method(s) judged, 2 pass, 0 pending, 1 fail"), r.out());
        assertFalse(Files.exists(tmp.resolve("tests/fixtures/expected/evidence/javac/java/spec/Broken.evidence.json")));
        assertTrue(Files.exists(tmp.resolve(RESULT)), "the following passing fixture still writes its result");
    }
}
