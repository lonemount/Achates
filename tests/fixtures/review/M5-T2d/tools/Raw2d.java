package review2d;

import java.io.ByteArrayInputStream;
import java.io.DataInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.net.URI;
import java.nio.charset.StandardCharsets;
import java.nio.file.DirectoryStream;
import java.nio.file.FileSystem;
import java.nio.file.FileSystems;
import java.nio.file.Files;
import java.nio.file.Path;
import java.security.MessageDigest;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HexFormat;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Objects;
import java.util.Set;
import java.util.TreeSet;
import java.util.regex.Pattern;

/**
 * The reviewer's second reading of the redesigned E3 (plan/M5-tasks.md on branch M5-T2a, "Task 2: the design", E3 and G; M5-T2d,
 * "Step 2"), written from the text and the JVMS without the branch's code: class files read raw (no ASM), JVMS 5.4.3.3 and 5.4.4
 * for each invokestatic, JVMS 5.5 for the classes a call can initialize. It prints the listing in the format of
 * docs/notes/m5-jdk-closure-step2.md ("Canonical listing"), so that the probe compares the two renders byte for byte. Since
 * M6-T2d the format line reads achates-jdk-closure/3 (docs/notes/m6-unsigned-closure.md); a listing with no Kotlin jar has no
 * other new line.
 *
 * Where the text leaves a reading open, this tool takes the one the builder's note states (step-0 notes R2-N1 to R2-N7): an
 * instruction's index is its one-based ordinal in the code, a `wide` form and its instruction are one instruction, the wide forms of
 * G's local instructions and goto_w are in G (they are the same instructions with a longer operand), every instruction is read
 * (dead code too), and every resolved invokestatic is followed, after an instruction outside G and in a blocked method too. The
 * texts of the outside-G reasons are the branch's (opcode names as ASM prints them); the decisions behind them are this tool's.
 *
 * A render throws Stop where the text says the render stops: an invokestatic that does not resolve in the image (no class, no
 * method, a Methodref to an interface, a class or member the caller cannot access).
 */
public final class Raw2d {
    public static final class Stop extends Exception {
        Stop(String why) { super(why); }
    }

    static final int ACC_PUBLIC = 0x0001, ACC_PRIVATE = 0x0002, ACC_PROTECTED = 0x0004, ACC_STATIC = 0x0008,
            ACC_SYNCHRONIZED = 0x0020, ACC_NATIVE = 0x0100, ACC_INTERFACE = 0x0200, ACC_ABSTRACT = 0x0400;
    static final String ARRAYCOPY = "java/lang/System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V";

    /** One class file: header, constant pool, methods (with their code), nest attributes. */
    static final class RawClass {
        String name, sup, module;
        String[] itfs;
        int access;
        int[] tags;
        Object[] vals;
        final Map<String, RawMethod> methods = new LinkedHashMap<>();
        String nestHost;
        final Set<String> nestMembers = new TreeSet<>();
        boolean isInterface() { return (access & ACC_INTERFACE) != 0; }
        String utf(int i) { return (String) vals[i]; }
        String className(int i) { return utf((Integer) vals[i]); }
        String pkg() { int s = name.lastIndexOf('/'); return s < 0 ? "" : name.substring(0, s); }
    }

    static final class RawMethod {
        RawClass owner;
        int access;
        String name, desc;
        byte[] code;
        int handlers;
        String id() { return owner.name + "#" + name + desc; }
    }

    static RawClass parse(byte[] b, String module) throws IOException {
        DataInputStream in = new DataInputStream(new ByteArrayInputStream(b));
        RawClass c = new RawClass();
        c.module = module;
        if (in.readInt() != 0xCAFEBABE) throw new IOException("not a class file");
        in.readUnsignedShort();
        in.readUnsignedShort();
        int n = in.readUnsignedShort();
        c.tags = new int[n];
        c.vals = new Object[n];
        for (int i = 1; i < n; i++) {
            int t = in.readUnsignedByte();
            c.tags[i] = t;
            switch (t) {
                case 1 -> c.vals[i] = in.readUTF();
                case 3 -> c.vals[i] = in.readInt();
                case 4 -> c.vals[i] = in.readFloat();
                case 5 -> c.vals[i++] = in.readLong();
                case 6 -> c.vals[i++] = in.readDouble();
                case 7, 8, 16, 19, 20 -> c.vals[i] = in.readUnsignedShort();
                case 9, 10, 11, 12, 17, 18 -> c.vals[i] = new int[] { in.readUnsignedShort(), in.readUnsignedShort() };
                case 15 -> c.vals[i] = new int[] { in.readUnsignedByte(), in.readUnsignedShort() };
                default -> throw new IOException("constant pool tag " + t);
            }
        }
        c.access = in.readUnsignedShort();
        c.name = c.className(in.readUnsignedShort());
        int s = in.readUnsignedShort();
        c.sup = s == 0 ? null : c.className(s);
        c.itfs = new String[in.readUnsignedShort()];
        for (int i = 0; i < c.itfs.length; i++) c.itfs[i] = c.className(in.readUnsignedShort());
        for (int f = in.readUnsignedShort(); f > 0; f--) {
            in.readUnsignedShort();
            in.readUnsignedShort();
            in.readUnsignedShort();
            skipAttributes(in);
        }
        for (int k = in.readUnsignedShort(); k > 0; k--) {
            RawMethod m = new RawMethod();
            m.owner = c;
            m.access = in.readUnsignedShort();
            m.name = c.utf(in.readUnsignedShort());
            m.desc = c.utf(in.readUnsignedShort());
            for (int a = in.readUnsignedShort(); a > 0; a--) {
                String an = c.utf(in.readUnsignedShort());
                int len = in.readInt();
                if (an.equals("Code")) {
                    in.readUnsignedShort();
                    in.readUnsignedShort();
                    m.code = new byte[in.readInt()];
                    in.readFully(m.code);
                    m.handlers = in.readUnsignedShort();
                    in.skipNBytes(8L * m.handlers);
                    skipAttributes(in);
                } else {
                    in.skipNBytes(len);
                }
            }
            c.methods.put(m.name + m.desc, m);
        }
        for (int a = in.readUnsignedShort(); a > 0; a--) {
            String an = c.utf(in.readUnsignedShort());
            int len = in.readInt();
            if (an.equals("NestHost")) {
                c.nestHost = c.className(in.readUnsignedShort());
            } else if (an.equals("NestMembers")) {
                for (int k = in.readUnsignedShort(); k > 0; k--) c.nestMembers.add(c.className(in.readUnsignedShort()));
            } else {
                in.skipNBytes(len);
            }
        }
        return c;
    }

    static void skipAttributes(DataInputStream in) throws IOException {
        for (int a = in.readUnsignedShort(); a > 0; a--) {
            in.readUnsignedShort();
            in.skipNBytes(in.readInt());
        }
    }

    // ---- the image ---------------------------------------------------------------------------------------------------

    private final Map<String, byte[]> synthetic; // null: the running JDK's jrt:/
    private final Map<String, RawClass> classes = new HashMap<>();
    private final String hash;
    private static FileSystem jrt;

    /** The running JDK's image (jrt:/), with the SHA-256 of its lib/modules. */
    public Raw2d() throws IOException {
        synthetic = null;
        try (InputStream in = Files.newInputStream(Path.of(System.getProperty("java.home"), "lib", "modules"))) {
            MessageDigest d = MessageDigest.getInstance("SHA-256");
            byte[] buf = new byte[1 << 16];
            for (int k; (k = in.read(buf)) > 0; ) d.update(buf, 0, k);
            hash = HexFormat.of().formatHex(d.digest());
        } catch (java.security.NoSuchAlgorithmException e) {
            throw new IllegalStateException(e);
        }
    }

    /** A synthetic image: class bytes by internal name, all in one module (as the branch's test image has it). */
    public Raw2d(Map<String, byte[]> image) {
        synthetic = Map.copyOf(image);
        hash = "synthetic-test-image";
    }

    RawClass cls(String name) throws Stop {
        RawClass c = classes.get(name);
        if (c != null) return c;
        try {
            if (synthetic != null) {
                byte[] b = synthetic.get(name);
                if (b != null) c = parse(b, "synthetic");
            } else {
                int s = name.lastIndexOf('/');
                if (s > 0 && !name.startsWith("[")) {
                    if (jrt == null) jrt = FileSystems.getFileSystem(URI.create("jrt:/"));
                    Path link = jrt.getPath("/packages", name.substring(0, s).replace('/', '.'));
                    if (Files.isDirectory(link)) {
                        try (DirectoryStream<Path> mods = Files.newDirectoryStream(link)) {
                            for (Path m : mods) {
                                Path f = jrt.getPath("/modules", m.getFileName().toString(), name + ".class");
                                if (Files.isRegularFile(f)) {
                                    if (c != null) throw new Stop("two modules hold " + name);
                                    c = parse(Files.readAllBytes(f), m.getFileName().toString());
                                }
                            }
                        }
                    }
                }
            }
        } catch (IOException e) {
            throw new Stop("cannot read " + name + ": " + e);
        }
        if (c == null) throw new Stop("no class " + name + " in the image");
        if (!c.name.equals(name)) throw new Stop("class file of " + name + " names " + c.name);
        classes.put(name, c);
        return c;
    }

    RawMethod method(String id) throws Stop {
        int h = id.indexOf('#');
        RawMethod m = cls(id.substring(0, h)).methods.get(id.substring(h + 1));
        if (m == null) throw new Stop("no method " + id);
        return m;
    }

    // ---- JVMS 5.4.4 and 5.4.3.3 ------------------------------------------------------------------------------------

    static boolean samePackage(RawClass a, RawClass b) {
        return a.pkg().equals(b.pkg()) && Objects.equals(a.module, b.module);
    }

    /**
     * JVMS 5.4.4, a class C accessible to D; the image's module graph is the running JDK's boot layer (the pinned JDK), or, once
     * {@link #useProgramLayer} has run, the program's boot layer ({@link #programLayer}).
     */
    static boolean classAccessible(RawClass c, RawClass d) {
        if (samePackage(c, d)) return true;
        if ((c.access & ACC_PUBLIC) == 0) return false;
        if (Objects.equals(c.module, d.module)) return true;
        if (programLayer != null) return programLayer.accessible(c.module, c.pkg().replace('/', '.'), d.module);
        Module cm = ModuleLayer.boot().findModule(c.module).orElse(null);
        Module dm = ModuleLayer.boot().findModule(d.module).orElse(null);
        return cm != null && dm != null && dm.canRead(cm) && cm.isExported(c.pkg().replace('/', '.'), dm);
    }

    /**
     * M12-S4. The program's boot layer, where this JVM's own is another. The program whose calls E3 lists is a class-path run with no
     * module option, so the modules its classes can reach are JEP 261's default layer; since M6-T2d-f1 F2 (a84636ae7) the branch asks
     * that layer and stops (`class inaccessible`) on a caller or a callee in a module outside it. run.sh --deep starts this JVM with
     * --add-modules ALL-SYSTEM to list every module's static methods, so ModuleLayer.boot() here holds modules the program's does not
     * (jdk.hotspot.agent, jdk.incubator.vector, jdk.internal.vm.ci, jdk.jcmd and others), and the reading above took their callers'
     * calls for accessible: 47 roots where the branch stops. The layer is not computed here and not taken from the branch: a child JVM
     * of the same java, with no module option, prints its own ModuleLayer.boot() (the modules, who reads whom, and Module.isExported
     * per package: an export or an open, to everyone or to a named module). No root is left out: a root of a module outside the layer
     * is rendered and compared as every other.
     */
    static final class ProgramLayer {
        final Set<String> modules = new TreeSet<>();
        final Set<String> reads = new java.util.HashSet<>();      // "<reader> <read>"
        final Set<String> exports = new java.util.HashSet<>();    // "<module> <package> *" or "<module> <package> <to>"

        boolean accessible(String cm, String pkg, String dm) {
            return modules.contains(cm) && modules.contains(dm) && reads.contains(dm + " " + cm)
                    && (exports.contains(cm + " " + pkg + " *") || exports.contains(cm + " " + pkg + " " + dm));
        }
    }

    static ProgramLayer programLayer;

    /** Reads the default boot layer from a child JVM without module options; this JVM's own layer must hold every module of it. */
    public static String useProgramLayer() throws IOException, InterruptedException {
        String java = ProcessHandle.current().info().command().orElseThrow(() -> new IOException("no command of this JVM"));
        Process p = new ProcessBuilder(java, "-XX:TieredStopAtLevel=1", "-XX:+UseSerialGC", "-XX:-UsePerfData", "-cp",
                System.getProperty("java.class.path"), "review2d.Raw2d", "--layer").redirectErrorStream(true).start();
        String out = new String(p.getInputStream().readAllBytes(), StandardCharsets.UTF_8);
        if (p.waitFor() != 0) throw new IOException("the child JVM of the program's layer failed: " + out);
        ProgramLayer l = new ProgramLayer();
        for (String line : out.split("\n")) {
            if (line.startsWith("module ")) l.modules.add(line.substring(7));
            else if (line.startsWith("reads ")) l.reads.add(line.substring(6));
            else if (line.startsWith("exports ")) l.exports.add(line.substring(8));
            else if (!line.isEmpty()) throw new IOException("the child JVM of the program's layer printed: " + line);
        }
        Set<String> own = new TreeSet<>();
        for (Module m : ModuleLayer.boot().modules()) own.add(m.getName());
        if (l.modules.isEmpty() || !l.modules.contains("java.base") || !own.containsAll(l.modules))
            throw new IOException("the program's layer " + l.modules + " is empty or holds a module this JVM's layer lacks " + own);
        programLayer = l;
        Set<String> outside = new TreeSet<>(own);
        outside.removeAll(l.modules);
        return l.modules.size() + " modules, of this JVM's " + own.size() + "; outside it: " + outside;
    }

    /** {@code --layer}: this JVM's boot layer, for {@link #useProgramLayer} (started with no module option). */
    public static void main(String[] args) {
        if (args.length != 1 || !args[0].equals("--layer")) { System.err.println("usage: Raw2d --layer"); System.exit(2); }
        StringBuilder out = new StringBuilder();
        List<Module> all = new ArrayList<>(ModuleLayer.boot().modules());
        all.sort(java.util.Comparator.comparing(Module::getName));
        for (Module m : all) {
            out.append("module ").append(m.getName()).append('\n');
            for (Module o : all) if (o != m && m.canRead(o)) out.append("reads ").append(m.getName()).append(' ').append(o.getName()).append('\n');
            for (String pkg : new TreeSet<>(m.getPackages())) {
                if (m.isExported(pkg)) { out.append("exports ").append(m.getName()).append(' ').append(pkg).append(" *\n"); continue; }
                for (Module o : all) if (o != m && m.isExported(pkg, o))
                    out.append("exports ").append(m.getName()).append(' ').append(pkg).append(' ').append(o.getName()).append('\n');
            }
        }
        System.out.print(out);
    }

    /** JVMS 5.4.4: the nest host of C; C itself when C names none (a host names itself). An invalid nest stops the render. */
    String nestHostOf(RawClass c) throws Stop {
        if (c.nestHost == null) return c.name;
        RawClass h = cls(c.nestHost);
        if (h.nestHost != null || !samePackage(h, c) || !h.nestMembers.contains(c.name)) throw new Stop("invalid nest of " + c.name);
        return h.name;
    }

    boolean isSubclass(RawClass d, String x) throws Stop {
        Set<String> seen = new TreeSet<>();
        for (RawClass k = d; ; k = cls(k.sup)) {
            if (!seen.add(k.name)) throw new Stop("cyclic superclasses of " + d.name);
            if (k.name.equals(x)) return true;
            if (k.sup == null) return false;
        }
    }

    boolean memberAccessible(RawMethod r, RawClass d) throws Stop {
        if ((r.access & ACC_PUBLIC) != 0) return true;
        if ((r.access & ACC_PRIVATE) != 0) return nestHostOf(r.owner).equals(nestHostOf(d));
        if (samePackage(r.owner, d)) return true;
        return (r.access & ACC_PROTECTED) != 0 && isSubclass(d, r.owner.name);
    }

    /** JVMS 5.4.3.3 for a Methodref of D: the class (5.4.3.1, with its access), step 1, step 2 (C and its superclasses), access. */
    RawMethod resolveStatic(RawClass d, String owner, String nameDesc) throws Stop {
        RawClass c = cls(owner);
        if (c.isInterface()) throw new Stop("Methodref names the interface " + owner);
        if (!classAccessible(c, d)) throw new Stop("class " + owner + " not accessible to " + d.name);
        Set<String> seen = new TreeSet<>();
        for (RawClass k = c; ; k = cls(k.sup)) {
            if (!seen.add(k.name)) throw new Stop("cyclic superclasses of " + owner);
            RawMethod m = k.methods.get(nameDesc);
            if (m != null) {
                if (!memberAccessible(m, d)) throw new Stop(m.id() + " not accessible to " + d.name);
                return m;
            }
            // Step 3 (the superinterfaces) finds only methods that are neither private nor static: never a static target, and
            // the render stops as for no method.
            if (k.sup == null) throw new Stop("no method " + owner + "#" + nameDesc);
        }
    }

    // ---- G -------------------------------------------------------------------------------------------------------------

    /** JVMS chapter 6, opcodes 0 to 201. */
    static final String[] OPS = ("nop aconst_null iconst_m1 iconst_0 iconst_1 iconst_2 iconst_3 iconst_4 iconst_5 lconst_0 lconst_1 "
            + "fconst_0 fconst_1 fconst_2 dconst_0 dconst_1 bipush sipush ldc ldc_w ldc2_w iload lload fload dload aload iload_0 "
            + "iload_1 iload_2 iload_3 lload_0 lload_1 lload_2 lload_3 fload_0 fload_1 fload_2 fload_3 dload_0 dload_1 dload_2 "
            + "dload_3 aload_0 aload_1 aload_2 aload_3 iaload laload faload daload aaload baload caload saload istore lstore fstore "
            + "dstore astore istore_0 istore_1 istore_2 istore_3 lstore_0 lstore_1 lstore_2 lstore_3 fstore_0 fstore_1 fstore_2 "
            + "fstore_3 dstore_0 dstore_1 dstore_2 dstore_3 astore_0 astore_1 astore_2 astore_3 iastore lastore fastore dastore "
            + "aastore bastore castore sastore pop pop2 dup dup_x1 dup_x2 dup2 dup2_x1 dup2_x2 swap iadd ladd fadd dadd isub lsub "
            + "fsub dsub imul lmul fmul dmul idiv ldiv fdiv ddiv irem lrem frem drem ineg lneg fneg dneg ishl lshl ishr lshr iushr "
            + "lushr iand land ior lor ixor lxor iinc i2l i2f i2d l2i l2f l2d f2i f2l f2d d2i d2l d2f i2b i2c i2s lcmp fcmpl fcmpg "
            + "dcmpl dcmpg ifeq ifne iflt ifge ifgt ifle if_icmpeq if_icmpne if_icmplt if_icmpge if_icmpgt if_icmple if_acmpeq "
            + "if_acmpne goto jsr ret tableswitch lookupswitch ireturn lreturn freturn dreturn areturn return getstatic putstatic "
            + "getfield putfield invokevirtual invokespecial invokestatic invokeinterface invokedynamic new newarray anewarray "
            + "arraylength athrow checkcast instanceof monitorenter monitorexit wide multianewarray ifnull ifnonnull goto_w jsr_w")
            .split(" ");

    static {
        if (OPS.length != 202 || !OPS[0xb8].equals("invokestatic") || !OPS[0xc4].equals("wide") || !OPS[0x84].equals("iinc")) {
            throw new IllegalStateException("opcode table");
        }
    }

    /** G's first five bullets and its returns, by mnemonic (the short forms are the same instructions). */
    static final Set<String> G = Set.of(
            "iconst_m1", "iconst_0", "iconst_1", "iconst_2", "iconst_3", "iconst_4", "iconst_5", "lconst_0", "lconst_1", "bipush",
            "sipush", "aconst_null",
            "iload", "lload", "aload", "istore", "lstore", "astore", "iinc",
            "pop", "pop2", "dup", "dup_x1", "dup_x2", "dup2", "dup2_x1", "dup2_x2", "swap",
            "iadd", "ladd", "isub", "lsub", "imul", "lmul", "idiv", "ldiv", "irem", "lrem", "ineg", "lneg", "ishl", "lshl", "ishr",
            "lshr", "iushr", "lushr", "iand", "land", "ior", "lor", "ixor", "lxor", "lcmp", "i2l", "l2i", "i2b", "i2c", "i2s",
            "ifeq", "ifne", "iflt", "ifge", "ifgt", "ifle", "if_icmpeq", "if_icmpne", "if_icmplt", "if_icmpge", "if_icmpgt",
            "if_icmple", "ifnull", "ifnonnull", "goto", "tableswitch", "lookupswitch",
            "iaload", "laload", "baload", "caload", "saload", "iastore", "lastore", "bastore", "castore", "sastore", "arraylength",
            "ireturn", "lreturn", "areturn", "return");
    static final Pattern PRIM_ARRAY = Pattern.compile("\\[+[ZBCSIJ]");
    /** newarray's atype for boolean, char, byte, short, int, long (JVMS 6.5, newarray). */
    static final Set<Integer> NEWARRAY_G = Set.of(4, 5, 8, 9, 10, 11);

    static int u1(byte[] c, int i) { return c[i] & 0xff; }
    static int u2(byte[] c, int i) { return (c[i] & 0xff) << 8 | c[i + 1] & 0xff; }
    static int s4(byte[] c, int i) { return (c[i] & 0xff) << 24 | (c[i + 1] & 0xff) << 16 | (c[i + 2] & 0xff) << 8 | c[i + 3] & 0xff; }

    /** The length of the instruction at pc (JVMS chapter 6; wide with its instruction is one). */
    static int length(byte[] code, int pc) {
        int op = u1(code, pc);
        if (op == 0xaa) {
            int p = pc + 4 & ~3;
            return p + 12 + 4 * (s4(code, p + 8) - s4(code, p + 4) + 1) - pc;
        }
        if (op == 0xab) {
            int p = pc + 4 & ~3;
            return p + 8 + 8 * s4(code, p + 4) - pc;
        }
        if (op == 0xc4) return u1(code, pc + 1) == 0x84 ? 6 : 4;
        if (op >= 0x99 && op <= 0xa8 || op == 0xc6 || op == 0xc7) return 3;
        if (op == 0xc8 || op == 0xc9) return 5;
        if (op >= OPS.length) throw new IllegalArgumentException("opcode " + op);
        return switch (OPS[op]) {
            case "bipush", "ldc", "iload", "lload", "fload", "dload", "aload", "istore", "lstore", "fstore", "dstore", "astore",
                    "ret", "newarray" -> 2;
            case "sipush", "ldc_w", "ldc2_w", "iinc", "getstatic", "putstatic", "getfield", "putfield", "invokevirtual",
                    "invokespecial", "invokestatic", "new", "anewarray", "checkcast", "instanceof" -> 3;
            case "multianewarray" -> 4;
            case "invokeinterface", "invokedynamic" -> 5;
            default -> 1;
        };
    }

    /** The mnemonic as the branch prints it: the base form of a short or wide instruction, ldc for its three forms. */
    static String base(String mn) {
        if (mn.matches("[ilfda](load|store)_[0-3]")) return mn.substring(0, mn.length() - 2);
        return switch (mn) {
            case "ldc_w", "ldc2_w" -> "ldc";
            case "goto_w" -> "goto";
            case "jsr_w" -> "jsr";
            default -> mn;
        };
    }

    record Scan(String verdict, Set<String> calls, Set<String> clones) {}

    private final Map<String, Scan> scans = new HashMap<>();

    Scan scan(RawMethod m) throws Stop {
        Scan known = scans.get(m.id());
        if (known != null) return known;
        Scan s = read(m);
        scans.put(m.id(), s);
        return s;
    }

    /** G method by method: System.arraycopy, or code, not synchronized, no handler, every instruction in G. */
    Scan read(RawMethod m) throws Stop {
        Set<String> calls = new TreeSet<>(), clones = new TreeSet<>();
        if ((m.access & ACC_NATIVE) != 0) {
            return new Scan(m.id().equals(ARRAYCOPY) ? "System.arraycopy" : "outside-G native", calls, clones);
        }
        String first = null;
        if (m.code == null || m.code.length == 0) first = "no-code";
        else if ((m.access & ACC_SYNCHRONIZED) != 0) first = "synchronized";
        else if (m.handlers > 0) first = "exception-handler";
        RawClass c = m.owner;
        byte[] code = m.code == null ? new byte[0] : m.code;
        int ordinal = 0;
        for (int pc = 0; pc < code.length; pc += length(code, pc)) {
            ordinal++;
            String why = instruction(c, code, pc, ordinal, calls, clones);
            if (why != null && first == null) first = "instruction=" + ordinal + " " + why;
        }
        return new Scan(first == null ? "in-G" : "outside-G " + first, calls, clones);
    }

    static final String[] KINDS = { "", "", "", "Integer", "Float", "Long", "Double", "Type", "String", "", "", "", "", "", "",
            "Handle", "Type", "ConstantDynamic" };

    /** Null when the instruction is in G (its edge or clone recorded), else the reason. */
    String instruction(RawClass c, byte[] code, int pc, int ordinal, Set<String> calls, Set<String> clones) throws Stop {
        String mn = OPS[u1(code, pc)];
        if (mn.equals("wide")) {
            String w = OPS[u1(code, pc + 1)];
            return G.contains(w) ? null : base(w);
        }
        if (G.contains(base(mn))) return null;
        switch (mn) {
            case "ldc", "ldc_w", "ldc2_w" -> {
                int tag = c.tags[mn.equals("ldc") ? u1(code, pc + 1) : u2(code, pc + 1)];
                return tag == 3 || tag == 5 ? null : "ldc " + KINDS[tag];
            }
            case "newarray" -> {
                int t = u1(code, pc + 1);
                return NEWARRAY_G.contains(t) ? null : "newarray type=" + t;
            }
            case "checkcast" -> {
                String t = c.className(u2(code, pc + 1));
                return PRIM_ARRAY.matcher(t).matches() ? null : "checkcast " + t;
            }
            case "invokestatic" -> {
                int idx = u2(code, pc + 1);
                if (c.tags[idx] == 11) return "invokestatic InterfaceMethodref";
                int[] r = (int[]) c.vals[idx];
                int[] nat = (int[]) c.vals[r[1]];
                RawMethod t = resolveStatic(c, c.className(r[0]), c.utf(nat[0]) + c.utf(nat[1]));
                if ((t.access & ACC_STATIC) == 0) return "invokestatic non-static " + t.id();
                calls.add(t.id());
                return null;
            }
            case "invokevirtual" -> {
                int idx = u2(code, pc + 1);
                String ref = memberRef(c, idx, "#", "");
                int[] r = (int[]) c.vals[idx];
                int[] nat = (int[]) c.vals[r[1]];
                String owner = c.className(r[0]);
                if (c.tags[idx] == 10 && PRIM_ARRAY.matcher(owner).matches()
                        && (c.utf(nat[0]) + c.utf(nat[1])).equals("clone()Ljava/lang/Object;")) {
                    clones.add("instruction=" + ordinal + " " + ref);
                    return null;
                }
                return "invokevirtual " + ref;
            }
            case "invokespecial", "invokeinterface" -> {
                return mn + " " + memberRef(c, u2(code, pc + 1), "#", "");
            }
            case "getstatic", "putstatic", "getfield", "putfield" -> {
                return mn + " " + memberRef(c, u2(code, pc + 1), ".", ":");
            }
            case "new", "anewarray", "instanceof" -> {
                return mn + " " + c.className(u2(code, pc + 1));
            }
            default -> {
                return base(mn);
            }
        }
    }

    static String memberRef(RawClass c, int idx, String sep, String descSep) {
        int[] r = (int[]) c.vals[idx];
        int[] nat = (int[]) c.vals[r[1]];
        return c.className(r[0]) + sep + c.utf(nat[0]) + descSep + c.utf(nat[1]);
    }

    // ---- JVMS 5.5: the classes a call can initialize --------------------------------------------------------------------

    /** C, its superclasses, and the superinterfaces that declare a method neither abstract nor static (<clinit> is static). */
    void initializes(String name, Set<String> out) throws Stop {
        RawClass c = cls(name);
        out.add(c.name);
        if (c.isInterface()) return;
        if (c.sup != null) initializes(c.sup, out);
        for (String i : c.itfs) defaults(i, out, new TreeSet<>());
    }

    void defaults(String name, Set<String> out, Set<String> seen) throws Stop {
        if (!seen.add(name)) return;
        RawClass i = cls(name);
        for (String p : i.itfs) defaults(p, out, seen);
        for (RawMethod m : i.methods.values()) {
            if (!m.name.equals("<clinit>") && (m.access & (ACC_STATIC | ACC_ABSTRACT)) == 0) {
                out.add(i.name);
                return;
            }
        }
    }

    // ---- the listing ------------------------------------------------------------------------------------------------------

    /** The listing of the roots (internal ids owner#nameDesc), canonical: sorted, one fact per line. */
    public String render(List<String> requested) throws Stop {
        List<String> roots = requested.stream().distinct().sorted().toList();
        if (roots.isEmpty() || roots.size() > 63) throw new IllegalArgumentException("1..63 roots");
        TreeSet<String> facts = new TreeSet<>();
        facts.add("format achates-jdk-closure/3"); // M6-T2d: format 3 (docs/notes/m6-unsigned-closure.md); G's lines unchanged
        facts.add("jdk " + System.getProperty("java.runtime.version"));
        facts.add("vendor " + System.getProperty("java.vendor"));
        facts.add("image-sha256 " + hash);
        for (int i = 0; i < roots.size(); i++) {
            String row = String.format(Locale.ROOT, "%02d", i);
            RawMethod root = method(roots.get(i));
            if ((root.access & ACC_STATIC) == 0) throw new Stop("root is not static: " + roots.get(i));
            facts.add("root " + row + " " + root.id() + " class-flags=" + flags(root.owner.access) + " method-flags="
                    + flags(root.access));
            Set<String> closure = new TreeSet<>(), init = new TreeSet<>();
            ArrayDeque<String> todo = new ArrayDeque<>(List.of(root.id()));
            boolean admitted = true;
            while (!todo.isEmpty()) {
                String id = todo.poll();
                if (!closure.add(id)) continue;
                RawMethod m = method(id);
                Scan s = scan(m);
                facts.add("method " + row + " " + id + " " + s.verdict());
                admitted &= !s.verdict().startsWith("outside-G");
                for (String k : s.clones()) facts.add("clone " + row + " " + id + " " + k);
                todo.addAll(s.calls());
                initializes(m.owner.name, init); // JVMS 5.5: invokestatic initializes the class that declares the method
            }
            for (String k : init) facts.add("initialize " + row + " " + k);
            facts.add("verdict " + row + " " + (admitted ? "admitted" : "blocked"));
        }
        return String.join("\n", facts) + "\n";
    }

    static String flags(int v) { return String.format(Locale.ROOT, "0x%04x", v); }

    /** The static methods of a module of the running image (jrt:/), but <clinit>: the roots of run.sh --deep's comparison. */
    public static List<String> statics(String module) throws IOException {
        if (jrt == null) jrt = FileSystems.getFileSystem(URI.create("jrt:/"));
        List<String> out = new ArrayList<>();
        List<Path> files;
        try (var walk = Files.walk(jrt.getPath("/modules", module))) {
            files = walk.filter(p -> p.toString().endsWith(".class") && !p.getFileName().toString().equals("module-info.class"))
                    .sorted().toList();
        }
        for (Path f : files) {
            RawClass c = parse(Files.readAllBytes(f), module);
            for (RawMethod m : c.methods.values()) {
                if ((m.access & ACC_STATIC) != 0 && !m.name.equals("<clinit>")) out.add(m.id());
            }
        }
        return out;
    }

    public static byte[] utf8(String s) { return s.getBytes(StandardCharsets.UTF_8); }
}
