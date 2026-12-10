package achates.cli;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertTrue;
import static org.junit.jupiter.api.Assumptions.assumeFalse;

import achates.ir.IrReader;
import achates.lift.ClassPath;
import achates.own.Manifest;
import achates.own.OwnChecker;
import achates.scan.ScanReport;
import java.io.PrintWriter;
import java.io.StringWriter;
import java.net.URLClassLoader;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.List;
import java.util.Set;
import java.util.zip.ZipEntry;
import java.util.zip.ZipOutputStream;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.ValueSource;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.Opcodes;
import picocli.CommandLine;

/** Scan's class inventory must be the same one extract uses, including JVM-loadable unusual names. */
@Tag("fast")
class ScanIndexTest {
    @TempDir Path tmp;
    private static final String ENTRY = "p.Use#get(Lp/Base;)I";

    private static void run(String... args) {
        runExpect(0, args);
    }

    private static void runExpect(int exit, String... args) {
        StringWriter output = new StringWriter();
        CommandLine command = Main.commandLine();
        command.setOut(new PrintWriter(output, true));
        command.setErr(new PrintWriter(output, true));
        assertEquals(exit, command.execute(args), output.toString());
    }

    private static byte[] objectClass(String name, String parent, boolean field) {
        ClassWriter writer = new ClassWriter(0);
        writer.visit(Opcodes.V21, Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER, name, null, parent, null);
        if (field) writer.visitField(Opcodes.ACC_PUBLIC, "n", "I", null, null).visitEnd();
        var init = writer.visitMethod(Opcodes.ACC_PUBLIC, "<init>", "()V", null, null);
        init.visitCode();
        init.visitVarInsn(Opcodes.ALOAD, 0);
        init.visitMethodInsn(Opcodes.INVOKESPECIAL, parent, "<init>", "()V", false);
        init.visitInsn(Opcodes.RETURN);
        init.visitMaxs(1, 1);
        init.visitEnd();
        writer.visitEnd();
        return writer.toByteArray();
    }

    private Path classes() throws Exception {
        return classes(tmp.resolve("classes"));
    }

    private static Path classes(Path root) throws Exception {
        Files.createDirectories(root.resolve("p"));
        Files.write(root.resolve("p/Base.class"), objectClass("p/Base", "java/lang/Object", true));
        ClassWriter writer = new ClassWriter(0);
        writer.visit(Opcodes.V21, Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER, "p/Use", null, "java/lang/Object", null);
        var get = writer.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "get", "(Lp/Base;)I", null, null);
        get.visitCode();
        get.visitVarInsn(Opcodes.ALOAD, 0);
        get.visitFieldInsn(Opcodes.GETFIELD, "p/Base", "n", "I");
        get.visitInsn(Opcodes.IRETURN);
        get.visitMaxs(1, 1);
        get.visitEnd();
        writer.visitEnd();
        Files.write(root.resolve("p/Use.class"), writer.toByteArray());
        return root;
    }

    private ScanReport compare(Path path, boolean subclass) throws Exception {
        return compare(List.of(path), subclass);
    }

    private ScanReport compare(List<Path> paths, boolean subclass) throws Exception {
        String classpath = String.join(":", paths.stream().map(Path::toString).toList());
        Path ir = tmp.resolve("ir.json");
        Path manifest = tmp.resolve("manifest.json");
        Path scan = tmp.resolve("scan.json");
        run("extract", "--classpath", classpath, "--compiler", "javac", "--closure", "--entry", ENTRY, "--out", ir.toString());
        run("check", ir.toString(), "--out", manifest.toString());
        var checked = OwnChecker.check(Files.readAllBytes(ir));
        assertEquals(Files.readString(manifest), new String(checked.manifestBytes(), java.nio.charset.StandardCharsets.UTF_8));
        Manifest.Entry verdict = checked.manifest().methods().stream().filter(e -> e.id().equals(ENTRY)).findFirst().orElseThrow();
        assertEquals(!subclass, verdict instanceof Manifest.Accepted);
        for (boolean all : List.of(false, true)) {
            if (all) run("scan", "--classpath", classpath, "--compiler", "javac", "--all", "--json", scan.toString());
            else run("scan", "--classpath", classpath, "--compiler", "javac", "--entry", ENTRY, "--json", scan.toString());
            ScanReport report = ScanReport.read(Files.readAllBytes(scan));
            assertEquals(1, report.units().size());
            assertTrue(report.failures().isEmpty());
            var row = report.rows().stream().filter(r -> r.id().equals(ENTRY)).findFirst().orElseThrow();
            assertEquals(subclass ? ScanReport.REJECTED : ScanReport.ACCEPTED, row.verdict());
            if (verdict instanceof Manifest.Rejected rejected) {
                assertTrue(rejected.reasons().stream().anyMatch(r -> r.code().equals("UNSUPPORTED_TYPE")));
                assertEquals(rejected.reasons().stream().map(r -> new ScanReport.Reason(r.code(), r.detail(), r.at(), r.line())).toList(), row.reasons());
            }
            assertEquals(ClosedWorldAnalysis.outside(row.unit(), IrReader.read(Files.readAllBytes(ir)), checked, Set.of(ENTRY)),
                    report.outside().stream().filter(o -> o.id().equals(ENTRY)).toList());
            assertEquals(List.of(), report.closedWorld());
            assertEquals(ClassPath.of(paths).classes().size(), report.units().getFirst().classes());
        }
        return ScanReport.read(Files.readAllBytes(scan));
    }

    @ParameterizedTest
    @ValueSource(strings = {"dir:p/module-info", "jar:p/module-info", "jar:META-INF/x/Sub"})
    void unusualSubclassNamesMatchExtractAndCheck(String plant) throws Exception {
        Path root = classes();
        assertFalse(compare(root, false).outside().isEmpty(), "the control really has a leaf constraint");
        String name = plant.substring(plant.indexOf(':') + 1);
        Path file = root.resolve(name + ".class");
        Files.createDirectories(file.getParent());
        Files.write(file, objectClass(name, "p/Base", false));
        Path path = root;
        if (plant.startsWith("jar:")) {
            path = tmp.resolve("classes.jar");
            try (ZipOutputStream zip = new ZipOutputStream(Files.newOutputStream(path)); var files = Files.walk(root)) {
                for (Path f : files.filter(Files::isRegularFile).sorted().toList()) {
                    zip.putNextEntry(new ZipEntry(root.relativize(f).toString()));
                    zip.write(Files.readAllBytes(f));
                    zip.closeEntry();
                }
            }
        }
        try (URLClassLoader loader = new URLClassLoader(new java.net.URL[]{path.toUri().toURL()}, ClassLoader.getPlatformClassLoader())) {
            assertEquals("p.Base", loader.loadClass(name.replace('/', '.')).getSuperclass().getName(), "the JVM loads the plant");
        }
        assertTrue(compare(path, true).outside().stream().noneMatch(o -> o.id().equals(ENTRY)));
    }

    @Test
    void aModuleDescriptorIsExcludedByTheIndex() throws Exception {
        Path root = classes();
        ClassWriter writer = new ClassWriter(0);
        writer.visit(Opcodes.V9, Opcodes.ACC_MODULE, "module-info", null, null, null);
        writer.visitModule("scan.test", 0, null).visitEnd();
        writer.visitEnd();
        Files.write(root.resolve("module-info.class"), writer.toByteArray());
        assertEquals(2, compare(root, false).units().getFirst().classes());
    }

    @ParameterizedTest
    @ValueSource(strings = {"META-INF/versions/9", "m"})
    void aNestedModuleDescriptorDoesNotSplitThePlainUnit(String location) throws Exception {
        Path root = classes();
        Path descriptor = root.resolve(location).resolve("module-info.class");
        Files.createDirectories(descriptor.getParent());
        ClassWriter writer = new ClassWriter(0);
        writer.visit(Opcodes.V9, Opcodes.ACC_MODULE, "module-info", null, null, null);
        writer.visitModule("scan.test", 0, null).visitEnd();
        writer.visitEnd();
        Files.write(descriptor, writer.toByteArray());
        Path other = Files.createDirectories(tmp.resolve("other/p")).getParent();
        Files.write(other.resolve("p/Sub.class"), objectClass("p/Sub", "p/Base", false));
        assertEquals(3, compare(List.of(root, other), true).units().getFirst().classes());
    }

    @ParameterizedTest
    @ValueSource(booleans = {false, true})
    void aLinkLoopWritesAStoppedUnitReport(boolean buildDirectory) throws Exception {
        Path good = classes();
        Path bad = Files.createDirectories(tmp.resolve("bad/p")).getParent();
        Files.copy(good.resolve("p/Base.class"), bad.resolve("p/Base.class"));
        Files.copy(good.resolve("p/Use.class"), bad.resolve("p/Use.class"));
        Path build = tmp.resolve("build");
        if (buildDirectory) {
            Files.createDirectories(build);
            good = Files.move(good, build.resolve("good"));
            bad = Files.move(bad, build.resolve("bad"));
        }
        Files.createSymbolicLink(bad.resolve("p/loop"), bad.resolve("p"));
        String classpath = buildDirectory ? build.toString() : good + ":" + bad;
        Path json = tmp.resolve("loop-scan.json");
        for (boolean all : List.of(false, true)) {
            if (all) runExpect(2, "scan", "--classpath", classpath, "--compiler", "javac", "--all", "--json", json.toString());
            else runExpect(2, "scan", "--classpath", classpath, "--compiler", "javac", "--entry", ENTRY, "--json", json.toString());
            ScanReport report = ScanReport.read(Files.readAllBytes(json));
            assertEquals(1, report.failures().size());
            assertTrue(report.failures().getFirst().message().contains("unit stopped: cannot read the class-path index"));
            if (buildDirectory) {
                ScanReport healthy = Scanner.scan(List.of(good), achates.ir.Ir.Compiler.javac, all ? List.of() : List.of(ENTRY));
                assertEquals(healthy.rows(), report.rows());
                assertEquals(healthy.outside(), report.outside());
            } else {
                assertTrue(report.rows().isEmpty());
                assertTrue(report.outside().isEmpty());
            }
            assertTrue(report.closedWorld().isEmpty());
        }
    }

    @ParameterizedTest
    @ValueSource(strings = {"build", "plain", "linked"})
    void anUnreadableDirectoryStopsOnlyItsUnit(String layout) throws Exception {
        Path good = classes(tmp.resolve("good"));
        Path bad;
        Path locked;
        String classpath;
        boolean isolated = !layout.equals("plain");
        if (isolated) {
            bad = classes(tmp.resolve("bad"));
            Path build = Files.createDirectories(tmp.resolve("build"));
            good = Files.move(good, build.resolve("good"));
            bad = Files.move(bad, build.resolve("bad"));
            if (layout.equals("linked")) {
                locked = Files.createDirectories(tmp.resolve("locked"));
                Files.createSymbolicLink(bad.resolve("p/ext"), locked);
            } else {
                locked = Files.createDirectories(bad.resolve("p/locked"));
            }
            classpath = build.toString();
        } else {
            bad = Files.createDirectories(tmp.resolve("bad/p")).getParent();
            Files.write(bad.resolve("p/Sub.class"), objectClass("p/Sub", "p/Base", false));
            locked = Files.createDirectories(bad.resolve("q"));
            classpath = good + ":" + bad;
        }

        Files.setPosixFilePermissions(locked, Set.of());
        try {
            assumeFalse(Files.isReadable(locked), "this user can read a mode-000 directory");
            Path json = tmp.resolve("unreadable-scan.json");
            for (boolean all : List.of(false, true)) {
                if (all) runExpect(2, "scan", "--classpath", classpath, "--compiler", "javac", "--all", "--json", json.toString());
                else runExpect(2, "scan", "--classpath", classpath, "--compiler", "javac", "--entry", ENTRY, "--json", json.toString());
                ScanReport report = ScanReport.read(Files.readAllBytes(json));
                assertEquals(1, report.failures().size());
                assertTrue(report.failures().getFirst().message().contains("unit stopped: cannot read the class-path index"));
                if (isolated) {
                    ScanReport healthy = Scanner.scan(List.of(good), achates.ir.Ir.Compiler.javac, all ? List.of() : List.of(ENTRY));
                    assertEquals(healthy.rows(), report.rows());
                    assertEquals(healthy.outside(), report.outside());
                } else {
                    assertTrue(report.rows().isEmpty());
                    assertTrue(report.outside().isEmpty());
                }
                assertTrue(report.closedWorld().isEmpty());
            }
        } finally {
            Files.setPosixFilePermissions(locked, java.nio.file.attribute.PosixFilePermissions.fromString("rwx------"));
        }
    }

    @Test
    void parentSegmentsAcrossALinkStayInTheDiscoveredRoot() throws Exception {
        Path root = classes(tmp.resolve("real/build/r1"));
        Files.write(root.resolve("p/Sub.class"), objectClass("p/Sub", "p/Base", false));
        classes(tmp.resolve("s/r1"));
        Files.createSymbolicLink(tmp.resolve("s/link"), root);
        Path element = tmp.resolve("s/link/..");
        Path expectedRoot = element.resolve("r1");
        Path json = tmp.resolve("linked-parent-scan.json");
        for (boolean all : List.of(false, true)) {
            if (all) run("scan", "--classpath", element.toString(), "--compiler", "javac", "--all", "--json", json.toString());
            else run("scan", "--classpath", element.toString(), "--compiler", "javac", "--entry", ENTRY, "--json", json.toString());
            ScanReport report = ScanReport.read(Files.readAllBytes(json));
            assertEquals(1, report.units().size());
            assertEquals(3, report.units().getFirst().classes());
            assertEquals(expectedRoot.toRealPath(), Path.of(report.units().getFirst().name()).toRealPath());
            assertTrue(report.failures().isEmpty());
            var row = report.rows().stream().filter(r -> r.id().equals(ENTRY)).findFirst().orElseThrow();
            assertEquals(ScanReport.REJECTED, row.verdict());
            assertTrue(row.reasons().stream().anyMatch(r -> r.code().equals("UNSUPPORTED_TYPE")));
            assertTrue(report.outside().isEmpty());
            assertTrue(report.closedWorld().isEmpty());
        }
    }

    @ParameterizedTest
    @ValueSource(booleans = {false, true})
    void versionedJarEntriesFollowTheIndexManifestRule(boolean multiRelease) throws Exception {
        Path root = classes();
        Path jar = tmp.resolve("versions.jar");
        String name = "META-INF/versions/21/p/Sub";
        try (ZipOutputStream zip = new ZipOutputStream(Files.newOutputStream(jar)); var files = Files.walk(root)) {
            zip.putNextEntry(new ZipEntry("META-INF/MANIFEST.MF"));
            zip.write(("Manifest-Version: 1.0\r\nMulti-Release: " + multiRelease + "\r\n\r\n")
                    .getBytes(java.nio.charset.StandardCharsets.UTF_8));
            zip.closeEntry();
            for (Path file : files.filter(Files::isRegularFile).sorted().toList()) {
                zip.putNextEntry(new ZipEntry(root.relativize(file).toString()));
                zip.write(Files.readAllBytes(file));
                zip.closeEntry();
            }
            zip.putNextEntry(new ZipEntry(name + ".class"));
            zip.write(objectClass(name, "p/Base", false));
            zip.closeEntry();
        }
        int expectedExit;
        if (multiRelease) {
            // docs/ir-spec.md 2.6 CP1 stops a versioned class file with Multi-Release: true.
            expectedExit = 2;
        } else {
            // docs/ir-spec.md 2.6 CP1 stops a versioned class file with Multi-Release: false.
            expectedExit = 2;
        }
        runExpect(expectedExit, "extract", "--classpath", jar.toString(), "--compiler", "javac", "--closure", "--entry", ENTRY,
                "--out", tmp.resolve("ir.json").toString());
    }

    @Test
    void anIndexFailureStopsOnlyItsUnitAndWritesNoFacts() throws Exception {
        Path build = tmp.resolve("build");
        Path bad = build.resolve("bad");
        Path good = build.resolve("good");
        Path root = classes();
        Files.createDirectories(bad);
        Files.createDirectories(good);
        Files.move(root.resolve("p"), bad.resolve("p"));
        Files.createDirectories(good.resolve("p"));
        Files.copy(bad.resolve("p/Base.class"), good.resolve("p/Base.class"));
        Files.copy(bad.resolve("p/Use.class"), good.resolve("p/Use.class"));
        // It has a class-file header, but the index cannot classify this module-info candidate.
        Files.write(bad.resolve("module-info.class"), new byte[]{(byte) 0xca, (byte) 0xfe, (byte) 0xba, (byte) 0xbe});
        for (List<String> entries : List.of(List.of(ENTRY), List.<String>of())) {
            ScanReport report = Scanner.scan(List.of(build), achates.ir.Ir.Compiler.javac, entries);
            assertEquals(1, report.failures().size());
            assertTrue(report.failures().getFirst().message().contains("unit stopped: cannot read the class-path index"));
            assertTrue(report.failures().getFirst().message().contains("module-info"));
            assertTrue(report.rows().stream().allMatch(r -> r.unit().endsWith("good")));
            assertTrue(report.rows().stream().anyMatch(r -> r.id().equals(ENTRY) && r.verdict().equals(ScanReport.ACCEPTED)));
            ScanReport goodOnly = Scanner.scan(List.of(good), achates.ir.Ir.Compiler.javac, entries);
            assertEquals(goodOnly.rows(), report.rows());
            assertEquals(goodOnly.outside(), report.outside());
            assertTrue(report.closedWorld().isEmpty());
        }
        ScanReport stopped = Scanner.scan(List.of(bad), achates.ir.Ir.Compiler.javac, List.of(ENTRY));
        assertEquals(1, stopped.failures().size(), "a failed index must not misreport the entry as absent");
        assertTrue(stopped.rows().isEmpty());
        assertTrue(stopped.outside().isEmpty());
    }
}
