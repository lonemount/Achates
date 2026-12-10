import java.io.ByteArrayOutputStream;
import java.io.DataInputStream;
import java.io.IOException;
import java.lang.invoke.MethodHandles;
import java.lang.reflect.Array;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.IdentityHashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.TreeMap;
import java.util.stream.Stream;

/**
 * The reviewer's oracle of docs/ir-spec.md L38.4 and 2.7 for M6-F5 (not the tool): for each class file D of a build that declares
 * a static final field of a type 2.7 allows, D alone is defined from its bytes in a fresh loader whose parent is the platform
 * loader (a name of N(D) answered before any delegation, every other name delegated), initialized on a fresh thread with an 8 MiB
 * stack, and every such field (enumerated from the parsed bytes, in key order) is read with a getter found by name and descriptor.
 * The batch is then walked as 2.7 says: one identity map, children in index order, nulls and repeated identities continued past,
 * the roots that reach each node recorded before any reason is given. Output, one line per field in key order:
 *   field <class> <name> <desc> reasons=<CODE,...|-> record=<JSON of 2.7's record, or ->
 * or `class <name> CLINIT_SIDE_EFFECT <why>` when the JVM refuses to define, link, initialize or read D (L38.4). The companion
 * production of L38.3 does not occur in these builds; a class of version 50 is VERIFIER_CHOICE before anything is defined.
 * Usage: java Batch9.java <classdir>...   (one directory per build, each announced by a line `build <classdir>`; every class
 * file under it is a candidate D)
 */
public class Batch9 {
    record Field(String name, String desc, int access) {}

    record Parsed(String name, int major, List<Field> fields, byte[] bytes) {}

    static Parsed parse(byte[] b) throws IOException {
        DataInputStream in = new DataInputStream(new java.io.ByteArrayInputStream(b));
        if (in.readInt() != 0xCAFEBABE) throw new IOException("not a class file");
        in.readUnsignedShort();
        int major = in.readUnsignedShort();
        int n = in.readUnsignedShort();
        Object[] pool = new Object[n];
        for (int i = 1; i < n; i++) {
            int tag = in.readUnsignedByte();
            switch (tag) {
                case 1 -> pool[i] = readModifiedUtf8(in);
                case 3, 4 -> in.readInt();
                case 5, 6 -> { in.readLong(); i++; }
                case 7, 8, 16, 19, 20 -> pool[i] = in.readUnsignedShort();
                case 9, 10, 11, 12, 17, 18 -> in.readInt();
                case 15 -> { in.readUnsignedByte(); in.readUnsignedShort(); }
                default -> throw new IOException("constant pool tag " + tag);
            }
        }
        in.readUnsignedShort();
        String name = (String) pool[(Integer) pool[in.readUnsignedShort()]];
        in.readUnsignedShort();
        int ni = in.readUnsignedShort();
        for (int i = 0; i < ni; i++) in.readUnsignedShort();
        int nf = in.readUnsignedShort();
        List<Field> fields = new ArrayList<>();
        for (int i = 0; i < nf; i++) {
            int acc = in.readUnsignedShort();
            String fn = (String) pool[in.readUnsignedShort()];
            String fd = (String) pool[in.readUnsignedShort()];
            int na = in.readUnsignedShort();
            for (int k = 0; k < na; k++) { in.readUnsignedShort(); in.skipNBytes(in.readInt()); }
            fields.add(new Field(fn, fd, acc));
        }
        return new Parsed(name, major, fields, b);
    }

    static String readModifiedUtf8(DataInputStream in) throws IOException {
        return in.readUTF();
    }

    /** 2.7: Z B S C I J, or an array of one of them, at most 255 dimensions. */
    static boolean allowed(String d) {
        int k = 0;
        while (k < d.length() && d.charAt(k) == '[') k++;
        return k <= 255 && d.length() == k + 1 && "ZBSCIJ".indexOf(d.charAt(k)) >= 0;
    }

    static Class<?> typeOf(String d) {
        Class<?> c = switch (d.charAt(d.lastIndexOf('[') + 1)) {
            case 'Z' -> boolean.class; case 'B' -> byte.class; case 'S' -> short.class; case 'C' -> char.class;
            case 'I' -> int.class; case 'J' -> long.class; default -> throw new IllegalArgumentException(d);
        };
        for (int k = 0; k < d.lastIndexOf('[') + 1; k++) c = c.arrayType();
        return c;
    }

    static final class OneClass extends ClassLoader {
        final String name;
        final byte[] bytes;
        Class<?> defined;

        OneClass(String name, byte[] bytes) {
            super(ClassLoader.getPlatformClassLoader());
            this.name = name;
            this.bytes = bytes;
        }

        @Override
        protected Class<?> loadClass(String n, boolean resolve) throws ClassNotFoundException {
            synchronized (getClassLoadingLock(n)) {
                if (n.equals(name)) {
                    if (defined == null) defined = defineClass(n, bytes, 0, bytes.length);
                    return defined;
                }
                return getParent().loadClass(n);
            }
        }
    }

    static String scalar(Object v, char t) {
        return switch (t) {
            case 'Z' -> ((Boolean) v) ? "1" : "0";
            case 'C' -> Integer.toString((Character) v);
            default -> v.toString();
        };
    }

    public static void main(String[] args) throws Exception {
        for (String dir : args) {
            System.out.println("build " + dir);
            List<Path> files;
            try (Stream<Path> s = Files.walk(Path.of(dir))) {
                files = s.filter(p -> p.toString().endsWith(".class")).sorted().toList();
            }
            for (Path f : files) one(parse(Files.readAllBytes(f)));
        }
    }

    static void one(Parsed p) throws Exception {
        TreeMap<String, Field> batch = new TreeMap<>((a, b) -> compareUtf8(a, b));
        for (Field f : p.fields()) {
            if ((f.access() & 0x0008) != 0 && (f.access() & 0x0010) != 0 && allowed(f.desc())) batch.put(f.name() + "\u0000" + f.desc(), f);
        }
        if (batch.isEmpty()) return;
        String bin = p.name().replace('/', '.');
        if (p.major() == 50) {
            System.out.println("class " + bin + " VERIFIER_CHOICE major-50");
            return;
        }
        Map<String, Object> values = new TreeMap<>((a, b) -> compareUtf8(a, b));
        Throwable[] failure = new Throwable[1];
        Thread t = new Thread(null, () -> {
            try {
                OneClass loader = new OneClass(bin, p.bytes());
                Class<?> d = Class.forName(bin, true, loader);
                MethodHandles.Lookup lk = MethodHandles.privateLookupIn(d, MethodHandles.lookup());
                for (Map.Entry<String, Field> e : batch.entrySet()) {
                    Field f = e.getValue();
                    values.put(e.getKey(), lk.findStaticGetter(d, f.name(), typeOf(f.desc())).invoke());
                }
            } catch (Throwable x) {
                failure[0] = x;
            }
        }, "batch9", 8L << 20);
        t.start();
        t.join();
        if (failure[0] != null) {
            Throwable x = failure[0];
            while (x.getCause() != null && !(x instanceof VirtualMachineError)) x = x.getCause();
            if (x instanceof VirtualMachineError) throw new IllegalStateException("tool failure (L38.4): " + x);
            System.out.println("class " + bin + " CLINIT_SIDE_EFFECT " + x.getClass().getName());
            return;
        }
        // the walk of 2.7: one identity map over the whole batch, in key order; a node met again (a repeated identity, within one
        // field or between fields) is counted and not expanded again; nulls and repeated identities are continued past
        IdentityHashMap<Object, Integer> visits = new IdentityHashMap<>();
        IdentityHashMap<Object, Set<String>> rootsOf = new IdentityHashMap<>();
        Map<String, Boolean> nullReach = new TreeMap<>();
        for (Map.Entry<String, Object> e : values.entrySet()) {
            String key = e.getKey();
            nullReach.put(key, false);
            if (!batch.get(key).desc().startsWith("[")) continue;
            Object v = e.getValue();
            if (v == null) { nullReach.put(key, true); continue; }
            ArrayList<Object> stack = new ArrayList<>();
            stack.add(v);
            while (!stack.isEmpty()) {
                Object a = stack.remove(stack.size() - 1);
                int seen = visits.merge(a, 1, Integer::sum);
                rootsOf.computeIfAbsent(a, k -> new LinkedHashSet<>()).add(key);
                if (seen > 1 || !a.getClass().getComponentType().isArray()) continue;
                for (int i = Array.getLength(a) - 1; i >= 0; i--) {
                    Object c = Array.get(a, i);
                    if (c == null) nullReach.put(key, true);
                    else stack.add(c);
                }
            }
        }
        // only then the reasons: the roots that reach a node reach its descendants (a fixpoint over the graph, so a root that met
        // a shared node again reaches what lies below it), and a null below a node is reached by every root of that node
        boolean changed = true;
        while (changed) {
            changed = false;
            for (Object a : new ArrayList<>(rootsOf.keySet())) {
                if (!a.getClass().getComponentType().isArray()) continue;
                for (int i = 0; i < Array.getLength(a); i++) {
                    Object c = Array.get(a, i);
                    if (c == null) {
                        for (String r : rootsOf.get(a)) if (!nullReach.get(r)) { nullReach.put(r, true); changed = true; }
                    } else if (rootsOf.computeIfAbsent(c, k -> new LinkedHashSet<>()).addAll(rootsOf.get(a))) {
                        changed = true;
                    }
                }
            }
        }
        Map<String, Set<String>> reasons = new TreeMap<>();
        for (String key : values.keySet()) reasons.put(key, new java.util.TreeSet<>());
        for (Map.Entry<Object, Integer> e : visits.entrySet()) {
            if (e.getValue() > 1) for (String r : rootsOf.get(e.getKey())) reasons.get(r).add("CLINIT_SIDE_EFFECT");
        }
        for (String key : values.keySet()) if (nullReach.get(key)) reasons.get(key).add("NULL_ELEMENTS");
        for (Map.Entry<String, Object> e : values.entrySet()) {
            String key = e.getKey();
            Field f = batch.get(key);
            Set<String> rs = reasons.get(key);
            String rec = "-";
            if (rs.isEmpty()) rec = record(bin, f, e.getValue());
            System.out.println("field " + bin + " " + f.name() + " " + f.desc() + " reasons=" + (rs.isEmpty() ? "-" : String.join(",", rs)) + " record=" + rec);
        }
    }

    /** 2.7's record: a scalar's canonical value, or the arrays in postorder from the root, children in index order. */
    static String record(String cls, Field f, Object v) {
        StringBuilder head = new StringBuilder("{\"class\":" + json(cls) + ",\"name\":" + json(f.name()) + ",\"type\":" + json(f.desc()));
        if (!f.desc().startsWith("[")) return head + ",\"value\":" + json(scalar(v, f.desc().charAt(0))) + "}";
        List<String> nodes = new ArrayList<>();
        int root = post(v, f.desc(), nodes);
        return head + ",\"root\":" + root + ",\"arrays\":[" + String.join(",", nodes) + "]}";
    }

    static int post(Object a, String desc, List<String> nodes) {
        List<String> elems = new ArrayList<>();
        String comp = desc.substring(1);
        for (int i = 0; i < Array.getLength(a); i++) {
            Object c = Array.get(a, i);
            if (comp.startsWith("[")) elems.add(Integer.toString(post(c, comp, nodes)));
            else elems.add(json(scalar(c, comp.charAt(0))));
        }
        nodes.add("{\"id\":" + nodes.size() + ",\"type\":" + json(desc) + ",\"elements\":[" + String.join(",", elems) + "]}");
        return nodes.size() - 1;
    }

    static String json(String s) {
        StringBuilder b = new StringBuilder("\"");
        for (char c : s.toCharArray()) {
            if (c == '"' || c == '\\') b.append('\\').append(c);
            else if (c < 0x20) b.append(String.format("\\u%04x", (int) c));
            else b.append(c);
        }
        return b.append('"').toString();
    }

    static int compareUtf8(String a, String b) {
        byte[] x = a.getBytes(StandardCharsets.UTF_8), y = b.getBytes(StandardCharsets.UTF_8);
        return java.util.Arrays.compareUnsigned(x, y);
    }
}
