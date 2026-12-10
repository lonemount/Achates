package achates.adapt;

import static org.junit.jupiter.api.Assertions.*;
import java.util.List;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

@Tag("fast")
class ByPathTest {
  private static final String HEADER = "Format: https://www.debian.org/doc/packaging-manuals/copyright-format/1.0/\nUpstream-Name: test\n\n";
  private static final String PARA = "Files: java/\nCopyright: unknown\nLicense: MIT\n";

  @Test
  void debianValidatesEveryParagraphAndFieldAndPreservesValueBytes() throws Exception {
    var entries = ByPath.debian(".reuse/dep5", HEADER + PARA + "\nFiles: c/*\nCopyright: A\n B\nLicense: ISC AND MIT\n");
    assertEquals(2, entries.size());
    assertEquals("A\n B", entries.get(1).values().getFirst());
    assertEquals(6, entries.getFirst().line());
    for (String bad : List.of(
        PARA, HEADER + PARA + "\nLicense: MIT\n", HEADER + PARA + "Comment: GPL\n",
        (HEADER + PARA).replace("\n", "\r\n"), HEADER + PARA + " \n",
        HEADER + PARA + " License text\n", HEADER + PARA + "License: ISC\n",
        HEADER + PARA.replace("MIT", "MIT OR ISC"), HEADER + PARA.replace("MIT", "GPL-3.0"),
        HEADER + PARA.replace("Copyright: unknown\n", ""), HEADER + PARA.replace("Files: java/", "Files: ../java/"),
        HEADER + PARA + "\nFiles: c/\nCopyright: unknown\nLicense: MIT WITH exception\n")) {
      assertThrows(ByPath.Unreadable.class, () -> ByPath.debian("debian/copyright", bad), bad);
    }
  }

  @Test
  void reuseRejectsCommentsOutsideStringsInEveryPosition() throws Exception {
    String valid = "version = 1\n[[annotations]]\npath = [\"java/*\",\n \"src/#literal\",]\nSPDX-License-Identifier = \"MIT\"\n";
    assertEquals(1, ByPath.reuse("REUSE.toml", "", valid).size());
    for (String bad : List.of("# GPL\n" + valid, valid + "# GPL\n", valid.replace("version = 1", "version = 1 # GPL"),
        valid.replace("\"MIT\"", "\"MIT\" # or ISC"), valid.replace("\"java/*\",", "\"java/*\", # GPL"))) {
      assertThrows(ByPath.Unreadable.class, () -> ByPath.reuse("REUSE.toml", "", bad), bad);
    }
  }

  @Test
  void reuseValidatesTablesKeysVersionArraysAndPatterns() throws Exception {
    String valid = "version = 1\n[[annotations]]\npath = [\"java/*\",\n \"src/\",]\nSPDX-License-Identifier = \"MIT\"\n";
    assertEquals(1, ByPath.reuse("REUSE.toml", "", valid).size());
    for (String bad : List.of(valid.replace("version = 1", "version = 2"), valid.replace("annotations", "packages"),
        valid + "Comment = \"GPL\"\n", valid + "path = \"java/\"\n", valid.replace("\",\n", "\"\n"),
        valid.replace("java/*", "/java/*"), valid.replace("java/*", "./java/*"), valid.replace("java/*", "java/../*"),
        valid.replace("java/*", "java/[ab]"), valid.replace("MIT", "MIT OR ISC"),
        valid.replace("java/*", "."), valid.replace("java/*", "java/./*"), valid.replace("java/*", "java//jpf/*"),
        valid.replace("MIT", "MIT\" \"ISC"), valid.replace("path =", "other ="),
        "version = 1\n[[annotations]]\npath = [\"java/\"")) {
      assertThrows(ByPath.Unreadable.class, () -> ByPath.reuse("REUSE.toml", "", bad), bad);
    }
  }

  @Test
  void sidecarAcceptsOnlyTheTwoFieldsAndNeedsALicense() throws Exception {
    assertEquals(1, ByPath.dotLicense("A.java.license", "SPDX-License-Identifier: MIT\n", "A.java").size());
    for (String bad : List.of("", "SPDX-FileCopyrightText: unknown\n", "# GPL\nSPDX-License-Identifier: MIT\n",
        "SPDX-License-Identifier: MIT\r\n", "SPDX-License-Identifier: MIT OR ISC\n",
        "SPDX-License-Identifier: MIT\nComment: permission required\n")) {
      assertThrows(ByPath.Unreadable.class, () -> ByPath.dotLicense("A.java.license", bad, "A.java"), bad);
    }
  }

  @Test
  void matchingTakesAllWildcardsAcrossSlashAndAllAncestorDirectories() throws Exception {
    for (String pattern : List.of("java/", "java", "java/*", "*jpf*", "java/?pf*/")) {
      var entry = ByPath.debian(".reuse/dep5", HEADER + PARA.replace("java/", pattern)).getFirst();
      assertTrue(ByPath.matches(entry, "java/jpf-regression/Task/Main.java"), pattern);
    }
    var entry = ByPath.reuse("java/REUSE.toml", "java", "version = 1\n[[annotations]]\npath = \"*\"\nSPDX-License-Identifier = \"MIT\"\n").getFirst();
    assertTrue(ByPath.matches(entry, "java/jpf-regression/Task/Main.java"));
    assertFalse(ByPath.matches(entry, "c/file.c"));
    var zeroDirectories = ByPath.debian(".reuse/dep5", HEADER + PARA.replace("java/", "java/**/Main.java")).getFirst();
    assertTrue(ByPath.matches(zeroDirectories, "java/Main.java"));
    assertTrue(ByPath.matches(zeroDirectories, "java/a/b/Main.java"));
    var directory = ByPath.debian(".reuse/dep5", HEADER + PARA.replace("java/", "java/**/")).getFirst();
    assertTrue(ByPath.matches(directory, "java/Main.java"));
    assertTrue(ByPath.matches(directory, "java/a/b/Main.java"));
  }
}
