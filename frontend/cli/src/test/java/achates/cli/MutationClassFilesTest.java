package achates.cli;

import static org.junit.jupiter.api.Assertions.*;
import java.lang.reflect.*;
import java.net.*;
import java.nio.file.*;
import java.util.*;
import java.util.jar.*;
import org.junit.jupiter.api.*;
import org.junit.jupiter.api.io.TempDir;
import org.objectweb.asm.*;

@Tag("fast")
class MutationClassFilesTest {
    @TempDir Path scratch;
    private Class<?> reader;
    private URLClassLoader loader;
    private Path repo;
    private final Set<String> declared = Set.of("DocumentDerivation", "DocumentInput", "ExtractionMemo", "GoldenIr", "Lifting", "NearMissCommand", "NodeFailures", "PackagePlan");

    @BeforeEach void compileSharedReader() throws Exception {
        repo = FixturesCommand.findRoot(Path.of("").toAbsolutePath());
        Path out = Files.createDirectory(scratch.resolve("reader"));
        assertEquals(0, javax.tools.ToolProvider.getSystemJavaCompiler().run(null, null, null, "--release", "21", "-d", out.toString(),
                repo.resolve("mutation/ClassFiles.java").toString()));
        loader = new URLClassLoader(new URL[]{out.toUri().toURL()}, ClassLoader.getPlatformClassLoader());
        reader = loader.loadClass("ClassFiles");
    }
    @AfterEach void closeReader() throws Exception { if (loader != null) loader.close(); }

    private Object call(String method, Class<?>[] types, Object... args) throws Exception {
        try { return reader.getMethod(method, types).invoke(null, args); }
        catch (InvocationTargetException e) {
            if (e.getCause() instanceof Exception failure) throw failure;
            throw e;
        }
    }
    private static final class EmptyAttribute extends Attribute {
        EmptyAttribute(String name) { super(name); }
        protected ByteVector write(ClassWriter writer, byte[] code, int length, int stack, int locals) { return new ByteVector(); }
    }
    private byte[] klass(int version, int access, int methodAccess, boolean attribute) {
        var writer = new ClassWriter(0);
        writer.visit(version, access, "achates/cli/Plant", null, "java/lang/Object", null);
        var method = writer.visitMethod(methodAccess, "method", "()V", null, null);
        if (attribute) method.visitAttribute(new EmptyAttribute("Synthetic"));
        if ((methodAccess & Opcodes.ACC_NATIVE) == 0) { method.visitCode(); method.visitInsn(Opcodes.RETURN); method.visitMaxs(0, 0); }
        method.visitEnd(); writer.visitEnd(); return writer.toByteArray();
    }

    @Test void modifiedUtf8VersionsNativeNamesAndSyntheticAttributeAreReadStructurally() throws Exception {
        assertEquals("a\0", call("mutf8", new Class<?>[]{byte[].class}, new byte[]{'a', (byte)0xc0, (byte)0x80}));
        for (byte[] malformed : List.of(new byte[]{0}, new byte[]{(byte)0xc0,(byte)0x81}, new byte[]{(byte)0xe0,(byte)0x80,(byte)0x80},
                new byte[]{(byte)0xc2}, new byte[]{(byte)0xf0}, new byte[]{(byte)0x80}))
            assertThrows(java.io.IOException.class, () -> call("mutf8", new Class<?>[]{byte[].class}, malformed));
        for (byte[] malformed : List.of(klass(Opcodes.V22, 0, 0, false), klass(Opcodes.V21 | 0xffff0000, 0, 0, false),
                klass(Opcodes.V21, 0, Opcodes.ACC_NATIVE, false), new byte[]{1,2}))
            assertThrows(java.io.IOException.class, () -> call("parse", new Class<?>[]{byte[].class}, malformed));
        Object parsed = call("parse", new Class<?>[]{byte[].class}, klass(Opcodes.V21, Opcodes.ACC_FINAL, 0, true));
        var methods = (List<?>) parsed.getClass().getMethod("methods").invoke(parsed);
        int flags = (int)methods.getFirst().getClass().getMethod("flags").invoke(methods.getFirst());
        assertTrue((flags & Opcodes.ACC_SYNTHETIC) != 0);
        assertThrows(java.io.IOException.class, () -> call("instructions", new Class<?>[]{byte[].class}, new byte[]{(byte)0xaa}));
    }

    private Path cliJar(Map<String, byte[]> extra, boolean manifest) throws Exception {
        Path jar = scratch.resolve("cli-" + UUID.randomUUID() + ".jar");
        var headers = new Manifest(); headers.getMainAttributes().putValue("Manifest-Version", "1.0");
        try (var out = manifest ? new JarOutputStream(Files.newOutputStream(jar), headers) : new JarOutputStream(Files.newOutputStream(jar));
                var paths = Files.walk(repo.resolve("frontend/cli/build/classes/java/main"))) {
            Path classes = repo.resolve("frontend/cli/build/classes/java/main");
            for (Path file : paths.filter(Files::isRegularFile).sorted().toList()) {
                out.putNextEntry(new JarEntry(classes.relativize(file).toString())); out.write(Files.readAllBytes(file)); out.closeEntry();
            }
            for (var entry : extra.entrySet()) { out.putNextEntry(new JarEntry(entry.getKey())); out.write(entry.getValue()); out.closeEntry(); }
        }
        return jar;
    }
    private byte[] nestCall(boolean handle) {
        var writer = new ClassWriter(0); writer.visit(Opcodes.V21, Opcodes.ACC_FINAL, "achates/cli/Call17", null, "java/lang/Object", null);
        var method = writer.visitMethod(Opcodes.ACC_STATIC, "call", "()V", null, null); method.visitCode();
        if (handle) method.visitLdcInsn(new Handle(Opcodes.H_INVOKESTATIC, "achates/cli/ExtractionMemo", "nestHash", "(Ljava/lang/Class;)Ljava/lang/String;", false));
        else {
            method.visitLdcInsn(org.objectweb.asm.Type.getObjectType("achates/cli/ConformanceCommand"));
            method.visitMethodInsn(Opcodes.INVOKESTATIC, "achates/cli/ExtractionMemo", "nestHash", "(Ljava/lang/Class;)Ljava/lang/String;", false);
        }
        method.visitInsn(Opcodes.POP); method.visitInsn(Opcodes.RETURN); method.visitMaxs(1,0); method.visitEnd(); writer.visitEnd(); return writer.toByteArray();
    }

    @Test void nestSetComesFromCompiledCodeAndRefusesNewCallsHandlesWrongListsAndMissingInputs() throws Exception {
        var types = new Class<?>[]{Path.class, Set.class};
        Path install = cliJar(Map.of(), true);
        assertEquals(declared, call("nests", types, install, declared));
        assertThrows(java.io.IOException.class, () -> call("nests", types, install, Set.of("GoldenIr")));
        for (boolean handle : List.of(false, true)) {
            Path planted = cliJar(Map.of("achates/cli/Call17.class", nestCall(handle)), true);
            assertThrows(java.io.IOException.class, () -> call("nests", types, planted, declared));
        }
        Path absentManifest = cliJar(Map.of(), false);
        assertThrows(java.io.IOException.class, () -> call("nests", types, absentManifest, declared));
        assertThrows(java.io.IOException.class, () -> call("nests", types, scratch.resolve("missing.jar"), declared));
        byte[] mismatched = Files.readAllBytes(install);
        // The first local entry is the manifest. Rename only its local header, leaving the central directory alone.
        assertEquals('M', mismatched[30]); mismatched[30] = 'N';
        Path localHeader = scratch.resolve("local-header.jar"); Files.write(localHeader, mismatched);
        assertThrows(java.io.IOException.class, () -> call("nests", types, localHeader, declared));
        // Source-text changes are not an input of the reader: a jar is its only executable-code input.
        Files.writeString(scratch.resolve("ExtractionMemo.java"), "// nestHash(ConformanceCommand.class)\n");
        assertEquals(declared, call("nests", types, install, declared));
    }
}
