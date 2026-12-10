package achates.adapt;

import static org.junit.jupiter.api.Assertions.*;
import achates.license.LicenseMatcher;
import achates.license.ReviewedReadings;
import achates.license.Rule3Record;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.List;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;

@Tag("fast")
class ReadLicensesTest {
  @TempDir Path root;
  private static final String FILE = "java/jpf-regression/Task/Main.java";
  private static final String CODE = "public class Main {}\n";

  private void write(String path, String text) throws Exception {
    Path p = root.resolve(path);
    Files.createDirectories(p.getParent());
    Files.writeString(p, text);
  }

  private Licensing.Result decide(String license, String source) throws Exception {
    try (var in = getClass().getResourceAsStream("/spdx/text/" + license + ".txt")) {
      write("java/jpf-regression/LICENSE", new String(in.readAllBytes(), java.nio.charset.StandardCharsets.UTF_8));
    }
    write(FILE, source);
    return Licensing.decide(new Upstream(root), root.resolve(FILE), source, source.indexOf("public class"),
        LicenseMatcher.pinned(), null);
  }

  @Test
  void pinnedTextsHeaderAndDep5ProduceBothRecordLines() throws Exception {
    var readings = ReviewedReadings.all();
    write("README.md", readings.get(0).text());
    write("java/README.md", readings.get(1).text());
    write("java/jpf-regression/README.txt", readings.get(2).text());
    write("LICENSES/LicenseRef-in-text-file.txt", readings.get(6).text());
    write(".reuse/dep5", "Format: format\n\nFiles: java/jpf-regression/\nCopyright: unknown\nLicense: LicenseRef-in-text-file\n");
    String source = readings.get(3).text() + "\n" + readings.get(4).text() + "\n" + readings.get(5).text() + "\n" + CODE;
    var result = decide("Apache-2.0", source);
    assertNull(result.skip(), String.valueOf(result.skip()));
    var record = result.taken().record();
    assertEquals(List.of(Rule3Record.Kind.SHARE_OF_TREE, Rule3Record.Kind.LICENSEREF),
        record.passed().stream().map(Rule3Record.Passed::kind).toList());
    assertEquals(List.of(), Rule3Record.check(new achates.license.SourceDocument("Main", "https://example.org/sv-benchmarks", "0".repeat(40),
        FILE, "Apache-2.0", null, List.of(new achates.license.SourceDocument.LicenseFile("LICENSE", "LICENSE")), null, null, null,
        "Main", "s", "s", 0, List.of(), 0, 0, record).render()));
    // Known bytes below the root fail case 1, including NOTICE/COPYRIGHT aliases.
    Files.delete(root.resolve("README.md"));
    write("java/NOTICE", readings.get(0).text());
    assertEquals("LICENSE_CONTRADICTION", decide("Apache-2.0", source).skip().code());
  }

  @Test
  void coveringLicensesAndHeaderEscapesAreCheckedMechanically() throws Exception {
    String header = ReviewedReadings.all().get(4).text();
    assertEquals("LICENSE_CONTRADICTION", decide("MIT", header + "\n" + CODE).skip().code());
    assertNull(decide("Apache-2.0", header + "\n" + CODE).skip());
    assertEquals("LICENSE_UNCLEAR", decide("Apache-2.0", header + " " + "\n// " + "\\" + "u002f\n" + CODE).skip().code());
    assertEquals("LICENSE_UNCLEAR", decide("Apache-2.0", header.replace("United", "united") + "\n" + CODE).skip().code());
    write("README.md", ReviewedReadings.all().get(1).text());
    assertEquals("LICENSE_CONTRADICTION", decide("MIT", CODE).skip().code());
  }

  @Test
  void unreviewedTextOfEveryProseKindIsUnclearAndReportsItsHash() throws Exception {
    for (String path : List.of("README.md", "NOTICE", "COPYRIGHT", "pom.xml", "MANIFEST.MF", "build.gradle.kts")) {
      write(path, "Plain words\n");
      var skip = decide("MIT", CODE).skip();
      assertEquals("LICENSE_UNCLEAR", skip.code(), path);
      assertTrue(skip.detail().contains("SHA-256"), skip.toString());
      Files.delete(root.resolve(path));
    }
    for (var r : ReviewedReadings.all()) {
      assertNull(ReviewedReadings.find(r.kind(), r.text() + "x"));
    }
  }

  @Test
  void everyMatchingParagraphCountsAndLicenseRefBytesCannotDrift() throws Exception {
    String header = "Format: format\n\n";
    String paragraph = "Files: java/*\nCopyright: unknown\nLicense: ";
    write(".reuse/dep5", header + paragraph + "Apache-2.0\n\n" + paragraph + "MIT\n");
    assertEquals("LICENSE_CONTRADICTION", decide("MIT", CODE).skip().code());
    write(".reuse/dep5", header + paragraph + "LicenseRef-in-text-file\n");
    write("LICENSES/LicenseRef-in-text-file.txt", ReviewedReadings.all().get(6).text());
    assertNull(decide("MIT", CODE).skip());
    write("LICENSES/LicenseRef-in-text-file.txt", ReviewedReadings.all().get(6).text() + " ");
    var skip = decide("MIT", CODE).skip();
    assertEquals("LICENSE_UNCLEAR", skip.code());
    assertTrue(skip.detail().contains("SHA-256"));
    Files.delete(root.resolve("LICENSES/LicenseRef-in-text-file.txt"));
    assertEquals("LICENSE_UNCLEAR", decide("MIT", CODE).skip().code());
  }

  @Test
  void danglingRule3LinksInStandInTreesAreUnclearRatherThanAbsent() throws Exception {
    Files.createDirectories(root.resolve(".reuse"));
    Files.createSymbolicLink(root.resolve(".reuse/dep5"), Path.of("missing"));
    assertEquals("LICENSE_UNCLEAR", decide("MIT", CODE).skip().code());
    Files.delete(root.resolve(".reuse/dep5"));
    Files.createSymbolicLink(root.resolve("NOTICE"), Path.of("missing"));
    assertEquals("LICENSE_UNCLEAR", decide("MIT", CODE).skip().code());
  }

  @Test
  void proseSuffixesCannotHideTextsOrBreakTheVerbatimRecordPath() throws Exception {
    for (String path : List.of("README.md\n", "NOTICE.txt\r", "COPYRIGHT.`")) {
      assertTrue(ReviewedReadings.proseName(path));
      write(path, ReviewedReadings.all().get(2).text());
      assertEquals("LICENSE_UNCLEAR", decide("MIT", CODE).skip().code(), path);
      Files.delete(root.resolve(path));
    }
    assertNull(decide("MIT", CODE).skip());
    write("java/jpf-regression/Task/LICENSE.txt\n", "GNU GENERAL PUBLIC LICENSE\nVersion 3\n");
    assertEquals("LICENSE_UNCLEAR", decide("MIT", CODE).skip().code());
    Files.delete(root.resolve("java/jpf-regression/Task/LICENSE.txt\n"));
    String badFile = "java/jpf-regression/Task`/Main.java";
    write(badFile, CODE);
    assertEquals("LICENSE_UNCLEAR", Licensing.decide(new Upstream(root), root.resolve(badFile), CODE, 0,
        LicenseMatcher.pinned(), null).skip().code());
  }

  @Test
  void sidecarIsCopiedOnlyAfterAWholeFileParseAndAReviewedCopyrightValue() throws Exception {
    write(FILE + ".license", "SPDX-License-Identifier: MIT\nSPDX-FileCopyrightText: unknown\n");
    var result = decide("MIT", CODE);
    assertNull(result.skip());
    assertEquals(root.resolve(FILE + ".license"), result.taken().dotLicense());
    write(FILE + ".license", "SPDX-License-Identifier: MIT\nSPDX-FileCopyrightText: someone\n");
    assertEquals("LICENSE_UNCLEAR", decide("MIT", CODE).skip().code());
    write(FILE + ".license", "SPDX-License-Identifier: Apache-2.0\n");
    assertEquals("LICENSE_CONTRADICTION", decide("MIT", CODE).skip().code());
  }
}
