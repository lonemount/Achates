import java.io.IOException;
import java.io.InputStream;
import java.net.URI;
import java.nio.charset.StandardCharsets;
import java.nio.file.FileSystem;
import java.nio.file.FileSystems;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.TreeSet;
import java.util.stream.Stream;
import java.util.zip.ZipEntry;
import java.util.zip.ZipFile;

/**
 * Decision "M5-T1-f1, the tool JVM's arguments": the evidence, measured once (architect, 2026-10-11).
 *
 * <p>Part A: every resource of the running JDK's image (jrt:/, read decompressed) and every other regular file under
 * java.home, searched for the ASCII bytes "achates" in any case. A hit would be a name of the project that the
 * pinned JDK could read as a system property or an environment variable.
 *
 * <p>Part B: every class of the given jars and class directories (the lifter's main runtime class path), its constant
 * pool's method references to the JDK's readers of system properties and environment variables, by owner and name.
 *
 * <p>Part C: the image's classes, their string constants equal to L38.4's -D names that do not hold "achates".
 *
 * <p>Run: java -cp docs/notes/m5-t1-f1-jvmargs ScanJvmArgs <jar or class dir>... (compiled first with javac; not the
 * source launcher, which adds --add-modules=ALL-DEFAULT to the JVM's arguments, though nothing here lifts).
 */
public final class ScanJvmArgs {
    private static final byte[] NEEDLE = "achates".getBytes(StandardCharsets.US_ASCII);
    private static final Map<String, List<String>> READERS = Map.of(
            "java/lang/System", List.of("getenv", "getProperty", "getProperties", "setProperty", "clearProperty", "setProperties"),
            "java/lang/Integer", List.of("getInteger"),
            "java/lang/Long", List.of("getLong"),
            "java/lang/Boolean", List.of("getBoolean"),
            "java/lang/ProcessHandle$Info", List.of("arguments", "commandLine"),
            "java/lang/management/RuntimeMXBean", List.of("getInputArguments", "getSystemProperties"));

    /** L38.4's -D names that do not hold "achates": each looked for as a string constant (an ldc operand) of an image class. */
    private static final List<String> OTHER_NAMES = List.of("inputs", "steps", "org.gradle.internal.worker.tmpdir");
    /** The control: a name the pinned JDK reads as a system property (java.lang.ClassLoader), so part C must find it. */
    private static final String CONTROL = "java.system.class.loader";

    public static void main(String[] args) throws Exception {
        partA();
        partC();
        for (String arg : args) {
            partB(Path.of(arg));
        }
    }

    private static void partA() throws IOException {
        FileSystem jrt = FileSystems.getFileSystem(URI.create("jrt:/"));
        long resources = 0, bytes = 0;
        List<String> hits = new ArrayList<>();
        try (Stream<Path> walk = Files.walk(jrt.getPath("/modules"))) {
            for (Path p : (Iterable<Path>) walk::iterator) {
                if (!Files.isRegularFile(p)) continue;
                byte[] b = Files.readAllBytes(p);
                resources++;
                bytes += b.length;
                if (contains(b)) hits.add(p.toString());
            }
        }
        System.out.println("A image: " + resources + " resources, " + bytes + " bytes, hits " + hits.size() + " " + hits);
        Path home = Path.of(System.getProperty("java.home"));
        long files = 0;
        List<String> fileHits = new ArrayList<>();
        try (Stream<Path> walk = Files.walk(home)) {
            for (Path p : (Iterable<Path>) walk::iterator) {
                if (!Files.isRegularFile(p) || p.equals(home.resolve("lib/modules"))) continue;
                files++;
                if (contains(Files.readAllBytes(p))) fileHits.add(home.relativize(p).toString());
            }
        }
        System.out.println("A java.home: " + files + " other files, hits " + fileHits.size() + " " + fileHits);
    }

    private static void partC() throws IOException {
        FileSystem jrt = FileSystems.getFileSystem(URI.create("jrt:/"));
        TreeSet<String> found = new TreeSet<>(), control = new TreeSet<>();
        try (Stream<Path> walk = Files.walk(jrt.getPath("/modules"))) {
            for (Path p : (Iterable<Path>) walk::iterator) {
                if (!p.toString().endsWith(".class") || p.toString().endsWith("module-info.class")) continue;
                byte[] b = Files.readAllBytes(p);
                for (String s : strings(b)) {
                    if (OTHER_NAMES.contains(s)) found.add(s + " in " + p);
                    if (s.equals(CONTROL)) control.add(p.toString());
                }
            }
        }
        System.out.println("C image string constants " + OTHER_NAMES + ": " + found.size() + (found.isEmpty() ? "" : " " + found));
        System.out.println("C control " + CONTROL + ": " + control.size() + " " + control);
    }

    /** The texts of the CONSTANT_String entries of a class file. */
    private static List<String> strings(byte[] b) {
        int n = u2(b, 8);
        String[] utf = new String[n];
        int[] stringIndex = new int[n];
        int at = 10;
        for (int i = 1; i < n; i++) {
            int tag = b[at] & 0xff;
            switch (tag) {
                case 1 -> { int len = u2(b, at + 1); utf[i] = new String(b, at + 3, len, StandardCharsets.UTF_8); at += 3 + len; }
                case 8 -> { stringIndex[i] = u2(b, at + 1); at += 3; }
                case 7, 16, 19, 20 -> at += 3;
                case 15 -> at += 4;
                case 3, 4, 9, 10, 11, 12, 17, 18 -> at += 5;
                case 5, 6 -> { at += 9; i++; }
                default -> throw new IllegalStateException("constant tag " + tag);
            }
        }
        List<String> out = new ArrayList<>();
        for (int i = 1; i < n; i++) if (stringIndex[i] != 0) out.add(utf[stringIndex[i]]);
        return out;
    }

    private static boolean contains(byte[] b) {
        outer:
        for (int i = 0; i + NEEDLE.length <= b.length; i++) {
            for (int j = 0; j < NEEDLE.length; j++) {
                int c = b[i + j];
                if (c >= 'A' && c <= 'Z') c += 'a' - 'A';
                if (c != NEEDLE[j]) continue outer;
            }
            return true;
        }
        return false;
    }

    private static void partB(Path where) throws IOException {
        int classes = 0;
        TreeSet<String> found = new TreeSet<>();
        if (Files.isDirectory(where)) {
            try (Stream<Path> walk = Files.walk(where)) {
                for (Path p : (Iterable<Path>) walk::iterator) {
                    if (p.toString().endsWith(".class")) {
                        classes++;
                        scan(where.relativize(p).toString(), Files.readAllBytes(p), found);
                    }
                }
            }
        } else {
            try (ZipFile zip = new ZipFile(where.toFile())) {
                for (ZipEntry e : java.util.Collections.list(zip.entries())) {
                    if (!e.getName().endsWith(".class")) continue;
                    classes++;
                    try (InputStream in = zip.getInputStream(e)) {
                        scan(e.getName(), in.readAllBytes(), found);
                    }
                }
            }
        }
        System.out.println("B " + where.getFileName() + ": " + classes + " classes, references " + found.size() + (found.isEmpty() ? "" : " " + found));
    }

    /** The constant pool's Methodref and InterfaceMethodref entries, resolved to owner.name. */
    private static void scan(String name, byte[] b, TreeSet<String> found) {
        int n = u2(b, 8);
        String[] utf = new String[n];
        int[] classIndex = new int[n], nat = new int[n], natName = new int[n], refClass = new int[n];
        boolean[] isRef = new boolean[n];
        int at = 10;
        for (int i = 1; i < n; i++) {
            int tag = b[at] & 0xff;
            switch (tag) {
                case 1 -> { int len = u2(b, at + 1); utf[i] = new String(b, at + 3, len, StandardCharsets.UTF_8); at += 3 + len; }
                case 7 -> { classIndex[i] = u2(b, at + 1); at += 3; }
                case 8, 16, 19, 20 -> at += 3;
                case 15 -> at += 4;
                case 3, 4, 17, 18 -> at += 5;
                case 5, 6 -> { at += 9; i++; }
                case 9 -> at += 5;
                case 10, 11 -> { isRef[i] = true; refClass[i] = u2(b, at + 1); nat[i] = u2(b, at + 3); at += 5; }
                case 12 -> { natName[i] = u2(b, at + 1); at += 5; }
                default -> throw new IllegalStateException(name + ": constant tag " + tag);
            }
        }
        for (int i = 1; i < n; i++) {
            if (!isRef[i]) continue;
            String owner = utf[classIndex[refClass[i]]], method = utf[natName[nat[i]]];
            List<String> names = READERS.get(owner);
            if (names != null && names.contains(method)) found.add(name + " -> " + owner + "." + method);
        }
    }

    private static int u2(byte[] b, int at) {
        return (b[at] & 0xff) << 8 | b[at + 1] & 0xff;
    }
}
