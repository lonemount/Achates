package achates.cli;

import static org.junit.jupiter.api.Assertions.*;
import java.io.*;
import java.lang.reflect.*;
import java.net.*;
import java.nio.file.*;
import java.util.*;
import java.util.jar.*;
import org.junit.jupiter.api.*;
import org.junit.jupiter.api.io.TempDir;
import org.objectweb.asm.*;

@Tag("fast")
class MutationKeyCodeTest {
    @TempDir Path scratch;
    Path repo, lib, cli;
    URLClassLoader loader;
    Class<?> key;
    Map<String,byte[]> entries;
    @BeforeEach void setup() throws Exception {
        repo = FixturesCommand.findRoot(Path.of("").toAbsolutePath());
        Path cp = Files.createDirectory(scratch.resolve("checks"));
        assertEquals(0, javax.tools.ToolProvider.getSystemJavaCompiler().run(null, null, null, "--release", "21", "-d", cp.toString(),
                repo.resolve("mutation/ClassFiles.java").toString(), repo.resolve("mutation/References.java").toString(), repo.resolve("mutation/KeyCode.java").toString()));
        loader = new URLClassLoader(new URL[]{cp.toUri().toURL()}, ClassLoader.getPlatformClassLoader()); key = loader.loadClass("KeyCode");
        lib = Files.createDirectory(scratch.resolve("lib"));
        try (var files = Files.list(repo.resolve("frontend/cli/build/install/achates/lib"))) {
            for (Path jar : files.filter(p -> p.toString().endsWith(".jar")).toList()) {
                Path copy = lib.resolve(jar.getFileName());
                if (jar.getFileName().toString().matches("cli-[^/]*\\.jar")) { Files.copy(jar, copy); cli = copy; }
                else Files.createSymbolicLink(copy, jar);
            }
        }
        assertNotNull(cli);
        entries = new TreeMap<>();
        try (var jar = new JarFile(cli.toFile())) {
            for (var entry : Collections.list(jar.entries())) try (var in = jar.getInputStream(entry)) { entries.put(entry.getName(), in.readAllBytes()); }
        }
    }
    @AfterEach void close() throws Exception { if (loader != null) loader.close(); }
    Object call(String name, Object... args) throws Exception {
        Method method = Arrays.stream(key.getMethods()).filter(m -> m.getName().equals(name)).findFirst().orElseThrow();
        try { return method.invoke(null, args); }
        catch (InvocationTargetException e) { if (e.getCause() instanceof Exception cause) throw cause; throw e; }
    }
    void jar(Path file, Map<String,byte[]> data) throws IOException {
        try (var out = new JarOutputStream(Files.newOutputStream(file))) {
            for (var entry : data.entrySet()) { out.putNextEntry(new JarEntry(entry.getKey())); out.write(entry.getValue()); out.closeEntry(); }
        }
    }
    Object baseline() throws Exception { return call("install", repo.resolve("frontend/cli/build/install/achates/lib")); }
    @SuppressWarnings("unchecked") List<String> compare() throws Exception {
        return (List<String>)call("compare", baseline(), call("install", lib), call("declaration", repo.resolve("mutation/nests.txt")));
    }
    byte[] plant(String name, String nestHost) {
        var out = new ClassWriter(0); out.visit(Opcodes.V21, Opcodes.ACC_FINAL, name, null, "java/lang/Object", null);
        if (nestHost != null) out.visitNestHost(nestHost); out.visitEnd(); return out.toByteArray();
    }
    static class Unknown extends Attribute {
        Unknown() { super("KPlant"); }
        protected ByteVector write(ClassWriter cw, byte[] code, int length, int stack, int locals) { return new ByteVector().putByte(1); }
    }
    @Test void installedControlAndOnlyTheNamedCallerAndCommandResourceChangesPass() throws Exception {
        Set<String> nests = Set.of("GoldenIr");
        assertEquals(true, call("hashed", "achates/cli/GoldenIr$Nested", nests));
        assertEquals(false, call("hashed", "achates/cli/GoldenIr$package/Caller", nests));
        assertEquals(false, call("hashed", "other/GoldenIr", nests));
        assertTrue(compare().isEmpty());
        entries.put("achates-commands.tsv", "private command-index plant".getBytes());
        entries.put("achates/cli/CallerPlant.class", plant("achates/cli/CallerPlant", null)); jar(cli, entries);
        assertTrue(compare().isEmpty());
        entries.put("new-resource", new byte[]{1}); jar(cli, entries);
        assertTrue(compare().stream().anyMatch(s -> s.contains("new-resource: only in B")));
    }
    @Test void everyHashedByteAndEveryKeyNestMemberIsCompared() throws Exception {
        String host = "achates/cli/GoldenIr";
        var writer = new ClassWriter(0);
        new ClassReader(entries.get(host + ".class")).accept(new ClassVisitor(Opcodes.ASM9, writer) {
            public void visitEnd() { super.visitNestMember("achates/cli/OtherPlant"); super.visitAttribute(new Unknown()); super.visitEnd(); }
        }, 0);
        entries.put(host + ".class", writer.toByteArray()); entries.put("achates/cli/OtherPlant.class", plant("achates/cli/OtherPlant", host)); jar(cli, entries);
        var differences = compare();
        assertTrue(differences.stream().anyMatch(s -> s.contains("GoldenIr.class: bytes")), differences.toString());
        assertTrue(differences.stream().anyMatch(s -> s.contains("outside compared pattern: achates/cli/OtherPlant")), differences.toString());
    }
    @Test void wholeThirdPartyVersionedEntryAndAddedJarAreJudged() throws Exception {
        Path picocli = lib.resolve("picocli-4.7.6.jar");
        if (!Files.exists(picocli)) {
            try (var files = Files.list(lib)) { picocli = files.filter(p -> p.getFileName().toString().startsWith("picocli-")).findFirst().orElseThrow(); }
        }
        var data = new TreeMap<String,byte[]>();
        try (var zip = new JarFile(picocli.toFile())) {
            for (var entry : Collections.list(zip.entries())) try (var in = zip.getInputStream(entry)) { data.put(entry.getName(), in.readAllBytes()); }
        }
        String versioned = data.keySet().stream().filter(n -> n.startsWith("META-INF/versions/") && n.endsWith(".class")).findFirst().orElseThrow();
        data.put(versioned, new byte[]{1}); Files.delete(picocli); jar(picocli, data);
        assertTrue(compare().stream().anyMatch(s -> s.contains(versioned + ": bytes")));
        Files.delete(picocli); Files.createSymbolicLink(picocli, repo.resolve("frontend/cli/build/install/achates/lib").resolve(picocli.getFileName()));
        jar(lib.resolve("extra.jar"), Map.of("META-INF/MANIFEST.MF", "Manifest-Version: 1.0\r\n\r\n".getBytes(), "extra", new byte[]{1}));
        assertTrue(compare().stream().anyMatch(s -> s.equals("extra.jar: only in B")));
    }
    @Test void malformedAndAbsentInputsAndAmbiguousIdentitiesStop() throws Exception {
        assertThrows(IOException.class, () -> call("install", scratch.resolve("missing")));
        assertThrows(IOException.class, () -> call("declaration", scratch.resolve("missing")));
        var saved = new TreeMap<>(entries);
        entries.remove("META-INF/MANIFEST.MF"); jar(cli, entries);
        assertThrows(IOException.class, () -> call("install", lib));
        entries = new TreeMap<>(saved); entries.put("achates/cli/WrongName.class", plant("achates/cli/ActualName", null)); jar(cli, entries);
        assertThrows(IOException.class, () -> call("install", lib));
        entries = new TreeMap<>(saved); jar(cli, entries);
        jar(lib.resolve("shadow.jar"), Map.of("META-INF/MANIFEST.MF", "Manifest-Version: 1.0\r\n\r\n".getBytes(),
                "achates/cli/GoldenIr.class", entries.get("achates/cli/GoldenIr.class")));
        assertThrows(IOException.class, () -> call("install", lib));
    }
}
