package achates.license;

import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.util.HexFormat;
import java.util.List;
import java.util.Locale;
import java.util.regex.Pattern;

/**
 * Reviewed, exact-byte readings of rule 3's prose. Adding or changing an entry requires a reviewer step
 * (decision M4-T8e). Neither lookup nor application interprets words.
 */
public final class ReviewedReadings {
  private ReviewedReadings() {}

  public enum Kind { PROSE, METADATA, HEADER, LICENSE_REF, BY_PATH_VALUE }
  public enum Target { PLACE, SHARE, UNKNOWN }

  /** Line is local to the exact text; context is verbatim, including Markdown heading markers. */
  public record Statement(int line, String words, List<String> context, List<String> identifiers,
                          Target target, boolean restricted, boolean choice) {}

  /** Provenance records where the text was read, rather than restricting where its hash can be used. */
  public record Reading(String hash, String resource, Kind kind, String upstream, String commit,
                        String path, int sourceLine, List<Statement> statements, boolean addsNothing) {
    public String text() { return LicenseMatcher.resource("/readings/" + resource); }
  }

  private static final String UPSTREAM = "https://gitlab.com/sosy-lab/benchmarking/sv-benchmarks";
  private static final String COMMIT = "4722a2aeea224f89669edb1d4eba8a9bb8324f4c";
  public static final String SHARE = "Most of the programs are under an open-source license such as Apache 2.0 or GPL.";
  private static final List<String> CONTEXT = List.of("# Collection of Verification Tasks", "## Repository Description", "### License");

  private static Statement apache(int line, String words) {
    return new Statement(line, words, List.of(), List.of("Apache-2.0"), Target.PLACE, false, false);
  }

  private static Reading entry(String hash, String resource, Kind kind, String path, int line,
                               List<Statement> statements, boolean addsNothing) {
    return new Reading(hash, resource, kind, UPSTREAM, COMMIT, path, line, statements, addsNothing);
  }

  /** Where a library's text was read: the released jar that {@code realworld/libs.toml} pins (M7-T1b). */
  private record Jar(String url, String sha256) {}

  private static final Jar CODEC = new Jar(
      "https://repo1.maven.org/maven2/commons-codec/commons-codec/1.23.0/commons-codec-1.23.0.jar",
      "47504a3ce71d73a1b0af07675546b8d8c5af87f82ef12b6381f9eb3c17dd5a5b");
  private static final Jar LANG3 = new Jar(
      "https://repo1.maven.org/maven2/org/apache/commons/commons-lang3/3.21.0/commons-lang3-3.21.0.jar",
      "a2af247ec4db6eb8947e18e23e0433e4871a7c5d0a40e1f92e46ede54ae1defe");
  private static final Jar JODA = new Jar(
      "https://repo1.maven.org/maven2/joda-time/joda-time/2.15.0/joda-time-2.15.0.jar",
      "6bbe1302e5bec0f03eb7e7442334b475bb225361a5498369d6a0a9a472630c33");
  private static final Jar NUMBERS_CORE = new Jar(
      "https://repo1.maven.org/maven2/org/apache/commons/commons-numbers-core/1.3/commons-numbers-core-1.3.jar",
      "b0044350c733ed8604be101170edbae434950e3d2d21864ad228948a9daaaec8");
  private static final Jar NUMBERS_FRACTION = new Jar(
      "https://repo1.maven.org/maven2/org/apache/commons/commons-numbers-fraction/1.3/commons-numbers-fraction-1.3.jar",
      "4be42795295b617a9ef74690e9ebff72ecdd03329e503496b4752f0179eba7c0");
  private static final Jar LETS_PLOT_COMMONS = new Jar(
      "https://repo1.maven.org/maven2/org/jetbrains/lets-plot/commons-jvm/4.11.0/commons-jvm-4.11.0.jar",
      "3dc58dcc46a73b3814f9eca496b8affaf3104afc945c4bb3c32e49d1a0c35847");

  /** A whole text of a jar, at its entry's path; a reading of one entry, not of a place: the line is that of the text. */
  private static Reading jar(String hash, String resource, Kind kind, Jar jar, String path, List<Statement> statements) {
    return new Reading(hash, resource, kind, jar.url(), "jar SHA-256 " + jar.sha256(), path, 1, statements, false);
  }

  /** A manifest's {@code Bundle-License} line, which names Apache-2.0 by its URL or its name. */
  private static List<Statement> bundleLicense(int line, String words) { return List.of(apache(line, words)); }

  /**
   * The Apache notice that a Commons {@code pom.xml} opens with, from line 3 on: five sentences, the first of which ({@code contributor license
   * agreements}) names no license, and the four that follow name Apache-2.0 by its name, its URL or "the License". {@code indent} is what each
   * continuation line begins with; {@code urlIndent} is what the line of the URL begins with.
   */
  private static List<Statement> pomHeader(String indent, String urlIndent, String url) {
    return List.of(
        new Statement(3, "Licensed to the Apache Software Foundation (ASF) under one or more\n" + indent
            + "contributor license agreements.  See the NOTICE file distributed with\n" + indent
            + "this work for additional information regarding copyright ownership.", List.of(), List.of(), Target.PLACE, false, false),
        apache(6, "The ASF licenses this file to You under the Apache License, Version 2.0\n" + indent
            + "(the \"License\"); you may not use this file except in compliance with\n" + indent + "the License."),
        apache(8, "You may obtain a copy of the License at\n\n" + urlIndent + url),
        apache(12, "Unless required by applicable law or agreed to in writing, software\n" + indent
            + "distributed under the License is distributed on an \"AS IS\" BASIS,\n" + indent
            + "WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied."),
        apache(15, "See the License for the specific language governing permissions and\n" + indent + "limitations under the License."));
  }

  private static final List<Reading> TABLE = List.of(
      entry("9f93ec75ad60272d5367ef8bf6acb0896cde2625276a51f183e8c385b6d87c73", "root-README.md", Kind.PROSE, "README.md", 1,
          List.of(apache(7, "SPDX-License-Identifier: Apache-2.0"),
              new Statement(51, SHARE, CONTEXT, List.of("Apache-2.0", "GPL"), Target.SHARE, false, false)), false),
      entry("c7b80308eeeced1f33fdd2f791b369f8ae040030d9c80698021b2d119e0e3a7c", "java-README.md", Kind.PROSE, "java/README.md", 1,
          List.of(apache(7, "SPDX-License-Identifier: Apache-2.0")), false),
      entry("7684b96672142f88ab566b7e24a2e1581375bfd83384adc4c2e43be7c715ce32", "jpf-README.txt", Kind.PROSE,
          "java/jpf-regression/README.txt", 1, List.of(), false),
      entry("6dcc10360708f632bb01260950072a9d15dd0d2ef0ee6f5c9d510fa9aa9a53ce", "origin.txt", Kind.HEADER,
          "java/jpf-regression/ExSymExe1_false/Main.java", 1, List.of(), false),
      entry("d0aa41a95f5b907a14cefa1aee3545572a6c43d0c71025df857a9e3fe2838dc8", "nasa.txt", Kind.HEADER,
          "java/jpf-regression/ExSymExe1_false/Main.java", 8,
          List.of(apache(6, " * Symbolic Pathfinder (jpf-symbc) is licensed under the Apache License,\n"
              + " * Version 2.0 (the \"License\"); you may not use this file except\n"
              + " * in compliance with the License."),
              apache(8, "You may obtain a copy of the License at\n *\n *        http://www.apache.org/licenses/LICENSE-2.0."),
              apache(12, "Unless required by applicable law or agreed to in writing, software\n"
                  + " * distributed under the License is distributed on an \"AS IS\" BASIS,\n"
                  + " * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied."),
              apache(15, "See the License for the specific language governing permissions and\n"
                  + " * limitations under the License.")), false),
      entry("978e33f2caf35a00d9266c2a7d051097181ca9581ad531d2a2d0a898e32757b5", "package.txt", Kind.HEADER,
          "java/jpf-regression/ExSymExe1_false/Main.java", 26, List.of(), false),
      entry("23154599c663c69296178c2e5188733137b11fb2b19a456e591abdab19c8a64a", "LicenseRef-in-text-file.txt", Kind.LICENSE_REF,
          "LICENSES/LicenseRef-in-text-file.txt", 1, List.of(), true),
      entry("b23a6a8439c0dde5515893e7c90c1e3233b8616e634470f20dc4928bcf3609bc", "copyright.txt", Kind.BY_PATH_VALUE,
          ".reuse/dep5", 166, List.of(), false),

      // M7-T1b: the fifteen texts of rule 3 that the seven pinned jars hold (docs/notes/m7-t1-libraries.md section 4; what each says:
      // docs/notes/m7-t1b-readings.md). Every statement that names a license names Apache-2.0, the license of the jar's own license file.
      // commons-codec 1.23.0
      jar("ae9d4268271cae34c6dc271d07e52313e41745a598cbe2ae8e98d213bdb4108c", "commons-codec-1.23.0.MANIFEST.MF", Kind.METADATA, CODEC,
          "META-INF/MANIFEST.MF", bundleLicense(18, "Bundle-License: https://www.apache.org/licenses/LICENSE-2.0.txt")),
      jar("d82503df1b65173afe535a2f753d27c25377f7f6e9d0b19b4665af617df14750", "commons-codec-1.23.0.NOTICE.txt", Kind.PROSE, CODEC,
          "META-INF/NOTICE.txt", List.of()),
      jar("8c234370108606fee866044f5795124d941708ff4e70bfe7208e6b3d4d304031", "commons-codec-1.23.0.pom.xml", Kind.METADATA, CODEC,
          "META-INF/maven/commons-codec/commons-codec/pom.xml", pomHeader("", "     ", "https://www.apache.org/licenses/LICENSE-2.0")),
      // commons-lang3 3.21.0
      jar("bc15f2ae7d46b6fc7a2d216dc6a2c61344ed3d8d9aea878a1177ac59d5d9a3a1", "commons-lang3-3.21.0.MANIFEST.MF", Kind.METADATA, LANG3,
          "META-INF/MANIFEST.MF", bundleLicense(22, "Bundle-License: https://www.apache.org/licenses/LICENSE-2.0.txt")),
      jar("cf09f75076609b76308528f42dd3c1595643a9a1fc5c275600fd578c567f1821", "commons-lang3-3.21.0.NOTICE.txt", Kind.PROSE, LANG3,
          "META-INF/NOTICE.txt", List.of()),
      jar("9420ac3c5efb5bcf804552a7bec00a2d857120977fc12151f7606a67ba7a184d", "commons-lang3-3.21.0.pom.xml", Kind.METADATA, LANG3,
          "META-INF/maven/org.apache.commons/commons-lang3/pom.xml", pomHeader(" ", "      ", "https://www.apache.org/licenses/LICENSE-2.0")),
      // joda-time 2.15.0
      jar("5553346a7ea8c0c8576d31b3e97aac56b50e2301296e558dc194f1cff667e3bd", "joda-time-2.15.0.MANIFEST.MF", Kind.METADATA, JODA,
          "META-INF/MANIFEST.MF", bundleLicense(4, "Bundle-License: Apache 2.0")),
      jar("9a84172635a8bb2ef10aa795b104ed7a44bdc8577b7d9d292c2eca48f034bd94", "joda-time-2.15.0.NOTICE.txt", Kind.PROSE, JODA,
          "META-INF/NOTICE.txt",
          List.of(apache(2, "= NOTICE file corresponding to section 4d of the Apache License Version 2.0 ="),
              new Statement(4, "This product includes software developed by\nJoda.org (https://www.joda.org/).",
                  List.of("= NOTICE file corresponding to section 4d of the Apache License Version 2.0 ="), List.of("Apache-2.0"),
                  Target.PLACE, false, false))),
      jar("79f1a96fa968e6384ccad458c66881cafe9d6cd0710d0266da9981d1502ef3a5", "joda-time-2.15.0.pom.xml", Kind.METADATA, JODA,
          "META-INF/maven/joda-time/joda-time/pom.xml",
          List.of(new Statement(19, "<name>Apache License, Version 2.0</name>", List.of("<licenses>", "<license>"), List.of("Apache-2.0"),
                  Target.PLACE, false, false),
              new Statement(20, "<url>https://www.apache.org/licenses/LICENSE-2.0.txt</url>", List.of("<licenses>", "<license>"),
                  List.of("Apache-2.0"), Target.PLACE, false, false))),
      // commons-numbers-core 1.3 and commons-numbers-fraction 1.3 (the NOTICE is the same bytes in both jars)
      jar("240dbce0360240084adf7e5ff03f716ba1b5a888bb825e497818c326d721363c", "commons-numbers-core-1.3.MANIFEST.MF", Kind.METADATA,
          NUMBERS_CORE, "META-INF/MANIFEST.MF", bundleLicense(18, "Bundle-License: https://www.apache.org/licenses/LICENSE-2.0.txt")),
      jar("4433a818613bed8897391295e3ca83d093733d85cf1b4a37c4eaead08224727e", "commons-numbers-1.3.NOTICE", Kind.PROSE, NUMBERS_CORE,
          "META-INF/NOTICE", List.of()),
      jar("a17bce9228ce371f6bcafc55b46a13aad157dbae0dfd5864e6f4b77385379d21", "commons-numbers-core-1.3.pom.xml", Kind.METADATA,
          NUMBERS_CORE, "META-INF/maven/org.apache.commons/commons-numbers-core/pom.xml",
          pomHeader("   ", "       ", "http://www.apache.org/licenses/LICENSE-2.0")),
      jar("c077205975671aeb1053631c343f4a3fac4a7374eef4848fe6d5568f7273bdc9", "commons-numbers-fraction-1.3.MANIFEST.MF", Kind.METADATA,
          NUMBERS_FRACTION, "META-INF/MANIFEST.MF", bundleLicense(18, "Bundle-License: https://www.apache.org/licenses/LICENSE-2.0.txt")),
      jar("bbbb17f013378fb5abcf204eb193fa00c820df8f84b26d313e1d293de5237aee", "commons-numbers-fraction-1.3.pom.xml", Kind.METADATA,
          NUMBERS_FRACTION, "META-INF/maven/org.apache.commons/commons-numbers-fraction/pom.xml",
          pomHeader("   ", "       ", "http://www.apache.org/licenses/LICENSE-2.0")),
      // lets-plot commons-jvm 4.11.0 and datamodel-jvm 4.11.0 (the same 25 bytes in both jars: `Manifest-Version: 1.0`)
      jar("566ad1a80220026d05099562645ce968ff0e7c36cde22634332605bb34cc3eff", "lets-plot-4.11.0.MANIFEST.MF", Kind.METADATA,
          LETS_PLOT_COMMONS, "META-INF/MANIFEST.MF", List.of()));

  public static List<Reading> all() { return TABLE; }

  public static String hash(byte[] bytes) {
    try {
      return HexFormat.of().formatHex(MessageDigest.getInstance("SHA-256").digest(bytes));
    } catch (NoSuchAlgorithmException e) {
      throw new IllegalStateException(e);
    }
  }

  public static Reading find(Kind kind, byte[] bytes) {
    String hash = hash(bytes);
    return TABLE.stream().filter(r -> r.kind() == kind && r.hash().equals(hash)).findFirst().orElse(null);
  }

  public static Reading find(Kind kind, String text) {
    return find(kind, text.getBytes(StandardCharsets.UTF_8));
  }

  public static boolean proseName(String name) {
    return Pattern.compile("(?:readme|copyright|notice)(?:[-._].*)?", Pattern.DOTALL).matcher(name.toLowerCase(Locale.ROOT)).matches();
  }

  public static boolean rootProsePath(String path) {
    return !path.contains("/") && !path.contains("\\") && proseName(path);
  }
}
