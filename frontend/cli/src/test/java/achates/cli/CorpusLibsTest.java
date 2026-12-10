package achates.cli;

import static org.junit.jupiter.api.Assertions.assertDoesNotThrow;
import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertTrue;

import java.nio.file.Files;
import java.nio.file.Path;
import java.util.List;
import java.util.Map;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;

/** {@code realworld/libs.toml}: the reader, and the check of the jars against their pins (docs/scan.md section 8). */
@Tag("fast")
class CorpusLibsTest {
    @TempDir Path tmp;

    private static final String HASH = "0".repeat(64);

    private static String table(String name, String extra) {
        return "name = \"" + name + "\"\nlanguage = \"java\"\nfile = \"" + name + ".jar\"\nurl = \"https://example.invalid/" + name + ".jar\"\nsha256 = \"" + HASH + "\"\n" + extra;
    }

    @Test
    void theCommittedFileReadsAsSevenLibrariesWithTheirDependencies() throws Exception {
        Path root = FixturesCommand.findRoot(Path.of("").toAbsolutePath());
        List<CorpusLibs.Library> libs = CorpusLibs.read(root.resolve("realworld/libs.toml"));
        assertEquals(List.of("commons-codec", "commons-lang3", "joda-time", "commons-numbers-core", "commons-numbers-fraction", "lets-plot-commons", "lets-plot-datamodel"),
                libs.stream().map(CorpusLibs.Library::name).toList());
        CorpusLibs.Library fraction = libs.get(4);
        assertEquals(List.of("commons-numbers-core"), fraction.dependencies().stream().map(CorpusLibs.Jar::name).toList());
        assertEquals(List.of("commons-numbers-fraction-1.3.jar", "commons-numbers-core-1.3.jar"), fraction.classPath().stream().map(CorpusLibs.Jar::file).toList());
        assertFalse(fraction.usesKotlinStdlib());
        CorpusLibs.Library datamodel = libs.get(6);
        assertEquals("kotlin", datamodel.jar().language());
        assertTrue(datamodel.usesKotlinStdlib());
        assertEquals(List.of("lets-plot-commons"), datamodel.dependencies().stream().map(CorpusLibs.Jar::name).toList());
        for (CorpusLibs.Library l : libs) {
            for (CorpusLibs.Jar j : l.classPath()) {
                assertEquals(64, j.sha256().length(), j.file());
                assertTrue(j.url().startsWith("https://repo1.maven.org/maven2/"), j.url());
            }
        }
    }

    @Test
    void theCommittedFileCarriesTheThreeBoundsOfDecisionM7T4() throws Exception {
        Path root = FixturesCommand.findRoot(Path.of("").toAbsolutePath());
        List<CorpusLibs.Library> libs = CorpusLibs.read(root.resolve("realworld/libs.toml"));
        Map<String, List<String>> bounds = new java.util.LinkedHashMap<>();
        for (CorpusLibs.Library l : libs) {
            bounds.put(l.name(), l.bounds().stream().map(b -> b.method() + " " + b.bound()).toList());
        }
        assertEquals(List.of("org.apache.commons.codec.digest.Blake3#unpackInts([BI)[I #1 in -65536..65536", "org.apache.commons.codec.digest.Blake3#access$000([BI)[I #1 in -65536..65536"),
                bounds.get("commons-codec"));
        assertEquals(List.of("org.apache.commons.lang3.text.StrBuilder#lambda$ensureCapacity$0(I)[C #0 in -65536..65536"), bounds.get("commons-lang3"));
        for (String other : List.of("joda-time", "commons-numbers-core", "commons-numbers-fraction", "lets-plot-commons", "lets-plot-datamodel")) {
            assertEquals(List.of(), bounds.get(other), other);
        }
    }

    private static final String BOUNDS_HEAD = "schema = 1\n[[library]]\n" + table("a", "");

    private static int lineOf(String text, String needle) {
        String[] lines = text.split("\n", -1);
        for (int i = 0; i < lines.length; i++) {
            if (lines[i].startsWith(needle)) {
                return i + 1;
            }
        }
        throw new AssertionError(needle);
    }

    @Test
    void perMethodBoundsReadWithTheLinesOfTheirKeysAndBelongToTheirLibrary() throws Exception {
        String text = BOUNDS_HEAD + "\n[[library.bounds]]\nmethod = \"p.A$B#f([BI)[I\"\nbound = \"#1 in -65536..65536\" # why\n"
                + "[[library.bounds]]\nmethod = \"p.A$B#f([BI)[I\"\nbound = \"len(#0) in 0..4\"\n"
                + "[[library.bounds]]\nmethod = \"p.A#<init>(I)V\"\nbound = \"x in 1..2\"\n"
                + "[[library]]\n" + table("b", "");
        List<CorpusLibs.Library> libs = CorpusLibs.parse("t", text);
        assertEquals(3, libs.get(0).bounds().size());
        assertEquals(List.of(), libs.get(1).bounds());
        CorpusLibs.Bound first = libs.get(0).bounds().get(0);
        assertEquals("p.A$B#f([BI)[I", first.method());
        assertEquals("#1 in -65536..65536", first.bound());
        assertEquals("#1", first.parsed().target());
        assertEquals(-65536, first.parsed().lo());
        assertEquals(65536, first.parsed().hi());
        assertEquals(lineOf(text, "method = \"p.A$B#f([BI)[I\""), first.methodLine());
        assertEquals(first.methodLine() + 1, first.boundLine());
        assertEquals("len(#0)", libs.get(0).bounds().get(1).parsed().target());
        assertEquals("p.A#<init>(I)V", libs.get(0).bounds().get(2).method());
    }

    @Test
    void aBoundTableThatIsNotOneMethodAndOneEntryOfTheHeaderGrammarIsRefusedWithItsLine() {
        Map<String, String> bad = new java.util.LinkedHashMap<>();
        bad.put("no key but method and bound", "[[library.bounds]]\nmethod = \"p.A#f(I)I\"\nbound = \"#0 in 0..9\"\nwhy = \"x\"\n");
        bad.put("no bound", "[[library.bounds]]\nmethod = \"p.A#f(I)I\"\n");
        bad.put("no method", "[[library.bounds]]\nbound = \"#0 in 0..9\"\n");
        bad.put("method is not an id", "[[library.bounds]]\nmethod = \"p.A.f\"\nbound = \"#0 in 0..9\"\n");
        bad.put("method without a descriptor", "[[library.bounds]]\nmethod = \"p.A#f\"\nbound = \"#0 in 0..9\"\n");
        bad.put("bound is not the grammar", "[[library.bounds]]\nmethod = \"p.A#f(I)I\"\nbound = \"#0 within 0..9\"\n");
        bad.put("lo above hi", "[[library.bounds]]\nmethod = \"p.A#f(I)I\"\nbound = \"#0 in 9..0\"\n");
        bad.put("a length below 0", "[[library.bounds]]\nmethod = \"p.A#f([I)I\"\nbound = \"len(#0) in -1..9\"\n");
        bad.put("two entries", "[[library.bounds]]\nmethod = \"p.A#f(II)I\"\nbound = \"#0 in 0..9, #1 in 0..9\"\n");
        bad.put("an integer where a string", "[[library.bounds]]\nmethod = \"p.A#f(I)I\"\nbound = 5\n");
        bad.put("the same target twice", "[[library.bounds]]\nmethod = \"p.A#f(I)I\"\nbound = \"#0 in 0..9\"\n[[library.bounds]]\nmethod = \"p.A#f(I)I\"\nbound = \"#0 in 1..8\"\n");
        bad.forEach((why, tables) -> {
            String text = BOUNDS_HEAD + tables;
            CorpusLibs.LibsException e = assertThrows(CorpusLibs.LibsException.class, () -> CorpusLibs.parse("libs.toml", text), why);
            assertTrue(e.getMessage().startsWith("libs.toml:"), why + ": " + e.getMessage());
            int line = Integer.parseInt(e.getMessage().split(":")[1]);
            assertTrue(line > lineOf(text, "[[library.bounds]]") - 1 && line <= text.split("\n", -1).length, why + ": " + e.getMessage());
        });
        CorpusLibs.LibsException twice = assertThrows(CorpusLibs.LibsException.class, () -> CorpusLibs.parse("libs.toml", BOUNDS_HEAD + bad.get("the same target twice")));
        assertTrue(twice.getMessage().contains("bounded twice"), twice.getMessage());
        assertTrue(twice.getMessage().startsWith("libs.toml:" + ((BOUNDS_HEAD + bad.get("the same target twice")).split("\n", -1).length - 1) + ":"), "the second bound's line: " + twice.getMessage());
        assertThrows(CorpusLibs.LibsException.class, () -> CorpusLibs.parse("t", "schema = 1\n[[library.bounds]]\nmethod = \"p.A#f(I)I\"\nbound = \"#0 in 0..9\"\n"), "before any library");
        // two targets of one method, and one target of two methods, are fine
        CorpusLibs.Library ok = assertDoesNotThrow(() -> CorpusLibs.parse("t", BOUNDS_HEAD + "[[library.bounds]]\nmethod = \"p.A#f(II)I\"\nbound = \"#0 in 0..9\"\n"
                + "[[library.bounds]]\nmethod = \"p.A#f(II)I\"\nbound = \"#1 in 0..9\"\n[[library.bounds]]\nmethod = \"p.A#g(II)I\"\nbound = \"#0 in 0..9\"\n")).get(0);
        assertEquals(3, ok.bounds().size());
    }

    @Test
    void aSmallFileWithCommentsArraysAndADependencyReads() throws Exception {
        String text = "# comment\nschema = 1\n\n[[library]] # the library\n" + table("a", "platform = [\"kotlin-stdlib\", \"x\"] # trailing\n")
                + "\n[[library.dependencies]]\n" + table("b", "platform = []\n");
        List<CorpusLibs.Library> libs = CorpusLibs.parse("t", text);
        assertEquals(1, libs.size());
        assertEquals(List.of("kotlin-stdlib", "x"), libs.get(0).jar().platform());
        assertEquals("b.jar", libs.get(0).dependencies().get(0).file());
        assertTrue(libs.get(0).usesKotlinStdlib());
    }

    @Test
    void aFileThatIsNotTheSubsetIsRefusedWithItsLine() {
        Map<String, String> bad = new java.util.LinkedHashMap<>();
        bad.put("no library", "schema = 1\n");
        bad.put("unknown table", "[[other]]\n");
        bad.put("dependency first", "[[library.dependencies]]\n");
        bad.put("key before a table", "name = \"a\"\n");
        bad.put("a key twice", "[[library]]\n" + table("a", "") + "name = \"b\"\n");
        bad.put("missing url", "[[library]]\nname = \"a\"\nlanguage = \"java\"\nfile = \"a.jar\"\nsha256 = \"" + HASH + "\"\n");
        bad.put("language", "[[library]]\n" + table("a", "").replace("\"java\"", "\"scala\""));
        bad.put("path in file", "[[library]]\n" + table("a", "").replace("file = \"a.jar\"", "file = \"../a.jar\""));
        bad.put("sha256", "[[library]]\n" + table("a", "").replace(HASH, "abc"));
        bad.put("upper-case sha256", "[[library]]\n" + table("a", "").replace(HASH, "A".repeat(64)));
        bad.put("same library twice", "[[library]]\n" + table("a", "") + "[[library]]\n" + table("a", ""));
        bad.put("string that does not end", "[[library]]\nname = \"a\n");
        bad.put("bare word", "[[library]]\nname = a\n");
        bad.put("text after a value", "[[library]]\nname = \"a\" b\n");
        bad.put("escape", "[[library]]\nname = \"a\\q\"\n");
        bad.forEach((why, text) -> assertThrows(CorpusLibs.LibsException.class, () -> CorpusLibs.parse("t", text), why));
        CorpusLibs.LibsException e = assertThrows(CorpusLibs.LibsException.class, () -> CorpusLibs.parse("libs.toml", "schema = 1\n[[nope]]\n"));
        assertTrue(e.getMessage().startsWith("libs.toml:2:"), e.getMessage());
    }

    @Test
    void aJarThatIsMissingOrDiffersStopsTheRunAndTheRightOneDoesNot() throws Exception {
        Path jars = Files.createDirectories(tmp.resolve("jars"));
        Path core = CorpusTestJars.jar(jars.resolve("core.jar"), Map.of("p/Core.class", new byte[] {1, 2, 3}));
        Path lib = CorpusTestJars.jar(jars.resolve("lib.jar"), Map.of("p/Lib.class", new byte[] {4, 5, 6}));
        CorpusLibs.Library library = CorpusLibs.parse("t", CorpusTestJars.libsToml("lib", lib, "core", core)).get(0);
        CorpusLibs.verify(jars, library);

        Files.write(core, new byte[] {9});
        CorpusLibs.LibsException differs = assertThrows(CorpusLibs.LibsException.class, () -> CorpusLibs.verify(jars, library));
        assertTrue(differs.getMessage().contains("core.jar") && differs.getMessage().contains("pins"), differs.getMessage());

        Files.delete(core);
        CorpusLibs.LibsException missing = assertThrows(CorpusLibs.LibsException.class, () -> CorpusLibs.verify(jars, library));
        assertTrue(missing.getMessage().contains("is not there") && missing.getMessage().contains("https://example.invalid/core.jar"), missing.getMessage());
    }
}
