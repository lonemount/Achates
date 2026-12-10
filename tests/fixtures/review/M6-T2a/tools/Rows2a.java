package review;

import achates.fixture.Compilers;
import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import java.io.IOException;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.math.BigInteger;
import java.net.URI;
import java.net.URL;
import java.net.URLClassLoader;
import java.nio.file.FileSystem;
import java.nio.file.FileSystems;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.Deque;
import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.TreeMap;
import java.util.jar.JarFile;
import java.util.stream.Stream;
import org.objectweb.asm.ClassReader;
import org.objectweb.asm.Opcodes;
import org.objectweb.asm.Type;
import org.objectweb.asm.tree.AbstractInsnNode;
import org.objectweb.asm.tree.ClassNode;
import org.objectweb.asm.tree.FieldInsnNode;
import org.objectweb.asm.tree.IincInsnNode;
import org.objectweb.asm.tree.IntInsnNode;
import org.objectweb.asm.tree.InvokeDynamicInsnNode;
import org.objectweb.asm.tree.JumpInsnNode;
import org.objectweb.asm.tree.LabelNode;
import org.objectweb.asm.tree.LdcInsnNode;
import org.objectweb.asm.tree.LookupSwitchInsnNode;
import org.objectweb.asm.tree.MethodInsnNode;
import org.objectweb.asm.tree.MethodNode;
import org.objectweb.asm.tree.MultiANewArrayInsnNode;
import org.objectweb.asm.tree.TableSwitchInsnNode;
import org.objectweb.asm.tree.TypeInsnNode;
import org.objectweb.asm.tree.VarInsnNode;
import org.objectweb.asm.util.Printer;

/**
 * Review M6-T2a, step 0: probes of "Task 2: the design" (plan/M6-tasks.md, KU1 to KU4, on M5's E1 to E3), written from the
 * design text, the promise texts and the JVMS alone, before any text or code.
 *
 * <p>Sections of the output (one line each, pinned in expected/probes.txt):
 * <ul>
 *   <li>{@code shape}: every method of the classes that the pinned kotlinc writes for kt/Unsigned2a.kt with the fixture flags
 *       (achates.fixture.Compilers), as a flat instruction list: what KU1 must measure, construct by construct.
 *   <li>{@code call}: the census of the calls in those classes, by exact owner, name and descriptor, with counts: KU1's rows
 *       are among these, and nothing else is.
 *   <li>{@code G}: a second reading of E3's grammar over the closure (by {@code invokestatic} edges alone) of every static
 *       callee of the census that a platform class declares, resolved as the harness's loader would (the JDK image first, then
 *       the pinned standard library jar), with each method's verdict, the classes the closure can initialize, and the flags
 *       that E2's P1 reads. KU1's eleven rows are read whether or not the census reaches them.
 *   <li>{@code shadow}: the JVM with a class of the unit named {@code kotlin.jvm.internal.Intrinsics} (java/) on the class path
 *       before the standard library, as achates.fixture.Compilers.classPath orders it, and after it: which class runs inside
 *       the library's {@code UnsignedKt.uintCompare}, and what the probe functions return then (finding F1).
 *   <li>{@code achates}: today's lifter on six entries, with and without that class on the class path (bin/achates extract
 *       --closure): the verdicts of record before M6-T2c, which its reviewer step re-pins. A lifted method's line names the
 *       target of every {@code call} of its IR, in the document's order (M6-T2c's reviewer step: {@code divI} links KU2's
 *       {@code Integer.divideUnsigned(II)I}, the callee its refusal named before).
 *   <li>{@code edge}: the seven JDK rows of KU1 and the two standard-library comparisons on the edge values that the reviewer's
 *       question names (0, 1, 2^31 - 1, 2^31, 2^32 - 1, 2^63 - 1, 2^63, 2^64 - 1, a divisor of 0 and of the unsigned maximum),
 *       on the pinned JVM, each cell checked against a BigInteger reading in this program, and once more in a child JVM after
 *       C2 compiled each row's wrapper with the row's intrinsic (the table must be equal cell by cell).
 * </ul>
 *
 * <p>Usage: {@code Rows2a <set dir> <scratch dir> <repo root>}; {@code Rows2a --c2 <reps>} prints the edge table after warming
 * up each wrapper (the child of the {@code edge} section).
 */
public final class Rows2a {
  static final String STDLIB_INTRINSICS = "kotlin/jvm/internal/Intrinsics";
  static final List<String[]> KU1 = List.of(
      new String[] {"java/lang/Integer", "divideUnsigned", "(II)I"},
      new String[] {"java/lang/Integer", "remainderUnsigned", "(II)I"},
      new String[] {"java/lang/Integer", "compareUnsigned", "(II)I"},
      new String[] {"java/lang/Integer", "toUnsignedLong", "(I)J"},
      new String[] {"java/lang/Long", "divideUnsigned", "(JJ)J"},
      new String[] {"java/lang/Long", "remainderUnsigned", "(JJ)J"},
      new String[] {"java/lang/Long", "compareUnsigned", "(JJ)I"},
      new String[] {"kotlin/UInt", "constructor-impl", "(I)I"},
      new String[] {"kotlin/ULong", "constructor-impl", "(J)J"},
      new String[] {"kotlin/UByte", "constructor-impl", "(B)B"},
      new String[] {"kotlin/UShort", "constructor-impl", "(S)S"});

  public static void main(String[] args) throws Exception {
    if (args.length == 2 && args[0].equals("--c2")) {
      for (String s : Edges.compiled(Integer.parseInt(args[1]))) {
        System.err.println(s);    // stderr: the JVM's -XX:+PrintCompilation and -XX:+PrintIntrinsics write to stdout, between lines
      }
      return;
    }
    Path set = Path.of(args[0]).toAbsolutePath();
    Path scratch = Path.of(args[1]).toAbsolutePath();
    Path root = Path.of(args[2]).toAbsolutePath();
    Path outKt = Files.createDirectories(scratch.resolve("kt"));
    Path outShadow = Files.createDirectories(scratch.resolve("shadow"));
    Path jar = Compilers.kotlinStdlib();

    compile("kotlinc", set.resolve("kt/Unsigned2a.kt"), outKt);
    compile("javac", set.resolve("java/kotlin/jvm/internal/Intrinsics.java"), outShadow);
    Map<String, ClassNode> classes = read(outKt);

    System.out.println("== shapes: what the pinned kotlinc writes (" + Compilers.version("kotlinc") + ", flags " + Compilers.flags("kotlinc") + ")");
    Map<String, Integer> census = new TreeMap<>();
    for (ClassNode cn : classes.values()) {
      for (MethodNode m : cn.methods) {
        System.out.println("shape " + cn.name + "." + m.name + m.desc + (m.instructions.size() == 0 ? " (no code)" : ": " + shape(m)));
        for (AbstractInsnNode in : m.instructions) {
          if (in instanceof MethodInsnNode mi) {
            census.merge(Printer.OPCODES[mi.getOpcode()].toLowerCase() + " " + mi.owner + "." + mi.name + mi.desc, 1, Integer::sum);
          }
        }
      }
    }
    System.out.println("== calls: the census by exact owner, name and descriptor");
    census.entrySet().stream().sorted((a, b) -> b.getValue().equals(a.getValue()) ? a.getKey().compareTo(b.getKey()) : b.getValue() - a.getValue())
        .forEach(e -> System.out.println("call " + e.getValue() + " " + e.getKey()));

    System.out.println("== G: E3's grammar over each platform static callee's closure (resolved in the image, then the pinned standard library)");
    Resolver res = new Resolver(jar);
    LinkedHashSet<String> roots = new LinkedHashSet<>();
    for (String[] r : KU1) {
      roots.add(r[0] + "." + r[1] + r[2]);
    }
    for (String k : census.keySet()) {
      if (k.startsWith("invokestatic ") && (k.contains(" kotlin/") || k.contains(" java/")) && !classes.containsKey(k.substring(13, k.indexOf('.')))) {
        roots.add(k.substring(13));
      }
    }
    for (String r : roots) {
      System.out.println(res.closure(r));
    }

    System.out.println("== shadow: the unit's kotlin.jvm.internal.Intrinsics on the class path (java/), as the harness orders it and after the jar");
    String[][] calls = {{"review.Unsigned2aKt", "inR-WZ4Q5Ns", "5"}, {"review.Unsigned2aKt", "inR-WZ4Q5Ns", "11"}, {"review.Unsigned2aKt", "cmpB-YVftJsw", "1", "2"},
        {"review.Unsigned2aKt", "ltI-feOb9K0", "1", "2"}, {"review.Unsigned2aKt", "loopU-WZ4Q5Ns", "4"}, {"review.Unsigned2aKt", "maxI-feOb9K0", "-1", "1"}};
    shadow("unit before the jar (Compilers.classPath order)", List.of(outShadow, outKt, jar), calls);
    shadow("no shadow", List.of(outKt, jar), calls);
    shadow("jar before the unit", List.of(jar, outShadow, outKt), calls);

    System.out.println("== achates: today's lifter (bin/achates extract --closure), with and without the shadow class on the class path");
    List<String> entries = List.of("review.Unsigned2aKt#inR-WZ4Q5Ns(I)Z", "review.Unsigned2aKt#cmpB-YVftJsw(BB)I", "review.Unsigned2aKt#fieldRead(Lreview/F;)J",
        "review.Unsigned2aKt#B2b(B)B", "review.Unsigned2aKt#divI-feOb9K0(II)I", "review.Unsigned2aKt#addB-YVftJsw(BB)I", "review.Unsigned2aKt#twice-WZ4Q5Ns(I)I");
    achates(root, scratch.resolve("ir-plain.json"), outKt + ":" + jar, entries, "plain");
    achates(root, scratch.resolve("ir-shadow.json"), outShadow + ":" + outKt + ":" + jar, entries, "shadow");

    System.out.println("== edge: the rows on the edge values (this JVM), each cell against a BigInteger reading");
    List<String> table = Edges.table();
    for (String s : table) {
      System.out.println("edge " + s);
    }
    System.out.println("edge-ref mismatches against the BigInteger reading: " + Edges.mismatches);
    List<String> c2 = c2(scratch, jar);
    List<String> c2cells = c2.stream().filter(s -> !s.startsWith("c2-")).toList();
    List<String> cells = table.stream().filter(s -> !s.startsWith("UnsignedKt.") && !s.startsWith("Intrinsics.")).toList();
    c2.stream().filter(s -> s.startsWith("c2-")).forEach(System.out::println);
    System.out.println("edge-c2: " + (c2cells.equals(cells) ? "the C2-compiled table equals the interpreted table cell by cell (" + cells.size() + " cells)" : "DIFFERS: " + firstDiff(cells, c2cells)));
  }

  static void compile(String compiler, Path source, Path outDir) throws IOException {
    List<Compilers.Problem> problems = Compilers.compile(compiler, source, outDir);
    if (!problems.isEmpty()) {
      for (Compilers.Problem p : problems) {
        System.err.println(source.getFileName() + ":" + p.line() + ": " + p.message());
      }
      throw new IllegalStateException(compiler + " failed on " + source);
    }
  }

  static Map<String, ClassNode> read(Path dir) throws IOException {
    Map<String, ClassNode> out = new TreeMap<>();
    try (Stream<Path> s = Files.walk(dir)) {
      for (Path p : s.filter(f -> f.toString().endsWith(".class")).toList()) {
        ClassNode cn = new ClassNode();
        new ClassReader(Files.readAllBytes(p)).accept(cn, ClassReader.SKIP_FRAMES);
        out.put(cn.name, cn);
      }
    }
    return out;
  }

  /** The instructions of a method, flat: opcode and operand, labels numbered by first use as a branch target. */
  static String shape(MethodNode m) {
    Map<LabelNode, Integer> labels = new HashMap<>();
    for (AbstractInsnNode in : m.instructions) {
      if (in instanceof JumpInsnNode j) {
        labels.computeIfAbsent(j.label, l -> labels.size());
      } else if (in instanceof TableSwitchInsnNode t) {
        labels.computeIfAbsent(t.dflt, l -> labels.size());
        for (LabelNode l : t.labels) {
          labels.computeIfAbsent(l, x -> labels.size());
        }
      } else if (in instanceof LookupSwitchInsnNode t) {
        labels.computeIfAbsent(t.dflt, l -> labels.size());
        for (LabelNode l : t.labels) {
          labels.computeIfAbsent(l, x -> labels.size());
        }
      }
    }
    StringBuilder b = new StringBuilder();
    for (AbstractInsnNode in : m.instructions) {
      if (in instanceof LabelNode l) {
        if (labels.containsKey(l)) {
          b.append(" L").append(labels.get(l)).append(':');
        }
        continue;
      }
      if (in.getOpcode() < 0) {
        continue;
      }
      b.append(' ').append(Printer.OPCODES[in.getOpcode()].toLowerCase());
      switch (in) {
        case IntInsnNode i -> b.append(' ').append(i.getOpcode() == Opcodes.NEWARRAY ? Printer.TYPES[i.operand] : String.valueOf(i.operand));
        case VarInsnNode v -> b.append(' ').append(v.var);
        case IincInsnNode i -> b.append(' ').append(i.var).append(' ').append(i.incr);
        case LdcInsnNode l -> b.append(' ').append(l.cst instanceof String s ? "\"" + s + "\"" : l.cst instanceof Type t ? t.getDescriptor() : l.cst + (l.cst instanceof Long ? "L" : ""));
        case FieldInsnNode f -> b.append(' ').append(f.owner).append('.').append(f.name).append(':').append(f.desc);
        case MethodInsnNode mi -> b.append(' ').append(mi.owner).append('.').append(mi.name).append(mi.desc).append(mi.itf ? " itf" : "");
        case InvokeDynamicInsnNode d -> b.append(' ').append(d.name).append(d.desc).append(" bsm=").append(d.bsm.getOwner()).append('.').append(d.bsm.getName());
        case TypeInsnNode t -> b.append(' ').append(t.desc);
        case JumpInsnNode j -> b.append(" L").append(labels.get(j.label));
        case TableSwitchInsnNode t -> {
          b.append(' ').append(t.min).append("..").append(t.max).append(" default L").append(labels.get(t.dflt));
          for (LabelNode l : t.labels) {
            b.append(" L").append(labels.get(l));
          }
        }
        case LookupSwitchInsnNode t -> {
          b.append(" default L").append(labels.get(t.dflt));
          for (int i = 0; i < t.keys.size(); i++) {
            b.append(' ').append(t.keys.get(i)).append(":L").append(labels.get(t.labels.get(i)));
          }
        }
        case MultiANewArrayInsnNode a -> b.append(' ').append(a.desc).append(' ').append(a.dims);
        default -> { }
      }
    }
    if (m.tryCatchBlocks != null && !m.tryCatchBlocks.isEmpty()) {
      b.append(" [handlers ").append(m.tryCatchBlocks.size()).append(']');
    }
    return b.toString().trim();
  }

  // ---- G: E3's grammar, read a second time ----

  static final class Resolver {
    final FileSystem jrt = FileSystems.getFileSystem(URI.create("jrt:/"));
    final JarFile stdlib;
    final Map<String, ClassNode> cache = new HashMap<>();
    final Map<String, String> source = new HashMap<>();

    Resolver(Path jar) throws IOException {
      stdlib = new JarFile(jar.toFile());
    }

    /** The class {@code name} as the harness's loader finds it: the image (any module) first, then the pinned jar; null if neither has it. */
    ClassNode load(String name) throws IOException {
      if (cache.containsKey(name)) {
        return cache.get(name);
      }
      byte[] bytes = null;
      String from = null;
      Path modules = jrt.getPath("/modules");
      try (Stream<Path> s = Files.list(modules)) {
        for (Path mod : s.toList()) {
          Path p = mod.resolve(name + ".class");
          if (Files.exists(p)) {
            bytes = Files.readAllBytes(p);
            from = "image " + mod.getFileName();
            break;
          }
        }
      }
      if (bytes == null) {
        var e = stdlib.getJarEntry(name + ".class");
        if (e != null) {
          bytes = stdlib.getInputStream(e).readAllBytes();
          from = "jar";
        }
      }
      ClassNode cn = null;
      if (bytes != null) {
        cn = new ClassNode();
        new ClassReader(bytes).accept(cn, ClassReader.SKIP_FRAMES);
      }
      cache.put(name, cn);
      source.put(name, from);
      return cn;
    }

    /** JVMS 5.4.3.3 for a Methodref: the class, then its superclasses (every row is static, so the interfaces' step is not needed). */
    MethodNode resolve(String owner, String name, String desc, StringBuilder where) throws IOException {
      for (String c = owner; c != null; ) {
        ClassNode cn = load(c);
        if (cn == null) {
          return null;
        }
        for (MethodNode m : cn.methods) {
          if (m.name.equals(name) && m.desc.equals(desc)) {
            where.append(c);
            return m;
          }
        }
        c = cn.superName;
      }
      return null;
    }

    String closure(String root) throws IOException {
      int dot = root.indexOf('.');
      int paren = root.indexOf('(');
      String owner = root.substring(0, dot);
      String name = root.substring(dot + 1, paren);
      String desc = root.substring(paren);
      StringBuilder out = new StringBuilder("G " + root + ":");
      ClassNode oc = load(owner);
      if (oc == null) {
        return out + " class not found in the image or the jar";
      }
      out.append(" class ").append(source.get(owner)).append(' ').append(flags(oc.access)).append(" v").append(oc.version);
      Deque<String[]> work = new ArrayDeque<>();
      work.add(new String[] {owner, name, desc});
      Set<String> seen = new LinkedHashSet<>();
      Set<String> inits = new LinkedHashSet<>();
      inits.add(owner);
      boolean admitted = true;
      List<String> verdicts = new ArrayList<>();
      while (!work.isEmpty()) {
        String[] w = work.poll();
        StringBuilder where = new StringBuilder();
        MethodNode m = resolve(w[0], w[1], w[2], where);
        String id = (m == null ? w[0] : where) + "." + w[1] + w[2];
        if (!seen.add(id)) {
          continue;
        }
        if (m == null) {
          verdicts.add(id + " UNRESOLVED");
          admitted = false;
          continue;
        }
        String v = verdict(where.toString(), m, work, inits);
        verdicts.add(id + " " + mflags(m.access) + " " + v);
        if (!v.equals("in G") && !v.equals("System.arraycopy")) {
          admitted = false;
        }
      }
      out.append("; closure:");
      for (String v : verdicts) {
        out.append(" [").append(v).append(']');
      }
      out.append("; initializes: ").append(String.join(" ", inits));
      out.append("; ").append(admitted ? "ADMITTED" : "DROPPED");
      return out.toString();
    }

    static final Set<Integer> G = Set.of(Opcodes.ICONST_M1, Opcodes.ICONST_0, Opcodes.ICONST_1, Opcodes.ICONST_2, Opcodes.ICONST_3, Opcodes.ICONST_4, Opcodes.ICONST_5,
        Opcodes.LCONST_0, Opcodes.LCONST_1, Opcodes.BIPUSH, Opcodes.SIPUSH, Opcodes.ACONST_NULL,
        Opcodes.ILOAD, Opcodes.LLOAD, Opcodes.ALOAD, Opcodes.ISTORE, Opcodes.LSTORE, Opcodes.ASTORE, Opcodes.IINC,
        Opcodes.POP, Opcodes.POP2, Opcodes.DUP, Opcodes.DUP_X1, Opcodes.DUP_X2, Opcodes.DUP2, Opcodes.DUP2_X1, Opcodes.DUP2_X2, Opcodes.SWAP,
        Opcodes.IADD, Opcodes.LADD, Opcodes.ISUB, Opcodes.LSUB, Opcodes.IMUL, Opcodes.LMUL, Opcodes.IDIV, Opcodes.LDIV, Opcodes.IREM, Opcodes.LREM,
        Opcodes.INEG, Opcodes.LNEG, Opcodes.ISHL, Opcodes.LSHL, Opcodes.ISHR, Opcodes.LSHR, Opcodes.IUSHR, Opcodes.LUSHR,
        Opcodes.IAND, Opcodes.LAND, Opcodes.IOR, Opcodes.LOR, Opcodes.IXOR, Opcodes.LXOR, Opcodes.LCMP,
        Opcodes.I2L, Opcodes.L2I, Opcodes.I2B, Opcodes.I2C, Opcodes.I2S,
        Opcodes.IFEQ, Opcodes.IFNE, Opcodes.IFLT, Opcodes.IFGE, Opcodes.IFGT, Opcodes.IFLE,
        Opcodes.IF_ICMPEQ, Opcodes.IF_ICMPNE, Opcodes.IF_ICMPLT, Opcodes.IF_ICMPGE, Opcodes.IF_ICMPGT, Opcodes.IF_ICMPLE,
        Opcodes.IFNULL, Opcodes.IFNONNULL, Opcodes.GOTO, Opcodes.TABLESWITCH, Opcodes.LOOKUPSWITCH,
        Opcodes.IALOAD, Opcodes.LALOAD, Opcodes.BALOAD, Opcodes.CALOAD, Opcodes.SALOAD, Opcodes.IASTORE, Opcodes.LASTORE, Opcodes.BASTORE, Opcodes.CASTORE, Opcodes.SASTORE,
        Opcodes.ARRAYLENGTH, Opcodes.IRETURN, Opcodes.LRETURN, Opcodes.ARETURN, Opcodes.RETURN);
    static final Set<Integer> SIX = Set.of(Opcodes.T_INT, Opcodes.T_LONG, Opcodes.T_BYTE, Opcodes.T_SHORT, Opcodes.T_CHAR, Opcodes.T_BOOLEAN);

    /** The verdict of one method under G: "in G", "System.arraycopy", or its first instruction outside G. Edges join the work list. */
    String verdict(String owner, MethodNode m, Deque<String[]> work, Set<String> inits) {
      if (owner.equals("java/lang/System") && m.name.equals("arraycopy")) {
        return "System.arraycopy";
      }
      if ((m.access & Opcodes.ACC_NATIVE) != 0) {
        return "native";
      }
      if ((m.access & Opcodes.ACC_ABSTRACT) != 0 || m.instructions.size() == 0) {
        return "no code";
      }
      if ((m.access & Opcodes.ACC_SYNCHRONIZED) != 0) {
        return "synchronized";
      }
      if (m.tryCatchBlocks != null && !m.tryCatchBlocks.isEmpty()) {
        return "handler";
      }
      int i = 0;
      for (AbstractInsnNode in : m.instructions) {
        int op = in.getOpcode();
        if (op < 0) {
          continue;
        }
        i++;
        String name = Printer.OPCODES[op].toLowerCase();
        boolean ok;
        switch (in) {
          case LdcInsnNode l -> ok = l.cst instanceof Integer || l.cst instanceof Long;
          case IntInsnNode n -> ok = op != Opcodes.NEWARRAY || SIX.contains(n.operand);
          case TypeInsnNode t -> ok = op == Opcodes.CHECKCAST && t.desc.startsWith("[") && "IJBSCZ".contains(t.desc.substring(t.desc.lastIndexOf('[') + 1));
          case MethodInsnNode mi -> {
            if (op == Opcodes.INVOKESTATIC && !mi.itf) {
              ok = true;
              work.add(new String[] {mi.owner, mi.name, mi.desc});
              inits.add(mi.owner);
            } else {
              ok = op == Opcodes.INVOKEVIRTUAL && mi.name.equals("clone") && mi.desc.equals("()Ljava/lang/Object;") && mi.owner.startsWith("[")
                  && "IJBSCZ".contains(mi.owner.substring(mi.owner.lastIndexOf('[') + 1));
            }
          }
          default -> ok = G.contains(op);
        }
        if (!ok) {
          return "outside G at " + i + " " + name + (in instanceof MethodInsnNode mi ? " " + mi.owner + "." + mi.name + mi.desc : in instanceof FieldInsnNode f ? " " + f.owner + "." + f.name : "");
        }
      }
      return "in G";
    }
  }

  static String flags(int a) {
    StringBuilder b = new StringBuilder();
    if ((a & Opcodes.ACC_PUBLIC) != 0) {
      b.append("public ");
    }
    if ((a & Opcodes.ACC_FINAL) != 0) {
      b.append("final ");
    }
    if ((a & Opcodes.ACC_INTERFACE) != 0) {
      b.append("interface ");
    }
    if ((a & Opcodes.ACC_ABSTRACT) != 0) {
      b.append("abstract ");
    }
    return b.toString().trim();
  }

  static String mflags(int a) {
    StringBuilder b = new StringBuilder();
    if ((a & Opcodes.ACC_PUBLIC) != 0) {
      b.append("public ");
    }
    if ((a & Opcodes.ACC_PRIVATE) != 0) {
      b.append("private ");
    }
    if ((a & Opcodes.ACC_STATIC) != 0) {
      b.append("static ");
    }
    if ((a & Opcodes.ACC_FINAL) != 0) {
      b.append("final ");
    }
    if ((a & Opcodes.ACC_SYNTHETIC) != 0) {
      b.append("synthetic ");
    }
    return b.toString().trim();
  }

  // ---- the shadow ----

  static void shadow(String title, List<Path> path, String[][] calls) throws Exception {
    URL[] urls = new URL[path.size()];
    for (int i = 0; i < urls.length; i++) {
      urls[i] = path.get(i).toUri().toURL();
    }
    try (URLClassLoader l = new URLClassLoader(urls, ClassLoader.getPlatformClassLoader())) {
      Class<?> intr = l.loadClass("kotlin.jvm.internal.Intrinsics");
      String from = intr.getProtectionDomain().getCodeSource().getLocation().getPath();
      from = from.endsWith(".jar") ? "the jar" : "the unit";
      for (String[] c : calls) {
        Class<?> k = l.loadClass(c[0]);
        Method m = null;
        for (Method x : k.getDeclaredMethods()) {
          if (x.getName().equals(c[1])) {
            m = x;
          }
        }
        Object[] a = new Object[c.length - 2];
        for (int i = 0; i < a.length; i++) {
          a[i] = m.getParameterTypes()[i] == byte.class ? (Object) Byte.parseByte(c[i + 2]) : (Object) Integer.parseInt(c[i + 2]);
        }
        String r;
        try {
          r = String.valueOf(m.invoke(null, a));
        } catch (InvocationTargetException e) {
          r = e.getCause().getClass().getName();
        }
        System.out.println("shadow " + title + ": " + c[1] + "(" + String.join(", ", List.of(c).subList(2, c.length)) + ") = " + r + "; Intrinsics from " + from);
      }
    }
  }

  // ---- today's lifter ----

  static void achates(Path root, Path out, String classPath, List<String> entries, String tag) throws Exception {
    List<String> cmd = new ArrayList<>(List.of(root.resolve("bin/achates").toString(), "extract", "--compiler", "kotlinc", "--closure", "--classpath", classPath, "--out", out.toString()));
    for (String e : entries) {
      cmd.add("--entry");
      cmd.add(e);
    }
    Process p = new ProcessBuilder(cmd).redirectErrorStream(true).start();
    String log = new String(p.getInputStream().readAllBytes());
    int code = p.waitFor();
    if (code != 0) {
      // Since M6-T2g (2.6, "Stops and their order") the index stops the run before any lift: the stop names the element and the entry by
      // path, so the scratch directory and the checkout root are written as <out> and <root> for the pin.
      System.out.println("achates " + tag + ": exit " + code + " " + log.trim().replace('\n', ' ').replace(out.getParent().toString(), "<out>").replace(root.toString(), "<root>"));
      return;
    }
    JsonNode doc = new ObjectMapper().readTree(out.toFile());
    for (JsonNode m : doc.get("methods")) {
      StringBuilder b = new StringBuilder("achates " + tag + " " + m.get("id").asText() + ": ");
      if (m.has("refused")) {
        for (JsonNode r : m.get("refused")) {
          b.append(r.get("code").asText()).append(r.has("detail") ? "(" + r.get("detail").asText() + ")" : "").append(' ');
        }
      } else {
        b.append("LIFTED");
        List<String> targets = new ArrayList<>();
        callTargets(m.get("body"), targets);
        if (!targets.isEmpty()) b.append(" calls ").append(targets);
      }
      System.out.println(b.toString().trim());
    }
  }

  /** The target of every {@code call} node under {@code node}, depth first in the document's order. */
  static void callTargets(JsonNode node, List<String> out) {
    if (node == null) return;
    if (node.isObject() && "call".equals(node.path("k").asText()) && node.has("target")) out.add(node.get("target").asText());
    for (JsonNode child : node) callTargets(child, out);
  }

  // ---- the edge values ----

  static final class Edges {
    static final BigInteger TWO64 = BigInteger.ONE.shiftLeft(64);
    static final int[] I = {0, 1, 2, 7, 0x7FFFFFFF, 0x80000000, 0x80000001, 0xFFFFFFFE, 0xFFFFFFFF};
    static final long[] L = {0L, 1L, 2L, 7L, 0xFFFFFFFFL, 0x100000000L, Long.MAX_VALUE, Long.MIN_VALUE, Long.MIN_VALUE + 1, -2L, -1L};
    static int mismatches;

    static BigInteger u(int x) {
      return BigInteger.valueOf(x & 0xFFFFFFFFL);
    }

    static BigInteger u(long x) {
      BigInteger b = BigInteger.valueOf(x);
      return x < 0 ? b.add(TWO64) : b;
    }

    static String cell(String row, Object a, Object b, Object got, Object ref) {
      boolean ok = got.equals(ref);
      if (!ok) {
        mismatches++;
      }
      return row + "(" + a + (b == null ? "" : ", " + b) + ") = " + got + (ok ? "" : "   REF " + ref);
    }

    static int di(int a, int b) {
      return Integer.divideUnsigned(a, b);
    }

    static int ri(int a, int b) {
      return Integer.remainderUnsigned(a, b);
    }

    static int ci(int a, int b) {
      return Integer.compareUnsigned(a, b);
    }

    static long tl(int a) {
      return Integer.toUnsignedLong(a);
    }

    static long dl(long a, long b) {
      return Long.divideUnsigned(a, b);
    }

    static long rl(long a, long b) {
      return Long.remainderUnsigned(a, b);
    }

    static int cl(long a, long b) {
      return Long.compareUnsigned(a, b);
    }

    static Object run(java.util.function.Supplier<Object> s) {
      try {
        return s.get();
      } catch (ArithmeticException e) {
        return "ArithmeticException";
      }
    }

    static List<String> table() {
      List<String> o = new ArrayList<>();
      for (int a : I) {
        for (int b : I) {
          final int x = a;
          final int y = b;
          o.add(cell("Integer.divideUnsigned", a, b, run(() -> di(x, y)), y == 0 ? "ArithmeticException" : u(x).divide(u(y)).intValue()));
          o.add(cell("Integer.remainderUnsigned", a, b, run(() -> ri(x, y)), y == 0 ? "ArithmeticException" : u(x).mod(u(y)).intValue()));
          o.add(cell("Integer.compareUnsigned", a, b, Integer.signum(ci(x, y)), Integer.signum(u(x).compareTo(u(y)))));
          o.add(cell("UnsignedKt.uintCompare", a, b, Integer.signum(kotlin.UnsignedKt.uintCompare(x, y)), Integer.signum(u(x).compareTo(u(y)))));
          o.add(cell("Intrinsics.compare", a, b, kotlin.jvm.internal.Intrinsics.compare(x, y), Integer.compare(x, y)));
        }
      }
      for (int a : I) {
        o.add(cell("Integer.toUnsignedLong", a, null, tl(a), u(a).longValue()));
      }
      for (long a : L) {
        for (long b : L) {
          final long x = a;
          final long y = b;
          o.add(cell("Long.divideUnsigned", a, b, run(() -> dl(x, y)), y == 0 ? "ArithmeticException" : u(x).divide(u(y)).longValue()));
          o.add(cell("Long.remainderUnsigned", a, b, run(() -> rl(x, y)), y == 0 ? "ArithmeticException" : u(x).mod(u(y)).longValue()));
          o.add(cell("Long.compareUnsigned", a, b, Integer.signum(cl(x, y)), Integer.signum(u(x).compareTo(u(y)))));
          o.add(cell("UnsignedKt.ulongCompare", a, b, Integer.signum(kotlin.UnsignedKt.ulongCompare(x, y)), Integer.signum(u(x).compareTo(u(y)))));
        }
      }
      return o;
    }

    /** Warms every wrapper on every pair, so that C2 compiles it with the row's intrinsic inlined, then prints the JDK rows' cells. */
    static List<String> compiled(int reps) {
      long sink = 0;
      for (int r = 0; r < reps; r++) {
        for (int a : I) {
          for (int b : I) {
            try {
              sink += di(a, b);
            } catch (ArithmeticException e) {
              sink++;
            }
            try {
              sink += ri(a, b);
            } catch (ArithmeticException e) {
              sink++;
            }
            sink += ci(a, b) + tl(a);
          }
        }
        for (long a : L) {
          for (long b : L) {
            try {
              sink += dl(a, b);
            } catch (ArithmeticException e) {
              sink++;
            }
            try {
              sink += rl(a, b);
            } catch (ArithmeticException e) {
              sink++;
            }
            sink += cl(a, b);
          }
        }
      }
      List<String> o = new ArrayList<>(table().stream().filter(s -> !s.startsWith("UnsignedKt.") && !s.startsWith("Intrinsics.")).toList());
      o.add("c2-sink " + sink);
      return o;
    }
  }

  static List<String> c2(Path scratch, Path jar) throws Exception {
    String cp = System.getProperty("java.class.path");
    List<String> cmd = List.of(Path.of(System.getProperty("java.home"), "bin", "java").toString(), "-XX:ActiveProcessorCount=1", "-XX:+UseSerialGC", "-XX:-UsePerfData",
        "-XX:+UnlockDiagnosticVMOptions", "-XX:+PrintIntrinsics", "-XX:+PrintCompilation", "-cp", cp, "review.Rows2a", "--c2", "3000");
    Path log = scratch.resolve("c2.log");
    Process p = new ProcessBuilder(cmd).redirectOutput(log.toFile()).start();
    String err = new String(p.getErrorStream().readAllBytes());
    p.waitFor();
    List<String> cells = new ArrayList<>();
    Map<String, Integer> intrinsics = new TreeMap<>();
    Set<String> tier4 = new java.util.TreeSet<>();
    for (String line : err.split("\n")) {
      String s = line.trim();
      if (s.startsWith("Integer.") || s.startsWith("Long.")) {
        cells.add(s);
      }
    }
    for (String line : Files.readAllLines(log)) {
      String s = line.trim();
      if (s.contains("(intrinsic)")) {
        intrinsics.merge(s.replaceAll("^@ *\\d+ +", "").replaceAll(" +\\(\\d+ bytes\\)", ""), 1, Integer::sum);
      } else if (s.matches("^\\d+ +\\d+ +[%!bsn ]*4 +review\\.Rows2a\\$Edges::(di|ri|ci|tl|dl|rl|cl) .*") && !s.contains("made not entrant")) {
        tier4.add(s.replaceAll(".*Edges::(\\w+) .*", "$1"));
      }
    }
    List<String> r = new ArrayList<>(cells);
    r.add("c2-tier4 wrappers compiled at tier 4: " + tier4);
    // Only the rows' own intrinsics (java.lang.Integer and java.lang.Long): which other JDK methods C2 happens to compile with an
    // intrinsic (Thread::currentThread, StringCoding::countPositives, ...) depends on the load, and is no fact of the rows (text round 1).
    intrinsics.forEach((k, v) -> { if (k.startsWith("java.lang.Integer::") || k.startsWith("java.lang.Long::")) r.add("c2-intrinsic " + k); });
    return r;
  }

  static String firstDiff(List<String> a, List<String> b) {
    for (int i = 0; i < Math.min(a.size(), b.size()); i++) {
      if (!a.get(i).equals(b.get(i))) {
        return a.get(i) + " vs " + b.get(i);
      }
    }
    return "sizes " + a.size() + " vs " + b.size();
  }
}
