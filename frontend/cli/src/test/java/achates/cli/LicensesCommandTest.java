package achates.cli;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;

import java.io.IOException;
import java.io.PrintWriter;
import java.io.StringWriter;
import java.nio.file.Files;
import java.nio.file.Path;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;
import picocli.CommandLine;

@Tag("fast")
class LicensesCommandTest {
    @TempDir Path tmp;

    private record Result(int exit, String out, String err) {}

    private static Result run(String... args) {
        StringWriter out = new StringWriter();
        StringWriter err = new StringWriter();
        CommandLine cl = Main.commandLine();
        cl.setOut(new PrintWriter(out, true));
        cl.setErr(new PrintWriter(err, true));
        int exit = cl.execute(args);
        return new Result(exit, out.toString(), err.toString());
    }

    private static final String MIT =
            """
            MIT License

            Copyright (c) 2020 A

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

    private void program(String name, String license, String spdx) throws IOException {
        Path dir = tmp.resolve("tests/fixtures/public/s").resolve(name);
        Files.createDirectories(dir);
        Files.writeString(dir.resolve("LICENSE"), license);
        try {
            Files.writeString(dir.resolve("SOURCE.md"), new achates.license.SourceDocument(name, "https://example.org/sv-benchmarks", "0".repeat(40),
                    "java/s/" + name + "/Main.java", spdx, null,
                    java.util.List.of(new achates.license.SourceDocument.LicenseFile("LICENSE", "java/s/LICENSE")), null, null, null,
                    name, "s", "s", 0, java.util.List.of(), 0, 0,
                    new achates.license.Rule3Record.Record(java.util.List.of(), java.util.List.of())).render());
        } catch (achates.license.Rule3Record.Invalid e) { throw new AssertionError(e); }
    }

    @Test
    void matchNamesTheLicenseOrSaysItDoesNotDecide() throws IOException {
        Path mit = tmp.resolve("LICENSE");
        Path other = tmp.resolve("COPYING");
        Files.writeString(mit, MIT);
        Files.writeString(other, "All rights reserved.\n");
        Result ok = run("licenses", "match", mit.toString());
        assertEquals(0, ok.exit(), ok.err());
        assertEquals(mit + ": MIT\n", ok.out());
        Result no = run("licenses", "match", mit.toString(), other.toString());
        assertEquals(1, no.exit());
        assertTrue(no.out().contains(other + ": unclear: the text matches no listed license"), no.out());
        assertEquals(2, run("licenses", "match", tmp.resolve("missing").toString()).exit());
    }

    @Test
    void checkPassesOnATreeWithNoPublicFixturesAndOnAGoodOne() throws IOException {
        Result none = run("licenses", "check", "--root", tmp.toString());
        assertEquals(0, none.exit(), none.err());
        assertTrue(none.out().contains("no public fixtures"), none.out());
        program("Gcd", MIT, "MIT");
        Result ok = run("licenses", "check", "--root", tmp.toString());
        assertEquals(0, ok.exit(), ok.out());
        assertTrue(ok.out().contains("ok   tests/fixtures/public/s/Gcd (MIT)"), ok.out());
    }

    @Test
    void checkFailsOnAProgramWhoseSourceMdNamesAnotherLicense() throws IOException {
        program("Gcd", MIT, "ISC");
        Result r = run("licenses", "check", "--root", tmp.toString());
        assertEquals(1, r.exit());
        assertTrue(r.out().contains("FAIL tests/fixtures/public/s/Gcd: SOURCE.md names ISC"), r.out());
        assertTrue(r.out().contains("1 failing"), r.out());
    }

    // ---- licenses jar (M7-T1b): the jars are built here from the reviewed texts and stand-ins -------------------------------

    private static final byte[] CLASS = {(byte) 0xCA, (byte) 0xFE, (byte) 0xBA, (byte) 0xBE, 0, 0, 0, 52};

    private static byte[] apache() throws IOException {
        try (java.io.InputStream in = achates.license.LicenseMatcher.class.getResourceAsStream("/readings/LICENSE.Apache-2.0.txt")) {
            return in.readAllBytes();
        }
    }

    private Path jar(String name, Object... entries) throws IOException {
        Path p = tmp.resolve(name);
        try (java.util.zip.ZipOutputStream out = new java.util.zip.ZipOutputStream(Files.newOutputStream(p))) {
            for (int i = 0; i < entries.length; i += 2) {
                out.putNextEntry(new java.util.zip.ZipEntry((String) entries[i]));
                out.write(entries[i + 1] instanceof String t ? t.getBytes(java.nio.charset.StandardCharsets.UTF_8) : (byte[]) entries[i + 1]);
                out.closeEntry();
            }
        }
        return p;
    }

    private Path codec() throws IOException {
        var readings = achates.license.ReviewedReadings.all();
        var manifest = readings.get(8);
        var notice = readings.get(9);
        var pom = readings.get(10);
        assertEquals("commons-codec-1.23.0.pom.xml", pom.resource());
        return jar("codec.jar", "org/apache/commons/codec/Encoder.class", CLASS, "META-INF/LICENSE.txt", apache(),
                manifest.path(), manifest.text(), notice.path(), notice.text(), pom.path(), pom.text());
    }

    @Test
    void jarSaysClearWithTheLicensesAndWhatRule3ReadOrRefusesWithTheDecidingFile() throws IOException {
        Path ok = codec();
        Result clear = run("licenses", "jar", ok.toString());
        assertEquals(0, clear.exit(), clear.out() + clear.err());
        assertEquals(ok + ": clear: Apache-2.0 (1 class files; license files: META-INF/LICENSE.txt; rule 3 read: META-INF/MANIFEST.MF, META-INF/NOTICE.txt, "
                + "META-INF/maven/commons-codec/commons-codec/pom.xml)\n", clear.out());
        String pom = "<project><licenses><license><name>GPL-3.0</name></license></licenses></project>\n";
        Path bad = jar("bad.jar", "a/B.class", CLASS, "META-INF/LICENSE", apache(), "META-INF/maven/g/a/pom.xml", pom);
        Result refused = run("licenses", "jar", ok.toString(), bad.toString());
        assertEquals(1, refused.exit(), refused.out());
        String hash = achates.license.ReviewedReadings.hash(pom.getBytes(java.nio.charset.StandardCharsets.UTF_8));
        assertEquals(clear.out() + bad + ": refused: LICENSE_UNCLEAR (rule 3): META-INF/maven/g/a/pom.xml: no reviewed METADATA reading for SHA-256 " + hash + "\n",
                refused.out());
    }

    @Test
    void jarRefusesEachStandInOfTheReviewersListWithItsRuleAndFile() throws IOException {
        byte[] apache = apache();
        String gpl = "This text is not a license that anyone has listed.\n";
        record Case(Path jar, String expected) {}
        for (Case c : java.util.List.of(
                new Case(jar("pom.jar", "a/B.class", CLASS, "META-INF/LICENSE", apache, "META-INF/maven/g/a/pom.xml",
                        "<project><licenses><license><name>GPL-3.0</name></license></licenses></project>\n"),
                        "LICENSE_UNCLEAR (rule 3): META-INF/maven/g/a/pom.xml: no reviewed METADATA reading"),
                new Case(jar("manifest.jar", "a/B.class", CLASS, "META-INF/LICENSE", apache, "META-INF/MANIFEST.MF",
                        "Manifest-Version: 1.0\r\nBundle-License: GPL-3.0-only\r\n\r\n"),
                        "LICENSE_UNCLEAR (rule 3): META-INF/MANIFEST.MF: no reviewed METADATA reading"),
                new Case(jar("notice.jar", "a/B.class", CLASS, "META-INF/LICENSE", apache, "META-INF/NOTICE", "This product is under the GPL.\n"),
                        "LICENSE_UNCLEAR (rule 3): META-INF/NOTICE: no reviewed PROSE reading"),
                new Case(jar("bc.jar", "org/bouncycastle/LICENSE.class", CLASS, "org/bouncycastle/A.class", CLASS),
                        "LICENSE_UNCLEAR (rule 2): org/bouncycastle/LICENSE.class: not valid UTF-8"),
                new Case(jar("shaded.jar", "a/B.class", CLASS, "META-INF/LICENSE", apache, "META-INF/licenses/foo/LICENSE", gpl),
                        "LICENSE_UNCLEAR (rule 2): META-INF/licenses/foo/LICENSE: the text matches no listed license"),
                new Case(jar("beside.jar", "a/B.class", CLASS, "shaded/D.class", CLASS, "META-INF/LICENSE", apache, "shaded/LICENSE", gpl),
                        "LICENSE_UNCLEAR (rule 2): shaded/LICENSE: the text matches no listed license"),
                new Case(jar("none.jar", "a/B.class", CLASS), "LICENSE_MISSING (rule 1): a/B.class: no license file covers it"))) {
            Result r = run("licenses", "jar", c.jar().toString());
            assertEquals(1, r.exit(), c.jar() + ": " + r.out());
            assertTrue(r.out().contains(c.jar() + ": refused: " + c.expected()), r.out());
        }
    }

    @Test
    void jarExitsTwoOnAReadErrorAndStillAnswersTheOthersAndPrintsAtMostTwentyReasons() throws IOException {
        Path text = tmp.resolve("not.jar");
        Files.writeString(text, "this is not a zip file");
        Path ok = codec();
        Result r = run("licenses", "jar", text.toString(), ok.toString(), tmp.resolve("missing.jar").toString());
        assertEquals(2, r.exit());
        assertTrue(r.out().startsWith(ok + ": clear: Apache-2.0"), r.out());
        assertTrue(r.err().contains("achates licenses: cannot read " + text + ": "), r.err());
        assertTrue(r.err().contains("achates licenses: cannot read " + tmp.resolve("missing.jar") + ": "), r.err());
        // A refusal and a read error: the read error's exit.
        Path no = jar("none.jar", "a/B.class", CLASS);
        assertEquals(2, run("licenses", "jar", no.toString(), text.toString()).exit());
        // 25 license files that are no license: 20 lines and the count.
        Object[] entries = new Object[2 + 25 * 2];
        entries[0] = "a/B.class";
        entries[1] = CLASS;
        for (int i = 0; i < 25; i++) {
            entries[2 + 2 * i] = String.format("a/LICENSE-%02d", i);
            entries[3 + 2 * i] = "nothing\n";
        }
        Path many = jar("many.jar", entries);
        Result m = run("licenses", "jar", many.toString());
        assertEquals(1, m.exit());
        assertEquals(21, m.out().lines().count(), m.out());
        assertTrue(m.out().endsWith(many + ": refused: and 5 more\n"), m.out());
    }

    @Test
    void jarsAreCheckedInTheOrderGivenAndTheOutputIsTheSameEveryTime() throws IOException {
        Path a = codec();
        Path b = jar("none.jar", "a/B.class", CLASS);
        Result first = run("licenses", "jar", b.toString(), a.toString());
        Result second = run("licenses", "jar", b.toString(), a.toString());
        assertEquals(first, second);
        assertTrue(first.out().indexOf(b.toString()) < first.out().indexOf(a.toString()), first.out());
        assertEquals(0, run("licenses", "jar", "--help").exit());
        assertTrue(run("licenses", "jar", "--help").out().contains("JAR"));
        assertEquals(2, run("licenses", "jar").exit());
    }
}
