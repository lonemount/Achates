package achates.adapt;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertTrue;

import achates.fixture.Compilers;
import achates.fixture.HeaderParser;
import achates.license.PublicLicenses;
import java.io.IOException;
import java.io.PrintWriter;
import java.io.StringWriter;
import java.lang.reflect.InvocationTargetException;
import java.net.URL;
import java.net.URLClassLoader;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.List;
import java.util.Set;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;

/** The adapter over stand-in upstream trees: the license rules, the rewrite, the output and the gate's check of it. */
class AdapterTest {
  private static final Pin PIN = new Pin("https://example.org/sv-benchmarks", "0123456789abcdef0123456789abcdef01234567", List.of("jbmc-regression"));
  private static final String PROGRAM = """
      import org.sosy_lab.sv_benchmarks.Verifier;

      public class Main {
        public static void main(String[] args) {
          int i = Verifier.nondetInt();
          try {
            int j = 10 / i;
          } catch (ArithmeticException exc) {
            assert false;
          }
        }
      }
      """;

  @TempDir Path tmp;

  private static String text(String id) throws IOException {
    try (var in = AdapterTest.class.getResourceAsStream("/spdx/text/" + id + ".txt")) {
      return new String(in.readAllBytes(), StandardCharsets.UTF_8);
    }
  }

  private Path up() {
    return tmp.resolve("up");
  }

  private void write(String rel, String content) throws IOException {
    Path p = up().resolve(rel);
    Files.createDirectories(p.getParent());
    Files.writeString(p, content, StandardCharsets.UTF_8);
  }

  private void task(String set, String name, String source) throws IOException {
    write("java/" + set + "/" + name + "/Main.java", source);
  }

  private Adapter.Summary run(Path out, boolean allReasons) throws IOException {
    return Adapter.run(new Adapter.Config(up(), PIN, List.of("jbmc-regression"), Set.of(), out, false, allReasons), new PrintWriter(new StringWriter()));
  }

  private Adapter.Summary run() throws IOException {
    return run(tmp.resolve("out"), false);
  }

  private static String reason(Adapter.Summary s, String task) {
    return s.skipped().stream().filter(k -> k.task().equals(task)).findFirst().orElseThrow(() -> new AssertionError("not skipped: " + task + ": " + s)).reason();
  }

  @Test
  void aTaskUnderAnMitFileIsAdaptedAndTheGateChecksItsDirectory() throws Exception {
    write("java/jbmc-regression/LICENSE", text("MIT"));
    write("java/jbmc-regression/ArithmeticException1.yml", """
        properties:
          - property_file: ../properties/valid-assert.prp
            expected_verdict: false
          - property_file: ../properties/no-runtime-exception.prp
            expected_verdict: true
        """);
    task("jbmc-regression", "ArithmeticException1", PROGRAM);
    Path out = tmp.resolve("repo/tests/fixtures/public");
    Adapter.Summary s = run(out, false);
    assertEquals(1, s.written().size(), s.toString());
    Path dir = out.resolve("jbmc-regression/ArithmeticException1");
    assertEquals(text("MIT"), Files.readString(dir.resolve("LICENSE")));
    String source = Files.readString(dir.resolve("SOURCE.md"));
    assertTrue(source.contains("- SPDX: MIT\n"), source);
    assertTrue(source.contains("- Commit: " + PIN.commit() + "\n"), source);
    assertTrue(source.contains("valid-assert = false, no-runtime-exception = true"), source);
    String java = Files.readString(dir.resolve("ArithmeticException1.java"));
    assertTrue(java.startsWith("// achates-fixture\n// source: public:jbmc-regression\n// feature: ArithmeticException1\n// compilers: javac, ecj\n// milestone: M4\n\n"), java);
    assertTrue(java.contains("package jbmc_regression;\n"), java);
    assertTrue(java.contains("public static void entry(int nondet0) {"), java);
    assertTrue(java.contains("{ if (!(false)) throw new AssertionError(); }"), java);
    // The gate's check of public fixtures accepts the directory.
    List<PublicLicenses.Entry> entries = PublicLicenses.check(tmp.resolve("repo"));
    assertEquals(1, entries.size());
    assertTrue(entries.get(0).ok(), entries.toString());
    // Once the test writer adds a verdict, the header is a fixture header.
    String withVerdict = java.replace("// milestone: M4\n", "// milestone: M4\n// verdict: ACCEPT\n// evidence: diff+monitor\n");
    HeaderParser.Result header = HeaderParser.parse("ArithmeticException1.java", withVerdict, "java");
    assertTrue(header.errors().isEmpty(), header.errors().toString());
  }

  @Test
  void anAssertionFailureShowsAsAnAssertionErrorThatLeavesEntry() throws Exception {
    write("java/jbmc-regression/LICENSE", text("MIT"));
    task("jbmc-regression", "ArithmeticException1", PROGRAM);
    task("jbmc-regression", "Clamp", """
        import org.sosy_lab.sv_benchmarks.Verifier;
        public class Main {
          public static void main(String[] args) {
            int x = Verifier.nondetInt();
            Verifier.assume(x >= 0);
            assert x != 7 : "seven";
          }
        }
        """);
    Path out = tmp.resolve("out");
    assertEquals(2, run(out, false).written().size());
    Path classes = Files.createDirectories(tmp.resolve("classes"));
    Path src = out.resolve("jbmc-regression/ArithmeticException1/ArithmeticException1.java");
    assertEquals(List.of(), Compilers.compile("javac", src, classes));
    try (URLClassLoader loader = new URLClassLoader(new URL[] {classes.toUri().toURL()})) {
      var entry = loader.loadClass("jbmc_regression.ArithmeticException1").getMethod("entry", int.class);
      // The division by zero is caught, and the assertion in the handler fails.
      var e = assertThrows(InvocationTargetException.class, () -> entry.invoke(null, 0));
      assertTrue(e.getCause() instanceof AssertionError, String.valueOf(e.getCause()));
      entry.invoke(null, 5);
    }
    Path classes2 = Files.createDirectories(tmp.resolve("classes2"));
    Path src2 = out.resolve("jbmc-regression/Clamp/Clamp.java");
    assertEquals(List.of(), Compilers.compile("javac", src2, classes2));
    try (URLClassLoader loader = new URLClassLoader(new URL[] {classes2.toUri().toURL()})) {
      var entry = loader.loadClass("jbmc_regression.Clamp").getMethod("entry", int.class);
      var e = assertThrows(InvocationTargetException.class, () -> entry.invoke(null, 7));
      assertEquals("seven", e.getCause().getMessage());
      entry.invoke(null, -3); // the assumption does not hold: the run stops
      entry.invoke(null, 4);
    }
  }

  @Test
  void theOutputIsTheSameTwice() throws Exception {
    write("java/jbmc-regression/LICENSE", text("MIT"));
    task("jbmc-regression", "A", PROGRAM);
    task("jbmc-regression", "B", PROGRAM.replace("10 / i", "12 / i"));
    run(tmp.resolve("one"), false);
    run(tmp.resolve("two"), false);
    for (String f : List.of("SKIPPED.md", "ADAPTED.md", "jbmc-regression/A/A.java", "jbmc-regression/B/SOURCE.md", "jbmc-regression/B/LICENSE")) {
      assertEquals(Files.readString(tmp.resolve("one").resolve(f)), Files.readString(tmp.resolve("two").resolve(f)), f);
    }
  }

  @Test
  void aProgramWithNoLicenseFileIsSkippedAndLogged() throws Exception {
    task("jbmc-regression", "NoLicense", PROGRAM);
    Adapter.Summary s = run();
    assertEquals(0, s.written().size());
    assertTrue(reason(s, "NoLicense").startsWith("LICENSE_MISSING"), s.toString());
    String md = Files.readString(tmp.resolve("out/SKIPPED.md"));
    assertTrue(md.contains("| NoLicense | jbmc-regression | LICENSE_MISSING"), md);
  }

  @Test
  void aLicenseFileThatIsNotListedSkipsEveryProgramItCovers() throws Exception {
    write("java/jbmc-regression/LICENSE", "All rights reserved. Do what you like, but ask first.\n");
    task("jbmc-regression", "A", PROGRAM);
    assertTrue(reason(run(), "A").startsWith("LICENSE_UNCLEAR"));
  }

  @Test
  void theNearestAncestorWithALicenseFileCoversAndTheOwnDirectoryComesFirst() throws Exception {
    write("java/LICENSE", text("ISC"));
    write("java/jbmc-regression/LICENSE", text("MIT"));
    task("jbmc-regression", "A", PROGRAM);
    write("java/jbmc-regression/B/LICENSE", text("Unlicense"));
    write("java/jbmc-regression/B/Main.java", PROGRAM);
    Adapter.Summary s = run();
    assertEquals(2, s.written().size(), s.toString());
    assertEquals(List.of("MIT"), s.written().stream().filter(w -> w.task().equals("A")).findFirst().orElseThrow().license());
    assertEquals(List.of("Unlicense"), s.written().stream().filter(w -> w.task().equals("B")).findFirst().orElseThrow().license());
  }

  @Test
  void twoLicenseFilesThatApplyTogetherAreAnAnd() throws Exception {
    write("java/jbmc-regression/LICENSE-MIT", text("MIT"));
    write("java/jbmc-regression/LICENSE-ISC", text("ISC"));
    task("jbmc-regression", "A", PROGRAM);
    Path out = tmp.resolve("repo/tests/fixtures/public");
    Adapter.Summary s = run(out, false);
    assertEquals(List.of("MIT", "ISC"), s.written().get(0).license());
    assertTrue(Files.readString(out.resolve("jbmc-regression/A/SOURCE.md")).contains("- SPDX: MIT AND ISC\n"));
    assertTrue(PublicLicenses.check(tmp.resolve("repo")).get(0).ok());
  }

  @Test
  void aChoiceInAnUnreviewedHeaderIsUnclear() throws Exception {
    write("java/jbmc-regression/LICENSE-MIT", text("MIT"));
    write("java/jbmc-regression/LICENSE-ISC", text("ISC"));
    task("jbmc-regression", "A", "// SPDX-License-Identifier: ISC OR MIT\n" + PROGRAM);
    Path out = tmp.resolve("repo/tests/fixtures/public");
    Adapter.Summary s = run(out, false);
    assertTrue(reason(s, "A").startsWith("LICENSE_UNCLEAR"), s.toString());
  }

  @Test
  void aChoiceThatIsNotTheSetOfTheLicenseFilesIsSkipped() throws Exception {
    write("java/jbmc-regression/LICENSE-MIT", text("MIT"));
    write("java/jbmc-regression/LICENSE-ISC", text("ISC"));
    task("jbmc-regression", "A", "// SPDX-License-Identifier: MIT OR BSD-3-Clause\n" + PROGRAM);
    String r = reason(run(), "A");
    assertTrue(r.startsWith("LICENSE_UNCLEAR"), r);
  }

  @Test
  void aHeaderThatNamesAnotherLicenseSkipsTheProgram() throws Exception {
    write("java/jbmc-regression/LICENSE", text("MIT"));
    task("jbmc-regression", "Gpl", "/* This program is licensed under the GNU General Public License. */\n" + PROGRAM);
    task("jbmc-regression", "Spdx", "// SPDX-License-Identifier: Apache-2.0\n" + PROGRAM);
    task("jbmc-regression", "Words", "// Licensed under the Frobnicator Terms.\n" + PROGRAM);
    task("jbmc-regression", "Fine", "// package gov.nasa.jpf.symbc;\n" + PROGRAM);
    Adapter.Summary s = run();
    assertTrue(reason(s, "Gpl").startsWith("LICENSE_UNCLEAR"), s.toString());
    assertTrue(reason(s, "Spdx").startsWith("LICENSE_UNCLEAR"), s.toString());
    assertTrue(reason(s, "Words").startsWith("LICENSE_UNCLEAR"), s.toString());
    assertEquals(List.of("Fine"), s.written().stream().map(Adapter.Written::task).toList());
  }

  @Test
  void aReadmeAnywhereBetweenTheRootAndTheProgramIsRead() throws Exception {
    write("java/jbmc-regression/LICENSE", text("MIT"));
    write("README.md", "Most of the programs are under the GPL.\n");
    task("jbmc-regression", "A", PROGRAM);
    Adapter.Summary s = run();
    String r = reason(s, "A");
    assertTrue(r.startsWith("LICENSE_UNCLEAR"), r);
    assertEquals("README.md", s.skipped().get(0).file());
  }

  @Test
  void evenPlainProseNeedsAReviewedReading() throws Exception {
    write("java/jbmc-regression/LICENSE", text("MIT"));
    write("README.md", "# Benchmarks\n\nTasks for verifiers.\n");
    write("java/jbmc-regression/README.txt", "Taken from a regression suite.\n");
    task("jbmc-regression", "A", PROGRAM);
    assertTrue(reason(run(), "A").startsWith("LICENSE_UNCLEAR"));
  }

  @Test
  void aReadmeWithAWordOfLicenseItsNamesDoNotAccountForIsUnclear() throws Exception {
    write("java/jbmc-regression/LICENSE", text("MIT"));
    write("java/jbmc-regression/README.txt", "The programs are under different licenses.\n");
    task("jbmc-regression", "A", PROGRAM);
    String r = reason(run(), "A");
    assertTrue(r.startsWith("LICENSE_UNCLEAR"), r);
  }

  @Test
  void aLicenseFileThatIsALinkIsReadAndCopiedAsAFile() throws Exception {
    write("LICENSES/MIT.txt", text("MIT"));
    Path link = up().resolve("java/jbmc-regression/LICENSE.MIT.txt");
    Files.createDirectories(link.getParent());
    Files.createSymbolicLink(link, Path.of("../../LICENSES/MIT.txt"));
    task("jbmc-regression", "A", PROGRAM);
    Path out = tmp.resolve("out");
    assertEquals(1, run(out, false).written().size());
    Path copy = out.resolve("jbmc-regression/A/LICENSE.MIT.txt");
    assertFalse(Files.isSymbolicLink(copy));
    assertEquals(text("MIT"), Files.readString(copy));
  }

  @Test
  void aLicenseLinkThatLeavesTheTreeIsNotFollowed() throws Exception {
    Files.writeString(tmp.resolve("outside.txt"), text("MIT"));
    Path link = up().resolve("java/jbmc-regression/LICENSE");
    Files.createDirectories(link.getParent());
    Files.createSymbolicLink(link, tmp.resolve("outside.txt"));
    task("jbmc-regression", "A", PROGRAM);
    String r = reason(run(), "A");
    assertTrue(r.startsWith("LICENSE_UNCLEAR") && r.contains("outside the upstream tree"), r);
  }

  @Test
  void anApacheNoticeFileIsKept() throws Exception {
    write("java/jbmc-regression/LICENSE", text("Apache-2.0"));
    write("java/jbmc-regression/NOTICE", achates.license.ReviewedReadings.all().get(2).text());
    task("jbmc-regression", "A", PROGRAM);
    Path out = tmp.resolve("out");
    assertEquals(1, run(out, false).written().size());
    assertEquals(achates.license.ReviewedReadings.all().get(2).text(), Files.readString(out.resolve("jbmc-regression/A/NOTICE")));
  }

  @Test
  void whatCannotBeAdaptedIsSkippedWithItsReason() throws Exception {
    write("java/jbmc-regression/LICENSE", text("MIT"));
    write("java/jbmc-regression/Two/Main.java", PROGRAM);
    write("java/jbmc-regression/Two/Other.java", "class Other {}\n");
    task("jbmc-regression", "Loop", PROGRAM.replace("int i = Verifier.nondetInt();", "int i = 0; while (i < 3) { i += Verifier.nondetInt(); }"));
    task("jbmc-regression", "Broken", PROGRAM.replace("10 / i", "10 / undefinedName"));
    write("java/jbmc-regression/Empty/notes.txt", "none\n");
    task("jbmc-regression", "Fine", PROGRAM);
    Adapter.Summary s = run();
    assertTrue(reason(s, "Two").startsWith("MULTI_FILE"));
    assertTrue(reason(s, "Loop").startsWith("NONDET_REPEATED"));
    assertTrue(reason(s, "Broken").startsWith("COMPILE_ERROR: javac"), reason(s, "Broken"));
    assertTrue(reason(s, "Empty").startsWith("NO_JAVA"));
    assertEquals(List.of("Fine"), s.written().stream().map(Adapter.Written::task).toList());
  }

  @Test
  void twoTasksThatTakeTheSameClassNameAreNotBothWritten() throws Exception {
    write("java/jbmc-regression/LICENSE", text("MIT"));
    task("jbmc-regression", "a-b", PROGRAM);
    task("jbmc-regression", "a_b", PROGRAM);
    Adapter.Summary s = run();
    assertEquals(List.of("a-b"), s.written().stream().map(Adapter.Written::task).toList());
    assertTrue(reason(s, "a_b").startsWith("NAME_COLLISION"));
    assertEquals("AB", Adapter.origClass("a-b"));
    assertEquals("T1abc", Adapter.origClass("1abc"));
    assertEquals("jbmc_regression", Adapter.packageOf("jbmc-regression"));
  }

  @Test
  void aReviewedSidecarIsKeptBesideTheAdaptedSourceAndListedInTheRecord() throws Exception {
    write("java/jbmc-regression/LICENSE", text("MIT"));
    task("jbmc-regression", "Sidecar", PROGRAM);
    String sidecar = "SPDX-License-Identifier: MIT\nSPDX-FileCopyrightText: unknown\n";
    write("java/jbmc-regression/Sidecar/Main.java.license", sidecar);
    Path out = tmp.resolve("repo/tests/fixtures/public");
    assertEquals(1, run(out, false).written().size());
    Path dir = out.resolve("jbmc-regression/Sidecar");
    assertEquals(sidecar, Files.readString(dir.resolve("Sidecar.java.license")));
    assertTrue(Files.readString(dir.resolve("SOURCE.md")).contains("- Rule 3 read: `java/jbmc-regression/Sidecar/Main.java.license`"));
    assertTrue(PublicLicenses.check(tmp.resolve("repo")).getFirst().ok());
  }

  @Test
  void allReasonsListsTheOthersAfterTheFirst() throws Exception {
    write("README.md", "Under the GPL.\n");
    task("jbmc-regression", "A", PROGRAM);
    Adapter.Summary s = run(tmp.resolve("out"), true);
    String r = reason(s, "A");
    assertTrue(r.startsWith("LICENSE_MISSING") && r.contains("; also: "), r);
  }

  @Test
  void aCheckoutThatIsNotAtThePinIsRefused() throws Exception {
    write("java/jbmc-regression/LICENSE", text("MIT"));
    IOException e = assertThrows(IOException.class, () -> Adapter.run(new Adapter.Config(up(), PIN, List.of("jbmc-regression"), Set.of(), tmp.resolve("out"), true, false),
        new PrintWriter(new StringWriter())));
    assertTrue(e.getMessage().contains("not a git checkout") || e.getMessage().contains("pins"), e.getMessage());
  }

  @Test
  void aSetThatIsNotThereIsAnError() throws Exception {
    Files.createDirectories(up().resolve("java"));
    assertThrows(IOException.class, () -> Adapter.run(new Adapter.Config(up(), PIN, List.of("nope"), Set.of(), tmp.resolve("out"), false, false),
        new PrintWriter(new StringWriter())));
  }

  @Test
  void theTaskFilterReadsOnlyTheTasksNamed() throws Exception {
    write("java/jbmc-regression/LICENSE", text("MIT"));
    task("jbmc-regression", "A", PROGRAM);
    task("jbmc-regression", "B", PROGRAM);
    Adapter.Summary s = Adapter.run(new Adapter.Config(up(), PIN, List.of("jbmc-regression"), Set.of("B"), tmp.resolve("out"), false, false), new PrintWriter(new StringWriter()));
    assertEquals(List.of("B"), s.written().stream().map(Adapter.Written::task).toList());
  }
}
