package achates.lift;

import java.io.IOException;
import java.nio.file.FileVisitOption;
import java.nio.file.FileVisitResult;
import java.nio.file.Files;
import java.nio.file.NoSuchFileException;
import java.nio.file.Path;
import java.nio.file.SimpleFileVisitor;
import java.nio.file.attribute.BasicFileAttributes;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import java.util.Set;
import java.util.TreeMap;
import java.util.TreeSet;
import java.util.jar.Attributes;
import java.util.jar.JarFile;
import java.util.zip.ZipEntry;
import java.util.zip.ZipFile;
import org.objectweb.asm.ClassReader;
import org.objectweb.asm.Opcodes;

/**
 * The class-path index of {@code docs/ir-spec.md} 2.6: CP1 to CP4 and P2k, checked on every element when the index is made, and one
 * inventory for lookup, origin and the list of analysed classes.
 *
 * <p>The order of 2.6's stops: the elements in parsed order; in a jar, CP3 before its manifest is read for CP2; the class files in
 * ascending UTF-8 order of their paths, each read through the shared reader ({@link ClassFiles#reader}: magic, version, flags, name),
 * then checked by CP1, CP4 and P2k. The first stop ends the inspection. It is a tool failure in CF3's form: a read failure is the
 * class's {@link LiftFailure}, as CF3 has it; a CP or P2k stop is the decided {@link LiftFailure} of the {@code class path}, naming the
 * element and the entry. Every lookup ({@link #classes}, {@link #find}) raises it in L18's carriers ({@link World#carry}), and the
 * lifter's readers throw it, so no document is made. A stopped index returns no class but the one whose read it refused, so that
 * a reader's read refuses it too ({@link #inspect}), and {@link #platform} answers false. An element that does not exist or cannot
 * be read is an {@link IOException} of the construction, as before.
 */
final class PathIndex implements ClassPath {
    /** A file at a {@code .class} path of an element: {@code magic} when it starts with the class-file magic (a class file). */
    private record Entry(Path element, String relative, boolean platform, boolean module, boolean magic) {}

    /**
     * The install's jar, read and checked once in this JVM: its bytes, its entries and the packages of its root class files (P2k). The
     * rules are a function of a jar's bytes, so an element with these bytes has these entries.
     */
    private record Pin(byte[] bytes, List<Entry> entries, Set<String> packages) {}

    private static Pin pin;

    /** The element named in the message of a stop of an in-memory class ({@link #checkMemory}). */
    private static final Path MEMORY = Path.of("<in-memory>");

    private final Map<String, Entry> first = new HashMap<>();
    private final List<Entry> entries = new ArrayList<>();
    private final Set<String> packages;
    private Set<String> classes = Set.of();
    private LiftFailure stopped;
    /** The class file whose read stopped the index, when it is the first of its name ({@link #inspect}). */
    private Entry unreadable;

    private PathIndex(Set<String> packages) {
        this.packages = packages;
    }

    static PathIndex create(List<Path> elements, boolean[] supplied) throws IOException {
        List<Path> copy = List.copyOf(elements);
        if (supplied != null && supplied.length != copy.size()) {
            throw new IllegalArgumentException("one platform flag for each element");
        }
        Path pinPath = ClassPath.pinnedKotlinStdlib().orElseThrow();
        long pinSize = Files.size(pinPath);
        Pin library = null;
        boolean hasPin = false;
        boolean[] flags = new boolean[copy.size()];
        for (int i = 0; i < flags.length; i++) {
            Path element = copy.get(i);
            byte[] bytes = pinBytes(element, pinSize);
            if (bytes != null) {
                library = library != null ? library : pin(pinPath);
                flags[i] = Arrays.equals(bytes, library.bytes());
                hasPin |= flags[i];
            }
            if (supplied != null && supplied[i] != flags[i]) {
                throw new IllegalArgumentException("platform flag differs from the byte pin: " + element);
            }
        }
        PathIndex index = new PathIndex(hasPin ? library.packages() : Set.of());
        for (int i = 0; i < copy.size() && index.stopped == null; i++) {
            Path element = copy.get(i);
            if (!Files.exists(element)) {
                throw new NoSuchFileException(element.toString(), null, "class path element does not exist");
            }
            if (flags[i]) {
                for (Entry entry : library.entries()) {
                    index.add(new Entry(element, entry.relative(), true, entry.module(), entry.magic()));
                }
            } else if (Files.isDirectory(element)) {
                index.directory(element, false);
            } else {
                index.archive(element, false);
            }
        }
        Set<String> names = new TreeSet<>(MethodIds::compareUtf8);
        index.first.forEach((name, entry) -> {
            if (!entry.platform() && !entry.module()) {
                names.add(name);
            }
        });
        index.classes = Collections.unmodifiableSet(names);
        return index;
    }

    /** Failure to compare an element with the pin is not a match; its inspection reports I/O in parsed element order. */
    private static byte[] pinBytes(Path element, long pinSize) {
        try {
            if (Files.isRegularFile(element) && Files.size(element) == pinSize) {
                return Files.readAllBytes(element);
            }
        } catch (IOException e) {
            // Do not let this preliminary comparison overtake an earlier element's stop.
        }
        return null;
    }

    /** The pinned jar's check, made once: it stops the run as any element does (the install's jar never does). */
    private static synchronized Pin pin(Path path) throws IOException {
        if (pin == null) {
            byte[] bytes = Files.readAllBytes(path);
            PathIndex check = new PathIndex(Set.of());
            check.archive(path, true);
            if (check.stopped != null) {
                throw World.carry(check.stopped);
            }
            if (!Arrays.equals(bytes, Files.readAllBytes(path))) {
                throw new IOException("the pinned Kotlin standard library changed while it was read: " + path);
            }
            Set<String> packages = new HashSet<>();
            for (Entry entry : check.entries) {
                // CP1 leaves no versioned class file but a module descriptor, so these are the root class entries.
                if (entry.magic() && !entry.module()) {
                    packages.add(packageName(entry.relative()));
                }
            }
            pin = new Pin(bytes, List.copyOf(check.entries), Set.copyOf(packages));
        }
        return pin;
    }

    private void directory(Path element, boolean platform) throws IOException {
        record WalkEntry(String relative, Path file, IOException failure) {}
        List<WalkEntry> paths = new ArrayList<>();
        Files.walkFileTree(element, Set.of(FileVisitOption.FOLLOW_LINKS), Integer.MAX_VALUE, new SimpleFileVisitor<>() {
            @Override public FileVisitResult visitFile(Path file, BasicFileAttributes attributes) {
                String name = relative(element, file);
                if (attributes.isRegularFile() && candidate(name)) {
                    paths.add(new WalkEntry(name, file, null));
                }
                return FileVisitResult.CONTINUE;
            }

            @Override public FileVisitResult visitFileFailed(Path file, IOException failure) {
                // A failed path precedes everything beneath it, but not siblings that sort before its trailing slash.
                String name = relative(element, file);
                paths.add(new WalkEntry(name.isEmpty() ? name : name + "/", file, failure));
                return FileVisitResult.CONTINUE;
            }

            @Override public FileVisitResult postVisitDirectory(Path dir, IOException failure) {
                if (failure != null) {
                    String name = relative(element, dir);
                    paths.add(new WalkEntry(name.isEmpty() ? name : name + "/", dir, failure));
                }
                return FileVisitResult.CONTINUE;
            }
        });
        // Retain every visit even when distinct filesystem paths have the same decoded spelling.
        paths.sort((a, b) -> MethodIds.compareUtf8(a.relative(), b.relative()));
        for (WalkEntry entry : paths) {
            if (entry.failure() != null) {
                throw entry.failure();
            }
            inspect(element, entry.relative(), Files.readAllBytes(entry.file()), platform);
            if (stopped != null) {
                return;
            }
        }
    }

    private void archive(Path element, boolean platform) throws IOException {
        try (JarFile jar = new JarFile(element.toFile(), false)) {
            // CP3 precedes even parsing a malformed manifest. Resources and directories count too.
            Map<String, ZipEntry> names = new TreeMap<>(MethodIds::compareUtf8);
            Set<String> duplicates = new TreeSet<>(MethodIds::compareUtf8);
            var all = jar.entries();
            while (all.hasMoreElements()) {
                ZipEntry entry = all.nextElement();
                if (names.putIfAbsent(entry.getName(), entry) != null) {
                    duplicates.add(entry.getName());
                }
            }
            if (!duplicates.isEmpty()) {
                stopped = stop("CP3", element, duplicates.iterator().next(), "duplicate zip entry");
                return;
            }
            var manifest = jar.getManifest();
            if (manifest != null && manifest.getMainAttributes().containsKey(Attributes.Name.CLASS_PATH)) {
                String manifestEntries = String.join(", ", names.keySet().stream()
                        .filter(name -> name.equalsIgnoreCase(JarFile.MANIFEST_NAME)).toList());
                stopped = stop("CP2", element, manifestEntries, "manifest main attributes contain Class-Path");
                return;
            }
            for (ZipEntry entry : names.values()) {
                if (!entry.isDirectory() && candidate(entry.getName())) {
                    try (var in = jar.getInputStream(entry)) {
                        inspect(element, entry.getName(), in.readAllBytes(), platform);
                    }
                    if (stopped != null) {
                        return;
                    }
                }
            }
        } catch (IOException e) {
            throw new IOException("the class path element cannot be read: " + element + ": " + e.getMessage(), e);
        }
    }

    /**
     * Read through the shared reader (CF1 to CF6), then CP1, CP4 and P2k, in that order, losing hits included: the first failure
     * stops. A refusal of the shared reader is CF3's: it is the same for every reader of these bytes, so {@link #find} answers this
     * class file when it is the first of its name, and a reader's own read refuses it under the reader's name for it (an entry's id
     * for an entry's class), as when the lifter alone read it. A VM error is the tool's, as J4 has it on the analysis thread.
     */
    private void inspect(Path element, String relative, byte[] bytes, boolean platform) {
        boolean magic = magic(bytes);
        boolean module = false;
        if (magic) {
            String what = relative.endsWith(".class") ? binaryName(relative) : relative;
            String name;
            try {
                ClassReader reader;
                try {
                    reader = ClassFiles.reader(what, bytes);
                } catch (LiftFailure failure) {
                    stopped = failure;
                    if (relative.endsWith(".class") && !first.containsKey(what)) {
                        unreadable = new Entry(element, relative, platform, false, true);
                    }
                    return;
                }
                name = reader.getClassName();
                module = reader.readUnsignedShort(6) >= Opcodes.V9 && (reader.getAccess() & Opcodes.ACC_MODULE) != 0;
            } catch (RuntimeException e) {
                stopped = LiftFailure.internal(what, "the class file cannot be read: " + e.getMessage(), e);
                return;
            } catch (VirtualMachineError e) {
                stopped = LiftFailure.internal(what, "internal error: " + e, e);
                return;
            }
            if (name == null) {
                stopped = new LiftFailure(what, "the class file cannot be read: this_class names no class");
            } else if (!module && relative.startsWith("META-INF/versions/")) {
                stopped = stop("CP1", element, relative, "versioned class file");
            } else if (!module && (!classPath(relative) || !name.equals(relative.substring(0, relative.length() - 6)))) {
                stopped = stop("CP4", element, relative, "class file says " + name + ", not its path name");
            } else if (!platform && packages.contains(packageName(relative))) {
                stopped = stop("P2k", element, relative, "class file in a package of the pinned Kotlin standard library");
            }
            if (stopped != null) {
                return;
            }
        }
        // A file without the magic is no class file (no P2k); as an analysed name it keeps CF3's failure when it is read.
        if (relative.endsWith(".class")) {
            add(new Entry(element, relative, platform, module, magic));
        }
    }

    private void add(Entry entry) {
        entries.add(entry);
        // Descriptors and non-magic files may have paths no binary name is looked up at. They claim no class name.
        if (classPath(entry.relative())) {
            first.putIfAbsent(binaryName(entry.relative()), entry);
        }
    }

    /** {@code p.A} for {@code p/A.class}. */
    private static String binaryName(String relative) {
        return relative.substring(0, relative.length() - 6).replace('/', '.');
    }

    static boolean magic(byte[] bytes) {
        return bytes.length >= 4 && bytes[0] == (byte) 0xca && bytes[1] == (byte) 0xfe
                && bytes[2] == (byte) 0xba && bytes[3] == (byte) 0xbe;
    }

    private static boolean candidate(String name) {
        return name.length() >= 6 && name.regionMatches(true, name.length() - 6, ".class", 0, 6);
    }

    private static boolean classPath(String relative) {
        if (!relative.endsWith(".class")) {
            return false;
        }
        String name = relative.substring(0, relative.length() - 6);
        for (String part : name.split("/", -1)) {
            if (part.isEmpty() || part.indexOf('.') >= 0 || part.indexOf(';') >= 0 || part.indexOf('[') >= 0) {
                return false;
            }
        }
        return true;
    }

    private static String relative(Path root, Path file) {
        return root.relativize(file).toString().replace(root.getFileSystem().getSeparator(), "/");
    }

    static String packageName(String relative) {
        int slash = relative.lastIndexOf('/');
        return slash < 0 ? "" : relative.substring(0, slash);
    }

    /** A CP or P2k stop: the run's tool failure, naming the element and the entry (2.6, "Stops and their order"; CF3's form). */
    private static LiftFailure stop(String rule, Path element, String entry, String detail) {
        return new LiftFailure("class path", rule + ": " + element + "!/" + entry + ": " + detail);
    }

    /**
     * P2k (and CP1, CP4) over classes held in memory, in a chain with the pinned jar: the first stop or read failure, in L18's
     * carriers ({@link World#carry}). P2k asks nothing of a chain without the pinned jar.
     */
    static void checkMemory(Map<String, byte[]> classes, Set<String> packages) throws IOException {
        if (packages.isEmpty()) {
            return;
        }
        PathIndex check = new PathIndex(packages);
        List<String> paths = new ArrayList<>();
        Map<String, byte[]> byPath = new HashMap<>();
        classes.forEach((name, bytes) -> {
            String path = name.replace('.', '/') + ".class";
            paths.add(path);
            byPath.put(path, bytes);
        });
        paths.sort(MethodIds::compareUtf8);
        for (String path : paths) {
            check.inspect(MEMORY, path, byPath.get(path), false);
            if (check.stopped != null) {
                throw World.carry(check.stopped);
            }
        }
    }

    private void raise() throws IOException {
        if (stopped != null) {
            throw World.carry(stopped);
        }
    }

    @Override public Set<String> libraryPackages() { return packages; }

    @Override public void checkPackages(Set<String> trusted) throws IOException {
        if (stopped != null) {
            return;   // every lookup raises the stop
        }
        for (Entry entry : entries) {
            if (entry.magic() && !entry.platform() && trusted.contains(packageName(entry.relative()))) {
                throw World.carry(stop("P2k", entry.element(), entry.relative(), "class file in a package of the pinned Kotlin standard library"));
            }
        }
    }

    @Override public Set<String> classes() throws IOException {
        raise();
        return classes;
    }

    @Override public boolean platform(String binaryName) {
        if (stopped != null) {
            return false;
        }
        Entry entry = first.get(binaryName);
        return entry != null && entry.platform();
    }

    @Override public Optional<byte[]> find(String binaryName) throws IOException {
        Entry entry = first.get(binaryName);
        if (stopped != null) {
            if (unreadable == null || !binaryName.equals(binaryName(unreadable.relative()))) {
                throw World.carry(stopped);
            }
            entry = unreadable;
        }
        if (entry == null) {
            return Optional.empty();
        }
        if (Files.isDirectory(entry.element())) {
            return Optional.of(Files.readAllBytes(entry.element().resolve(entry.relative())));
        }
        try (ZipFile jar = new ZipFile(entry.element().toFile())) {
            ZipEntry file = jar.getEntry(entry.relative());
            if (file == null || file.isDirectory()) {
                throw new IOException("an indexed class file cannot be read: " + entry.element() + "!/" + entry.relative());
            }
            try (var in = jar.getInputStream(file)) {
                return Optional.of(in.readAllBytes());
            }
        }
    }
}
