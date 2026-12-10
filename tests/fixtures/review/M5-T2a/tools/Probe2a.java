package review;

import achates.fixture.Assembler;
import java.io.ByteArrayInputStream;
import java.io.DataInputStream;
import java.io.IOException;
import java.io.UncheckedIOException;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.net.URI;
import java.net.URL;
import java.net.URLClassLoader;
import java.nio.charset.StandardCharsets;
import java.nio.file.DirectoryStream;
import java.nio.file.FileSystem;
import java.nio.file.FileSystems;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Objects;
import java.util.Optional;
import java.util.Set;
import java.util.TreeMap;
import java.util.TreeSet;
import java.util.concurrent.Callable;
import java.util.regex.Pattern;
import java.util.stream.Stream;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.ConstantDynamic;
import org.objectweb.asm.Handle;
import org.objectweb.asm.Label;
import org.objectweb.asm.MethodVisitor;
import org.objectweb.asm.Opcodes;

/**
 * Review M5-T2a, step 0: probes of "Task 2: the design" (plan/M5-tasks.md), written from the design text, the promise texts and the
 * JVMS alone. Round 1 attacked the first form (E3 over every edge, initializers included); round 2 attacks the redesign of decision
 * "M5-T2a redesign": E3 is a closed grammar G over each row's closure by {@code invokestatic} edges alone, with the class
 * initializers left to {@code clinit_ok}, and E2 is L19's link with the row in place of an analysed method.
 *
 * <p>Modes:
 * <ul>
 *   <li>{@code --g [<g-closure.txt>]}: a second reading of the redesigned E3 for the 35 rows of E1, over the pinned JDK's own class
 *       files ({@code jrt:/}). The class files are read by this tool's own parser, not by ASM, so the instructions are the raw ones
 *       ({@code ldc} and {@code ldc_w}, the short forms, {@code wide}, {@code goto_w}) and a constant is read by its constant pool tag.
 *       Resolution is JVMS 5.4.3.3 for a {@code Methodref} (step 1: the class is not an interface; the class, then its
 *       superclasses), with the access of 5.4.4 (the class, by its module's exports; the member, nestmates included). The closure is
 *       the row and every method that an {@code invokestatic} of a method of the closure resolves to, whatever else the method holds;
 *       each method gets its verdict (in G, the named native, or its first instruction outside G, by its ordinal from 1 and its
 *       offset). With the note's output ({@code docs/notes/m5-t2a-redesign/g-closure.txt}), the readings are compared row by row.
 *   <li>{@code --g-image <out dir>}: G over every static method of the image (run.sh --deep), with the counts of the constructs on
 *       which two readings of the text can differ; writes the ids of java.base's static methods for the note's {@code --ids}.
 *   <li>{@code --plant}: planted closures, one per clause or reading the round asks about, each generated here (ASM), read by G and
 *       by the other reading, and run on the pinned JVM in a loader of its own.
 *   <li>{@code --init <class path>}: which classes of the rows the pinned JVM initializes before the main class (round 1).
 *   <li>{@code --e2 <set dir> <out dir>}: the E2 probes {@code FakeMath.asm}, {@code NarrowFill.asm}, {@code ZBool.asm} and the
 *       generated {@code ItfAbs}, on the pinned JVM from a class path directory; the class files go to the out dir for
 *       {@code achates extract} (round 1).
 * </ul>
 */
public final class Probe2a implements Opcodes {
  private Probe2a() {}

  /** E1, exactly: declaring class, name, descriptor. */
  static final List<String> ROWS;

  static {
    List<String> r = new ArrayList<>();
    r.add("java/lang/System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V");
    for (String m : List.of("abs(I)I", "abs(J)J", "min(II)I", "min(JJ)J", "max(II)I", "max(JJ)J")) {
      r.add("java/lang/Math#" + m);
    }
    for (String m : List.of("numberOfLeadingZeros(I)I", "numberOfTrailingZeros(I)I", "bitCount(I)I", "rotateLeft(II)I", "rotateRight(II)I")) {
      r.add("java/lang/Integer#" + m);
    }
    for (String m : List.of("numberOfLeadingZeros(J)I", "numberOfTrailingZeros(J)I", "bitCount(J)I", "rotateLeft(JI)J", "rotateRight(JI)J")) {
      r.add("java/lang/Long#" + m);
    }
    for (String t : List.of("I", "J", "B", "S", "C", "Z")) {
      r.add("java/util/Arrays#fill([" + t + t + ")V");
      r.add("java/util/Arrays#fill([" + t + "II" + t + ")V");
      r.add("java/util/Arrays#copyOf([" + t + "I)[" + t);
    }
    ROWS = List.copyOf(r);
  }

  static final String ARRAYCOPY = "java/lang/System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V";

  /**
   * Static methods of the image beside E1: the three that the note finds G alone admits (Integer.hashCode, Integer.sum,
   * Boolean.hashCode), a method that G admits and that never returns on one input (TreeInfo.firstFlag(0L): flag shifts to 0 after 64
   * steps), and the one static method of java.base on which a reading by ASM and a raw reading differ (SingleByte.initC2B: wide iinc).
   */
  static final List<String> BEYOND = List.of("java/lang/Integer#hashCode(I)I", "java/lang/Integer#sum(II)I",
      "java/lang/Boolean#hashCode(Z)I", "com/sun/tools/javac/tree/TreeInfo#firstFlag(J)J", "sun/nio/cs/SingleByte#initC2B([C[C[C[C)V");

  public static void main(String[] args) throws Exception {
    switch (args[0]) {
      case "--g" -> g(args.length > 1 ? Path.of(args[1]) : null);
      case "--g-image" -> gImage(Path.of(args[1]));
      case "--plant" -> plant();
      case "--init" -> init(args[1]);
      case "--e2" -> e2(Path.of(args[1]), Path.of(args[2]));
      default -> throw new IllegalArgumentException(args[0]);
    }
  }

  // ======================================================================================== class files, read raw

  /** One class file: its header, its constant pool, its methods with their code, its nest. */
  static final class RawClass {
    String name;
    String sup;
    String[] itfs;
    int access;
    int version;
    String module; // the image's module; null for a planted class (an unnamed module)
    int[] tags;
    Object[] vals;
    final Map<String, RawMethod> methods = new LinkedHashMap<>();
    String nestHost;
    final Set<String> nestMembers = new TreeSet<>();

    boolean isInterface() {
      return (access & ACC_INTERFACE) != 0;
    }

    String utf(int i) {
      return (String) vals[i];
    }

    String className(int i) {
      return utf((Integer) vals[i]);
    }

    String pkg() {
      int s = name.lastIndexOf('/');
      return s < 0 ? "" : name.substring(0, s);
    }
  }

  static final class RawMethod {
    RawClass owner;
    int access;
    String name;
    String desc;
    byte[] code;
    int handlers;

    String id() {
      return owner.name + "#" + name + desc;
    }
  }

  static RawClass parse(byte[] b, String module) throws IOException {
    DataInputStream in = new DataInputStream(new ByteArrayInputStream(b));
    RawClass c = new RawClass();
    c.module = module;
    in.readInt();
    in.readUnsignedShort();
    c.version = in.readUnsignedShort();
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
        case 9, 10, 11, 12, 17, 18 -> c.vals[i] = new int[] {in.readUnsignedShort(), in.readUnsignedShort()};
        case 15 -> c.vals[i] = new int[] {in.readUnsignedByte(), in.readUnsignedShort()};
        default -> throw new IOException("constant pool tag " + t);
      }
    }
    c.access = in.readUnsignedShort();
    c.name = c.className(in.readUnsignedShort());
    int s = in.readUnsignedShort();
    c.sup = s == 0 ? null : c.className(s);
    c.itfs = new String[in.readUnsignedShort()];
    for (int i = 0; i < c.itfs.length; i++) {
      c.itfs[i] = c.className(in.readUnsignedShort());
    }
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
        for (int k = in.readUnsignedShort(); k > 0; k--) {
          c.nestMembers.add(c.className(in.readUnsignedShort()));
        }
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

  static final FileSystem JRT = FileSystems.getFileSystem(URI.create("jrt:/"));
  /** Planted classes (--plant), read before the image. */
  static final Map<String, byte[]> PLANTS = new LinkedHashMap<>();
  static final Map<String, Optional<RawClass>> CLASSES = new HashMap<>();

  static RawClass cls(String name) {
    Optional<RawClass> c = CLASSES.get(name);
    if (c == null) {
      c = Optional.ofNullable(load(name));
      CLASSES.put(name, c);
    }
    return c.orElse(null);
  }

  static RawClass load(String name) {
    try {
      if (PLANTS.containsKey(name)) {
        return parse(PLANTS.get(name), null);
      }
      int s = name.lastIndexOf('/');
      if (name.startsWith("[") || s < 0) {
        return null;
      }
      Path link = JRT.getPath("/packages", name.substring(0, s).replace('/', '.'));
      if (!Files.isDirectory(link)) {
        return null;
      }
      try (DirectoryStream<Path> mods = Files.newDirectoryStream(link)) {
        for (Path m : mods) {
          Path f = JRT.getPath("/modules", m.getFileName().toString(), name + ".class");
          if (Files.exists(f)) {
            return parse(Files.readAllBytes(f), m.getFileName().toString());
          }
        }
      }
      return null;
    } catch (IOException e) {
      throw new UncheckedIOException(e);
    }
  }

  // ---------------------------------------------------------------- JVMS 5.4.3.3 and 5.4.4, for an invokestatic

  static boolean samePackage(RawClass a, RawClass b) {
    return a.pkg().equals(b.pkg()) && Objects.equals(a.module, b.module);
  }

  /** JVMS 5.4.4: class c is accessible to d. The image's modules are read from the running JDK, which is the pinned one. */
  static boolean classAccessible(RawClass c, RawClass d) {
    if (samePackage(c, d)) {
      return true;
    }
    if ((c.access & ACC_PUBLIC) == 0) {
      return false;
    }
    if (Objects.equals(c.module, d.module)) {
      return true;
    }
    if (c.module == null) {
      return false;
    }
    Module cm = ModuleLayer.boot().findModule(c.module).orElse(null);
    if (cm == null) {
      return false;
    }
    String pkg = c.pkg().replace('/', '.');
    if (d.module == null) {
      return cm.isExported(pkg);
    }
    Module dm = ModuleLayer.boot().findModule(d.module).orElse(null);
    return dm != null && dm.canRead(cm) && cm.isExported(pkg, dm);
  }

  /** JVMS 5.4.4: the nest host of c, or c itself when its NestHost does not name it back from the same run-time package. */
  static String nestHostOf(RawClass c) {
    if (c.nestHost == null) {
      return c.name;
    }
    RawClass h = cls(c.nestHost);
    return h != null && samePackage(h, c) && h.nestMembers.contains(c.name) ? h.name : c.name;
  }

  static boolean isSubclass(RawClass d, RawClass x) {
    for (RawClass k = d; k != null; k = k.sup == null ? null : cls(k.sup)) {
      if (k.name.equals(x.name)) {
        return true;
      }
    }
    return false;
  }

  /** The readings of the text that this tool can print beside its own (--plant, --g-image). */
  enum Alt { NONE, NO_STEP1, NO_CLASS_ACCESS, NO_NESTMATES }

  /** JVMS 5.4.4 for the resolved method r and the calling class d; a member of a nestmate counts (Java 11). */
  static boolean memberAccessible(RawMethod r, RawClass d, Alt alt) {
    RawClass x = r.owner;
    if ((r.access & ACC_PUBLIC) != 0) {
      return true;
    }
    if ((r.access & ACC_PRIVATE) != 0) {
      return x.name.equals(d.name) || alt != Alt.NO_NESTMATES && nestHostOf(x).equals(nestHostOf(d));
    }
    return samePackage(x, d) || (r.access & ACC_PROTECTED) != 0 && isSubclass(d, x);
  }

  record Res(RawMethod m, String why, boolean stop) {}

  /**
   * JVMS 5.4.3.3 for the Methodref of an invokestatic in d, and the instruction's own linking checks: the method that it runs, or
   * why there is none. {@code stop} marks a reference that does not resolve (the design: "the render ... stops on one that it
   * cannot resolve"); the others are a resolved reference that the JVM refuses at the instruction.
   */
  static Res resolveStatic(RawClass d, String owner, String nameDesc, Alt alt) {
    RawClass c = cls(owner);
    if (c == null) {
      return new Res(null, "no class " + owner + " in the image: NoClassDefFoundError", true);
    }
    if (alt != Alt.NO_CLASS_ACCESS && !classAccessible(c, d)) {
      return new Res(null, "the class " + owner + " is not accessible to " + d.name + ": IllegalAccessError (JVMS 5.4.4)", true);
    }
    if (alt != Alt.NO_STEP1 && c.isInterface()) {
      return new Res(null, "a Methodref to the interface " + owner + ": IncompatibleClassChangeError (JVMS 5.4.3.3, step 1)", true);
    }
    RawMethod m = null;
    for (RawClass k = c; k != null && m == null; k = k.sup == null ? null : cls(k.sup)) {
      m = k.methods.get(nameDesc);
    }
    if (m == null) {
      return new Res(null, "no method " + nameDesc + " in " + owner + " or its superclasses: NoSuchMethodError (JVMS 5.4.3.3)", true);
    }
    if (!memberAccessible(m, d, alt)) {
      return new Res(null, m.id() + " is not accessible to " + d.name + ": IllegalAccessError (JVMS 5.4.4)", true);
    }
    if ((m.access & ACC_STATIC) == 0) {
      return new Res(null, "the resolved method " + m.id() + " is not static: IncompatibleClassChangeError", false);
    }
    return new Res(m, null, false);
  }

  // ---------------------------------------------------------------- the instructions, raw

  /** JVMS chapter 6, by opcode 0 to 201. */
  static final String[] OPS = ("nop aconst_null iconst_m1 iconst_0 iconst_1 iconst_2 iconst_3 iconst_4 iconst_5 lconst_0 lconst_1 "
      + "fconst_0 fconst_1 fconst_2 dconst_0 dconst_1 bipush sipush ldc ldc_w ldc2_w iload lload fload dload aload iload_0 iload_1 "
      + "iload_2 iload_3 lload_0 lload_1 lload_2 lload_3 fload_0 fload_1 fload_2 fload_3 dload_0 dload_1 dload_2 dload_3 aload_0 "
      + "aload_1 aload_2 aload_3 iaload laload faload daload aaload baload caload saload istore lstore fstore dstore astore istore_0 "
      + "istore_1 istore_2 istore_3 lstore_0 lstore_1 lstore_2 lstore_3 fstore_0 fstore_1 fstore_2 fstore_3 dstore_0 dstore_1 "
      + "dstore_2 dstore_3 astore_0 astore_1 astore_2 astore_3 iastore lastore fastore dastore aastore bastore castore sastore pop "
      + "pop2 dup dup_x1 dup_x2 dup2 dup2_x1 dup2_x2 swap iadd ladd fadd dadd isub lsub fsub dsub imul lmul fmul dmul idiv ldiv fdiv "
      + "ddiv irem lrem frem drem ineg lneg fneg dneg ishl lshl ishr lshr iushr lushr iand land ior lor ixor lxor iinc i2l i2f i2d "
      + "l2i l2f l2d f2i f2l f2d d2i d2l d2f i2b i2c i2s lcmp fcmpl fcmpg dcmpl dcmpg ifeq ifne iflt ifge ifgt ifle if_icmpeq "
      + "if_icmpne if_icmplt if_icmpge if_icmpgt if_icmple if_acmpeq if_acmpne goto jsr ret tableswitch lookupswitch ireturn "
      + "lreturn freturn dreturn areturn return getstatic putstatic getfield putfield invokevirtual invokespecial invokestatic "
      + "invokeinterface invokedynamic new newarray anewarray arraylength athrow checkcast instanceof monitorenter monitorexit wide "
      + "multianewarray ifnull ifnonnull goto_w jsr_w").split(" ");

  static {
    if (OPS.length != 202 || !OPS[0xb8].equals("invokestatic") || !OPS[0xc4].equals("wide")) {
      throw new IllegalStateException("opcode table");
    }
  }

  /** G's instructions that need no operand read (the design's list, by mnemonic). */
  static final Set<String> G_PLAIN = Set.of(
      "iconst_m1", "iconst_0", "iconst_1", "iconst_2", "iconst_3", "iconst_4", "iconst_5", "lconst_0", "lconst_1", "bipush", "sipush",
      "aconst_null",
      "iload", "lload", "aload", "istore", "lstore", "astore", "iinc",
      "iload_0", "iload_1", "iload_2", "iload_3", "lload_0", "lload_1", "lload_2", "lload_3", "aload_0", "aload_1", "aload_2", "aload_3",
      "istore_0", "istore_1", "istore_2", "istore_3", "lstore_0", "lstore_1", "lstore_2", "lstore_3", "astore_0", "astore_1",
      "astore_2", "astore_3",
      "pop", "pop2", "dup", "dup_x1", "dup_x2", "dup2", "dup2_x1", "dup2_x2", "swap",
      "iadd", "ladd", "isub", "lsub", "imul", "lmul", "idiv", "ldiv", "irem", "lrem", "ineg", "lneg", "ishl", "lshl", "ishr", "lshr",
      "iushr", "lushr", "iand", "land", "ior", "lor", "ixor", "lxor", "lcmp", "i2l", "l2i", "i2b", "i2c", "i2s",
      "ifeq", "ifne", "iflt", "ifge", "ifgt", "ifle", "if_icmpeq", "if_icmpne", "if_icmplt", "if_icmpge", "if_icmpgt", "if_icmple",
      "ifnull", "ifnonnull", "goto", "tableswitch", "lookupswitch",
      "iaload", "laload", "baload", "caload", "saload", "iastore", "lastore", "bastore", "castore", "sastore", "arraylength",
      "ireturn", "lreturn", "areturn", "return");

  /** The forms that {@code -Dwide=in} also takes: wide forms of G's local instructions, and goto_w (a reading of the text). */
  static final Set<String> WIDE_G = Set.of("iload", "lload", "aload", "istore", "lstore", "astore", "iinc");

  static final Pattern PRIM_ARRAY = Pattern.compile("\\[+[ZBCSIJ]");
  static final Set<Integer> NEWARRAY_G = Set.of(T_BOOLEAN, T_CHAR, T_BYTE, T_SHORT, T_INT, T_LONG);

  static int u1(byte[] c, int i) {
    return c[i] & 0xff;
  }

  static int u2(byte[] c, int i) {
    return (c[i] & 0xff) << 8 | c[i + 1] & 0xff;
  }

  static int s4(byte[] c, int i) {
    return (c[i] & 0xff) << 24 | (c[i + 1] & 0xff) << 16 | (c[i + 2] & 0xff) << 8 | c[i + 3] & 0xff;
  }

  /** The length of the instruction at pc, and the offsets it can jump to (for the loops). */
  static int length(byte[] code, int pc, List<Integer> targets) {
    int op = u1(code, pc);
    String mn = OPS[op];
    if (op == 0xaa || op == 0xab) {
      int p = pc + 4 & ~3;
      targets.add(pc + s4(code, p));
      if (op == 0xaa) {
        int lo = s4(code, p + 4);
        int hi = s4(code, p + 8);
        for (int k = 0; k <= hi - lo; k++) {
          targets.add(pc + s4(code, p + 12 + 4 * k));
        }
        return p + 12 + 4 * (hi - lo + 1) - pc;
      }
      int npairs = s4(code, p + 4);
      for (int k = 0; k < npairs; k++) {
        targets.add(pc + s4(code, p + 12 + 8 * k));
      }
      return p + 8 + 8 * npairs - pc;
    }
    if (op == 0xc4) {
      return u1(code, pc + 1) == 0x84 ? 6 : 4;
    }
    if (op >= 0x99 && op <= 0xa8 || op == 0xc6 || op == 0xc7) {
      targets.add(pc + (short) u2(code, pc + 1));
      return 3;
    }
    if (op == 0xc8 || op == 0xc9) {
      targets.add(pc + s4(code, pc + 1));
      return 5;
    }
    return switch (mn) {
      case "bipush", "ldc", "iload", "lload", "fload", "dload", "aload", "istore", "lstore", "fstore", "dstore", "astore", "ret",
          "newarray" -> 2;
      case "sipush", "ldc_w", "ldc2_w", "iinc", "getstatic", "putstatic", "getfield", "putfield", "invokevirtual", "invokespecial",
          "invokestatic", "new", "anewarray", "checkcast", "instanceof" -> 3;
      case "multianewarray" -> 4;
      case "invokeinterface", "invokedynamic" -> 5;
      default -> 1;
    };
  }

  static String member(RawClass c, int ref) {
    int[] r = (int[]) c.vals[ref];
    int[] nat = (int[]) c.vals[r[1]];
    return c.className(r[0]) + "." + c.utf(nat[0]) + c.utf(nat[1]);
  }

  static final String[] TAGS = {"", "Utf8", "", "Integer", "Float", "Long", "Double", "Class", "String", "Fieldref", "Methodref",
      "InterfaceMethodref", "NameAndType", "", "", "MethodHandle", "MethodType", "Dynamic", "InvokeDynamic", "Module", "Package"};

  /** One method's verdict under G, and what it adds to the closure. */
  static final class Local {
    String verdict; // "in G", "the named native", or "outside ..."
    boolean stop; // an invokestatic that does not resolve: the render stops
    final Set<String> calls = new TreeSet<>(); // resolved static callees, of every invokestatic of the method
    final Set<String> clones = new TreeSet<>();
    final Set<String> nestmateCalls = new TreeSet<>(); // private callees of another class of the nest
    final Set<String> narrowWide = new TreeSet<>(); // wide or goto_w: what -Dwide=in would take
    int backward; // jumps to an offset at or before the instruction
    boolean condyIntLong; // an ldc of a CONSTANT_Dynamic whose type is I or J
    boolean methodrefToInterface;

    boolean inG() {
      return verdict.equals("in G") || verdict.equals("the named native");
    }
  }

  static final Map<String, Local> LOCALS = new HashMap<>();
  static Alt ALT = Alt.NONE;
  static boolean WIDE_IN = Boolean.getBoolean("wide.in");

  static Local local(RawMethod m) {
    Local l = LOCALS.get(m.id());
    if (l == null) {
      l = read(m);
      LOCALS.put(m.id(), l);
    }
    return l;
  }

  /** The design's G, method by method: "System.arraycopy, or has code, is not synchronized and has no exception handler, and ...". */
  static Local read(RawMethod m) {
    Local l = new Local();
    if (m.id().equals(ARRAYCOPY)) {
      l.verdict = "the named native";
      return l;
    }
    if ((m.access & ACC_NATIVE) != 0) {
      l.verdict = "outside: a native method other than System.arraycopy";
      return l;
    }
    if (m.code == null) {
      l.verdict = "outside: no code";
      return l;
    }
    String first = null;
    if ((m.access & ACC_SYNCHRONIZED) != 0) {
      first = "outside: a synchronized method";
    } else if (m.handlers > 0) {
      first = "outside: " + m.handlers + " exception handler(s)";
    }
    RawClass c = m.owner;
    byte[] code = m.code;
    int ordinal = 0;
    for (int pc = 0; pc < code.length; ) {
      List<Integer> targets = new ArrayList<>();
      int len = length(code, pc, targets);
      ordinal++;
      for (int t : targets) {
        if (t <= pc) {
          l.backward++;
        }
      }
      String why = instruction(c, code, pc, l);
      if (why != null && first == null) {
        first = "outside at instruction " + ordinal + " (offset " + pc + "): " + why;
      }
      pc += len;
    }
    l.verdict = first == null ? "in G" : first;
    return l;
  }

  /** Null when the instruction at pc is in G (its edge or clone recorded in l), else what it is. */
  static String instruction(RawClass c, byte[] code, int pc, Local l) {
    int op = u1(code, pc);
    String mn = OPS[op];
    if (G_PLAIN.contains(mn)) {
      return null;
    }
    switch (mn) {
      case "ldc", "ldc_w", "ldc2_w" -> {
        int idx = mn.equals("ldc") ? u1(code, pc + 1) : u2(code, pc + 1);
        int tag = c.tags[idx];
        if (tag == 3 && !mn.equals("ldc2_w") || tag == 5 && mn.equals("ldc2_w")) {
          return null;
        }
        if (tag == 17) {
          int[] nat = (int[]) c.vals[((int[]) c.vals[idx])[1]];
          String d = c.utf(nat[1]);
          l.condyIntLong |= d.equals("I") || d.equals("J");
          return mn + " of a dynamically-computed constant " + c.utf(nat[0]) + ":" + d + " (CONSTANT_Dynamic)";
        }
        String v = tag == 8 ? "\"" + c.utf((Integer) c.vals[idx]) + "\"" : tag == 7 ? c.className(idx) : String.valueOf(c.vals[idx]);
        return mn + " of a CONSTANT_" + TAGS[tag] + " " + v;
      }
      case "newarray" -> {
        int t = u1(code, pc + 1);
        return NEWARRAY_G.contains(t) ? null : "newarray " + t;
      }
      case "checkcast" -> {
        String t = c.className(u2(code, pc + 1));
        return PRIM_ARRAY.matcher(t).matches() ? null : "checkcast " + t;
      }
      case "invokestatic" -> {
        int idx = u2(code, pc + 1);
        String ref = member(c, idx);
        if (c.tags[idx] == 11) {
          return "invokestatic of an InterfaceMethodref " + ref;
        }
        int[] r = (int[]) c.vals[idx];
        int[] nat = (int[]) c.vals[r[1]];
        String owner = c.className(r[0]);
        RawClass oc = cls(owner);
        l.methodrefToInterface |= oc != null && oc.isInterface();
        Res res = resolveStatic(c, owner, c.utf(nat[0]) + c.utf(nat[1]), ALT);
        if (res.m() == null) {
          if (res.stop()) {
            l.stop = true;
          }
          return "invokestatic " + ref + ": " + res.why();
        }
        l.calls.add(res.m().id());
        if ((res.m().access & ACC_PRIVATE) != 0 && !res.m().owner.name.equals(c.name)) {
          l.nestmateCalls.add(res.m().id());
        }
        return null;
      }
      case "invokevirtual" -> {
        int idx = u2(code, pc + 1);
        int[] r = (int[]) c.vals[idx];
        int[] nat = (int[]) c.vals[r[1]];
        String owner = c.className(r[0]);
        if (c.tags[idx] == 10 && PRIM_ARRAY.matcher(owner).matches() && (c.utf(nat[0]) + c.utf(nat[1])).equals("clone()Ljava/lang/Object;")) {
          l.clones.add(owner);
          return null;
        }
        return "invokevirtual " + member(c, idx);
      }
      case "wide" -> {
        String w = OPS[u1(code, pc + 1)];
        l.narrowWide.add("wide " + w);
        return WIDE_IN && WIDE_G.contains(w) ? null : "wide " + w;
      }
      case "goto_w" -> {
        l.narrowWide.add("goto_w");
        return WIDE_IN ? null : "goto_w";
      }
      case "getstatic", "putstatic", "getfield", "putfield" -> {
        int idx = u2(code, pc + 1);
        int[] r = (int[]) c.vals[idx];
        int[] nat = (int[]) c.vals[r[1]];
        return mn + " " + c.className(r[0]) + "." + c.utf(nat[0]) + ":" + c.utf(nat[1]);
      }
      case "invokespecial", "invokeinterface" -> {
        return mn + " " + member(c, u2(code, pc + 1));
      }
      case "invokedynamic" -> {
        int[] nat = (int[]) c.vals[((int[]) c.vals[u2(code, pc + 1)])[1]];
        return mn + " " + c.utf(nat[0]) + c.utf(nat[1]);
      }
      case "new", "anewarray", "instanceof" -> {
        return mn + " " + c.className(u2(code, pc + 1));
      }
      case "multianewarray" -> {
        return mn + " " + c.className(u2(code, pc + 1)) + " " + u1(code, pc + 3);
      }
      default -> {
        return mn;
      }
    }
  }

  // ---------------------------------------------------------------- the closure of a row

  record Closure(String root, List<String> order, Map<String, Local> locals, boolean admitted, String firstOutside, boolean stop,
      Set<String> clones, Set<String> inits, int backward) {}

  static RawMethod method(String id) {
    int h = id.indexOf('#');
    RawClass c = cls(id.substring(0, h));
    return c == null ? null : c.methods.get(id.substring(h + 1));
  }

  /** The row and every method that an invokestatic of the closure resolves to, breadth first; each with its verdict. */
  static Closure closure(String root) {
    List<String> order = new ArrayList<>();
    Map<String, Local> locals = new LinkedHashMap<>();
    ArrayDeque<String> todo = new ArrayDeque<>(List.of(root));
    String firstOutside = null;
    boolean stop = false;
    Set<String> clones = new TreeSet<>();
    Set<String> inits = new TreeSet<>();
    int backward = 0;
    while (!todo.isEmpty()) {
      String id = todo.poll();
      if (locals.containsKey(id)) {
        continue;
      }
      RawMethod m = method(id);
      Local l = local(m);
      order.add(id);
      locals.put(id, l);
      inits.add(m.owner.name); // JVMS 5.5: an invokestatic initializes the class that declares the resolved method
      clones.addAll(l.clones);
      backward += l.backward;
      stop |= l.stop;
      if (!l.inG() && firstOutside == null) {
        firstOutside = id + ": " + l.verdict;
      }
      todo.addAll(l.calls);
    }
    return new Closure(root, order, locals, firstOutside == null, firstOutside, stop, clones, inits, backward);
  }

  static String flags(String row) {
    RawMethod m = method(row);
    RawClass c = m.owner;
    return "class " + ((c.access & ACC_PUBLIC) != 0 ? "public " : "") + ((c.access & ACC_FINAL) != 0 ? "final" : "NOT final")
        + ", super " + c.sup + ", module " + c.module + "; method " + ((m.access & ACC_PUBLIC) != 0 ? "public " : "NOT public ")
        + ((m.access & ACC_STATIC) != 0 ? "static" : "NOT static") + ((m.access & ACC_NATIVE) != 0 ? " native" : "");
  }

  static void g(Path note) throws IOException {
    System.out.println("image " + System.getProperty("java.runtime.version") + "; the class files are read raw, not by ASM");
    Map<String, Closure> all = new LinkedHashMap<>();
    for (String row : ROWS) {
      Closure k = closure(row);
      all.put(row, k);
      System.out.println("== " + row);
      System.out.println("  E1: " + flags(row));
      for (String id : new TreeSet<>(k.order())) {
        Local l = k.locals().get(id);
        System.out.println("  G: " + id + ": " + l.verdict + (l.calls.isEmpty() ? "" : "; calls " + l.calls)
            + (l.clones.isEmpty() ? "" : "; clones " + l.clones) + (l.backward == 0 ? "" : "; backward jumps " + l.backward));
      }
      Set<String> supers = new TreeSet<>();
      for (String c : k.inits()) {
        for (RawClass s = cls(c); s != null && s.sup != null; s = cls(s.sup)) {
          supers.add(s.sup);
        }
      }
      supers.removeAll(k.inits());
      System.out.println("  G: " + (k.admitted() ? "ADMITTED" : "BLOCKED") + ": " + k.order().size() + " methods"
          + (k.admitted() ? "" : "; first outside " + k.firstOutside()) + "; clones " + k.clones() + "; initializes " + k.inits()
          + ", after their superclasses " + supers);
    }
    Map<String, List<String>> by = new TreeMap<>();
    all.forEach((row, k) -> by.computeIfAbsent(k.admitted() ? "admitted" : "blocked at " + k.firstOutside(), x -> new ArrayList<>()).add(row));
    System.out.println("== summary: G (the closure by invokestatic alone; initializers left to clinit_ok)");
    by.forEach((v, rows) -> System.out.println("  " + rows.size() + " rows " + v + ": " + rows));
    System.out.println("== beyond E1: static methods of the image that the round reads (the note's section 4, and run.sh --deep's finds)");
    for (String id : BEYOND) {
      System.out.println("  " + id + ": " + verdict(closure(id)));
    }
    if (note != null) {
      compareNote(note, all);
    }
  }

  /** The note's GClosure.java output, row by row: verdict, methods, the first instruction outside G, the classes initialized. */
  static void compareNote(Path note, Map<String, Closure> all) throws IOException {
    Map<String, String> verdict = new LinkedHashMap<>();
    Map<String, Set<String>> methods = new HashMap<>();
    Map<String, Set<String>> outside = new HashMap<>();
    Map<String, String> inits = new HashMap<>();
    String row = null;
    for (String l : Files.readAllLines(note, StandardCharsets.UTF_8)) {
      if (l.startsWith("== ") && !l.startsWith("== summary")) {
        row = l.substring(3, l.indexOf(": "));
        verdict.put(row, l.contains(": ADMITTED") ? "ADMITTED" : "BLOCKED");
        methods.put(row, new TreeSet<>());
        outside.put(row, new TreeSet<>());
      } else if (row != null && l.startsWith("  in G: ")) {
        String s = l.substring(8);
        methods.get(row).add(s.contains(" -> ") ? s.substring(0, s.indexOf(" -> ")) : s);
      } else if (row != null && (l.startsWith("  native (named) ") || l.startsWith("  native (not named) ") || l.startsWith("  abstract "))) {
        methods.get(row).add(l.substring(l.lastIndexOf(' ') + 1));
      } else if (row != null && l.startsWith("  outside G: ")) {
        String s = l.substring(13);
        String id = s.substring(0, s.indexOf(' '));
        methods.get(row).add(id);
        outside.get(row).add(s);
      } else if (row != null && l.startsWith("  closure ")) {
        inits.put(row, l.substring(l.indexOf("would initialize ") + 17));
      }
    }
    int agree = 0;
    List<String> diffs = new ArrayList<>();
    for (String r : ROWS) {
      Closure k = all.get(r);
      if (!verdict.containsKey(r)) {
        diffs.add(r + ": not in the note");
        continue;
      }
      List<String> d = new ArrayList<>();
      if (!verdict.get(r).equals(k.admitted() ? "ADMITTED" : "BLOCKED")) {
        d.add("verdict " + verdict.get(r));
      }
      if (!methods.get(r).equals(new TreeSet<>(k.order()))) {
        d.add("methods " + methods.get(r) + " here " + new TreeSet<>(k.order()));
      }
      Set<String> mine = new TreeSet<>();
      for (String id : k.order()) {
        Local l = k.locals().get(id);
        if (l.verdict.startsWith("outside at instruction ")) {
          String s = l.verdict.substring("outside at ".length());
          mine.add(id + " at " + s.replaceFirst(" \\(offset [0-9]+\\)", ""));
        }
      }
      if (!outside.get(r).equals(mine)) {
        d.add("outside " + outside.get(r) + " here " + mine);
      }
      if (!inits.get(r).equals(k.inits().toString())) {
        d.add("initializes " + inits.get(r) + " here " + k.inits());
      }
      if (d.isEmpty()) {
        agree++;
      } else {
        diffs.add(r + ": " + String.join("; ", d));
      }
    }
    System.out.println("== the note's GClosure.java output (docs/notes/m5-t2a-redesign/g-closure.txt): " + agree + " of " + ROWS.size()
        + " rows read alike (verdict, methods, first instruction outside G, classes initialized)");
    diffs.forEach(x -> System.out.println("  DIFFERS " + x));
  }

  // ======================================================================================== --g-image (run.sh --deep)

  static void gImage(Path out) throws IOException {
    List<RawMethod> statics = new ArrayList<>();
    int classes = 0;
    try (Stream<Path> s = Files.walk(JRT.getPath("/modules"))) {
      for (Path p : (Iterable<Path>) s::iterator) {
        String f = p.getFileName() == null ? "" : p.getFileName().toString();
        if (!f.endsWith(".class") || f.equals("module-info.class")) {
          continue;
        }
        RawClass c = parse(Files.readAllBytes(p), p.getName(1).toString());
        CLASSES.put(c.name, Optional.of(c));
        classes++;
        for (RawMethod m : c.methods.values()) {
          if ((m.access & ACC_STATIC) != 0 && !m.name.equals("<clinit>")) {
            statics.add(m);
          }
        }
      }
    }
    statics.sort((a, b) -> a.id().compareTo(b.id()));
    Map<String, Integer> localCounts = new TreeMap<>();
    for (RawMethod m : statics) {
      Local l = local(m);
      localCounts.merge(l.inG() ? l.verdict : l.verdict.startsWith("outside at instruction ")
          ? "outside at an instruction: " + firstWord(l.verdict.substring(l.verdict.indexOf("): ") + 3)) : l.verdict, 1, Integer::sum);
    }
    System.out.println("image: " + classes + " classes, " + statics.size() + " static methods (no <clinit>); G method by method:");
    localCounts.forEach((k, v) -> System.out.println("  " + v + " " + k));
    // A closure is admitted when every method that it reaches is in G: one walk per method, memoized on the strongly connected
    // components would be faster; a walk per method with a shared memo of finished verdicts is enough here.
    Map<String, Boolean> admitted = new HashMap<>();
    List<String> admittedIds = new ArrayList<>();
    int loops = 0;
    int nest = 0;
    List<String> loopIds = new ArrayList<>();
    List<String> nestIds = new ArrayList<>();
    for (RawMethod m : statics) {
      Closure k = closure(m.id());
      admitted.put(m.id(), k.admitted());
      if (k.admitted()) {
        admittedIds.add(m.id());
        if (k.backward() > 0) {
          loops++;
          loopIds.add(m.id());
        }
        boolean viaNest = false;
        for (Local l : k.locals().values()) {
          viaNest |= !l.nestmateCalls.isEmpty();
        }
        if (viaNest) {
          nest++;
          nestIds.add(m.id());
        }
      }
    }
    int condy = 0;
    int itf = 0;
    int wide = 0;
    List<String> wideIds = new ArrayList<>();
    for (RawMethod m : statics) {
      Local l = local(m);
      condy += l.condyIntLong ? 1 : 0;
      itf += l.methodrefToInterface ? 1 : 0;
      if (!l.narrowWide.isEmpty()) {
        wide++;
        wideIds.add(m.id() + " " + l.narrowWide + " " + l.verdict);
      }
    }
    System.out.println("G admits " + admittedIds.size() + " of " + statics.size() + " static methods (their whole closures)");
    System.out.println("  admitted with a backward jump in the closure (a loop; G gives no bound): " + loops);
    System.out.println("  admitted through a private method of a nestmate (JVMS 5.4.4; L19 leaves nestmates out): " + nest);
    System.out.println("  static methods with an ldc of a CONSTANT_Dynamic of type I or J: " + condy);
    System.out.println("  static methods with an invokestatic of a Methodref to an interface: " + itf);
    System.out.println("  static methods with wide or goto_w: " + wide);
    Files.createDirectories(out);
    Files.write(out.resolve("admitted.txt"), admittedIds);
    Files.write(out.resolve("loops.txt"), loopIds);
    Files.write(out.resolve("nestmates.txt"), nestIds);
    Files.write(out.resolve("wide.txt"), wideIds);
    List<String> base = new ArrayList<>();
    List<String> mine = new ArrayList<>();
    for (RawMethod m : statics) {
      if ("java.base".equals(m.owner.module)) {
        String ir = m.owner.name.replace('/', '.') + "#" + m.name + m.desc;
        base.add(ir);
        mine.add(ir + " " + (admitted.get(m.id()) ? "admitted" : "outside"));
      }
    }
    Files.write(out.resolve("java.base-ids.txt"), base);
    Files.write(out.resolve("java.base-g.txt"), mine);
    System.out.println("wrote " + out + ": admitted.txt, loops.txt, nestmates.txt, wide.txt, java.base-ids.txt (" + base.size()
        + " ids for GClosure --ids), java.base-g.txt");
  }

  static String firstWord(String s) {
    int i = s.indexOf(' ');
    return i < 0 ? s : s.substring(0, i);
  }

  // ======================================================================================== --plant

  /** One planted closure: its classes, the root that G reads, a reading of the text beside this tool's, and the JVM's run. */
  record Plant(String name, String clause, Map<String, byte[]> classes, String root, Alt alt, Callable<String> jvm) {}

  static final String P = "review/plant/";

  static void plant() throws Exception {
    List<Plant> plants = List.of(
        new Plant("Condy", "an ldc of an int, read by the constant pool tag (CONSTANT_Integer) or by the type of the value pushed",
            condy(), P + "Condy#row(I)I", Alt.NONE, () -> {
              String a = run(condy(), P + "Condy", "f", 1);
              String b = run(condy(), P + "Condy", "f", 2);
              String c = run(condy(), P + "Condy", "f", -1);
              return "f(1) -> row(1) " + a + "; in a fresh loader f(2) -> row(1) " + b + "; in a fresh loader f(-1) -> row(1) " + c;
            }),
        new Plant("ItfRef", "an invokestatic of a Methodref whose class is an interface (JVMS 5.4.3.3, step 1)", itfRef(),
            P + "ItfRef#row(I)I", Alt.NO_STEP1, () -> "row(-5) " + run(itfRef(), P + "ItfRef", "row", -5)),
        new Plant("Hidden", "an invokestatic of a public static method of a class the caller cannot access (JVMS 5.4.4)", hidden(),
            P + "HiddenRef#row(I)I", Alt.NO_CLASS_ACCESS, () -> "row(-5) " + run(hidden(), P + "HiddenRef", "row", -5)),
        new Plant("Nest", "an invokestatic of a private static method of a nestmate (JVMS 5.4.4 since Java 11; L19 leaves it out)",
            nest(), P + "Nest$In#row(I)I", Alt.NO_NESTMATES, () -> "row(-5) " + run(nest(), P + "Nest$In", "row", -5)),
        new Plant("Wide", "wide forms of G's local instructions (wide istore, wide iload, wide iinc), which the list does not name",
            wide(), P + "Wide#row(I)I", Alt.NONE, () -> "row(-5) " + run(wide(), P + "Wide", "row", -5)),
        new Plant("Nested", "the clone of an array type whose leaf is one of the six, of two dimensions", nested(),
            P + "Nested#row([[I)[[I", Alt.NONE,
            () -> "f() (m = {{1}}; c = row(m); c[0][0] = 9; return m[0][0]) " + run(nested(), P + "Nested", "f")),
        new Plant("Boom", "an initializer that throws, of a class whose static method the closure calls (left to clinit_ok)",
            boom(), P + "BoomRef#row(I)I", Alt.NONE, () -> {
              Map<String, byte[]> cs = boom();
              ClassLoader l = new Mem(cs);
              Method row = l.loadClass((P + "BoomRef").replace('/', '.')).getMethod("row", int.class);
              return "row(-5) " + call(row, -5) + ", then row(-5) " + call(row, -5);
            }),
        new Plant("Loop", "a backward jump: G admits a loop, and gives no bound", loop(), P + "Loop#row(I)I", Alt.NONE,
            () -> "row(0) " + run(loop(), P + "Loop", "row", 0) + "; row(1) " + runFor(loop(), P + "Loop", "row", 1, 100)));
    for (Plant p : plants) {
      PLANTS.clear();
      PLANTS.putAll(p.classes());
      CLASSES.clear();
      LOCALS.clear();
      ALT = Alt.NONE;
      Closure k = closure(p.root());
      String mine = verdict(k);
      String other = "";
      if (p.alt() != Alt.NONE) {
        CLASSES.clear();
        LOCALS.clear();
        ALT = p.alt();
        other = "; read with " + p.alt() + ": " + verdict(closure(p.root()));
        ALT = Alt.NONE;
      } else if (p.name().equals("Wide")) {
        CLASSES.clear();
        LOCALS.clear();
        WIDE_IN = true;
        other = "; read with the wide forms in G: " + verdict(closure(p.root()));
        WIDE_IN = Boolean.getBoolean("wide.in");
      } else if (p.name().equals("Condy")) {
        other = "; read by the type of the value pushed (I): ADMITTED, 1 methods (the bootstrap method is not an invokestatic edge)";
      }
      System.out.println("== plant " + p.name() + ": " + p.clause());
      System.out.println("  G: " + mine + other);
      System.out.println("  JVM: " + p.jvm().call());
    }
    PLANTS.clear();
    CLASSES.clear();
    LOCALS.clear();
    // A method of the pinned image that G admits, run on the JVM (run.sh exports its package to this tool). The two calls that do not
    // return are the last things this JVM does: their threads are daemons, and they spin until it exits.
    Method ff = Class.forName("com.sun.tools.javac.tree.TreeInfo").getMethod("firstFlag", long.class);
    System.out.println("== the image: com/sun/tools/javac/tree/TreeInfo#firstFlag(J)J (G: " + verdict(closure("com/sun/tools/javac/tree/TreeInfo#firstFlag(J)J")) + ")");
    System.out.println("  JVM: firstFlag(12L) " + call(ff, 12L) + "; firstFlag(0L) " + within(ff, 0L, 100));
  }

  static String verdict(Closure k) {
    return (k.admitted() ? "ADMITTED" : "BLOCKED" + (k.stop() ? " (the render stops)" : "")) + ", " + k.order().size() + " methods"
        + (k.admitted() ? "" : "; first outside " + k.firstOutside()) + (k.backward() == 0 ? "" : "; backward jumps " + k.backward())
        + (k.clones().isEmpty() ? "" : "; clones " + k.clones());
  }

  /** A loader of its own for each run, so that each run resolves and initializes afresh. */
  static final class Mem extends ClassLoader {
    final Map<String, byte[]> classes;

    Mem(Map<String, byte[]> classes) {
      super(ClassLoader.getPlatformClassLoader());
      this.classes = classes;
    }

    @Override
    protected Class<?> findClass(String name) throws ClassNotFoundException {
      byte[] b = classes.get(name.replace('.', '/'));
      if (b == null) {
        throw new ClassNotFoundException(name);
      }
      return defineClass(name, b, 0, b.length);
    }
  }

  static String run(Map<String, byte[]> cs, String cls, String name, Object... args) throws Exception {
    Class<?> k = new Mem(cs).loadClass(cls.replace('/', '.'));
    for (Method m : k.getDeclaredMethods()) {
      if (m.getName().equals(name) && m.getParameterCount() == args.length) {
        return call(m, args);
      }
    }
    throw new NoSuchMethodException(name);
  }

  static String call(Method m, Object... args) {
    try {
      return "returns " + m.invoke(null, args);
    } catch (InvocationTargetException e) {
      return "throws " + e.getCause().getClass().getName();
    } catch (ReflectiveOperationException | LinkageError e) {
      return "throws " + e.getClass().getName();
    }
  }

  /** Runs the call on a daemon thread and waits ms milliseconds for it. */
  static String runFor(Map<String, byte[]> cs, String cls, String name, int arg, long ms) throws Exception {
    return within(new Mem(cs).loadClass(cls.replace('/', '.')).getDeclaredMethod(name, int.class), arg, ms);
  }

  static String within(Method m, Object arg, long ms) throws InterruptedException {
    String[] out = new String[1];
    Thread t = new Thread(() -> out[0] = call(m, arg), "plant");
    t.setDaemon(true);
    t.start();
    t.join(ms);
    return t.isAlive() ? "has not returned after " + ms + " ms" : out[0];
  }

  static ClassWriter writer() {
    return new ClassWriter(ClassWriter.COMPUTE_FRAMES | ClassWriter.COMPUTE_MAXS) {
      @Override
      protected String getCommonSuperClass(String a, String b) {
        return "java/lang/Object";
      }
    };
  }

  static MethodVisitor begin(ClassWriter cw, int acc, String name, String desc) {
    MethodVisitor mv = cw.visitMethod(acc, name, desc, null, null);
    mv.visitCode();
    return mv;
  }

  static void end(MethodVisitor mv) {
    mv.visitMaxs(0, 0);
    mv.visitEnd();
  }

  /** row(x) = (ldc of a dynamic constant of type I, whose bootstrap reads the static seed) + x; f(s) sets seed and calls row(1). */
  static Map<String, byte[]> condy() {
    ClassWriter cw = writer();
    String n = P + "Condy";
    cw.visit(V11, ACC_PUBLIC | ACC_SUPER, n, null, "java/lang/Object", null);
    cw.visitField(ACC_PUBLIC | ACC_STATIC, "seed", "I", null, null).visitEnd();
    MethodVisitor mv = begin(cw, ACC_PUBLIC | ACC_STATIC, "k", "(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;");
    Label ok = new Label();
    mv.visitFieldInsn(GETSTATIC, n, "seed", "I");
    mv.visitJumpInsn(IFGE, ok);
    mv.visitTypeInsn(NEW, "java/lang/IllegalStateException");
    mv.visitInsn(DUP);
    mv.visitMethodInsn(INVOKESPECIAL, "java/lang/IllegalStateException", "<init>", "()V", false);
    mv.visitInsn(ATHROW);
    mv.visitLabel(ok);
    mv.visitFieldInsn(GETSTATIC, n, "seed", "I");
    mv.visitIntInsn(BIPUSH, 10);
    mv.visitInsn(IMUL);
    mv.visitMethodInsn(INVOKESTATIC, "java/lang/Integer", "valueOf", "(I)Ljava/lang/Integer;", false);
    mv.visitInsn(ARETURN);
    end(mv);
    mv = begin(cw, ACC_PUBLIC | ACC_STATIC, "row", "(I)I");
    mv.visitLdcInsn(new ConstantDynamic("k", "I", new Handle(H_INVOKESTATIC, n, "k",
        "(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;", false)));
    mv.visitVarInsn(ILOAD, 0);
    mv.visitInsn(IADD);
    mv.visitInsn(IRETURN);
    end(mv);
    mv = begin(cw, ACC_PUBLIC | ACC_STATIC, "f", "(I)I");
    mv.visitVarInsn(ILOAD, 0);
    mv.visitFieldInsn(PUTSTATIC, n, "seed", "I");
    mv.visitInsn(ICONST_1);
    mv.visitMethodInsn(INVOKESTATIC, n, "row", "(I)I", false);
    mv.visitInsn(IRETURN);
    end(mv);
    cw.visitEnd();
    return Map.of(n, cw.toByteArray());
  }

  /** An interface with a static id(I)I in G, and row(I)I that calls it through a Methodref (the interface bit clear). */
  static Map<String, byte[]> itfRef() {
    ClassWriter iw = writer();
    iw.visit(V1_8, ACC_PUBLIC | ACC_INTERFACE | ACC_ABSTRACT, P + "Itf", null, "java/lang/Object", null);
    MethodVisitor mv = begin(iw, ACC_PUBLIC | ACC_STATIC, "id", "(I)I");
    mv.visitVarInsn(ILOAD, 0);
    mv.visitInsn(IRETURN);
    end(mv);
    iw.visitEnd();
    ClassWriter cw = writer();
    cw.visit(V1_8, ACC_PUBLIC | ACC_SUPER, P + "ItfRef", null, "java/lang/Object", null);
    mv = begin(cw, ACC_PUBLIC | ACC_STATIC, "row", "(I)I");
    mv.visitVarInsn(ILOAD, 0);
    mv.visitMethodInsn(INVOKESTATIC, P + "Itf", "id", "(I)I", false);
    mv.visitInsn(IRETURN);
    end(mv);
    cw.visitEnd();
    return Map.of(P + "Itf", iw.toByteArray(), P + "ItfRef", cw.toByteArray());
  }

  /** A package-private class of another package with a public static id(I)I, and row(I)I that calls it. */
  static Map<String, byte[]> hidden() {
    ClassWriter hw = writer();
    hw.visit(V1_8, ACC_SUPER, P + "other/Hidden", null, "java/lang/Object", null);
    MethodVisitor mv = begin(hw, ACC_PUBLIC | ACC_STATIC, "id", "(I)I");
    mv.visitVarInsn(ILOAD, 0);
    mv.visitInsn(IRETURN);
    end(mv);
    hw.visitEnd();
    ClassWriter cw = writer();
    cw.visit(V1_8, ACC_PUBLIC | ACC_SUPER, P + "HiddenRef", null, "java/lang/Object", null);
    mv = begin(cw, ACC_PUBLIC | ACC_STATIC, "row", "(I)I");
    mv.visitVarInsn(ILOAD, 0);
    mv.visitMethodInsn(INVOKESTATIC, P + "other/Hidden", "id", "(I)I", false);
    mv.visitInsn(IRETURN);
    end(mv);
    cw.visitEnd();
    return Map.of(P + "other/Hidden", hw.toByteArray(), P + "HiddenRef", cw.toByteArray());
  }

  /** A nest host with a private static id(I)I, and its member Nest$In whose row(I)I calls it directly (as javac 11 writes). */
  static Map<String, byte[]> nest() {
    ClassWriter hw = writer();
    hw.visit(V11, ACC_PUBLIC | ACC_SUPER, P + "Nest", null, "java/lang/Object", null);
    hw.visitNestMember(P + "Nest$In");
    MethodVisitor mv = begin(hw, ACC_PRIVATE | ACC_STATIC, "id", "(I)I");
    mv.visitVarInsn(ILOAD, 0);
    mv.visitInsn(INEG);
    mv.visitInsn(IRETURN);
    end(mv);
    hw.visitEnd();
    ClassWriter cw = writer();
    cw.visit(V11, ACC_PUBLIC | ACC_SUPER, P + "Nest$In", null, "java/lang/Object", null);
    cw.visitNestHost(P + "Nest");
    mv = begin(cw, ACC_PUBLIC | ACC_STATIC, "row", "(I)I");
    mv.visitVarInsn(ILOAD, 0);
    mv.visitMethodInsn(INVOKESTATIC, P + "Nest", "id", "(I)I", false);
    mv.visitInsn(IRETURN);
    end(mv);
    cw.visitEnd();
    return Map.of(P + "Nest", hw.toByteArray(), P + "Nest$In", cw.toByteArray());
  }

  /** row(x): x into local 300 (wide istore), wide iinc by 7, wide iload: x + 7. ASM writes wide for a local above 255. */
  static Map<String, byte[]> wide() {
    ClassWriter cw = writer();
    cw.visit(V1_8, ACC_PUBLIC | ACC_SUPER, P + "Wide", null, "java/lang/Object", null);
    MethodVisitor mv = begin(cw, ACC_PUBLIC | ACC_STATIC, "row", "(I)I");
    mv.visitVarInsn(ILOAD, 0);
    mv.visitVarInsn(ISTORE, 300);
    mv.visitIincInsn(300, 7);
    mv.visitVarInsn(ILOAD, 300);
    mv.visitInsn(IRETURN);
    end(mv);
    cw.visitEnd();
    return Map.of(P + "Wide", cw.toByteArray());
  }

  /** row(x): while (x == 1) {} return 0; every instruction in G. */
  static Map<String, byte[]> loop() {
    ClassWriter cw = writer();
    cw.visit(V1_8, ACC_PUBLIC | ACC_SUPER, P + "Loop", null, "java/lang/Object", null);
    MethodVisitor mv = begin(cw, ACC_PUBLIC | ACC_STATIC, "row", "(I)I");
    Label top = new Label();
    mv.visitLabel(top);
    mv.visitVarInsn(ILOAD, 0);
    mv.visitInsn(ICONST_1);
    mv.visitJumpInsn(IF_ICMPEQ, top);
    mv.visitInsn(ICONST_0);
    mv.visitInsn(IRETURN);
    end(mv);
    cw.visitEnd();
    return Map.of(P + "Loop", cw.toByteArray());
  }

  /** row(m) = m.clone() on an int[][]; f() writes through the clone's row and reads the argument's. */
  static Map<String, byte[]> nested() {
    ClassWriter cw = writer();
    String n = P + "Nested";
    cw.visit(V1_8, ACC_PUBLIC | ACC_SUPER, n, null, "java/lang/Object", null);
    MethodVisitor mv = begin(cw, ACC_PUBLIC | ACC_STATIC, "row", "([[I)[[I");
    mv.visitVarInsn(ALOAD, 0);
    mv.visitMethodInsn(INVOKEVIRTUAL, "[[I", "clone", "()Ljava/lang/Object;", false);
    mv.visitTypeInsn(CHECKCAST, "[[I");
    mv.visitInsn(ARETURN);
    end(mv);
    mv = begin(cw, ACC_PUBLIC | ACC_STATIC, "f", "()I");
    mv.visitInsn(ICONST_1);
    mv.visitInsn(ICONST_1);
    mv.visitMultiANewArrayInsn("[[I", 2);
    mv.visitVarInsn(ASTORE, 0);
    mv.visitVarInsn(ALOAD, 0);
    mv.visitInsn(ICONST_0);
    mv.visitInsn(AALOAD);
    mv.visitInsn(ICONST_0);
    mv.visitInsn(ICONST_1);
    mv.visitInsn(IASTORE);
    mv.visitVarInsn(ALOAD, 0);
    mv.visitMethodInsn(INVOKESTATIC, n, "row", "([[I)[[I", false);
    mv.visitInsn(ICONST_0);
    mv.visitInsn(AALOAD);
    mv.visitInsn(ICONST_0);
    mv.visitIntInsn(BIPUSH, 9);
    mv.visitInsn(IASTORE);
    mv.visitVarInsn(ALOAD, 0);
    mv.visitInsn(ICONST_0);
    mv.visitInsn(AALOAD);
    mv.visitInsn(ICONST_0);
    mv.visitInsn(IALOAD);
    mv.visitInsn(IRETURN);
    end(mv);
    cw.visitEnd();
    return Map.of(n, cw.toByteArray());
  }

  /** Boom.<clinit> divides by zero; Boom.id(I)I is in G; BoomRef.row(I)I calls it. */
  static Map<String, byte[]> boom() {
    ClassWriter bw = writer();
    bw.visit(V1_8, ACC_PUBLIC | ACC_SUPER, P + "Boom", null, "java/lang/Object", null);
    MethodVisitor mv = begin(bw, ACC_STATIC, "<clinit>", "()V");
    mv.visitInsn(ICONST_1);
    mv.visitInsn(ICONST_0);
    mv.visitInsn(IDIV);
    mv.visitInsn(POP);
    mv.visitInsn(RETURN);
    end(mv);
    mv = begin(bw, ACC_PUBLIC | ACC_STATIC, "id", "(I)I");
    mv.visitVarInsn(ILOAD, 0);
    mv.visitInsn(IRETURN);
    end(mv);
    bw.visitEnd();
    ClassWriter cw = writer();
    cw.visit(V1_8, ACC_PUBLIC | ACC_SUPER, P + "BoomRef", null, "java/lang/Object", null);
    mv = begin(cw, ACC_PUBLIC | ACC_STATIC, "row", "(I)I");
    mv.visitVarInsn(ILOAD, 0);
    mv.visitMethodInsn(INVOKESTATIC, P + "Boom", "id", "(I)I", false);
    mv.visitInsn(IRETURN);
    end(mv);
    cw.visitEnd();
    return Map.of(P + "Boom", bw.toByteArray(), P + "BoomRef", cw.toByteArray());
  }

  // ======================================================================================== --init (round 1)

  /** The main class of --init's child JVMs: it does nothing, and it names no class of ASM, so the child needs no library. */
  public static final class Empty {
    private Empty() {}

    public static void main(String[] args) {
      if (args.length > 0) {
        // a program whose first use of Long is a call of a row: Long's initializer runs inside the call
        System.exit(Long.bitCount(7L * args.length) == 64 ? 3 : 0);
      }
    }
  }

  static void init(String cp) throws Exception {
    String java = Path.of(System.getProperty("java.home"), "bin", "java").toString();
    List<String> watch = List.of("java/lang/System", "java/lang/Class", "java/lang/String", "java/lang/Integer", "java/lang/Long",
        "java/lang/Math", "java/lang/Float", "java/lang/Double", "java/util/Arrays", "java/lang/Throwable",
        "java/lang/IllegalArgumentException", "java/lang/ArrayIndexOutOfBoundsException", "java/lang/NegativeArraySizeException");
    List<List<String>> flagSets = List.of(List.of(), List.of("-Xshare:off", "-Xint"),
        List.of("-XX:TieredStopAtLevel=1", "-XX:+UseSerialGC", "-XX:ActiveProcessorCount=1"), List.of("(main calls Long.bitCount)"));
    for (List<String> flags : flagSets) {
      boolean callsLong = flags.size() == 1 && flags.get(0).startsWith("(");
      List<String> cmd = new ArrayList<>(List.of(java, "-XX:-UsePerfData", "-Xlog:class+init=info"));
      if (!callsLong) {
        cmd.addAll(flags);
      }
      cmd.addAll(List.of("-cp", cp, "review.Probe2a$Empty"));
      if (callsLong) {
        cmd.add("5");
      }
      Process p = new ProcessBuilder(cmd).redirectErrorStream(true).start();
      String out = new String(p.getInputStream().readAllBytes(), StandardCharsets.UTF_8);
      p.waitFor();
      Map<String, Integer> order = new HashMap<>();
      int i = 0;
      for (String l : out.split("\n")) {
        int a = l.indexOf("Initializing '");
        if (a >= 0) {
          String c = l.substring(a + 14, l.indexOf('\'', a + 14));
          order.putIfAbsent(c, i++);
        }
      }
      Integer main = order.get("review/Probe2a$Empty");
      StringBuilder s = new StringBuilder("init with flags " + (flags.isEmpty() ? "(none)" : String.join(" ", flags)) + ":");
      for (String c : watch) {
        Integer at = order.get(c);
        s.append(" ").append(c.substring(c.lastIndexOf('/') + 1)).append(at == null ? "=not" : at < main ? "=before" : "=after");
      }
      System.out.println(s + (main == null ? " (NO MAIN CLASS LINE)" : ""));
    }
  }

  // ======================================================================================== --e2 (round 1)

  static void e2(Path set, Path out) throws Exception {
    Map<String, Map<String, byte[]>> probes = new LinkedHashMap<>();
    for (String f : List.of("FakeMath.asm", "NarrowFill.asm", "ZBool.asm")) {
      probes.put(f, Assembler.assemble(Files.readString(set.resolve(f), StandardCharsets.UTF_8)));
    }
    probes.put("(generated) ItfAbs", Map.of("review/ItfAbs", itfAbs()));
    for (Map.Entry<String, Map<String, byte[]>> p : probes.entrySet()) {
      Path dir = out.resolve(p.getKey().replace("(generated) ", "").replace(".asm", ""));
      for (Map.Entry<String, byte[]> c : p.getValue().entrySet()) {
        Path f = dir.resolve(c.getKey() + ".class");
        Files.createDirectories(f.getParent());
        Files.write(f, c.getValue());
      }
      System.out.println("== " + p.getKey() + " (classes " + new TreeSet<>(p.getValue().keySet()) + ")");
      try (URLClassLoader l = new URLClassLoader(new URL[] {dir.toUri().toURL()}, ClassLoader.getPlatformClassLoader())) {
        for (String c : new TreeSet<>(p.getValue().keySet())) {
          if (c.startsWith("java/")) {
            Class<?> k = Class.forName(c.replace('/', '.'), false, l);
            System.out.println(c + ": the application loader's class is the JDK's: " + (k.getClassLoader() == null));
            continue;
          }
          Class<?> k = Class.forName(c.replace('/', '.'), false, l);
          Method[] ms;
          try {
            ms = k.getDeclaredMethods();
            Class.forName(k.getName(), true, l);
          } catch (LinkageError e) {
            System.out.println(c + ": linking throws " + e.getClass().getName());
            continue;
          }
          Arrays.sort(ms, java.util.Comparator.comparing(Method::getName));
          for (Method m : ms) {
            if (!m.getName().startsWith("f")) {
              continue;
            }
            Object[] a = m.getParameterCount() == 0 ? new Object[0] : new Object[] {-5};
            System.out.println(c + "." + m.getName() + (a.length == 0 ? "()" : "(-5)") + " " + call(m, a));
          }
        }
      }
    }
  }

  /** An invokestatic of an InterfaceMethodref java/lang/Math.abs(I)I, at version 52 (JVMS 4.4.2, 5.4.3.4). */
  static byte[] itfAbs() {
    ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_FRAMES | ClassWriter.COMPUTE_MAXS);
    cw.visit(52, ACC_PUBLIC | ACC_SUPER, "review/ItfAbs", null, "java/lang/Object", null);
    MethodVisitor mv = cw.visitMethod(ACC_PUBLIC | ACC_STATIC, "f", "(I)I", null, null);
    mv.visitCode();
    mv.visitVarInsn(ILOAD, 0);
    mv.visitMethodInsn(INVOKESTATIC, "java/lang/Math", "abs", "(I)I", true);
    mv.visitInsn(IRETURN);
    mv.visitMaxs(0, 0);
    mv.visitEnd();
    cw.visitEnd();
    return cw.toByteArray();
  }
}
