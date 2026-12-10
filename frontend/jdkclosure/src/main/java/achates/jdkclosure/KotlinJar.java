package achates.jdkclosure;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.util.HexFormat;
import java.util.Map;
import java.util.Set;
import java.util.TreeMap;
import java.util.TreeSet;
import java.util.jar.JarFile;
import org.objectweb.asm.ClassReader;
import org.objectweb.asm.Opcodes;
import org.objectweb.asm.tree.ClassNode;

/** Root entries, as CP1–CP4 leave them. Versioned entries are reported, never selected. */
final class KotlinJar {
    final Map<String, ClassNode> classes = new TreeMap<>();
    /** The root entries' bytes, by internal name: the same bytes that were hashed and parsed. */
    final Map<String, byte[]> bytes = new TreeMap<>();
    final Set<String> facts = new TreeSet<>();
    final String version;
    private final LinkProcess linker;

    KotlinJar(Path path) throws IOException {
        byte[] jarBytes = Files.readAllBytes(path);
        try {
            facts.add("kotlin-sha256 " + HexFormat.of().formatHex(MessageDigest.getInstance("SHA-256").digest(jarBytes)));
        } catch (NoSuchAlgorithmException e) { throw new IllegalStateException(e); }
        // Parse the bytes just hashed, even if the original path changes while rendering.
        Path snapshot = Files.createTempFile("achates-closure-", ".jar");
        try {
            Files.write(snapshot, jarBytes);
            try (JarFile jar = new JarFile(snapshot.toFile(), false)) {
                var manifest = jar.getManifest();
                version = manifest == null ? null : manifest.getMainAttributes().getValue("Implementation-Version");
                for (String key : new String[]{"Class-Path", "Multi-Release", "Implementation-Version"}) {
                    String value = manifest == null ? null : manifest.getMainAttributes().getValue(key);
                    facts.add("kotlin-manifest " + key + " " + (value == null ? "absent" : "present " + quoted(value)));
                }
                Set<String> names = new TreeSet<>();
                Set<String> packages = new TreeSet<>();
                int versioned = 0, duplicate = 0, wrongName = 0;
                var entries = jar.entries();
                while (entries.hasMoreElements()) {
                    var entry = entries.nextElement();
                    String name = entry.getName();
                    if (!names.add(name)) { facts.add("kotlin-duplicate " + quoted(name)); duplicate++; }
                    if (entry.isDirectory() || !name.endsWith(".class")) continue;
                    byte[] raw;
                    try (var input = jar.getInputStream(entry)) { raw = input.readAllBytes(); }
                    if (raw.length < 4 || raw[0] != (byte) 0xca || raw[1] != (byte) 0xfe
                            || raw[2] != (byte) 0xba || raw[3] != (byte) 0xbe) continue;
                    ClassNode node = new ClassNode();
                    try { new ClassReader(raw).accept(node, ClassReader.SKIP_DEBUG | ClassReader.SKIP_FRAMES); }
                    catch (RuntimeException e) { throw new IOException("unreadable class entry: " + name, e); }
                    boolean descriptor = (node.access & Opcodes.ACC_MODULE) != 0 && (node.version & 0xffff) >= Opcodes.V9;
                    if (name.startsWith("META-INF/versions/")) {
                        facts.add("kotlin-versioned " + quoted(name) + " " + (descriptor ? "module-descriptor" : "class " + node.name));
                        versioned++;
                        continue;
                    }
                    String expected = name.substring(0, name.length() - 6);
                    int slash = expected.lastIndexOf('/');
                    packages.add(slash < 0 ? "<default>" : expected.substring(0, slash));
                    if (descriptor) continue;
                    if (!expected.equals(node.name)) {
                        facts.add("kotlin-wrong-name " + quoted(name) + " declares " + quoted(node.name));
                        wrongName++;
                    }
                    if (classes.putIfAbsent(expected, node) != null) throw new IOException("duplicate Kotlin class: " + expected);
                    bytes.put(expected, raw);
                }
                packages.forEach(p -> facts.add("kotlin-package " + p));
                facts.add("kotlin-jar-counts classes=" + classes.size() + " packages=" + packages.size()
                        + " versioned=" + versioned + " duplicate-names=" + duplicate + " wrong-names=" + wrongName);
                if (duplicate != 0 || wrongName != 0) throw new IOException("Kotlin jar violates CP3/CP4; duplicate-names="
                        + duplicate + " wrong-names=" + wrongName);
            }
        } finally { Files.deleteIfExists(snapshot); }
        // The link of these bytes runs in a child JVM of the program's run's form (F4), never in this one.
        linker = new LinkProcess(bytes);
    }

    void link(String name) throws IOException { linker.link(name); }

    /** Ends the child JVM of the links, if one was started; stops when it ended abnormally. */
    void endLinks() throws IOException { linker.close(); }

    LinkProcess linkProcess() { return linker; }

    static String quoted(String value) {
        StringBuilder out = new StringBuilder("\"");
        value.codePoints().forEach(c -> {
            if (c == '"' || c == '\\') out.append('\\').appendCodePoint(c);
            else if (Character.isISOControl(c) || c == 0x2028 || c == 0x2029) out.append(String.format(java.util.Locale.ROOT, "\\u%04x", c));
            else out.appendCodePoint(c);
        });
        return out.append('"').toString();
    }
}
