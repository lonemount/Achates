package review;

import achates.fixture.Compilers;
import java.lang.invoke.MethodHandles;
import java.lang.reflect.Constructor;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashSet;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Objects;
import java.util.Set;
import java.util.TreeMap;
import java.util.TreeSet;
import java.util.stream.Collectors;
import java.util.stream.Stream;
import org.objectweb.asm.ClassReader;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.MethodVisitor;
import org.objectweb.asm.commons.ClassRemapper;
import org.objectweb.asm.commons.SimpleRemapper;
import org.objectweb.asm.Opcodes;
import org.objectweb.asm.Type;
import org.objectweb.asm.tree.AbstractInsnNode;
import org.objectweb.asm.tree.ClassNode;
import org.objectweb.asm.tree.FieldInsnNode;
import org.objectweb.asm.tree.FieldNode;
import org.objectweb.asm.tree.FrameNode;
import org.objectweb.asm.tree.IincInsnNode;
import org.objectweb.asm.tree.IntInsnNode;
import org.objectweb.asm.tree.InvokeDynamicInsnNode;
import org.objectweb.asm.tree.JumpInsnNode;
import org.objectweb.asm.tree.LabelNode;
import org.objectweb.asm.tree.LdcInsnNode;
import org.objectweb.asm.tree.MethodInsnNode;
import org.objectweb.asm.tree.MethodNode;
import org.objectweb.asm.tree.TypeInsnNode;
import org.objectweb.asm.tree.VarInsnNode;
import org.objectweb.asm.util.Printer;

/**
 * Probes of review M6-T3a, step 0 (docs/reviews/M6-T3a.md): "Task 3: the design" of plan/M6-tasks.md (KD1 to KD4: data classes,
 * the companion's instance as one more production of L38.3, the marker parameter of kotlinc's default-argument methods, the
 * generated methods' refusal) before any text or code.
 *
 * <p>Usage: {@code java review.Probe3a <set dir> <tmp dir>}. Prints one line per fact; run.sh compares the output with
 * expected/probes.txt. Three parts:
 * <ol>
 *   <li><b>shapes</b>: kt/Probe3a.kt and kt/Probe3b.kt compiled with the pinned kotlinc and the fixture flags (the CLI's own
 *       compiler, {@code achates.fixture.Compilers}); for each class its version, flags, superclass, interfaces, nest attributes and
 *       fields; for each method its flags and, when its last parameter is a reference, whether any instruction loads or stores its
 *       slot (KD3); the instructions of every {@code <clinit>} (read against L38.3's opcode list and KD2's production), constructor,
 *       {@code $default}, {@code copy}, {@code componentN}, {@code equals}, {@code hashCode} and {@code toString}; and the
 *       instruction before every call of a {@code $default} method or a marker constructor (the caller's argument for the marker);</li>
 *   <li><b>loader</b>: L38.4's fresh loader (the platform loader as parent) defining the classes KD2 names, from the compiled
 *       bytes, then initializing the outer class and reading its constants through {@code findStaticGetter}: only D (D4 as
 *       written), D and D$Companion, a companion with a platform or an analysed superinterface, a named companion, and D$Companion
 *       rewritten by ASM to class-file versions 49, 50 and 51 with and without its StackMapTable (D4's version rule);</li>
 *   <li><b>marker</b>: each {@code $default} method and marker constructor that KD3 takes, run on the pinned JVM with {@code null}
 *       and with other objects as the marker argument (the reviewer's second question).</li>
 * </ol>
 * No product code runs: the compiler, ASM and the JVM only.
 */
public final class Probe3a {
  static final Set<Integer> D3 = new HashSet<>();
  static {
    int[] ops = {Opcodes.ICONST_M1, Opcodes.ICONST_0, Opcodes.ICONST_1, Opcodes.ICONST_2, Opcodes.ICONST_3, Opcodes.ICONST_4, Opcodes.ICONST_5,
      Opcodes.LCONST_0, Opcodes.LCONST_1, Opcodes.BIPUSH, Opcodes.SIPUSH, Opcodes.LDC,
      Opcodes.ILOAD, Opcodes.LLOAD, Opcodes.ALOAD, Opcodes.ISTORE, Opcodes.LSTORE, Opcodes.ASTORE, Opcodes.IINC,
      Opcodes.POP, Opcodes.POP2, Opcodes.DUP, Opcodes.DUP_X1, Opcodes.DUP_X2, Opcodes.DUP2, Opcodes.DUP2_X1, Opcodes.DUP2_X2, Opcodes.SWAP,
      Opcodes.IADD, Opcodes.LADD, Opcodes.ISUB, Opcodes.LSUB, Opcodes.IMUL, Opcodes.LMUL, Opcodes.IDIV, Opcodes.LDIV, Opcodes.IREM, Opcodes.LREM,
      Opcodes.INEG, Opcodes.LNEG, Opcodes.ISHL, Opcodes.LSHL, Opcodes.ISHR, Opcodes.LSHR, Opcodes.IUSHR, Opcodes.LUSHR, Opcodes.IAND, Opcodes.LAND,
      Opcodes.IOR, Opcodes.LOR, Opcodes.IXOR, Opcodes.LXOR, Opcodes.LCMP, Opcodes.I2L, Opcodes.L2I, Opcodes.I2B, Opcodes.I2C, Opcodes.I2S,
      Opcodes.IFEQ, Opcodes.IFNE, Opcodes.IFLT, Opcodes.IFGE, Opcodes.IFGT, Opcodes.IFLE, Opcodes.IF_ICMPEQ, Opcodes.IF_ICMPNE, Opcodes.IF_ICMPLT,
      Opcodes.IF_ICMPGE, Opcodes.IF_ICMPGT, Opcodes.IF_ICMPLE, Opcodes.IF_ACMPEQ, Opcodes.IF_ACMPNE, Opcodes.IFNULL, Opcodes.IFNONNULL,
      Opcodes.GOTO, Opcodes.TABLESWITCH, Opcodes.LOOKUPSWITCH,
      Opcodes.IALOAD, Opcodes.LALOAD, Opcodes.BALOAD, Opcodes.CALOAD, Opcodes.SALOAD, Opcodes.IASTORE, Opcodes.LASTORE, Opcodes.BASTORE,
      Opcodes.CASTORE, Opcodes.SASTORE, Opcodes.AALOAD, Opcodes.AASTORE, Opcodes.ARRAYLENGTH, Opcodes.NEWARRAY, Opcodes.ANEWARRAY,
      Opcodes.MULTIANEWARRAY, Opcodes.GETSTATIC, Opcodes.PUTSTATIC, Opcodes.RETURN};
    for (int o : ops) D3.add(o);
  }
  static final String MARKER = "Lkotlin/jvm/internal/DefaultConstructorMarker;";
  static final Map<String, byte[]> all = new TreeMap<>();

  public static void main(String[] args) throws Exception {
    Path here = Path.of(args[0]).toAbsolutePath();
    Path tmp = Path.of(args[1]).toAbsolutePath();
    for (String f : new String[] {"Probe3a", "Probe3b", "Probe3c"}) {
      Path out = tmp.resolve(f);
      Files.createDirectories(out);
      List<Compilers.Problem> problems = Compilers.compile("kotlinc", here.resolve("kt/" + f + ".kt"), out);
      if (!problems.isEmpty()) {
        for (Compilers.Problem p : problems) System.err.println(f + ":" + p);
        throw new IllegalStateException("kotlinc failed on " + f);
      }
      try (Stream<Path> s = Files.walk(out)) {
        for (Path p : s.filter(p -> p.toString().endsWith(".class")).collect(Collectors.toList())) {
          byte[] b = Files.readAllBytes(p);
          all.put(new ClassReader(b).getClassName(), b);
        }
      }
    }
    System.out.println("== shapes (" + all.size() + " classes, kotlinc " + Compilers.flags("kotlinc") + ")");
    for (Map.Entry<String, byte[]> e : all.entrySet()) shape(e.getValue());
    System.out.println("== call sites: the instruction before each call of a $default method or a marker constructor");
    callSites();
    System.out.println("== loader (L38.4's fresh loader, the platform loader as parent)");
    loader();
    System.out.println("== loader, round 2 (the redesign's C: its other functions, its name, its attributes, its constructors' flags)");
    loader2();
    System.out.println("== marker (KD3: the value of the marker argument)");
    marker();
    System.out.println("== marker, round 2 (KD3's call: an argument with an effect in the marker's place)");
    marker2();
    System.out.println("== text (the example of docs/ir-spec.md 10e, assembled as its last paragraph describes it)");
    example10e(tmp.resolve("Probe3c"));
    System.out.println("end");
  }

  // ---- shapes

  static void shape(byte[] bytes) {
    ClassNode cn = new ClassNode();
    new ClassReader(bytes).accept(cn, 0);
    System.out.printf("class %s v%d acc=0x%x super=%s ifaces=%s nestHost=%s nestMembers=%s%n", cn.name, cn.version, cn.access, cn.superName,
      cn.interfaces, cn.nestHostClass, cn.nestMembers);
    for (FieldNode fn : cn.fields) System.out.printf("  field acc=0x%x %s %s%s%n", fn.access, fn.name, fn.desc, fn.value != null ? " =" + fn.value : "");
    for (MethodNode mn : cn.methods) {
      Type[] params = Type.getArgumentTypes(mn.desc);
      boolean isStatic = (mn.access & Opcodes.ACC_STATIC) != 0;
      String last = "";
      if (params.length > 0 && params[params.length - 1].getSort() == Type.OBJECT) {
        int slot = isStatic ? 0 : 1;
        for (int i = 0; i < params.length - 1; i++) slot += params[i].getSize();
        boolean touched = false;
        for (AbstractInsnNode in : mn.instructions) {
          if (in instanceof VarInsnNode v && v.var == slot) touched = true;
          if (in instanceof IincInsnNode ii && ii.var == slot) touched = true;
          if (in instanceof VarInsnNode v && (v.getOpcode() == Opcodes.LSTORE || v.getOpcode() == Opcodes.DSTORE) && v.var == slot - 1) touched = true;
        }
        boolean kd3 = (mn.access & Opcodes.ACC_SYNTHETIC) != 0 && !touched
          && ((isStatic && mn.name.endsWith("$default") && params[params.length - 1].getDescriptor().equals("Ljava/lang/Object;"))
              || (mn.name.equals("<init>") && params[params.length - 1].getDescriptor().equals(MARKER)));
        last = String.format(" last=%s slot=%d %s%s", params[params.length - 1].getDescriptor(), slot, touched ? "TOUCHED" : "never-loaded", kd3 ? " KD3-marker" : "");
      }
      System.out.printf("  method acc=0x%x%s %s%s%s%n", mn.access, (mn.access & Opcodes.ACC_SYNTHETIC) != 0 ? " SYNTH" : "", mn.name, mn.desc, last);
      if (mn.name.equals("<clinit>")) clinit(cn, mn);
      boolean list = mn.name.equals("<clinit>") || mn.name.equals("<init>") || mn.name.endsWith("$default") || mn.name.equals("hashCode")
        || mn.name.equals("equals") || mn.name.equals("toString") || mn.name.equals("copy") || mn.name.startsWith("component");
      if (list) for (AbstractInsnNode in : mn.instructions) {
        String s = insn(mn, in);
        if (s != null) System.out.println("      " + s);
      }
    }
  }

  /** KD2's production: new C; dup; aconst_null; invokespecial C.<init>(Marker)V; putstatic D.f:LC; where D is the class itself. */
  static void clinit(ClassNode cn, MethodNode mn) {
    List<AbstractInsnNode> real = new ArrayList<>();
    for (AbstractInsnNode in : mn.instructions) if (in.getOpcode() >= 0) real.add(in);
    Set<String> rest = new TreeSet<>();
    int prods = 0;
    boolean backward = false;
    for (int i = 0; i < real.size(); i++) {
      AbstractInsnNode in = real.get(i);
      if (in instanceof JumpInsnNode j && mn.instructions.indexOf(j.label) < mn.instructions.indexOf(j)) backward = true;
      if (in.getOpcode() == Opcodes.NEW && i + 4 < real.size()) {
        String c = ((TypeInsnNode) in).desc;
        AbstractInsnNode i1 = real.get(i + 1), i2 = real.get(i + 2), i3 = real.get(i + 3), i4 = real.get(i + 4);
        if (i1.getOpcode() == Opcodes.DUP && i2.getOpcode() == Opcodes.ACONST_NULL && i3 instanceof MethodInsnNode m && m.getOpcode() == Opcodes.INVOKESPECIAL
            && m.owner.equals(c) && m.name.equals("<init>") && m.desc.equals("(" + MARKER + ")V")
            && i4 instanceof FieldInsnNode fi && fi.getOpcode() == Opcodes.PUTSTATIC && fi.owner.equals(cn.name) && fi.desc.equals("L" + c + ";")) {
          prods++;
          boolean literal = c.equals(cn.name + "$Companion") && fi.name.equals("Companion");
          System.out.printf("    production: new %s ... putstatic %s.%s %s%n", c, fi.owner, fi.name, literal ? "(the literal names D$Companion and Companion)" : "(NOT the literal names)");
          i += 4;
          continue;
        }
      }
      if (!D3.contains(in.getOpcode())) {
        rest.add(Printer.OPCODES[in.getOpcode()].toLowerCase() + (in instanceof MethodInsnNode mm ? " " + mm.owner + "." + mm.name : in instanceof TypeInsnNode tt ? " " + tt.desc : ""));
      } else if (in instanceof LdcInsnNode l && !(l.cst instanceof Integer) && !(l.cst instanceof Long)) {
        rest.add("ldc of " + l.cst.getClass().getSimpleName());
      } else if (in instanceof FieldInsnNode fi && !fi.owner.equals(cn.name)) {
        rest.add(Printer.OPCODES[in.getOpcode()].toLowerCase() + " of another class " + fi.owner);
      }
    }
    String verdict = !rest.isEmpty() ? "outside D3 by opcode" : backward ? "a backward branch (D3 refuses)" : prods == 0 ? "D3 by opcode" : "D3 by opcode plus " + prods + " KD2 production(s)";
    System.out.printf("    clinit: productions=%d outside=%s -> %s%n", prods, rest, verdict);
  }

  static String insn(MethodNode mn, AbstractInsnNode in) {
    int op = in.getOpcode();
    if (op < 0) return null;
    String s = Printer.OPCODES[op].toLowerCase();
    if (in instanceof MethodInsnNode m) s += " " + m.owner + "." + m.name + m.desc;
    else if (in instanceof FieldInsnNode fi) s += " " + fi.owner + "." + fi.name + ":" + fi.desc;
    else if (in instanceof TypeInsnNode t) s += " " + t.desc;
    else if (in instanceof VarInsnNode v) s += " " + v.var;
    else if (in instanceof IincInsnNode ii) s += " " + ii.var + " " + ii.incr;
    else if (in instanceof IntInsnNode ii) s += " " + ii.operand;
    else if (in instanceof LdcInsnNode l) s += " " + (l.cst instanceof String ? "\"" + l.cst + "\"" : l.cst);
    else if (in instanceof InvokeDynamicInsnNode d) s += " " + d.name + d.desc + " bsm=" + d.bsm.getOwner() + "." + d.bsm.getName();
    else if (in instanceof JumpInsnNode j) s += " ->" + index(mn, j.label);
    return s;
  }

  static int index(MethodNode mn, LabelNode l) {
    int k = 0;
    for (AbstractInsnNode in = mn.instructions.getFirst(); in != null; in = in.getNext()) {
      if (in == l) return k;
      if (in.getOpcode() >= 0) k++;
    }
    return -1;
  }

  static void callSites() {
    Map<String, Integer> counts = new TreeMap<>();
    for (byte[] b : all.values()) {
      ClassNode cn = new ClassNode();
      new ClassReader(b).accept(cn, 0);
      for (MethodNode mn : cn.methods) {
        AbstractInsnNode prev = null;
        for (AbstractInsnNode in : mn.instructions) {
          if (in.getOpcode() < 0) continue;
          if (in instanceof MethodInsnNode m && (m.name.endsWith("$default") || (m.name.equals("<init>") && m.desc.endsWith(MARKER + ")V") && !m.desc.equals("(" + MARKER + ")V")))) {
            String key = (prev == null ? "(none)" : insn(mn, prev)) + " || " + m.owner + "." + m.name + m.desc + " in " + cn.name + "." + mn.name;
            counts.merge(key, 1, Integer::sum);
          }
          prev = in;
        }
      }
    }
    for (Map.Entry<String, Integer> e : counts.entrySet()) System.out.println("  " + e.getValue() + "x " + e.getKey());
  }

  // ---- loader

  static class Loader extends ClassLoader {
    final Map<String, byte[]> m;
    Loader(Map<String, byte[]> m, ClassLoader parent) { super(parent); this.m = m; }
    Class<?> findLoadedClassPublic(String n) { return findLoadedClass(n); }
    @Override protected Class<?> findClass(String n) throws ClassNotFoundException {
      byte[] b = m.get(n.replace('.', '/'));
      if (b == null) throw new ClassNotFoundException(n);
      return defineClass(n, b, 0, b.length);
    }
  }

  static Map<String, byte[]> pick(String... names) {
    Map<String, byte[]> m = new LinkedHashMap<>();
    for (String n : names) m.put("review/" + n, Objects.requireNonNull(all.get("review/" + n), n));
    return m;
  }

  static String init(Map<String, byte[]> m, String cls, String... fields) {
    Loader l = new Loader(m, ClassLoader.getPlatformClassLoader());
    try {
      Class<?> c = Class.forName("review." + cls, true, l);
      StringBuilder sb = new StringBuilder("ok");
      for (String f : fields) {
        String[] nd = f.split(":");
        Class<?> t = switch (nd[1]) { case "I" -> int.class; case "[I" -> int[].class; case "J" -> long.class; default -> throw new IllegalArgumentException(nd[1]); };
        Object v = MethodHandles.privateLookupIn(c, MethodHandles.lookup()).findStaticGetter(c, nd[0], t).invoke();
        sb.append(' ').append(nd[0]).append('=').append(v instanceof int[] a ? Arrays.toString(a) : v);
      }
      return sb.toString();
    } catch (Throwable t) {
      while (t instanceof ExceptionInInitializerError e && e.getCause() != null) t = e.getCause();
      String msg = t.getMessage() == null ? "" : t.getMessage().split("\n")[0];
      return t.getClass().getName() + ": " + withoutIdentityHashes(msg);
    }
  }

  /**
   * A JVM message names an unnamed module or a loader by its identity hash ({@code unnamed module @0x6842775d},
   * {@code review.Probe3a$Loader @768debd}). That hash is the JVM's thread-local hash sequence at the moment the object is
   * first hashed, so it moves with every change to the code that runs before the row (main's c7507672 moved the in-process
   * kotlinc into a server JVM and both pinned hashes changed; docs/reviews/M6-T3a.md, the merge round). The message's meaning is
   * the error's class and words, never that number: it is pinned as {@code @<hash>}.
   */
  static String withoutIdentityHashes(String msg) {
    return msg.replaceAll("@(0x)?[0-9a-f]+\\b", "@<hash>");
  }

  static byte[] rewrite(byte[] in, int version, boolean stripFrames) {
    ClassNode cn = new ClassNode();
    new ClassReader(in).accept(cn, 0);
    cn.version = version;
    if (stripFrames) for (MethodNode mn : cn.methods) {
      for (AbstractInsnNode n = mn.instructions.getFirst(); n != null; ) {
        AbstractInsnNode nx = n.getNext();
        if (n instanceof FrameNode) mn.instructions.remove(n);
        n = nx;
      }
    }
    ClassWriter cw = new ClassWriter(0);
    cn.accept(cw);
    return cw.toByteArray();
  }

  static void loader() {
    System.out.println("  a  only K1 (D4 as written: the loader defines D alone):       " + init(pick("K1"), "K1", "x:I", "arr:[I"));
    System.out.println("  b  K1 and K1$Companion:                                      " + init(pick("K1", "K1$Companion"), "K1", "x:I", "arr:[I", "C:I"));
    System.out.println("  b  K1 and K1$Companion, again:                               " + init(pick("K1", "K1$Companion"), "K1", "x:I", "arr:[I", "C:I"));
    Loader l = new Loader(pick("K1", "K1$Companion"), ClassLoader.getPlatformClassLoader());
    for (String n : new String[] {"kotlin.jvm.internal.DefaultConstructorMarker", "kotlin.jvm.internal.Intrinsics"}) {
      try { Class.forName(n, false, l); System.out.println("  b  " + n + " visible to the loader: YES"); }
      catch (ClassNotFoundException e) { System.out.println("  b  " + n + " visible to the loader: no"); }
    }
    System.out.println("  c  K3 (companion : java.io.Serializable):                    " + init(pick("K3", "K3$Companion"), "K3", "x:I"));
    System.out.println("  c  Cmp (companion : java.util.Comparator):                   " + init(pick("Cmp", "Cmp$Companion"), "Cmp", "x:I"));
    System.out.println("  c  K3b (companion : Marker3a, an analysed interface):        " + init(pick("K3b", "K3b$Companion"), "K3b", "x:I"));
    System.out.println("  c  K3b with Marker3a defined too:                            " + init(pick("K3b", "K3b$Companion", "Marker3a"), "K3b", "x:I"));
    System.out.println("  d  K2 (companion object Factory):                            " + init(pick("K2", "K2$Factory"), "K2", "x:I"));
    System.out.println("  f  K4 (init block writes arr[0]):                            " + init(pick("K4", "K4$Companion"), "K4", "arr:[I"));
    System.out.println("  f  K12 (y = x + 1):                                          " + init(pick("K12", "K12$Companion"), "K12", "x:I", "y:I"));
    System.out.println("  f  K13 (arr, then z = arr.size):                             " + init(pick("K13", "K13$Companion"), "K13", "arr:[I", "z:I"));
    System.out.println("  f  K16 (a loop in the init block):                           " + init(pick("K16", "K16$Companion"), "K16", "sum:I"));
    System.out.println("  f  K8 (private companion):                                   " + init(pick("K8", "K8$Companion"), "K8", "x:I"));
    System.out.println("  f  K5 (var in the companion):                                " + init(pick("K5", "K5$Companion"), "K5", "v:I"));
    System.out.println("  f  K7 (val from a call):                                     " + init(pick("K7", "K7$Companion"), "K7", "x:I"));
    byte[] comp = all.get("review/K1$Companion");
    for (int v : new int[] {49, 50, 51}) {
      for (boolean strip : new boolean[] {true, false}) {
        if (v < 50 && !strip) continue;   // ASM writes no StackMapTable below version 50
        Map<String, byte[]> m = pick("K1");
        m.put("review/K1$Companion", rewrite(comp, v, strip));
        System.out.printf("  e  K1 v65 + K1$Companion v%d %s: %s%n", v, strip ? "frames stripped" : "frames kept   ", init(m, "K1", "x:I"));
      }
    }
    Map<String, byte[]> d50 = pick("K1$Companion");
    d50.put("review/K1", rewrite(all.get("review/K1"), 50, true));
    System.out.println("  e  K1 v50 frames stripped + K1$Companion v65: " + init(d50, "K1", "x:I"));
  }

  // ---- loader, round 2

  /** A loader that answers the names of its map from the bytes before delegating (the other reading of "defines C when asked"). */
  static final class ChildFirst extends Loader {
    ChildFirst(Map<String, byte[]> m, ClassLoader parent) { super(m, parent); }
    @Override protected Class<?> loadClass(String n, boolean resolve) throws ClassNotFoundException {
      synchronized (getClassLoadingLock(n)) {
        Class<?> c = findLoadedClass(n);
        if (c == null && m.containsKey(n.replace('.', '/'))) c = findClass(n);
        if (c == null) c = super.loadClass(n, resolve);
        return c;
      }
    }
  }

  static String initWith(ClassLoader l, String cls, String... fields) {
    try {
      Class<?> c = Class.forName(cls.replace('/', '.'), true, l);
      StringBuilder sb = new StringBuilder("ok");
      for (String f : fields) {
        Object v = MethodHandles.privateLookupIn(c, MethodHandles.lookup()).findStaticGetter(c, f, int.class).invoke();
        sb.append(' ').append(f).append('=').append(v);
      }
      sb.append(" (defined by the fresh loader: ").append(c.getClassLoader() == l ? "D" : "?");
      try {
        Class<?> comp = Class.forName(c.getName() + "$Companion", false, l);
        sb.append(comp.getClassLoader() == l ? ", C" : ", C from the parent");
      } catch (ClassNotFoundException e) { /* renamed */ }
      return sb.append(')').toString();
    } catch (Throwable t) {
      while (t instanceof ExceptionInInitializerError e && e.getCause() != null) t = e.getCause();
      String msg = t.getMessage() == null ? "" : t.getMessage().split("\n")[0];
      return t.getClass().getName() + ": " + withoutIdentityHashes(msg);
    }
  }

  static byte[] remap(byte[] in, Map<String, String> names) {
    ClassReader cr = new ClassReader(in);
    ClassWriter cw = new ClassWriter(0);
    cr.accept(new ClassRemapper(cw, new SimpleRemapper(names)), 0);
    return cw.toByteArray();
  }

  static ClassNode node(byte[] b) { ClassNode cn = new ClassNode(); new ClassReader(b).accept(cn, 0); return cn; }
  static byte[] bytes(ClassNode cn) { ClassWriter cw = new ClassWriter(0); cn.accept(cw); return cw.toByteArray(); }

  static void loader2() {
    // g: C's other functions, verified when C links in the fresh loader (the type checker loads a class only to decide an
    // assignability it cannot decide by name: a merge, an areturn or an athrow of a subtype, a catch type; never for identical names)
    System.out.println("  g  K17 (companion fun mk(c): Base3 = if (c) S3(1) else S3(2)):      " + init(pick("K17", "K17$Companion"), "K17", "x:I"));
    System.out.println("  g  K20 (companion fun mk(): Base3 = S3(1)):                       " + init(pick("K20", "K20$Companion"), "K20", "x:I"));
    System.out.println("  g  K19 (companion fun safe(): try { throw Ex3() } catch (e: Ex3)): " + init(pick("K19", "K19$Companion"), "K19", "x:I"));
    System.out.println("  g  K18 (companion fun mk(): P3 = P3(1, 2); n() = P3(1, 2).a):       " + init(pick("K18", "K18$Companion"), "K18", "x:I"));
    System.out.println("  g  K21 (companion fun mk(): Any = S3(1); listOf; a template):     " + init(pick("K21", "K21$Companion"), "K21", "x:I"));
    System.out.println("  g  K22 (companion fun boom() = throw IllegalStateException):    " + init(pick("K22", "K22$Companion"), "K22", "x:I"));
    System.out.println("  g  K23 (companion fun boom() = throw Ex3()):                     " + init(pick("K23", "K23$Companion"), "K23", "x:I"));
    System.out.println("  g  K24 (companion try/catch of IllegalStateException):          " + init(pick("K24", "K24$Companion"), "K24", "x:I"));
    ClassNode nocc = node(all.get("review/K20$Companion"));
    for (MethodNode mn : nocc.methods) if (mn.name.equals("mk")) for (AbstractInsnNode n = mn.instructions.getFirst(); n != null; ) { AbstractInsnNode nx = n.getNext(); if (n.getOpcode() == Opcodes.CHECKCAST) mn.instructions.remove(n); n = nx; }
    Map<String, byte[]> mcc = pick("K20"); mcc.put("review/K20$Companion", bytes(nocc));
    System.out.println("  g  K20$Companion.mk() without kotlinc's checkcast (javac's shape): " + init(mcc, "K20", "x:I"));
    System.out.println("  g  K20 with Base3 and S3 defined too (not the design's loader):   " + init(pick("K20", "K20$Companion", "Base3", "S3"), "K20", "x:I"));
    Loader l18 = new Loader(pick("K18", "K18$Companion"), ClassLoader.getPlatformClassLoader());
    System.out.println("  g  K18: " + initWith(l18, "review/K18", "x") + "; review.P loaded by the fresh loader after the init: " + (l18.findLoadedClassPublic("review.P") != null));
    for (int v : new int[] {49, 51}) {
      Map<String, byte[]> m = pick("K18");
      m.put("review/K18$Companion", rewrite(all.get("review/K18$Companion"), v, v < 50));
      System.out.printf("  g  K18 v65 + K18$Companion v%d %s: %s%n", v, v < 50 ? "frames stripped" : "frames kept   ", init(m, "K18", "x:I"));
      Map<String, byte[]> m20 = pick("K20");
      m20.put("review/K20$Companion", rewrite(all.get("review/K20$Companion"), v, v < 50));
      System.out.printf("  g  K20 v65 + K20$Companion v%d %s: %s%n", v, v < 50 ? "frames stripped" : "frames kept   ", init(m20, "K20", "x:I"));
    }
    // h: C named like a class of the platform (jdk.internal.misc.Unsafe is in java.base): the two readings of "defines C when asked"
    Map<String, String> toUnsafe = Map.of("review/K18$Companion", "jdk/internal/misc/Unsafe");
    Map<String, byte[]> h = new LinkedHashMap<>();
    h.put("review/K18", remap(all.get("review/K18"), toUnsafe));
    h.put("jdk/internal/misc/Unsafe", remap(all.get("review/K18$Companion"), toUnsafe));
    System.out.println("  h  K18 with C renamed jdk/internal/misc/Unsafe, parent-first loader: " + initWith(new Loader(h, ClassLoader.getPlatformClassLoader()), "review/K18", "x"));
    System.out.println("  h  K18 with C renamed jdk/internal/misc/Unsafe, N(D)-first loader:   " + initWith(new ChildFirst(h, ClassLoader.getPlatformClassLoader()), "review/K18", "x"));
    Map<String, String> toJava = Map.of("review/K18$Companion", "java/lang/Companion3a");
    Map<String, byte[]> hj = new LinkedHashMap<>();
    hj.put("review/K18", remap(all.get("review/K18"), toJava));
    hj.put("java/lang/Companion3a", remap(all.get("review/K18$Companion"), toJava));
    System.out.println("  h  K18 with C renamed java/lang/Companion3a, either loader:          " + initWith(new ChildFirst(hj, ClassLoader.getPlatformClassLoader()), "review/K18", "x"));
    // i: C's attributes
    ClassNode ps = node(all.get("review/K18$Companion"));
    ps.permittedSubclasses = new ArrayList<>(List.of("review/Zzz"));
    Map<String, byte[]> mi = pick("K18"); mi.put("review/K18$Companion", bytes(ps));
    System.out.println("  i  K18$Companion with PermittedSubclasses [review/Zzz] (final): " + init(mi, "K18", "x:I"));
    ClassNode nh = node(all.get("review/K18$Companion"));
    nh.nestHostClass = "review/Zzz";
    mi = pick("K18"); mi.put("review/K18$Companion", bytes(nh));
    System.out.println("  i  K18$Companion with NestHost review/Zzz (undefined):           " + init(mi, "K18", "x:I"));
    ClassNode rc = node(all.get("review/K18$Companion"));
    rc.recordComponents = new ArrayList<>(List.of(new org.objectweb.asm.tree.RecordComponentNode("r", "I", null)));
    mi = pick("K18"); mi.put("review/K18$Companion", bytes(rc));
    System.out.println("  i  K18$Companion with a Record attribute (super Object):         " + init(mi, "K18", "x:I"));
    // j: the marker constructor's access flags
    ClassNode pv = node(all.get("review/K18$Companion"));
    for (MethodNode mn : pv.methods) if (mn.name.equals("<init>") && mn.desc.equals("(" + MARKER + ")V")) mn.access = (mn.access & ~0x7) | Opcodes.ACC_PRIVATE;
    mi = pick("K18"); mi.put("review/K18$Companion", bytes(pv));
    System.out.println("  j  K18$Companion.<init>(Marker) private, no nest:                " + init(mi, "K18", "x:I"));
    ClassNode pvn = node(bytes(pv)); pvn.nestHostClass = "review/K18";
    ClassNode d = node(all.get("review/K18")); d.nestMembers = new ArrayList<>(List.of("review/K18$Companion"));
    mi = new LinkedHashMap<>(); mi.put("review/K18", bytes(d)); mi.put("review/K18$Companion", bytes(pvn));
    System.out.println("  j  K18$Companion.<init>(Marker) private, NestHost K18 + NestMembers: " + init(mi, "K18", "x:I"));
    ClassNode sy = node(all.get("review/K18$Companion"));
    for (MethodNode mn : sy.methods) if (mn.name.equals("<init>") && mn.desc.equals("(" + MARKER + ")V")) mn.access |= Opcodes.ACC_SYNCHRONIZED;
    mi = pick("K18"); mi.put("review/K18$Companion", bytes(sy));
    System.out.println("  j  K18$Companion.<init>(Marker) ACC_SYNCHRONIZED:                " + init(mi, "K18", "x:I"));
    // k: two outer classes name one C; D's second production
    Map<String, byte[]> k2 = pick("K18$Companion"); k2.put("review/K18b", remap(all.get("review/K18"), Map.of("review/K18", "review/K18b")));
    System.out.println("  k  K18b (a copy of K18) naming K18$Companion too:                " + init(k2, "K18b", "x:I") + " / K18: " + init(pick("K18", "K18$Companion"), "K18", "x:I"));
  }

  /**
   * The text's example (docs/ir-spec.md 10e, M6-T3a's text round): p/A with the marker method {@code d$default(ILjava/lang/Object;)I}
   * (synthetic, static, {@code iload_0; ireturn}) and its caller {@code use(I)I} ({@code iload_0; aconst_null; invokestatic; ireturn},
   * the invocation no branch target); and p/B, the same two methods with an ordinary static {@code d$default(I)I} and no marker, so that
   * the Lean name the product gives a {@code $}-named method is pinned (docs/naming.md, "Names", rule 2). Both are written into the
   * class-path directory the CLI reads, so entries.txt judges them and run.sh pins their verdicts and Lean names.
   */
  static void example10e(Path out) throws Exception {
    Map<String, byte[]> m = new TreeMap<>();
    for (String[] k : new String[][] {{"p/A", "1"}, {"p/B", "0"}}) {
      boolean marker = k[1].equals("1");
      ClassWriter cw = new ClassWriter(0);
      cw.visit(Opcodes.V17, Opcodes.ACC_PUBLIC | Opcodes.ACC_FINAL, k[0], null, "java/lang/Object", null);
      String ddesc = marker ? "(ILjava/lang/Object;)I" : "(I)I";
      MethodVisitor mv = cw.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC | (marker ? Opcodes.ACC_SYNTHETIC : 0), "d$default", ddesc, null, null);
      mv.visitCode(); mv.visitVarInsn(Opcodes.ILOAD, 0); mv.visitInsn(Opcodes.IRETURN); mv.visitMaxs(1, marker ? 2 : 1); mv.visitEnd();
      mv = cw.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "use", "(I)I", null, null);
      mv.visitCode(); mv.visitVarInsn(Opcodes.ILOAD, 0);
      if (marker) mv.visitInsn(Opcodes.ACONST_NULL);
      mv.visitMethodInsn(Opcodes.INVOKESTATIC, k[0], "d$default", ddesc, false);
      mv.visitInsn(Opcodes.IRETURN); mv.visitMaxs(2, 1); mv.visitEnd();
      cw.visitEnd();
      byte[] b = cw.toByteArray();
      m.put(k[0], b);
      Path f = out.resolve(k[0] + ".class");
      Files.createDirectories(f.getParent());
      Files.write(f, b);
    }
    for (byte[] b : m.values()) shape(b);
    Loader app = new Loader(m, null);
    for (String c : new String[] {"p.A", "p.B"}) {
      Method mm = Class.forName(c, true, app).getDeclaredMethod("use", int.class);
      System.out.println("  " + c + ".use(5) = " + mm.invoke(null, 5) + ", use(-7) = " + mm.invoke(null, -7)
        + (c.equals("p.A") ? "  (the JVM returns x, as 10e says; d$default's marker slot 1 is named by no instruction)" : "  (p/B: no marker)"));
    }
  }

  static void marker2() throws Exception {
    // A caller built with ASM: effect(Object[] a) pushes a[0] (aaload) for the marker of dflt$default, where kotlinc pushes aconst_null.
    ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_FRAMES | ClassWriter.COMPUTE_MAXS);
    cw.visit(Opcodes.V17, Opcodes.ACC_PUBLIC | Opcodes.ACC_FINAL, "review/Caller3c", null, "java/lang/Object", null);
    for (String[] f : new String[][] {{"effect", "aaload"}, {"plain", "aconst_null"}}) {
      MethodVisitor mv = cw.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, f[0], "([Ljava/lang/Object;)I", null, null);
      mv.visitCode();
      mv.visitInsn(Opcodes.ICONST_1); mv.visitInsn(Opcodes.ICONST_0); mv.visitInsn(Opcodes.ICONST_2);
      if (f[1].equals("aaload")) { mv.visitVarInsn(Opcodes.ALOAD, 0); mv.visitInsn(Opcodes.ICONST_0); mv.visitInsn(Opcodes.AALOAD); }
      else mv.visitInsn(Opcodes.ACONST_NULL);
      mv.visitMethodInsn(Opcodes.INVOKESTATIC, "review/Probe3aKt", "dflt$default", "(IIILjava/lang/Object;)I", false);
      mv.visitInsn(Opcodes.IRETURN);
      mv.visitMaxs(0, 0); mv.visitEnd();
    }
    cw.visitEnd();
    Map<String, byte[]> m = new TreeMap<>(all);
    m.put("review/Caller3c", cw.toByteArray());
    Loader app = new Loader(m, Probe3a.class.getClassLoader());
    Class<?> c = Class.forName("review.Caller3c", true, app);
    for (String n : new String[] {"plain", "effect"}) {
      Method mm = c.getDeclaredMethod(n, Object[].class);
      try { System.out.println("  Caller3c." + n + "(new Object[0]) = " + mm.invoke(null, (Object) new Object[0])); }
      catch (InvocationTargetException e) { System.out.println("  Caller3c." + n + "(new Object[0]) throws " + e.getCause().getClass().getName()); }
    }
  }

  // ---- marker

  static void marker() throws Exception {
    Loader app = new Loader(all, Probe3a.class.getClassLoader());
    Class<?> kt = Class.forName("review.Probe3aKt", true, app);
    Method d = kt.getDeclaredMethod("dflt$default", int.class, int.class, int.class, Object.class);
    System.out.println("  dflt$default(1,0,2,null)=" + d.invoke(null, 1, 0, 2, null) + " (…,new Object())=" + d.invoke(null, 1, 0, 2, new Object()) + " (…,\"s\")=" + d.invoke(null, 1, 0, 2, "s") + " (…,int[0])=" + d.invoke(null, 1, 0, 2, new int[0]));
    Method many = kt.getDeclaredMethod("many$default", int.class, int.class, int.class, int.class, int.class, Object.class);
    System.out.println("  many$default(0,0,5,0,11,null)=" + many.invoke(null, 0, 0, 5, 0, 11, null) + " (…,new Object())=" + many.invoke(null, 0, 0, 5, 0, 11, new Object()));
    Class<?> op = Class.forName("review.Op", true, app);
    Method od = op.getDeclaredMethod("f$default", op, int.class, int.class, Object.class);
    Object o = op.getConstructor().newInstance();
    System.out.println("  Op.f$default(o,0,1,null)=" + od.invoke(null, o, 0, 1, null));
    try { od.invoke(null, o, 0, 1, new Object()); System.out.println("  Op.f$default(o,0,1,new Object()) returns"); }
    catch (InvocationTargetException e) { System.out.println("  Op.f$default(o,0,1,new Object()) throws " + e.getCause().getClass().getName()); }
    Class<?> p = Class.forName("review.P", true, app);
    Object pv = p.getConstructor(int.class, int.class).newInstance(1, 2);
    Method cd = p.getDeclaredMethod("copy$default", p, int.class, int.class, int.class, Object.class);
    System.out.println("  P.copy$default(P(1,2),0,3,2,null)=" + cd.invoke(null, pv, 0, 3, 2, null) + " (…,new Object())=" + cd.invoke(null, pv, 0, 3, 2, new Object()));
    Class<?> mk = Class.forName("kotlin.jvm.internal.DefaultConstructorMarker", false, app);
    Class<?> c3 = Class.forName("review.C3a", true, app);
    Constructor<?> cc = c3.getDeclaredConstructor(int.class, int.class, int.class, mk);
    System.out.println("  C3a.<init>(1,0,2,null).b=" + c3.getDeclaredMethod("getB").invoke(cc.newInstance(1, 0, 2, null)));
    Constructor<?> mc = mk.getDeclaredConstructor();
    System.out.println("  DefaultConstructorMarker: " + mk.getModifiers() + " constructors=" + mk.getDeclaredConstructors().length + " ()V is private: " + java.lang.reflect.Modifier.isPrivate(mc.getModifiers()));
    Class<?> comp = Class.forName("review.K1$Companion", true, app);
    Constructor<?> cm = comp.getDeclaredConstructor(mk);
    System.out.println("  K1$Companion.<init>(marker) with null: " + (cm.newInstance((Object) null) != null ? "an instance" : "?"));
  }
}
