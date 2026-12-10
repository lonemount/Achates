package review;

import java.io.IOException;
import java.io.InputStream;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.Deque;
import java.util.HashMap;
import java.util.HashSet;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.TreeMap;
import java.util.TreeSet;
import java.util.stream.Stream;
import java.util.zip.ZipEntry;
import java.util.zip.ZipFile;
import org.objectweb.asm.ClassReader;
import org.objectweb.asm.Opcodes;
import org.objectweb.asm.tree.ClassNode;
import org.objectweb.asm.tree.FieldNode;

/**
 * The reviewer's second reading of {@code docs/ir-spec.md} 2.6 for M4-T2a, from the text alone (no product class is used): the analysed
 * classes of a run's class path, which of them can be written, the object classes, and the class set of a document (rules 1 to 4 and the
 * first bullet of "A class that cannot be written").
 *
 * <ul>
 *   <li><em>The class path</em> is a list of directories and jars, searched in order: a class is the first element's file at
 *       {@code p/A.class} (a JVM class path; {@code ClassLoader} semantics). Every {@code *.class} file of every element counts, under its
 *       path's name, except a file that declares a module ({@code ACC_MODULE}, JVMS 4.1: {@code module-info.class}, at the root or at
 *       {@code META-INF/versions/9/}; 2.6: "it declares a module and no class"; since round 2 by what the file declares, not by its name: a
 *       file {@code p/module-info.class} or {@code module-info.class} that declares a class, as kotlinc writes for {@code class `module-info`},
 *       is a class file of the path that the JVM's loader loads; since round 3 only at version 53.0 or above, where the flag is a module's:
 *       below it the pinned JDK ignores the bit and loads the class) and the versioned entries of a multi-release jar ({@code docs/scan.md} section 2: a multi-release jar is read as its root entries only, "as the lifter reads it":
 *       the entries under {@code META-INF/versions/} of a jar whose manifest says {@code Multi-Release: true}, which the JDK reads as such;
 *       another file under {@code META-INF/} is a root entry, and a jar without that attribute is no multi-release jar: the JVM's loader
 *       finds a class whose package is {@code META-INF.versions.9.p} at its entry, as it finds {@code META-INF.x}). Since round 1. Since
 *       M6-T2a's text and M6-T2g's index, a versioned class file stops the run (CP1) whatever the manifest says, as do a manifest's
 *       {@code Class-Path} (CP2), an entry name twice (CP3), a class file not named by its path (CP4) and a class file of another
 *       element in a package of the pinned jar (P2k): {@link #stop} is that reading, and {@link #stopped} says where the index stops.</li>
 *   <li><em>Analysed</em>: a class whose first-hit file is on the class path and that is not a platform class (here: an element flagged as
 *       the pinned Kotlin standard library; the JDK's classes are never read from the path).</li>
 *   <li><em>Can be written</em>: 2.2's rule for the parts of its name, of its superclass's name, of its fields' names and of the class names
 *       in its fields' descriptors (none of U+0000 to U+0020, U+007F, {@code . ; [ / # ( ) < > " \}, no unpaired surrogate, non-empty), and no
 *       two instance fields with one name; then the first bullet: an analysed class that such a class names as its {@code super} cannot be
 *       written either, and so on up.</li>
 *   <li><em>Throwable</em>: {@code java.lang.Throwable} among the superclasses (the JDK's from the first platform class on).</li>
 *   <li><em>Object class</em>: analysed, can be written, not throwable.</li>
 *   <li><em>The class set</em> of a document: the smallest set of analysed classes that can be written that holds the analysed classes the
 *       document names (rule 1: given), the analysed superclass of each member (rule 2), the object classes that a member's field types name
 *       (rule 3), and each analysed class whose {@code super} is a member that is an object class of kind {@code class} (rule 4).</li>
 * </ul>
 */
final class Index2a {
    /** A class file of the path: its first-hit reading. */
    record Cls(String name, ClassNode node, int root) {}

    final Map<String, Cls> classes = new TreeMap<>();      // internal name -> the first hit
    final Set<String> unwritable = new TreeSet<>();
    final Map<String, List<String>> children = new HashMap<>();
    final List<String> problems = new ArrayList<>();       // files that cannot be parsed, files at another place than their name
    /** M6-T2g: the first stop of 2.6's index ({@link #stop}), or null when the index reads the class path through. */
    String stopped;

    /**
     * M6-T2g's reviewer step, a second reading of 2.6's "The class-path index (CP1 to CP4)", "P2k" and "Stops and their order" (main's
     * text since M6-T2a): the elements in order; for a jar CP3 (every entry name once in the central directory, resources and
     * directories included) before its manifest is read for CP2 ({@code Class-Path} among the main attributes as {@code JarFile} reads
     * them, whatever the value); then the class files in ascending UTF-8 order of their paths: a candidate is a file at a path ending in
     * {@code .class} (any case) that starts with the magic; its header is read (a read failure stops there); a module descriptor
     * ({@code ACC_MODULE} at 53.0 or above) is exempt from the rest; CP1 (no class file beneath {@code META-INF/versions/}), CP4 (the
     * path is a {@code p/A.class} spelling of a binary name and {@code this_class} equals it) and P2k (no class file of another element
     * in a package of the pinned jar, the packages read from the jar's root class entries) in that order. The first failure is the
     * diagnostic: {@code "<rule> <element>!/<entry>"}; null when nothing stops.
     */
    static String stop(List<Path> roots, boolean[] platform) throws IOException {
        Set<String> packages = new TreeSet<>();
        for (int i = 0; i < roots.size(); i++) if (platform != null && platform[i]) packages.addAll(rootPackages(roots.get(i)));
        for (int i = 0; i < roots.size(); i++) {
            Path r = roots.get(i);
            boolean plat = platform != null && platform[i];
            Map<String, byte[]> files = new TreeMap<>(Index2a::utf8Order);
            if (Files.isDirectory(r)) {
                try (Stream<Path> s = Files.walk(r, java.nio.file.FileVisitOption.FOLLOW_LINKS)) {
                    for (Path p : s.filter(Files::isRegularFile).toList()) files.put(r.relativize(p).toString().replace('\\', '/'), Files.readAllBytes(p));
                }
            } else {
                Set<String> seen = new java.util.HashSet<>();
                try (ZipFile z = new ZipFile(r.toFile())) {
                    var es = z.entries();
                    while (es.hasMoreElements()) {
                        ZipEntry e = es.nextElement();
                        if (!seen.add(e.getName())) return "CP3 " + r + "!/" + e.getName();
                        if (!e.isDirectory()) try (InputStream in = z.getInputStream(e)) { files.put(e.getName(), in.readAllBytes()); }
                    }
                }
                try (java.util.jar.JarFile jf = new java.util.jar.JarFile(r.toFile(), false)) {
                    java.util.jar.Manifest mf = jf.getManifest();
                    if (mf != null && mf.getMainAttributes().containsKey(java.util.jar.Attributes.Name.CLASS_PATH)) {
                        return "CP2 " + r + "!/" + files.keySet().stream().filter(n -> n.equalsIgnoreCase(java.util.jar.JarFile.MANIFEST_NAME)).collect(java.util.stream.Collectors.joining(", "));
                    }
                }
            }
            for (var f : files.entrySet()) {
                String rel = f.getKey();
                byte[] b = f.getValue();
                if (rel.length() < 6 || !rel.regionMatches(true, rel.length() - 6, ".class", 0, 6)) continue;
                if (b.length < 4 || (b[0] & 0xff) != 0xca || (b[1] & 0xff) != 0xfe || (b[2] & 0xff) != 0xba || (b[3] & 0xff) != 0xbe) continue;   // no class file: CF3's own rule
                String name;
                boolean module;
                try {
                    ClassReader cr = new ClassReader(b);
                    name = cr.getClassName();
                    module = cr.readUnsignedShort(6) >= Opcodes.V9 && (cr.getAccess() & Opcodes.ACC_MODULE) != 0;
                } catch (RuntimeException e) { return "read " + r + "!/" + rel; }
                if (module) continue;
                if (rel.startsWith("META-INF/versions/")) return "CP1 " + r + "!/" + rel;
                if (!rel.endsWith(".class") || !spelled(rel) || name == null || !name.equals(rel.substring(0, rel.length() - 6))) return "CP4 " + r + "!/" + rel;
                if (!plat && packages.contains(pkg(rel))) return "P2k " + r + "!/" + rel;
            }
        }
        return null;
    }

    /** The packages of a jar's root class entries (P2k: "read from the jar's root class entries ... never a typed list"). */
    static Set<String> rootPackages(Path jar) throws IOException {
        Set<String> out = new TreeSet<>();
        try (ZipFile z = new ZipFile(jar.toFile())) {
            var es = z.entries();
            while (es.hasMoreElements()) {
                ZipEntry e = es.nextElement();
                if (e.isDirectory() || !e.getName().endsWith(".class") || e.getName().startsWith("META-INF/versions/")) continue;
                byte[] b;
                try (InputStream in = z.getInputStream(e)) { b = in.readAllBytes(); }
                if (b.length < 4 || (b[0] & 0xff) != 0xca || (b[1] & 0xff) != 0xfe || (b[2] & 0xff) != 0xba || (b[3] & 0xff) != 0xbe) continue;
                ClassReader cr = new ClassReader(b);
                if (cr.readUnsignedShort(6) >= Opcodes.V9 && (cr.getAccess() & Opcodes.ACC_MODULE) != 0) continue;
                out.add(pkg(e.getName()));
            }
        }
        return out;
    }

    /** A {@code p/A.class} spelling of a binary name: non-empty parts without {@code .}, {@code ;} or {@code [} (JVMS 4.2.1). */
    static boolean spelled(String rel) {
        for (String part : rel.substring(0, rel.length() - 6).split("/", -1)) {
            if (part.isEmpty() || part.indexOf('.') >= 0 || part.indexOf(';') >= 0 || part.indexOf('[') >= 0) return false;
        }
        return true;
    }

    static String pkg(String rel) { int s = rel.lastIndexOf('/'); return s < 0 ? "" : rel.substring(0, s); }

    /** Ascending UTF-8 order of two paths: their UTF-8 bytes compared unsigned. */
    static int utf8Order(String a, String b) {
        return java.util.Arrays.compareUnsigned(a.getBytes(java.nio.charset.StandardCharsets.UTF_8), b.getBytes(java.nio.charset.StandardCharsets.UTF_8));
    }

    /** Reads every class file of {@code roots} ({@code platform[i]}: the element is the pinned standard library, none of its classes analysed). */
    static Index2a of(List<Path> roots, boolean[] platform) throws IOException {
        Index2a ix = new Index2a();
        ix.stopped = stop(roots, platform);
        for (int i = 0; i < roots.size(); i++) {
            if (platform != null && platform[i]) continue;
            Path r = roots.get(i);
            Map<String, byte[]> files = new LinkedHashMap<>();
            boolean multiRelease = false;
            if (Files.isDirectory(r)) {
                try (Stream<Path> s = Files.walk(r, java.nio.file.FileVisitOption.FOLLOW_LINKS)) {
                    for (Path p : s.filter(Files::isRegularFile).toList()) files.put(r.relativize(p).toString().replace('\\', '/'), Files.readAllBytes(p));
                }
            } else {
                try (java.util.jar.JarFile jf = new java.util.jar.JarFile(r.toFile())) {
                    java.util.jar.Manifest mf = jf.getManifest();
                    multiRelease = mf != null && "true".equalsIgnoreCase(mf.getMainAttributes().getValue("Multi-Release"));
                }
                try (ZipFile z = new ZipFile(r.toFile())) {
                    var es = z.entries();
                    while (es.hasMoreElements()) {
                        ZipEntry e = es.nextElement();
                        if (e.isDirectory()) continue;
                        try (InputStream in = z.getInputStream(e)) { files.put(e.getName(), in.readAllBytes()); }
                    }
                }
            }
            for (var f : files.entrySet()) {
                String rel = f.getKey();
                // a multi-release jar's versioned entries are not its root entries (docs/scan.md section 2); every other file, META-INF/x/A.class
                // of a directory or a jar and META-INF/versions/9/A.class of a jar that is not multi-release included, is a class file of the
                // path that the JVM's loader finds at that name
                if (!rel.endsWith(".class") || (multiRelease && rel.startsWith("META-INF/versions/"))) continue;
                String name = rel.substring(0, rel.length() - 6);
                if (ix.classes.containsKey(name) || shadowedByEarlier(roots, platform, i, rel)) continue;   // the first hit wins
                ClassNode cn = new ClassNode();
                try {
                    new ClassReader(f.getValue()).accept(cn, ClassReader.SKIP_CODE);
                } catch (RuntimeException e) {
                    ix.problems.add(rel + ": cannot be parsed (" + e + ")");
                    continue;
                }
                // a module descriptor declares a module and no class (2.6), wherever a build puts it and whatever the file is called: a class
                // file with ACC_MODULE of version 53.0 or above (JVMS 4.1: a module's class file is 53.0 or above; 5.3.5: the JVM derives no
                // class from it). A class called module-info is a class (round 2). Since round 3: below 53.0 the flag is no module's (Java SE 9
                // assigned it); the pinned JDK's HotSpot masks it there, and the JVM's loader makes the class, so the file declares a class.
                if ((cn.access & Opcodes.ACC_MODULE) != 0 && (cn.version & 0xFFFF) >= Opcodes.V9) continue;
                if (!cn.name.equals(name)) { ix.problems.add(rel + ": the class file says it is " + cn.name); continue; }
                ix.classes.put(name, new Cls(name, cn, i));
            }
        }
        for (Cls c : ix.classes.values()) {
            if (!ix.writableItself(c.node())) ix.unwritable.add(c.name());
            if (c.node().superName != null) ix.children.computeIfAbsent(c.node().superName, k -> new ArrayList<>()).add(c.name());
        }
        Deque<String> todo = new ArrayDeque<>(ix.unwritable);
        while (!todo.isEmpty()) {
            Cls c = ix.classes.get(todo.poll());
            if (c == null || c.node().superName == null) continue;
            if (ix.classes.containsKey(c.node().superName) && ix.unwritable.add(c.node().superName)) todo.add(c.node().superName);
        }
        return ix;
    }

    /** A platform element earlier in the path has the file (the first hit is then the platform's, not an analysed class). */
    private static boolean shadowedByEarlier(List<Path> roots, boolean[] platform, int upTo, String rel) throws IOException {
        if (platform == null) return false;
        for (int j = 0; j < upTo; j++) {
            if (!platform[j]) continue;
            Path r = roots.get(j);
            if (Files.isDirectory(r) ? Files.isRegularFile(r.resolve(rel)) : hasEntry(r, rel)) return true;
        }
        return false;
    }

    private static boolean hasEntry(Path jar, String rel) throws IOException {
        try (ZipFile z = new ZipFile(jar.toFile())) { return z.getEntry(rel) != null; }
    }

    boolean analysed(String internal) { return classes.containsKey(internal); }

    boolean canWrite(String internal) { return analysed(internal) && !unwritable.contains(internal); }

    /** 2.2's rule for one part of a name: non-empty, Unicode scalar values only, none of the forbidden characters. */
    static boolean part(String s) {
        if (s.isEmpty()) return false;
        for (int i = 0; i < s.length(); i++) {
            char c = s.charAt(i);
            if (Character.isHighSurrogate(c)) {
                if (i + 1 < s.length() && Character.isLowSurrogate(s.charAt(i + 1))) { i++; continue; }
                return false;
            }
            if (Character.isLowSurrogate(c)) return false;
            if (c <= 0x20 || c == 0x7f || ".;[/#()<>\"\\".indexOf(c) >= 0) return false;
        }
        return true;
    }

    /** An internal class name ({@code p/q/A}) whose every part follows 2.2. */
    static boolean className(String internal) {
        if (internal == null || internal.isEmpty()) return false;
        for (String p : internal.split("/", -1)) if (!part(p)) return false;
        return true;
    }

    /** A field descriptor whose class name, if any, follows 2.2. */
    static boolean descriptor(String d) {
        int i = 0;
        while (i < d.length() && d.charAt(i) == '[') i++;
        if (i >= d.length()) return false;
        char c = d.charAt(i);
        if (c == 'L') return d.endsWith(";") && d.length() > i + 2 && className(d.substring(i + 1, d.length() - 1));
        return i + 1 == d.length() && "ZBCSIJFD".indexOf(c) >= 0;
    }

    /** "A class that cannot be written" before the first bullet: its own name, its superclass's name, its fields. */
    boolean writableItself(ClassNode cn) {
        if (!className(cn.name)) return false;
        if (cn.superName != null && !className(cn.superName)) return false;
        Set<String> names = new HashSet<>();
        for (FieldNode f : cn.fields) {
            if (!part(f.name) || !descriptor(f.desc)) return false;
            if ((f.access & Opcodes.ACC_STATIC) == 0 && !names.add(f.name)) return false;
        }
        return true;
    }

    /** Throwable: {@code java/lang/Throwable} among the superclasses, through the path's classes and then the JDK's (by reflection, no initialization). */
    Boolean throwable(String internal) {
        Set<String> seen = new HashSet<>();
        String c = internal;
        while (c != null && seen.add(c)) {
            if (c.equals("java/lang/Throwable")) return true;
            Cls k = classes.get(c);
            if (k != null) { c = k.node().superName; continue; }
            try {
                Class<?> j = Class.forName(c.replace('/', '.'), false, ClassLoader.getPlatformClassLoader());
                return Throwable.class.isAssignableFrom(j);
            } catch (ClassNotFoundException e) {
                return null;   // a class that is nowhere: the question is open
            }
        }
        return false;
    }

    boolean objectClass(String internal) { return canWrite(internal) && Boolean.FALSE.equals(throwable(internal)); }

    static String kind(ClassNode cn) {
        if ((cn.access & Opcodes.ACC_INTERFACE) != 0) return "interface";
        if ((cn.access & Opcodes.ACC_ABSTRACT) != 0) return "abstract";
        if ((cn.access & Opcodes.ACC_FINAL) != 0) return "final";
        return "class";
    }

    /** The class set (binary names, in the order of 2.1) for the analysed classes that rule 1 names ({@code named}, internal names). */
    List<String> classSet(Set<String> named) {
        Set<String> set = new HashSet<>();
        Deque<String> todo = new ArrayDeque<>();
        for (String n : named) if (canWrite(n) && set.add(n)) todo.add(n);
        while (!todo.isEmpty()) {
            String n = todo.poll();
            ClassNode cn = classes.get(n).node();
            if (cn.superName != null && canWrite(cn.superName) && set.add(cn.superName)) todo.add(cn.superName);   // rule 2
            for (FieldNode f : cn.fields) {                                                                        // rule 3
                if ((f.access & Opcodes.ACC_STATIC) != 0 || !f.desc.startsWith("L")) continue;
                String t = f.desc.substring(1, f.desc.length() - 1);
                if (objectClass(t) && set.add(t)) todo.add(t);
            }
            if (objectClass(n) && kind(cn).equals("class")) {                                                      // rule 4
                for (String child : children.getOrDefault(n, List.of())) if (canWrite(child) && set.add(child)) todo.add(child);
            }
        }
        List<String> out = new ArrayList<>();
        for (String n : set) out.add(n.replace('/', '.'));
        out.sort(Index2a::compareUtf8);
        return out;
    }

    /**
     * Rule 4's guarantee, read from the index: the classes of kind {@code class} among {@code members} (binary names) that no member names
     * as its {@code super} but that an analysed class extends directly. Each one is a class that a reader of the document takes as a leaf and
     * that is not one (2.6, "What a reader takes from rule 4"; docs/ownership.md section 3).
     */
    List<String> falseLeaves(Map<String, String> kindOf, Map<String, String> superOf) {
        Set<String> named = new HashSet<>(superOf.values());
        List<String> out = new ArrayList<>();
        for (var e : kindOf.entrySet()) {
            if (!e.getValue().equals("class") || named.contains(e.getKey())) continue;
            List<String> kids = children.getOrDefault(e.getKey().replace('.', '/'), List.of());
            if (!kids.isEmpty()) out.add(e.getKey() + " (extended by " + kids + ")");
        }
        return out;
    }

    static int compareUtf8(String a, String b) {
        return java.util.Arrays.compareUnsigned(a.getBytes(java.nio.charset.StandardCharsets.UTF_8), b.getBytes(java.nio.charset.StandardCharsets.UTF_8));
    }
}
