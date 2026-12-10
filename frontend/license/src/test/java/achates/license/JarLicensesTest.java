package achates.license;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertTrue;

import achates.license.ReviewedReadings.Kind;
import achates.license.ReviewedReadings.Reading;
import achates.license.ReviewedReadings.Statement;
import achates.license.ReviewedReadings.Target;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.UncheckedIOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.function.BiFunction;
import java.util.zip.ZipEntry;
import java.util.zip.ZipOutputStream;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;

/** Rules 1 to 4 on a jar (M7-T1b). The jars are built here, byte by byte, from the reviewed texts and stand-ins; no binary is committed. */
@Tag("fast")
class JarLicensesTest {
  @TempDir Path tmp;

  private static final LicenseMatcher MATCHER = LicenseMatcher.pinned();
  private static final byte[] CLASS = {(byte) 0xCA, (byte) 0xFE, (byte) 0xBA, (byte) 0xBE, 0, 0, 0, 52};
  private static final byte[] APACHE = LicenseMatcher.resource("/readings/LICENSE.Apache-2.0.txt").getBytes(StandardCharsets.UTF_8);
  private static final byte[] MIT = LicenseMatcher.resource("/readings/LICENSE.MIT-lets-plot.txt").getBytes(StandardCharsets.UTF_8);
  private static final byte[] NOT_LISTED = "This text is not a license that anyone has listed.\n".getBytes(StandardCharsets.UTF_8);
  private static final BiFunction<Kind, byte[], Reading> NONE = (k, b) -> null;

  /** A jar of the entries, in order. */
  private Path jar(String name, Map<String, byte[]> entries) throws IOException {
    Path p = tmp.resolve(name);
    try (ZipOutputStream out = new ZipOutputStream(Files.newOutputStream(p))) {
      for (var e : entries.entrySet()) {
        out.putNextEntry(new ZipEntry(e.getKey()));
        out.write(e.getValue());
        out.closeEntry();
      }
    }
    return p;
  }

  private static Map<String, byte[]> entries(Object... pairs) {
    Map<String, byte[]> m = new LinkedHashMap<>();
    for (int i = 0; i < pairs.length; i += 2) {
      m.put((String) pairs[i], pairs[i + 1] instanceof String s ? s.getBytes(StandardCharsets.UTF_8) : (byte[]) pairs[i + 1]);
    }
    return m;
  }

  private JarLicenses.Result check(Path jar) throws IOException { return JarLicenses.check(jar, MATCHER); }

  private static List<String> codes(JarLicenses.Result r) { return r.reasons().stream().map(x -> x.code() + "/" + x.rule()).toList(); }

  private static Reading reading(Kind kind, String text, Statement... statements) {
    return new Reading(ReviewedReadings.hash(text.getBytes(StandardCharsets.UTF_8)), "none", kind, "https://example.org", "0", "x", 1, List.of(statements), false);
  }

  private static Statement says(Target target, boolean restricted, boolean choice, String... ids) {
    return new Statement(1, "x", List.of(), List.of(ids), target, restricted, choice);
  }

  private static BiFunction<Kind, byte[], Reading> readings(Reading... all) {
    return (k, b) -> {
      String h = ReviewedReadings.hash(b);
      for (Reading r : all) {
        if (r.kind() == k && r.hash().equals(h)) return r;
      }
      return ReviewedReadings.find(k, b);
    };
  }

  // ---- the seven pinned jars' texts, each as a jar of its own -----------------------------------------------------------

  @Test
  void everyReadingOfTheLibrariesIsClearAtItsPathUnderTheLicenseOfItsJar() throws IOException {
    int n = 0;
    for (Reading r : ReviewedReadings.all()) {
      if (!r.upstream().startsWith("https://repo1.maven.org/")) continue;
      n++;
      Map<String, byte[]> e = entries("a/B.class", CLASS, "META-INF/LICENSE.txt", APACHE, r.path(), r.text().getBytes(StandardCharsets.UTF_8));
      JarLicenses.Result result = check(jar("r" + n + ".jar", e));
      assertTrue(result.clear(), r.resource() + ": " + result.reasons());
      assertEquals(List.of("Apache-2.0"), result.ids(), r.resource());
      assertTrue(result.read().contains(r.path()), r.resource() + " was read");
    }
    assertEquals(15, n);
  }

  @Test
  void aJarThatHoldsTheTextsOfCommonsCodecIsClearAndNamesWhatItRead() throws IOException {
    var all = ReviewedReadings.all();
    Map<String, byte[]> e = new LinkedHashMap<>();
    e.put("org/apache/commons/codec/Encoder.class", CLASS);
    e.put("META-INF/LICENSE.txt", APACHE);
    for (Reading r : all) if (r.resource().startsWith("commons-codec-1.23.0.")) e.put(r.path(), r.text().getBytes(StandardCharsets.UTF_8));
    JarLicenses.Result r = check(jar("codec.jar", e));
    assertTrue(r.clear(), r.reasons().toString());
    assertEquals(1, r.classFiles());
    assertEquals(List.of("META-INF/LICENSE.txt"), r.licenseFiles());
    assertEquals(List.of("META-INF/MANIFEST.MF", "META-INF/NOTICE.txt", "META-INF/maven/commons-codec/commons-codec/pom.xml"), r.read().stream().sorted().toList());
  }

  // ---- rules 1 and 2 -----------------------------------------------------------------------------------------------------

  @Test
  void aClassFileNoLicenseFileCoversIsMissingAndEntriesOutsideThePlacesDoNotCover() throws IOException {
    JarLicenses.Result r = check(jar("none.jar", entries("a/B.class", CLASS, "a/C.class", CLASS)));
    assertEquals(List.of("LICENSE_MISSING/1"), codes(r));
    assertTrue(r.reasons().getFirst().detail().contains("2 of 2"), r.reasons().toString());
    assertEquals("a/B.class", r.reasons().getFirst().file());
    // A license file in a directory that holds no class file and is no ancestor of one covers nothing.
    JarLicenses.Result docs = check(jar("docs.jar", entries("a/B.class", CLASS, "docs/LICENSE", APACHE)));
    assertEquals(List.of("LICENSE_MISSING/1"), codes(docs));
    // The nearest one above a class file covers it, and a sibling's does not.
    assertTrue(check(jar("near.jar", entries("a/b/C.class", CLASS, "a/LICENSE", APACHE))).clear());
    assertEquals(List.of("LICENSE_MISSING/1"), codes(check(jar("sib.jar", entries("a/b/C.class", CLASS, "a/x/LICENSE", APACHE)))));
    // A nearer file replaces the farther one in the general rule (but the root's and META-INF's still cover).
    JarLicenses.Result nearer = check(jar("nearer.jar", entries("a/b/C.class", CLASS, "a/LICENSE", NOT_LISTED, "a/b/LICENSE", APACHE)));
    assertTrue(nearer.clear(), nearer.reasons().toString());
  }

  @Test
  void aLicenseFileThatIsNoListedLicenseIsUnclear() throws IOException {
    JarLicenses.Result r = check(jar("nl.jar", entries("a/B.class", CLASS, "META-INF/LICENSE", NOT_LISTED)));
    assertEquals(List.of("LICENSE_UNCLEAR/2"), codes(r));
    assertEquals("META-INF/LICENSE", r.reasons().getFirst().file());
    assertEquals(List.of(), r.ids());
    // Not UTF-8.
    JarLicenses.Result bin = check(jar("bin.jar", entries("a/B.class", CLASS, "LICENSE", new byte[] {(byte) 0xFF, (byte) 0xFE})));
    assertEquals(List.of("LICENSE_UNCLEAR/2"), codes(bin));
    assertTrue(bin.reasons().getFirst().detail().contains("UTF-8"));
  }

  @Test
  void aShadedProjectsLicenseBelowMetaInfOrBesideItsClassesSkipsTheJar() throws IOException {
    JarLicenses.Result below = check(jar("below.jar", entries("a/B.class", CLASS, "META-INF/LICENSE", MIT, "META-INF/licenses/foo/LICENSE", NOT_LISTED)));
    assertEquals(List.of("LICENSE_UNCLEAR/2"), codes(below));
    assertEquals("META-INF/licenses/foo/LICENSE", below.reasons().getFirst().file());
    JarLicenses.Result beside = check(jar("beside.jar", entries("a/B.class", CLASS, "shaded/foo/D.class", CLASS, "META-INF/LICENSE", MIT, "shaded/foo/LICENSE.txt", NOT_LISTED)));
    assertEquals(List.of("LICENSE_UNCLEAR/2"), codes(beside));
    assertEquals("shaded/foo/LICENSE.txt", beside.reasons().getFirst().file());
    // The same layout with a listed license beside the shaded classes: both apply together (rule 4), in the allowlist's order.
    JarLicenses.Result both = check(jar("both.jar", entries("a/B.class", CLASS, "shaded/foo/D.class", CLASS, "META-INF/LICENSE", APACHE, "shaded/foo/LICENSE.txt", MIT)));
    assertTrue(both.clear(), both.reasons().toString());
    assertEquals(List.of("MIT", "Apache-2.0"), both.ids());
  }

  @Test
  void aDirectoryThatIsMetaInfInAnotherCaseIsRefusedAndNeverCoversNorExcuses() throws IOException {
    // The words name META-INF/; a zip's names are exact, the JVM folds ASCII case, equalsIgnoreCase folds U+0131 and U+0130 as well.
    String joda = ReviewedReadings.all().stream().filter(r -> r.resource().equals("joda-time-2.15.0.NOTICE.txt")).findFirst().orElseThrow().text();
    for (String dir : List.of("meta-inf", "Meta-Inf", "META-ıNF", "META-İNF")) {
      // As the only license file (m3, m5): covers nothing, and the jar is not clear.
      JarLicenses.Result only = check(jar("only" + Math.abs(dir.hashCode()) + ".jar", entries("a/B.class", CLASS, dir + "/LICENSE", MIT)));
      assertFalse(only.clear(), dir);
      assertTrue(codes(only).contains("LICENSE_UNCLEAR/1"), dir + " " + codes(only));
      assertTrue(only.reasons().stream().anyMatch(x -> x.file().equals(dir + "/LICENSE") && x.detail().contains("META-INF in another case")), dir);
      // As the license whose Apache-2.0 excuses joda's NOTICE under an MIT root (m1, m2, m4): the jar is not clear.
      JarLicenses.Result excuse = check(jar("excuse" + Math.abs(dir.hashCode()) + ".jar",
          entries("a/B.class", CLASS, "LICENSE", MIT, dir + "/LICENSE.txt", APACHE, "META-INF/NOTICE.txt", joda)));
      assertFalse(excuse.clear(), dir);
      assertTrue(codes(excuse).contains("LICENSE_UNCLEAR/1"), dir + " " + codes(excuse));
      // Even a text there that is no license file makes the directory undecided (m6, m7: refused, narrower than the words for m7).
      assertFalse(check(jar("gpl" + Math.abs(dir.hashCode()) + ".jar",
          entries("a/B.class", CLASS, "META-INF/LICENSE", MIT, dir + "/licenses/x/LICENSE", NOT_LISTED))).clear(), dir);
    }
    // The same layout under META-INF itself: the licenses together excuse the NOTICE (m0), and a name that merely starts like META-INF is no such directory.
    JarLicenses.Result control = check(jar("m0.jar", entries("a/B.class", CLASS, "LICENSE", MIT, "META-INF/LICENSE.txt", APACHE, "META-INF/NOTICE.txt", joda)));
    assertTrue(control.clear(), control.reasons().toString());
    assertEquals(List.of("MIT", "Apache-2.0"), control.ids());
    assertTrue(check(jar("exact.jar", entries("a/B.class", CLASS, "META-INF/LICENSE", MIT, "META-INF-x/LICENSE", NOT_LISTED))).clear());
    // A directory of that name deeper down is a directory like any other.
    assertTrue(check(jar("deeper.jar", entries("a/B.class", CLASS, "META-INF/LICENSE", MIT, "x/meta-inf/y", "z"))).clear());
  }

  @Test
  void aClassFileNamedLikeALicenseFileIsALicenseFile() throws IOException {
    // org/bouncycastle/LICENSE.class: the only license file of the jar, and a class file too.
    JarLicenses.Result r = check(jar("bc.jar", entries("org/bouncycastle/LICENSE.class", CLASS, "org/bouncycastle/A.class", CLASS, "other/B.class", CLASS)));
    assertEquals(List.of("LICENSE_MISSING/1", "LICENSE_UNCLEAR/2"), codes(r));
    assertEquals("other/B.class", r.reasons().get(0).file());
    assertEquals("org/bouncycastle/LICENSE.class", r.reasons().get(1).file());
    // With nothing else in the jar it is still not a listed license.
    JarLicenses.Result only = check(jar("bc1.jar", entries("org/bouncycastle/LICENSE.class", CLASS, "org/bouncycastle/A.class", CLASS)));
    assertEquals(List.of("LICENSE_UNCLEAR/2"), codes(only));
    assertEquals("org/bouncycastle/LICENSE.class", only.reasons().getFirst().file());
  }

  @Test
  void aJarWithoutAClassFileHasNothingToEvaluate() throws IOException {
    JarLicenses.Result r = check(jar("empty.jar", entries("META-INF/LICENSE", APACHE, "data/x.txt", "x", "README.class", "not a class")));
    assertEquals(List.of("LICENSE_UNCLEAR/1"), codes(r));
    assertTrue(r.reasons().getFirst().detail().contains("no class file"));
  }

  @Test
  void entryNamesThatCannotBePlacedAndTwoEntriesOfOneNameAreUnclear() throws IOException {
    for (String bad : List.of("./META-INF/LICENSE", "a/../META-INF/LICENSE", "/META-INF/LICENSE", "a//B.class", "META-INF\\LICENSE")) {
      JarLicenses.Result r = check(jar("bad" + Math.abs(bad.hashCode()) + ".jar", entries("a/B.class", CLASS, "META-INF/LICENSE", APACHE, bad, "x")));
      assertEquals(List.of("LICENSE_UNCLEAR/1"), codes(r), bad);
      assertEquals(JarLicenses.show(bad), r.reasons().getFirst().file());
    }
    // Two entries named a/B.class: one name patched in both headers, since a zip writer refuses to write them.
    byte[] zip = Files.readAllBytes(jar("dup0.jar", entries("a/B.class", CLASS, "a/C.class", CLASS, "META-INF/LICENSE", APACHE)));
    byte[] from = "a/C.class".getBytes(StandardCharsets.UTF_8);
    byte[] to = "a/B.class".getBytes(StandardCharsets.UTF_8);
    int patched = 0;
    for (int i = 0; i + from.length <= zip.length; i++) {
      if (java.util.Arrays.equals(zip, i, i + from.length, from, 0, from.length)) {
        System.arraycopy(to, 0, zip, i, to.length);
        patched++;
      }
    }
    assertEquals(2, patched);
    Path dup = tmp.resolve("dup.jar");
    Files.write(dup, zip);
    JarLicenses.Result r = check(dup);
    assertEquals(List.of("LICENSE_UNCLEAR/1"), codes(r));
    assertEquals("a/B.class", r.reasons().getFirst().file());
  }

  @Test
  void aControlCharacterInAnEntryNameIsEscapedWhereItIsPrinted() throws IOException {
    JarLicenses.Result r = check(jar("ctl.jar", entries("a/\u001b[2Jx/B.class", CLASS, "a/\u001b[2Jx/LICENSE", NOT_LISTED)));
    assertFalse(r.clear());
    for (var reason : r.reasons()) assertFalse(reason.toString().contains("\u001b"), reason.toString());
    assertTrue(r.reasons().toString().contains("\\u001b"));
  }

  @Test
  void aLicenseFileLargerThanTheCapIsUnclearNotRead() throws IOException {
    byte[] big = new byte[JarLicenses.MAX_TEXT + 1];
    java.util.Arrays.fill(big, (byte) ' ');
    JarLicenses.Result r = check(jar("big.jar", entries("a/B.class", CLASS, "META-INF/LICENSE", big)));
    assertEquals(List.of("LICENSE_UNCLEAR/2"), codes(r));
    assertTrue(r.reasons().getFirst().detail().startsWith("larger than"));
  }

  @Test
  void aFileThatIsNoJarIsAReadErrorNotAnAnswer() throws IOException {
    Path text = tmp.resolve("not.jar");
    Files.writeString(text, "this is not a zip file");
    assertThrows(IOException.class, () -> check(text));
    assertThrows(IOException.class, () -> check(tmp.resolve("missing.jar")));
  }

  // ---- rule 3 ------------------------------------------------------------------------------------------------------------

  @Test
  void aTextWithoutAReadingIsUnclearWithItsPathAndHash() throws IOException {
    String pom = "<project><licenses><license><name>GPL-3.0</name></license></licenses></project>\n";
    JarLicenses.Result r = check(jar("pom.jar", entries("a/B.class", CLASS, "META-INF/LICENSE", APACHE, "META-INF/maven/g/a/pom.xml", pom)));
    assertEquals(List.of("LICENSE_UNCLEAR/3"), codes(r));
    assertEquals("META-INF/maven/g/a/pom.xml", r.reasons().getFirst().file());
    assertTrue(r.reasons().getFirst().detail().contains(ReviewedReadings.hash(pom.getBytes(StandardCharsets.UTF_8))));
    assertTrue(r.reasons().getFirst().detail().contains("METADATA"));
    // A manifest naming a license, a NOTICE naming one, a README in a class directory.
    assertEquals(List.of("LICENSE_UNCLEAR/3"), codes(check(jar("mf.jar",
        entries("a/B.class", CLASS, "META-INF/LICENSE", APACHE, "META-INF/MANIFEST.MF", "Manifest-Version: 1.0\r\nBundle-License: GPL-3.0-only\r\n\r\n")))));
    assertEquals(List.of("LICENSE_UNCLEAR/3"), codes(check(jar("notice.jar",
        entries("a/B.class", CLASS, "META-INF/LICENSE", APACHE, "META-INF/NOTICE", "This product is under the GPL.\n")))));
    assertEquals(List.of("LICENSE_UNCLEAR/3"), codes(check(jar("readme.jar",
        entries("a/b/B.class", CLASS, "META-INF/LICENSE", APACHE, "a/README.md", "Under the GPL.\n")))));
    // The root and below META-INF are places; so is a directory between the root and the class files; any other directory is not.
    for (String place : List.of("README", "COPYRIGHT.txt", "NOTICE.md", "META-INF/a/b/readme-first", "a/NOTICE", "a/b/COPYRIGHT")) {
      assertEquals(List.of("LICENSE_UNCLEAR/3"), codes(check(jar("place" + Math.abs(place.hashCode()) + ".jar",
          entries("a/b/B.class", CLASS, "META-INF/LICENSE", APACHE, place, "x\n")))), place);
    }
    for (String other : List.of("docs/README", "a/c/NOTICE", "a/b/c/COPYRIGHT")) {
      assertTrue(check(jar("other" + Math.abs(other.hashCode()) + ".jar", entries("a/b/B.class", CLASS, "META-INF/LICENSE", APACHE, other, "x\n"))).clear(), other);
    }
  }

  @Test
  void thePackageMetadataOfTheJarIsReadWhereverRule3PutsIt() throws IOException {
    String pom = "<project><licenses><license><name>GPL-3.0</name></license></licenses></project>\n";
    String gradle = "publishing { publications { mavenJava { pom { licenses { license { name = 'GPL-3.0' } } } } } }\n";
    String mf = "Manifest-Version: 1.0\r\nBundle-License: GPL-3.0-only\r\n\r\n";
    // Beside the jar's own two places (META-INF/MANIFEST.MF, META-INF/maven/**/pom.xml): the root, anywhere below META-INF/, and a directory
    // between the root and the class files; the names are the adapter's, in ASCII case.
    for (String place : List.of("pom.xml", "build.gradle", "build.gradle.kts", "POM.XML", "Manifest.mf", "p/pom.xml", "p/MANIFEST.MF", "p/q/build.gradle",
        "META-INF/pom.xml", "META-INF/maven/r/r/POM.XML", "META-INF/x/y/build.gradle.kts", "META-INF/manifest.mf")) {
      String text = place.toLowerCase(java.util.Locale.ROOT).contains("gradle") ? gradle : place.toLowerCase(java.util.Locale.ROOT).endsWith("mf") ? mf : pom;
      JarLicenses.Result r = check(jar("md" + Math.abs(place.hashCode()) + ".jar", entries("p/q/B.class", CLASS, "META-INF/LICENSE", MIT, place, text)));
      assertEquals(List.of("LICENSE_UNCLEAR/3"), codes(r), place);
      assertEquals(place, r.reasons().getFirst().file());
      assertTrue(r.reasons().getFirst().detail().contains("METADATA"), place);
      assertEquals(List.of(place), r.read(), place);
    }
    // A directory that is none of the places is not on the way to the class files, as in a tree.
    for (String other : List.of("docs/pom.xml", "p/r/MANIFEST.MF", "x/build.gradle", "pom.xml.bak", "pom.xml/x", "Xpom.xml")) {
      assertTrue(check(jar("mo" + Math.abs(other.hashCode()) + ".jar", entries("p/q/B.class", CLASS, "META-INF/LICENSE", MIT, other, pom))).clear(), other);
    }
    // A reading is of the bytes, not the path: a pom that names the GPL, once read, contradicts the MIT that covers the class files, wherever it is.
    for (String place : List.of("pom.xml", "p/pom.xml", "META-INF/pom.xml", "build.gradle")) {
      Path j = jar("mr" + Math.abs(place.hashCode()) + ".jar", entries("p/q/B.class", CLASS, "META-INF/LICENSE", MIT, place, pom));
      JarLicenses.Result r = JarLicenses.check(j, MATCHER, readings(reading(Kind.METADATA, pom, says(Target.PLACE, false, false, "GPL-3.0-only"))));
      assertEquals(List.of("LICENSE_CONTRADICTION/3"), codes(r), place);
      assertEquals(place, r.reasons().getFirst().file());
    }
  }

  @Test
  void aReadingIsKeyedByKindAndBytesNotByPath() throws IOException {
    Reading codecNotice = ReviewedReadings.all().get(9);
    assertEquals("commons-codec-1.23.0.NOTICE.txt", codecNotice.resource());
    byte[] notice = codecNotice.text().getBytes(StandardCharsets.UTF_8);
    // The NOTICE of a jar, anywhere a NOTICE is read, is clear.
    assertTrue(check(jar("n1.jar", entries("a/B.class", CLASS, "META-INF/LICENSE", APACHE, "NOTICE.txt", notice))).clear());
    // The same bytes as a manifest or a pom are another kind: no reading.
    assertEquals(List.of("LICENSE_UNCLEAR/3"), codes(check(jar("n2.jar", entries("a/B.class", CLASS, "META-INF/LICENSE", APACHE, "META-INF/MANIFEST.MF", notice)))));
    assertEquals(List.of("LICENSE_UNCLEAR/3"), codes(check(jar("n3.jar", entries("a/B.class", CLASS, "META-INF/LICENSE", APACHE, "META-INF/maven/x/y/pom.xml", notice)))));
    // One more byte is another text.
    byte[] more = java.util.Arrays.copyOf(notice, notice.length + 1);
    more[notice.length] = '\n';
    assertEquals(List.of("LICENSE_UNCLEAR/3"), codes(check(jar("n4.jar", entries("a/B.class", CLASS, "META-INF/LICENSE", APACHE, "NOTICE.txt", more)))));
    // The manifest's name is read in ASCII case (the JVM does); under a directory that is META-INF in another case, nothing is decided.
    assertEquals(List.of("LICENSE_UNCLEAR/3"), codes(check(jar("n5.jar", entries("a/B.class", CLASS, "META-INF/LICENSE", APACHE, "META-INF/manifest.mf", "x")))));
    assertEquals(List.of("LICENSE_UNCLEAR/1"), codes(check(jar("n6.jar", entries("a/B.class", CLASS, "META-INF/LICENSE", APACHE, "meta-inf/manifest.mf", "x")))));
  }

  @Test
  void aFileThatStatesLicensesByPathIsUnclearInAJar() throws IOException {
    for (String name : List.of(".reuse/dep5", "debian/copyright", "REUSE.toml", "a/REUSE.toml", "a/b/B.class.license", "META-INF/.reuse/dep5", "a/.reuse/dep5")) {
      JarLicenses.Result r = check(jar("bp" + Math.abs(name.hashCode()) + ".jar",
          entries("a/b/B.class", CLASS, "META-INF/LICENSE", APACHE, name, "License: MIT\n")));
      assertEquals(List.of("LICENSE_UNCLEAR/3"), codes(r), name);
      assertEquals(name, r.reasons().getFirst().file());
      assertTrue(r.reasons().getFirst().detail().contains("by path"));
    }
    // A by-path name in a directory that is no place, or a .license file of nothing, is not read.
    assertTrue(check(jar("bp-none.jar", entries("a/b/B.class", CLASS, "META-INF/LICENSE", APACHE, "docs/REUSE.toml", "x", "a/b/Other.license", "x"))).clear());
  }

  @Test
  void aStatementOfAReadingIsAppliedAgainstTheLicensesThatCoverEveryClassFile() throws IOException {
    String text = "stand-in text\n";
    Map<String, byte[]> base = entries("a/B.class", CLASS, "META-INF/LICENSE", MIT, "META-INF/maven/g/a/pom.xml", text);
    Path jar = jar("st.jar", base);
    // Names only a covering license: adds nothing. Names none: adds nothing.
    assertTrue(JarLicenses.check(jar, MATCHER, readings(reading(Kind.METADATA, text, says(Target.PLACE, false, false, "MIT")))).clear());
    assertTrue(JarLicenses.check(jar, MATCHER, readings(reading(Kind.METADATA, text, says(Target.PLACE, false, false)))).clear());
    assertTrue(JarLicenses.check(jar, MATCHER, readings(reading(Kind.METADATA, text))).clear());
    // Names another license: a contradiction.
    var other = JarLicenses.check(jar, MATCHER, readings(reading(Kind.METADATA, text, says(Target.PLACE, false, false, "GPL-3.0-only"))));
    assertEquals(List.of("LICENSE_CONTRADICTION/3"), codes(other));
    assertEquals("META-INF/maven/g/a/pom.xml", other.reasons().getFirst().file());
    assertTrue(other.reasons().getFirst().detail().contains("GPL-3.0-only"));
    // Names a covering one and another: a contradiction. A listed license that no covering file states is another license.
    assertEquals(List.of("LICENSE_CONTRADICTION/3"), codes(JarLicenses.check(jar, MATCHER,
        readings(reading(Kind.METADATA, text, says(Target.PLACE, false, false, "MIT", "Apache-2.0"))))));
    // Withholds permission or says unknown: a contradiction. A choice or an unknown target: unclear. A share, in a jar: a contradiction.
    assertEquals(List.of("LICENSE_CONTRADICTION/3"), codes(JarLicenses.check(jar, MATCHER, readings(reading(Kind.METADATA, text, says(Target.PLACE, true, false))))));
    assertEquals(List.of("LICENSE_UNCLEAR/3"), codes(JarLicenses.check(jar, MATCHER, readings(reading(Kind.METADATA, text, says(Target.PLACE, false, true, "MIT"))))));
    assertEquals(List.of("LICENSE_UNCLEAR/3"), codes(JarLicenses.check(jar, MATCHER, readings(reading(Kind.METADATA, text, says(Target.UNKNOWN, false, false, "GPL-3.0-only"))))));
    // As in the adapter, where a statement goes does not matter when it names only a covering license.
    assertTrue(JarLicenses.check(jar, MATCHER, readings(reading(Kind.METADATA, text, says(Target.UNKNOWN, false, false, "MIT")))).clear());
    assertEquals(List.of("LICENSE_CONTRADICTION/3"), codes(JarLicenses.check(jar, MATCHER, readings(reading(Kind.METADATA, text, says(Target.SHARE, false, false, "GPL-3.0-only"))))));
    assertEquals(List.of("LICENSE_CONTRADICTION/3"), codes(JarLicenses.check(jar, MATCHER, readings(reading(Kind.METADATA, text, says(Target.SHARE, false, false, "Apache-2.0"))))));
    // The same text read as another kind has no stand-in reading.
    assertEquals(List.of("LICENSE_UNCLEAR/3"), codes(JarLicenses.check(jar, MATCHER, readings(reading(Kind.PROSE, text, says(Target.PLACE, false, false))))));
    // Two licenses apply together: a text that names both is covered by both.
    Path both = jar("st2.jar", entries("a/B.class", CLASS, "META-INF/LICENSE", MIT, "META-INF/LICENSE-APACHE", APACHE, "META-INF/maven/g/a/pom.xml", text));
    assertTrue(JarLicenses.check(both, MATCHER, readings(reading(Kind.METADATA, text, says(Target.PLACE, false, false, "MIT", "Apache-2.0")))).clear());
    // A license that covers some class files only is not one that covers every class file.
    Path some = jar("st3.jar", entries("a/B.class", CLASS, "shaded/D.class", CLASS, "META-INF/LICENSE", MIT, "shaded/LICENSE", APACHE, "META-INF/maven/g/a/pom.xml", text));
    var partial = JarLicenses.check(some, MATCHER, readings(reading(Kind.METADATA, text, says(Target.PLACE, false, false, "Apache-2.0"))));
    assertEquals(List.of("LICENSE_CONTRADICTION/3"), codes(partial));
    assertTrue(JarLicenses.check(some, MATCHER, readings(reading(Kind.METADATA, text, says(Target.PLACE, false, false, "MIT")))).clear());
  }

  @Test
  void theReasonsAreInAFixedOrderAndTheAnswerDoesNotDependOnTheOrderOfTheEntries() throws IOException {
    Map<String, byte[]> a = entries("z/Z.class", CLASS, "a/A.class", CLASS, "META-INF/LICENSE", APACHE, "META-INF/maven/x/y/pom.xml", "p1\n", "NOTICE", "n1\n", "a/README", "r1\n");
    List<String> keys = new ArrayList<>(a.keySet());
    java.util.Collections.reverse(keys);
    Map<String, byte[]> b = new LinkedHashMap<>();
    for (String k : keys) b.put(k, a.get(k));
    var r1 = check(jar("o1.jar", a));
    var r2 = check(jar("o2.jar", b));
    assertEquals(3, r1.reasons().size());
    assertEquals(r1, r2);
  }

  @Test
  void aClassFileIsReadForItsFirstFourBytesOnly() throws IOException {
    // A class file that inflates to 64 MiB costs four bytes: only a license file and a text of rule 3 are read, and those under a cap.
    ByteArrayOutputStream bytes = new ByteArrayOutputStream();
    try (ZipOutputStream out = new ZipOutputStream(bytes)) {
      out.putNextEntry(new ZipEntry("a/B.class"));
      out.write(CLASS);
      out.write(new byte[64 << 20]);
      out.closeEntry();
      out.putNextEntry(new ZipEntry("META-INF/LICENSE"));
      out.write(APACHE);
      out.closeEntry();
    } catch (IOException e) {
      throw new UncheckedIOException(e);
    }
    Path p = tmp.resolve("bomb.jar");
    Files.write(p, bytes.toByteArray());
    assertTrue(check(p).clear());
  }
}
