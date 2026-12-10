package achates.license;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertTrue;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.List;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;

/** The name rule, the {@code SOURCE.md} lines and the gate's check, on stand-in trees. */
@Tag("fast")
class PublicLicensesTest {
  @TempDir Path root;

  private static String text(String id) {
    return LicenseMatcher.resource("/spdx/text/" + id + ".txt");
  }

  private Path program(String set, String name, String sourceMd, String... nameAndText) throws IOException {
    Path dir = root.resolve("tests/fixtures/public").resolve(set).resolve(name);
    Files.createDirectories(dir);
    Files.writeString(dir.resolve(name + ".java"), "// source: public:" + set + "\n");
    if (sourceMd != null) {
      Files.writeString(dir.resolve("SOURCE.md"), sourceMd);
    }
    for (int i = 0; i < nameAndText.length; i += 2) {
      Files.writeString(dir.resolve(nameAndText[i]), nameAndText[i + 1]);
    }
    return dir;
  }

  private static String source(String spdx) {
    try {
      return new SourceDocument("A", "https://example.org/x", "0".repeat(40), "A.java", spdx,
          spdx.contains(" OR ") ? "MIT" : null, List.of(new SourceDocument.LicenseFile("LICENSE", "LICENSE")),
          null, null, null, "A", "s", "s", 0, List.of(), 0, 0, new Rule3Record.Record(List.of(), List.of())).render();
    } catch (Rule3Record.Invalid e) { throw new AssertionError(e); }
  }

  private PublicLicenses.Entry only() throws IOException {
    List<PublicLicenses.Entry> entries = PublicLicenses.check(root);
    assertEquals(1, entries.size());
    return entries.get(0);
  }

  // ---- the name rule -----------------------------------------------------------------------------------------------------------------------------------

  @Test
  void licenseFilesAreFoundByTheirNames() {
    for (String n : List.of("LICENSE", "license", "License.txt", "LICENSE.md", "LICENCE", "COPYING", "COPYING.LESSER", "UNLICENSE", "LICENSE-MIT", "LICENSE-APACHE",
        "LICENSE.jzlib.txt", "LICENSE-notice.md", "LICENSE.header", "copying.txt", "LICENSE.txt\n")) {
      assertTrue(LicenseFiles.isLicenseFileName(n), n);
    }
    for (String n : List.of("LICENSES", "LICENSEE.txt", "SOURCE.md", "NOTICE", "README", "MyLICENSE", "COPYINGS", "Foo.java", "")) {
      assertFalse(LicenseFiles.isLicenseFileName(n), n);
    }
  }

  // ---- SOURCE.md ---------------------------------------------------------------------------------------------------------------------------------------

  @Test
  void sourceMdLinesAreRead() throws Exception {
    assertEquals(new SourceMd(List.of("MIT"), false, null), SourceMd.parse("- SPDX: MIT\n"));
    assertEquals(new SourceMd(List.of("MIT"), false, null), SourceMd.parse("SPDX: MIT"));
    assertEquals(new SourceMd(List.of("MIT"), false, null), SourceMd.parse("* **SPDX:** `MIT`\r\n"));
    assertEquals(new SourceMd(List.of("MIT", "Apache-2.0"), false, null), SourceMd.parse("- SPDX: MIT AND Apache-2.0\n"));
    SourceMd choice = SourceMd.parse("- SPDX: MIT OR GPL-2.0-only\n- Taken: MIT\n");
    assertEquals(List.of("MIT"), choice.effective());
    assertTrue(choice.choice());
  }

  @Test
  void sourceMdLinesThatAreWrongAreRefused() {
    for (String bad : List.of("", "no licence here", "SPDX: MIT\nSPDX: ISC", "SPDX: ", "SPDX: MIT OR ISC", "SPDX: MIT OR ISC\nTaken: Apache-2.0",
        "SPDX: MIT\nTaken: MIT", "SPDX: MIT AND ISC OR Apache-2.0", "SPDX: GPL-2.0-only WITH Classpath-exception-2.0", "SPDX: (MIT)", "SPDX: MIT  AND ISC",
        "SPDX: MIT OR ISC\nTaken: MIT\nTaken: ISC")) {
      assertThrows(SourceMd.Invalid.class, () -> SourceMd.parse(bad), bad);
    }
  }

  // ---- the check ---------------------------------------------------------------------------------------------------------------------------------------

  @Test
  void aTreeWithNoPublicFixturesPasses() throws Exception {
    assertEquals(List.of(), PublicLicenses.check(root));
    Files.createDirectories(root.resolve("tests/fixtures/public"));
    assertEquals(List.of(), PublicLicenses.check(root));
  }

  @Test
  void aProgramWithItsLicenseFileAndItsSourceMdPasses() throws Exception {
    program("algorithms", "Gcd", source("MIT"), "LICENSE", text("MIT"));
    PublicLicenses.Entry e = only();
    assertEquals(List.of(), e.errors());
    assertEquals("tests/fixtures/public/algorithms/Gcd", e.dir());
    assertEquals(List.of("MIT"), e.ids());
  }

  @Test
  void everyListedLicenseIsAccepted() throws Exception {
    for (String id : LicenseMatcher.ALLOWLIST) {
      program("s", "P" + id.replace("-", "").replace(".", ""), source(id), "LICENSE.txt", text(id));
    }
    for (PublicLicenses.Entry e : PublicLicenses.check(root)) {
      assertTrue(e.ok(), e.toString());
    }
  }

  @Test
  void aProgramWithNoLicenseFileFails() throws Exception {
    program("s", "A", source("MIT"));
    assertTrue(only().errors().get(0).contains("no license file"), only().toString());
  }

  @Test
  void aProgramWithNoSourceMdFails() throws Exception {
    program("s", "A", null, "LICENSE", text("MIT"));
    assertEquals(List.of("no SOURCE.md"), only().errors());
  }

  @Test
  void aLicenseFileThatIsNoListedLicenseFails() throws Exception {
    program("s", "A", source("MIT"), "LICENSE", "GNU GENERAL PUBLIC LICENSE\nVersion 3\n");
    assertTrue(only().errors().get(0).startsWith("LICENSE: the text matches no listed license"), only().toString());
  }

  @Test
  void aNoticeThatIsNamedLikeALicenseFileFails() throws Exception {
    program("s", "A", source("MIT"), "LICENSE", text("MIT"), "LICENSE-notice.md", "This code is under the MIT license, see LICENSE.\n");
    assertTrue(only().errors().get(0).startsWith("LICENSE-notice.md: "), only().toString());
  }

  @Test
  void aSourceMdThatNamesAnotherLicenseThanTheFileFails() throws Exception {
    program("s", "A", source("ISC"), "LICENSE", text("MIT"));
    assertTrue(only().errors().get(0).contains("SOURCE.md names ISC, and the license files are MIT"), only().toString());
  }

  @Test
  void aSourceMdThatNamesALicenseOffTheListFails() throws Exception {
    program("s", "A", source("GPL-2.0-only"), "LICENSE", text("MIT"));
    assertTrue(only().errors().get(0).contains("GPL-2.0-only is not on the allowlist"), only().toString());
  }

  @Test
  void aSourceMdWithNoSpdxLineFails() throws Exception {
    program("s", "A", "# SOURCE\n\nMIT licensed.\n", "LICENSE", text("MIT"));
    assertTrue(only().errors().get(0).contains("no line 'SPDX: <identifier>'"), only().toString());
  }

  @Test
  void twoLicenseFilesApplyTogether() throws Exception {
    program("s", "A", source("MIT AND Apache-2.0"), "LICENSE-MIT", text("MIT"), "LICENSE-APACHE", text("Apache-2.0"));
    assertTrue(only().ok(), only().toString());
    // naming one of them is not enough
    program("s", "B", source("MIT"), "LICENSE-MIT", text("MIT"), "LICENSE-APACHE", text("Apache-2.0"));
    assertEquals(1, PublicLicenses.check(root).stream().filter(e -> !e.ok()).count());
  }

  @Test
  void aChoiceNamesTheOneTaken() throws Exception {
    program("s", "A", source("MIT OR Apache-2.0"), "LICENSE-MIT", text("MIT"), "LICENSE-APACHE", text("Apache-2.0"));
    assertTrue(only().ok(), only().toString());
  }

  @Test
  void aChoiceWithAFileOutsideItsAlternativesFails() throws Exception {
    program("s", "A", source("MIT OR ISC"), "LICENSE-MIT", text("MIT"), "LICENSE-APACHE", text("Apache-2.0"));
    assertFalse(only().ok());
  }

  @Test
  void aFileThatIsNotUtf8Fails() throws Exception {
    Path dir = program("s", "A", source("MIT"));
    Files.write(dir.resolve("LICENSE"), new byte[] {(byte) 0xC3, (byte) 0x28, 'M', 'I', 'T'});
    assertTrue(only().errors().get(0).contains("not valid UTF-8"), only().toString());
  }

  @Test
  void onlyTheDirectoriesTwoLevelsDownAreChecked() throws Exception {
    program("s", "A", source("MIT"), "LICENSE", text("MIT"));
    Files.writeString(root.resolve("tests/fixtures/public/README.md"), "x");
    Files.writeString(root.resolve("tests/fixtures/public/s/NOTES.md"), "x");
    assertEquals(1, PublicLicenses.check(root).size());
  }
}
