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

@Tag("fast")
class CoverageCommandTest {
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

    private void tree(String table) throws IOException {
        Files.writeString(tmp.resolve("STATUS.md"), "**Milestone:** M1 (plan)\n");
        Files.createDirectories(tmp.resolve("plan"));
        Files.writeString(tmp.resolve("plan/coverage.toml"), table);
    }

    @Test
    void anEmptyRequirementPasses() throws IOException {
        tree("[M1]\ncompilers = [\"javac\"]\n");
        Result r = run("coverage", "--root", tmp.toString());
        assertEquals(0, r.exit(), r.err());
        assertTrue(r.out().contains("coverage M1: ok"), r.out());
    }

    @Test
    void aMissingRequirementIsPrintedAndExitsOne() throws IOException {
        tree("[M1]\ncompilers = [\"javac\"]\nconformance = [\"iadd\"]\n");
        Result r = run("coverage", "--root", tmp.toString(), "--milestone", "M1");
        assertEquals(1, r.exit(), r.err());
        assertTrue(r.out().contains("missing conformance case file for iadd"), r.out());
    }

    @Test
    void aBadTableOrMilestoneExitsTwo() throws IOException {
        tree("[M1]\nopcodes = [\"IADD\"]\n");
        Result r = run("coverage", "--root", tmp.toString());
        assertEquals(2, r.exit());
        assertTrue(r.err().contains("has no 'compilers'"), r.err());
        assertEquals(2, run("coverage", "--root", tmp.toString(), "--milestone", "one").exit());
    }

    @Test
    void aMissingTableFileExitsTwo() throws IOException {
        Files.writeString(tmp.resolve("STATUS.md"), "**Milestone:** M1\n");
        Result r = run("coverage", "--root", tmp.toString());
        assertEquals(2, r.exit());
        assertTrue(r.err().contains("no such file"), r.err());
    }

    @Test
    void theCurrentMilestonesGapIsListedAndAMilestoneOptionFailsIt() throws IOException {
        tree("[M1]\ncompilers = [\"javac\"]\n[M2]\ncompilers = [\"javac\"]\nconformance = [\"iadd\"]\n");
        Files.writeString(tmp.resolve("STATUS.md"), "**Milestone:** M2 (plan)\n");
        Result soft = run("coverage", "--root", tmp.toString());
        assertEquals(0, soft.exit(), soft.err() + soft.out());
        assertTrue(soft.out().contains("pending conformance case file for iadd"), soft.out());
        assertTrue(soft.out().contains("coverage M2: ok (1 of M2's own listed above as pending)"), soft.out());
        Result hard = run("coverage", "--root", tmp.toString(), "--milestone", "M2");
        assertEquals(1, hard.exit(), hard.out());
        assertTrue(hard.out().contains("missing conformance case file for iadd"), hard.out());
    }

    @Test
    void anEarlierMilestonesGapFailsWithoutTheOption() throws IOException {
        tree("[M1]\ncompilers = [\"javac\"]\nconformance = [\"iadd\"]\n[M2]\ncompilers = [\"javac\"]\n");
        Files.writeString(tmp.resolve("STATUS.md"), "**Milestone:** M2 (plan)\n");
        assertEquals(1, run("coverage", "--root", tmp.toString()).exit());
    }

    private Path scan(String... codes) throws IOException {
        java.util.List<achates.scan.ScanReport.Row> rows = new java.util.ArrayList<>();
        for (String code : codes) {
            rows.add(new achates.scan.ScanReport.Row("u", "p.A#" + code + "()V", true, achates.scan.ScanReport.REJECTED,
                    java.util.List.of(new achates.scan.ScanReport.Reason(code, java.util.Optional.empty(), java.util.Optional.empty(), java.util.Optional.empty())), java.util.List.of()));
        }
        achates.scan.ScanReport report = new achates.scan.ScanReport(achates.scan.ScanReport.ALL, java.util.List.of(), java.util.List.of(),
                java.util.List.of(new achates.scan.ScanReport.Unit("u", "javac", 1)), rows, java.util.List.of(), java.util.List.of());
        Path file = tmp.resolve("scan.json");
        Files.write(file, report.toJson());
        return file;
    }

    @Test
    void aScanReportIsReadAndItsReasonCodesAreComparedWithTheTables() throws IOException {
        tree("[M1]\ncompilers = [\"javac\"]\nreasons = [\"FLOAT\", \"NULL_ELEMENTS\"]\n");
        Result r = run("coverage", "--root", tmp.toString(), "--scan", scan("FLOAT", "UNSUPPORTED_TYPE").toString());
        assertEquals(0, r.exit(), r.err() + r.out());
        assertTrue(r.out().contains("scan scan.json: 2 method(s) in 1 unit(s), 2 rejected, 2 reason code(s) seen"), r.out());
        assertTrue(r.out().contains("1 reason code(s) that the scan saw and no table lists") && r.out().contains(": UNSUPPORTED_TYPE"), r.out());
        assertTrue(r.out().contains("1 reason code(s) that a table lists and the scan did not see: NULL_ELEMENTS"), r.out());
    }

    @Test
    void aScanThatAgreesWithTheTablesAddsNoNote() throws IOException {
        tree("[M1]\ncompilers = [\"javac\"]\nreasons = [\"FLOAT\"]\n");
        Result r = run("coverage", "--root", tmp.toString(), "--scan", scan("FLOAT").toString());
        assertEquals(0, r.exit(), r.err() + r.out());
        assertFalse(r.out().contains("note: scan"), r.out());
    }

    @Test
    void aScanFileThatDoesNotReadStopsTheCheck() throws IOException {
        tree("[M1]\ncompilers = [\"javac\"]\n");
        Path bad = tmp.resolve("bad.json");
        Files.writeString(bad, "{\"schema\": \"achates-scan/9\"}");
        Result r = run("coverage", "--root", tmp.toString(), "--scan", bad.toString());
        assertEquals(2, r.exit(), r.out());
        assertTrue(r.err().contains("not a scan report"), r.err());
        Result missing = run("coverage", "--root", tmp.toString(), "--scan", tmp.resolve("nope.json").toString());
        assertEquals(2, missing.exit());
        assertTrue(missing.err().contains("no such file"), missing.err());
    }
}
