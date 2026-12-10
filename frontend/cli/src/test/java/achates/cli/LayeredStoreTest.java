package achates.cli;

import static org.junit.jupiter.api.Assertions.*;

import achates.verify.CacheKey;
import achates.verify.MemoCache;
import java.io.IOException;
import java.nio.file.*;
import java.nio.file.attribute.BasicFileAttributeView;
import java.nio.file.attribute.BasicFileAttributes;
import java.nio.file.attribute.FileTime;
import java.util.*;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;

@Tag("fast")
class LayeredStoreTest {
    @TempDir Path scratch;

    private static String listing(Path dir) throws IOException {
        StringBuilder result = new StringBuilder();
        try (var files = Files.walk(dir)) {
            for (Path p : files.sorted().toList()) {
                var a = Files.readAttributes(p, BasicFileAttributes.class, LinkOption.NOFOLLOW_LINKS);
                result.append(dir.relativize(p)).append(':').append(a.isDirectory()).append(':').append(a.size())
                        .append(':').append(a.lastModifiedTime()).append(':');
                if (a.isRegularFile()) result.append(HexFormat.of().formatHex(Files.readAllBytes(p)));
                result.append('\n');
            }
        }
        return result.toString();
    }

    @Test void existingCachesReadBelowInEveryResolvedSubStoreAndKeepLowerBytes() throws Exception {
        Path below = Files.createDirectory(scratch.resolve("lower"));
        Path above = scratch.resolve("upper");
        CacheKey key = new CacheKey().string("test", "same key");
        byte[] bytes = {1, 2, 3};
        for (String name : List.of("", "diff", "extract", "evidence", "conformance", "near-miss")) {
            new MemoCache(below.resolve(name)).put(key, bytes);
        }
        // CompileCache is deliberately unchanged, including its directory-valued entries.
        Class<?> cc = Class.forName("achates.fixture.CompileCache");
        var ctor = cc.getDeclaredConstructor(Path.class);
        var put = cc.getDeclaredMethod("store", String.class, Path.class);
        var get = cc.getDeclaredMethod("restore", String.class, Path.class);
        ctor.setAccessible(true); put.setAccessible(true); get.setAccessible(true);
        Path classes = Files.createDirectory(scratch.resolve("classes"));
        Files.createDirectory(classes.resolve("p"));
        Files.writeString(classes.resolve("p/A.class"), "class bytes");
        String c1 = "ab" + "1".repeat(62), c2 = "cd" + "2".repeat(62);
        put.invoke(ctor.newInstance(below), c1, classes);
        String before = listing(below);
        Path root = LayeredStore.root(above, below);
        for (String name : List.of("", "diff", "extract", "evidence", "conformance", "near-miss")) {
            MemoCache cache = new MemoCache(root.resolve(name));
            assertArrayEquals(bytes, cache.get(key).orElseThrow());
            assertArrayEquals(bytes, cache.getOrCompute(key, () -> { throw new AssertionError("computed hit"); }));
            assertFalse(cache.put(key, new byte[]{9}));
            CacheKey fresh = new CacheKey().string("new", name);
            assertTrue(cache.get(fresh).isEmpty());
            assertTrue(cache.put(fresh, bytes));
            assertArrayEquals(bytes, Files.readAllBytes(above.resolve(name).resolve(fresh.hex().substring(0, 2)).resolve(fresh.hex())));
        }
        assertTrue(new MemoCache(root.resolve("other")).get(key).isEmpty());
        Path out = Files.createDirectory(scratch.resolve("out"));
        Object compiled = ctor.newInstance(root);
        assertEquals(true, get.invoke(compiled, c1, out));
        assertEquals("class bytes", Files.readString(out.resolve("p/A.class")));
        put.invoke(compiled, c2, classes);
        put.invoke(compiled, c1, classes);
        assertFalse(Files.exists(above.resolve("compile/ab/" + c1)), "after restore");
        assertTrue(Files.isRegularFile(above.resolve("compile/cd/" + c2 + "/p/A.class")));
        assertFalse(Files.exists(above.resolve("compile/ab/" + c1)));
        assertThrows(NoSuchFileException.class, () -> Files.delete(root.resolve("compile/ab/" + c1 + "/p/A.class")));
        try (var paths = Files.walk(root)) {
            assertTrue(paths.anyMatch(p -> p.toString().endsWith(c1 + "/p/A.class")));
        }
        assertEquals(before, listing(below));
    }

    @Test void readUnionAndAllMutationsUseUpperOnly() throws Exception {
        Path below = Files.createDirectories(scratch.resolve("lower/dir")).getParent();
        Path above = Files.createDirectory(scratch.resolve("upper"));
        Files.writeString(below.resolve("dir/file"), "lower");
        String before = listing(below);
        Path root = LayeredStore.root(above, below), file = root.resolve("dir/file");
        assertEquals("lower", Files.readString(file));
        assertEquals(5L, Files.readAttributes(file, "basic:size").get("size"));
        root.getFileSystem().provider().checkAccess(file, AccessMode.READ);
        assertThrows(NoSuchFileException.class, () -> root.getFileSystem().provider().checkAccess(file, AccessMode.WRITE));
        assertTrue(Files.isSameFile(file, file));
        assertTrue(Files.isSameFile(file, below.resolve("dir/file")));
        assertNotNull(Files.getFileStore(file));
        assertFalse(Files.isHidden(file));
        assertThrows(FileAlreadyExistsException.class, () -> Files.newByteChannel(file, Set.of(StandardOpenOption.CREATE_NEW, StandardOpenOption.WRITE)));
        assertThrows(FileAlreadyExistsException.class, () -> Files.createLink(file, root.resolve("absent")));
        assertThrows(NoSuchFileException.class, () -> Files.delete(file));
        assertThrows(NoSuchFileException.class, () -> Files.move(file, root.resolve("dir/moved")));
        assertThrows(NoSuchFileException.class, () -> Files.setAttribute(file, "basic:lastModifiedTime", FileTime.fromMillis(1)));
        assertThrows(NoSuchFileException.class, () -> Files.getFileAttributeView(file, BasicFileAttributeView.class).setTimes(FileTime.fromMillis(1), null, null));
        Files.copy(file, root.resolve("dir/copied"));
        assertEquals("lower", Files.readString(above.resolve("dir/copied")));
        Files.writeString(file, "upper");
        assertEquals("upper", Files.readString(file));
        assertFalse(Files.isSameFile(file, below.resolve("dir/file")));
        Files.setAttribute(file, "basic:lastModifiedTime", FileTime.fromMillis(2));
        Files.getFileAttributeView(file, BasicFileAttributeView.class).setTimes(FileTime.fromMillis(3), null, null);
        assertEquals(FileTime.fromMillis(3), Files.getLastModifiedTime(above.resolve("dir/file")));
        Files.createLink(root.resolve("dir/link"), file);
        Files.move(root.resolve("dir/copied"), root.resolve("dir/moved"));
        Files.createDirectory(root.resolve("dir/new"));
        try (var paths = Files.list(root.resolve("dir"))) {
            assertEquals(Set.of("file", "link", "moved", "new"), new HashSet<>(paths.map(p -> p.getFileName().toString()).toList()));
        }
        Files.delete(file);
        assertEquals("lower", Files.readString(file));
        assertEquals(before, listing(below));
        // An upper file shadows a lower directory rather than exposing its children.
        Files.writeString(above.resolve("dir/new-shadow"), "upper file");
        Files.createDirectory(below.resolve("dir/new-shadow"));
        assertThrows(NotDirectoryException.class, () -> Files.list(root.resolve("dir/new-shadow")));
    }

    @Test void optionsPreservePlainRootAndRejectAliasedLayers() throws Exception {
        Path lower = Files.createDirectory(scratch.resolve("lower"));
        Path upper = scratch.resolve("upper");
        assertEquals(upper, CommandStore.create(upper, null, scratch, Map.of()).root());
        assertEquals(scratch.resolve(".achates-cache"), CommandStore.create(null, null, scratch, Map.of()).root());
        assertNotEquals(upper.getFileSystem(), CommandStore.create(null, null, scratch,
                Map.of("ACHATES_CACHE", upper.toString(), "ACHATES_CACHE_BELOW", lower.toString())).root().getFileSystem());
        assertThrows(IOException.class, () -> LayeredStore.root(lower, lower));
        assertThrows(IOException.class, () -> LayeredStore.root(lower.resolve("nested"), lower));
        Path alias = Files.createSymbolicLink(scratch.resolve("alias"), lower);
        assertThrows(IOException.class, () -> LayeredStore.root(alias.resolve("nested"), lower));
        Path root = LayeredStore.root(upper, lower);
        Path derived = root.resolve("diff").resolve("ab").normalize().toAbsolutePath();
        assertSame(root.getFileSystem(), derived.getFileSystem());
        assertEquals("diff/ab", root.relativize(derived).toString());
    }
}
