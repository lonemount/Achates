package achates.fixture;

import static achates.fixture.TreeSupport.copyTree;
import static achates.fixture.TreeSupport.edit;
import static achates.fixture.TreeSupport.rules;
import static achates.fixture.TreeSupport.write;
import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;

import java.nio.file.Files;
import java.nio.file.Path;
import java.util.List;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;

@Tag("fast")
class FixtureSetTest {
  @TempDir Path tmp;

  private FixtureSet load() {
    return FixtureSet.load(tmp, List.of());
  }

  @Test
  void theValidTreeHasNoError() {
    copyTree(tmp);
    FixtureSet s = load();
    assertEquals(List.of(), s.errors());
    assertEquals(10, s.fixtures().size());
    // the review fixture without the marker and run.sh are not fixtures; LICENSE is ignored
    assertEquals(10, s.files());
    assertEquals(1, Milestone.current(tmp));
  }

  @Test
  void theReviewersFileWithoutTheMarkerIsTheirOwn() {
    copyTree(tmp);
    assertTrue(load().fixtures().stream().noneMatch(f -> f.key().endsWith("Other.java")));
  }

  @Test
  void activePartsFollowTheRoadAcrossM12AndM10() {
    copyTree(tmp);
    edit(tmp, "java/spec/Arith.java", "milestone: M1", "milestone: M12");
    edit(tmp, "java/pitfall/Later.java", "milestone: M3", "milestone: M10");
    FixtureSet set = load();
    assertEquals(List.of(), set.errors());
    Fixture m12 = set.fixtures().stream().filter(f -> f.key().equals("java/spec/Arith.java")).findFirst().orElseThrow();
    Fixture m10 = set.fixtures().stream().filter(f -> f.key().equals("java/pitfall/Later.java")).findFirst().orElseThrow();
    assertTrue(m12.active(12));
    assertTrue(m12.active(10));
    assertTrue(!m10.active(12));
    assertTrue(m10.active(10));
    Fixture waiting = new Fixture(m12.key(), m12.file(), m12.ext(), m12.pkg(), m12.primary(), m12.header(), List.of("M12-T1"));
    assertEquals(List.of("M12-T1"), waiting.waitingFor(12));
    assertEquals(List.of(), waiting.waitingFor(10));
  }

  @Test
  void aFixtureWithoutTheMarkerIsAnErrorOutsideReview() {
    copyTree(tmp);
    write(tmp, "java/spec/NoMarker.java", "package spec;\nclass NoMarker {}\n");
    FixtureSet s = load();
    assertEquals(
        List.of("tests/fixtures/java/spec/NoMarker.java:1: marker: the first line must be exactly '// achates-fixture'"),
        s.errors().stream().map(FixtureError::toString).toList());
  }

  @Test
  void locationRules() {
    copyTree(tmp);
    String ok = TreeSupportHeader.file("Arith");
    write(tmp, "java/other/X.java", ok);
    write(tmp, "java/spec/deeper/X.java", ok);
    write(tmp, "java/promoted/X.java", ok);
    write(tmp, "kotlin/spec/X.java", ok);
    write(tmp, "public/jbmc-regression/X.java", ok);
    assertEquals(List.of("location", "location", "location", "location", "location"), rules(load().errors()).stream().filter(r -> r.equals("location")).toList());
  }

  @Test
  void packageAndSourceAgreeWithTheDirectory() {
    copyTree(tmp);
    edit(tmp, "java/spec/Arith.java", "package spec;", "package other;");
    edit(tmp, "java/pitfall/Later.java", "source: pitfall", "source: jvm-spec");
    edit(tmp, "java/promoted/gen-7/Gen0001.java", "promoted:gen-7", "promoted:real-x");
    edit(tmp, "java/spec/UnsupFloat.java", "package spec;\n", "");
    List<FixtureError> e = load().errors();
    assertEquals(List.of("package", "package", "source-location", "source-location"), rules(e).stream().sorted(java.util.Comparator.comparing(x -> x.equals("package") ? "a" : "b")).toList());
  }

  @Test
  void publicAndReviewFixturesMayUseAnyPackage() {
    copyTree(tmp);
    assertEquals(List.of(), load().errors());
    assertEquals("jbmc.orig", load().fixtures().stream().filter(f -> f.key().startsWith("public/")).findFirst().orElseThrow().pkg());
  }

  @Test
  void pathsSelectFixtures() {
    copyTree(tmp);
    FixtureSet s = FixtureSet.load(tmp, List.of(tmp.resolve("tests/fixtures/java/ownership")));
    assertEquals(List.of("java/ownership/Identity.java", "java/ownership/OwnStore.java"), s.fixtures().stream().map(Fixture::key).toList());
  }

  @Test
  void headerErrorsAreReportedOnceAndTheFixtureIsNotLoaded() throws Exception {
    copyTree(tmp);
    edit(tmp, "java/spec/Arith.java", "verdict: ACCEPT", "verdict: MAYBE");
    FixtureSet s = load();
    assertEquals(1, s.errors().size());
    assertEquals(9, s.fixtures().size());
    assertTrue(Files.exists(s.root().resolve("STATUS.md")));
  }

  @Test
  void anAsmListingHasAClassLine() {
    copyTree(tmp);
    write(
        tmp, "java/spec/UnsupJsrRet.asm",
        "// achates-fixture\n// source: jvm-spec\n// feature: UnsupJsrRet\n// compilers: assembler\n// milestone: M2\n// verdict: REJECT\n"
            + "// reason: UNSUPPORTED_INSN:jsr\n// evidence: none\n\n.class spec/UnsupJsrRet 49\n.method public static f (I)I\n  iload_0\n  ireturn\n.end\n");
    FixtureSet s = load();
    assertEquals(List.of(), s.errors());
    Fixture f = s.fixtures().stream().filter(x -> x.ext().equals("asm")).findFirst().orElseThrow();
    assertEquals("spec/UnsupJsrRet", f.primary());
    assertEquals("spec", f.pkg());
    write(tmp, "java/spec/UnsupJsrRet.asm", TreeSupport.read(tmp, "java/spec/UnsupJsrRet.asm").replace(".class spec/UnsupJsrRet 49", ""));
    assertEquals(List.of("no-class"), rules(load().errors()));
  }

  private static final String ASM_FIXTURE =
      "// achates-fixture\n// source: jvm-spec\n// feature: UnsupJsrRet\n// compilers: assembler\n// milestone: M2\n// verdict: REJECT\n"
          + "// reason: UNSUPPORTED_INSN:jsr\n// evidence: none\n\n.class spec/UnsupJsrRet 49\n.method public static f (I)I\n  iload_0\n  ireturn\n.end\n";

  @Test
  void anAsmListingIsNotReadUnderTheOldAsmRoot() {
    copyTree(tmp);
    write(tmp, "asm/spec/UnsupJsrRet.asm", ASM_FIXTURE);
    FixtureSet s = load();
    assertEquals(List.of(), s.errors());
    assertTrue(s.fixtures().stream().noneMatch(x -> x.ext().equals("asm")));
  }

  @Test
  void anAsmListingBelongsToTheJavaDirectoriesOnly() {
    copyTree(tmp);
    write(tmp, "kotlin/spec/UnsupJsrRet.asm", ASM_FIXTURE);
    assertEquals(List.of("location"), rules(load().errors()));
  }

  @Test
  void theClassOfAListingIsInThePackageOfItsDirectory() {
    copyTree(tmp);
    write(tmp, "java/ownership/UnsupJsrRet.asm", ASM_FIXTURE);
    assertTrue(rules(load().errors()).contains("package"));
  }

  @Test
  void aJavaFileAndAListingOfOneStemAreAnError() {
    copyTree(tmp);
    write(tmp, "java/spec/UnsupJsrRet.asm", ASM_FIXTURE);
    write(tmp, "java/spec/UnsupJsrRet.java", TreeSupportHeader.file("UnsupJsrRet").replace("class X", "class UnsupJsrRet"));
    FixtureSet s = load();
    assertEquals(List.of("stem"), rules(s.errors()));
    assertTrue(s.fixtures().stream().anyMatch(x -> x.key().equals("java/spec/UnsupJsrRet.java")));
    assertTrue(s.fixtures().stream().noneMatch(x -> x.ext().equals("asm")));
  }

  /** Header text for the location tests. */
  private static final class TreeSupportHeader {
    static String file(String name) {
      return "// achates-fixture\n// source: jvm-spec\n// feature: " + name + "\n// compilers: javac\n// milestone: M1\n// verdict: ACCEPT\n"
          + "// evidence: diff+monitor\n\npackage spec;\npublic final class X { static int f(int a) { return a; } }\n";
    }
  }
}
