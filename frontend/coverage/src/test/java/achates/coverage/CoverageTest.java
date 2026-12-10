package achates.coverage;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;

import achates.fixture.FixtureBuild;
import achates.fixture.FixtureSet;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.List;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;

/** The rule on a scratch tree: fixtures written here (the test's own, never under tests/fixtures), built by the real build. */
@Tag("fast")
class CoverageTest {
  @TempDir Path repo;

  private static final String TABLE =
      """
      [M1]
      compilers = ["javac"]
      opcodes = ["IADD", "LADD", "LDC:J", "IINC"]
      descriptors = ["param:I", "return:J"]
      constructs = ["pitfall:overflow@int", "pitfall:overflow@long"]
      """;

  private static String header(String feature, String covers, String extra) {
    return "// achates-fixture\n// source: jvm-spec\n// feature: " + feature + "\n// compilers: javac\n// milestone: M1\n// verdict: ACCEPT\n// evidence: diff+monitor\n"
        + (covers == null ? "" : "// covers: " + covers + "\n") + extra + "\npackage spec;\n\n";
  }

  private void fixture(String name, String covers, String extra, String body) throws IOException {
    Path f = repo.resolve("tests/fixtures/java/spec/" + name + ".java");
    Files.createDirectories(f.getParent());
    Files.writeString(f, header(name, covers, extra) + "public final class " + name + " {\n" + body + "\n}\n");
  }

  private void table(String text) throws IOException {
    Files.createDirectories(repo.resolve("plan"));
    Files.writeString(repo.resolve("plan/coverage.toml"), text);
  }

  private Coverage.Report run() throws IOException {
    FixtureSet set = FixtureSet.load(repo, List.of());
    assertEquals(List.of(), set.errors());
    FixtureBuild.Report b = FixtureBuild.build(set, 1, repo.resolve("build/fixtures"));
    assertEquals(List.of(), b.errors());
    return Coverage.check(repo, 1, repo.resolve("build/fixtures"), repo.resolve("plan/coverage.toml"));
  }

  @BeforeEach
  void aTableAndAFixtureThatMeetItAll() throws IOException {
    table(TABLE);
    fixture("Both", "pitfall:overflow@int, pitfall:overflow@long", "", "public static int a(int x, int y) { x += 2; return x + y; }\npublic static long b(long x) { return x + 4294967296L; }");
  }

  @Test
  void aRequirementThatIsMetPasses() throws IOException {
    Coverage.Report r = run();
    assertEquals(List.of(), r.missing(), r.lines().toString());
    assertEquals(0, r.exitCode());
    assertTrue(r.lines().get(r.lines().size() - 1).endsWith(": ok"), r.lines().toString());
  }

  @Test
  void stopUnitsAreNeitherReadNorCountedAsCoverageParts() throws IOException {
    Files.delete(repo.resolve("tests/fixtures/java/spec/Both.java"));
    Path path = repo.resolve("tests/fixtures/java/spec/Stop.asm");
    Files.writeString(path, "// achates-fixture\n// source: jvm-spec\n// feature: Stop\n// compilers: assembler\n// milestone: M6\n"
        + "// stop: spec.Stop CF2\n// entry: spec.Stop#f()I\n\n.class spec/Stop 49\n.field public x I\n.field public x I\n"
        + ".method public static f ()I\niconst_1\nireturn\n.end\n");
    var set = FixtureSet.load(repo, List.of(path));
    assertEquals(List.of(), set.errors());
    // No build directory: the skip must precede even the build-presence check.
    table("[M6]\ncompilers = [\"assembler\"]\nopcodes = [\"IRETURN\"]\n");
    var report = Coverage.check(repo, 6, repo.resolve("absent"), repo.resolve("plan/coverage.toml"));
    assertTrue(report.errors().isEmpty(), report.errors().toString());
    assertTrue(report.missing().stream().anyMatch(s -> s.contains("IRETURN")));
  }

  @Test
  void anOpcodeNoJudgedMethodHasIsMissing() throws IOException {
    table(TABLE.replace("\"IINC\"", "\"IINC\", \"LMUL\", \"LDC:I\""));
    Coverage.Report r = run();
    assertEquals(List.of("missing opcode LMUL (javac)", "missing opcode LDC:I (javac)"), r.missing());
    assertEquals(1, r.exitCode());
  }

  @Test
  void aDescriptorNoJudgedMethodHasIsMissing() throws IOException {
    table(TABLE.replace("\"return:J\"", "\"return:J\", \"param:Z\", \"return:I\""));
    assertEquals(List.of("missing descriptor param:Z (javac)"), run().missing());
  }

  @Test
  void aTokenNoPartCarriesIsMissing() throws IOException {
    table(TABLE.replace("\"pitfall:overflow@long\"", "\"pitfall:overflow@long\", \"corner:min-div-minus-one@int\", \"pitfall:overflow\""));
    assertEquals(List.of("missing construct corner:min-div-minus-one@int (javac)"), run().missing());   // a width left out of the requirement takes any width
  }

  @Test
  void aWidthNeedsAMethodOfThatWidth() throws IOException {
    // the token names @long, the part's methods are all int: the width is not covered (finding M1-F5, "covers width")
    Files.delete(repo.resolve("tests/fixtures/java/spec/Both.java"));
    fixture("OnlyInt", "pitfall:overflow@int, pitfall:overflow@long", "", "public static int a(int x, int y) { x += 2; return x + y; }");
    Coverage.Report r = run();
    assertTrue(r.missing().contains("missing construct pitfall:overflow@long (javac)"), r.missing().toString());
    assertTrue(!r.missing().contains("missing construct pitfall:overflow@int (javac)"), r.missing().toString());
  }

  @Test
  void aDeferredPartCountsForNothing() throws IOException {
    Files.writeString(
        repo.resolve("tests/fixtures/java/spec/Both.java"),
        Files.readString(repo.resolve("tests/fixtures/java/spec/Both.java")).replace("milestone: M1", "milestone: M2"));
    Files.writeString(
        repo.resolve("tests/fixtures/java/spec/Later.java"),
        header("Later", null, "// milestone: M1\n").replace("// milestone: M1\n// verdict", "// verdict") + "public final class Later {\n public static int z(int x) { return x; }\n}\n");
    assertTrue(run().missing().contains("missing opcode LADD (javac)"));
  }

  @Test
  void aReviewersFixtureCountsForNothing() throws IOException {
    Files.delete(repo.resolve("tests/fixtures/java/spec/Both.java"));
    Path f = repo.resolve("tests/fixtures/review/T/Both.java");
    Files.createDirectories(f.getParent());
    Files.writeString(
        f,
        header("Both", "pitfall:overflow@int, pitfall:overflow@long", "")+ "public final class Both {\npublic static long b(long x) { return x + 4294967296L; }\n}\n");
    FixtureSet set = FixtureSet.load(repo, List.of());
    assertEquals(List.of(), set.errors(), set.errors().toString());   // the file is a valid fixture, and not counted
    assertEquals(1, set.fixtures().size());
    FixtureBuild.build(set, 1, repo.resolve("build/fixtures"));
    Coverage.Report r = Coverage.check(repo, 1, repo.resolve("build/fixtures"), repo.resolve("plan/coverage.toml"));
    assertTrue(r.missing().contains("missing opcode LADD (javac)"), r.lines().toString());
  }

  @Test
  void aTokenNoTableListsIsIgnoredAndNoted() throws IOException {
    fixture("Extra", "pitfall:overflow@int, pitfall:truncation@long, corner:whatever", "", "public static int a(int x) { return x; }");
    Coverage.Report r = run();
    assertEquals(List.of(), r.missing());
    assertTrue(r.lines().stream().anyMatch(l -> l.contains("2 covers token(s) that no table lists") && l.endsWith("corner:whatever pitfall:truncation@long")), r.lines().toString());
  }

  @Test
  void aConformanceOperationNeedsAValidCaseFile() throws IOException {
    table(TABLE + "conformance = [\"iadd\", \"ineg\"]\n");
    Path cases = repo.resolve("conformance/cases");
    Files.createDirectories(cases);
    Files.writeString(cases.resolve("iadd.case"), "format: achates-conformance/0.1\nop: iadd\noperands: int int\nedge.0: 0 1\nedge.1: 0 1\nrow: 1 1\n");
    Files.writeString(cases.resolve("ineg.case"), "format: achates-conformance/0.1\nop: ineg\n");   // not a valid file
    Coverage.Report r = run();
    assertEquals(1, r.missing().size(), r.missing().toString());
    assertTrue(r.missing().get(0).startsWith("missing conformance case file for ineg"), r.missing().toString());
  }

  @Test
  void aFixtureThatIsNotBuiltStopsTheCheck() throws IOException {
    Coverage.Report r = Coverage.check(repo, 1, repo.resolve("nowhere"), repo.resolve("plan/coverage.toml"));
    assertEquals(2, r.exitCode());
    assertTrue(r.errors().get(0).contains("no build output"), r.errors().toString());
  }

  @Test
  void aBadTableStopsTheCheck() throws IOException {
    table("[M1]\nopcodes = [\"IADD\"]\n");
    Coverage.Report r = Coverage.check(repo, 1, repo.resolve("build/fixtures"), repo.resolve("plan/coverage.toml"));
    assertEquals(2, r.exitCode());
  }

  @Test
  void aLaterTableAddsRequirementsAndWidensCompilers() throws IOException {
    table(TABLE + "\n[M2]\ncompilers = [\"javac\", \"ecj\"]\nopcodes = [\"LMUL\"]\n");
    // at M1 the M2 table is not read
    assertEquals(List.of(), run().missing());
    FixtureSet set = FixtureSet.load(repo, List.of());
    FixtureBuild.build(set, 1, repo.resolve("build/fixtures"));
    Coverage.Report r = Coverage.check(repo, 2, repo.resolve("build/fixtures"), repo.resolve("plan/coverage.toml"));
    assertTrue(r.missing().contains("missing opcode LMUL (javac)"), r.lines().toString());
    assertTrue(r.lines().get(0).contains("tables M1, M2, compilers javac, ecj"), r.lines().toString());
  }

  @Test
  void noTableUpToTheMilestoneRequiresNothing() throws IOException {
    table("[M3]\ncompilers = [\"javac\"]\nopcodes = [\"IADD\"]\n");
    Coverage.Report r = Coverage.check(repo, 1, repo.resolve("build/fixtures"), repo.resolve("plan/coverage.toml"));
    assertEquals(0, r.exitCode());
  }

  @Test
  void theWidthOfTheTokenMustBeTheRequiredOne() throws IOException {
    Files.delete(repo.resolve("tests/fixtures/java/spec/Both.java"));
    fixture("IntToken", "pitfall:overflow@int", "", "public static int a(int x, int y) { x += 2; return x + y; }\npublic static long b(long x) { return x + 4294967296L; }");
    assertEquals(List.of("missing construct pitfall:overflow@long (javac)"), run().missing());
  }

  @Test
  void aParameterAloneGivesTheWidth() throws IOException {
    Files.delete(repo.resolve("tests/fixtures/java/spec/Both.java"));
    table("[M1]\ncompilers = [\"javac\"]\nconstructs = [\"pitfall:overflow@int\", \"pitfall:overflow@long\"]\n");
    fixture("Params", "pitfall:overflow@int, pitfall:overflow@long", "", "public static boolean a(int x) { return true; }\npublic static boolean b(long x) { return true; }");
    assertEquals(List.of(), run().missing());
  }

  @Test
  void aRequirementWithoutAWidthIsNotAnUnlistedToken() throws IOException {
    table(TABLE.replace("\"pitfall:overflow@long\"]", "\"pitfall:overflow@long\", \"corner:divide-by-zero\"]"));
    fixture("Div", "corner:divide-by-zero@int", "", "public static int a(int x) { return x; }");
    Coverage.Report r = run();
    assertEquals(List.of(), r.missing());
    assertTrue(r.lines().stream().noneMatch(l -> l.contains("no table lists")), r.lines().toString());
  }

  @Test
  void theOtherWidthsAreReadFromTheDescriptor() throws IOException {
    Files.delete(repo.resolve("tests/fixtures/java/spec/Both.java"));
    table("[M1]\ncompilers = [\"javac\"]\nconstructs = [\"pitfall:w@ref\", \"pitfall:w@boolean\", \"pitfall:w@byte\", \"pitfall:w@short\", \"pitfall:w@char\"]\n");
    fixture("Widths", "pitfall:w@ref, pitfall:w@boolean, pitfall:w@byte, pitfall:w@short, pitfall:w@char", "", "public static int a(int[] x, boolean b, byte c) { return 0; }\npublic static char d() { return 'c'; }");
    assertEquals(List.of("missing construct pitfall:w@short (javac)"), run().missing());
  }

  // ---- during a milestone: the tables of the current milestone are listed, an earlier one's fail --------------------

  /** The scratch tree built at M2; the fixture of {@code @BeforeEach} lists javac only, so a table that names another compiler misses everything under it. */
  private Coverage.Report during(String tables, int milestone, boolean hard) throws IOException {
    table(tables);
    FixtureSet set = FixtureSet.load(repo, List.of());
    FixtureBuild.build(set, milestone, repo.resolve("build/fixtures"));
    return Coverage.check(repo, milestone, hard, repo.resolve("build/fixtures"), repo.resolve("plan/coverage.toml"));
  }

  private static final String M1_OK = "[M1]\ncompilers = [\"javac\"]\nopcodes = [\"IADD\"]\n";

  @Test
  void aGapOfAnEarlierTableFailsAndOneOfTheCurrentTableIsListed() throws IOException {
    Coverage.Report r = during("[M1]\ncompilers = [\"javac\"]\nopcodes = [\"IADD\", \"LMUL\"]\n[M2]\ncompilers = [\"javac\"]\nopcodes = [\"LDIV\"]\n", 2, false);
    assertEquals(List.of("missing opcode LMUL (javac)"), r.missing());
    assertEquals(List.of("missing opcode LDIV (javac)"), r.pending());
    assertEquals(1, r.exitCode());
    assertTrue(r.lines().contains("  pending opcode LDIV (javac)"), r.lines().toString());
  }

  @Test
  void aGapOfTheCurrentTableAloneIsListedWithExitZero() throws IOException {
    Coverage.Report r = during(M1_OK + "[M2]\ncompilers = [\"javac\"]\nopcodes = [\"LDIV\"]\nconstructs = [\"tricky:do-while\"]\nconformance = [\"lcmp\"]\n", 2, false);
    assertEquals(List.of(), r.missing());
    assertEquals(3, r.pending().size(), r.pending().toString());
    assertEquals(0, r.exitCode());
    assertTrue(r.lines().get(r.lines().size() - 1).startsWith("coverage M2: ok (3 of M2's own listed above as pending)"), r.lines().toString());
  }

  @Test
  void aMilestoneOptionChecksEveryTableHard() throws IOException {
    Coverage.Report r = during(M1_OK + "[M2]\ncompilers = [\"javac\"]\nopcodes = [\"LDIV\"]\n", 2, true);
    assertEquals(List.of("missing opcode LDIV (javac)"), r.missing());
    assertEquals(List.of(), r.pending());
    assertEquals(1, r.exitCode());
  }

  @Test
  void tablesFollowTheRoadAcrossM12AndM10() throws IOException {
    String tables = M1_OK + "[M12]\ncompilers = [\"javac\"]\nopcodes = [\"LMUL\"]\n"
        + "[M10]\ncompilers = [\"javac\"]\nopcodes = [\"LDIV\"]\n";
    Coverage.Report atM12 = during(tables, 12, false);
    assertEquals(List.of(), atM12.missing());
    assertEquals(List.of("missing opcode LMUL (javac)"), atM12.pending());
    Coverage.Report atM10 = during(tables, 10, false);
    assertEquals(List.of("missing opcode LMUL (javac)"), atM10.missing());
    assertEquals(List.of("missing opcode LDIV (javac)"), atM10.pending());
  }

  @Test
  void theWideningOfAnEarlierRequirementByTheCurrentTableIsListed() throws IOException {
    String t = M1_OK + "[M2]\ncompilers = [\"javac\", \"ecj\"]\n";
    Coverage.Report soft = during(t, 2, false);
    assertEquals(List.of(), soft.missing());
    assertEquals(List.of("missing opcode IADD (ecj)"), soft.pending());
    assertEquals(0, soft.exitCode());
    assertEquals(List.of("missing opcode IADD (ecj)"), during(t, 2, true).missing());
    // one milestone later the widening is an earlier table's: it fails
    Coverage.Report later = during(t + "[M3]\ncompilers = [\"javac\", \"ecj\"]\n", 3, false);
    assertEquals(List.of("missing opcode IADD (ecj)"), later.missing());
  }

  @Test
  void aSubTableKeepsItsCompilersToItself() throws IOException {
    String t = M1_OK + "[M2.kotlin]\ncompilers = [\"kotlinc\"]\nopcodes = [\"LDIV\"]\n";
    Coverage.Report soft = during(t, 2, false);
    // not under javac (it does not widen the main tables' compilers either way): only its own compiler, and listed
    assertEquals(List.of(), soft.missing());
    assertEquals(List.of("missing opcode LDIV (kotlinc)"), soft.pending());
    assertTrue(soft.lines().get(0).contains("tables M1, M2.kotlin, compilers javac, kotlinc"), soft.lines().toString());
    // the main table is not widened to kotlinc: IADD (kotlinc) is not asked for
    assertEquals(List.of("missing opcode LDIV (kotlinc)"), during(t, 2, true).missing());
  }

  @Test
  void aSubTableOfAnEarlierMilestoneFailsAndOneOfALaterMilestoneIsNotRead() throws IOException {
    String t = M1_OK + "[M1.extra]\ncompilers = [\"javac\"]\nopcodes = [\"LDIV\"]\n[M2]\ncompilers = [\"javac\"]\n[M3.later]\ncompilers = [\"javac\"]\nopcodes = [\"LREM\"]\n";
    Coverage.Report r = during(t, 2, false);
    assertEquals(List.of("missing opcode LDIV (javac)"), r.missing());
    assertEquals(List.of(), r.pending());
  }

  @Test
  void aSubTableIsNotWidenedByTheMainTables() throws IOException {
    // M1 lists javac; the sub-table lists kotlinc and requires IADD: the main compilers (javac, ecj) do not apply to it
    String t = "[M1]\ncompilers = [\"javac\"]\n[M2]\ncompilers = [\"javac\", \"ecj\"]\n[M2.kotlin]\ncompilers = [\"kotlinc\"]\nopcodes = [\"IADD\"]\n";
    Coverage.Report r = during(t, 2, true);
    assertEquals(List.of("missing opcode IADD (kotlinc)"), r.missing());
  }

  // ---- rules per verdict and reason codes (M3-T14) ----------------------------------------------------------------

  private void rejectFixture(String name, String covers, String reason, String milestone) throws IOException {
    Path f = repo.resolve("tests/fixtures/java/spec/" + name + ".java");
    Files.createDirectories(f.getParent());
    Files.writeString(
        f,
        "// achates-fixture\n// source: jvm-spec\n// feature: " + name + "\n// compilers: javac\n// milestone: " + milestone + "\n// verdict: REJECT\n// reason: " + reason
            + "\n// evidence: none\n" + (covers == null ? "" : "// covers: " + covers + "\n") + "\npackage spec;\n\npublic final class " + name
            + " {\npublic static int a(int x) { return x; }\n}\n");
  }

  private static final String RULES = "[M1]\ncompilers = [\"javac\"]\nconstructs = [\"rule:r@accept\", \"rule:r@reject\"]\nreasons = [\"FLOAT\"]\n";

  @Test void documentRejectsNeverSatisfyCoverageOrRequireBuildOutput() throws Exception {
    Path file = repo.resolve("tests/fixtures/java/document/D.ir");
    Files.createDirectories(file.getParent());
    Files.writeString(file, "// achates-fixture\n// source: ir-document\n// feature: D\n// compilers: document\n// milestone: M6\n// method: f\n// verdict: REJECT\n// reason: FLOAT\n{}\n");
    table(TABLE + "[M6]\ncompilers = [\"javac\"]\nreasons = [\"FLOAT\"]\n");
    FixtureSet fixtures = FixtureSet.load(repo, List.of());
    assertEquals(List.of(), fixtures.errors());
    assertEquals(List.of(), FixtureBuild.build(achates.fixture.Fixture.withoutDocuments(fixtures), 6, repo.resolve("build/fixtures")).errors());
    Coverage.Report report = Coverage.check(repo, 6, repo.resolve("build/fixtures"), repo.resolve("plan/coverage.toml"));
    assertEquals(List.of("missing reason FLOAT (javac)"), report.missing());
  }

  @Test
  void aRuleAsksForAnAcceptPartAndARejectPartSeparately() throws IOException {
    table(RULES);
    fixture("RuleOk", "rule:r", "", "public static int a(int x) { return x; }");
    assertEquals(List.of("missing construct rule:r@reject (javac)", "missing reason FLOAT (javac)"), run().missing());
    rejectFixture("RuleNo", "rule:r", "FLOAT", "M1");
    Coverage.Report r = run();
    assertEquals(List.of(), r.missing(), r.lines().toString());
    assertTrue(r.lines().stream().noneMatch(l -> l.contains("no table lists") && l.contains("rule:")), r.lines().toString());
    assertTrue(r.lines().stream().anyMatch(l -> l.contains("reasons 1 (each under 1 compiler(s))") && l.contains("3 of 3 requirement(s) met")), r.lines().toString());
  }

  @Test
  void aRejectPartDoesNotMeetTheAcceptRequirementAndTheOtherWayRound() throws IOException {
    table(RULES);
    rejectFixture("OnlyNo", "rule:r", "FLOAT", "M1");
    assertEquals(List.of("missing construct rule:r@accept (javac)"), run().missing());
    Files.delete(repo.resolve("tests/fixtures/java/spec/OnlyNo.java"));
    fixture("OnlyOk", "rule:r", "", "public static int a(int x) { return x; }");
    assertEquals(List.of("missing construct rule:r@reject (javac)", "missing reason FLOAT (javac)"), run().missing());
  }

  @Test
  void aRuleWithoutAVerdictTakesEither() throws IOException {
    table("[M1]\ncompilers = [\"javac\"]\nconstructs = [\"rule:r\", \"rule:q\"]\n");
    rejectFixture("AnyNo", "rule:r", "FLOAT", "M1");
    assertEquals(List.of("missing construct rule:q (javac)"), run().missing());
  }

  @Test
  void aReasonCodeNeedsAnActiveRejectPartThatHoldsIt() throws IOException {
    table("[M1]\ncompilers = [\"javac\"]\nreasons = [\"FLOAT\", \"NULL_ELEMENTS\"]\n");
    rejectFixture("Other", null, "NULL_ELEMENTS:x", "M1");
    assertEquals(List.of("missing reason FLOAT (javac)"), run().missing());   // a detail does not hide the code
    rejectFixture("Later", null, "FLOAT", "M2");   // deferred: counts for nothing
    assertEquals(List.of("missing reason FLOAT (javac)"), run().missing());
    rejectFixture("Now", null, "FLOAT", "M1");
    assertEquals(List.of(), run().missing());
  }

  @Test
  void aReasonOfTheCurrentTableIsListedNotFailed() throws IOException {
    Coverage.Report r = during(M1_OK + "[M2]\ncompilers = [\"javac\"]\nreasons = [\"FLOAT\"]\nconstructs = [\"rule:r@reject\"]\n", 2, false);
    assertEquals(List.of(), r.missing());
    assertEquals(List.of("missing construct rule:r@reject (javac)", "missing reason FLOAT (javac)"), r.pending());
    assertEquals(0, r.exitCode());
  }
}
