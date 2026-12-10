import java.io.*;
import java.nio.file.*;
import java.util.*;
import java.util.jar.*;
import java.util.zip.*;

/** Shared structural reader and the one nest-set reader (step 1, item 6). Java 21 only. */
public final class ClassFiles {
    static final String MEMO = "achates/cli/ExtractionMemo";
    static final Member NEST_HASH = new Member(MEMO, "nestHash", "(Ljava/lang/Class;)Ljava/lang/String;");
    static final Member IDENTITY = new Member(MEMO, "identity", "(Ljava/util/List;Ljava/lang/String;)Ljava/lang/String;");
    /** The approved binary-name pattern, including a slash-free dollar suffix. */
    public static boolean hashed(String name, Set<String> nests) {
        for (String nest : nests) {
            String host = "achates/cli/" + nest;
            if (name.equals(host) || name.startsWith(host + "$") && name.indexOf('/', host.length()) < 0) return true;
        }
        return false;
    }
    public record Member(String owner, String name, String desc) {
        public String toString() { return owner + "." + name + desc; }
    }
    public record Constant(int tag, int a, int b, Object value) {}
    public record Handler(int start, int end, int target, int type) {}
    public record Method(String name, String desc, int flags, byte[] code, List<Handler> handlers) {}
    public record Symbol(int tag, List<Object> values) {}
    public record CodeLine(int opcode, List<Object> operands) {}
    public record Instruction(int offset, int opcode, int constant) {}
    public record Reference(int constant, String path) {}
    public record Klass(String name, String parent, List<String> interfaces, int flags, Constant[] pool,
                        List<Method> methods, List<int[]> bootstraps, String nestHost, List<String> nestMembers,
                        List<String> permitted) {
        public Constant constant(int index) throws IOException { return cp(pool, index); }
        public String utf(int index) throws IOException { return text(pool, index); }
        public String cls(int index) throws IOException { return className(pool, index); }
        public Member member(int index) throws IOException {
            Constant c = constant(index);
            if (c.tag < 9 || c.tag > 11) throw new IOException("not a member constant: " + index);
            Constant nt = constant(c.b);
            if (nt.tag != 12) throw new IOException("not a NameAndType: " + c.b);
            return new Member(cls(c.a), utf(nt.a), utf(nt.b));
        }
        public List<Reference> follow(int index, String path) throws IOException {
            List<Reference> out = new ArrayList<>();
            follow(index, path, out, new HashSet<>());
            return out;
        }
        private void follow(int index, String path, List<Reference> out, Set<Integer> seen) throws IOException {
            if (!seen.add(index)) return;
            Constant c = constant(index);
            switch (c.tag) {
                case 10, 11 -> out.add(new Reference(index, path));
                case 15 -> follow(c.b, path + "/handle" + c.a, out, seen);
                case 17, 18 -> {
                    if (c.a < 0 || c.a >= bootstraps.size()) throw new IOException("bad bootstrap index: " + c.a);
                    int[] bootstrap = bootstraps.get(c.a);
                    for (int i = 0; i < bootstrap.length; i++) follow(bootstrap[i], path + (c.tag == 17 ? "/condy" : "/indy")
                            + (i == 0 ? "/bootstrap" : "/arg" + (i - 1)), out, new HashSet<>(seen));
                }
                default -> { }
            }
        }
    }

    static Constant cp(Constant[] pool, int i) throws IOException {
        if (i <= 0 || i >= pool.length || pool[i] == null) throw new IOException("bad constant index: " + i);
        return pool[i];
    }
    static String text(Constant[] pool, int i) throws IOException {
        Constant c = cp(pool, i);
        if (c.tag != 1) throw new IOException("not UTF8: " + i);
        return (String)c.value;
    }
    static String className(Constant[] pool, int i) throws IOException {
        Constant c = cp(pool, i);
        if (c.tag != 7) throw new IOException("not a class: " + i);
        return text(pool, c.a);
    }
    static String ascii(String name) throws IOException {
        if (name == null) return null;
        if (name.isEmpty() || name.chars().anyMatch(c -> c < 0x21 || c > 0x7e)) throw new IOException("name is not printable ASCII: " + name);
        return name;
    }
    static byte[] bytes(DataInputStream in, int n) throws IOException {
        if (n < 0 || n > in.available()) throw new IOException("truncated or oversized attribute: " + n);
        byte[] out = in.readNBytes(n);
        if (out.length != n) throw new EOFException();
        return out;
    }
    static Map<String, byte[]> attributes(DataInputStream in, Constant[] pool) throws IOException {
        Map<String, byte[]> out = new LinkedHashMap<>();
        int count = in.readUnsignedShort();
        for (int i = 0; i < count; i++) {
            String name = text(pool, in.readUnsignedShort());
            byte[] value = bytes(in, in.readInt());
            out.putIfAbsent(name, value);
        }
        return out;
    }
    static DataInputStream input(byte[] bytes) { return new DataInputStream(new ByteArrayInputStream(bytes)); }

    /** Reject malformed modified UTF8; DataInputStream.readUTF alone accepts some overlong forms. */
    public static String mutf8(byte[] bytes) throws IOException {
        StringBuilder out = new StringBuilder();
        for (int i = 0; i < bytes.length;) {
            int x = bytes[i++] & 255;
            if (x == 0 || x >= 0xf0 || x >= 0x80 && x < 0xc0) throw new IOException("invalid modified UTF8 byte: " + x);
            if (x < 0x80) { out.append((char)x); continue; }
            if (i >= bytes.length) throw new EOFException("modified UTF8 continuation");
            int y = bytes[i++] & 255;
            if (y < 0x80 || y > 0xbf) throw new IOException("invalid modified UTF8 continuation");
            if (x <= 0xdf) {
                int c = (x & 31) << 6 | y & 63;
                if (c < 0x80 && !(x == 0xc0 && y == 0x80)) throw new IOException("overlong modified UTF8");
                out.append((char)c);
            } else {
                if (i >= bytes.length) throw new EOFException("modified UTF8 continuation");
                int z = bytes[i++] & 255;
                if (z < 0x80 || z > 0xbf) throw new IOException("invalid modified UTF8 continuation");
                int c = (x & 15) << 12 | (y & 63) << 6 | z & 63;
                if (c < 0x800) throw new IOException("overlong modified UTF8");
                out.append((char)c);
            }
        }
        return out.toString();
    }

    static Constant[] pool(DataInputStream in) throws IOException {
            Constant[] pool = new Constant[in.readUnsignedShort()];
            for (int i = 1; i < pool.length; i++) {
                int tag = in.readUnsignedByte();
                pool[i] = switch (tag) {
                    case 1 -> new Constant(tag, 0, 0, mutf8(bytes(in, in.readUnsignedShort())));
                    case 3, 4 -> new Constant(tag, 0, 0, in.readInt());
                    case 5, 6 -> new Constant(tag, 0, 0, in.readLong());
                    case 7, 8, 16, 19, 20 -> new Constant(tag, in.readUnsignedShort(), 0, null);
                    case 9, 10, 11, 12, 17, 18 -> new Constant(tag, in.readUnsignedShort(), in.readUnsignedShort(), null);
                    case 15 -> new Constant(tag, in.readUnsignedByte(), in.readUnsignedShort(), null);
                    default -> throw new IOException("unknown constant pool tag: " + tag);
                };
                if ((tag == 5 || tag == 6) && ++i == pool.length) throw new IOException("wide constant at end of pool");
            }
            return pool;
    }
    /** Third-party jars are held by all entry bytes; their module descriptors define no class identity (JVMS 4.1). */
    public static String binaryName(byte[] file) throws IOException {
        try (var in = input(file)) {
            if (in.readInt() != 0xcafebabe) throw new IOException("not a class file");
            in.readUnsignedShort(); int major = in.readUnsignedShort();
            Constant[] pool = pool(in);
            int flags = in.readUnsignedShort(); String name = className(pool, in.readUnsignedShort());
            if ((flags & 0x8000) != 0) {
                if (major < 53 || flags != 0x8000 || !name.equals("module-info")) throw new IOException("invalid module descriptor identity");
                return null;
            }
            return name;
        }
    }
    public static Klass parse(byte[] file) throws IOException {
        try (var in = input(file)) {
            if (in.readInt() != 0xcafebabe) throw new IOException("not a class file");
            int minor = in.readUnsignedShort(), major = in.readUnsignedShort();
            if (major != 65 || minor != 0) throw new IOException("class file version " + major + "." + minor + ", expected 65.0");
            Constant[] pool = pool(in);
            int access = in.readUnsignedShort();
            String name = ascii(className(pool, in.readUnsignedShort()));
            int superIndex = in.readUnsignedShort();
            String parent = superIndex == 0 ? null : ascii(className(pool, superIndex));
            List<String> interfaces = new ArrayList<>();
            int count = in.readUnsignedShort();
            for (int i = 0; i < count; i++) interfaces.add(ascii(className(pool, in.readUnsignedShort())));
            count = in.readUnsignedShort();
            for (int i = 0; i < count; i++) {
                in.readUnsignedShort(); ascii(text(pool, in.readUnsignedShort())); ascii(text(pool, in.readUnsignedShort()));
                attributes(in, pool);
            }
            List<Method> methods = new ArrayList<>();
            Set<String> methodIds = new HashSet<>();
            count = in.readUnsignedShort();
            for (int i = 0; i < count; i++) {
                int flags = in.readUnsignedShort();
                String method = ascii(text(pool, in.readUnsignedShort())), desc = ascii(text(pool, in.readUnsignedShort()));
                if (!methodIds.add(method + desc)) throw new IOException("duplicate method: " + method + desc);
                var attrs = attributes(in, pool);
                if (attrs.containsKey("Synthetic")) flags |= 0x1000;
                if ((flags & 0x100) != 0) throw new IOException(name + "." + method + desc + " is native");
                byte[] code = new byte[0];
                List<Handler> handlers = new ArrayList<>();
                if (attrs.containsKey("Code")) {
                    var c = input(attrs.get("Code")); c.readUnsignedShort(); c.readUnsignedShort();
                    code = bytes(c, c.readInt());
                    int countHandlers = c.readUnsignedShort();
                    for (int h = 0; h < countHandlers; h++) handlers.add(new Handler(c.readUnsignedShort(), c.readUnsignedShort(), c.readUnsignedShort(), c.readUnsignedShort()));
                    attributes(c, pool);
                    if (c.available() != 0) throw new IOException("trailing Code bytes");
                    instructions(code);
                }
                methods.add(new Method(method, desc, flags, code, List.copyOf(handlers)));
            }
            for (Constant c : pool) if (c != null) {
                if (c.tag == 7) ascii(text(pool, c.a));
                if (c.tag == 12) { ascii(text(pool, c.a)); ascii(text(pool, c.b)); }
            }
            var attrs = attributes(in, pool);
            if (in.available() != 0) throw new IOException("trailing class file bytes");
            if (attrs.containsKey("Synthetic")) access |= 0x1000;
            List<int[]> bootstraps = new ArrayList<>();
            if (attrs.containsKey("BootstrapMethods")) {
                var b = input(attrs.get("BootstrapMethods"));
                count = b.readUnsignedShort();
                for (int i = 0; i < count; i++) {
                    int ref = b.readUnsignedShort(), n = b.readUnsignedShort();
                    int[] values = new int[n + 1]; values[0] = ref;
                    for (int j = 1; j <= n; j++) values[j] = b.readUnsignedShort();
                    bootstraps.add(values);
                }
                if (b.available() != 0) throw new IOException("trailing BootstrapMethods bytes");
            }
            String host = null;
            if (attrs.containsKey("NestHost")) {
                var h = input(attrs.get("NestHost")); host = ascii(className(pool, h.readUnsignedShort()));
                if (h.available() != 0) throw new IOException("trailing NestHost bytes");
            }
            return new Klass(name, parent, List.copyOf(interfaces), access, pool, List.copyOf(methods), List.copyOf(bootstraps), host,
                    classList(attrs.get("NestMembers"), pool), classList(attrs.get("PermittedSubclasses"), pool));
        }
    }
    static List<String> classList(byte[] bytes, Constant[] pool) throws IOException {
        if (bytes == null) return List.of();
        var in = input(bytes); List<String> out = new ArrayList<>(); int count = in.readUnsignedShort();
        for (int i = 0; i < count; i++) out.add(ascii(className(pool, in.readUnsignedShort())));
        if (in.available() != 0) throw new IOException("trailing class-list attribute bytes");
        return List.copyOf(out);
    }

    private static final int[] LENGTH = new int[202];
    static {
        Arrays.fill(LENGTH, 1);
        for (int op : new int[]{16,18,21,22,23,24,25,54,55,56,57,58,169,188}) LENGTH[op] = 2;
        for (int op = 153; op <= 168; op++) LENGTH[op] = 3;
        for (int op : new int[]{17,19,20,132,178,179,180,181,182,183,184,187,189,192,193,198,199}) LENGTH[op] = 3;
        LENGTH[197] = 4;
        for (int op : new int[]{185,186,200,201}) LENGTH[op] = 5;
    }
    static int u2(byte[] b, int i) { return (b[i] & 255) << 8 | b[i + 1] & 255; }
    static int i4(byte[] b, int i) { return (b[i] & 255) << 24 | (b[i + 1] & 255) << 16 | (b[i + 2] & 255) << 8 | b[i + 3] & 255; }
    public static boolean invoke(int op) { return op >= 182 && op <= 185; }
    public static List<Instruction> instructions(byte[] code) throws IOException {
        List<Instruction> out = new ArrayList<>();
        try {
            for (int i = 0; i < code.length;) {
                int op = code[i] & 255;
                if (op >= LENGTH.length) throw new IOException("reserved opcode: " + op);
                long length = LENGTH[op];
                if (op == 170 || op == 171) {
                    int start = (i + 4) & ~3;
                    if (op == 170) {
                        int low = i4(code, start + 4), high = i4(code, start + 8);
                        if (high < low) throw new IOException("reversed tableswitch range");
                        length = start - i + 12L + 4L * ((long)high - low + 1);
                    } else {
                        int count = i4(code, start + 4);
                        if (count < 0) throw new IOException("negative lookupswitch pairs");
                        length = start - i + 8L + 8L * count;
                    }
                } else if (op == 196) {
                    int next = code[i + 1] & 255;
                    if (!(next >= 21 && next <= 25 || next >= 54 && next <= 58 || next == 169 || next == 132)) throw new IOException("bad wide opcode");
                    length = next == 132 ? 6 : 4;
                }
                if (length > code.length - i) throw new IOException("truncated instruction");
                int constant = op == 18 ? code[i + 1] & 255
                        : op == 19 || op == 20 || op >= 178 && op <= 187 || op == 189 || op == 192 || op == 193 || op == 197 ? u2(code, i + 1) : 0;
                if (op == 188) constant = 0;
                out.add(new Instruction(i, op, constant)); i += (int)length;
            }
        } catch (IndexOutOfBoundsException e) { throw new IOException("truncated instruction", e); }
        return out;
    }

    /** All readers use this jar path: duplicate entries and the absence of a manifest are stops. */
    public static Map<String, byte[]> jar(Path file) throws IOException {
        localNames(file);
        Map<String, byte[]> out = new TreeMap<>();
        try (var zip = new ZipFile(file.toFile())) {
            var entries = zip.entries();
            while (entries.hasMoreElements()) {
                var e = entries.nextElement();
                try (var in = zip.getInputStream(e)) {
                    if (out.putIfAbsent(e.getName(), in.readAllBytes()) != null) throw new IOException("duplicate jar entry: " + e.getName());
                }
            }
        }
        if (!out.containsKey("META-INF/MANIFEST.MF")) throw new IOException("jar has no manifest: " + file.getFileName());
        return out;
    }

    /** ZipFile uses the central directory. Hold each referenced local header's name to it too (N77). */
    private static void localNames(Path file) throws IOException {
        try (var zip = new RandomAccessFile(file.toFile(), "r")) {
            long size = zip.length(), end = -1;
            for (long p = size - 22; p >= Math.max(0, size - 65557); p--) {
                zip.seek(p);
                if (little4(zip) == 0x06054b50L) {
                    zip.seek(p + 20);
                    if (p + 22 + little2(zip) == size) { end = p; break; }
                }
            }
            if (end < 0) throw new IOException("no ZIP end record");
            zip.seek(end + 10); long count = little2(zip);
            zip.seek(end + 16); long central = little4(zip);
            if (count == 65535 || central == 0xffffffffL) {
                zip.seek(end - 20);
                if (little4(zip) != 0x07064b50L) throw new IOException("no ZIP64 locator");
                little4(zip); long at = little8(zip);
                zip.seek(at);
                if (little4(zip) != 0x06064b50L) throw new IOException("no ZIP64 end record");
                zip.seek(at + 32); count = little8(zip);
                zip.seek(at + 48); central = little8(zip);
            }
            for (long i = 0; i < count; i++) {
                zip.seek(central);
                if (little4(zip) != 0x02014b50L) throw new IOException("bad ZIP central header");
                zip.seek(central + 20); long compressed = little4(zip), uncompressed = little4(zip);
                int nameLength = little2(zip), extraLength = little2(zip), commentLength = little2(zip);
                zip.seek(central + 42); long local = little4(zip);
                byte[] name = new byte[nameLength]; zip.readFully(name);
                byte[] extra = new byte[extraLength]; zip.readFully(extra);
                if (local == 0xffffffffL) {
                    boolean found = false;
                    for (int p = 0; p + 4 <= extra.length;) {
                        int kind = le2(extra, p), length = le2(extra, p + 2);
                        if (p + 4 + length > extra.length) throw new IOException("truncated ZIP extra field");
                        if (kind == 1) {
                            int offset = p + 4 + (uncompressed == 0xffffffffL ? 8 : 0) + (compressed == 0xffffffffL ? 8 : 0);
                            if (offset + 8 > p + 4 + length) throw new IOException("missing ZIP64 local offset");
                            local = le8(extra, offset); found = true; break;
                        }
                        p += 4 + length;
                    }
                    if (!found) throw new IOException("missing ZIP64 extra field");
                }
                zip.seek(local);
                if (little4(zip) != 0x04034b50L) throw new IOException("bad ZIP local header");
                zip.seek(local + 26); int localLength = little2(zip); little2(zip);
                byte[] localName = new byte[localLength]; zip.readFully(localName);
                if (!Arrays.equals(name, localName)) throw new IOException("ZIP local/central entry names differ");
                central += 46L + nameLength + extraLength + commentLength;
            }
        }
    }
    private static int little2(RandomAccessFile in) throws IOException { return in.readUnsignedByte() | in.readUnsignedByte() << 8; }
    private static long little4(RandomAccessFile in) throws IOException { return Integer.toUnsignedLong(little2(in) | little2(in) << 16); }
    private static long little8(RandomAccessFile in) throws IOException { return little4(in) | little4(in) << 32; }
    private static int le2(byte[] b, int p) { return b[p] & 255 | (b[p + 1] & 255) << 8; }
    private static long le8(byte[] b, int p) {
        long value = 0; for (int i = 0; i < 8; i++) value |= (long)(b[p + i] & 255) << (8 * i); return value;
    }

    public static Set<String> nests(Path jar, Set<String> declared) throws IOException { return NestReader.read(jar, declared); }
    /** Separate class loading makes use of the one nest reader observable without conflating it with format parsing. */
    static final class NestReader {
    static Set<String> read(Path jar, Set<String> declared) throws IOException {
        Map<String, Klass> classes = new TreeMap<>();
        for (var entry : jar(jar).entrySet()) if (entry.getKey().startsWith("achates/cli/") && entry.getKey().endsWith(".class")) {
            Klass cls = parse(entry.getValue());
            if (classes.putIfAbsent(cls.name, cls) != null) throw new IOException("duplicate class: " + cls.name);
        }
        Klass memo = classes.get(MEMO);
        if (memo == null) throw new IOException("nests' jar holds no " + MEMO);
        Method clinit = memo.methods.stream().filter(m -> m.name.equals("<clinit>")).findFirst().orElseThrow(() -> new IOException("no ExtractionMemo.<clinit>"));
        var seq = instructions(clinit.code);
        Set<String> found = new TreeSet<>(); boolean own = false;
        for (int i = 0; i < seq.size(); i++) {
            var insn = seq.get(i);
            if (insn.opcode == 179 && memo.member(insn.constant).name.equals("OWN_CLASSES")) {
                own = true;
                if (i < 1 || !(seq.get(i - 1).opcode == 184 || seq.get(i - 1).opcode == 185)) throw new IOException("OWN_CLASSES is not built by List.of");
                Member call = memo.member(seq.get(i - 1).constant);
                if (!call.owner.equals("java/util/List") || !call.name.equals("of")) throw new IOException("OWN_CLASSES is not built by List.of");
                int arity = (call.desc.length() - call.desc.replace("Ljava/lang/Object;", "").length()) / "Ljava/lang/Object;".length();
                if (call.desc.startsWith("([") || arity == 0 || i - 1 - arity < 0) throw new IOException("OWN_CLASSES is not made from class constants");
                for (int j = i - 1 - arity; j < i - 1; j++) {
                    if (!classLdc(memo, seq.get(j))) throw new IOException("OWN_CLASSES has a non-class element");
                    found.add(memo.cls(seq.get(j).constant));
                }
                break;
            }
        }
        if (!own) throw new IOException("no putstatic OWN_CLASSES in ExtractionMemo.<clinit>");
        for (Klass cls : classes.values()) {
            Set<Integer> direct = new HashSet<>();
            for (Method method : cls.methods) {
                var instructions = instructions(method.code);
                for (int i = 0; i < instructions.size(); i++) {
                    var insn = instructions.get(i);
                    if (insn.constant == 0) continue;
                    direct.add(insn.constant);
                    for (Reference ref : cls.follow(insn.constant, invoke(insn.opcode) ? "invoke" : "op" + insn.opcode)) {
                        if (!cls.member(ref.constant).equals(NEST_HASH)) continue;
                        if (insn.opcode != 184 || !ref.path.equals("invoke")) throw new IOException(cls.name + "." + method.name + method.desc + " references nestHash by " + ref.path);
                        if (i > 0 && classLdc(cls, instructions.get(i - 1))) found.add(cls.cls(instructions.get(i - 1).constant));
                        else if (!(new Member(cls.name, method.name, method.desc).equals(IDENTITY)
                                && instructions.stream().anyMatch(x -> ownClasses(cls, x))
                                && instructions.stream().noneMatch(x -> uncheckedClassLdc(cls, x))))
                            throw new IOException(cls.name + "." + method.name + method.desc + " calls nestHash without a class constant");
                    }
                }
            }
            for (int i = 1; i < cls.pool.length; i++) if (cls.pool[i] != null && (cls.pool[i].tag == 10 || cls.pool[i].tag == 11)
                    && cls.member(i).equals(NEST_HASH) && !direct.contains(i)) throw new IOException(cls.name + " holds an unreached nestHash constant");
        }
        Set<String> names = new TreeSet<>();
        for (String name : found) names.add(name.startsWith("achates/cli/") ? name.substring("achates/cli/".length()) : name);
        if (!names.equals(declared)) throw new IOException("nest set in main's compiled code is " + names + "; declared list is " + declared);
        return Collections.unmodifiableSet(names);
    }
    }

    static Object symbol(Klass cls, int index, Set<Integer> parents) throws IOException {
        if (!parents.add(index)) throw new IOException("cyclic bootstrap constant");
        try {
            Constant c = cls.constant(index);
            return switch (c.tag) {
                case 1,3,4,5,6 -> new Symbol(c.tag, List.of(c.value));
                case 7,8,16,19,20 -> new Symbol(c.tag, List.of(cls.utf(c.a)));
                case 9,10,11 -> new Symbol(c.tag, List.of(cls.member(index)));
                case 12 -> new Symbol(c.tag, List.of(cls.utf(c.a), cls.utf(c.b)));
                case 15 -> new Symbol(c.tag, List.of(c.a, symbol(cls, c.b, parents)));
                case 17,18 -> {
                    if (c.a < 0 || c.a >= cls.bootstraps.size()) throw new IOException("bad bootstrap index");
                    List<Object> bootstrap = new ArrayList<>();
                    for (int ref : cls.bootstraps.get(c.a)) bootstrap.add(symbol(cls, ref, parents));
                    yield new Symbol(c.tag, List.of(symbol(cls, c.b, parents), List.copyOf(bootstrap)));
                }
                default -> throw new IOException("unread constant kind " + c.tag);
            };
        } finally { parents.remove(index); }
    }
    static int target(Map<Integer,Integer> offsets, int offset) throws IOException {
        Integer target = offsets.get(offset); if (target == null) throw new IOException("branch/handler is not on an instruction boundary: " + offset);
        return target;
    }
    /** Instruction identities with resolved constants and branch indices, including the exception table; debug data is excluded. */
    public static List<CodeLine> code(Klass cls, Method method) throws IOException {
        byte[] bytes = method.code; List<Instruction> instructions = instructions(bytes);
        Map<Integer,Integer> offsets = new HashMap<>();
        for (int i = 0; i < instructions.size(); i++) offsets.put(instructions.get(i).offset, i);
        offsets.put(bytes.length, instructions.size()); List<CodeLine> lines = new ArrayList<>();
        for (Instruction instruction : instructions) {
            int op = instruction.opcode, p = instruction.offset; List<Object> args = new ArrayList<>();
            if (instruction.constant != 0) {
                args.add(symbol(cls, instruction.constant, new HashSet<>()));
                if (op == 19 || op == 20) op = 18;
                if (op == 197) args.add(bytes[p+3] & 255);
            } else if (op >= 26 && op <= 45) { args.add((op-26)%4); op = 21+(op-26)/4; }
            else if (op >= 59 && op <= 78) { args.add((op-59)%4); op = 54+(op-59)/4; }
            else if (op >= 21 && op <= 25 || op >= 54 && op <= 58 || op == 169 || op == 188) args.add(bytes[p+1] & 255);
            else if (op == 16) args.add((int)bytes[p+1]);
            else if (op == 17) args.add((int)(short)u2(bytes,p+1));
            else if (op == 132) { args.add(bytes[p+1] & 255); args.add((int)bytes[p+2]); }
            else if (op >= 153 && op <= 168 || op == 198 || op == 199) args.add(target(offsets,p+(short)u2(bytes,p+1)));
            else if (op == 200 || op == 201) { args.add(target(offsets,p+i4(bytes,p+1))); op -= 33; }
            else if (op == 196) {
                op = bytes[p+1] & 255; args.add(u2(bytes,p+2)); if (op == 132) args.add((int)(short)u2(bytes,p+4));
            } else if (op == 170 || op == 171) {
                int start = (p+4)&~3; args.add(target(offsets,p+i4(bytes,start)));
                List<Object> choices = new ArrayList<>();
                if (op == 170) {
                    int low = i4(bytes,start+4), high = i4(bytes,start+8); args.add(low); args.add(high);
                    for (long k = 0; k <= (long)high-low; k++) choices.add(target(offsets,p+i4(bytes,start+12+(int)k*4)));
                } else {
                    int count = i4(bytes,start+4);
                    for (int k = 0; k < count; k++) choices.add(List.of(i4(bytes,start+8+k*8),target(offsets,p+i4(bytes,start+12+k*8))));
                }
                args.add(List.copyOf(choices));
            }
            lines.add(new CodeLine(op,List.copyOf(args)));
        }
        for (Handler handler : method.handlers) lines.add(new CodeLine(-1,List.of(target(offsets,handler.start),target(offsets,handler.end),
                target(offsets,handler.target),handler.type == 0 ? "all" : symbol(cls,handler.type,new HashSet<>()))));
        return List.copyOf(lines);
    }
    static boolean classLdc(Klass cls, Instruction i) throws IOException { return (i.opcode == 18 || i.opcode == 19) && cls.constant(i.constant).tag == 7; }
    static boolean uncheckedClassLdc(Klass cls, Instruction i) { try { return classLdc(cls, i); } catch (IOException e) { throw new UncheckedIOException(e); } }
    static boolean ownClasses(Klass cls, Instruction i) {
        try { return i.opcode == 178 && cls.member(i.constant).name.equals("OWN_CLASSES"); }
        catch (IOException e) { throw new UncheckedIOException(e); }
    }
    public static void main(String[] args) {
        try {
            if (args.length != 2) throw new IOException("reader takes CLI_JAR and declared list X,Y,...");
            Set<String> declared = new TreeSet<>(List.of(args[1].split(",", -1)));
            if (declared.contains("")) throw new IOException("empty declared nest");
            System.out.println("nests: " + String.join(" ", nests(Path.of(args[0]), declared)));
        } catch (Throwable e) { System.out.println("STOP: the reader failed: " + e); System.exit(2); }
    }
}
