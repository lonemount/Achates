package achates.cli;

import achates.diff.Fingerprints;
import achates.verify.CacheKey;
import achates.verify.MemoCache;
import java.io.ByteArrayInputStream;
import java.io.ByteArrayOutputStream;
import java.io.DataInputStream;
import java.io.DataOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.UncheckedIOException;
import java.net.URISyntaxException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.HexFormat;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import java.util.Set;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.atomic.AtomicInteger;
import java.util.stream.Stream;
import java.util.zip.GZIPInputStream;
import java.util.zip.GZIPOutputStream;
import java.util.zip.ZipEntry;
import java.util.zip.ZipFile;

/**
 * The kept extraction of a unit (PLAN section 10.3): the IR document, the manifest and the Lean modules that the lifter, the structurer, the checker and the
 * emitter make of the class files of one fixture under one compiler, or of one chunk of generated programs. {@code achates fixtures golden}, {@code diff}
 * and {@code evidence} read what is kept instead of making it again; the result is the bytes that a fresh run would write, so nothing downstream can tell.
 *
 * <p>An entry is kept under the hash of everything the extraction reads, and nothing else:
 * <ul>
 *   <li>the class path: every file of each directory, and the bytes of each jar (the Kotlin standard library, which the lifter reads);
 *   <li>the entries asked for, in order, and the compiler the classes are said to come from;
 *   <li>the code ({@link #identity}): the jars or class directories of the IR module, the lifter, the structurer, the checker and the emitter, of ASM and of
 *       the JSON library the IR reader is built on, by the content of their entries (never a file's own bytes, which hold the time a build ran); the
 *       classes of this module that decide what is extracted ({@link #OWN_CLASSES}); and the JDK, whose verifier the lifter runs.
 * </ul>
 * Code that none of them reads, the comparison or the keys of the differential among it, is not in the key, so a change to it keeps what was kept. A key
 * that cannot be computed is a miss and nothing is stored under it. A mutation harness run ({@link Rewrites#active}) keeps and reads nothing.
 */
final class ExtractionMemo {
    static final String KIND = "extraction/1";

    /**
     * The classes whose code source (a jar or a class directory) the extraction reads: by their names, so that a library the CLI does not compile against
     * (ASM's tree, analysis and util jars) is found as the lifter finds it. Each location is hashed whole.
     */
    static final List<String> CODE_ANCHORS = List.of(
            "achates.ir.IrReader",
            "achates.lift.Lifter",
            "achates.kotlin.MetadataFacts",
            "kotlin.metadata.jvm.KotlinClassMetadata",
            "kotlin.Metadata",
            "achates.structure.Structurer",
            "achates.own.OwnChecker",
            "achates.emit.LeanEmitter",
            "achates.fixture.DocumentFixture",
            "org.objectweb.asm.ClassReader",
            "org.objectweb.asm.tree.ClassNode",
            "org.objectweb.asm.tree.analysis.Analyzer",
            "org.objectweb.asm.util.Printer",
            "com.fasterxml.jackson.core.JsonParser");

    /** The classes of this module that make or compare what is extracted (with their nested classes): changing any of them keeps nothing. */
    static final List<Class<?>> OWN_CLASSES = List.of(GoldenIr.class, Lifting.class, PackagePlan.class, DocumentDerivation.class, ExtractionMemo.class, NodeFailures.class, DocumentInput.class);

    private static volatile String identity;
    private static final Map<Path, String> JAR_HASHES = new ConcurrentHashMap<>();

    private final MemoCache cache;
    private final String code;
    private final String jdk;
    private final AtomicInteger hits = new AtomicInteger();
    private final AtomicInteger misses = new AtomicInteger();

    /** The memo of {@code store}, or {@code null} when nothing is kept: no store, a mutation run, or a code identity that cannot be computed. */
    static ExtractionMemo of(MemoCache store, Rewrites rewrites) {
        if (store == null || rewrites.active()) {
            return null;
        }
        try {
            return new ExtractionMemo(store, identity());
        } catch (achates.verify.JdkImage.Failure failure) {
            throw failure;
        } catch (IOException | RuntimeException | ClassNotFoundException | URISyntaxException e) {
            return null;
        }
    }

    /** A memo under {@code store}/extract for the code identity {@code code} (a test says another identity: what changed code does). */
    ExtractionMemo(MemoCache store, String code) {
        this(store, code, Fingerprints.jdkIdentity());
    }

    /** Fixed-code boundary for each extraction key's image identity. */
    ExtractionMemo(MemoCache store, String code, String jdk) {
        this.cache = new MemoCache(store.root().resolve("extract"));
        this.code = code;
        this.jdk = jdk;
    }

    int hits() {
        return hits.get();
    }

    int misses() {
        return misses.get();
    }

    // ---- the key ----------------------------------------------------------------------------------------------------------------

    /**
     * The key of the extraction of the {@code entries} (method ids, in order) from a class path with the content hash {@code classPathHash} ({@link
     * #classPathHash}: a caller with many units over one class path hashes it once), as {@code mode} ({@code fixture} and {@code generated-closure}: with their closure; {@code generated}: without),
     * for the compiler named {@code compiler}.
     */
    CacheKey unitKey(String mode, String compiler, String classPathHash, List<String> entries) {
        return new CacheKey()
                .string("kind", KIND)
                .string("code", code)
                .string("jdk", jdk)
                .string("what", "unit/" + mode)
                .string("compiler", compiler)
                .string("classpath", classPathHash)
                .string("entries", Fingerprints.hashOf(entries));
    }

    /** The key of the pack made of the documents with the SHA-256 {@code documents}, in order (the merged emission of {@link PackagePlan}). */
    CacheKey packKey(List<String> documents) {
        return new CacheKey().string("kind", KIND).string("code", code).string("jdk", jdk).string("what", "pack").string("documents", Fingerprints.hashOf(documents));
    }

    // ---- the code ---------------------------------------------------------------------------------------------------------------

    /** The identity of what the extraction runs on: see the class comment. Computed once for the process. */
    static String identity() throws IOException, ClassNotFoundException, URISyntaxException {
        String known = identity;
        if (known == null) {
            known = identity(codeLocations(), Fingerprints.jdkIdentity());
            identity = known;
        }
        return known;
    }

    /** The identity of the code in {@code locations} (and of this module's {@link #OWN_CLASSES}) run by the JDK that {@code jdk} names. */
    static String identity(List<Path> locations, String jdk) throws IOException {
        MessageDigest md = sha256();
        md.update(codeHash(locations).getBytes(StandardCharsets.UTF_8));
        for (Class<?> c : OWN_CLASSES) {
            md.update(nestHash(c).getBytes(StandardCharsets.UTF_8));
        }
        md.update(jdk.getBytes(StandardCharsets.UTF_8));
        return HexFormat.of().formatHex(md.digest());
    }

    /** The jars and class directories that {@link #CODE_ANCHORS} were loaded from, each once, in the order of the anchors. */
    static List<Path> codeLocations() throws ClassNotFoundException, URISyntaxException {
        Set<Path> locations = new LinkedHashSet<>();
        for (String name : CODE_ANCHORS) {
            Class<?> c = Class.forName(name, false, ExtractionMemo.class.getClassLoader());
            locations.add(Path.of(c.getProtectionDomain().getCodeSource().getLocation().toURI()).toAbsolutePath().normalize());
        }
        return List.copyOf(locations);
    }

    /**
     * The hash of the content of {@code locations}: for a class directory each file's name and bytes, for a jar each entry's name and uncompressed bytes (not the
     * bytes of the jar file, which hold the time each entry was written and so change with every build of the same sources).
     */
    static String codeHash(List<Path> locations) throws IOException {
        MessageDigest md = sha256();
        for (Path location : locations) {
            md.update(contentHash(location).getBytes(StandardCharsets.UTF_8));
            md.update((byte) 0);
        }
        return HexFormat.of().formatHex(md.digest());
    }

    /** The hash of the bytes of {@code c} and of every class nested in it (the lambdas are in the bytes of the class that has them). */
    static String nestHash(Class<?> c) throws IOException {
        MessageDigest md = sha256();
        List<Class<?>> nest = new ArrayList<>(List.of(c.getNestMembers()));
        nest.sort(Comparator.comparing(Class::getName));
        for (Class<?> member : nest) {
            md.update(member.getName().getBytes(StandardCharsets.UTF_8));
            md.update((byte) 0);
            try (InputStream in = member.getResourceAsStream("/" + member.getName().replace('.', '/') + ".class")) {
                if (in == null) {
                    throw new IOException("no class file for " + member.getName());
                }
                md.update(in.readAllBytes());
            }
            md.update((byte) 0);
        }
        return HexFormat.of().formatHex(md.digest());
    }

    /** What a class path says: each element's content, in order. */
    static String classPathHash(List<Path> classPath) throws IOException {
        MessageDigest md = sha256();
        for (Path element : classPath) {
            md.update(Files.isDirectory(element) ? contentHash(element).getBytes(StandardCharsets.UTF_8) : jarFileHash(element).getBytes(StandardCharsets.UTF_8));
            md.update((byte) 0);
        }
        return HexFormat.of().formatHex(md.digest());
    }

    private static String jarFileHash(Path file) throws IOException {
        Path key = file.toAbsolutePath().normalize();
        String known = JAR_HASHES.get(key);
        if (known == null) {
            known = HexFormat.of().formatHex(sha256().digest(Files.readAllBytes(key)));
            JAR_HASHES.put(key, known);
        }
        return known;
    }

    private static String contentHash(Path location) throws IOException {
        MessageDigest md = sha256();
        if (Files.isDirectory(location)) {
            List<Path> files;
            try (Stream<Path> s = Files.walk(location)) {
                files = s.filter(Files::isRegularFile).sorted().toList();
            }
            for (Path f : files) {
                add(md, location.relativize(f).toString().replace('\\', '/'), Files.readAllBytes(f));
            }
        } else {
            try (ZipFile zip = new ZipFile(location.toFile())) {
                List<? extends ZipEntry> entries =
                        Collections.list(zip.entries()).stream().filter(e -> !e.isDirectory()).sorted(Comparator.comparing(ZipEntry::getName)).toList();
                for (ZipEntry e : entries) {
                    try (InputStream in = zip.getInputStream(e)) {
                        add(md, e.getName(), in.readAllBytes());
                    }
                }
            }
        }
        return HexFormat.of().formatHex(md.digest());
    }

    private static void add(MessageDigest md, String name, byte[] bytes) {
        byte[] n = name.getBytes(StandardCharsets.UTF_8);
        md.update((n.length + ":").getBytes(StandardCharsets.UTF_8));
        md.update(n);
        md.update((bytes.length + ":").getBytes(StandardCharsets.UTF_8));
        md.update(bytes);
    }

    private static MessageDigest sha256() {
        try {
            return MessageDigest.getInstance("SHA-256");
        } catch (NoSuchAlgorithmException e) {
            throw new IllegalStateException(e);
        }
    }

    /** The SHA-256 of {@code bytes}, in hex. */
    static String sha256Hex(byte[] bytes) {
        return HexFormat.of().formatHex(sha256().digest(bytes));
    }

    // ---- the entries ------------------------------------------------------------------------------------------------------------

    private static final int MAGIC = 0x41584d32;

    /** The named parts kept under {@code key}, in the order they were written; empty when there is no entry or it cannot be read (a corrupt one is removed). */
    Optional<Map<String, byte[]>> read(CacheKey key) {
        Optional<byte[]> raw;
        try {
            raw = cache.get(key);
        } catch (UncheckedIOException e) {
            raw = Optional.empty();
        }
        if (raw.isPresent()) {
            try (DataInputStream in = new DataInputStream(new GZIPInputStream(new ByteArrayInputStream(raw.get())))) {
                if (in.readInt() != MAGIC) {
                    throw new IOException("not an extraction entry");
                }
                int n = in.readInt();
                Map<String, byte[]> parts = new LinkedHashMap<>();
                for (int i = 0; i < n; i++) {
                    String name = in.readUTF();
                    byte[] bytes = new byte[in.readInt()];
                    in.readFully(bytes);
                    parts.put(name, bytes);
                }
                if (in.read() != -1) {
                    throw new IOException("trailing bytes");
                }
                hits.incrementAndGet();
                return Optional.of(parts);
            } catch (IOException | RuntimeException e) {
                try {
                    Files.deleteIfExists(cache.entry(key));   // a damaged entry would stay a miss for ever, `put` keeps the first one
                } catch (IOException ignored) {
                    // the entry stays; the unit is made again either way
                }
            }
        }
        misses.incrementAndGet();
        return Optional.empty();
    }

    /** Keeps {@code parts} under {@code key} (the first writer wins; a store that cannot be written is no failure of the command). */
    void write(CacheKey key, Map<String, byte[]> parts) {
        ByteArrayOutputStream raw = new ByteArrayOutputStream();
        try (DataOutputStream out = new DataOutputStream(new GZIPOutputStream(raw) {
            {
                def.setLevel(1);
            }
        })) {
            out.writeInt(MAGIC);
            out.writeInt(parts.size());
            for (Map.Entry<String, byte[]> p : parts.entrySet()) {
                out.writeUTF(p.getKey());
                out.writeInt(p.getValue().length);
                out.write(p.getValue());
            }
        } catch (IOException e) {
            throw new UncheckedIOException(e);
        }
        try {
            cache.put(key, raw.toByteArray());
        } catch (UncheckedIOException e) {
            // nothing is kept: the next run makes it again
        }
    }
}
