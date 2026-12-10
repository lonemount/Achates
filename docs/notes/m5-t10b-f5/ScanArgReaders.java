import java.io.IOException;
import java.net.URI;
import java.nio.charset.StandardCharsets;
import java.nio.file.FileSystem;
import java.nio.file.FileSystems;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.Map;
import java.util.TreeMap;
import java.util.TreeSet;
import java.util.stream.Stream;
import java.util.zip.ZipEntry;
import java.util.zip.ZipFile;

/**
 * Decision "M5-T10b, F5: how the reducer observes the lifting JVM": the evidence, measured once (architect, 2026-10-11).
 *
 * <p>Which Java code could see a -Xlog argument of the JVM it runs in. HotSpot keeps the argument; Java code sees it only
 * through a reader of the JVM's arguments or of the command line, or through the diagnostic command that lists the log's
 * configuration. For each class of the running JDK's image (jrt:/) and of each given jar or class directory (the CLI's
 * install, project and external jars alike), this prints:
 * <ul>
 *   <li>R: its constant pool's method references to those readers, by owner and name;
 *   <li>S: its string constants that name the log option or the diagnostic command ("Xlog", "VM.log", "vmLog", "class+load").
 * </ul>
 *
 * <p>Run: java -cp <dir> ScanArgReaders <jar or class dir>... (compiled first with javac; not the source launcher).
 */
public final class ScanArgReaders {
    private static final Map<String, List<String>> READERS = Map.of(
            "jdk/internal/misc/VM", List.of("getRuntimeArguments"),
            "sun/management/VMManagement", List.of("getVmArguments"),
            "java/lang/management/RuntimeMXBean", List.of("getInputArguments"),
            "com/sun/management/internal/DiagnosticCommandImpl", List.of("executeDiagnosticCommand"),
            "java/lang/ProcessHandle$Info", List.of("arguments", "commandLine"));
    private static final List<String> NEEDLES = List.of("Xlog", "VM.log", "vmLog", "class+load");

    public static void main(String[] args) throws Exception {
        FileSystem jrt = FileSystems.getFileSystem(URI.create("jrt:/"));
        Map<String, TreeSet<String>> image = new TreeMap<>();
        int classes = 0;
        try (Stream<Path> walk = Files.walk(jrt.getPath("/modules"))) {
            for (Path p : (Iterable<Path>) walk::iterator) {
                String name = p.toString();
                if (!name.endsWith(".class") || name.endsWith("module-info.class")) continue;
                classes++;
                scan(name, Files.readAllBytes(p), image);
            }
        }
        print("image", classes, image);
        for (String arg : args) {
            Path where = Path.of(arg);
            Map<String, TreeSet<String>> found = new TreeMap<>();
            int n = 0;
            if (Files.isDirectory(where)) {
                try (Stream<Path> walk = Files.walk(where)) {
                    for (Path p : (Iterable<Path>) walk::iterator) {
                        if (!p.toString().endsWith(".class")) continue;
                        n++;
                        scan(where.relativize(p).toString(), Files.readAllBytes(p), found);
                    }
                }
            } else {
                try (ZipFile zip = new ZipFile(where.toFile())) {
                    for (ZipEntry e : Collections.list(zip.entries())) {
                        if (!e.getName().endsWith(".class")) continue;
                        n++;
                        scan(e.getName(), zip.getInputStream(e).readAllBytes(), found);
                    }
                }
            }
            print(where.getFileName().toString(), n, found);
        }
    }

    private static void print(String where, int classes, Map<String, TreeSet<String>> found) {
        System.out.println(where + ": " + classes + " classes, " + found.size() + " with a hit");
        found.forEach((k, v) -> System.out.println("  " + k + " " + v));
    }

    /** Records the readers a class refers to (R) and its string constants that hold a needle (S). */
    private static void scan(String name, byte[] b, Map<String, TreeSet<String>> found) {
        if (b.length < 10 || (b[0] & 0xff) != 0xCA) return;
        int n = u2(b, 8);
        String[] utf = new String[n];
        int[] tag = new int[n], a = new int[n], c = new int[n];
        int at = 10;
        for (int i = 1; i < n; i++) {
            tag[i] = b[at] & 0xff;
            switch (tag[i]) {
                case 1 -> { int len = u2(b, at + 1); utf[i] = new String(b, at + 3, len, StandardCharsets.UTF_8); at += 3 + len; }
                case 7, 8, 16, 19, 20 -> { a[i] = u2(b, at + 1); at += 3; }
                case 15 -> at += 4;
                case 9, 10, 11, 12, 17, 18 -> { a[i] = u2(b, at + 1); c[i] = u2(b, at + 3); at += 5; }
                case 3, 4 -> at += 5;
                case 5, 6 -> { at += 9; i++; }
                default -> throw new IllegalStateException(name + ": constant tag " + tag[i]);
            }
        }
        List<String> hits = new ArrayList<>();
        for (int i = 1; i < n; i++) {
            if (tag[i] == 10 || tag[i] == 11) {
                String owner = utf[a[a[i]]];
                String method = utf[a[c[i]]];
                List<String> names = READERS.get(owner);
                if (names != null && names.contains(method)) hits.add("R " + owner + "." + method);
            } else if (tag[i] == 8) {
                String s = utf[a[i]];
                for (String needle : NEEDLES) if (s.contains(needle)) hits.add("S \"" + (s.length() > 60 ? s.substring(0, 60) + "..." : s) + "\"");
            }
        }
        if (!hits.isEmpty()) found.computeIfAbsent(name, k -> new TreeSet<>()).addAll(hits);
    }

    private static int u2(byte[] b, int at) {
        return (b[at] & 0xff) << 8 | b[at + 1] & 0xff;
    }
}
