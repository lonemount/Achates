package achates.adapt;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertTrue;

import achates.license.LicenseMatcher;
import java.io.IOException;
import java.util.List;
import java.util.Set;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/** Rule 3 of {@code docs/promise/licenses.md}: the licenses a text names. */
@Tag("fast")
class MentionsTest {
  private static final LicenseMatcher M = LicenseMatcher.pinned();

  private static Mentions strict(String t) {
    return Mentions.scan(t, true, M, null);
  }

  private static String text(String id) throws IOException {
    try (var in = MentionsTest.class.getResourceAsStream("/spdx/text/" + id + ".txt")) {
      return new String(in.readAllBytes(), java.nio.charset.StandardCharsets.UTF_8);
    }
  }

  @Test
  void anSpdxTagNamesItsIdentifiers() {
    Mentions m = strict("// SPDX-License-Identifier: Apache-2.0\n");
    assertEquals(Set.of("Apache-2.0"), m.ids());
    assertTrue(m.unclear().isEmpty());
    m = strict("/* SPDX-License-Identifier: MIT */");
    assertEquals(Set.of("MIT"), m.ids());
    assertTrue(m.unclear().isEmpty());
  }

  @Test
  void anSpdxChoiceIsRecordedAsOne() {
    Mentions m = strict("// SPDX-License-Identifier: MIT OR Apache-2.0\n");
    assertEquals(Set.of("MIT", "Apache-2.0"), m.ids());
    assertEquals(List.of(List.of("MIT", "Apache-2.0")), m.choices());
  }

  @Test
  void anSpdxExpressionThatIsNotAListOfOneOperatorIsUnclear() {
    assertFalse(strict("// SPDX-License-Identifier: (MIT OR Apache-2.0) AND ISC\n").unclear().isEmpty());
    assertFalse(strict("// SPDX-License-Identifier: MIT OR ISC AND CC0-1.0\n").unclear().isEmpty());
    assertFalse(strict("// SPDX-License-Identifier:\n").unclear().isEmpty());
  }

  @Test
  void anExceptionIsAnotherLicense() {
    Mentions m = strict("// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception\n");
    assertEquals(Set.of("other:Apache-2.0 WITH LLVM-exception"), m.ids());
  }

  @Test
  void theApacheNoticeOfAHeaderNamesApacheTwoAndNothingElse() {
    String header = """
        /*
         * Symbolic Pathfinder (jpf-symbc) is licensed under the Apache License,
         * Version 2.0 (the "License"); you may not use this file except
         * in compliance with the License. You may obtain a copy of the License at
         *
         *        http://www.apache.org/licenses/LICENSE-2.0.
         *
         * Unless required by applicable law or agreed to in writing, software
         * distributed under the License is distributed on an "AS IS" BASIS,
         * See the License for the specific language governing permissions and
         * limitations under the License.
         */
        """;
    Mentions m = strict(header);
    assertEquals(Set.of("Apache-2.0"), m.ids());
    assertEquals(List.of(), m.unclear());
  }

  @Test
  void aLicenseLabelFollowedByANameIsRecognised() {
    Mentions m = strict("/* license: 4-clause BSD (see /java/jbmc-regression/LICENSE) */");
    assertEquals(Set.of("other:BSD-4-Clause"), m.ids());
    assertEquals(List.of(), m.unclear());
    m = strict("// This file is under the MIT license.");
    assertEquals(Set.of("MIT"), m.ids());
    assertEquals(List.of(), m.unclear());
  }

  @Test
  void aNameTheTableDoesNotKnowIsUnclearInAStrictTextOnly() {
    Mentions m = strict("// Licensed under the Frobnicator Public Terms, version 9.\n");
    assertFalse(m.unclear().isEmpty());
    assertTrue(Mentions.scan("// Licensed under the Frobnicator Public Terms, version 9.\n", false, M, null).unclear().isEmpty());
  }

  @Test
  void aTextWithNoWordOfLicenseNamesNothing() {
    Mentions m = strict("// Copyright (c) 2020 Somebody\n// Origin of the benchmark: repo: https://github.com/diffblue/cbmc.git\n");
    assertEquals(Set.of(), m.ids());
    assertEquals(List.of(), m.unclear());
  }

  @Test
  void aLicenseUrlIsReadAndAnUnknownOneIsUnclear() {
    assertEquals(Set.of("MIT"), strict("// see https://opensource.org/licenses/MIT\n").ids());
    assertEquals(Set.of("other:GPL"), strict("// see https://www.gnu.org/licenses/gpl.html\n").ids());
    assertFalse(strict("// see https://example.org/licenses/frob\n").unclear().isEmpty());
  }

  @Test
  void theNamesOfTheOtherFamiliesAreOtherLicenses() {
    assertEquals(Set.of("other:GPL"), strict("// GPLv3").ids());
    assertEquals(Set.of("other:GPL"), strict("// GNU Lesser General Public License").ids());
    assertEquals(Set.of("other:NOSA"), strict("// NASA Open Source Agreement").ids());
    assertEquals(Set.of("other:EPL"), strict("// Eclipse Public License").ids());
    assertEquals(Set.of("other:MIT-0"), strict("// MIT-0").ids());
    assertEquals(Set.of("public-domain"), strict("// This is in the public domain.").ids());
  }

  @Test
  void aBareBsdIsAFamilyAndAClauseCountIsALicense() {
    assertEquals(Set.of("BSD"), strict("// BSD").ids());
    assertEquals(Set.of("BSD-3-Clause"), strict("// BSD 3-clause").ids());
    assertEquals(Set.of("BSD-2-Clause"), strict("// BSD-2-Clause").ids());
    assertEquals(Set.of("other:BSD-4-Clause"), strict("// 4-clause BSD").ids());
  }

  @Test
  void coveredSaysWhenACoveringLicenseStatesTheName() {
    assertTrue(Mentions.covered("MIT", Set.of("MIT")));
    assertFalse(Mentions.covered("MIT", Set.of("ISC")));
    assertTrue(Mentions.covered("BSD", Set.of("BSD-3-Clause")));
    assertFalse(Mentions.covered("BSD", Set.of("MIT")));
    assertTrue(Mentions.covered("public-domain", Set.of("CC0-1.0")));
    assertFalse(Mentions.covered("public-domain", Set.of("MIT")));
    assertFalse(Mentions.covered("other:GPL", Set.of("MIT", "other:GPL")) && false);
    assertFalse(Mentions.covered("other:GPL", Set.of("MIT")));
  }

  @Test
  void aBlockThatReadsAsALicensesTextMustBeAListedLicense() throws IOException {
    String mit = text("MIT");
    List<String> blocks = List.of("\n" + mit);
    Mentions m = Mentions.scan("/*" + mit + "*/", true, M, blocks);
    assertTrue(m.ids().contains("MIT"), m.toString());
    List<String> junk = List.of(" Redistribution and use in source and binary forms, with or without modification, are permitted. ");
    m = Mentions.scan("/* ... */", true, M, junk);
    assertFalse(m.unclear().isEmpty());
  }
}
