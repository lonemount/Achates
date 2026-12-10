package review;

import achates.fixture.Compilers;
import java.io.IOException;
import java.io.PrintStream;
import java.lang.invoke.MethodHandles;
import java.lang.reflect.Constructor;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.TreeMap;
import java.util.concurrent.Callable;
import java.util.jar.JarFile;
import java.util.stream.Stream;
import org.objectweb.asm.ClassReader;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.MethodVisitor;
import org.objectweb.asm.Opcodes;
import org.objectweb.asm.tree.AbstractInsnNode;
import org.objectweb.asm.tree.ClassNode;
import org.objectweb.asm.tree.FieldInsnNode;
import org.objectweb.asm.tree.FieldNode;
import org.objectweb.asm.tree.IincInsnNode;
import org.objectweb.asm.tree.InsnList;
import org.objectweb.asm.tree.IntInsnNode;
import org.objectweb.asm.tree.InvokeDynamicInsnNode;
import org.objectweb.asm.tree.JumpInsnNode;
import org.objectweb.asm.tree.LabelNode;
import org.objectweb.asm.tree.LdcInsnNode;
import org.objectweb.asm.tree.LookupSwitchInsnNode;
import org.objectweb.asm.tree.MethodInsnNode;
import org.objectweb.asm.tree.MethodNode;
import org.objectweb.asm.tree.TableSwitchInsnNode;
import org.objectweb.asm.tree.TryCatchBlockNode;
import org.objectweb.asm.tree.TypeInsnNode;
import org.objectweb.asm.tree.VarInsnNode;
import org.objectweb.asm.util.Printer;

/**
 * Probes of review M6-T4a, step 0 (docs/reviews/M6-T4a.md): "Task 4: the design" of plan/M6-tasks.md (KS1 to KS6, a closed
 * hierarchy only where the JVM closes it) before any text or code.
 *
 * <p>Usage: {@code java review.Seal4a <set dir> <tmp dir> [--deep]}. Prints one line per fact; run.sh compares the output with
 * expected/probes.txt. Four parts:
 * <ol>
 *   <li><b>shapes</b>: kt/Seal4.kt compiled with the pinned kotlinc and the fixture flags, java/Seal4j.java with javac and ECJ
 *       (the CLI's own compilers, {@code achates.fixture.Compilers}); for each class its version, flags, superclass, interfaces,
 *       {@code PermittedSubclasses}, fields, and the instructions of every method that KS1 (c) or KS3 reads (constructors; methods
 *       with a test, a cast, an {@code invokedynamic} or a throw);</li>
 *   <li><b>jvm</b>: each probe function run on the pinned JVM with the inputs that the design's reading names (expected/reading.md):
 *       the value, or the exception's class;</li>
 *   <li><b>loading</b>: JVMS 4.7.31 and 5.3.5 as HotSpot applies them, on class files that ASM writes here: the attribute below
 *       version 61, an empty list, a final class with the attribute, an unlisted subclass or implementation, a permitted subclass in
 *       another package, in another loader, a hidden class, a class of a permitted name with other bytes, a listed class that does
 *       not extend the root, a subclass of a final class at versions 49 and 65, the verifier's interface loophole (A12) at a call
 *       whose parameter is a sealed interface, and {@code instanceof} of an inaccessible leaf;</li>
 *   <li><b>stdlib</b>: {@code kotlin.NoWhenBranchMatchedException} in the pinned standard library (KS4);</li>
 *   <li><b>round 4</b>: kt/Seal4r4.kt, an {@code object} case tested with {@code is} (a plain {@code instanceof}, which KS3.1
 *       takes, while "What the form refuses" says object cases are refused at their test), and the field types that make a
 *       variant open (KS2.2's list against docs/ownership.md section 3).</li>
 *   <li><b>round 5</b>: kt/Seal4r5.kt, an {@code object} case's identity form ({@code ===}: {@code getstatic INSTANCE; if_acmp}),
 *       its equality forms ({@code ==}, {@code when}, {@code equals}: {@code Intrinsics.areEqual} or {@code invokevirtual equals}), a
 *       {@code data object} case, and an exhaustive {@code when} of three {@code is} arms ({@code typeSwitch}), each run on the JVM
 *       with the two instances and an {@code A5} (N30's sentence: the equality form refused, the {@code is} test KS3.1's).</li>
 * </ol>
 * No product code runs: the compilers, ASM and the JVM only.
 */
public final class Seal4a {
  static PrintStream out = System.out;
  static int checks = 0;

  public static void main(String[] args) throws Exception {
    Path here = Path.of(args[0]).toAbsolutePath();
    Path tmp = Path.of(args[1]).toAbsolutePath();
    boolean deep = args.length > 2 && args[2].equals("--deep");
    Map<String, Map<String, byte[]>> built = new LinkedHashMap<>();
    built.put("kotlinc", compile("kotlinc", here.resolve("kt/Seal4.kt"), tmp.resolve("kt")));
    built.put("javac", compile("javac", here.resolve("java/Seal4j.java"), tmp.resolve("javac")));
    built.put("ecj", compile("ecj", here.resolve("java/Seal4j.java"), tmp.resolve("ecj")));

    out.println("== 1. shapes: what each compiler writes (version, flags, PermittedSubclasses, fields, the constructors and the methods with a test, a cast, an invokedynamic or a throw)");
    for (var e : built.entrySet()) {
      out.println("-- " + e.getKey());
      for (var c : e.getValue().entrySet()) {
        shape(e.getKey(), c.getValue());
      }
    }

    out.println("== 2. jvm: the probe functions on the pinned JVM");
    jvmKotlin(built.get("kotlinc"));
    jvmJava("javac", built.get("javac"));
    jvmJava("ecj", built.get("ecj"));

    out.println("== 3. loading: JVMS 4.7.31 and 5.3.5 as HotSpot applies them (class files written by ASM)");
    loading(built.get("kotlinc"));
    out.println("== 3b. loading, round 2: a delegation chain's access and resolution (KS2.5), a duplicate entry, an unwritable leaf, the edges of a test (KS3.3)");
    loading2(built.get("kotlinc"));
    out.println("== 3c. nests, round 3: Nest(C, D) as the pinned JVM answers it, against new of the variant (the note's n01 to n20 and more; the flags of an <init>)");
    nests();
    out.println("== 3d. delegations, round 3: a dynamic constant as a push, a skipped level, a self-cycle, the flags a delegation may carry");
    delegations3();
    out.println("== 3e. edges, round 3: the conditions of KS3.3 over every op and another constant, a kill between the test and the cast, a switch on the test");
    edges3(built.get("kotlinc"));

    out.println("== 4. stdlib: kotlin.NoWhenBranchMatchedException in the pinned standard library (KS4)");
    stdlib();
    out.println("== 4b. stdlib, round 3: every throwable class of the pinned standard library against KS4's sentence");
    stdlibAll();
    out.println("== 5. round 4: an object case tested with `is`, and the field types that make a variant open (kt/Seal4r4.kt)");
    round4(compile("kotlinc", here.resolve("kt/Seal4r4.kt"), tmp.resolve("kt4")));
    out.println("== 6. round 5: an object case's identity, equality and `is` forms, a data object, three `is` arms (kt/Seal4r5.kt)");
    round5(compile("kotlinc", here.resolve("kt/Seal4r5.kt"), tmp.resolve("kt5")));

    out.println("checks " + checks);
  }

  // ---------------------------------------------------------------- 6. round 5

  /** kt/Seal4r5.kt: the shapes of every class and function (identity is getstatic INSTANCE then if_acmp; equality is areEqual or
   *  equals; `is` on an object or a data object is instanceof; three `is` arms are a typeSwitch), and the functions on the JVM with
   *  O5.INSTANCE, D5.INSTANCE and an A5. */
  static void round5(Map<String, byte[]> classes) throws Exception {
    for (var c : classes.entrySet()) shape("kotlinc", c.getValue());
    Loader l = new Loader(Seal4a.class.getClassLoader(), classes);
    Class<?> k = l.loadClass("review.Seal4r5Kt");
    Object o = l.loadClass("review.O5").getField("INSTANCE").get(null), d = l.loadClass("review.D5").getField("INSTANCE").get(null),
        a = make(l.loadClass("review.A5"));
    String t = "kotlinc";
    for (Object s : new Object[] {o, d, a}) {
      for (String f : new String[] {"idObj", "notIdObj", "eqObj", "eqObjRev", "eqMeth", "whenObj", "whenDataObj", "isDataObj", "whenIsObj", "whenIsObjIsA"}) {
        call(t, k, f, s);
      }
    }
    call(t, k, "idObjLocal", true, a); call(t, k, "isObjLocal", false, a); call(t, k, "whenObjLocal", true, a);
    call(t, k, "instO"); call(t, k, "instA", a);
  }

  // ---------------------------------------------------------------- 5. round 4

  /** kt/Seal4r4.kt: the shapes of every class (an `object` case's test is a plain instanceof; the fields of each variant), and the
   *  functions on the JVM with O4.INSTANCE and an A4. */
  static void round4(Map<String, byte[]> classes) throws Exception {
    for (var c : classes.entrySet()) shape("kotlinc", c.getValue());
    Loader l = new Loader(Seal4a.class.getClassLoader(), classes);
    Class<?> k = l.loadClass("review.Seal4r4Kt");
    Object o = l.loadClass("review.O4").getField("INSTANCE").get(null), a = make(l.loadClass("review.A4"));
    String t = "kotlinc";
    for (Object s : new Object[] {o, a}) {
      call(t, k, "isObj", s); call(t, k, "whenIsObj", s); call(t, k, "whenEqObj", s); call(t, k, "whenObjA", s); call(t, k, "notObj", s);
    }
    call(t, k, "isObjLocal", true, a); call(t, k, "isObjLocal", false, a);
  }

  // ---------------------------------------------------------------- compiling

  static Map<String, byte[]> compile(String compiler, Path source, Path outDir) throws IOException {
    Files.createDirectories(outDir);
    List<Compilers.Problem> problems = Compilers.compile(compiler, source, outDir);
    if (!problems.isEmpty()) {
      for (Compilers.Problem p : problems) {
        out.println("FAIL " + compiler + " " + source.getFileName() + ":" + p.line() + ": " + p.message());
      }
      throw new IllegalStateException(compiler + " failed on " + source);
    }
    Map<String, byte[]> classes = new TreeMap<>();
    try (Stream<Path> s = Files.walk(outDir)) {
      for (Path p : s.filter(p -> p.toString().endsWith(".class")).toList()) {
        byte[] b = Files.readAllBytes(p);
        classes.put(new ClassReader(b).getClassName(), b);
      }
    }
    return classes;
  }

  // ---------------------------------------------------------------- 1. shapes

  static ClassNode node(byte[] b) {
    ClassNode cn = new ClassNode();
    new ClassReader(b).accept(cn, ClassReader.SKIP_FRAMES);
    return cn;
  }

  static String flags(int access) {
    List<String> f = new ArrayList<>();
    if ((access & Opcodes.ACC_PUBLIC) != 0) f.add("public");
    if ((access & Opcodes.ACC_PRIVATE) != 0) f.add("private");
    if ((access & Opcodes.ACC_PROTECTED) != 0) f.add("protected");
    if ((access & Opcodes.ACC_STATIC) != 0) f.add("static");
    if ((access & Opcodes.ACC_FINAL) != 0) f.add("final");
    if ((access & Opcodes.ACC_ABSTRACT) != 0) f.add("abstract");
    if ((access & Opcodes.ACC_INTERFACE) != 0) f.add("interface");
    if ((access & Opcodes.ACC_SYNTHETIC) != 0) f.add("synthetic");
    if ((access & Opcodes.ACC_ENUM) != 0) f.add("enum");
    if ((access & Opcodes.ACC_RECORD) != 0) f.add("record");
    return String.join(" ", f);
  }

  static void shape(String compiler, byte[] b) {
    ClassNode cn = node(b);
    StringBuilder sb = new StringBuilder();
    sb.append("class ").append(cn.name).append(" v").append(cn.version & 0xffff).append(" [").append(flags(cn.access)).append("]");
    sb.append(" super=").append(cn.superName).append(" ifaces=").append(cn.interfaces);
    sb.append(" permitted=").append(cn.permittedSubclasses == null ? "none" : cn.permittedSubclasses.toString());
    List<String> fields = new ArrayList<>();
    for (FieldNode f : cn.fields) {
      fields.add(((f.access & Opcodes.ACC_STATIC) != 0 ? "static " : "") + f.name + ":" + f.desc);
    }
    sb.append(" fields=").append(fields);
    if (cn.nestHostClass != null) sb.append(" nestHost=").append(cn.nestHostClass);
    if (cn.nestMembers != null) sb.append(" nestMembers=").append(cn.nestMembers);
    out.println(sb);
    for (MethodNode m : cn.methods) {
      boolean ctor = m.name.equals("<init>");
      boolean interesting = ctor;
      for (AbstractInsnNode i : m.instructions) {
        int op = i.getOpcode();
        if (op == Opcodes.INSTANCEOF || op == Opcodes.CHECKCAST || op == Opcodes.INVOKEDYNAMIC || op == Opcodes.ATHROW
            || op == Opcodes.INVOKEVIRTUAL || op == Opcodes.INVOKEINTERFACE || m.name.equals("<clinit>")) {
          interesting = true;
        }
      }
      if (!interesting) continue;
      out.println("  " + m.name + m.desc + " [" + flags(m.access) + "]: " + insns(m));
    }
  }

  static String insns(MethodNode m) {
    Map<LabelNode, Integer> labels = new LinkedHashMap<>();
    for (AbstractInsnNode i : m.instructions) {
      if (i instanceof LabelNode l) labels.put(l, labels.size());
    }
    StringBuilder sb = new StringBuilder();
    for (AbstractInsnNode i : m.instructions) {
      String s = insn(i, labels);
      if (s == null) continue;
      if (sb.length() > 0) sb.append(' ');
      sb.append(s);
    }
    for (TryCatchBlockNode t : m.tryCatchBlocks) {
      sb.append(" try[L").append(labels.get(t.start)).append("-L").append(labels.get(t.end)).append(" -> L")
          .append(labels.get(t.handler)).append(' ').append(t.type).append(']');
    }
    return sb.toString();
  }

  static String insn(AbstractInsnNode i, Map<LabelNode, Integer> labels) {
    if (i instanceof LabelNode l) return "L" + labels.get(l) + ":";
    int op = i.getOpcode();
    if (op < 0) return null;
    String name = Printer.OPCODES[op].toLowerCase();
    if (i instanceof VarInsnNode v) return name + " " + v.var;
    if (i instanceof IincInsnNode v) return name + " " + v.var + " " + v.incr;
    if (i instanceof IntInsnNode v) return name + " " + v.operand;
    if (i instanceof TypeInsnNode t) return name + " " + t.desc;
    if (i instanceof FieldInsnNode f) return name + " " + f.owner + "." + f.name + ":" + f.desc;
    if (i instanceof MethodInsnNode mi) return name + " " + mi.owner + "." + mi.name + mi.desc;
    if (i instanceof InvokeDynamicInsnNode d) {
      return name + " " + d.name + d.desc + " bsm=" + d.bsm.getOwner() + "." + d.bsm.getName() + " args=" + Arrays.toString(d.bsmArgs);
    }
    if (i instanceof JumpInsnNode j) return name + " L" + labels.get(j.label);
    if (i instanceof LdcInsnNode l) return name + " " + l.cst;
    if (i instanceof TableSwitchInsnNode t) {
      List<String> ls = new ArrayList<>();
      for (LabelNode l : t.labels) ls.add("L" + labels.get(l));
      return name + " " + t.min + ".." + t.max + " " + ls + " default=L" + labels.get(t.dflt);
    }
    if (i instanceof LookupSwitchInsnNode t) {
      List<String> ls = new ArrayList<>();
      for (LabelNode l : t.labels) ls.add("L" + labels.get(l));
      return name + " " + t.keys + " " + ls + " default=L" + labels.get(t.dflt);
    }
    return name;
  }

  // ---------------------------------------------------------------- 2. jvm

  /** A loader over a map of class bytes; the parent is asked first, as the application loader is. */
  static final class Loader extends ClassLoader {
    final Map<String, byte[]> classes;
    Loader(ClassLoader parent, Map<String, byte[]> classes) {
      super(parent);
      this.classes = new LinkedHashMap<>();
      for (var e : classes.entrySet()) this.classes.put(e.getKey().replace('/', '.'), e.getValue());
    }
    @Override protected Class<?> findClass(String name) throws ClassNotFoundException {
      byte[] b = classes.get(name);
      if (b == null) throw new ClassNotFoundException(name);
      return defineClass(name, b, 0, b.length);
    }
  }

  static String outcome(Callable<Object> c) {
    try {
      Object v = c.call();
      return "ok " + norm(v == null ? "null" : v instanceof Class<?> k ? k.getName() : v.toString());
    } catch (InvocationTargetException e) {
      return thrown(e.getCause());
    } catch (Throwable t) {
      return thrown(t);
    }
  }

  static String thrown(Throwable t) {
    String msg = t.getMessage() == null ? "" : t.getMessage();
    msg = norm(msg).replaceAll("\\s+", " ").trim();
    if (msg.length() > 140) msg = msg.substring(0, 140) + "...";
    return t.getClass().getName() + (msg.isEmpty() ? "" : ": " + msg);
  }

  /** Identity hash codes and the suffix of a hidden class's name differ between runs. */
  static String norm(String s) {
    return s.replaceAll("@[0-9a-f]+", "@..").replaceAll("\\+0x[0-9a-f]+", "+0x..");
  }

  static Object make(Class<?> c, Object... args) throws Exception {
    for (Constructor<?> k : c.getDeclaredConstructors()) {
      if (k.getParameterCount() == args.length && !k.isSynthetic()) {
        k.setAccessible(true);
        return k.newInstance(args);
      }
    }
    throw new IllegalStateException("no constructor of " + args.length + " arguments in " + c);
  }

  static Method method(Class<?> c, String name) {
    for (Method m : c.getDeclaredMethods()) if (m.getName().equals(name)) { m.setAccessible(true); return m; }
    throw new IllegalStateException("no method " + name + " in " + c);
  }

  static void call(String tag, Class<?> owner, String name, Object... args) {
    Method m = method(owner, name);
    out.println("jvm " + tag + " " + name + "(" + describe(args) + ") -> " + outcome(() -> m.invoke(null, args)));
    checks++;
  }

  static String describe(Object[] args) {
    List<String> l = new ArrayList<>();
    for (Object a : args) l.add(a == null ? "null" : a instanceof Integer || a instanceof Boolean || a instanceof Long ? a.toString() : a.getClass().getSimpleName());
    return String.join(", ", l);
  }

  static void jvmKotlin(Map<String, byte[]> classes) throws Exception {
    Loader l = new Loader(Seal4a.class.getClassLoader(), classes);
    Class<?> k = l.loadClass("review.Seal4Kt");
    Object a = make(l.loadClass("review.A"), 5), b = make(l.loadClass("review.B")), c = make(l.loadClass("review.C"), 6),
        d = make(l.loadClass("review.D")), only = make(l.loadClass("review.Only"), 9), ia = make(l.loadClass("review.IA"), 4),
        ib = make(l.loadClass("review.IB")), oa = make(l.loadClass("review.OA"), 8),
        o = l.loadClass("review.O").getField("INSTANCE").get(null), va = make(l.loadClass("review.VA")),
        vb = make(l.loadClass("review.VB")), wa = make(l.loadClass("review.WA")), wb = make(l.loadClass("review.WB"));
    String t = "kotlinc";
    for (Object s : new Object[] {a, b, c, d}) {
      call(t, k, "withElse", s); call(t, k, "ifIs", s); call(t, k, "neg", s); call(t, k, "mid", s); call(t, k, "midThenLeaf", s);
      call(t, k, "nul", s); call(t, k, "nulAs", s); call(t, k, "asIs", s); call(t, k, "twoLocals", s); call(t, k, "castElse", s);
      call(t, k, "sibling", s); call(t, k, "viaBool", s); call(t, k, "plain", s); call(t, k, "handler", s); call(t, k, "storeBefore", s, a);
      call(t, k, "storeBefore", a, s); call(t, k, "orBypass", s, a); call(t, k, "orBypass", a, s);
    }
    call(t, k, "nul", (Object) null); call(t, k, "nulAs", (Object) null);
    call(t, k, "loopStore", a, 0); call(t, k, "loopStore", a, 1); call(t, k, "loopStore", a, 2); call(t, k, "loopStore", b, 2);
    call(t, k, "only", only); call(t, k, "two", a); call(t, k, "two", b); call(t, k, "two", c); call(t, k, "two", d);
    call(t, k, "iface", ia); call(t, k, "iface", ib); call(t, k, "obj", o); call(t, k, "obj", oa);
    call(t, k, "anyIs", a); call(t, k, "anyIs", "x"); call(t, k, "disp", va); call(t, k, "disp", vb); call(t, k, "dispOne", wa);
    call(t, k, "dispOne", wb); call(t, k, "mk"); call(t, k, "mkC"); call(t, k, "up", a);
    // KS4: a value outside the hierarchy of One (the verifier does not check an interface, but One is a class: the call below
    // cannot be written in verified bytecode; the default arm is reached by no input of One at all).
    Class<?> compA = l.loadClass("review.CompA");
    out.println("jvm kotlinc CompA() then Comp.k.size -> " + outcome(() -> {
      make(compA);
      Object comp = l.loadClass("review.Comp$Companion").getDeclaredMethod("getK").invoke(l.loadClass("review.Comp").getField("Companion").get(null));
      return ((int[]) comp).length;
    }));
    checks++;
    // Round 2: methods taken before v4 (a node as the type of a local; KS3.3's must-analysis on copies, joins and loops), the
    // constructor forms of the note's section 1, and the forms it did not measure.
    for (boolean cc : new boolean[] {true, false}) {
      call(t, k, "joinTest", cc, 5); call(t, k, "chain3", cc, 5); call(t, k, "reCopy", cc, 5); call(t, k, "midJoin", cc, 6); call(t, k, "kn", cc, 5);
      call(t, k, "loopNoKill", cc, 5, 2); call(t, k, "testInLoop", cc, 5, 2); call(t, k, "reuse", cc, 5); call(t, k, "reuse", cc, 0); call(t, k, "retNode", cc);
    }
    call(t, k, "upTest", a); call(t, k, "onlyLocal", 9); call(t, k, "callInherited");
    Class<?> hC = l.loadClass("review.H");
    call(t, k, "fieldIs", make(hC, a)); call(t, k, "fieldIs", make(hC, b));
    // Round 3: three node levels, a private and a protected node constructor, a data-class variant, `&&` and a loop's condition.
    for (boolean cc : new boolean[] {true, false}) {
      call(t, k, "deep", cc, 5); call(t, k, "spriv", cc, 5); call(t, k, "sd", cc, 5); call(t, k, "andTest", cc, 5); call(t, k, "andTest", cc, 0); call(t, k, "whileIs", cc, 5);
    }
    for (String leaf : new String[] {"P1a", "P1b", "P2a", "P5a", "P6a", "P6b", "P7a", "PSa", "PDa", "KN$NA", "KN$NB",
        "SPriv$X", "SPriv$Y", "SProt$X", "S3$M3$M4$L4", "S3$M3$L3", "S3$L2", "SDA", "SDB"}) {
      Class<?> lc = l.loadClass("review." + leaf);
      Object[] args = leaf.equals("P1a") || leaf.equals("KN$NA") || leaf.equals("SPriv$X") || leaf.equals("S3$M3$M4$L4") || leaf.equals("SDA") ? new Object[] {4} : new Object[0];
      PrintStream saved = System.out;
      var buf = new java.io.ByteArrayOutputStream();
      System.setOut(new PrintStream(buf, true, StandardCharsets.UTF_8));
      String r;
      try { r = outcome(() -> make(lc, args).getClass().getSuperclass().getName()); } finally { System.setOut(saved); }
      String printed = buf.toString(StandardCharsets.UTF_8).replace("\n", "\\n");
      out.println("jvm kotlinc new " + leaf + "(" + describe(args) + ") -> " + r + (printed.isEmpty() ? "" : " printed " + printed));
      checks++;
    }
  }

  static void jvmJava(String compiler, Map<String, byte[]> classes) throws Exception {
    Loader l = new Loader(Seal4a.class.getClassLoader(), classes);
    Class<?> k = l.loadClass("review.Seal4j");
    Object p = make(l.loadClass("review.P"), 3), q = make(l.loadClass("review.Q")), leaf = make(l.loadClass("review.Leaf")),
        conc = make(l.loadClass("review.Conc")), ex = l.loadClass("review.E").getEnumConstants()[0], ns = make(l.loadClass("review.NS")),
        ns2 = make(l.loadClass("review.NS2")), ext = make(l.loadClass("review.Ext")), al = make(l.loadClass("review.AL")),
        l6 = make(l.loadClass("review.L6")), va = make(l.loadClass("review.VA")), vb = make(l.loadClass("review.VB")),
        sfa = make(l.loadClass("review.SFA")), sma = make(l.loadClass("review.SMA")), z = make(l.loadClass("review.Z"));
    String t = compiler;
    for (Object r : new Object[] {p, q}) {
      call(t, k, "pat", r); call(t, k, "patNeg", r); call(t, k, "sw", r); call(t, k, "cast", r); call(t, k, "handler", r);
      call(t, k, "castElse", r); call(t, k, "diamond", r); call(t, k, "diamondCast", r);
    }
    call(t, k, "conc", leaf); call(t, k, "conc", conc); call(t, k, "dispV", va); call(t, k, "dispV", vb); call(t, k, "enumIs", ex);
    call(t, k, "nsIs", ns); call(t, k, "nsIs", ns2); call(t, k, "extIs", ext); call(t, k, "alIs", al); call(t, k, "l6", l6);
    call(t, k, "sfa", sfa); call(t, k, "sma", sma); call(t, k, "mkP"); call(t, k, "mkConc");
    out.println("jvm " + t + " Z is R? " + l.loadClass("review.R").isInstance(z) + "; P is R2? " + l.loadClass("review.R2").isInstance(p)
        + "; Conc.isAssignableFrom(Leaf) " + l.loadClass("review.Conc").isAssignableFrom(leaf.getClass()));
    checks++;
    // Round 2: a Java class root with a chain of tests, over a local that a join of two leaves gives (KS7's first form).
    for (boolean c : new boolean[] {true, false}) {
      call(t, k, "jpat", c, 5); call(t, k, "jand", c, 5); call(t, k, "jand", c, 0); call(t, k, "jsw", c, 5); call(t, k, "jcast", c, 5);
      call(t, k, "jreuse", c, 5); call(t, k, "jreuse", c, 0); call(t, k, "jn", c, 5); call(t, k, "eb", c);
    }
    call(t, k, "jm");
    for (String lf : new String[] {"J2a", "J3a", "JN$NA", "JN$NB", "JM$Leaf", "Outer$S$A", "Outer$S$B"}) {
      Class<?> lc = l.loadClass("review." + lf);
      Object[] args = lf.equals("JN$NA") || lf.equals("Outer$S$A") ? new Object[] {4} : new Object[0];
      out.println("jvm " + t + " new " + lf + "(" + describe(args) + ") -> " + outcome(() -> make(lc, args).getClass().getSuperclass().getName()));
      checks++;
    }
    // Round 3: an outer class as the nest host, and three levels of private constructors through one nest.
    Class<?> outer = l.loadClass("review.Outer"), jd = l.loadClass("review.JD");
    for (boolean c : new boolean[] {true, false}) { call(t, outer, "f", c, 5); call(t, jd, "jd", c); }
    out.println("jvm " + t + " JD.M2.L3.make() -> " + outcome(() -> method(l.loadClass("review.JD$M2$L3"), "make").invoke(null).getClass().getSuperclass().getName()));
    checks++;
  }

  // ---------------------------------------------------------------- 3. loading

  static byte[] gen(String name, int version, int access, String superName, String[] ifaces, String[] permitted, boolean field) {
    ClassWriter cw = new ClassWriter(0);
    cw.visit(version, access, name, null, superName, ifaces);
    if (permitted != null) for (String p : permitted) cw.visitPermittedSubclass(p);
    if (field) cw.visitField(Opcodes.ACC_PUBLIC, "extra", "I", null, null).visitEnd();
    if ((access & Opcodes.ACC_INTERFACE) == 0) {
      MethodVisitor mv = cw.visitMethod(Opcodes.ACC_PUBLIC, "<init>", "()V", null, null);
      mv.visitCode();
      mv.visitVarInsn(Opcodes.ALOAD, 0);
      mv.visitMethodInsn(Opcodes.INVOKESPECIAL, superName, "<init>", "()V", false);
      mv.visitInsn(Opcodes.RETURN);
      mv.visitMaxs(1, 1);
      mv.visitEnd();
    }
    cw.visitEnd();
    return cw.toByteArray();
  }

  static final int ABS = Opcodes.ACC_PUBLIC | Opcodes.ACC_ABSTRACT;
  static final int FIN = Opcodes.ACC_PUBLIC | Opcodes.ACC_FINAL;
  static final int IFC = Opcodes.ACC_PUBLIC | Opcodes.ACC_ABSTRACT | Opcodes.ACC_INTERFACE;
  static final String OBJ = "java/lang/Object";

  static void load(String tag, Loader l, String name) {
    out.println("load " + tag + ": " + name + " -> " + outcome(() -> l.loadClass(name.replace('/', '.'))));
    checks++;
  }

  static void loading(Map<String, byte[]> kt) throws Exception {
    ClassLoader app = Seal4a.class.getClassLoader();
    // L1: version 61, listed and unlisted subclasses; an unlisted implementation of a sealed interface.
    Map<String, byte[]> m = new LinkedHashMap<>();
    m.put("review/S61", gen("review/S61", Opcodes.V17, ABS, OBJ, null, new String[] {"review/A61"}, false));
    m.put("review/A61", gen("review/A61", Opcodes.V17, FIN, "review/S61", null, null, false));
    m.put("review/X61", gen("review/X61", Opcodes.V17, FIN, "review/S61", null, null, false));
    m.put("review/X49", gen("review/X49", Opcodes.V1_5, FIN, "review/S61", null, null, false));
    m.put("review/I61", gen("review/I61", Opcodes.V17, IFC, OBJ, null, new String[] {"review/IA61"}, false));
    m.put("review/IA61", gen("review/IA61", Opcodes.V17, FIN, OBJ, new String[] {"review/I61"}, null, false));
    m.put("review/IX61", gen("review/IX61", Opcodes.V17, FIN, OBJ, new String[] {"review/I61"}, null, false));
    m.put("review/J61", gen("review/J61", Opcodes.V17, IFC, OBJ, new String[] {"review/I61"}, null, false));
    Loader l = new Loader(app, m);
    load("L1 v61 listed", l, "review/A61");
    load("L1 v61 unlisted subclass", l, "review/X61");
    load("L1 v61 unlisted subclass whose own file is v49", l, "review/X49");
    load("L1 v61 listed implementation", l, "review/IA61");
    load("L1 v61 unlisted implementation", l, "review/IX61");
    load("L1 v61 unlisted subinterface", l, "review/J61");
    // L2: the attribute in a class file of version 60 (and 52): ignored?
    for (int v : new int[] {Opcodes.V16, Opcodes.V1_8}) {
      m = new LinkedHashMap<>();
      m.put("review/S" + v, gen("review/S" + v, v, ABS, OBJ, null, new String[] {"review/A" + v}, false));
      m.put("review/X" + v, gen("review/X" + v, Opcodes.V17, FIN, "review/S" + v, null, null, false));
      l = new Loader(app, m);
      load("L2 v" + v + " root loads", l, "review/S" + v);
      out.println("load L2 v" + v + " ASM wrote the attribute: " + (node(m.get("review/S" + v)).permittedSubclasses != null));
      load("L2 v" + v + " unlisted subclass (v61)", l, "review/X" + v);
    }
    // L3: an empty list; L4: a final class with the attribute; L4b: a non-abstract root (loads: KS1 (a) refuses it, the JVM does not).
    m = new LinkedHashMap<>();
    m.put("review/SE", gen("review/SE", Opcodes.V17, ABS, OBJ, null, new String[] {}, false));
    m.put("review/XE", gen("review/XE", Opcodes.V17, FIN, "review/SE", null, null, false));
    m.put("review/SFin", gen("review/SFin", Opcodes.V17, FIN, OBJ, null, new String[] {"review/XF"}, false));
    m.put("review/SConc", gen("review/SConc", Opcodes.V17, Opcodes.ACC_PUBLIC, OBJ, null, new String[] {"review/XC"}, false));
    m.put("review/XC", gen("review/XC", Opcodes.V17, FIN, "review/SConc", null, null, false));
    m.put("review/SSelf", gen("review/SSelf", Opcodes.V17, ABS, OBJ, null, new String[] {"review/SSelf"}, false));
    l = new Loader(app, m);
    load("L3 empty PermittedSubclasses", l, "review/SE");
    load("L3 subclass of the root with the empty list", l, "review/XE");
    load("L4 final class with PermittedSubclasses", l, "review/SFin");
    load("L4b concrete root", l, "review/SConc");
    final Loader lc = l;
    out.println("load L4b new SConc() -> " + outcome(() -> lc.loadClass("review.SConc").getConstructor().newInstance().getClass()));
    load("L4c root that lists itself", l, "review/SSelf");
    // L5: a subclass of a final class, at versions 49 and 65 (KS1: "it refuses any subclass of a final class").
    m = new LinkedHashMap<>();
    m.put("review/F65", gen("review/F65", Opcodes.V21, FIN, OBJ, null, null, false));
    m.put("review/G49", gen("review/G49", Opcodes.V1_5, Opcodes.ACC_PUBLIC, "review/F65", null, null, false));
    m.put("review/G65", gen("review/G65", Opcodes.V21, Opcodes.ACC_PUBLIC, "review/F65", null, null, false));
    m.put("review/F49", gen("review/F49", Opcodes.V1_5, FIN, OBJ, null, null, false));
    m.put("review/H49", gen("review/H49", Opcodes.V1_5, Opcodes.ACC_PUBLIC, "review/F49", null, null, false));
    l = new Loader(app, m);
    load("L5 v49 subclass of a final v65 class", l, "review/G49");
    load("L5 v65 subclass of a final v65 class", l, "review/G65");
    load("L5 v49 subclass of a final v49 class", l, "review/H49");
    // L6: a permitted subclass in another package of the unnamed module (JVMS 5.3.5: the same run-time package).
    m = new LinkedHashMap<>();
    m.put("review/SQ", gen("review/SQ", Opcodes.V17, ABS, OBJ, null, new String[] {"other/PQ", "review/AQ"}, false));
    m.put("other/PQ", gen("other/PQ", Opcodes.V17, FIN, "review/SQ", null, null, false));
    m.put("review/AQ", gen("review/AQ", Opcodes.V17, FIN, "review/SQ", null, null, false));
    l = new Loader(app, m);
    load("L6 public listed subclass in another package", l, "other/PQ");
    load("L6 listed subclass in the root's package", l, "review/AQ");
    m = new LinkedHashMap<>();
    m.put("review/SQ2", gen("review/SQ2", Opcodes.V17, ABS, OBJ, null, new String[] {"other/PQ2"}, false));
    m.put("other/PQ2", gen("other/PQ2", Opcodes.V17, Opcodes.ACC_FINAL, "review/SQ2", null, null, false));
    l = new Loader(app, m);
    load("L6 package-private listed subclass in another package", l, "other/PQ2");
    // L7: another loader. (a) the root in the parent, the listed leaf (same bytes) defined by a child: another run-time package.
    //     (b) a child that defines both: a second hierarchy; the parent's root is no supertype of the child's leaf.
    byte[] sc = gen("review/SC", Opcodes.V17, ABS, OBJ, null, new String[] {"review/AC"}, false);
    byte[] ac = gen("review/AC", Opcodes.V17, FIN, "review/SC", null, null, false);
    Loader parent = new Loader(app, Map.of("review/SC", sc));
    Loader child = new Loader(parent, Map.of("review/AC", ac));
    load("L7a root in the parent loader", parent, "review/SC");
    load("L7a listed leaf, same bytes, defined by a child loader", child, "review/AC");
    Loader both = new Loader(app, Map.of("review/SC", sc, "review/AC", ac));
    load("L7b a second loader defines the root and the leaf", both, "review/AC");
    out.println("load L7b parent's root isAssignableFrom the second loader's leaf: "
        + parent.loadClass("review.SC").isAssignableFrom(both.loadClass("review.AC")));
    // L8: a hidden class that extends a sealed class of the lookup's loader (the name of a hidden class is not a listed name).
    MethodHandles.Lookup lookup = MethodHandles.lookup();
    byte[] sh = gen("review/SH", Opcodes.V17, ABS, OBJ, null, new String[] {"review/AH"}, false);
    byte[] ah = gen("review/AH", Opcodes.V17, FIN, "review/SH", null, null, false);
    out.println("load L8 root defined in the app loader -> " + outcome(() -> lookup.defineClass(sh)));
    out.println("load L8 hidden class AH extends SH -> " + outcome(() -> lookup.defineHiddenClass(ah, false).lookupClass()));
    out.println("load L8 ordinary class AH extends SH -> " + outcome(() -> lookup.defineClass(ah)));
    checks += 3;
    // L9: a class of a permitted name with other bytes (a field, not final), in the root's loader and package: outside the analysed
    //     classes by the promise's definition; the JVM takes it by name. Then a subclass of it.
    byte[] si = gen("review/SI", Opcodes.V17, ABS, OBJ, null, new String[] {"review/AI"}, false);
    byte[] aiOther = gen("review/AI", Opcodes.V17, Opcodes.ACC_PUBLIC, "review/SI", null, null, true);
    byte[] zi = gen("review/ZI", Opcodes.V17, FIN, "review/AI", null, null, false);
    l = new Loader(app, Map.of("review/SI", si, "review/AI", aiOther, "review/ZI", zi));
    load("L9 listed name, other bytes (a field, not final)", l, "review/AI");
    load("L9 subclass of that class", l, "review/ZI");
    // L10: a listed class that does not extend the root.
    m = new LinkedHashMap<>();
    m.put("review/SU", gen("review/SU", Opcodes.V17, ABS, OBJ, null, new String[] {"review/AU", "review/UU"}, false));
    m.put("review/AU", gen("review/AU", Opcodes.V17, FIN, "review/SU", null, null, false));
    m.put("review/UU", gen("review/UU", Opcodes.V17, FIN, OBJ, null, null, false));
    l = new Loader(app, m);
    load("L10 listed class that extends Object", l, "review/UU");
    out.println("load L10 SU.isAssignableFrom(UU): " + l.loadClass("review.SU").isAssignableFrom(l.loadClass("review.UU")));
    // L11: the verifier's interface loophole (A12): a caller passes an Object where the parameter is the sealed interface I.
    ClassWriter cw = new ClassWriter(0);
    cw.visit(Opcodes.V21, Opcodes.ACC_PUBLIC, "review/Call", null, OBJ, null);
    MethodVisitor mv = cw.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "call", "(Ljava/lang/Object;)I", null, null);
    mv.visitCode();
    mv.visitVarInsn(Opcodes.ALOAD, 0);
    mv.visitMethodInsn(Opcodes.INVOKESTATIC, "review/Seal4Kt", "iface", "(Lreview/I;)I", false);
    mv.visitInsn(Opcodes.IRETURN);
    mv.visitMaxs(1, 1);
    mv.visitEnd();
    cw.visitEnd();
    Map<String, byte[]> withCall = new LinkedHashMap<>(kt);
    withCall.put("review/Call", cw.toByteArray());
    cw = new ClassWriter(0);
    cw.visit(Opcodes.V21, Opcodes.ACC_PUBLIC, "review/CallC", null, OBJ, null);
    mv = cw.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "callClass", "(Ljava/lang/Object;)I", null, null);
    mv.visitCode();
    mv.visitVarInsn(Opcodes.ALOAD, 0);
    mv.visitMethodInsn(Opcodes.INVOKESTATIC, "review/Seal4Kt", "ifIs", "(Lreview/S;)I", false);
    mv.visitInsn(Opcodes.IRETURN);
    mv.visitMaxs(1, 1);
    mv.visitEnd();
    cw.visitEnd();
    withCall.put("review/CallC", cw.toByteArray());
    Loader lk = new Loader(app, withCall);
    Class<?> callC = lk.loadClass("review.Call");
    Object ia = make(lk.loadClass("review.IA"), 4);
    call("L11 Object passed as the sealed interface I:", callC, "call", new Object());
    call("L11 IA passed as I:", callC, "call", ia);
    out.println("load L11 Object passed as the sealed class S (the verifier checks a class) -> " + outcome(() -> method(lk.loadClass("review.CallC"), "callClass").invoke(null, new Object())));
    checks++;
    // L13: the same loophole through a field of the sealed interface type (putfield is not checked against an interface either),
    //      an array of it (aastore checks the class at run time), and a call through the interface (invokeinterface checks too).
    cw = new ClassWriter(0);
    cw.visit(Opcodes.V21, Opcodes.ACC_PUBLIC, "review/Holder", null, OBJ, null);
    cw.visitField(Opcodes.ACC_PUBLIC, "i", "Lreview/I;", null, null).visitEnd();
    cw.visitField(Opcodes.ACC_PUBLIC, "arr", "[Lreview/I;", null, null).visitEnd();
    mv = cw.visitMethod(Opcodes.ACC_PUBLIC, "<init>", "()V", null, null);
    mv.visitCode(); mv.visitVarInsn(Opcodes.ALOAD, 0); mv.visitMethodInsn(Opcodes.INVOKESPECIAL, OBJ, "<init>", "()V", false);
    mv.visitInsn(Opcodes.RETURN); mv.visitMaxs(1, 1); mv.visitEnd();
    mv = cw.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "poke", "(Lreview/Holder;Ljava/lang/Object;)V", null, null);
    mv.visitCode(); mv.visitVarInsn(Opcodes.ALOAD, 0); mv.visitVarInsn(Opcodes.ALOAD, 1);
    mv.visitFieldInsn(Opcodes.PUTFIELD, "review/Holder", "i", "Lreview/I;"); mv.visitInsn(Opcodes.RETURN); mv.visitMaxs(2, 2); mv.visitEnd();
    mv = cw.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "read", "(Lreview/Holder;)I", null, null);
    mv.visitCode(); mv.visitVarInsn(Opcodes.ALOAD, 0); mv.visitFieldInsn(Opcodes.GETFIELD, "review/Holder", "i", "Lreview/I;");
    mv.visitMethodInsn(Opcodes.INVOKESTATIC, "review/Seal4Kt", "iface", "(Lreview/I;)I", false); mv.visitInsn(Opcodes.IRETURN); mv.visitMaxs(1, 1); mv.visitEnd();
    mv = cw.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "store", "(Lreview/Holder;Ljava/lang/Object;)V", null, null);
    mv.visitCode(); mv.visitVarInsn(Opcodes.ALOAD, 0); mv.visitInsn(Opcodes.ICONST_1); mv.visitTypeInsn(Opcodes.ANEWARRAY, "review/I");
    mv.visitInsn(Opcodes.DUP); mv.visitInsn(Opcodes.ICONST_0); mv.visitVarInsn(Opcodes.ALOAD, 1); mv.visitInsn(Opcodes.AASTORE);
    mv.visitFieldInsn(Opcodes.PUTFIELD, "review/Holder", "arr", "[Lreview/I;"); mv.visitInsn(Opcodes.RETURN); mv.visitMaxs(5, 2); mv.visitEnd();
    mv = cw.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "hash", "(Ljava/lang/Object;)I", null, null);
    mv.visitCode(); mv.visitVarInsn(Opcodes.ALOAD, 0); mv.visitMethodInsn(Opcodes.INVOKEINTERFACE, "review/I", "hashCode", "()I", true);
    mv.visitInsn(Opcodes.IRETURN); mv.visitMaxs(1, 1); mv.visitEnd();
    cw.visitEnd();
    Map<String, byte[]> withHolder = new LinkedHashMap<>(kt);
    withHolder.put("review/Holder", cw.toByteArray());
    Loader lh = new Loader(app, withHolder);
    Class<?> holderC = lh.loadClass("review.Holder");
    Object holder = holderC.getConstructor().newInstance();
    Object ia2 = make(lh.loadClass("review.IA"), 4);
    out.println("jvm L13 putfield of an Object into a field of type I -> " + outcome(() -> { method(holderC, "poke").invoke(null, holder, new Object()); return "stored " + holderC.getField("i").get(holder).getClass().getName(); }));
    out.println("jvm L13 iface(h.i) with that Object in the field -> " + outcome(() -> method(holderC, "read").invoke(null, holder)));
    out.println("jvm L13 aastore of an Object into an I[] -> " + outcome(() -> { method(holderC, "store").invoke(null, holder, new Object()); return "stored"; }));
    out.println("jvm L13 aastore of an IA into an I[] -> " + outcome(() -> { method(holderC, "store").invoke(null, holder, ia2); return "stored"; }));
    out.println("jvm L13 invokeinterface I.hashCode on an Object -> " + outcome(() -> method(holderC, "hash").invoke(null, new Object())));
    out.println("jvm L13 invokeinterface I.hashCode on an IA -> " + outcome(() -> method(holderC, "hash").invoke(null, ia2) != null ? "ok (a value)" : "null"));
    checks += 6;
    // L12: instanceof of a package-private leaf from another package: resolution, and a null operand.
    m = new LinkedHashMap<>();
    m.put("review/SA", gen("review/SA", Opcodes.V17, ABS, OBJ, null, new String[] {"review/AA"}, false));
    m.put("review/AA", gen("review/AA", Opcodes.V17, Opcodes.ACC_FINAL, "review/SA", null, null, false));
    cw = new ClassWriter(0);
    cw.visit(Opcodes.V21, Opcodes.ACC_PUBLIC, "other/Acc", null, OBJ, null);
    mv = cw.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "t", "(Ljava/lang/Object;)I", null, null);
    mv.visitCode();
    mv.visitVarInsn(Opcodes.ALOAD, 0);
    mv.visitTypeInsn(Opcodes.INSTANCEOF, "review/AA");
    mv.visitInsn(Opcodes.IRETURN);
    mv.visitMaxs(1, 1);
    mv.visitEnd();
    cw.visitEnd();
    m.put("other/Acc", cw.toByteArray());
    l = new Loader(app, m);
    Class<?> acc = l.loadClass("other.Acc");
    call("L12 instanceof of a package-private leaf from another package,", acc, "t", (Object) null);
    call("L12 instanceof of a package-private leaf from another package,", acc, "t", new Object());
  }

  // ---------------------------------------------------------------- 3b. loading, round 2

  /** A class with one constructor: {@code aload_0; <pushes>; invokespecial superName.<init>superDesc; return}, and optional nest attributes. */
  static byte[] genCtor(String name, int access, String superName, String[] permitted, int ctorAccess, String ctorDesc,
      String calleeOwner, String calleeDesc, int[] pushes, int maxStack, String nestHost, String[] nestMembers) {
    ClassWriter cw = new ClassWriter(0);
    cw.visit(Opcodes.V17, access, name, null, superName, null);
    if (permitted != null) for (String p : permitted) cw.visitPermittedSubclass(p);
    if (nestHost != null) cw.visitNestHost(nestHost);
    if (nestMembers != null) for (String m : nestMembers) cw.visitNestMember(m);
    MethodVisitor mv = cw.visitMethod(ctorAccess, "<init>", ctorDesc, null, null);
    mv.visitCode();
    mv.visitVarInsn(Opcodes.ALOAD, 0);
    for (int p : pushes) mv.visitInsn(p);
    mv.visitMethodInsn(Opcodes.INVOKESPECIAL, calleeOwner, "<init>", calleeDesc, false);
    mv.visitInsn(Opcodes.RETURN);
    mv.visitMaxs(maxStack, 1 + org.objectweb.asm.Type.getArgumentsAndReturnSizes(ctorDesc) / 4);
    mv.visitEnd();
    cw.visitEnd();
    return cw.toByteArray();
  }

  static final int[] NONE = {};

  static void construct(String tag, Loader l, String name) {
    out.println("load " + tag + ": new " + name + "() -> " + outcome(() -> {
      Class<?> c = l.loadClass(name.replace('/', '.'));
      Constructor<?> k = c.getDeclaredConstructor();
      k.setAccessible(true);
      return k.newInstance().getClass().getSuperclass().getName();
    }));
    checks++;
  }

  /** A version-49 class (no StackMapTable) with one static method {@code (Lreview/S;)I} whose code the caller writes. */
  interface Body { void write(MethodVisitor mv, org.objectweb.asm.Label l); }

  static byte[] genTest(String name, Body body) {
    ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_MAXS);
    cw.visit(Opcodes.V1_5, Opcodes.ACC_PUBLIC, name, null, OBJ, null);
    MethodVisitor mv = cw.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "t", "(Lreview/S;)I", null, null);
    mv.visitCode();
    body.write(mv, new org.objectweb.asm.Label());
    mv.visitMaxs(0, 0);
    mv.visitEnd();
    cw.visitEnd();
    return cw.toByteArray();
  }

  static void loading2(Map<String, byte[]> kt) throws Exception {
    ClassLoader app = Seal4a.class.getClassLoader();
    // L14: the access and the resolution of a delegation chain (KS2.5 names neither). The verifier checks no access and no
    //      existence of an <init>; the JVM does, at the call.
    // (a) a private root constructor called by a listed leaf, no nest: IllegalAccessError at the leaf's call.
    Map<String, byte[]> m = new LinkedHashMap<>();
    m.put("review/ND14a", genCtor("review/ND14a", ABS, OBJ, new String[] {"review/NL14a"}, Opcodes.ACC_PRIVATE, "()V", OBJ, "()V", NONE, 1, null, null));
    m.put("review/NL14a", genCtor("review/NL14a", FIN, "review/ND14a", null, Opcodes.ACC_PUBLIC, "()V", "review/ND14a", "()V", NONE, 1, null, null));
    // (b) the same with NestHost and NestMembers: javac's nested form.
    m.put("review/ND14b", genCtor("review/ND14b", ABS, OBJ, new String[] {"review/NL14b"}, Opcodes.ACC_PRIVATE, "()V", OBJ, "()V", NONE, 1, null, new String[] {"review/NL14b"}));
    m.put("review/NL14b", genCtor("review/NL14b", FIN, "review/ND14b", null, Opcodes.ACC_PUBLIC, "()V", "review/ND14b", "()V", NONE, 1, "review/ND14b", null));
    // (c) the private call one level up: the leaf calls the intermediate node's package-private delegation, which calls the
    //     root's private one, no nest. The error is thrown inside the chain that the model drops.
    m.put("review/ND14c", genCtor("review/ND14c", ABS, OBJ, new String[] {"review/NM14c"}, Opcodes.ACC_PRIVATE, "()V", OBJ, "()V", NONE, 1, null, null));
    m.put("review/NM14c", genCtor("review/NM14c", ABS, "review/ND14c", new String[] {"review/NL14c"}, 0, "()V", "review/ND14c", "()V", NONE, 1, null, null));
    m.put("review/NL14c", genCtor("review/NL14c", FIN, "review/NM14c", null, Opcodes.ACC_PUBLIC, "()V", "review/NM14c", "()V", NONE, 1, null, null));
    // (d) the intermediate node's delegation names a constructor its superclass does not declare: NoSuchMethodError.
    m.put("review/ND14d", genCtor("review/ND14d", ABS, OBJ, new String[] {"review/NM14d"}, Opcodes.ACC_PUBLIC, "()V", OBJ, "()V", NONE, 1, null, null));
    m.put("review/NM14d", genCtor("review/NM14d", ABS, "review/ND14d", new String[] {"review/NL14d"}, 0, "()V", "review/ND14d", "(I)V", new int[] {Opcodes.ICONST_0}, 2, null, null));
    m.put("review/NL14d", genCtor("review/NL14d", FIN, "review/NM14d", null, Opcodes.ACC_PUBLIC, "()V", "review/NM14d", "()V", NONE, 1, null, null));
    // (e) a protected root constructor called by a public listed leaf in another package: the JVM allows it (a subclass), L19's
    //     strict form does not link it (no compiler writes it in the unnamed module: JLS 8.1.6).
    m.put("review/ND14e", genCtor("review/ND14e", ABS, OBJ, new String[] {"other/NL14e"}, Opcodes.ACC_PROTECTED, "()V", OBJ, "()V", NONE, 1, null, null));
    m.put("other/NL14e", genCtor("other/NL14e", FIN, "review/ND14e", null, Opcodes.ACC_PUBLIC, "()V", "review/ND14e", "()V", NONE, 1, null, null));
    Loader l = new Loader(app, m);
    construct("L14a private root constructor, no nest", l, "review/NL14a");
    construct("L14b private root constructor, NestHost/NestMembers", l, "review/NL14b");
    construct("L14c private call inside the chain (intermediate node), no nest", l, "review/NL14c");
    construct("L14d chain names a constructor the superclass lacks", l, "review/NL14d");
    construct("L14e protected root constructor, public leaf in another package", l, "other/NL14e");
    // L15: a class listed twice.
    m = new LinkedHashMap<>();
    m.put("review/SDup", gen("review/SDup", Opcodes.V17, ABS, OBJ, null, new String[] {"review/ADup", "review/ADup"}, false));
    m.put("review/ADup", gen("review/ADup", Opcodes.V17, FIN, "review/SDup", null, null, false));
    l = new Loader(app, m);
    load("L15 root that lists a class twice", l, "review/SDup");
    load("L15 the class listed twice", l, "review/ADup");
    // L16: a listed leaf that cannot be written (two instance fields of one name, different descriptors): the JVM loads it.
    ClassWriter cw = new ClassWriter(0);
    cw.visit(Opcodes.V17, FIN, "review/AW", null, "review/SW", null);
    cw.visitField(Opcodes.ACC_PUBLIC, "x", "I", null, null).visitEnd();
    cw.visitField(Opcodes.ACC_PUBLIC, "x", "J", null, null).visitEnd();
    MethodVisitor mv = cw.visitMethod(Opcodes.ACC_PUBLIC, "<init>", "()V", null, null);
    mv.visitCode(); mv.visitVarInsn(Opcodes.ALOAD, 0); mv.visitMethodInsn(Opcodes.INVOKESPECIAL, "review/SW", "<init>", "()V", false);
    mv.visitInsn(Opcodes.RETURN); mv.visitMaxs(1, 1); mv.visitEnd();
    cw.visitEnd();
    m = new LinkedHashMap<>();
    m.put("review/SW", gen("review/SW", Opcodes.V17, ABS, OBJ, null, new String[] {"review/AW"}, false));
    m.put("review/AW", cw.toByteArray());
    l = new Loader(app, m);
    load("L16 listed leaf with two instance fields named x (I and J)", l, "review/AW");
    // L17: the edges of a test (KS3.3): a branch other than ifeq/ifne on the test, a branch whose two edges enter one block, and the
    //      tested value kept on the stack across the branch (L15's stack variable).
    Map<String, byte[]> withTests = new LinkedHashMap<>(kt);
    withTests.put("review/T17a", genTest("review/T17a", (v, lab) -> {   // instanceof A; ifge L (always jumps); L: checkcast A
      v.visitVarInsn(Opcodes.ALOAD, 0); v.visitTypeInsn(Opcodes.INSTANCEOF, "review/A"); v.visitJumpInsn(Opcodes.IFGE, lab);
      v.visitInsn(Opcodes.ICONST_M1); v.visitInsn(Opcodes.IRETURN);
      v.visitLabel(lab); v.visitVarInsn(Opcodes.ALOAD, 0); v.visitTypeInsn(Opcodes.CHECKCAST, "review/A");
      v.visitMethodInsn(Opcodes.INVOKEVIRTUAL, "review/A", "getX", "()I", false); v.visitInsn(Opcodes.IRETURN);
    }));
    withTests.put("review/T17b", genTest("review/T17b", (v, lab) -> {   // instanceof A; ifeq L; L: checkcast A (both edges enter one block)
      v.visitVarInsn(Opcodes.ALOAD, 0); v.visitTypeInsn(Opcodes.INSTANCEOF, "review/A"); v.visitJumpInsn(Opcodes.IFEQ, lab);
      v.visitLabel(lab); v.visitVarInsn(Opcodes.ALOAD, 0); v.visitTypeInsn(Opcodes.CHECKCAST, "review/A");
      v.visitMethodInsn(Opcodes.INVOKEVIRTUAL, "review/A", "getX", "()I", false); v.visitInsn(Opcodes.IRETURN);
    }));
    withTests.put("review/T17c", genTest("review/T17c", (v, lab) -> {   // dup; instanceof A; ifeq L; checkcast A (the copy on the stack)
      v.visitVarInsn(Opcodes.ALOAD, 0); v.visitInsn(Opcodes.DUP); v.visitTypeInsn(Opcodes.INSTANCEOF, "review/A"); v.visitJumpInsn(Opcodes.IFEQ, lab);
      v.visitTypeInsn(Opcodes.CHECKCAST, "review/A"); v.visitMethodInsn(Opcodes.INVOKEVIRTUAL, "review/A", "getX", "()I", false); v.visitInsn(Opcodes.IRETURN);
      v.visitLabel(lab); v.visitInsn(Opcodes.POP); v.visitInsn(Opcodes.ICONST_M1); v.visitInsn(Opcodes.IRETURN);
    }));
    withTests.put("review/T17d", genTest("review/T17d", (v, lab) -> {   // instanceof A; ifne L (the jump edge is true); checkcast A on the fall-through
      v.visitVarInsn(Opcodes.ALOAD, 0); v.visitTypeInsn(Opcodes.INSTANCEOF, "review/A"); v.visitJumpInsn(Opcodes.IFNE, lab);
      v.visitVarInsn(Opcodes.ALOAD, 0); v.visitTypeInsn(Opcodes.CHECKCAST, "review/A");
      v.visitMethodInsn(Opcodes.INVOKEVIRTUAL, "review/A", "getX", "()I", false); v.visitInsn(Opcodes.IRETURN);
      v.visitLabel(lab); v.visitInsn(Opcodes.ICONST_M1); v.visitInsn(Opcodes.IRETURN);
    }));
    Loader lt = new Loader(app, withTests);
    Object a17 = make(lt.loadClass("review.A"), 5), b17 = make(lt.loadClass("review.B"));
    for (String c : new String[] {"T17a", "T17b", "T17c", "T17d"}) {
      Class<?> tc = lt.loadClass("review." + c);
      call("L17 " + c, tc, "t", a17);
      call("L17 " + c, tc, "t", b17);
    }
  }

  // ---------------------------------------------------------------- 3c. nests, round 3

  /** A class with one constructor {@code <ctorAccess> <init>()V: aload_0; invokespecial sup.<init>()V; return}, nest attributes and a version. */
  static byte[] genNest(String name, int access, String sup, String[] permitted, int ctorAccess, String host, String[] members, int version) {
    ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_MAXS);
    cw.visit(version, (access & Opcodes.ACC_INTERFACE) != 0 ? access : access | Opcodes.ACC_SUPER, name, null, sup, null);
    if (host != null) cw.visitNestHost(host);
    if (members != null) for (String m : members) cw.visitNestMember(m);
    if (permitted != null) for (String p : permitted) cw.visitPermittedSubclass(p);
    if ((access & Opcodes.ACC_INTERFACE) == 0) {
      MethodVisitor mv = cw.visitMethod(ctorAccess, "<init>", "()V", null, null);
      mv.visitCode();
      mv.visitVarInsn(Opcodes.ALOAD, 0);
      mv.visitMethodInsn(Opcodes.INVOKESPECIAL, sup, "<init>", "()V", false);
      mv.visitInsn(Opcodes.RETURN);
      mv.visitMaxs(0, 0);
      mv.visitEnd();
    }
    cw.visitEnd();
    return cw.toByteArray();
  }

  record NCls(String name, int access, String sup, String[] permitted, int ctorAccess, String host, String[] members, int version) {}

  static String brief(Throwable t) {
    String m = String.valueOf(t.getMessage()).replaceAll(" \\(.*", "");
    return t.getClass().getSimpleName() + ": " + (m.length() > 110 ? m.substring(0, 110) + "..." : m);
  }

  /** new L() in a fresh loader: "ok", or the exception's class and message. */
  static String nestRun(Map<String, byte[]> b, String leaf) {
    try {
      Class<?> l = Class.forName(leaf.replace('/', '.'), false, new Loader(ClassLoader.getPlatformClassLoader(), b));
      l.getDeclaredConstructor().newInstance();
      return "ok";
    } catch (InvocationTargetException e) {
      return brief(e.getCause());
    } catch (Throwable t) {
      return "load " + brief(t);
    }
  }

  /**
   * The prediction: every call of the chain from a class X to a private <init> of its superclass Y is allowed when
   * X.getNestHost() == Y.getNestHost(). {@code linkFirst} links and initializes the leaf before asking; {@code dFirst} asks
   * Y's host before X's (the design asks X's first, as JVMS 5.4.4 orders the two).
   */
  static String nestPredict(Map<String, byte[]> b, String leaf, boolean linkFirst, boolean dFirst, Map<String, Integer> ctorAccess) {
    try {
      Class<?> x = Class.forName(leaf.replace('/', '.'), linkFirst, new Loader(ClassLoader.getPlatformClassLoader(), b));
      List<String> hosts = new ArrayList<>();
      boolean ok = true;
      while (x.getSuperclass() != null && x.getSuperclass() != Object.class) {
        Class<?> y = x.getSuperclass();
        Integer acc = ctorAccess.get(y.getName().replace('.', '/'));
        if (acc != null && (acc & Opcodes.ACC_PRIVATE) != 0) {
          Class<?> hx, hy;
          if (dFirst) { hy = y.getNestHost(); hx = x.getNestHost(); } else { hx = x.getNestHost(); hy = y.getNestHost(); }
          hosts.add(x.getSimpleName() + "->" + hx.getSimpleName() + " " + y.getSimpleName() + "->" + hy.getSimpleName());
          ok &= hx == hy;
        }
        x = y;
      }
      return (ok ? "ok" : "IllegalAccessError") + " " + hosts;
    } catch (Throwable t) {
      return "load " + brief(t);
    }
  }

  static void nests() {
    int v = Opcodes.V21;
    int ABSn = Opcodes.ACC_PUBLIC | Opcodes.ACC_ABSTRACT, FINn = Opcodes.ACC_PUBLIC | Opcodes.ACC_FINAL, PUB = Opcodes.ACC_PUBLIC;
    int PRIV = Opcodes.ACC_PRIVATE, PKG = 0;
    int IFACE = Opcodes.ACC_PUBLIC | Opcodes.ACC_INTERFACE | Opcodes.ACC_ABSTRACT;
    String[] none = null;
    LinkedHashMap<String, List<NCls>> cases = new LinkedHashMap<>();
    // The note's twenty (docs/notes/m6-t4a-r2/Nest.java), as the architect planted them.
    cases.put("n01 root host, lists the leaf (javac's JN)", List.of(
        new NCls("n01/R", ABSn, OBJ, new String[] {"n01/L"}, PRIV, null, new String[] {"n01/L"}, v),
        new NCls("n01/L", FINn, "n01/R", none, PUB, "n01/R", none, v)));
    cases.put("n02 no nest attributes", List.of(
        new NCls("n02/R", ABSn, OBJ, new String[] {"n02/L"}, PRIV, null, none, v),
        new NCls("n02/L", FINn, "n02/R", none, PUB, null, none, v)));
    cases.put("n03 leaf names the root as host, root has no NestMembers", List.of(
        new NCls("n03/R", ABSn, OBJ, new String[] {"n03/L"}, PRIV, null, none, v),
        new NCls("n03/L", FINn, "n03/R", none, PUB, "n03/R", none, v)));
    cases.put("n04 root lists the leaf, leaf has no NestHost", List.of(
        new NCls("n04/R", ABSn, OBJ, new String[] {"n04/L"}, PRIV, null, new String[] {"n04/L"}, v),
        new NCls("n04/L", FINn, "n04/R", none, PUB, null, none, v)));
    cases.put("n05 leaf names the root, root lists another class", List.of(
        new NCls("n05/R", ABSn, OBJ, new String[] {"n05/L"}, PRIV, null, new String[] {"n05/Other"}, v),
        new NCls("n05/L", FINn, "n05/R", none, PUB, "n05/R", none, v)));
    cases.put("n06 a third class hosts both (javac's nested hierarchy in an outer class)", List.of(
        new NCls("n06/H", PUB, OBJ, none, PUB, null, new String[] {"n06/R", "n06/L"}, v),
        new NCls("n06/R", ABSn, OBJ, new String[] {"n06/L"}, PRIV, "n06/H", none, v),
        new NCls("n06/L", FINn, "n06/R", none, PUB, "n06/H", none, v)));
    cases.put("n07 a third class lists the leaf only", List.of(
        new NCls("n07/H", PUB, OBJ, none, PUB, null, new String[] {"n07/L"}, v),
        new NCls("n07/R", ABSn, OBJ, new String[] {"n07/L"}, PRIV, "n07/H", none, v),
        new NCls("n07/L", FINn, "n07/R", none, PUB, "n07/H", none, v)));
    cases.put("n08 both name a host that is not found", List.of(
        new NCls("n08/R", ABSn, OBJ, new String[] {"n08/L"}, PRIV, "n08/Missing", none, v),
        new NCls("n08/L", FINn, "n08/R", none, PUB, "n08/Missing", none, v)));
    cases.put("n09 the leaf at version 52 names the root, root lists it", List.of(
        new NCls("n09/R", ABSn, OBJ, new String[] {"n09/L"}, PRIV, null, new String[] {"n09/L"}, v),
        new NCls("n09/L", FINn, "n09/R", none, PUB, "n09/R", none, Opcodes.V1_8)));
    cases.put("n10 a host in another package lists both", List.of(
        new NCls("o10/H", PUB, OBJ, none, PUB, null, new String[] {"n10/R", "n10/L"}, v),
        new NCls("n10/R", ABSn, OBJ, new String[] {"n10/L"}, PRIV, "o10/H", none, v),
        new NCls("n10/L", FINn, "n10/R", none, PUB, "o10/H", none, v)));
    cases.put("n11 an interface hosts both", List.of(
        new NCls("n11/H", IFACE, OBJ, none, PUB, null, new String[] {"n11/R", "n11/L"}, v),
        new NCls("n11/R", ABSn, OBJ, new String[] {"n11/L"}, PRIV, "n11/H", none, v),
        new NCls("n11/L", FINn, "n11/R", none, PUB, "n11/H", none, v)));
    cases.put("n12 the root host lists the leaf twice in NestMembers", List.of(
        new NCls("n12/R", ABSn, OBJ, new String[] {"n12/L"}, PRIV, null, new String[] {"n12/L", "n12/L"}, v),
        new NCls("n12/L", FINn, "n12/R", none, PUB, "n12/R", none, v)));
    cases.put("n13 the leaf hosts the root", List.of(
        new NCls("n13/R", ABSn, OBJ, new String[] {"n13/L"}, PRIV, "n13/L", none, v),
        new NCls("n13/L", FINn, "n13/R", none, PUB, null, new String[] {"n13/R"}, v)));
    cases.put("n14 a package-private intermediate node, both below the root host (javac's JM)", List.of(
        new NCls("n14/R", ABSn, OBJ, new String[] {"n14/M"}, PRIV, null, new String[] {"n14/M", "n14/L"}, v),
        new NCls("n14/M", ABSn, "n14/R", new String[] {"n14/L"}, PKG, "n14/R", none, v),
        new NCls("n14/L", FINn, "n14/M", none, PUB, "n14/R", none, v)));
    cases.put("n15 as n14, the root does not list the intermediate node", List.of(
        new NCls("n15/R", ABSn, OBJ, new String[] {"n15/M"}, PRIV, null, new String[] {"n15/L"}, v),
        new NCls("n15/M", ABSn, "n15/R", new String[] {"n15/L"}, PKG, "n15/R", none, v),
        new NCls("n15/L", FINn, "n15/M", none, PUB, "n15/R", none, v)));
    cases.put("n16 a host with both NestHost and NestMembers", List.of(
        new NCls("n16/H", PUB, OBJ, none, PUB, "n16/X", new String[] {"n16/R", "n16/L"}, v),
        new NCls("n16/X", PUB, OBJ, none, PUB, null, new String[] {"n16/H"}, v),
        new NCls("n16/R", ABSn, OBJ, new String[] {"n16/L"}, PRIV, "n16/H", none, v),
        new NCls("n16/L", FINn, "n16/R", none, PUB, "n16/H", none, v)));
    cases.put("n17 the leaf names an array class as its host", List.of(
        new NCls("n17/R", ABSn, OBJ, new String[] {"n17/L"}, PRIV, null, new String[] {"n17/L"}, v),
        new NCls("n17/L", FINn, "n17/R", none, PUB, "[Ln17/R;", none, v)));
    cases.put("n18 the leaf names itself as its host", List.of(
        new NCls("n18/R", ABSn, OBJ, new String[] {"n18/L"}, PRIV, null, new String[] {"n18/L"}, v),
        new NCls("n18/L", FINn, "n18/R", none, PUB, "n18/L", none, v)));
    cases.put("n19 a private intermediate node called by a leaf, all below the root host", List.of(
        new NCls("n19/R", ABSn, OBJ, new String[] {"n19/M"}, PKG, null, new String[] {"n19/M", "n19/L"}, v),
        new NCls("n19/M", ABSn, "n19/R", new String[] {"n19/L"}, PRIV, "n19/R", none, v),
        new NCls("n19/L", FINn, "n19/M", none, PUB, "n19/R", none, v)));
    cases.put("n20 a third class at version 54 lists both (NestMembers below 55)", List.of(
        new NCls("n20/H", PUB, OBJ, none, PUB, null, new String[] {"n20/R", "n20/L"}, Opcodes.V10),
        new NCls("n20/R", ABSn, OBJ, new String[] {"n20/L"}, PRIV, "n20/H", none, v),
        new NCls("n20/L", FINn, "n20/R", none, PUB, "n20/H", none, v)));
    // Round 3's own: the host's access and shape, a host the JDK has, a host that cannot load, the root with both attributes,
    // three private levels, a name that matches by package only, a leaf in another package than the host it names.
    cases.put("n21 a package-private host in the package lists both", List.of(
        new NCls("n21/H", PKG, OBJ, none, PUB, null, new String[] {"n21/R", "n21/L"}, v),
        new NCls("n21/R", ABSn, OBJ, new String[] {"n21/L"}, PRIV, "n21/H", none, v),
        new NCls("n21/L", FINn, "n21/R", none, PUB, "n21/H", none, v)));
    cases.put("n22 three levels, every constructor private, the root hosts all (javac's JD)", List.of(
        new NCls("n22/R", ABSn, OBJ, new String[] {"n22/M"}, PRIV, null, new String[] {"n22/M", "n22/L"}, v),
        new NCls("n22/M", ABSn, "n22/R", new String[] {"n22/L"}, PRIV, "n22/R", none, v),
        new NCls("n22/L", FINn, "n22/M", none, PUB, "n22/R", none, v)));
    cases.put("n23 both name java/lang/Object as their host", List.of(
        new NCls("n23/R", ABSn, OBJ, new String[] {"n23/L"}, PRIV, OBJ, none, v),
        new NCls("n23/L", FINn, "n23/R", none, PUB, OBJ, none, v)));
    cases.put("n24 the host extends itself (ClassCircularityError at its resolution)", List.of(
        new NCls("n24/H", PUB, "n24/H", none, PUB, null, new String[] {"n24/R", "n24/L"}, v),
        new NCls("n24/R", ABSn, OBJ, new String[] {"n24/L"}, PRIV, "n24/H", none, v),
        new NCls("n24/L", FINn, "n24/R", none, PUB, "n24/H", none, v)));
    cases.put("n25 the root names itself as its host and lists the leaf", List.of(
        new NCls("n25/R", ABSn, OBJ, new String[] {"n25/L"}, PRIV, "n25/R", new String[] {"n25/L"}, v),
        new NCls("n25/L", FINn, "n25/R", none, PUB, "n25/R", none, v)));
    cases.put("n26 the host lists the leaf, the leaf names the host, the root names nobody (the chain's other end)", List.of(
        new NCls("n26/H", PUB, OBJ, none, PUB, null, new String[] {"n26/R", "n26/L"}, v),
        new NCls("n26/R", ABSn, OBJ, new String[] {"n26/L"}, PRIV, null, none, v),
        new NCls("n26/L", FINn, "n26/R", none, PUB, "n26/H", none, v)));
    cases.put("n27 the host is final and abstract-free, at version 55 exactly", List.of(
        new NCls("n27/H", FINn, OBJ, none, PUB, null, new String[] {"n27/R", "n27/L"}, Opcodes.V11),
        new NCls("n27/R", ABSn, OBJ, new String[] {"n27/L"}, PRIV, "n27/H", none, v),
        new NCls("n27/L", FINn, "n27/R", none, PUB, "n27/H", none, v)));
    cases.put("n28 the root hosts the leaf through a host whose NestMembers names the leaf by a name of another package", List.of(
        new NCls("n28/R", ABSn, OBJ, new String[] {"n28/L"}, PRIV, null, new String[] {"o28/L"}, v),
        new NCls("n28/L", FINn, "n28/R", none, PUB, "n28/R", none, v)));

    int agree = 0, total = 0;
    for (Map.Entry<String, List<NCls>> e : cases.entrySet()) {
      Map<String, byte[]> b = new LinkedHashMap<>();
      Map<String, Integer> acc = new LinkedHashMap<>();
      String leaf = null;
      for (NCls c : e.getValue()) {
        b.put(c.name, genNest(c.name, c.access, c.sup, c.permitted, c.ctorAccess, c.host, c.members, c.version));
        acc.put(c.name, c.ctorAccess);
        if (c.name.endsWith("/L")) leaf = c.name;
      }
      String run = nestRun(b, leaf);
      String nest = nestPredict(b, leaf, false, false, acc);
      String linked = nestPredict(b, leaf, true, false, acc);
      String dfirst = nestPredict(b, leaf, false, true, acc);
      String head = run.startsWith("load ") ? "load" : run.split(":")[0];   // a load failure on both sides is agreement (the tree is refused)
      boolean same = head.equals(nest.split(" ")[0]) && head.equals(linked.split(" ")[0]) && head.equals(dfirst.split(" ")[0]);
      total++;
      if (same) agree++;
      out.println("nest " + (same ? "agree  " : "DIFFER ") + e.getKey());
      out.println("  run:    " + norm(run));
      out.println("  nest:   " + norm(nest));
      if (!linked.equals(nest)) out.println("  linked: " + norm(linked));
      if (!dfirst.equals(nest)) out.println("  dfirst: " + norm(dfirst));
      checks++;
    }
    out.println("nest cases " + total + ", the nest test agrees with the run on " + agree);
    // The flags of an <init> (JVMS 4.6), at version 61 (the lowest a node can have, CF4) and 65 (D6).
    String[][] flags = {{"static", "8"}, {"final", "16"}, {"synchronized", "32"}, {"native", "256"}, {"abstract", "1024"},
        {"strict", "2048"}, {"varargs", "128"}, {"synthetic", "4096"}, {"bridge", "64"}};
    for (int fv : new int[] {Opcodes.V17, Opcodes.V21}) for (String[] f : flags) {
      int extra = Integer.parseInt(f[1]);
      String n = "f" + (fv & 0xffff) + "/" + f[0].substring(0, 1).toUpperCase() + f[0].substring(1);
      ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_MAXS);
      cw.visit(fv, FINn | Opcodes.ACC_SUPER, n, null, OBJ, null);
      MethodVisitor mv = cw.visitMethod(PUB | extra, "<init>", "()V", null, null);
      if ((extra & (Opcodes.ACC_NATIVE | Opcodes.ACC_ABSTRACT)) == 0) {
        mv.visitCode();
        if ((extra & Opcodes.ACC_STATIC) == 0) { mv.visitVarInsn(Opcodes.ALOAD, 0); mv.visitMethodInsn(Opcodes.INVOKESPECIAL, OBJ, "<init>", "()V", false); }
        mv.visitInsn(Opcodes.RETURN);
        mv.visitMaxs(0, 0);
      }
      mv.visitEnd();
      cw.visitEnd();
      Map<String, byte[]> b = Map.of(n, cw.toByteArray());
      String o;
      try {
        Class<?> c = Class.forName(n.replace('/', '.'), true, new Loader(ClassLoader.getPlatformClassLoader(), b));
        try { c.getDeclaredConstructor().newInstance(); o = "loads, links, new completes"; }
        catch (InvocationTargetException ex) { o = "loads, links, new throws " + brief(ex.getCause()); }
        catch (Throwable t) { o = "loads, links, reflection " + brief(t); }
      } catch (Throwable t) { o = "load " + brief(t); }
      out.println("flag <init> v" + (fv & 0xffff) + " " + f[0] + ": " + o);
      checks++;
    }
  }

  // ---------------------------------------------------------------- 3d. delegations, round 3

  static void delegations3() throws Exception {
    ClassLoader app = Seal4a.class.getClassLoader();
    // L18: a node whose ()V pushes a dynamically computed constant of descriptor I (an "ldc of an int" to the verifier) before
    //      its call of the (I)V delegation; the bootstrap method throws, so new of the variant shows whether the push runs code.
    ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_MAXS);
    cw.visit(Opcodes.V21, ABS | Opcodes.ACC_SUPER, "review/ND18", null, OBJ, null);
    cw.visitPermittedSubclass("review/NL18");
    MethodVisitor mv = cw.visitMethod(0, "<init>", "(I)V", null, null);
    mv.visitCode(); mv.visitVarInsn(Opcodes.ALOAD, 0); mv.visitMethodInsn(Opcodes.INVOKESPECIAL, OBJ, "<init>", "()V", false); mv.visitInsn(Opcodes.RETURN); mv.visitMaxs(0, 0); mv.visitEnd();
    mv = cw.visitMethod(0, "<init>", "()V", null, null);
    mv.visitCode(); mv.visitVarInsn(Opcodes.ALOAD, 0);
    mv.visitLdcInsn(new org.objectweb.asm.ConstantDynamic("c", "I", new org.objectweb.asm.Handle(Opcodes.H_INVOKESTATIC, "review/ND18", "bsm",
        "(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/Class;)I", false)));
    mv.visitMethodInsn(Opcodes.INVOKESPECIAL, "review/ND18", "<init>", "(I)V", false); mv.visitInsn(Opcodes.RETURN); mv.visitMaxs(0, 0); mv.visitEnd();
    mv = cw.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "bsm", "(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/Class;)I", null, null);
    mv.visitCode(); mv.visitTypeInsn(Opcodes.NEW, "java/lang/IllegalStateException"); mv.visitInsn(Opcodes.DUP); mv.visitLdcInsn("the bootstrap method ran");
    mv.visitMethodInsn(Opcodes.INVOKESPECIAL, "java/lang/IllegalStateException", "<init>", "(Ljava/lang/String;)V", false); mv.visitInsn(Opcodes.ATHROW); mv.visitMaxs(0, 0); mv.visitEnd();
    cw.visitEnd();
    Map<String, byte[]> m = new LinkedHashMap<>();
    m.put("review/ND18", cw.toByteArray());
    m.put("review/NL18", genCtor("review/NL18", FIN, "review/ND18", null, Opcodes.ACC_PUBLIC, "()V", "review/ND18", "()V", NONE, 1, null, null));
    Loader l = new Loader(app, m);
    out.println("load L18 the node's ()V is `aload_0; ldc <CONSTANT_Dynamic c:I>; invokespecial ND18.<init>(I)V; return` (ASM tag " + Opcodes.LDC + ", the pool entry's tag is CONSTANT_Dynamic)");
    construct("L18 a dynamic constant pushed by a node's constructor", l, "review/NL18");
    // L20: the variant's constructor skips a level: NL20 extends NM20 extends ND20, and calls ND20.<init>()V (JVMS 4.10.1.9).
    m = new LinkedHashMap<>();
    m.put("review/ND20", genCtor("review/ND20", ABS, OBJ, new String[] {"review/NM20"}, Opcodes.ACC_PUBLIC, "()V", OBJ, "()V", NONE, 1, null, null));
    m.put("review/NM20", genCtor("review/NM20", ABS, "review/ND20", new String[] {"review/NL20"}, Opcodes.ACC_PUBLIC, "()V", "review/ND20", "()V", NONE, 1, null, null));
    m.put("review/NL20", genCtor("review/NL20", FIN, "review/NM20", null, Opcodes.ACC_PUBLIC, "()V", "review/ND20", "()V", NONE, 1, null, null));
    l = new Loader(app, m);
    construct("L20 the variant's constructor names its grandparent's <init>", l, "review/NL20");
    // L21: a node's ()V calls its own ()V on this (the verifier takes the current class): the chain never reaches Object.
    m = new LinkedHashMap<>();
    m.put("review/ND21", genCtor("review/ND21", ABS, OBJ, new String[] {"review/NL21"}, Opcodes.ACC_PUBLIC, "()V", "review/ND21", "()V", NONE, 1, null, null));
    m.put("review/NL21", genCtor("review/NL21", FIN, "review/ND21", null, Opcodes.ACC_PUBLIC, "()V", "review/ND21", "()V", NONE, 1, null, null));
    l = new Loader(app, m);
    final Loader l21 = l;
    out.println("load L21 a node's ()V that calls itself: new review/NL21() -> " + outcome(() -> {
      Class<?> c = l21.loadClass("review.NL21");
      try { c.getDeclaredConstructor().newInstance(); return "ok"; } catch (InvocationTargetException e) { return e.getCause().getClass().getName(); }
    }));
    checks++;
    // L22: a delegation with the flags the format check admits (strict, varargs, synthetic) at version 61.
    cw = new ClassWriter(ClassWriter.COMPUTE_MAXS);
    cw.visit(Opcodes.V17, ABS | Opcodes.ACC_SUPER, "review/ND22", null, OBJ, null);
    cw.visitPermittedSubclass("review/NL22");
    mv = cw.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STRICT | Opcodes.ACC_VARARGS | Opcodes.ACC_SYNTHETIC, "<init>", "([I)V", null, null);
    mv.visitCode(); mv.visitVarInsn(Opcodes.ALOAD, 0); mv.visitMethodInsn(Opcodes.INVOKESPECIAL, OBJ, "<init>", "()V", false); mv.visitInsn(Opcodes.RETURN); mv.visitMaxs(0, 0); mv.visitEnd();
    cw.visitEnd();
    m = new LinkedHashMap<>();
    m.put("review/ND22", cw.toByteArray());
    m.put("review/NL22", genCtor("review/NL22", FIN, "review/ND22", null, Opcodes.ACC_PUBLIC, "()V", "review/ND22", "([I)V", new int[] {Opcodes.ACONST_NULL}, 2, null, null));
    l = new Loader(app, m);
    construct("L22 a strict varargs synthetic delegation ([I)V, called with aconst_null", l, "review/NL22");
  }

  // ---------------------------------------------------------------- 3e. edges, round 3

  /** A version-49 class with one static method {@code desc} whose code the caller writes. */
  static byte[] genTest2(String name, String desc, Body body) {
    ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_MAXS);
    cw.visit(Opcodes.V1_5, Opcodes.ACC_PUBLIC, name, null, OBJ, null);
    MethodVisitor mv = cw.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "t", desc, null, null);
    mv.visitCode();
    body.write(mv, new org.objectweb.asm.Label());
    mv.visitMaxs(0, 0);
    mv.visitEnd();
    cw.visitEnd();
    return cw.toByteArray();
  }

  static void castX(MethodVisitor v, int local) {
    v.visitVarInsn(Opcodes.ALOAD, local); v.visitTypeInsn(Opcodes.CHECKCAST, "review/A");
    v.visitMethodInsn(Opcodes.INVOKEVIRTUAL, "review/A", "getX", "()I", false); v.visitInsn(Opcodes.IRETURN);
  }

  static void edges3(Map<String, byte[]> kt) throws Exception {
    Map<String, byte[]> withTests = new LinkedHashMap<>(kt);
    // Each: `aload 0; instanceof A; <branch> L`; the narrowing on the fall-through or at L, as the comment says.
    withTests.put("review/T17e", genTest2("review/T17e", "(Lreview/S;)I", (v, lab) -> {   // ifgt L; L: cast (T's edge)
      v.visitVarInsn(Opcodes.ALOAD, 0); v.visitTypeInsn(Opcodes.INSTANCEOF, "review/A"); v.visitJumpInsn(Opcodes.IFGT, lab);
      v.visitInsn(Opcodes.ICONST_M1); v.visitInsn(Opcodes.IRETURN); v.visitLabel(lab); castX(v, 0);
    }));
    withTests.put("review/T17f", genTest2("review/T17f", "(Lreview/S;)I", (v, lab) -> {   // ifle L; cast on the fall-through (F's edge)
      v.visitVarInsn(Opcodes.ALOAD, 0); v.visitTypeInsn(Opcodes.INSTANCEOF, "review/A"); v.visitJumpInsn(Opcodes.IFLE, lab);
      castX(v, 0); v.visitLabel(lab); v.visitInsn(Opcodes.ICONST_M1); v.visitInsn(Opcodes.IRETURN);
    }));
    withTests.put("review/T17g", genTest2("review/T17g", "(Lreview/S;)I", (v, lab) -> {   // iflt L; cast on the fall-through (F's edge: 0 and 1)
      v.visitVarInsn(Opcodes.ALOAD, 0); v.visitTypeInsn(Opcodes.INSTANCEOF, "review/A"); v.visitJumpInsn(Opcodes.IFLT, lab);
      castX(v, 0); v.visitLabel(lab); v.visitInsn(Opcodes.ICONST_M1); v.visitInsn(Opcodes.IRETURN);
    }));
    withTests.put("review/T17h", genTest2("review/T17h", "(Lreview/S;)I", (v, lab) -> {   // iconst_1; if_icmpeq L; L: cast (T's edge, constant 1)
      v.visitVarInsn(Opcodes.ALOAD, 0); v.visitTypeInsn(Opcodes.INSTANCEOF, "review/A"); v.visitInsn(Opcodes.ICONST_1); v.visitJumpInsn(Opcodes.IF_ICMPEQ, lab);
      v.visitInsn(Opcodes.ICONST_M1); v.visitInsn(Opcodes.IRETURN); v.visitLabel(lab); castX(v, 0);
    }));
    withTests.put("review/T17i", genTest2("review/T17i", "(Lreview/S;)I", (v, lab) -> {   // iconst_1; if_icmpne L; cast on the fall-through (F's edge, constant 1)
      v.visitVarInsn(Opcodes.ALOAD, 0); v.visitTypeInsn(Opcodes.INSTANCEOF, "review/A"); v.visitInsn(Opcodes.ICONST_1); v.visitJumpInsn(Opcodes.IF_ICMPNE, lab);
      castX(v, 0); v.visitLabel(lab); v.visitInsn(Opcodes.ICONST_M1); v.visitInsn(Opcodes.IRETURN);
    }));
    withTests.put("review/T17j", genTest2("review/T17j", "(Lreview/S;)I", (v, lab) -> {   // iconst_2; if_icmplt L; L: cast (T's edge: 0 and 1 are both < 2)
      v.visitVarInsn(Opcodes.ALOAD, 0); v.visitTypeInsn(Opcodes.INSTANCEOF, "review/A"); v.visitInsn(Opcodes.ICONST_2); v.visitJumpInsn(Opcodes.IF_ICMPLT, lab);
      v.visitInsn(Opcodes.ICONST_M1); v.visitInsn(Opcodes.IRETURN); v.visitLabel(lab); castX(v, 0);
    }));
    withTests.put("review/T17k", genTest2("review/T17k", "(Lreview/S;)I", (v, lab) -> {   // iconst_1; swap; if_icmpeq L (the constant first); L: cast
      v.visitVarInsn(Opcodes.ALOAD, 0); v.visitTypeInsn(Opcodes.INSTANCEOF, "review/A"); v.visitInsn(Opcodes.ICONST_1); v.visitInsn(Opcodes.SWAP); v.visitJumpInsn(Opcodes.IF_ICMPEQ, lab);
      v.visitInsn(Opcodes.ICONST_M1); v.visitInsn(Opcodes.IRETURN); v.visitLabel(lab); castX(v, 0);
    }));
    withTests.put("review/T17l", genTest2("review/T17l", "(Lreview/S;Lreview/S;)I", (v, lab) -> {   // ifeq L; aload 1; astore 0 (a kill); cast local 0
      v.visitVarInsn(Opcodes.ALOAD, 0); v.visitTypeInsn(Opcodes.INSTANCEOF, "review/A"); v.visitJumpInsn(Opcodes.IFEQ, lab);
      v.visitVarInsn(Opcodes.ALOAD, 1); v.visitVarInsn(Opcodes.ASTORE, 0); castX(v, 0); v.visitLabel(lab); v.visitInsn(Opcodes.ICONST_M1); v.visitInsn(Opcodes.IRETURN);
    }));
    withTests.put("review/T17m", genTest2("review/T17m", "(Lreview/S;Lreview/S;)I", (v, lab) -> {   // the kill before the test: aload 1; astore 0; then test and cast local 0 (no fact lost)
      v.visitVarInsn(Opcodes.ALOAD, 1); v.visitVarInsn(Opcodes.ASTORE, 0);
      v.visitVarInsn(Opcodes.ALOAD, 0); v.visitTypeInsn(Opcodes.INSTANCEOF, "review/A"); v.visitJumpInsn(Opcodes.IFEQ, lab);
      castX(v, 0); v.visitLabel(lab); v.visitInsn(Opcodes.ICONST_M1); v.visitInsn(Opcodes.IRETURN);
    }));
    withTests.put("review/T17n", genTest2("review/T17n", "(Lreview/S;)I", (v, lab) -> {   // tableswitch on the test: 1 -> L (cast), default -> -1
      org.objectweb.asm.Label dflt = new org.objectweb.asm.Label();
      v.visitVarInsn(Opcodes.ALOAD, 0); v.visitTypeInsn(Opcodes.INSTANCEOF, "review/A"); v.visitTableSwitchInsn(1, 1, dflt, lab);
      v.visitLabel(lab); castX(v, 0); v.visitLabel(dflt); v.visitInsn(Opcodes.ICONST_M1); v.visitInsn(Opcodes.IRETURN);
    }));
    withTests.put("review/T17o", genTest2("review/T17o", "(Lreview/S;)I", (v, lab) -> {   // the test, then a call that takes local 0, then the cast
      v.visitVarInsn(Opcodes.ALOAD, 0); v.visitTypeInsn(Opcodes.INSTANCEOF, "review/A"); v.visitJumpInsn(Opcodes.IFEQ, lab);
      v.visitVarInsn(Opcodes.ALOAD, 0); v.visitMethodInsn(Opcodes.INVOKESTATIC, "review/Seal4Kt", "mid", "(Lreview/S;)I", false); v.visitInsn(Opcodes.POP);
      castX(v, 0); v.visitLabel(lab); v.visitInsn(Opcodes.ICONST_M1); v.visitInsn(Opcodes.IRETURN);
    }));
    withTests.put("review/T17p", genTest2("review/T17p", "(Lreview/S;)I", (v, lab) -> {   // the test's result stored, loaded and branched on at once (viaBool's form)
      v.visitVarInsn(Opcodes.ALOAD, 0); v.visitTypeInsn(Opcodes.INSTANCEOF, "review/A"); v.visitVarInsn(Opcodes.ISTORE, 1); v.visitVarInsn(Opcodes.ILOAD, 1); v.visitJumpInsn(Opcodes.IFEQ, lab);
      castX(v, 0); v.visitLabel(lab); v.visitInsn(Opcodes.ICONST_M1); v.visitInsn(Opcodes.IRETURN);
    }));
    withTests.put("review/T17q", genTest2("review/T17q", "(Lreview/S;)I", (v, lab) -> {   // the test's operand stored across the branch: aload 0; instanceof A; aload 0; astore 1; ifeq L; cast local 1
      v.visitVarInsn(Opcodes.ALOAD, 0); v.visitTypeInsn(Opcodes.INSTANCEOF, "review/A"); v.visitVarInsn(Opcodes.ALOAD, 0); v.visitVarInsn(Opcodes.ASTORE, 1); v.visitJumpInsn(Opcodes.IFEQ, lab);
      castX(v, 1); v.visitLabel(lab); v.visitInsn(Opcodes.ICONST_M1); v.visitInsn(Opcodes.IRETURN);
    }));
    Loader lt = new Loader(Seal4a.class.getClassLoader(), withTests);
    Object a17 = make(lt.loadClass("review.A"), 5), b17 = make(lt.loadClass("review.B"));
    for (String c : new String[] {"T17e", "T17f", "T17g", "T17h", "T17i", "T17j", "T17k", "T17n", "T17o", "T17p", "T17q"}) {
      Class<?> tc = lt.loadClass("review." + c);
      call("L17 " + c, tc, "t", a17);
      call("L17 " + c, tc, "t", b17);
    }
    for (String c : new String[] {"T17l", "T17m"}) {
      Class<?> tc = lt.loadClass("review." + c);
      call("L17 " + c, tc, "t", a17, b17);
      call("L17 " + c, tc, "t", b17, a17);
    }
  }

  // ---------------------------------------------------------------- 4. stdlib

  static final List<String> PREDEFINED = List.of("java.lang.Throwable", "java.lang.Exception", "java.lang.RuntimeException",
      "java.lang.NullPointerException", "java.lang.ArithmeticException", "java.lang.IndexOutOfBoundsException",
      "java.lang.ArrayIndexOutOfBoundsException", "java.lang.NegativeArraySizeException", "java.lang.ArrayStoreException",
      "java.lang.IllegalArgumentException", "java.lang.IllegalStateException", "java.lang.UnsupportedOperationException");

  /** L35's trivial code for a constructor of descriptor ()V or (String)V: {@code aload_0; [aload_1 | ldc String]; invokespecial S.<init>(..); return}. */
  static String trivial(MethodNode mn, String sup) {
    List<AbstractInsnNode> ops = new ArrayList<>();
    for (AbstractInsnNode i : mn.instructions) if (i.getOpcode() >= 0) ops.add(i);
    if (!mn.tryCatchBlocks.isEmpty()) return "handler";
    int n = ops.size();
    if (n < 3 || n > 4) return "other";
    if (!(ops.get(0) instanceof VarInsnNode v0 && v0.getOpcode() == Opcodes.ALOAD && v0.var == 0)) return "other";
    AbstractInsnNode callI = ops.get(n - 2);
    if (!(callI instanceof MethodInsnNode mi && mi.getOpcode() == Opcodes.INVOKESPECIAL && mi.owner.equals(sup) && mi.name.equals("<init>") && !mi.itf)) return "other";
    if (ops.get(n - 1).getOpcode() != Opcodes.RETURN) return "other";
    String pushed = "";
    if (n == 4) {
      AbstractInsnNode p = ops.get(1);
      if (p instanceof VarInsnNode v1 && v1.getOpcode() == Opcodes.ALOAD && v1.var == 1 && mn.desc.equals("(Ljava/lang/String;)V")) pushed = "(Ljava/lang/String;)V";
      else if (p instanceof LdcInsnNode ld && ld.cst instanceof String) pushed = "(Ljava/lang/String;)V";
      else return "other";
    } else pushed = "()V";
    return mi.desc.equals(pushed) ? "trivial" : "other";
  }

  static void stdlibAll() throws Exception {
    Path jar = Compilers.kotlinStdlib();
    Map<String, byte[]> lib = new TreeMap<>();
    try (JarFile j = new JarFile(jar.toFile())) {
      for (var en : java.util.Collections.list(j.entries())) {
        if (!en.getName().endsWith(".class") || en.getName().startsWith("META-INF/")) continue;
        lib.put(en.getName().substring(0, en.getName().length() - 6), j.getInputStream(en).readAllBytes());
      }
    }
    Map<String, String> sup = new java.util.HashMap<>();
    for (var e : lib.entrySet()) sup.put(e.getKey(), new ClassReader(e.getValue()).getSuperName());
    int seen = 0;
    for (String name : lib.keySet()) {
      // The chain through the library, then the JDK: throwable when java/lang/Throwable is on it.
      List<String> chain = new ArrayList<>();
      String c = name;
      while (c != null && lib.containsKey(c)) { chain.add(c); c = sup.get(c); }
      String first = c;   // the first class outside the library
      boolean throwable = false;
      if (first != null) {
        try { throwable = Throwable.class.isAssignableFrom(Class.forName(first.replace('/', '.'), false, ClassLoader.getPlatformClassLoader())); }
        catch (Throwable t) { throwable = false; }
      }
      if (!throwable) continue;
      seen++;
      ClassNode cn = node(lib.get(name));
      boolean nameOk = cn.name.replace('/', '.').matches("[A-Za-z_$][A-Za-z0-9_$]*(\\.[A-Za-z_$][A-Za-z0-9_$]*)*");
      boolean predefined = PREDEFINED.contains(first.replace('/', '.'));
      boolean errorChain = false;
      try { errorChain = Error.class.isAssignableFrom(Class.forName(first.replace('/', '.'), false, ClassLoader.getPlatformClassLoader())); } catch (Throwable t) { }
      // Each library class of the chain: its two constructors, fillInStackTrace, <clinit>, and the super call's link (L35 clean (b)).
      StringBuilder ctors = new StringBuilder();
      boolean allTrivial = true, fist = false, clinit = false, clean = true;
      for (String k : chain) {
        ClassNode kn = node(lib.get(k));
        String ks = sup.get(k);
        List<String> parts = new ArrayList<>();
        for (MethodNode mn : kn.methods) {
          if (mn.name.equals("fillInStackTrace")) fist = true;
          if (mn.name.equals("<clinit>")) clinit = true;
          if (!mn.name.equals("<init>")) continue;
          boolean two = mn.desc.equals("()V") || mn.desc.equals("(Ljava/lang/String;)V");
          String t = two ? trivial(mn, ks) : "-";
          if (two && !t.equals("trivial")) allTrivial = false;
          if (two && t.equals("trivial")) {
            // clean (b): the superclass declares the constructor that the call names, not private, accessible.
            MethodInsnNode mi = null;
            for (AbstractInsnNode i : mn.instructions) if (i instanceof MethodInsnNode m2 && m2.getOpcode() == Opcodes.INVOKESPECIAL) mi = m2;
            boolean declared = false;
            if (lib.containsKey(ks)) {
              for (MethodNode sm : node(lib.get(ks)).methods) if (sm.name.equals("<init>") && sm.desc.equals(mi.desc) && (sm.access & Opcodes.ACC_PRIVATE) == 0) declared = true;
            } else {
              try {
                Class<?> sc = Class.forName(ks.replace('/', '.'), false, ClassLoader.getPlatformClassLoader());
                Class<?>[] ps = mi.desc.equals("()V") ? new Class<?>[0] : new Class<?>[] {String.class};
                int mod = sc.getDeclaredConstructor(ps).getModifiers();
                declared = !java.lang.reflect.Modifier.isPrivate(mod);
              } catch (Throwable t2) { declared = false; }
            }
            if (!declared) clean = false;
          }
          parts.add(mn.desc.replace("Ljava/lang/", "L").replace("Lkotlin/", "Lk/") + (two ? ":" + t : ""));
        }
        ctors.append(k.substring(k.lastIndexOf('/') + 1)).append(parts).append(' ');
      }
      boolean modeled = nameOk && predefined && !errorChain && allTrivial && !fist && clean;
      out.println("stdlib-throwable " + cn.name + " v" + (cn.version & 0xffff) + " [" + flags(cn.access) + "] chain=" + chain.size()
          + " first-outside=" + first + " predefined=" + predefined + " ctors=" + ctors.toString().trim()
          + " fillInStackTrace=" + fist + " clinit=" + clinit + " clean=" + clean + " name-ok=" + nameOk + " => KS4: " + (modeled ? "modeled" : "not modeled"));
      checks++;
    }
    out.println("stdlib-throwable classes: " + seen + " of " + lib.size() + " in " + jar.getFileName());
  }

  static void stdlib() throws Exception {
    Path jar = Compilers.kotlinStdlib();
    try (JarFile j = new JarFile(jar.toFile())) {
      var entry = j.getJarEntry("kotlin/NoWhenBranchMatchedException.class");
      byte[] b = j.getInputStream(entry).readAllBytes();
      ClassNode cn = node(b);
      out.println("stdlib " + jar.getFileName() + " " + cn.name + " v" + (cn.version & 0xffff) + " [" + flags(cn.access) + "] super=" + cn.superName
          + " ifaces=" + cn.interfaces + " fields=" + cn.fields.size());
      for (MethodNode mn : cn.methods) out.println("  " + mn.name + mn.desc + " [" + flags(mn.access) + "]: " + insns(mn));
      checks++;
      Class<?> c = Class.forName("kotlin.NoWhenBranchMatchedException");
      List<String> supers = new ArrayList<>();
      for (Class<?> s = c.getSuperclass(); s != null; s = s.getSuperclass()) supers.add(s.getName());
      out.println("stdlib superclass chain: " + supers);
    }
  }
}
