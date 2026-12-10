package achates.lift;

import static org.junit.jupiter.api.Assertions.*;

import java.io.IOException;
import java.net.URLClassLoader;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.Arrays;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.jar.JarFile;
import java.util.stream.Stream;
import java.util.zip.ZipEntry;
import java.util.zip.ZipOutputStream;
import org.junit.jupiter.api.DynamicTest;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.TestFactory;
import org.junit.jupiter.api.io.TempDir;
import org.objectweb.asm.ClassReader;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.Opcodes;

/** Each measured class-path form is judged by the final T2a text, IR 2.6, rather than the old index's output. */
@Tag("fast")
class ClassPathRulesTest {
    @TempDir Path scratch;
    private static final String SHADOW = "kotlin/jvm/internal/Intrinsics";
    private static final String MF = "META-INF/MANIFEST.MF";
    private static final String MR = "Manifest-Version: 1.0\r\nMulti-Release: true\r\n\r\n";

    @TestFactory Stream<DynamicTest> measuredForms() {
        // r2 section 1, including its grouped rows, followed by the 21 new round-3 forms.
        return Stream.of("dir", "two-elements", "mr-v9", "mr-f3", "mr-module-info-class", "mr-n5", "plain-s27",
                "plain-v9", "+force", "mr-v22", "mr-module-descriptor", "mr-metainf", "class-path", "index-list", "+enable",
                "nested", "dir-manifest", "wrong-name", "wrong-name2", "duplicate", "after-std", "bang", "hash",
                "not-a-zip", "missing", "dir-entry-class", "empty-class-entry", "truncated-class-entry", "md-under-name",
                "md-under-name-dir", "acc-module-52", "module-info-52", "symlink-dir", "elem-symlink", "dangling",
                "symlink-loop", "mf-lower-name", "mf-attr-case", "mf-continuation", "mf-named-section", "cp-dir-value",
                "mf-two-names", "class-ext-case", "backslash", "leading-slash", "dot-segment", "empty-element")
                .map(id -> DynamicTest.dynamicTest(id, () -> form(id)));
    }

    private void form(String id) throws Exception {
        Path root = Files.createDirectories(scratch.resolve(id.replace('+', '_')));
        Path pin = ClassPath.pinnedKotlinStdlib().orElseThrow();
        byte[] a = clazz("p/A", 1), shadow = clazz(SHADOW, 2);
        switch (id) {
            case "dir" -> held(List.of(directory(root, Map.of("p/A.class", a))), "p.A", a, 1);
            case "two-elements" -> held(List.of(jar(root.resolve("first.jar"), Map.of("p/A.class", a)),
                    jar(root.resolve("second.jar"), Map.of("p/A.class", clazz("p/A", 2)))), "p.A", a, 1);
            case "mr-v9", "plain-v9", "+force", "mr-v22" -> {
                String path = "META-INF/versions/" + (id.equals("mr-v22") ? "22" : "9") + "/p/A.class";
                Map<String, byte[]> files = entries("p/A.class", a, path, clazz("p/A", 2));
                if (id.startsWith("mr-")) files.put(MF, utf(MR));
                Path jar = jar(root.resolve("u.jar"), files);
                stopped("CP1", jar, path);
                if (id.equals("+force")) {
                    run(root, java(), "-Djdk.util.jar.enableMultiRelease=force", "-cp", absoluteClasspath(), PropertyForm.class.getName(), "CP1", jar.toString());
                }
            }
            case "mr-f3" -> {
                String path = "META-INF/versions/9/" + SHADOW + ".class";
                Path jar = jar(root.resolve("u.jar"), entries(MF, utf(MR), path, shadow));
                stopped("CP1", jar, path, List.of(jar, pin));
            }
            case "mr-module-info-class", "mr-n5", "plain-s27" -> {
                String path = "META-INF/versions/9/" + (id.equals("mr-module-info-class") ? "module-info" : "p/Sub") + ".class";
                String name = id.equals("mr-module-info-class") ? "module-info" : "META-INF/versions/9/p/Sub";
                Map<String, byte[]> files = entries(path, clazz(name, 2));
                if (!id.equals("plain-s27")) files.put(MF, utf(MR));
                stopped("CP1", jar(root.resolve("u.jar"), files), path);
            }
            case "mr-module-descriptor" -> {
                Path jar = jar(root.resolve("u.jar"), entries(MF, utf(MR), "META-INF/versions/9/module-info.class", module()));
                ClassPath cp = ClassPath.of(List.of(jar));
                assertTrue(cp.classes().isEmpty());
                assertArrayEquals(module(), cp.find("META-INF.versions.9.module-info").orElseThrow());
            }
            case "mr-metainf" -> {
                byte[] bytes = clazz("META-INF/x/Y", 1);
                held(List.of(jar(root.resolve("u.jar"), entries(MF, utf(MR), "META-INF/x/Y.class", bytes))), "META-INF.x.Y", bytes, 1);
            }
            case "class-path", "mf-lower-name", "mf-attr-case", "mf-continuation", "cp-dir-value", "mf-two-names" -> {
                String manifestName = id.equals("mf-lower-name") ? "meta-inf/manifest.mf" : MF;
                String attribute = id.equals("mf-attr-case") ? "CLASS-PATH: s.jar" : id.equals("mf-continuation")
                        ? "Class-Path: s.\r\n jar" : id.equals("cp-dir-value") ? "Class-Path: sdir/" : "Class-Path: s.jar";
                jar(root.resolve("s.jar"), entries(SHADOW + ".class", shadow, "q/Hidden.class", clazz("q/Hidden", 2)));
                if (id.equals("cp-dir-value")) directory(root.resolve("sdir"), Map.of(SHADOW + ".class", shadow));
                Map<String, byte[]> files = entries("p/A.class", a, manifestName, utf("Manifest-Version: 1.0\r\n" + attribute + "\r\n\r\n"));
                if (id.equals("mf-two-names")) {
                    files.put(MF, utf("Manifest-Version: 1.0\r\n\r\n"));
                    files.put("meta-inf/manifest.mf", utf("Manifest-Version: 1.0\r\nClass-Path: s.jar\r\n\r\n"));
                }
                Path jar = jar(root.resolve("u.jar"), files);
                stopped("CP2", jar, manifestName, List.of(jar, pin));
            }
            case "mf-named-section" -> held(List.of(jar(root.resolve("u.jar"), entries("p/A.class", a, MF,
                    utf("Manifest-Version: 1.0\r\n\r\nName: p/A.class\r\nClass-Path: s.jar\r\n\r\n")))), "p.A", a, 1);
            case "index-list", "+enable", "nested" -> {
                Path inner = jar(root.resolve("s.jar"), entries(SHADOW + ".class", shadow, "q/Hidden.class", clazz("q/Hidden", 2)));
                Map<String, byte[]> files = entries("p/A.class", a);
                files.put(id.equals("nested") ? "lib/s.jar" : "META-INF/INDEX.LIST", id.equals("nested") ? Files.readAllBytes(inner)
                        : utf("JarIndex-Version: 1.0\n\ns.jar\nkotlin/jvm/internal\nq\n"));
                Path jar = jar(root.resolve("u.jar"), files);
                ClassPath cp = ClassPath.of(List.of(jar, pin));
                assertEquals(Set.of("p.A"), cp.classes());
                assertTrue(cp.platform("kotlin.jvm.internal.Intrinsics"));
                assertTrue(cp.find("q.Hidden").isEmpty());
                if (id.equals("+enable")) {
                    run(root, java(), "-Djdk.net.URLClassPath.enableJarIndex=true", "-cp", absoluteClasspath(), PropertyForm.class.getName(), "index", jar.toString(), pin.toString());
                }
                try (var loader = loader(List.of(jar, pin))) {
                    assertThrows(ClassNotFoundException.class, () -> loader.loadClass("q.Hidden"));
                    assertEquals(pin.toUri().toURL(), loader.loadClass("kotlin.jvm.internal.Intrinsics").getProtectionDomain().getCodeSource().getLocation());
                }
            }
            case "dir-manifest" -> {
                String path = "META-INF/versions/9/" + SHADOW + ".class";
                Path dir = directory(root, entries(MF, utf("Manifest-Version: 1.0\r\nClass-Path: s.jar\r\nMulti-Release: true\r\n\r\n"), path, shadow));
                stopped("CP1", dir, path, List.of(dir, pin));
            }
            case "wrong-name", "wrong-name2" -> {
                String path = id.equals("wrong-name") ? SHADOW + ".class" : "q/Fake.class";
                Path dir = directory(root, Map.of(path, id.equals("wrong-name") ? clazz("q/Other", 2) : shadow));
                stopped("CP4", dir, path, List.of(dir, pin));
            }
            case "duplicate" -> stopped("CP3", duplicate(root.resolve("u.jar"), "p/A.class", a, clazz("p/A", 2)), "p/A.class");
            case "after-std" -> {
                Path dir = directory(root, Map.of(SHADOW + ".class", shadow));
                stopped("P2k", dir, SHADOW + ".class", List.of(pin, dir));
            }
            case "bang", "hash" -> {
                Path special = root.resolve(id.equals("bang") ? "bang!" : "h#x %20");
                Files.createDirectories(special);
                if (id.equals("bang")) jar(root.resolve("bang"), Map.of("p/A.class", clazz("p/A", 2)));
                held(List.of(jar(special.resolve("u.jar"), Map.of("p/A.class", a))), "p.A", a, 1);
            }
            case "missing", "not-a-zip" -> {
                Path file = root.resolve("u.jar");
                if (id.equals("not-a-zip")) Files.writeString(file, "not a zip");
                IOException stop = assertThrows(IOException.class, () -> ClassPath.of(List.of(file, pin)));
                assertTrue(stop.getMessage().contains(file.toString()), stop.getMessage());
            }
            case "dir-entry-class" -> {
                Path jar = jar(root.resolve("u.jar"), entries(SHADOW + ".class/", new byte[0], "p/A.class", a));
                ClassPath cp = ClassPath.of(List.of(jar, pin));
                assertEquals(Set.of("p.A"), cp.classes());
                assertTrue(cp.platform("kotlin.jvm.internal.Intrinsics"));
            }
            case "empty-class-entry" -> {
                Path jar = jar(root.resolve("u.jar"), Map.of(SHADOW + ".class", new byte[0]));
                ClassPath cp = ClassPath.of(List.of(jar, pin));
                assertEquals(Set.of("kotlin.jvm.internal.Intrinsics"), cp.classes());
                assertArrayEquals(new byte[0], cp.find("kotlin.jvm.internal.Intrinsics").orElseThrow());
                // CP/P2k do not replace CF3: lifting still fails on the non-magic first hit.
                LiftFailure stop = assertThrows(LiftFailure.class, () -> new World(cp, true).index());
                assertTrue(stop.getMessage().contains("cannot be read"));
            }
            case "truncated-class-entry" -> {
                // A magic file stops at its read (P2k): CF3's failure of the class, before P2k is asked, raised by every lookup.
                Path jar = jar(root.resolve("u.jar"), Map.of(SHADOW + ".class", Arrays.copyOf(shadow, 40)));
                ClassPath cp = ClassPath.of(List.of(jar, pin));
                LiftFailure stop = assertThrows(LiftFailure.class, () -> new World(cp, true).index());
                assertEquals("kotlin.jvm.internal.Intrinsics", stop.methodId());
                assertTrue(stop.getMessage().startsWith("kotlin.jvm.internal.Intrinsics: the class file cannot be read: "), stop.getMessage());
                assertSame(stop, carried(() -> cp.find("kotlin.Unit")));
                assertFalse(cp.platform("kotlin.Unit"), "a stopped index returns no class");
            }
            case "md-under-name", "md-under-name-dir" -> {
                Path element = id.endsWith("-dir") ? directory(root, Map.of(SHADOW + ".class", module()))
                        : jar(root.resolve("u.jar"), Map.of(SHADOW + ".class", module()));
                stopped("P2k", element, SHADOW + ".class", List.of(element, pin));
                assertTrue(ClassPath.of(List.of(element)).classes().isEmpty());
            }
            case "acc-module-52", "module-info-52" -> {
                String name = id.equals("acc-module-52") ? SHADOW : "p/module-info";
                byte[] bytes = clazz(name, 1, Opcodes.V1_8, Opcodes.ACC_PUBLIC | Opcodes.ACC_MODULE);
                Path jar = jar(root.resolve("u.jar"), Map.of(name + ".class", bytes));
                held(List.of(jar), name.replace('/', '.'), bytes, 1);
                if (id.equals("acc-module-52")) stopped("P2k", jar, name + ".class", List.of(jar, pin));
            }
            case "symlink-dir", "elem-symlink", "dangling", "symlink-loop" -> {
                Path target = directory(root.resolve("target"), Map.of("p/A.class", a));
                Path dir = Files.createDirectories(root.resolve("unit"));
                if (id.equals("symlink-dir")) Files.createSymbolicLink(dir.resolve("p"), target.resolve("p"));
                if (id.equals("elem-symlink")) {
                    dir = Files.createSymbolicLink(root.resolve("link"), target);
                }
                if (id.equals("dangling") || id.equals("symlink-loop")) {
                    directory(dir, Map.of("p/A.class", a));
                    Files.createSymbolicLink(dir.resolve(id.equals("dangling") ? "p/B.class" : "q"), id.equals("dangling") ? root.resolve("absent") : dir);
                }
                if (id.equals("symlink-loop")) {
                    Path element = dir;
                    assertThrows(java.nio.file.FileSystemLoopException.class, () -> ClassPath.of(List.of(element)));
                } else {
                    held(List.of(dir), "p.A", a, 1);
                    if (id.equals("dangling")) assertTrue(ClassPath.of(List.of(dir)).find("p.B").isEmpty());
                }
            }
            case "class-ext-case", "backslash", "leading-slash", "dot-segment" -> {
                String path = switch (id) {
                    case "class-ext-case" -> SHADOW + ".CLASS";
                    case "backslash" -> "kotlin\\jvm\\internal\\Intrinsics.class";
                    case "leading-slash" -> "/" + SHADOW + ".class";
                    default -> "kotlin/./jvm/internal/Intrinsics.class";
                };
                Path jar = jar(root.resolve("u.jar"), Map.of(path, shadow));
                stopped("CP4", jar, path, List.of(jar, pin));
            }
            case "empty-element" -> {
                // Path.of("") is the current directory; the CLI drops raw empty fields before this API.
                // Avoid depending on the test process's cwd: ask it in a child with a planted working directory.
                directory(root, entries(SHADOW + ".class", shadow, "q/Empty.class", clazz("q/Empty", 1)));
                run(root, java(), "-cp", absoluteClasspath(), EmptyElement.class.getName());
            }
            default -> fail("unjudged form " + id);
        }
    }

    @Test void p2kReadsEveryOtherElementAndEveryPackageFromThePin() throws Exception {
        Path pin = ClassPath.pinnedKotlinStdlib().orElseThrow();
        ClassPath library = ClassPath.of(List.of(pin));
        assertEquals(47, library.libraryPackages().size());
        for (String name : List.of(SHADOW, "kotlin/KotlinNullPointerException", "kotlin/UInt$Companion")) {
            Path dir = directory(scratch.resolve(name.replace('/', '_')), Map.of(name + ".class", clazz(name, 1)));
            assertTrue(ClassPath.of(List.of(dir)).classes().contains(name.replace('/', '.')));
            stopped("P2k", dir, name + ".class", List.of(dir, pin));
            stopped("P2k", dir, name + ".class", List.of(pin, dir));
        }
        // Read the set independently from the pin's root entry paths, not a copied package list or kotlin/** test.
        Set<String> actual = new java.util.HashSet<>();
        try (JarFile jar = new JarFile(pin.toFile(), false)) {
            for (var entry : jar.stream().toList()) {
                String name = entry.getName();
                if (entry.isDirectory() || !name.endsWith(".class") || name.startsWith("META-INF/versions/")) continue;
                try (var in = jar.getInputStream(entry)) {
                    ClassReader reader = new ClassReader(in.readAllBytes());
                    if (reader.readUnsignedShort(6) >= 53 && (reader.getAccess() & Opcodes.ACC_MODULE) != 0) continue;
                    String internal = reader.getClassName();
                    actual.add(internal.substring(0, internal.lastIndexOf('/')));
                }
            }
        }
        assertEquals(actual, library.libraryPackages());
        for (String pkg : actual) {
            String name = pkg + "/AdditionalClass";
            Path dir = directory(scratch.resolve("all-packages"), Map.of(name + ".class", clazz(name, 1)));
            stopped("P2k", dir, name + ".class", List.of(pin, dir));
            Files.delete(dir.resolve(name + ".class"));
        }
    }

    @Test void cp4ChecksLosingHitsCaseDifferencesAndLiteralBackslashes() throws Exception {
        Path first = directory(scratch.resolve("first"), Map.of("p/A.class", clazz("p/A", 1)));
        Path second = directory(scratch.resolve("second"), Map.of("p/A.class", clazz("p/B", 2)));
        stopped("CP4", second, "p/A.class", List.of(first, second));
        for (boolean jar : List.of(false, true)) {
            Map<String, byte[]> files = Map.of("KOTLIN/jvm/internal/Intrinsics.class", clazz(SHADOW, 1));
            Path path = jar ? jar(scratch.resolve("case.jar"), files) : directory(scratch.resolve("case"), files);
            stopped("CP4", path, "KOTLIN/jvm/internal/Intrinsics.class", List.of(path, ClassPath.pinnedKotlinStdlib().orElseThrow()));
        }
        byte[] bytes = clazz("p\\Sub", 1);
        held(List.of(jar(scratch.resolve("literal.jar"), Map.of("p\\Sub.class", bytes))), "p\\Sub", bytes, 1);
    }

    @Test void p2kRejectsRepackedCopiesButAcceptsIdenticalCopiesAndProtectsChains() throws Exception {
        Path pin = ClassPath.pinnedKotlinStdlib().orElseThrow();
        Path copy = Files.copy(pin, scratch.resolve("copy.jar"));
        assertTrue(ClassPath.of(List.of(pin, copy)).classes().isEmpty());
        assertTrue(ClassPath.of(List.of(copy)).platform("kotlin.Unit"));
        Map<String, byte[]> files = new LinkedHashMap<>();
        try (JarFile jar = new JarFile(pin.toFile(), false)) {
            for (var entry : jar.stream().toList()) {
                if (entry.isDirectory()) continue;
                try (var in = jar.getInputStream(entry)) { files.put(entry.getName(), in.readAllBytes()); }
            }
        }
        files.put("a-resource", utf("different zip bytes"));
        Path repacked = jar(scratch.resolve("repacked.jar"), files);
        assertTrue(stop(List.of(pin, repacked)).getMessage().startsWith("class path: P2k: " + repacked + "!/kotlin/"));
        assertFalse(ClassPath.of(List.of(repacked)).platform("kotlin.Unit"));
        ClassPath shadow = ClassPath.ofClasses(Map.of("kotlin.jvm.internal.Intrinsics", clazz(SHADOW, 1)));
        ClassPath library = ClassPath.of(List.of(pin));
        String memory = "class path: P2k: <in-memory>!/" + SHADOW + ".class: ";
        assertTrue(stop(ClassPath.chain(shadow, library)).getMessage().startsWith(memory));
        assertTrue(stop(ClassPath.chain(library, shadow)).getMessage().startsWith(memory));
        Path disk = directory(scratch.resolve("disk-shadow"), Map.of(SHADOW + ".class", clazz(SHADOW, 1)));
        ClassPath diskShadow = ClassPath.of(List.of(disk));
        assertTrue(stop(ClassPath.chain(library, diskShadow)).getMessage().startsWith("class path: P2k: " + disk + "!/" + SHADOW + ".class: "));
        ClassPath nested = ClassPath.chain(ClassPath.ofClasses(Map.of("p.A", clazz("p/A", 1))), library);
        assertEquals(Set.of("p.A"), nested.classes());
        assertTrue(stop(ClassPath.chain(shadow, nested)).getMessage().startsWith(memory));
        assertThrows(IllegalArgumentException.class, () -> ClassPath.of(List.of(disk), new boolean[]{true}));
    }

    @Test void deterministicStopOrderAndNoPartialLookup() throws Exception {
        Path first = jar(scratch.resolve("first.jar"), entries("p/Z.class", clazz("p/Wrong", 1),
                "p/A.class", clazz("p/Wrong", 1)));
        Path second = jar(scratch.resolve("second.jar"), entries(MF, utf("Manifest-Version: 1.0\r\nClass-Path: \r\n\r\n")));
        stopped("CP4", first, "p/A.class", List.of(first, second));
        stopped("CP2", second, MF, List.of(second, first));
        Path dupe = duplicate(scratch.resolve("dupe.jar"), MF, utf("broken\nmanifest"), utf("also broken\n"));
        stopped("CP3", dupe, MF);
        Path resource = duplicate(scratch.resolve("resource.jar"), "a-resource", new byte[0], new byte[]{1});
        stopped("CP3", resource, "a-resource");
        // A malformed header is read before CP1 and stops there, as CF3 does; CP1 wins over a name mismatch and P2k.
        Path bad = jar(scratch.resolve("bad.jar"), Map.of("META-INF/versions/9/p/A.class", new byte[]{(byte) 0xca, (byte) 0xfe, (byte) 0xba, (byte) 0xbe}));
        LiftFailure unreadable = readStop(List.of(bad));
        assertEquals("META-INF.versions.9.p.A", unreadable.methodId());
        assertFalse(unreadable.getMessage().contains("CP1:"));
        byte[] unnamed = clazz("p/A", 1);
        int header = new ClassReader(unnamed).header;
        unnamed[header + 2] = unnamed[header + 3] = 0;
        Path nullName = jar(scratch.resolve("null-name.jar"), Map.of("META-INF/versions/9/p/A.class", unnamed));
        LiftFailure noName = readStop(List.of(nullName));
        assertFalse(noName.internal());
        assertEquals("META-INF.versions.9.p.A: the class file cannot be read: this_class names no class", noName.getMessage());
        Path wrongVersion = jar(scratch.resolve("version.jar"), Map.of("META-INF/versions/9/p/A.class", clazz(SHADOW, 1)));
        stopped("CP1", wrongVersion, "META-INF/versions/9/p/A.class");
        Path emptyCp = jar(scratch.resolve("empty-cp.jar"), entries(MF, utf("Manifest-Version: 1.0\r\nClass-Path: \r\n\r\n")));
        stopped("CP2", emptyCp, MF);
    }

    @Test void aFileOutsideEveryBinaryLookupPathCannotHideAClass() throws Exception {
        byte[] a = clazz("p/q/A", 2);
        for (String path : List.of("p/q.A.class", "p.q/A.class", "p.q.A.class")) {
            Path root = Files.createDirectories(scratch.resolve(path.replace('/', '_')));
            for (byte[] extra : List.of(module(), new byte[0])) {
                Path dir = directory(root, entries("p/q/A.class", a, path, extra));
                held(List.of(dir), "p.q.A", a, 2);
                Path jar = jar(root.resolve("u.jar"), entries("p/q/A.class", a, path, extra));
                held(List.of(jar), "p.q.A", a, 2);
                Path first = jar(root.resolve("first.jar"), Map.of(path, extra));
                held(List.of(first, dir), "p.q.A", a, 2);
            }
        }
        // Zip names retain empty components, unlike filesystem Paths.
        for (String path : List.of("/p/q/A.class", "p//q/A.class", "p/q//A.class")) {
            Path jar = jar(scratch.resolve("empty-component.jar"), entries(path, module(), "p/q/A.class", a));
            held(List.of(jar), "p.q.A", a, 2);
        }
    }

    @Test void aDescriptorAtTheLookupPathStillBlocksALaterClass() throws Exception {
        Path first = directory(scratch.resolve("first"), Map.of("p/q/A.class", module()));
        Path second = directory(scratch.resolve("second"), Map.of("p/q/A.class", clazz("p/q/A", 2)));
        ClassPath cp = ClassPath.of(List.of(first, second));
        assertTrue(cp.classes().isEmpty());
        assertArrayEquals(module(), cp.find("p.q.A").orElseThrow());
        try (var loader = loader(List.of(first, second))) {
            assertThrows(NoClassDefFoundError.class, () -> loader.loadClass("p.q.A"));
        }
    }

    @Test void aDescriptorOutsideTheLookupPathCannotHideAVersionedReadFailure() throws Exception {
        String name = "META-INF.versions.9.p.q.A";
        Path jar = jar(scratch.resolve("versioned-empty.jar"), entries(MF, utf(MR),
                "META-INF/versions/9/p/q.A.class", module(), "META-INF/versions/9/p/q/A.class", new byte[0]));
        ClassPath cp = ClassPath.of(List.of(jar));
        assertArrayEquals(new byte[0], cp.find(name).orElseThrow());
        LiftFailure stop = assertThrows(LiftFailure.class, () -> new World(cp, true).index());
        assertEquals(name, stop.methodId());
        assertTrue(stop.getMessage().contains("the class file cannot be read"), stop.getMessage());
    }

    @Test void aFailedPinComparisonWaitsForItsElementsInspection() throws Exception {
        Path pin = ClassPath.pinnedKotlinStdlib().orElseThrow();
        byte[] bytes = Files.readAllBytes(pin);
        Path earlier = directory(scratch.resolve("earlier"), Map.of("y/Wrong.class", clazz("p/q/Base", 1)));
        Path shadow = directory(scratch.resolve("shadow"), Map.of(SHADOW + ".class", clazz(SHADOW, 1)));
        for (int size : List.of(bytes.length, bytes.length + 1)) {
            Path unreadable = Files.write(scratch.resolve("unreadable-" + size + ".jar"), Arrays.copyOf(bytes, size));
            var permissions = Files.getPosixFilePermissions(unreadable);
            try {
                Files.setPosixFilePermissions(unreadable, Set.of());
                assertThrows(java.nio.file.AccessDeniedException.class, () -> Files.readAllBytes(unreadable));
                stopped("CP4", earlier, "y/Wrong.class", List.of(earlier, unreadable));
                stopped("P2k", shadow, SHADOW + ".class", List.of(shadow, unreadable, pin));
                IOException stop = assertThrows(IOException.class, () -> ClassPath.of(List.of(unreadable, earlier)));
                assertTrue(stop.getMessage().contains(unreadable.toString()), stop.getMessage());
            } finally {
                Files.setPosixFilePermissions(unreadable, permissions);
            }
        }
    }

    @Test void directoryKeepsDistinctPathsWithTheSameDecodedSpelling() throws Exception {
        Path element = Files.createDirectories(scratch.resolve("decoded-paths"));
        Path first = Path.of(java.net.URI.create(element.toUri().toASCIIString() + "%80.class"));
        Path second = Path.of(java.net.URI.create(element.toUri().toASCIIString() + "%81.class"));
        assertNotEquals(first, second);
        assertEquals(first.toString(), second.toString());
        for (Path wrong : List.of(first, second)) {
            Files.write(first, module());
            Files.write(second, module());
            Files.write(wrong, clazz("q/Other", 1));
            stopped("CP4", element, "\uFFFD.class", List.of(element));
        }
    }

    @TestFactory Stream<DynamicTest> directoryWalkFailuresStopInClassPathOrder() {
        return Stream.of("loop", "unlisted", "attributes").flatMap(kind -> Stream.of("before", "after", "slash")
                .map(order -> DynamicTest.dynamicTest(kind + "-" + order, () -> {
                    Path element = directory(scratch.resolve(kind + "-" + order),
                            Map.of(order.equals("slash") ? "a.Wrong.class" : "a/Wrong.class", clazz("q/Other", 1)));
                    Path failed = element.resolve(order.equals("before") ? "0" : order.equals("after") ? "z" : "a");
                    Set<java.nio.file.attribute.PosixFilePermission> permissions = null;
                    Path failurePath = failed;
                    try {
                        if (kind.equals("loop")) {
                            Files.createSymbolicLink(failed, element);
                        } else {
                            Files.createDirectories(failed);
                            failurePath = kind.equals("attributes") ? failed.resolve("X.class") : failed;
                            if (kind.equals("attributes")) Files.write(failurePath, clazz("X", 1));
                            permissions = Files.getPosixFilePermissions(failed);
                            Files.setPosixFilePermissions(failed, kind.equals("attributes")
                                    ? Set.of(java.nio.file.attribute.PosixFilePermission.OWNER_READ) : Set.of());
                        }
                        if (order.equals("before")) {
                            java.nio.file.FileSystemException failure = kind.equals("loop")
                                    ? assertThrows(java.nio.file.FileSystemLoopException.class, () -> ClassPath.of(List.of(element)))
                                    : assertThrows(java.nio.file.AccessDeniedException.class, () -> ClassPath.of(List.of(element)));
                            assertEquals(failurePath.toString(), failure.getFile());
                        } else {
                            // '.' sorts before '/': a failing directory a/ cannot overtake sibling a.Wrong.class.
                            stopped("CP4", element, order.equals("slash") ? "a.Wrong.class" : "a/Wrong.class", List.of(element));
                        }
                    } finally {
                        if (permissions != null) Files.setPosixFilePermissions(failed, permissions);
                    }
                })));
    }

    @Test void aReadFailureIsCf3sStopAndTheFirstFailureInOrderWins() throws Exception {
        byte[] duplicate = duplicateField("p/Bad");
        // The judgment of a stop fixture (docs/fixture-format.md 14): a decided LiftFailure of the extraction, naming the class.
        Path dir = directory(scratch.resolve("cf2"), Map.of("p/Entry.class", entry(), "p/Bad.class", duplicate));
        ClassPath cp = ClassPath.of(List.of(dir));
        for (Lifter.Dialect dialect : Lifter.Dialect.values()) {
            LiftFailure stop = assertThrows(LiftFailure.class, () -> Lifter.liftDocument(cp, List.of("p.Entry#f()I"), achates.ir.Ir.Compiler.javac,
                    true, m -> { throw new AssertionError("no method is structured"); }, dialect));
            assertFalse(stop.internal());
            assertEquals("p.Bad", stop.methodId());
            assertTrue(stop.getMessage().startsWith("p.Bad: the class file cannot be read: CF2: "), stop.getMessage());
            assertFalse(stop.getCause() instanceof IOException);
        }
        assertEquals("p.Bad", assertThrows(LiftFailure.class, () -> Lifter.methods(cp, "p.Entry")).methodId());
        // The refused class itself is answered, so its reader names it as the lifter always has: an entry's class by the entry's id.
        assertEquals("p.Bad#*", assertThrows(LiftFailure.class, () -> Lifter.methods(cp, "p.Bad")).methodId());
        Path entryClass = directory(scratch.resolve("entry-class"), Map.of("p/Bad.class", badWithEntry()));
        LiftFailure named = assertThrows(LiftFailure.class, () -> Lifter.liftBlocks(ClassPath.of(List.of(entryClass)), List.of("p.Bad#f()I"),
                achates.ir.Ir.Compiler.javac));
        assertEquals("p.Bad#f()I: the class file cannot be read: CF2: duplicate field x:I", named.getMessage());
        assertEquals("p.Bad", readStop(List.of(entryClass)).methodId());
        // In order: a read failure before a CP stop is the diagnostic, and nothing after it is inspected (not even a missing element).
        Path readFirst = directory(scratch.resolve("read-first"), Map.of("a/Bad.class", duplicateField("a/Bad"), "b/Wrong.class", clazz("q/Other", 1)));
        assertEquals("a.Bad", readStop(List.of(readFirst, scratch.resolve("missing"))).methodId());
        Path cpFirst = directory(scratch.resolve("cp-first"), Map.of("a/Wrong.class", clazz("q/Other", 1), "b/Bad.class", duplicateField("b/Bad")));
        stopped("CP4", cpFirst, "a/Wrong.class", List.of(cpFirst));
        Path later = directory(scratch.resolve("later"), Map.of("p/A.class", clazz("p/A", 1)));
        stopped("CP4", cpFirst, "a/Wrong.class", List.of(later, cpFirst, readFirst));
        assertEquals("a.Bad", readStop(List.of(later, readFirst, cpFirst)).methodId());
        // A losing hit and a class of the pinned jar's position are read too.
        assertEquals("a.Bad", readStop(List.of(directory(scratch.resolve("winner"), Map.of("a/Bad.class", clazz("a/Bad", 1))), readFirst)).methodId());
    }

    @Test void aChainStopsOnAnUnreadableClassInMemoryAndOnP2k() throws Exception {
        ClassPath library = ClassPath.of(List.of(ClassPath.pinnedKotlinStdlib().orElseThrow()));
        ClassPath memory = ClassPath.ofClasses(Map.of("p.Entry", entry(), "p.Bad", duplicateField("p/Bad")));
        ClassPath cp = ClassPath.chain(memory, library);
        LiftFailure stop = assertThrows(LiftFailure.class, () -> Lifter.liftBlocks(cp, List.of("p.Entry#f()I"), achates.ir.Ir.Compiler.kotlinc));
        assertEquals("p.Bad: the class file cannot be read: CF2: duplicate field x:I", stop.getMessage());
        assertFalse(cp.platform("kotlin.Unit"));
        // Without the pinned jar a chain asks nothing of P2k: the in-memory classes keep CF3 at the index, as before.
        ClassPath plain = ClassPath.chain(memory, ClassPath.ofClasses(Map.of("q.A", clazz("q/A", 1))));
        assertEquals("p.Bad", assertThrows(LiftFailure.class, () -> new World(plain, false).index()).methodId());
        // A stopped index in a chain raises its stop through the chain.
        Path dir = directory(scratch.resolve("stopped"), Map.of("p/Bad.class", duplicateField("p/Bad")));
        ClassPath chained = ClassPath.chain(ClassPath.of(List.of(dir)), library);
        assertEquals("p.Bad", assertThrows(LiftFailure.class, () -> new World(chained, true).index()).methodId());
    }

    @Test void thePinIsCheckedOnceAndItsCopiesShareItsEntries() throws Exception {
        Path pin = ClassPath.pinnedKotlinStdlib().orElseThrow();
        Path copy = Files.copy(pin, scratch.resolve("copy.jar"));
        ClassPath a = ClassPath.of(List.of(pin));
        ClassPath b = ClassPath.of(List.of(copy, pin));
        assertEquals(a.libraryPackages(), b.libraryPackages());
        assertArrayEquals(a.find("kotlin.Unit").orElseThrow(), b.find("kotlin.Unit").orElseThrow());
        assertTrue(b.platform("kotlin.Unit"));
        try (JarFile jar = new JarFile(copy.toFile(), false)) {
            assertArrayEquals(jar.getInputStream(jar.getEntry("kotlin/Unit.class")).readAllBytes(), b.find("kotlin.Unit").orElseThrow(),
                    "the copy that wins is the one read");
        }
        // One byte more or less is another element: P2k reads it.
        byte[] bytes = Files.readAllBytes(pin);
        Path longer = scratch.resolve("longer.jar");
        Files.write(longer, Arrays.copyOf(bytes, bytes.length + 1));
        assertTrue(stop(List.of(pin, longer)).getMessage().startsWith("class path: P2k: " + longer + "!/kotlin/"));
    }

    private static byte[] entry() {
        ClassWriter writer = new ClassWriter(ClassWriter.COMPUTE_MAXS);
        writer.visit(Opcodes.V21, Opcodes.ACC_PUBLIC, "p/Entry", null, "java/lang/Object", null);
        var f = writer.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "f", "()I", null, null);
        f.visitCode();
        f.visitInsn(Opcodes.ICONST_1);
        f.visitInsn(Opcodes.IRETURN);
        f.visitMaxs(0, 0);
        f.visitEnd();
        writer.visitEnd();
        return writer.toByteArray();
    }

    private static byte[] badWithEntry() {
        ClassWriter writer = new ClassWriter(ClassWriter.COMPUTE_MAXS);
        writer.visit(Opcodes.V21, Opcodes.ACC_PUBLIC, "p/Bad", null, "java/lang/Object", null);
        writer.visitField(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "x", "I", null, null).visitEnd();
        writer.visitField(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "x", "I", null, null).visitEnd();
        var f = writer.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "f", "()I", null, null);
        f.visitCode();
        f.visitInsn(Opcodes.ICONST_1);
        f.visitInsn(Opcodes.IRETURN);
        f.visitMaxs(0, 0);
        f.visitEnd();
        writer.visitEnd();
        return writer.toByteArray();
    }

    private static byte[] duplicateField(String name) {
        ClassWriter writer = new ClassWriter(0);
        writer.visit(Opcodes.V21, Opcodes.ACC_PUBLIC, name, null, "java/lang/Object", null);
        writer.visitField(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "x", "I", null, null).visitEnd();
        writer.visitField(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "x", "I", null, null).visitEnd();
        writer.visitEnd();
        return writer.toByteArray();
    }

    /** The index is made, stopped: World's index raises CF3's failure, and so does every lookup but of the refused file, in L18's carriers. */
    private static LiftFailure readStop(List<Path> elements) throws Exception {
        ClassPath cp = ClassPath.of(elements);
        LiftFailure failure = assertThrows(LiftFailure.class, () -> new World(cp, true).index());
        assertSame(failure, carried(cp::classes));
        assertSame(failure, carried(() -> cp.find("p.Absent")));
        assertFalse(cp.platform(failure.methodId()));
        return failure;
    }

    /** The carried failure: an IOException for a decided one, World.IndexFailure for an internal one (L18). */
    private static LiftFailure carried(org.junit.jupiter.api.function.Executable lookup) {
        Throwable thrown = assertThrows(Throwable.class, lookup);
        if (thrown instanceof World.IndexStop stop) {
            assertFalse(stop.failure.internal());
            assertEquals(stop.failure.getMessage(), stop.getMessage());
            return stop.failure;
        }
        World.IndexFailure crash = assertInstanceOf(World.IndexFailure.class, thrown);
        assertTrue(crash.failure.internal());
        return crash.failure;
    }

    @Test @Tag("gate") void signedAndSignedChanged() throws Exception {
        Path key = scratch.resolve("key.p12");
        run(scratch, jdk("keytool"), "-genkeypair", "-alias", "test", "-keyalg", "RSA", "-keystore", key.toString(),
                "-storepass", "test-password", "-keypass", "test-password", "-dname", "CN=IndexTest", "-validity", "1");
        byte[] original = clazz("p/A", 1), changed = clazz("p/A", 2);
        Path signed = jar(scratch.resolve("signed.jar"), Map.of("p/A.class", original));
        run(scratch, jdk("jarsigner"), "-keystore", key.toString(), "-storepass", "test-password", signed.toString(), "test");
        held(List.of(signed), "p.A", original, 1);
        Map<String, byte[]> files = new LinkedHashMap<>();
        try (JarFile jar = new JarFile(signed.toFile(), false)) {
            for (var entry : jar.stream().toList()) {
                if (!entry.isDirectory()) {
                    try (var in = jar.getInputStream(entry)) { files.put(entry.getName(), in.readAllBytes()); }
                }
            }
        }
        files.put("p/A.class", changed);
        Path badSignature = jar(scratch.resolve("signed-changed.jar"), files);
        assertArrayEquals(changed, ClassPath.of(List.of(badSignature)).find("p.A").orElseThrow());
        try (var loader = loader(List.of(badSignature))) {
            assertThrows(SecurityException.class, () -> loader.loadClass("p.A"));
        }
        Path pin = ClassPath.pinnedKotlinStdlib().orElseThrow();
        Path resigned = Files.copy(pin, scratch.resolve("resigned.jar"));
        run(scratch, jdk("jarsigner"), "-keystore", key.toString(), "-storepass", "test-password", resigned.toString(), "test");
        assertTrue(stop(List.of(pin, resigned)).getMessage().startsWith("class path: P2k: " + resigned + "!/kotlin/"));
    }

    @Test void sealedPackageSplitStillReadsBothClassFiles() throws Exception {
        Path jar = jar(scratch.resolve("sealed.jar"), entries(MF, utf("Manifest-Version: 1.0\r\nSealed: true\r\n\r\n"), "p/A.class", clazz("p/A", 1)));
        byte[] b = clazz("p/B", 2);
        Path dir = directory(scratch.resolve("dir"), Map.of("p/B.class", b));
        ClassPath cp = ClassPath.of(List.of(jar, dir));
        assertEquals(Set.of("p.A", "p.B"), cp.classes());
        assertArrayEquals(b, cp.find("p.B").orElseThrow());
        try (var loader = loader(List.of(jar, dir))) {
            assertEquals(1, loader.loadClass("p.A").getField("MARK").get(null));
            assertThrows(SecurityException.class, () -> loader.loadClass("p.B"));
        }
    }

    @Test void injectDefinesBytesThatNoClassPathIndexCanSee() throws Exception {
        Path pin = ClassPath.pinnedKotlinStdlib().orElseThrow();
        ClassPath cp = ClassPath.of(List.of(pin));
        byte[] pinned = cp.find("kotlin.jvm.internal.Intrinsics").orElseThrow();
        // The lookup's class is defined by program code, then Lookup.defineClass supplies another class in its package.
        Map<String, byte[]> compiled = Compile.java("kotlin.jvm.internal.Anchor", """
                package kotlin.jvm.internal;
                public class Anchor {
                    public static java.lang.invoke.MethodHandles.Lookup lookup() { return java.lang.invoke.MethodHandles.lookup(); }
                }
                """);
        final class ProgramLoader extends ClassLoader {
            ProgramLoader() { super(ClassLoader.getPlatformClassLoader()); }
            Class<?> define(byte[] bytes) { return defineClass(null, bytes, 0, bytes.length); }
        }
        ProgramLoader program = new ProgramLoader();
        Class<?> anchor = program.define(compiled.get("kotlin.jvm.internal.Anchor"));
        var lookup = (java.lang.invoke.MethodHandles.Lookup) anchor.getMethod("lookup").invoke(null);
        Class<?> injected = lookup.defineClass(clazz(SHADOW, 99));
        assertEquals(99, injected.getField("MARK").get(null));
        assertSame(program, injected.getClassLoader());
        assertArrayEquals(pinned, cp.find("kotlin.jvm.internal.Intrinsics").orElseThrow());
        assertTrue(cp.platform("kotlin.jvm.internal.Intrinsics"));
        assertTrue(cp.classes().isEmpty());
    }

    @Test @Tag("gate") void bootclasspathSuppliesBytesOutsideTheParsedPath() throws Exception {
        Path boot = jar(scratch.resolve("boot.jar"), Map.of(SHADOW + ".class", clazz(SHADOW, 99)));
        Path pin = ClassPath.pinnedKotlinStdlib().orElseThrow();
        run(scratch, java(), "-Xbootclasspath/a:" + boot, "-cp", absoluteClasspath(), BootElement.class.getName());
        assertTrue(ClassPath.of(List.of(pin)).platform("kotlin.jvm.internal.Intrinsics"));
        assertTrue(ClassPath.of(List.of(pin)).classes().isEmpty());
    }

    public static final class BootElement {
        private BootElement() {}
        public static void main(String[] args) throws Exception {
            Class<?> actual = Class.forName("kotlin.jvm.internal.Intrinsics");
            if (actual.getClassLoader() != null || !actual.getField("MARK").get(null).equals(99)) {
                throw new AssertionError("the shadow must be defined by the boot loader");
            }
        }
    }

    @Test void directoryManifestIsIgnoredAndPackagesAreExact() throws Exception {
        Path dir = directory(scratch.resolve("dir"), entries(MF, utf("Manifest-Version: 1.0\r\nClass-Path: hidden.jar\r\n\r\n"), "p/A.class", clazz("p/A", 1)));
        held(List.of(dir), "p.A", clazz("p/A", 1), 1);
        String name = "kotlin/not-a-library-package/Extra";
        Path extra = directory(scratch.resolve("extra"), Map.of(name + ".class", clazz(name, 1)));
        ClassPath cp = ClassPath.of(List.of(extra, ClassPath.pinnedKotlinStdlib().orElseThrow()));
        assertEquals(Set.of(name.replace('/', '.')), cp.classes());
        assertFalse(cp.platform(name.replace('/', '.')));
    }

    @Test void classPathsUseUtf8RatherThanUtf16ForTheFirstDiagnostic() throws Exception {
        Path jar = jar(scratch.resolve("unicode.jar"), entries("\uD800\uDC00.class", clazz("wrong", 1), "\uE000.class", clazz("wrong", 1)));
        stopped("CP4", jar, "\uE000.class");
    }

    public static final class PropertyForm {
        private PropertyForm() {}
        public static void main(String[] args) throws Exception {
            List<Path> path = Arrays.stream(args).skip(1).map(Path::of).toList();
            if (args[0].equals("index")) {
                ClassPath cp = ClassPath.of(path);
                if (cp.find("q.Hidden").isPresent()) throw new AssertionError("index supplied an extra class");
                java.net.URL[] urls = new java.net.URL[path.size()];
                for (int i = 0; i < urls.length; i++) urls[i] = path.get(i).toUri().toURL();
                try (var loader = new URLClassLoader(urls, ClassLoader.getPlatformClassLoader())) {
                    try { loader.loadClass("q.Hidden"); throw new AssertionError("JVM read an extra class"); }
                    catch (ClassNotFoundException expected) { /* the pinned JVM ignores INDEX.LIST */ }
                }
            } else {
                try { ClassPath.of(path).classes(); throw new AssertionError("class path did not stop"); }
                catch (IOException stop) {
                    if (!stop.getMessage().startsWith("class path: " + args[0] + ":")) throw new AssertionError(stop);
                }
            }
        }
    }

    private static byte[] clazz(String name, int mark) { return clazz(name, mark, Opcodes.V21, Opcodes.ACC_PUBLIC); }
    private static byte[] clazz(String name, int mark, int version, int flags) {
        ClassWriter writer = new ClassWriter(0);
        writer.visit(version, flags, name, null, "java/lang/Object", null);
        writer.visitField(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC | Opcodes.ACC_FINAL, "MARK", "I", null, mark).visitEnd();
        writer.visitEnd();
        return writer.toByteArray();
    }
    private static byte[] module() {
        ClassWriter writer = new ClassWriter(0);
        writer.visit(Opcodes.V9, Opcodes.ACC_MODULE, "module-info", null, null, null);
        writer.visitModule("p", 0, null).visitEnd();
        writer.visitEnd();
        return writer.toByteArray();
    }
    private static byte[] utf(String value) { return value.getBytes(StandardCharsets.UTF_8); }
    private static Map<String, byte[]> entries(Object... values) {
        Map<String, byte[]> files = new LinkedHashMap<>();
        for (int i = 0; i < values.length; i += 2) files.put((String) values[i], (byte[]) values[i + 1]);
        return files;
    }
    private static Path directory(Path root, Map<String, byte[]> files) throws IOException {
        Files.createDirectories(root);
        for (var entry : files.entrySet()) {
            Path file = root.resolve(entry.getKey());
            Files.createDirectories(file.getParent());
            Files.write(file, entry.getValue());
        }
        return root;
    }
    private static Path jar(Path path, Map<String, byte[]> files) throws IOException {
        try (ZipOutputStream zip = new ZipOutputStream(Files.newOutputStream(path))) {
            for (var file : files.entrySet()) {
                zip.putNextEntry(new ZipEntry(file.getKey()));
                zip.write(file.getValue());
                zip.closeEntry();
            }
        }
        return path;
    }
    private static Path duplicate(Path path, String name, byte[] first, byte[] second) throws IOException {
        String other = "x" + name.substring(1);
        jar(path, entries(name, first, other, second));
        byte[] zip = Files.readAllBytes(path), from = utf(other), to = utf(name);
        int patched = 0;
        for (int i = 0; i <= zip.length - from.length; i++) {
            if (Arrays.equals(zip, i, i + from.length, from, 0, from.length)) {
                System.arraycopy(to, 0, zip, i, to.length);
                patched++;
            }
        }
        assertEquals(2, patched, "local header and central directory name");
        Files.write(path, zip);
        return path;
    }
    private static void stopped(String rule, Path element, String entry) { stopped(rule, element, entry, List.of(element)); }
    private static void stopped(String rule, Path element, String entry, List<Path> elements) {
        LiftFailure failure = assertDoesNotThrow(() -> stop(elements));
        assertTrue(failure.getMessage().startsWith("class path: " + rule + ": " + element + "!/" + entry), failure.getMessage());
    }

    /** CF3's form of a CP or P2k stop: a decided LiftFailure of the class path that every reader and every lookup raises. */
    private static LiftFailure stop(List<Path> elements) throws Exception {
        return stop(ClassPath.of(elements));
    }

    private static LiftFailure stop(ClassPath cp) throws Exception {
        LiftFailure failure = assertThrows(LiftFailure.class, () -> new World(cp, true).index());
        assertFalse(failure.internal());
        assertEquals("class path", failure.methodId());
        assertSame(failure, carried(cp::classes));
        assertSame(failure, carried(() -> cp.find("p.A")));
        assertFalse(cp.platform("kotlin.Unit"), "a stopped class path returns no class");
        return failure;
    }
    private static URLClassLoader loader(List<Path> path) throws Exception {
        java.net.URL[] urls = new java.net.URL[path.size()];
        for (int i = 0; i < urls.length; i++) urls[i] = path.get(i).toUri().toURL();
        return new URLClassLoader(urls, ClassLoader.getPlatformClassLoader());
    }
    private static void held(List<Path> path, String name, byte[] bytes, int mark) throws Exception {
        ClassPath cp = ClassPath.of(path);
        assertEquals(Set.of(name), cp.classes());
        assertArrayEquals(bytes, cp.find(name).orElseThrow());
        assertFalse(cp.platform(name));
        try (var loader = loader(path)) { assertEquals(mark, loader.loadClass(name).getField("MARK").get(null)); }
    }
    private static String java() { return jdk("java"); }
    private static String jdk(String command) { return Path.of(System.getProperty("java.home"), "bin", command).toString(); }
    private static String absoluteClasspath() throws Exception {
        Set<String> paths = new java.util.LinkedHashSet<>();
        for (Class<?> type : List.of(EmptyElement.class, ClassPath.class, achates.ir.Ir.class, ClassReader.class,
                org.objectweb.asm.tree.ClassNode.class, org.objectweb.asm.tree.analysis.Analyzer.class)) {
            paths.add(Path.of(type.getProtectionDomain().getCodeSource().getLocation().toURI()).toString());
        }
        paths.add(ClassPath.pinnedKotlinStdlib().orElseThrow().toString());
        return String.join(java.io.File.pathSeparator, paths);
    }
    private static void run(Path cwd, String... command) throws Exception {
        Process process = new ProcessBuilder(command).directory(cwd.toFile()).redirectErrorStream(true).start();
        String output = new String(process.getInputStream().readAllBytes(), StandardCharsets.UTF_8);
        assertEquals(0, process.waitFor(), output);
    }
    public static final class EmptyElement {
        private EmptyElement() {}
        public static void main(String[] args) throws Exception {
            ClassPath cp = ClassPath.of(List.of(Path.of("")));
            if (!cp.classes().equals(Set.of("kotlin.jvm.internal.Intrinsics", "q.Empty")) || cp.find("q.Empty").isEmpty()) {
                throw new AssertionError(cp.classes());
            }
        }
    }
}
