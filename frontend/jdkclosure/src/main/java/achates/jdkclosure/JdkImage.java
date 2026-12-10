package achates.jdkclosure;

import java.io.IOException;
import java.net.URI;
import java.nio.file.FileSystems;
import java.nio.file.Files;
import java.nio.file.Path;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.util.HashMap;
import java.util.HexFormat;
import java.util.List;
import java.util.Map;
import java.util.TreeMap;
import org.objectweb.asm.ClassReader;
import org.objectweb.asm.Opcodes;
import org.objectweb.asm.tree.ClassNode;
import org.objectweb.asm.tree.MethodNode;

/**
 * Reads image classes as bytes; jar classes used by G are also linked, never initialized. A name that the image holds in a module outside
 * the boot layer while the jar holds it too is not read at all (the JVM would run the jar's class): {@link #header} stops.
 */
public final class JdkImage {
    record Header(String name, String parent, List<String> interfaces, int access,
                  Map<String, Integer> methods, String nestHost, List<String> nestMembers, String module) {}
    private final Map<String, ClassNode> classes = new HashMap<>();
    private final Map<String, Header> headers = new HashMap<>();
    private final boolean synthetic;
    private final String hash;
    private KotlinJar kotlin;

    public JdkImage() throws IOException {
        synthetic = false;
        MessageDigest digest;
        try { digest = MessageDigest.getInstance("SHA-256"); }
        catch (NoSuchAlgorithmException e) { throw new IllegalStateException(e); }
        // Hash the same whole image bytes as the gate key, even though the reader is lazy.
        try (var input = Files.newInputStream(Path.of(System.getProperty("java.home"), "lib", "modules"))) {
            byte[] buffer = new byte[65536];
            int count;
            while ((count = input.read(buffer)) != -1) digest.update(buffer, 0, count);
        }
        hash = HexFormat.of().formatHex(digest.digest());
    }

    public static JdkImage withKotlin(Path kotlinJar) throws IOException {
        JdkImage image = new JdkImage();
        image.kotlin = new KotlinJar(kotlinJar);
        return image;
    }

    // Module tests only: another jar over the image that {@code same} hashed (the hash is of lib/modules, which the jar does not touch).
    static JdkImage withKotlin(Path kotlinJar, JdkImage same) throws IOException {
        JdkImage image = new JdkImage(same.hash);
        image.kotlin = new KotlinJar(kotlinJar);
        return image;
    }

    private JdkImage(String hash) {
        synthetic = false;
        this.hash = hash;
    }

    KotlinJar kotlin() { return kotlin; }

    public String kotlinVersion() { return kotlin == null ? null : kotlin.version; }

    ClassNode node(String name) throws IOException {
        header(name);
        return classes.get(name);
    }

    boolean isJarClass(String name) throws IOException { return header(name).module().equals("kotlin-stdlib"); }

    // Module tests and independent reviewer tools only; the CLI always uses jrt:/.
    JdkImage(Map<String, ClassNode> image) {
        synthetic = true;
        hash = "synthetic-test-image";
        classes.putAll(image);
    }

    public String hash() { return hash; }

    Header header(String name) throws IOException {
        Header known = headers.get(name);
        if (known != null) return known;
        ClassNode node = classes.get(name);
        String module = "synthetic";
        if (node == null && !synthetic) {
            var jrt = FileSystems.getFileSystem(URI.create("jrt:/"));
            int slash = name.lastIndexOf('/');
            if (slash < 0) throw new IOException("class absent from jrt: " + name);
            Path packages = jrt.getPath("/packages", name.substring(0, slash).replace('/', '.'));
            if (Files.isDirectory(packages)) {
                try (var entries = Files.list(packages)) {
                    for (Path entry : entries.sorted().toList()) {
                        Path path = jrt.getPath("/modules", entry.getFileName().toString(), name + ".class");
                        if (!Files.isRegularFile(path)) continue;
                        if (node != null) throw new IOException("duplicate jrt class: " + name);
                        node = new ClassNode();
                        new ClassReader(Files.readAllBytes(path)).accept(node, ClassReader.SKIP_DEBUG | ClassReader.SKIP_FRAMES);
                        module = entry.getFileName().toString();
                    }
                }
            }
        }
        if (node != null && kotlin != null && kotlin.classes.containsKey(name) && JarLinker.allowsJarClass(name)) {
            // F1 (M6-T2d-f1): the image holds the name in a module that the program's boot layer leaves out (the image has more modules
            // than a class-path run resolves), and the jar holds it too. Outside java/ and that layer's packages the pinned JVM's
            // application loader reads the jar's class, as the lifter's function does, so reading the image's here would put the jar's
            // constructor, initializer and callees out of the reach without a word. The stop is N10's rule: the render ends. The layer
            // is ProgramBootLayer's (F2): the image's default, never the renderer JVM's own, which module options change.
            throw new IOException("jar class that the image's module " + module + " (outside the boot layer) also holds: " + name);
        }
        if (node == null && kotlin != null) {
            if (!JarLinker.allowsJarClass(name)) {
                throw new IOException("class absent from its image package; jar fallback forbidden: " + name);
            }
            node = kotlin.classes.get(name);
            module = "kotlin-stdlib";
        }
        if (node == null) throw new IOException("class absent from jrt and Kotlin jar: " + name);
        Map<String, Integer> methods = new TreeMap<>();
        node.methods.forEach(m -> methods.put(m.name + m.desc, m.access));
        // JVMS 4.7: nest attributes are ignored before class-file version 55.0.
        boolean nests = (node.version & 0xffff) >= 55;
        Header h = new Header(node.name, node.superName, List.copyOf(node.interfaces), node.access,
                Map.copyOf(methods), nests ? node.nestHostClass : null,
                !nests || node.nestMembers == null ? List.of() : List.copyOf(node.nestMembers), module);
        classes.put(name, node);
        headers.put(name, h);
        return h;
    }

    MethodNode method(MethodId id) throws IOException {
        header(id.owner());
        for (MethodNode m : classes.get(id.owner()).methods) {
            if ((m.name + m.desc).equals(id.signature())) return m;
        }
        throw new IOException("method absent from jrt: " + id);
    }

    static boolean isInterface(Header h) { return (h.access & Opcodes.ACC_INTERFACE) != 0; }

    void linkJarClass(String name) throws IOException {
        if (!synthetic && kotlin != null && isJarClass(name)) kotlin.link(name);
    }

    /** Ends the child JVM in which the jar's classes were linked (F4), if one was started; stops when it ended abnormally. */
    void endLinks() throws IOException {
        if (!synthetic && kotlin != null) kotlin.endLinks();
    }
}
