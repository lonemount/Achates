package review6d;

import java.io.IOException;
import java.io.InputStream;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.security.MessageDigest;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.HexFormat;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import java.util.TreeMap;
import java.util.TreeSet;
import java.util.jar.Attributes;
import java.util.jar.JarFile;
import java.util.zip.ZipEntry;
import java.util.zip.ZipFile;

/**
 * The reviewer's second reading of the Kotlin facts of M6-T2d's listing (plan/M6-tasks.md, M6-T2d: "the listing also renders, as
 * facts for review"; docs/notes/m6-unsigned-closure.md, "Facts and the two walks", for the lines' spelling), from the jar's bytes
 * and raw class files (tools/Raw6d.java's parser), not from the branch's code:
 * - the jar's facts under CP1 to CP4: its SHA-256, the three manifest attributes as java.util.jar.JarFile reads the main section,
 *   the packages of its root class entries, its versioned class entries, the names its central directory holds twice (read from
 *   the central directory itself, not through a zip reader that could fold them), the root class files that declare another name;
 * - for a class, its static initializer's string and class constants and invokedynamic sites (and, beside them, its dynamic
 *   constants, which no line of the format has);
 * - the reach of a set of roots, as the note words it: resolved calls, overrides in jar subclasses of a virtual call's owner,
 *   initialization (the initializer, the superclasses, the superinterfaces with a default method), and the overrides of image
 *   methods by an initialized jar class; image methods are counted, not expanded. Beside the format's lines this walk records
 *   the two kinds of site that the format's census can miss (Probe6d's findings F3 and F4): an ldc of a dynamic constant, whose
 *   bootstrap the JVM runs, and a call that resolves to a reflective loader through another class's name.
 */
public final class Facts6d {
    private Facts6d() {}

    /** The jar's facts, sorted as the listing sorts them; {@code stop} is set when CP3 or CP4 is broken (the render must stop). */
    public record JarFacts(List<String> lines, String stop) {}

    public static JarFacts jar(Path jarFile) throws IOException {
        byte[] bytes = Files.readAllBytes(jarFile);
        TreeSet<String> out = new TreeSet<>();
        try {
            out.add("kotlin-sha256 " + HexFormat.of().formatHex(MessageDigest.getInstance("SHA-256").digest(bytes)));
        } catch (java.security.NoSuchAlgorithmException e) {
            throw new IllegalStateException(e);
        }
        try (JarFile j = new JarFile(jarFile.toFile(), false)) {
            var mf = j.getManifest();
            for (String key : List.of("Class-Path", "Multi-Release", "Implementation-Version")) {
                String v = mf == null ? null : mf.getMainAttributes().getValue(new Attributes.Name(key));
                out.add("kotlin-manifest " + key + " " + (v == null ? "absent" : "present " + quoted(v)));
            }
        }
        List<String> names = centralDirectory(bytes);
        Set<String> seen = new HashSet<>(), packages = new TreeSet<>(), classes = new TreeSet<>();
        int versioned = 0, duplicate = 0, wrong = 0;
        String stop = null;
        try (ZipFile z = new ZipFile(jarFile.toFile())) {
            for (String n : names) {
                if (!seen.add(n)) {
                    out.add("kotlin-duplicate " + quoted(n));
                    duplicate++;
                }
                if (n.endsWith("/") || !n.endsWith(".class")) continue;
                ZipEntry e = z.getEntry(n);
                byte[] b;
                try (InputStream in = z.getInputStream(e)) { b = in.readAllBytes(); }
                if (b.length < 4 || (b[0] & 0xff) != 0xca || (b[1] & 0xff) != 0xfe || (b[2] & 0xff) != 0xba || (b[3] & 0xff) != 0xbe) continue;
                Raw6d.RawClass c;
                try {
                    c = Raw6d.parse(b, Raw6d.JAR);
                } catch (IOException | RuntimeException x) {
                    stop = stop == null ? "unreadable class entry " + n : stop;
                    continue;
                }
                boolean descriptor = (c.access & 0x8000) != 0 && c.major >= 53;
                if (n.startsWith("META-INF/versions/")) {
                    out.add("kotlin-versioned " + quoted(n) + " " + (descriptor ? "module-descriptor" : "class " + c.name));
                    versioned++;
                    continue;
                }
                String path = n.substring(0, n.length() - 6);
                int s = path.lastIndexOf('/');
                packages.add(s < 0 ? "<default>" : path.substring(0, s));
                if (descriptor) continue;
                if (!path.equals(c.name)) {
                    out.add("kotlin-wrong-name " + quoted(n) + " declares " + quoted(c.name));
                    wrong++;
                }
                classes.add(path);
            }
        }
        for (String p : packages) out.add("kotlin-package " + p);
        out.add("kotlin-jar-counts classes=" + classes.size() + " packages=" + packages.size() + " versioned=" + versioned
                + " duplicate-names=" + duplicate + " wrong-names=" + wrong);
        if (duplicate != 0) stop = "CP3: " + duplicate + " name(s) twice in the central directory";
        else if (wrong != 0) stop = "CP4: " + wrong + " class file(s) not named by their path";
        return new JarFacts(new ArrayList<>(out), stop);
    }

    /** The entry names of the central directory, in its order, duplicates kept (APPNOTE 4.3.12, 4.3.16; no ZIP64). */
    static List<String> centralDirectory(byte[] b) throws IOException {
        ByteBuffer z = ByteBuffer.wrap(b).order(ByteOrder.LITTLE_ENDIAN);
        int eocd = -1;
        for (int i = b.length - 22; i >= Math.max(0, b.length - 22 - 65535); i--) {
            if (z.getInt(i) == 0x06054b50) { eocd = i; break; }
        }
        if (eocd < 0) throw new IOException("no end of central directory");
        int total = z.getShort(eocd + 10) & 0xffff;
        long offset = z.getInt(eocd + 16) & 0xffffffffL;
        if (total == 0xffff || offset == 0xffffffffL) throw new IOException("ZIP64 is outside this reading");
        List<String> names = new ArrayList<>();
        int p = (int) offset;
        for (int k = 0; k < total; k++) {
            if (z.getInt(p) != 0x02014b50) throw new IOException("bad central directory header at " + p);
            int nl = z.getShort(p + 28) & 0xffff, xl = z.getShort(p + 30) & 0xffff, cl = z.getShort(p + 32) & 0xffff;
            names.add(new String(b, p + 46, nl, StandardCharsets.UTF_8));
            p += 46 + nl + xl + cl;
        }
        return names;
    }

    /** The listing's quoting (docs/notes/m6-unsigned-closure.md: escaped so that no constant makes two lines). */
    static String quoted(String v) {
        StringBuilder o = new StringBuilder("\"");
        v.codePoints().forEach(c -> {
            if (c == '"' || c == '\\') o.append('\\').appendCodePoint(c);
            else if (Character.isISOControl(c) || c == 0x2028 || c == 0x2029) o.append(String.format(Locale.ROOT, "\\u%04x", c));
            else o.appendCodePoint(c);
        });
        return o.append('"').toString();
    }

    // ---- the static initializer of a class --------------------------------------------------------------------------------

    /** present, ldc of a String, ldc of a Class, invokedynamic, and ldc of a dynamic constant in {@code <clinit>}. */
    public record Clinit(boolean present, int strings, int classes, int indy, int condy) {
        public String line(String row, String owner) {
            return "kotlin-initializer " + row + " " + owner + " present=" + present + " ldc-string=" + strings + " ldc-class=" + classes
                    + " invokedynamic=" + indy;
        }
    }

    public static Clinit clinit(Raw6d raw, String owner) throws Raw6d.Stop {
        Raw6d.RawClass c = raw.cls(owner);
        Raw6d.RawMethod m = c.methods.get("<clinit>()V");
        if (m == null || m.code == null) return new Clinit(m != null, 0, 0, 0, 0);
        int s = 0, k = 0, i = 0, d = 0;
        for (int pc = 0; pc < m.code.length; pc += Raw6d.length(m.code, pc)) {
            int op = Raw6d.u1(m.code, pc);
            if (op == 0x12 || op == 0x13) {
                int tag = c.tags[op == 0x12 ? Raw6d.u1(m.code, pc + 1) : Raw6d.u2(m.code, pc + 1)];
                if (tag == 8) s++;
                if (tag == 7) k++;
                if (tag == 17) d++;
            } else if (op == 0x14 && c.tags[Raw6d.u2(m.code, pc + 1)] == 17) {
                d++;
            } else if (op == 0xba) {
                i++;
            }
        }
        return new Clinit(true, s, k, i, d);
    }

    // ---- the reach ----------------------------------------------------------------------------------------------------

    /** One walk from the roots: the format's lines, and the two kinds of site beside them. */
    public static final class Reach {
        private final Raw6d raw;
        private final Map<String, List<String>> subtypes = new TreeMap<>();
        private final Set<String> reached = new TreeSet<>(), image = new TreeSet<>(), overrides = new TreeSet<>();
        private final Set<String> classes = new TreeSet<>(), initialized = new TreeSet<>();
        private final Set<String> constants = new TreeSet<>(), reflective = new TreeSet<>(), indy = new TreeSet<>();
        /** Sites the format has no line for: dynamic constants, and loaders reached through another class's name. */
        public final Set<String> condy = new TreeSet<>(), resolvedLoaders = new TreeSet<>();
        private final ArrayDeque<String> pending = new ArrayDeque<>();

        public Reach(Raw6d raw) throws Raw6d.Stop {
            this.raw = raw;
            for (String n : raw.jarNames()) {
                Raw6d.RawClass c = raw.cls(n);
                if (!Raw6d.JAR.equals(c.module)) continue; // the image's class of that name is the one the JVM loads
                if (c.sup != null) subtypes.computeIfAbsent(c.sup, x -> new ArrayList<>()).add(n);
                for (String i : c.itfs) subtypes.computeIfAbsent(i, x -> new ArrayList<>()).add(n);
            }
        }

        boolean isJar(String name) throws Raw6d.Stop { return Raw6d.JAR.equals(raw.cls(name).module); }

        public Set<String> methods() { return reached; }

        public List<String> render(List<String> roots) throws Raw6d.Stop {
            TreeSet<String> out = new TreeSet<>();
            for (String r : roots) {
                out.add("reach root " + r);
                add(r);
                init(r.substring(0, r.indexOf('#')));
            }
            while (!pending.isEmpty()) scan(pending.removeFirst());
            out.add("reach counts roots=" + roots.size() + " methods=" + reached.size() + " classes=" + classes.size() + " initialized="
                    + initialized.size() + " image-targets=" + image.size() + " image-overrides=" + overrides.size() + " constants="
                    + constants.size() + " invokedynamic=" + indy.size() + " reflective-loaders=" + reflective.size());
            for (String m : reached) out.add("reach method " + m);
            for (String c : classes) out.add("reach class " + c + " initialized=" + initialized.contains(c));
            for (String m : image) out.add("reach image " + m);
            for (String m : overrides) out.add("reach image-override " + m);
            for (String c : constants) out.add("reach constant " + c);
            for (String c : indy) out.add("reach invokedynamic " + c);
            for (String c : reflective) out.add("reach reflective-loader " + c);
            return new ArrayList<>(out);
        }

        private void add(String id) throws Raw6d.Stop {
            raw.method(id); // a missing method stops
            String owner = id.substring(0, id.indexOf('#'));
            if (!isJar(owner)) { image.add(id); return; }
            if (reached.add(id)) { classes.add(owner); pending.addLast(id); }
        }

        private void scan(String id) throws Raw6d.Stop {
            Raw6d.RawMethod m = raw.method(id);
            Raw6d.RawClass c = m.owner;
            byte[] code = m.code == null ? new byte[0] : m.code;
            for (int pc = 0; pc < code.length; pc += Raw6d.length(code, pc)) {
                int op = Raw6d.u1(code, pc);
                switch (op) {
                    case 0xb6, 0xb7, 0xb8, 0xb9 -> {
                        int[] r = (int[]) c.vals[Raw6d.u2(code, pc + 1)];
                        int[] nat = (int[]) c.vals[r[1]];
                        call(op, c.className(r[0]), c.utf(nat[0]), c.utf(nat[1]), id);
                    }
                    case 0xb2, 0xb3 -> {
                        int[] r = (int[]) c.vals[Raw6d.u2(code, pc + 1)];
                        int[] nat = (int[]) c.vals[r[1]];
                        init(fieldOwner(c.className(r[0]), c.utf(nat[0]) + ":" + c.utf(nat[1])));
                    }
                    case 0xbb -> init(c.className(Raw6d.u2(code, pc + 1)));
                    case 0x12, 0x13, 0x14 -> {
                        int idx = op == 0x12 ? Raw6d.u1(code, pc + 1) : Raw6d.u2(code, pc + 1);
                        int tag = c.tags[idx];
                        if (tag == 8) constants.add("string " + quoted(c.utf((Integer) c.vals[idx])) + " <- " + id);
                        else if (tag == 7) {
                            String n = c.className(idx);
                            constants.add("class " + quoted(n.startsWith("[") ? n : "L" + n + ";") + " <- " + id);
                        } else if (tag == 16) constants.add("class " + quoted(c.utf((Integer) c.vals[idx])) + " <- " + id);
                        else if (tag == 17) {
                            int[] nat = (int[]) c.vals[((int[]) c.vals[idx])[1]];
                            condy.add(c.utf(nat[0]) + c.utf(nat[1]) + " <- " + id);
                        }
                    }
                    case 0xba -> {
                        int[] nat = (int[]) c.vals[((int[]) c.vals[Raw6d.u2(code, pc + 1)])[1]];
                        indy.add(c.utf(nat[0]) + c.utf(nat[1]) + " <- " + id);
                    }
                    default -> { }
                }
            }
        }

        static boolean loaderFamily(String owner, String name) {
            return owner.equals("java/lang/Class") && (name.equals("forName") || name.equals("newInstance"))
                    || owner.equals("java/lang/ClassLoader") && name.equals("loadClass")
                    || owner.startsWith("java/util/ServiceLoader")
                    || owner.equals("java/lang/reflect/Constructor") && name.equals("newInstance")
                    || owner.equals("java/lang/reflect/Method") && name.equals("invoke")
                    || owner.startsWith("java/lang/invoke/MethodHandle");
        }

        private void call(int op, String symbolic, String name, String desc, String from) throws Raw6d.Stop {
            String owner = symbolic.startsWith("[") ? "java/lang/Object" : symbolic;
            if (loaderFamily(owner, name)) reflective.add(owner + "#" + name + desc + " <- " + from);
            String target = declaring(owner, name, desc, new HashSet<>());
            if (target == null) throw new Raw6d.Stop("unresolved reach call " + owner + "#" + name + desc);
            String declarer = target.substring(0, target.indexOf('#'));
            if (!loaderFamily(owner, name) && loaderFamily(declarer, name)) resolvedLoaders.add(owner + "#" + name + desc + " -> " + target + " <- " + from);
            if (op == 0xb8) init(declarer);
            add(target);
            if (op == 0xb6 || op == 0xb9) {
                ArrayDeque<String> subs = new ArrayDeque<>(subtypes.getOrDefault(owner, List.of()));
                Set<String> seen = new HashSet<>();
                while (!subs.isEmpty()) {
                    String s = subs.removeFirst();
                    if (!seen.add(s)) continue;
                    if (raw.cls(s).methods.containsKey(name + desc)) add(s + "#" + name + desc);
                    subs.addAll(subtypes.getOrDefault(s, List.of()));
                }
            }
        }

        private String declaring(String owner, String name, String desc, Set<String> seen) throws Raw6d.Stop {
            if (!seen.add(owner)) return null;
            Raw6d.RawClass c = raw.cls(owner);
            if (c.methods.containsKey(name + desc)) return owner + "#" + name + desc;
            if (name.startsWith("<")) return null;
            if (c.sup != null) {
                String f = declaring(c.sup, name, desc, seen);
                if (f != null) return f;
            }
            for (String i : c.itfs) {
                String f = declaring(i, name, desc, seen);
                if (f != null) return f;
            }
            return null;
        }

        /** JVMS 5.4.3.2: the class itself, its superinterfaces (recursively), then its superclass. */
        private String fieldOwner(String owner, String field) throws Raw6d.Stop {
            String f = findField(owner, field, new HashSet<>());
            if (f == null) throw new Raw6d.Stop("unresolved field " + owner + "." + field);
            return f;
        }

        private String findField(String owner, String field, Set<String> seen) throws Raw6d.Stop {
            if (!seen.add(owner)) return null;
            Raw6d.RawClass c = raw.cls(owner);
            if (c.fields.contains(field)) return owner;
            for (String i : c.itfs) {
                String f = findField(i, field, new HashSet<>(seen));
                if (f != null) return f;
            }
            return c.sup == null ? null : findField(c.sup, field, seen);
        }

        private void init(String owner) throws Raw6d.Stop {
            if (!isJar(owner) || !initialized.add(owner)) return;
            classes.add(owner);
            Raw6d.RawClass c = raw.cls(owner);
            if (c.methods.containsKey("<clinit>()V")) add(owner + "#<clinit>()V");
            if (!c.isInterface()) {
                if (c.sup != null) init(c.sup);
                for (String i : c.itfs) defaults(i, new HashSet<>());
            }
            for (Raw6d.RawMethod m : c.methods.values()) {
                if (m.name.startsWith("<") || (m.access & (Raw6d.ACC_STATIC | Raw6d.ACC_PRIVATE)) != 0) continue;
                if (imageDeclares(owner, m.name, m.desc, new HashSet<>())) {
                    overrides.add(m.id());
                    add(m.id());
                }
            }
        }

        private void defaults(String name, Set<String> seen) throws Raw6d.Stop {
            if (!seen.add(name)) return;
            Raw6d.RawClass c = raw.cls(name);
            for (String p : c.itfs) defaults(p, seen);
            for (Raw6d.RawMethod m : c.methods.values()) {
                if (!m.name.startsWith("<") && (m.access & (Raw6d.ACC_STATIC | Raw6d.ACC_ABSTRACT)) == 0) { init(name); return; }
            }
        }

        private boolean imageDeclares(String owner, String name, String desc, Set<String> seen) throws Raw6d.Stop {
            if (!seen.add(owner)) return false;
            Raw6d.RawClass c = raw.cls(owner);
            List<String> parents = new ArrayList<>(List.of(c.itfs));
            if (c.sup != null) parents.add(c.sup);
            for (String p : parents) {
                Raw6d.RawClass pc = raw.cls(p);
                if (!Raw6d.JAR.equals(pc.module)) {
                    Raw6d.RawMethod m = pc.methods.get(name + desc);
                    if (m != null && (m.access & Raw6d.ACC_PRIVATE) == 0) return true;
                }
                if (imageDeclares(p, name, desc, seen)) return true;
            }
            return false;
        }
    }
}
