package achates.license;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertInstanceOf;
import static org.junit.jupiter.api.Assertions.assertTrue;

import achates.license.LicenseMatcher.Listed;
import achates.license.LicenseMatcher.Unclear;
import java.util.List;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/** The matcher's tests: the exact text, the variations the guidelines allow, and texts that must not match. */
@Tag("fast")
class LicenseMatcherTest {
  private static final LicenseMatcher M = LicenseMatcher.pinned();

  private static String text(String id) {
    return LicenseMatcher.resource("/spdx/text/" + id + ".txt");
  }

  /** The text with each {@code from} replaced by its {@code to}, in turn: a replacement that finds nothing is an error in the test, not a pass. */
  private static String sub(String s, String... pairs) {
    String out = s;
    for (int i = 0; i < pairs.length; i += 2) {
      String from = pairs[i];
      assertTrue(out.contains(from), "the text has no '" + from + "'");
      out = out.replace(from, pairs[i + 1]);
    }
    return out;
  }

  private static void listed(String id, String text) {
    assertEquals(new Listed(id), M.decide(text), () -> "expected " + id + " for:\n" + text);
  }

  private static void unclear(String text) {
    assertInstanceOf(Unclear.class, M.decide(text), () -> "expected unclear for:\n" + text);
  }

  private static final String MIT_BODY = """
      Permission is hereby granted, free of charge, to any person obtaining a copy
      of this software and associated documentation files (the "Software"), to deal
      in the Software without restriction, including without limitation the rights
      to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
      copies of the Software, and to permit persons to whom the Software is
      furnished to do so, subject to the following conditions:

      The above copyright notice and this permission notice shall be included in all
      copies or substantial portions of the Software.

      THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
      IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
      FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
      AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
      LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
      OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
      SOFTWARE.
      """;

  // ---- the exact text --------------------------------------------------------------------------------------------------------------------------------

  @Test
  void theExactTextOfEachListedLicenseIsThatLicenseAndNoOther() {
    for (String id : LicenseMatcher.ALLOWLIST) {
      listed(id, text(id));
    }
  }

  @Test
  void theTemplateAsItIsWrittenIsItsLicenseToo() {
    // The original text of each variable, in place: the template read as a text (with its markers dropped) is what the SPDX entry shows.
    for (String id : LicenseMatcher.ALLOWLIST) {
      String t = LicenseMatcher.resource("/spdx/template/" + id + ".template.txt")
          .replaceAll("<<var;name=\"[^\"]*\";original=\"((?:[^\"]|\"(?!;match))*)\";match=\"(?:[^\"]|\"(?!>>))*\">>", "$1")
          .replace("<<beginOptional>>", "").replace("<<endOptional>>", "");
      listed(id, t);
    }
  }

  // ---- what the guidelines let vary --------------------------------------------------------------------------------------------------------------------

  @Test
  void whitespaceAndLineBreaksAreNotCompared() {
    String t = text("MIT").replaceAll("\\s+", " ");
    listed("MIT", t);
    listed("MIT", sub(text("MIT"), "\n", "\r\n"));
    listed("MIT", sub(text("MIT"), " ", "   ", "\n", "\n\n"));
    listed("MIT", "﻿" + text("MIT"));
    listed("MIT", sub(text("MIT"), " ", " "));
  }

  @Test
  void capitalisationIsNotCompared() {
    listed("MIT", text("MIT").toUpperCase());
    listed("ISC", text("ISC").toLowerCase());
    listed("BSD-3-Clause", text("BSD-3-Clause").toLowerCase());
  }

  @Test
  void dashesAndQuotesAreEquivalent() {
    listed("MIT", text("MIT").replaceAll("\"([^\"]*)\"", "\u201C$1\u201D"));
    listed("MIT", sub(text("MIT"), "\"AS IS\"", "'AS IS'"));
    listed("Apache-2.0", sub(text("Apache-2.0"), "non-exclusive", "non–exclusive", "no-charge", "no—charge"));
  }

  @Test
  void aCopyrightNoticeIsReplaceable() {
    for (String line : List.of("Copyright (c) 2015-2024 Jane Doe", "Copyright 2020 Foo Corp.\nCopyright 2021 Bar", "(c) 2020 Someone", "© 2020 Someone",
        "Copyright (c) Foo\nAll rights reserved.")) {
      listed("MIT", "MIT License\n\n" + line + "\n\n" + MIT_BODY);
    }
    listed("MIT", MIT_BODY);
  }

  @Test
  void aTitleIsIgnored() {
    for (String title : List.of("MIT License", "The MIT License (MIT)", "# MIT License", "The MIT License", "MIT", "=== MIT License ===", "(The MIT License)", "[MIT License]")) {
      listed("MIT", title + "\n\nCopyright (c) 2020 A\n\n" + MIT_BODY);
    }
    listed("ISC", "ISC License\n\nCopyright (c) 2020 A\n\n" + text("ISC").substring(text("ISC").indexOf("Permission")));
    listed("BSD-2-Clause", "BSD 2-Clause License\n\n" + text("BSD-2-Clause"));
    listed("BSD-3-Clause", "BSD 3-Clause \"New\" or \"Revised\" License\n\n" + text("BSD-3-Clause"));
  }

  @Test
  void aCommentPrefixOnEveryLineIsIgnored() {
    listed("MIT", ("MIT License\n\n" + text("MIT")).replaceAll("(?m)^", "// "));
    listed("MIT", ("Copyright (c) 2020 A\n\n" + MIT_BODY).replaceAll("(?m)^", "# "));
    listed("MIT", ("Copyright (c) 2020 A\n\n" + MIT_BODY).replaceAll("(?m)^", " * "));
  }

  @Test
  void bulletsAndNumberingAreIgnored() {
    String bsd = text("BSD-3-Clause");
    listed("BSD-3-Clause", sub(bsd, "1. Redistributions", "* Redistributions", "2. Redistributions", "(b) Redistributions", "3. Neither", "iii) Neither"));
    listed("BSD-3-Clause", sub(bsd, "1. Redistributions", "Redistributions", "2. Redistributions", "Redistributions", "3. Neither", "Neither"));
    String apache = text("Apache-2.0");
    listed("Apache-2.0", sub(apache, "(a) You must give", "a. You must give", "(b) You must cause", "- You must cause"));
  }

  @Test
  void repeatedSeparatorCharactersAreIgnored() {
    listed("MIT", "MIT License\n==========\n\n" + MIT_BODY + "\n----------\n");
  }

  @Test
  void equivalentWordsAndHttpAreEquivalent() {
    listed("MIT", sub(MIT_BODY, "sublicense", "sub-license"));
    listed("Apache-2.0", sub(text("Apache-2.0"), "fifty percent", "fifty per cent", "sublicense", "sub-license", "authorized", "authorised"));
    listed("Apache-2.0", sub(text("Apache-2.0"), "http://www.apache.org/licenses/", "https://www.apache.org/licenses/"));
    listed("BSD-3-Clause", sub(text("BSD-3-Clause"), "and/or", "and / or"));
    listed("Apache-2.0", text("Apache-2.0").replaceAll("\\bLicense\\b", "Licence"));
  }

  @Test
  void theReplaceableWordsOfAnEntryAreReplaceable() {
    listed("MIT", sub(MIT_BODY, "this software and associated documentation files", "this source file", "Software", "Materials", "SOFTWARE IS", "MATERIALS ARE")
        .replace("SOFTWARE", "MATERIALS"));
    listed("MIT", sub(MIT_BODY, "THE\nAUTHORS OR COPYRIGHT HOLDERS", "ACME CORP."));
    listed("ISC", sub(text("ISC"), "THE AUTHOR", "JOHN DOE"));
    listed("BSD-3-Clause", sub(text("BSD-3-Clause"), "the copyright holder", "Foo, Inc.", "THE COPYRIGHT HOLDERS AND CONTRIBUTORS", "FOO INC.", "THE COPYRIGHT HOLDER OR CONTRIBUTORS", "FOO INC."));
    listed("BSD-3-Clause", sub(text("BSD-3-Clause"), "Neither the name of the copyright holder nor the names of its contributors may", "Neither the name of Foo nor the names of its contributors may"));
  }

  @Test
  void omittableTextMayBeMissing() {
    String apache = text("Apache-2.0");
    int appendix = apache.indexOf("END OF TERMS AND CONDITIONS");
    listed("Apache-2.0", apache.substring(0, appendix));
    listed("Apache-2.0", apache.substring(0, appendix) + "END OF TERMS AND CONDITIONS\n");
    listed("Apache-2.0", sub(apache, "[yyyy] [name of copyright owner]", "2019 Foo Inc."));
    String unlicense = text("Unlicense");
    listed("Unlicense", unlicense.substring(0, unlicense.indexOf("For more information")));
    listed("CC0-1.0", sub(text("CC0-1.0"), "Creative Commons Legal Code", "", "CC0 1.0 Universal", ""));
  }

  @Test
  void aFileThatHoldsTheTextOfOneLicenseOnceForEachHolderIsThatLicense() {
    listed("MIT", "Copyright (c) 2010 A\n\n" + MIT_BODY + "\n\nCopyright (c) 2015 B\n\n" + MIT_BODY);
    listed("MIT", text("MIT") + "\n\n" + text("MIT") + "\n" + text("MIT"));
    listed("ISC", text("ISC") + "\n\n" + text("ISC"));
  }

  // ---- what must not match ----------------------------------------------------------------------------------------------------------------------------

  @Test
  void anEmptyOrUnrelatedFileIsUnclear() {
    unclear("");
    unclear("  \n\n ");
    unclear("This project is licensed under the MIT license.");
    unclear("GNU GENERAL PUBLIC LICENSE\nVersion 3, 29 June 2007\n\nEveryone is permitted to copy and distribute verbatim copies of this license document.");
    unclear("MIT");
  }

  @Test
  void aTextWithAWordChangedAddedOrRemovedIsUnclear() {
    unclear(sub(text("MIT"), "free of charge", "for a fee"));
    unclear(sub(text("MIT"), "without restriction", "with restriction"));
    unclear(sub(text("MIT"), "shall be included", "need not be included"));
    unclear(sub(text("MIT"), "THE SOFTWARE IS PROVIDED \"AS IS\", WITHOUT WARRANTY OF ANY KIND,", "THE SOFTWARE IS PROVIDED \"AS IS\", WITH WARRANTY OF ANY KIND,"));
    unclear(text("MIT") + "\nAdditionally, you may not use this software for evil.\n");
    unclear("You may not use this software for evil.\n\n" + text("MIT"));
    unclear(sub(text("MIT"), "to deal in the Software", "to deal in the Software, other than commercially,"));
    unclear(sub(text("ISC"), "with or without fee", "with a fee"));
    unclear(sub(text("Apache-2.0"), "perpetual, worldwide", "worldwide"));
    unclear(sub(text("Apache-2.0"), "5. Submission of Contributions.", "5. Submission of Contributions. Contributors are not liable."));
    unclear(sub(text("BSD-3-Clause"), "Redistributions in binary form must reproduce", "Redistributions in binary form need not reproduce"));
    unclear(sub(text("Unlicense"), "public domain", "private domain"));
    unclear(sub(text("CC0-1.0"), "Affirmer", "Taker"));
  }

  @Test
  void aTextWithItsParagraphsInAnotherOrderIsUnclear() {
    String t = text("ISC");
    int p = t.indexOf("Permission");
    int d = t.indexOf("THE SOFTWARE IS PROVIDED");
    unclear(t.substring(0, p) + t.substring(d) + "\n\n" + t.substring(p, d));
  }

  @Test
  void aReplaceableTextCannotHoldASentenceOfTheLicense() {
    // MIT's holders may be named; they cannot carry a condition.
    unclear(sub(MIT_BODY, "THE\nAUTHORS OR COPYRIGHT HOLDERS", "THE AUTHORS, WHO MAY NOT BE LIABLE TO ANYONE ONLY IF THEY SAY SO, OR COPYRIGHT HOLDERS"));
    // A copyright notice may be put before the permission; a clause may not, and a long text without the mark may not.
    unclear("Redistribution is permitted only for non-commercial use.\n\n" + MIT_BODY);
    unclear("Copyright (c) 2020 A. You may use this software only for non-commercial purposes.\n\n" + MIT_BODY);
    unclear("Foo\nBar\n\n" + MIT_BODY);
    unclear("Copyright (c) 2020 A\n" + "x ".repeat(3000) + "\n" + MIT_BODY);
  }

  @Test
  void aListItemCannotBeAWord() {
    unclear(sub(text("BSD-3-Clause"), "1. Redistributions", "not Redistributions"));
    unclear(sub(text("Apache-2.0"), "(a) You must give", "never You must give"));
  }

  @Test
  void aTitleOfAnotherLicenseIsNotIgnored() {
    unclear("GNU General Public License\n\n" + MIT_BODY);
    unclear("Apache License 2.0\n\n" + MIT_BODY);
    unclear("MIT License MIT License\n\n" + MIT_BODY);
  }

  @Test
  void twoDifferentLicensesInOneFileAreUnclear() {
    unclear(text("MIT") + "\n\n" + text("ISC"));
    unclear(text("BSD-2-Clause") + "\n\n" + text("BSD-3-Clause"));
  }

  @Test
  void theThreeClauseTextIsNotTheTwoClauseOne() {
    assertEquals(new Listed("BSD-2-Clause"), M.decide(text("BSD-2-Clause")));
    assertEquals(new Listed("BSD-3-Clause"), M.decide(text("BSD-3-Clause")));
    // Without its third clause the three-clause text is the two-clause text.
    assertEquals(new Listed("BSD-2-Clause"), M.decide(text("BSD-3-Clause").replaceAll("(?s)3\\. Neither.*?permission\\.", "")));
    unclear(text("BSD-3-Clause").replaceAll("(?s)3\\. Neither.*?permission\\.", "3. Neither the name of the copyright holder nor the names of its contributors may be used."));
  }

  @Test
  void theReasonIsSaid() {
    Unclear u = assertInstanceOf(Unclear.class, M.decide("hello"));
    assertTrue(u.reason().contains("no listed license"), u.reason());
    assertEquals("the file is empty", ((Unclear) M.decide("\n")).reason());
  }
}
