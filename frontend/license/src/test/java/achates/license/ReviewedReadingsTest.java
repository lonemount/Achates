package achates.license;

import static org.junit.jupiter.api.Assertions.*;
import java.nio.charset.StandardCharsets;
import java.util.List;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

@Tag("fast")
class ReviewedReadingsTest {
  @Test
  void committedBytesHashesLinesAndContextAgree() {
    assertEquals(23, ReviewedReadings.all().size());
    for (var r : ReviewedReadings.all()) {
      String text = r.text();
      assertEquals(r.hash(), ReviewedReadings.hash(text.getBytes(StandardCharsets.UTF_8)), r.resource());
      assertSame(r, ReviewedReadings.find(r.kind(), text));
      assertTrue(r.sourceLine() > 0);
      for (var s : r.statements()) {
        String suffix = String.join("\n", java.util.Arrays.copyOfRange(text.split("\n", -1), s.line() - 1, text.split("\n", -1).length));
        assertTrue(suffix.startsWith(s.words()) || suffix.substring(0, suffix.indexOf('\n')).contains(s.words().split("\n")[0])
            && suffix.contains(s.words()), r.resource() + ":" + s.line());
        for (String context : s.context()) assertTrue(text.contains(context), context);
      }
      assertNull(ReviewedReadings.find(r.kind(), text + " "));
      for (var kind : ReviewedReadings.Kind.values()) if (kind != r.kind()) assertNull(ReviewedReadings.find(kind, text));
    }
  }

  private static String record(Rule3Record.Passed statement) {
    try {
      var empty = new Rule3Record.Record(List.of(), List.of());
      return new SourceDocument("Main", "https://example.org/sv-benchmarks", "0".repeat(40), "java/s/Main.java", "MIT", null,
          List.of(new SourceDocument.LicenseFile("LICENSE", "java/LICENSE")), null, null, null, "Main", "s", "s", 0,
          List.of(), 0, 0, empty).render().replace(Rule3Record.render(empty),
              Rule3Record.render(new Rule3Record.Record(List.of(statement.path(), "LICENSES/LicenseRef-in-text-file.txt"), List.of(statement))));
    } catch (Rule3Record.Invalid e) { throw new AssertionError(e); }
  }

  @Test
  void checkUsesReviewedStatementsAndOnlyTheirRecordedContext() {
    var s = ReviewedReadings.all().getFirst().statements().get(1);
    var p = new Rule3Record.Passed("README.md", s.line(), Rule3Record.Kind.SHARE_OF_TREE, List.of(), s.words(), s.context());
    assertEquals(List.of(), Rule3Record.check(record(p)));
    // The format permits a record to show a subset of its known context.
    assertEquals(List.of(), Rule3Record.check(record(new Rule3Record.Passed("NOTICE", 51, p.kind(), List.of(), p.statement(), List.of()))));
    for (var bad : List.of(
        new Rule3Record.Passed("java/README.md", 51, p.kind(), List.of(), p.statement(), List.of()),
        new Rule3Record.Passed("pom.xml", 51, p.kind(), List.of(), p.statement(), List.of()),
        new Rule3Record.Passed("README.md", 50, p.kind(), List.of(), p.statement(), List.of()),
        new Rule3Record.Passed("README.md", 51, p.kind(), List.of(), p.statement() + " ", List.of()),
        new Rule3Record.Passed("README.md", 51, p.kind(), List.of(), p.statement(), List.of("### Java")),
        new Rule3Record.Passed("README.md", 51, Rule3Record.Kind.PATHS_HOLD_NONE, List.of("c/"), p.statement(), List.of()))) {
      assertFalse(Rule3Record.check(record(bad)).isEmpty(), bad.toString());
    }
    assertFalse(Rule3Record.check("- SPDX: MIT\n").isEmpty());
  }

  @Test
  void licenseRefNeedsTheExactReviewedTextAndAByPathFile() {
    String text = ReviewedReadings.all().get(6).text();
    var good = new Rule3Record.Passed(".reuse/dep5", 167, Rule3Record.Kind.LICENSEREF, List.of(text),
        "Files: java/s/\nCopyright: unknown\nLicense: LicenseRef-in-text-file", List.of());
    assertEquals(List.of(), Rule3Record.check(record(good)));
    for (var bad : List.of(
        new Rule3Record.Passed("README.md", 167, good.kind(), good.argument(), good.statement(), List.of()),
        new Rule3Record.Passed(".reuse/dep5", 167, good.kind(), List.of(text + " "), good.statement(), List.of()),
        new Rule3Record.Passed(".license", 167, good.kind(), good.argument(), good.statement(), List.of()),
        new Rule3Record.Passed("../REUSE.toml", 167, good.kind(), good.argument(), good.statement(), List.of()))) {
      assertFalse(Rule3Record.check(record(bad)).isEmpty());
    }
  }

  @Test
  void licenseRefFileMustBelongToACopiedPath() {
    String text = ReviewedReadings.all().get(6).text();
    String annotation = "[[annotations]]\npath = \"**\"\nSPDX-License-Identifier = \"LicenseRef-in-text-file\"";
    for (String path : List.of("REUSE.toml", "java/REUSE.toml", "java/s/REUSE.toml")) {
      var p = new Rule3Record.Passed(path, 1, Rule3Record.Kind.LICENSEREF, List.of(text), annotation, List.of());
      assertEquals(List.of(), Rule3Record.check(record(p)), path);
    }
    for (String path : List.of("c/REUSE.toml", "java/sibling/REUSE.toml", "c/other.c.license")) {
      var p = new Rule3Record.Passed(path, 1, Rule3Record.Kind.LICENSEREF, List.of(text), annotation, List.of());
      assertFalse(Rule3Record.check(record(p)).isEmpty(), path);
    }
    var sidecar = new Rule3Record.Passed("java/s/Main.java.license", 1, Rule3Record.Kind.LICENSEREF, List.of(text),
        "SPDX-License-Identifier: LicenseRef-in-text-file", List.of());
    assertEquals(List.of(), Rule3Record.check(record(sidecar)));
    var licenseSidecar = new Rule3Record.Passed("java/LICENSE.license", 1, sidecar.kind(), sidecar.argument(), sidecar.statement(), List.of());
    assertEquals(List.of(), Rule3Record.check(record(licenseSidecar)));
  }

  @Test
  void recordedEntryMustNameTheReviewedRefAndOnlyCoveringLicenses() {
    String text = ReviewedReadings.all().get(6).text();
    for (String path : List.of(".reuse/dep5", "debian/copyright", "REUSE.toml", "java/s/Main.java.license")) {
      for (String expression : List.of("LicenseRef-in-text-file", "MIT AND LicenseRef-in-text-file",
          "MIT", "GPL-3.0-only", "Apache-2.0 AND LicenseRef-in-text-file", "LicenseRef-other")) {
        String entry = path.endsWith(".license") ? "SPDX-License-Identifier: " + expression
            : path.endsWith("toml") ? "[[annotations]]\npath = '**'\nSPDX-License-Identifier = [\n '" + expression + "',\n]\n"
            : "Files: java/s/\nCopyright: unknown\nLicense: " + expression;
        var p = new Rule3Record.Passed(path, 1, Rule3Record.Kind.LICENSEREF, List.of(text), entry, List.of());
        boolean expected = expression.equals("LicenseRef-in-text-file") || expression.equals("MIT AND LicenseRef-in-text-file");
        assertEquals(expected, Rule3Record.check(record(p)).isEmpty(), path + ": " + expression);
      }
    }
  }

  @Test
  void recordSectionConsumesEveryLineThroughEof() {
    String record = Rule3Record.render(new Rule3Record.Record(List.of(), List.of()));
    for (String line : List.of("* Rule 3 statement: bad", " - Rule 3 statement: bad", "#2019",
        "####### Heading", "###### Heading", "   ### Heading", "  ## Heading", "unrecognized prose", "- Rule 3 read: `README.md` trailing")) {
      assertThrows(Rule3Record.Invalid.class, () -> Rule3Record.parse(record + line + "\n"), line);
    }
    for (String heading : List.of("# Heading", "## Heading", "##")) {
      assertThrows(Rule3Record.Invalid.class, () -> Rule3Record.parse(record + heading + "\nOther section text\n"), heading);
    }
  }

  @Test
  void wholeDocumentCannotHideTheRecordOrTheCopiedPaths() {
    var s = ReviewedReadings.all().getFirst().statements().get(1);
    String good = record(new Rule3Record.Passed("README.md", s.line(), Rule3Record.Kind.SHARE_OF_TREE, List.of(), s.words(), s.context()));
    assertFalse(Rule3Record.check(good.replace("\n", "\r\n")).isEmpty());
    for (String bad : List.of(
        good + "## What rule 3 read ##\n- Rule 3 statement: hidden\n",
        good.replace(Rule3Record.HEADING, "<!--\n" + Rule3Record.HEADING),
        good.replace("- Path: java/s/Main.java", "* Path: java/s/Main.java\n<!--\n- Path: c/other.c\n-->"),
        good.replace("(upstream `java/LICENSE`)", "(upstream `java/LICENSE`) <!-- (upstream `c/X`) -->"),
        good.replace("- Rule 3 read: `README.md`", "- Rule 3 read: `README.md\r- Rule 3 statement: hidden`"))) {
      assertFalse(Rule3Record.check(bad).isEmpty(), bad);
    }
  }

  @Test
  void recordedPatternsMatchFilesAncestorsAndKeptLicenses() {
    String text = ReviewedReadings.all().get(6).text();
    for (String pattern : List.of("java/s/", "java", "java/*", "java/?/Main.java", "java/**/Main.java", "java/LICENSE")) {
      var p = new Rule3Record.Passed(".reuse/dep5", 1, Rule3Record.Kind.LICENSEREF, List.of(text),
          "Files: " + pattern + "\nCopyright: unknown\nLicense: LicenseRef-in-text-file", List.of());
      assertEquals(List.of(), Rule3Record.check(record(p)), pattern);
    }
    var continued = new Rule3Record.Passed(".reuse/dep5", 1, Rule3Record.Kind.LICENSEREF, List.of(text),
        "Files: c/\n java/s/\nCopyright: unknown\nLicense: LicenseRef-in-text-file", List.of());
    assertEquals(List.of(), Rule3Record.check(record(continued)));
  }

  @Test
  void recordedValuesContextAndDuplicateCopyLinesCannotAuthorizeARef() {
    String text = ReviewedReadings.all().get(6).text();
    String entry = "Files: java/s/\nCopyright: unknown\nLicense: LicenseRef-in-text-file";
    var p = new Rule3Record.Passed(".reuse/dep5", 1, Rule3Record.Kind.LICENSEREF, List.of(text), entry, List.of());
    for (String changed : List.of(entry.replace("unknown", "unknown\n GPL"), entry.replace("java/s/", "c/"),
        entry.replace("java/s/", "/java/s/"))) {
      assertFalse(Rule3Record.check(record(new Rule3Record.Passed(p.path(), 1, p.kind(), p.argument(), changed, List.of()))).isEmpty());
    }
    assertFalse(Rule3Record.check(record(new Rule3Record.Passed(p.path(), 1, p.kind(), p.argument(), entry, List.of("## GPL")))).isEmpty());
    for (String duplicate : List.of("- Path: c/other.c", "- License files: `X` (upstream `c/X`)")) {
      assertFalse(Rule3Record.check("<!--\n" + duplicate + "\n-->\n" + record(p)).isEmpty());
    }
  }
}
