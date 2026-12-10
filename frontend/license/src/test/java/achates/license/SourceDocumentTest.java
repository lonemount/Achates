package achates.license;

import static org.junit.jupiter.api.Assertions.*;
import java.util.List;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

@Tag("fast")
class SourceDocumentTest {
  private SourceDocument example() {
    return new SourceDocument("ExA", "https://example.org/sv-benchmarks", "0".repeat(40), "java/jpf-regression/ExA/Main.java",
        "MIT", null, List.of(new SourceDocument.LicenseFile("LICENSE", "java/jpf-regression/LICENSE")),
        new SourceDocument.LicenseFile("ExA.java.license", "java/jpf-regression/ExA/Main.java.license"),
        "java/jpf-regression/ExA.yml", "valid-assert = true", "ExA", "jpf-regression", "jpf_regression", 2,
        List.of(new SourceDocument.Param("nondet0", "int", "Verifier.nondetInt()", 5)), 1, 0,
        new Rule3Record.Record(List.of("README.md"), List.of()));
  }

  @Test void rejectsBytesTheWriterNeverProducesIncludingMarkdownAndAlternatePaths() throws Exception {
    String good = example().render();
    assertEquals(example(), SourceDocument.parse(good));
    for (String bad : List.of(
        good.replace("Main.java\n", "Main&#46;java\n"),
        good.replace("ExA/Main.java\n", "_ExA_/Main.java\n"),
        good.replace("- Path: java/", "- Path: c/../java/"),
        good.replace("Main.java\n", "Main.java<!-- hidden -->\n"),
        good.replace("(upstream `java/jpf-regression/LICENSE`)", "(upstream ` java/jpf-regression/LICENSE `)"),
        good.replace("- Rule 3 read: `README.md`", "- Rule 3 read: `README.md<!-- hidden -->`"),
        good.replace("## What rule 3 read", "6. ## What rule 3 read\n\n## What rule 3 read"),
        good.replace(" Each parameter stands", " <!-- hidden --> Each parameter stands"),
        good.replace("use(s)", "use(s)<!-- hidden -->"),
        good.replace("line 5", "line 05"), good.replace("\n", "\r\n"), good + "\n",
        good.replace("- Rule 3 read:", "\n- Rule 3 read:"))) {
      assertThrows(Rule3Record.Invalid.class, () -> SourceDocument.parse(bad), bad);
    }
    for (String path : List.of("c/../java/A.java", "c/./A.java", "/A.java", "a//b", "a/b/", "_ExA_", "a__b", "a-_b", " a ", "a\\b", "a&b", "a`b")) {
      assertFalse(SourceDocument.pathValue(path), path);
    }
    for (String path : List.of(".reuse/dep5", "java/ExA_false/Main.java", "LICENSES/LicenseRef-in-text-file.txt")) assertTrue(SourceDocument.pathValue(path));
  }

  @Test void takenInAnAdaptedItemCannotSupplyAHeaderLicense() throws Exception {
    String good = example().render().replace("- SPDX: MIT", "- SPDX: MIT OR ISC");
    for (String block : List.of("<!--", "<?", "")) {
      String hidden = good.replace("\n\n## What rule 3 read", "\n6. " + block + "\n   - Taken: MIT\n\n## What rule 3 read");
      assertThrows(SourceMd.Invalid.class, () -> SourceMd.parse(hidden));
      assertThrows(Rule3Record.Invalid.class, () -> SourceDocument.parse(hidden));
    }
  }

  @Test void recordStringsCannotIntroduceMarkdown() throws Exception {
    String value = "<!-- hidden --> &amp; *em* _em_ `code` [link](path)";
    var record = new Rule3Record.Record(List.of("README.md"), List.of(new Rule3Record.Passed("README.md", 1,
        Rule3Record.Kind.SHARE_OF_TREE, List.of(), value, List.of())));
    String rendered = Rule3Record.render(record);
    assertFalse(rendered.contains(value));
    assertEquals(record, Rule3Record.parse(rendered));
  }
}
