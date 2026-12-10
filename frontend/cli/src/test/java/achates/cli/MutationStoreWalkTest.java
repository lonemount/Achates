package achates.cli;

import static org.junit.jupiter.api.Assertions.*;
import java.io.*;
import java.lang.reflect.*;
import java.net.*;
import java.nio.file.*;
import java.util.*;
import org.junit.jupiter.api.*;
import org.junit.jupiter.api.io.TempDir;

@Tag("fast")
class MutationStoreWalkTest {
    @TempDir Path scratch;
    private Class<?> walker;
    private URLClassLoader loader;
    @BeforeEach void compileWalker() throws Exception {
        Path repo = FixturesCommand.findRoot(Path.of("").toAbsolutePath());
        Path cp = Files.createDirectory(scratch.resolve("check"));
        assertEquals(0, javax.tools.ToolProvider.getSystemJavaCompiler().run(null, null, null, "--release", "21", "-d", cp.toString(),
                repo.resolve("mutation/StoreWalk.java").toString()));
        loader = new URLClassLoader(new URL[]{cp.toUri().toURL()}, ClassLoader.getPlatformClassLoader()); walker = loader.loadClass("StoreWalk");
    }
    @AfterEach void closeWalker() throws Exception { if (loader != null) loader.close(); }
    private Object call(String name, Class<?>[] types, Object... args) throws Exception {
        try { return walker.getMethod(name, types).invoke(null, args); }
        catch (InvocationTargetException e) { if (e.getCause() instanceof Exception cause) throw cause; throw e; }
    }
    private List<?> walk(Path root, boolean times) throws Exception { return (List<?>)call("walk", new Class<?>[]{Path.class, boolean.class}, root, times); }
    private List<?> layout(Path root, Path... except) throws Exception { return (List<?>)call("layout", new Class<?>[]{Path.class, List.class}, root, List.of(except)); }
    private List<?> memo(Path root) throws Exception { return (List<?>)call("gateMemo", new Class<?>[]{Path.class, Set.class}, root, Set.of("a step")); }
    private Path file(Path root, String name, String bytes) throws IOException {
        Path path = root.resolve(name); Files.createDirectories(path.getParent()); Files.writeString(path, bytes); return path;
    }

    @Test void walksIncludeRootEntriesAndKindsWithoutFollowingLinksOrUsingTimes() throws Exception {
        Path root = Files.createDirectory(scratch.resolve("store")), other = Files.createDirectory(scratch.resolve("other"));
        assertEquals(List.of(), walk(root, false));
        Path value = file(root, "generator-key", "bytes");
        Files.createSymbolicLink(root.resolve("link"), other);
        file(other, "outside", "not part of the walk");
        var before = walk(root, false);
        assertEquals(2, before.size());
        assertTrue(before.toString().contains("other:120000"));
        assertFalse(before.toString().contains("outside"));
        Files.setLastModifiedTime(value, java.nio.file.attribute.FileTime.fromMillis(1));
        assertEquals(before, walk(root, false));
        Files.writeString(value, "changed");
        assertNotEquals(before, walk(root, false));
        assertThrows(IOException.class, () -> walk(scratch.resolve("missing"), false));
        assertThrows(IOException.class, () -> walk(root.resolve("link"), false));
    }

    @Test void gateAllowsOnlyItsExactMemoAndCostRecords() throws Exception {
        Path root = Files.createDirectory(scratch.resolve("gate-store"));
        String key = "ab" + "1".repeat(62);
        Path record = file(root, "gate/ab/" + key, "a step\n");
        String cost = HexFormat.of().formatHex(java.security.MessageDigest.getInstance("SHA-256").digest("a step".getBytes(java.nio.charset.StandardCharsets.UTF_8))).substring(0,16);
        Path timing = file(root, "gate/cost/" + cost, "123\n");
        assertEquals(List.of(), memo(root));
        Files.writeString(timing, "1.2\n"); assertEquals(1, memo(root).size()); Files.writeString(timing, "123\n");
        Files.writeString(record, "another step\n"); assertEquals(1, memo(root).size()); Files.writeString(record, "a step\n");
        Path unknown = file(root, "gate/ab/unknown", "anything"); assertEquals(1, memo(root).size()); Files.delete(unknown);
        Files.createDirectory(root.resolve("gate/install")); assertEquals(1, memo(root).size());
        file(root, "stray", "bytes"); assertEquals(2, memo(root).size());
    }

    @Test void layoutFindsFileAndCompileDirectoryKeysAndExcludesOnlyNamedStores() throws Exception {
        Path root = Files.createDirectory(scratch.resolve("layout"));
        file(root, ".git/objects/ab/" + "1".repeat(38), "git loose object");
        assertEquals(List.of(), layout(root));
        String key = "ab" + "1".repeat(62);
        Path below = root.resolve("below"); file(below, "diff/ab/" + key, "memo");
        Files.createDirectories(root.resolve("elsewhere/compile/ab/" + key));
        assertEquals(2, layout(root).size());
        assertEquals(1, layout(root, below).size());
        assertEquals(2, layout(root, root.resolve("absent")).size());
        Files.createSymbolicLink(root.resolve("link"), below);
        assertEquals(2, layout(root).size());
    }

    @Test void onlyTheNamedTimeLinesAreMasked() throws Exception {
        Path a = Files.createDirectory(scratch.resolve("a")), b = Files.createDirectory(scratch.resolve("b"));
        file(a, "diff/ab/key", "achates-diff-result/2\nstatus\tPASS\nmillis\t1\t2\n");
        file(b, "diff/ab/key", "achates-diff-result/2\nstatus\tPASS\nmillis\t3\t4\n");
        file(a, "conformance/ab/clock", "123\nresult\n"); file(b, "conformance/ab/clock", "456\nresult\n");
        file(a, "conformance/ab/result", "achates-conformance-result/2\nmillis\t1\t2\n");
        file(b, "conformance/ab/result", "achates-conformance-result/2\nmillis\t3\t4\n");
        assertNotEquals(walk(a, false), walk(b, false));
        assertEquals(walk(a, true), walk(b, true));
        Files.writeString(b.resolve("diff/ab/key"), "achates-diff-result/2\nstatus\tFAIL\nmillis\t3\t4\n");
        assertNotEquals(walk(a, true), walk(b, true));
        file(a, "other/key", "123\nresult\n"); file(b, "other/key", "456\nresult\n");
        assertNotEquals(walk(a, true), walk(b, true));
    }

    @Test void distinctUnixNameBytesNeverCollapseToTheSameReplacementCharacter() throws Exception {
        Path root = Files.createDirectory(scratch.resolve("names"));
        Path invalid = Path.of(URI.create(root.toUri().toString() + "%FF"));
        Files.writeString(invalid, "same"); Files.writeString(root.resolve("\ufffd"), "same");
        var names = walk(root, false);
        assertEquals(2, names.size());
        assertTrue(names.toString().contains("%FF")); assertTrue(names.toString().contains("%EF%BF%BD"));
        assertNotEquals(names.getFirst(), names.getLast());
    }
}
