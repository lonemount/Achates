package achates.lift;

import static org.junit.jupiter.api.Assertions.*;

import achates.ir.Ir;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.Opcodes;

/** Rule 4 reads the entire path, even with no calls and no closure. Unwritable records never turn a parent into a leaf. */
@Tag("fast")
class ClassIndexTest {
    @TempDir Path scratch;

    private static final String SOURCE = """
            package p;
            public class A {
                public static class Base { public int x; }
                public static class Nested extends Base { }
                public static class Sub extends Nested { }
                public static Base read(Base b) { return b; }
                public static Base unused() { return new Base() {}; }
            }
            """;

    /** The entry is straight line; this adapter uses no structuring algorithm. */
    private static Ir.Document document(ClassPath cp) throws Exception {
        return Lifter.liftDocument(cp, List.of("p.A#read(Lp/A$Base;)Lp/A$Base;"), Ir.Compiler.javac, false,
                b -> {
                    assertEquals(1, b.blocks().size());
                    return new Ir.Lifted(b.id(), b.compiler(), b.params(), b.ret(), b.locals(), b.blocks().get(0).statements());
                }, Lifter.Dialect.M4);
    }

    @Test void nestedAnonymousAndTransitiveSubclassesArePresentWithoutCallsOrClosure() throws Exception {
        Ir.Document d = document(ClassPath.ofClasses(Compile.java("p.A", SOURCE)));
        assertEquals(List.of("p.A$1", "p.A$Base", "p.A$Nested", "p.A$Sub"), d.classes().stream().map(Ir.ClassRecord::name).toList());
        assertEquals(1, d.methods().size());
    }

    @Test void everyRootIsReadAndTheFirstHitWins() throws Exception {
        Map<String, byte[]> classes = Compile.java("p.A", SOURCE);
        Path first = scratch.resolve("first"), second = scratch.resolve("second");
        for (var e : classes.entrySet()) {
            Path root = e.getKey().equals("p.A$Sub") || e.getKey().equals("p.A$1") ? second : first;
            Path file = root.resolve(e.getKey().replace('.', '/') + ".class");
            Files.createDirectories(file.getParent());
            Files.write(file, e.getValue());
        }
        Path shadow = second.resolve("p/A$Base.class");
        Files.write(shadow, new byte[]{1, 2, 3});
        assertEquals(List.of("p.A$1", "p.A$Base", "p.A$Nested", "p.A$Sub"),
                document(ClassPath.of(List.of(first, second))).classes().stream().map(Ir.ClassRecord::name).toList());
    }

    @Test void aNestedDirectorySymlinkCannotHideASubclass() throws Exception {
        Map<String, byte[]> classes = Compile.java("p.A", SOURCE);
        Path root = scratch.resolve("root"), target = scratch.resolve("target");
        Files.createDirectories(root);
        Files.createDirectories(target);
        for (var e : classes.entrySet()) {
            Files.write(target.resolve(e.getKey().substring(2) + ".class"), e.getValue());
        }
        Files.createSymbolicLink(root.resolve("p"), target);
        assertEquals(List.of("p.A$1", "p.A$Base", "p.A$Nested", "p.A$Sub"),
                document(ClassPath.of(List.of(root))).classes().stream().map(Ir.ClassRecord::name).toList());
    }

    @Test void copiedPinnedLibraryBytesStillBelongToThePlatform() throws Exception {
        Path pinned = ClassPath.pinnedKotlinStdlib().orElseThrow();
        Path copy = scratch.resolve("copied.jar");
        Files.copy(pinned, copy);
        ClassPath cp = ClassPath.of(List.of(copy));
        assertTrue(cp.platform("kotlin.Pair"));
        assertTrue(cp.classes().isEmpty());
    }

    @Test void aModuleDescriptorIsParsedButIsNotAnAnalysedClass() throws Exception {
        Map<String, byte[]> classes = new HashMap<>(Compile.java("p.A", SOURCE));
        ClassWriter cw = new ClassWriter(0);
        cw.visit(Opcodes.V21, Opcodes.ACC_MODULE, "module-info", null, null, null);
        cw.visitModule("p", 0, null).visitEnd();
        cw.visitEnd();
        classes.put("module-info", cw.toByteArray());
        World w = new World(ClassPath.ofClasses(classes), true);
        w.index();
        assertFalse(w.analysed("module-info"));
        assertEquals(List.of("p.A$1", "p.A$Base", "p.A$Nested", "p.A$Sub"), document(ClassPath.ofClasses(classes)).classes().stream().map(Ir.ClassRecord::name).toList());
    }

    @Test void aChainThroughAnAbsentClassIsNotInvented() throws Exception {
        Map<String, byte[]> classes = new HashMap<>(Compile.java("p.A", SOURCE));
        classes.remove("p.A$Nested");
        assertEquals(List.of("p.A$1", "p.A$Base"), document(ClassPath.ofClasses(classes)).classes().stream().map(Ir.ClassRecord::name).toList());
    }

    @Test void aKotlinObjectExpressionCountsEvenWhenNoClosureReachesIt() throws Exception {
        Built b = Built.compile("kotlinc", "A.kt", """
                package p
                open class Base
                fun read(b: Base): Base = b
                fun unused(): Base = object : Base() {}
                """);
        Ir.Document d = Lifter.liftDocument(b.classPath(), List.of("p.AKt#read(Lp/Base;)Lp/Base;"), b.compiler(), false,
                m -> new Ir.Lifted(m.id(), m.compiler(), m.params(), m.ret(), m.locals(), m.blocks().get(0).statements()), Lifter.Dialect.M4);
        assertEquals(List.of("p.AKt$unused$1", "p.Base"), d.classes().stream().map(Ir.ClassRecord::name).toList());
    }

    @Test void anUnrelatedUnreadableClassFailsTheRun() throws Exception {
        Map<String, byte[]> classes = new HashMap<>(Compile.java("p.A", SOURCE));
        classes.put("p.Unused", new byte[]{0, 1, 2, 3});
        assertTrue(assertThrows(LiftFailure.class, () -> document(ClassPath.ofClasses(classes))).getMessage().contains("p.Unused"));
    }

    @Test void anUnwritableSubclassIsStillAnalysedAndPoisonsEveryAnalysedSuperclass() throws Exception {
        Map<String, byte[]> classes = new HashMap<>(Compile.java("p.A", SOURCE));
        classes.put("p.Bad#Name", clazz("p/Bad#Name", "p/A$Sub", false));
        World world = new World(ClassPath.ofClasses(classes), true);
        world.index();
        assertTrue(world.analysed("p/Bad#Name"));
        assertNotNull(world.known("p/Bad#Name"));
        assertFalse(world.canWrite("p/A$Base"));
        Ir.Document d = document(ClassPath.ofClasses(classes));
        assertEquals(List.of(), d.classes());
        Ir.Refused refused = assertInstanceOf(Ir.Refused.class, d.methods().get(0));
        assertEquals(List.of("UNSUPPORTED_TYPE:Lp/A$Base;"), refused.reasons().stream().map(r -> r.code() + ":" + r.detail().orElseThrow()).toList());
    }

    @Test void duplicateInstanceNamesCannotBeWrittenEvenWithDifferentDescriptors() throws Exception {
        for (boolean sameDescriptor : List.of(false, true)) {
            Map<String, byte[]> classes = new HashMap<>(Listing.assemble("""
                    .class p/A 52
                    .method public static get (Lp/Holder;)I
                      aload_0
                      getfield p/Holder d Lp/Dup;
                      pop
                      iconst_0
                      ireturn
                    .end
                    .class p/Holder 52
                    .field public d Lp/Dup;
                    """));
            classes.put("p.Dup", clazz("p/Dup", "java/lang/Object", sameDescriptor));
            if (sameDescriptor) {
                LiftFailure failure = assertThrows(LiftFailure.class, () -> BlockLift.m4(Built.javac(classes), true, "p.A#get(Lp/Holder;)I"));
                assertEquals("p.Dup", failure.methodId());
                assertTrue(failure.getMessage().contains("CF2: duplicate field"));
                continue;
            }
            var result = BlockLift.of(BlockLift.m4(Built.javac(classes), true, "p.A#get(Lp/Holder;)I"), "p.A#get(Lp/Holder;)I");
            Ir.Refused refused = assertInstanceOf(BlockForm.Refused.class, result).record();
            assertEquals(List.of("UNSUPPORTED_TYPE:Lp/Dup;"), refused.reasons().stream().map(r -> r.code() + ":" + r.detail().orElseThrow()).toList());
        }
    }

    @Test void metaInfPackagesAreClassesInDirectoriesAndArchives() throws Exception {
        Map<String, byte[]> classes = new HashMap<>(Compile.java("p.A", SOURCE));
        classes.put("META-INF.x.Sub", subclass("META-INF/x/Sub"));
        Path root = scratch.resolve("meta");
        for (var e : classes.entrySet()) {
            Path file = root.resolve(e.getKey().replace('.', '/') + ".class");
            Files.createDirectories(file.getParent());
            Files.write(file, e.getValue());
        }
        for (Path path : List.of(root, archive("meta.jar", classes))) {
            Ir.Document d = document(ClassPath.of(List.of(path)));
            assertTrue(d.classes().stream().anyMatch(c -> c.name().equals("META-INF.x.Sub") && c.superName().equals("p.A$Sub")));
        }
    }

    @Test void literalBackslashesRemainAnalysedAndPoisonTheirAncestors() throws Exception {
        Map<String, byte[]> classes = new HashMap<>(Compile.java("p.A", SOURCE));
        classes.put("p\\Sub", subclass("p\\Sub"));
        Ir.Document d = document(ClassPath.of(List.of(archive("backslash.jar", classes))));
        assertTrue(d.classes().isEmpty());
        var reason = assertInstanceOf(Ir.Refused.class, d.methods().get(0)).reasons().get(0);
        assertEquals("UNSUPPORTED_TYPE", reason.code());
        assertEquals("Lp/A$Base;", reason.detail().orElseThrow());
    }

    @Test void versionedClassesStopIndependentlyOfTheManifest() throws Exception {
        Map<String, byte[]> classes = new HashMap<>(Compile.java("p.A", SOURCE));
        String sub = "META-INF.versions.9.p.Sub";
        classes.put(sub, subclass(sub.replace('.', '/')));
        for (String flag : List.of("absent", "false", "true", "TrUe", "per-entry")) {
            String text = flag.equals("absent") ? null : flag.equals("per-entry")
                    ? "Manifest-Version: 1.0\r\n\r\nName: META-INF/versions/9/p/Sub.class\r\nMulti-Release: true\r\n\r\n"
                    : "Manifest-Version: 1.0\r\nMulti-Release: " + flag + "\r\n\r\n";
            Path jar = archive("versioned-" + flag + ".jar", classes, text);
            ClassPath cp = ClassPath.of(List.of(jar));
            var stop = assertThrows(LiftFailure.class, () -> document(cp));
            assertEquals("class path: CP1: " + jar + "!/META-INF/versions/9/p/Sub.class: versioned class file", stop.getMessage(), flag);
        }
    }

    @Test void moduleDescriptorsAreSkippedAtEveryDepthInDirectoriesAndArchives() throws Exception {
        Map<String, byte[]> classes = new HashMap<>(Compile.java("p.A", SOURCE));
        ClassWriter cw = new ClassWriter(0);
        cw.visit(Opcodes.V21, Opcodes.ACC_MODULE, "module-info", null, null, null);
        cw.visitModule("p", 0, null).visitEnd();
        cw.visitEnd();
        for (String name : List.of("module-info", "META-INF.versions.9.module-info", "p.module-info")) {
            classes.put(name, cw.toByteArray());
        }
        Path root = scratch.resolve("modules");
        for (var e : classes.entrySet()) {
            Path file = root.resolve(e.getKey().replace('.', '/') + ".class");
            Files.createDirectories(file.getParent());
            Files.write(file, e.getValue());
        }
        for (Path path : List.of(root, archive("modules.jar", classes), archive("modules-mr.jar", classes,
                "Manifest-Version: 1.0\r\nMulti-Release: true\r\n\r\n"))) {
            ClassPath cp = ClassPath.of(List.of(path));
            assertFalse(cp.classes().stream().anyMatch(n -> n.endsWith("module-info")));
            assertEquals(List.of("p.A$1", "p.A$Base", "p.A$Nested", "p.A$Sub"),
                    document(cp).classes().stream().map(Ir.ClassRecord::name).toList());
        }
    }

    @Test void classesNamedModuleInfoRemainAnalysedAtRootAndInPackages() throws Exception {
        Map<String, byte[]> classes = new HashMap<>(Compile.java("p.A", SOURCE));
        for (String name : List.of("module-info", "p.module-info")) {
            classes.put(name, subclass(name.replace('.', '/')));
        }
        Path root = writeClasses("named-modules", classes);
        for (Path path : List.of(root, archive("named-modules.jar", classes))) {
            ClassPath cp = ClassPath.of(List.of(path));
            World world = new World(cp, true);
            world.index();
            assertTrue(world.jdkClass("java/lang/Object"));
            Ir.Document d = document(cp);
            for (String name : List.of("module-info", "p.module-info")) {
                String internal = name.replace('.', '/');
                assertTrue(cp.classes().contains(name), path + ": " + name);
                assertArrayEquals(classes.get(name), cp.find(name).orElseThrow());
                assertFalse(world.jdkClass(internal));
                assertFalse(world.platform(internal));
                assertTrue(world.analysed(internal));
                assertEquals(World.Origin.ANALYSED, world.known(internal).origin());
                assertTrue(d.classes().stream().anyMatch(c -> c.name().equals(name) && c.superName().equals("p.A$Sub")));
            }
        }
    }

    @Test void kotlinCanDeclareARootClassNamedModuleInfo() throws Exception {
        Built b = Built.compile("kotlinc", "A.kt", """
                open class Base(val x: Int)
                class `module-info` : Base(0)
                fun read(b: Base): Base = b
                """);
        Ir.Document d = Lifter.liftDocument(b.classPath(), List.of("AKt#read(LBase;)LBase;"), b.compiler(), false,
                m -> new Ir.Lifted(m.id(), m.compiler(), m.params(), m.ret(), m.locals(), m.blocks().get(0).statements()), Lifter.Dialect.M4);
        assertEquals(List.of("Base", "module-info"), d.classes().stream().map(Ir.ClassRecord::name).toList());
        assertEquals("Base", d.classes().get(1).superName());
    }

    @Test void moduleInfoClassificationUsesTheFirstHitBytes() throws Exception {
        Map<String, byte[]> classes = new HashMap<>(Compile.java("p.A", SOURCE));
        classes.put("module-info", subclass("module-info"));
        Path root = writeClasses("class-first", classes);
        ClassWriter cw = new ClassWriter(0);
        cw.visit(Opcodes.V21, Opcodes.ACC_MODULE, "module-info", null, null, null);
        cw.visitModule("p", 0, null).visitEnd();
        cw.visitEnd();
        Path descriptor = archive("descriptor.jar", Map.of("module-info", cw.toByteArray()));
        for (boolean classFirst : List.of(true, false)) {
            ClassPath cp = ClassPath.of(classFirst ? List.of(root, descriptor) : List.of(descriptor, root));
            assertEquals(classFirst, cp.classes().contains("module-info"));
            assertEquals(classFirst, document(cp).classes().stream().anyMatch(c -> c.name().equals("module-info")));
            assertArrayEquals(classFirst ? classes.get("module-info") : cw.toByteArray(), cp.find("module-info").orElseThrow());
        }
    }

    @Test void unreadableModuleInfoNamedFilesFailInsteadOfDisappearing() throws Exception {
        Map<String, byte[]> classes = new HashMap<>(Compile.java("p.A", SOURCE));
        classes.put("p.module-info", new byte[]{0, 1, 2, 3});
        Path root = writeClasses("unreadable-module", classes);
        for (Path path : List.of(root, archive("unreadable-module.jar", classes))) {
            LiftFailure failure = assertThrows(LiftFailure.class, () -> document(ClassPath.of(List.of(path))));
            assertTrue(failure.getMessage().contains("p.module-info"));
        }
    }

    private Path writeClasses(String directory, Map<String, byte[]> classes) throws Exception {
        Path root = scratch.resolve(directory);
        for (var e : classes.entrySet()) {
            Path file = root.resolve(e.getKey().replace('.', '/') + ".class");
            Files.createDirectories(file.getParent());
            Files.write(file, e.getValue());
        }
        return root;
    }

    private Path archive(String name, Map<String, byte[]> classes) throws Exception {
        return archive(name, classes, null);
    }

    private Path archive(String name, Map<String, byte[]> classes, String manifest) throws Exception {
        Path path = scratch.resolve(name);
        try (var zip = new java.util.zip.ZipOutputStream(Files.newOutputStream(path))) {
            if (manifest != null) {
                zip.putNextEntry(new java.util.zip.ZipEntry("META-INF/MANIFEST.MF"));
                zip.write(manifest.getBytes(java.nio.charset.StandardCharsets.UTF_8));
                zip.closeEntry();
            }
            for (var e : classes.entrySet()) {
                zip.putNextEntry(new java.util.zip.ZipEntry(e.getKey().replace('.', '/') + ".class"));
                zip.write(e.getValue());
                zip.closeEntry();
            }
        }
        return path;
    }

    private static byte[] subclass(String name) {
        ClassWriter cw = new ClassWriter(0);
        cw.visit(Opcodes.V21, Opcodes.ACC_PUBLIC, name, null, "p/A$Sub", null);
        cw.visitEnd();
        return cw.toByteArray();
    }

    private static byte[] clazz(String name, String parent, boolean sameDescriptor) {
        ClassWriter cw = new ClassWriter(0);
        cw.visit(Opcodes.V21, Opcodes.ACC_PUBLIC, name, null, parent, null);
        cw.visitField(Opcodes.ACC_PUBLIC, "x", "I", null, null).visitEnd();
        cw.visitField(Opcodes.ACC_PUBLIC, "x", sameDescriptor ? "I" : "J", null, null).visitEnd();
        cw.visitEnd();
        return cw.toByteArray();
    }
}
