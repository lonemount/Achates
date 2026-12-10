package achates.cli;

import static org.junit.jupiter.api.Assertions.assertEquals;

import java.io.IOException;
import java.io.OutputStream;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.TreeMap;
import java.util.zip.ZipEntry;
import java.util.zip.ZipOutputStream;

/** Small jars and {@code libs.toml} files for the tests of {@code achates eval-corpus}: Java sources compiled in process, or class files given as bytes. */
final class CorpusTestJars {
    private CorpusTestJars() {}

    /** Compiles {@code sources} (file path below the source root, text) with javac for Java 21, against {@code classpath} too, and writes the class files into a jar. */
    static Path compiledJar(Path dir, String jar, Map<String, String> sources, Path... classpath) throws IOException {
        Path src = Files.createDirectories(dir.resolve("src-" + jar));
        Path classes = Files.createDirectories(dir.resolve("classes-" + jar));
        List<String> args = new ArrayList<>(List.of("-g", "--release", "21", "-d", classes.toString(), "-cp",
                java.util.stream.Stream.concat(java.util.stream.Stream.of(classes), java.util.Arrays.stream(classpath)).map(Path::toString).collect(java.util.stream.Collectors.joining(":"))));
        for (Map.Entry<String, String> e : sources.entrySet()) {
            Path f = src.resolve(e.getKey());
            Files.createDirectories(f.getParent());
            Files.writeString(f, e.getValue());
            args.add(f.toString());
        }
        assertEquals(0, javax.tools.ToolProvider.getSystemJavaCompiler().run(null, null, null, args.toArray(String[]::new)));
        Map<String, byte[]> entries = new TreeMap<>();
        try (var files = Files.walk(classes)) {
            for (Path p : files.filter(Files::isRegularFile).toList()) {
                entries.put(classes.relativize(p).toString().replace('\\', '/'), Files.readAllBytes(p));
            }
        }
        return jar(dir.resolve(jar), entries);
    }

    /** A jar of these entries, in the order of the map. */
    static Path jar(Path file, Map<String, byte[]> entries) throws IOException {
        Files.createDirectories(file.toAbsolutePath().getParent());
        try (OutputStream out = Files.newOutputStream(file); ZipOutputStream zip = new ZipOutputStream(out)) {
            for (Map.Entry<String, byte[]> e : entries.entrySet()) {
                ZipEntry entry = new ZipEntry(e.getKey());
                entry.setTime(0);
                zip.putNextEntry(entry);
                zip.write(e.getValue());
                zip.closeEntry();
            }
        }
        return file;
    }

    /** A {@code libs.toml} for a library with an optional dependency, both java, hashes of the given jars. */
    static String libsToml(String name, Path jar, String dependencyName, Path dependencyJar) throws IOException {
        StringBuilder sb = new StringBuilder("schema = 1\n\n[[library]]\n");
        sb.append(table(name, jar));
        if (dependencyName != null) {
            sb.append("\n[[library.dependencies]]\n").append(table(dependencyName, dependencyJar));
        }
        return sb.toString();
    }

    private static String table(String name, Path jar) throws IOException {
        return "name = \"" + name + "\"\nlanguage = \"java\"\ncoordinates = \"t:" + name + ":1\"\nfile = \"" + jar.getFileName() + "\"\nurl = \"https://example.invalid/"
                + jar.getFileName() + "\"\nsha256 = \"" + CorpusLibs.sha256(jar) + "\"\nplatform = []\ndependencies = []\n";
    }
}
