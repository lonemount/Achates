import static org.objectweb.asm.Opcodes.*;

import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.lang.invoke.MethodHandle;
import java.lang.invoke.MethodHandles;
import java.lang.reflect.Method;
import java.math.BigInteger;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.IdentityHashMap;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.TreeMap;
import java.util.TreeSet;
import javax.tools.JavaCompiler;
import javax.tools.ToolProvider;
import org.objectweb.asm.ClassReader;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.ConstantDynamic;
import org.objectweb.asm.MethodVisitor;
import org.objectweb.asm.tree.AbstractInsnNode;
import org.objectweb.asm.tree.ClassNode;
import org.objectweb.asm.tree.FieldInsnNode;
import org.objectweb.asm.tree.FieldNode;
import org.objectweb.asm.tree.IincInsnNode;
import org.objectweb.asm.tree.InsnList;
import org.objectweb.asm.tree.IntInsnNode;
import org.objectweb.asm.tree.JumpInsnNode;
import org.objectweb.asm.tree.LabelNode;
import org.objectweb.asm.tree.LdcInsnNode;
import org.objectweb.asm.tree.LookupSwitchInsnNode;
import org.objectweb.asm.tree.MethodNode;
import org.objectweb.asm.tree.MultiANewArrayInsnNode;
import org.objectweb.asm.tree.TableSwitchInsnNode;
import org.objectweb.asm.tree.TypeInsnNode;
import org.objectweb.asm.tree.VarInsnNode;

/**
 * M5-T1a, the architect's second redesign of "Task 1: the design" (plan/M5-tasks.md, D1 to D5, after step 0's round 2, finding
 * F6 and notes R2-N1 to R2-N3): a measurement, not a check. It reads D2 and D3 from class files with ASM, and runs D4 and D5 on the
 * classes in the form. What changed from docs/notes/m5-t1a-redesign/Form.java:
 *   - D2: D declares no superinterface (the walk over superinterfaces for a <clinit> is gone);
 *   - D4: D is defined in a loader that holds D alone, over the platform loader: every other name it is asked for fails, so a
 *     class that D's linking needs from the class path refuses D (an initialization that throws);
 *   - D4: a read that throws (not a VirtualMachineError) is a refusal (R2-N2);
 *   - D5: a value of a primitive type is a scalar constant (R2-N3).
 * Simplifications, as before: ASM hides an unneeded `wide`, so `wide` is seen only where it is needed; D1's resolution is JVMS
 * 5.4.3.2's order over the given classes and the JDK, with 5.4.4's private and package checks and no nestmates.
 *
 * Usage (docs/notes/m5-t1a-redesign2.md):
 *   java -cp "<lib>/*" Form.java --record <class file>...        one TSV line per class file; D4 on those in the form
 *   java -cp "<lib>/*" Form.java --link <class file>...          each class linked alone, and over its own class path
 *   java -cp "<lib>/*" Form.java --jdk                           the pinned JDK's deepest superclass chain and interface sets
 *   java -cp "<lib>/*:<Probe5 classes>" Form.java --probes <review set dir> <N>     both rounds' probes, at a bound N
 *   java -cp "<lib>/*:<Probe5 classes>" Form.java --chain iface|super <n> [<warm> <warm n>]   F6's chains (Probe5's bytes)
 *   java -Xss1m -cp "<lib>/*" Form.java --frame <stack bytes> <depth>   the format's largest frame, D alone
 *   java -cp "<lib>/*" Form.java --deepjdk <stack bytes> <class>  D whose linking loads that JDK class (--jdk's deepest), D alone
 */
public final class Form {
  private static final int FORMAT_MAX = 65535;
  private static final long EIGHT_MIB = 8L << 20;

  private Form() {}

  public static void main(String[] args) throws Exception {
    switch (args[0]) {
      case "--record" -> {
        for (int i = 1; i < args.length; i++) {
          record(Path.of(args[i]));
        }
      }
      case "--link" -> {
        for (int i = 1; i < args.length; i++) {
          link(Path.of(args[i]));
        }
      }
      case "--jdk" -> jdk();
      case "--probes" -> probes(Path.of(args[1]), Long.parseLong(args[2]));
      case "--chain" -> chain(args[1], Integer.parseInt(args[2]), args.length > 3 ? Integer.parseInt(args[3]) : 0,
          args.length > 4 ? Integer.parseInt(args[4]) : 0);
      case "--frame" -> frame(Long.parseLong(args[1]), Integer.parseInt(args[2]));
      case "--deepjdk" -> deepJdk(Long.parseLong(args[1]), args[2]);
      default -> throw new IllegalArgumentException(args[0]);
    }
  }

  // ---- the class path: the given classes, then the JDK's and the Kotlin standard library's ---------------------------

  interface Path2 {
    ClassNode find(String internalName);
  }

  static ClassNode node(byte[] b) {
    ClassNode c = new ClassNode();
    new ClassReader(b).accept(c, ClassReader.SKIP_FRAMES | ClassReader.SKIP_DEBUG);
    return c;
  }

  static ClassNode platform(String name) {
    try (InputStream in = ClassLoader.getSystemResourceAsStream(name + ".class")) {
      return in == null ? null : node(in.readAllBytes());
    } catch (IOException e) {
      throw new IllegalStateException(e);
    }
  }

  // ---- the TSV of the record: one line per class file ----------------------------------------------------------------

  static void record(Path file) throws IOException, InterruptedException {
    ClassNode d = node(Files.readAllBytes(file));
    String f = file.toString();
    Path root = Path.of(f.substring(0, f.length() - (d.name + ".class").length()));
    Path2 cp = n -> {
      Path p = root.resolve(n + ".class");
      try {
        return Files.exists(p) ? node(Files.readAllBytes(p)) : platform(n);
      } catch (IOException e) {
        throw new IllegalStateException(e);
      }
    };
    Form2 r = form(d, cp);
    List<String> d4 = new ArrayList<>();
    if (r.reasons.isEmpty()) {
      // D4 and D5 on every constant field of D: D alone (the redesign), and over D's own class path (the first redesign's loader).
      byte[] own = Files.readAllBytes(file);
      for (FieldNode fd : d.fields) {
        if (isConstantField(fd)) {
          String alone = extract(Map.of(d.name, own), d.name, fd.name, fd.desc, EIGHT_MIB, true);
          String over = extract(dirBytes(root), d.name, fd.name, fd.desc, EIGHT_MIB, false);
          d4.add(fd.name + ":" + fd.desc + " alone: " + alone + (alone.equals(over) ? " (the same over the class path)"
              : " (over the class path: " + over + ")"));
        }
      }
    }
    System.out.println(String.join("\t", r.reasons.isEmpty() ? "IN" : "OUT", f, "clinits=" + r.clinits, "elements=" + r.elements,
        "sumOfCounts=" + r.sumOfCounts, "maxLocals=" + r.maxLocals, "maxStack=" + r.maxStack, "constants=" + r.constants,
        "putstaticOutside=" + r.putstaticOutside, "interfaces=" + d.interfaces.size(), String.join(" ", r.reasons),
        String.join("; ", d4)));
  }

  /** The classes of a directory of class files, by internal name, read when asked (a fixture's own class path). */
  static Map<String, byte[]> dirBytes(Path root) {
    return new java.util.AbstractMap<>() {
      @Override
      public byte[] get(Object n) {
        Path p = root.resolve(n + ".class");
        try {
          return Files.isRegularFile(p) ? Files.readAllBytes(p) : null;
        } catch (IOException e) {
          throw new IllegalStateException(e);
        }
      }

      @Override
      public Set<Map.Entry<String, byte[]>> entrySet() {
        throw new UnsupportedOperationException();
      }
    };
  }

  // ---- the link test: each class file alone over the platform loader, and over its own class path ---------------------

  /**
   * One TSV line: whether the class meets D2's class clauses (a class, superclass Object, no superinterface), whether it links
   * in a loader that holds it alone (and the first class of the class path its linking asked for), and whether it links over
   * its own directory and the Kotlin standard library. Linking is forced as L12 forces it (findVirtual of getClass), and no
   * code of the class runs.
   */
  static void link(Path file) throws IOException {
    byte[] own = Files.readAllBytes(file);
    ClassNode d = node(own);
    String f = file.toString();
    Path root = Path.of(f.substring(0, f.length() - (d.name + ".class").length()));
    boolean d2 = (d.access & ACC_INTERFACE) == 0 && "java/lang/Object".equals(d.superName) && d.interfaces.isEmpty();
    Alone alone = new Alone(d.name, own);
    String a = linkIn(alone, d.name);
    if (!alone.asked.isEmpty()) {
      a += " asked=" + alone.asked.get(0) + (alone.asked.size() > 1 ? "(+" + (alone.asked.size() - 1) + ")" : "");
    }
    Map<String, byte[]> dir = dirBytes(root);
    String o = linkIn(new OverPath(n -> {
      byte[] b = dir.get(n);
      return b != null ? b : stdlib(n);
    }), d.name);
    System.out.println(String.join("\t", d2 ? "D2class" : "notD2class", "alone=" + a, "overPath=" + o, f));
  }

  static String linkIn(ClassLoader l, String name) {
    try {
      Class<?> c = Class.forName(name.replace('/', '.'), false, l);
      MethodHandles.privateLookupIn(c, MethodHandles.lookup()).findVirtual(c, "getClass",
          java.lang.invoke.MethodType.methodType(Class.class));
      return "links";
    } catch (VirtualMachineError e) {
      return "VM:" + e.getClass().getSimpleName();
    } catch (Throwable e) {
      Throwable c = e;
      while (c.getCause() != null && !(c instanceof LinkageError)) {
        c = c.getCause();
      }
      return "fails:" + c.getClass().getSimpleName();
    }
  }

  /** A class of the pinned Kotlin standard library on the tool's own class path (the fixtures' kotlinc runtime). */
  static byte[] stdlib(String n) {
    if (!n.startsWith("kotlin/")) {
      return null;
    }
    try (InputStream in = ClassLoader.getSystemResourceAsStream(n + ".class")) {
      return in == null ? null : in.readAllBytes();
    } catch (IOException e) {
      throw new IllegalStateException(e);
    }
  }

  // ---- the pinned JDK: its deepest superclass chain, its largest set of superinterfaces ------------------------------

  static void jdk() throws Exception {
    java.nio.file.FileSystem jrt = java.nio.file.FileSystems.getFileSystem(java.net.URI.create("jrt:/"));
    Map<String, String> sup = new TreeMap<>();
    Map<String, String[]> ifs = new TreeMap<>();
    try (var s = Files.walk(jrt.getPath("/modules"))) {
      for (Path p : s.filter(x -> x.toString().endsWith(".class") && !x.getFileName().toString().equals("module-info.class")).toList()) {
        ClassReader r = new ClassReader(Files.readAllBytes(p));
        sup.put(r.getClassName(), r.getSuperName());
        ifs.put(r.getClassName(), r.getInterfaces());
      }
    }
    Map<String, Integer> depth = new java.util.HashMap<>();
    Map<String, Set<String>> all = new java.util.HashMap<>();
    String deepest = null;
    String widest = null;
    for (String c : sup.keySet()) {
      int k = depthOf(c, sup, depth);
      if (deepest == null || k > depth.get(deepest)) {
        deepest = c;
      }
      Set<String> t = interfacesOf(c, sup, ifs, all);
      if (widest == null || t.size() > all.get(widest).size()) {
        widest = c;
      }
    }
    System.out.println("the pinned JDK (" + Runtime.version() + "): " + sup.size() + " classes and interfaces in its modules");
    System.out.println("deepest superclass chain: " + deepest + ", " + depth.get(deepest) + " superclasses");
    System.out.println("largest set of superinterfaces, direct or not: " + widest + ", " + all.get(widest).size());
    // The deepest class that the platform loader gives, in the order of depth: the one a class's linking can make it load.
    List<String> byDepth = new ArrayList<>(sup.keySet());
    byDepth.sort((x, y) -> depth.get(y) - depth.get(x));
    for (String c : byDepth) {
      try {
        Class.forName(c.replace('/', '.'), false, ClassLoader.getPlatformClassLoader());
        System.out.println("deepest class that the platform loader gives: " + c + ", " + depth.get(c) + " superclasses, "
            + all.get(c).size() + " superinterfaces; its superclass " + sup.get(c));
        break;
      } catch (Throwable e) {
        // not in the boot layer: no class of a scratch loader can make the JVM load it
      }
    }
  }

  static int depthOf(String c, Map<String, String> sup, Map<String, Integer> memo) {
    Integer m = memo.get(c);
    if (m != null) {
      return m;
    }
    String s = sup.get(c);
    int k = s == null ? 0 : 1 + (sup.containsKey(s) ? depthOf(s, sup, memo) : 0);
    memo.put(c, k);
    return k;
  }

  static Set<String> interfacesOf(String c, Map<String, String> sup, Map<String, String[]> ifs, Map<String, Set<String>> memo) {
    Set<String> m = memo.get(c);
    if (m != null) {
      return m;
    }
    Set<String> out = new TreeSet<>();
    memo.put(c, out);
    for (String i : ifs.getOrDefault(c, new String[0])) {
      out.add(i);
      out.addAll(interfacesOf(i, sup, ifs, memo));
    }
    String s = sup.get(c);
    if (s != null) {
      out.addAll(interfacesOf(s, sup, ifs, memo));
    }
    return out;
  }

  // ---- D2 (the class) and D3 (every method named <clinit>), redesigned --------------------------------------------------

  static final class Form2 {
    final Set<String> reasons = new TreeSet<>();
    final List<String> clinits = new ArrayList<>();
    BigInteger elements = BigInteger.ZERO;
    long sumOfCounts;
    int maxLocals;
    int maxStack;
    int constants;
    int putstaticOutside;
  }

  static boolean d2Type(String desc) {
    return desc.matches("\\[*[ZBSCIJ]");
  }

  static FieldNode declared(ClassNode d, String name, String desc) {
    for (FieldNode f : d.fields) {
      if (f.name.equals(name) && f.desc.equals(desc)) {
        return f;
      }
    }
    return null;
  }

  static boolean isConstantField(FieldNode f) {
    return f != null && (f.access & ACC_STATIC) != 0 && (f.access & ACC_FINAL) != 0 && d2Type(f.desc);
  }

  static Form2 form(ClassNode d, Path2 cp) {
    Form2 r = new Form2();
    // D2, the class.
    if ((d.access & ACC_INTERFACE) != 0) {
      r.reasons.add("D2:interface");
    }
    if (!"java/lang/Object".equals(d.superName)) {
      r.reasons.add("D2:super-not-Object");
    }
    if (!d.interfaces.isEmpty()) {
      r.reasons.add("D2:declares-a-superinterface");
    }
    // D2, the field: the candidates, and the writes outside every <clinit> (by name and descriptor, whatever class they name).
    for (FieldNode f : d.fields) {
      if (isConstantField(f)) {
        r.constants++;
      }
    }
    for (MethodNode m : d.methods) {
      if (m.name.equals("<clinit>")) {
        continue;
      }
      for (AbstractInsnNode i : m.instructions) {
        if (i.getOpcode() == PUTSTATIC && isConstantField(declared(d, ((FieldInsnNode) i).name, ((FieldInsnNode) i).desc))) {
          r.putstaticOutside++;
        }
      }
    }
    if (r.putstaticOutside > 0) {
      r.reasons.add("D2:putstatic-outside-<clinit>");
    }
    // D3: every method named <clinit>, whatever its descriptor, its flags and the version.
    for (MethodNode m : d.methods) {
      if (!m.name.equals("<clinit>")) {
        continue;
      }
      r.clinits.add(m.desc + (((m.access & ACC_STATIC) != 0) ? "" : "/not-static") + "/v" + (d.version & 0xFFFF));
      r.maxLocals = Math.max(r.maxLocals, m.maxLocals);
      r.maxStack = Math.max(r.maxStack, m.maxStack);
      d3(d, m, r);
    }
    return r;
  }

  static void d3(ClassNode d, MethodNode m, Form2 r) {
    if (m.instructions.size() == 0) {
      r.reasons.add("D3:no-code");
      return;
    }
    if (!m.tryCatchBlocks.isEmpty()) {
      r.reasons.add("D3:exception-handler");
    }
    InsnList is = m.instructions;
    Set<LabelNode> targets = java.util.Collections.newSetFromMap(new IdentityHashMap<>());
    for (AbstractInsnNode i : is) {
      if (i instanceof JumpInsnNode j) {
        targets.add(j.label);
      } else if (i instanceof TableSwitchInsnNode t) {
        targets.add(t.dflt);
        targets.addAll(t.labels);
      } else if (i instanceof LookupSwitchInsnNode t) {
        targets.add(t.dflt);
        targets.addAll(t.labels);
      }
    }
    BigInteger elements = BigInteger.ZERO;
    for (AbstractInsnNode i : is) {
      int op = i.getOpcode();
      if (op < 0) {
        continue;
      }
      String why = null;
      switch (op) {
        case ICONST_M1, ICONST_0, ICONST_1, ICONST_2, ICONST_3, ICONST_4, ICONST_5, LCONST_0, LCONST_1, BIPUSH, SIPUSH -> {}
        case LDC -> {
          Object c = ((LdcInsnNode) i).cst;
          if (!(c instanceof Integer) && !(c instanceof Long)) {
            why = "ldc-" + (c instanceof ConstantDynamic ? "dynamic" : c.getClass().getSimpleName());
          }
        }
        case ILOAD, LLOAD, ALOAD, ISTORE, LSTORE, ASTORE -> {
          if (((VarInsnNode) i).var > 255) {
            why = "wide";
          }
        }
        case IINC -> {
          IincInsnNode n = (IincInsnNode) i;
          if (n.var > 255 || n.incr < -128 || n.incr > 127) {
            why = "wide";
          }
        }
        case POP, POP2, DUP, DUP_X1, DUP_X2, DUP2, DUP2_X1, DUP2_X2, SWAP -> {}
        case IADD, LADD, ISUB, LSUB, IMUL, LMUL, IDIV, LDIV, IREM, LREM, INEG, LNEG, ISHL, LSHL, ISHR, LSHR, IUSHR, LUSHR,
            IAND, LAND, IOR, LOR, IXOR, LXOR, LCMP, I2L, L2I, I2B, I2C, I2S -> {}
        case IFEQ, IFNE, IFLT, IFGE, IFGT, IFLE, IF_ICMPEQ, IF_ICMPNE, IF_ICMPLT, IF_ICMPGE, IF_ICMPGT, IF_ICMPLE, IF_ACMPEQ,
            IF_ACMPNE, IFNULL, IFNONNULL, GOTO -> {
          if (is.indexOf(((JumpInsnNode) i).label) <= is.indexOf(i)) {
            why = "backward-branch";
          }
        }
        case TABLESWITCH, LOOKUPSWITCH -> {
          List<LabelNode> ts = new ArrayList<>();
          if (i instanceof TableSwitchInsnNode t) {
            ts.add(t.dflt);
            ts.addAll(t.labels);
          } else {
            LookupSwitchInsnNode t = (LookupSwitchInsnNode) i;
            ts.add(t.dflt);
            ts.addAll(t.labels);
          }
          for (LabelNode t : ts) {
            if (is.indexOf(t) <= is.indexOf(i)) {
              why = "backward-branch";
            }
          }
        }
        case IALOAD, LALOAD, BALOAD, CALOAD, SALOAD, AALOAD, IASTORE, LASTORE, BASTORE, CASTORE, SASTORE, AASTORE,
            ARRAYLENGTH -> {}
        case NEWARRAY, ANEWARRAY, MULTIANEWARRAY -> {
          int k = 1;
          if (op == NEWARRAY) {
            int t = ((IntInsnNode) i).operand;
            if (t == T_FLOAT || t == T_DOUBLE) {
              why = "newarray-float-or-double";
            }
          } else if (op == ANEWARRAY) {
            if (!((TypeInsnNode) i).desc.matches("\\[+[ZBSCIJ]")) {
              why = "anewarray-not-D2";
            }
          } else {
            MultiANewArrayInsnNode n = (MultiANewArrayInsnNode) i;
            k = n.dims;
            if (!n.desc.matches("\\[+[ZBSCIJ]")) {
              why = "multianewarray-not-D2";
            }
          }
          long[] counts = counts(i, k, targets);
          if (counts == null) {
            r.reasons.add("D3:count-not-a-constant-in-its-block");
            break;
          }
          BigInteger product = BigInteger.ONE;
          for (long c : counts) {
            r.sumOfCounts += c;
            if (c < 0) {
              r.reasons.add("D3:negative-count");
            }
            product = product.multiply(BigInteger.valueOf(Math.max(c, 0)));
            elements = elements.add(product);
          }
        }
        case GETSTATIC, PUTSTATIC -> {
          FieldInsnNode n = (FieldInsnNode) i;
          if (!n.owner.equals(d.name)) {
            why = (op == GETSTATIC ? "getstatic" : "putstatic") + "-names-another-class";
          } else if (!isConstantField(declared(d, n.name, n.desc))) {
            why = (op == GETSTATIC ? "getstatic" : "putstatic") + "-not-a-static-final-D2-field-of-D";
          }
        }
        case RETURN -> {}
        default -> why = opName(op);
      }
      if (why != null) {
        r.reasons.add("D3:" + why);
      }
    }
    r.elements = r.elements.max(elements);
  }

  /** The k counts of an allocation: the k real instructions just before it are int constant pushes, in one basic block. */
  static long[] counts(AbstractInsnNode alloc, int k, Set<LabelNode> targets) {
    long[] out = new long[k];
    AbstractInsnNode p = alloc.getPrevious();
    for (int n = k - 1; n >= 0; n--) {
      while (p != null && p.getOpcode() < 0) {
        if (p instanceof LabelNode l && targets.contains(l)) {
          return null;
        }
        p = p.getPrevious();
      }
      if (p == null) {
        return null;
      }
      int op = p.getOpcode();
      if (op >= ICONST_M1 && op <= ICONST_5) {
        out[n] = op - ICONST_0;
      } else if (op == BIPUSH || op == SIPUSH) {
        out[n] = ((IntInsnNode) p).operand;
      } else if (op == LDC && ((LdcInsnNode) p).cst instanceof Integer v) {
        out[n] = v;
      } else {
        return null;
      }
      p = p.getPrevious();
    }
    return out;
  }

  static String opName(int op) {
    return org.objectweb.asm.util.Printer.OPCODES[op].toLowerCase();
  }

  // ---- the step-0 probes under the redesign ---------------------------------------------------------------------------

  static final List<String> FILES = List.of("Baseline.java", "MultiProduct.asm", "ClinitNotStatic.asm", "DupNames.asm",
      "NullTop.asm", "ResolveOrder.asm", "PrivateRead.asm", "SuperIface.asm", "ResetV52.asm", "MissingType.asm", "SharedRows.java",
      "Counts2.asm", "Clinits2.asm", "Writes2.asm", "Values2.asm");

  @SuppressWarnings("unchecked")
  static void probes(Path set, long bound) throws Exception {
    Map<String, Map<String, byte[]>> probes = new LinkedHashMap<>();
    for (String f : FILES) {
      String text = Files.readString(set.resolve(f), StandardCharsets.UTF_8);
      probes.put(f, f.endsWith(".asm") ? achates.fixture.Assembler.assemble(text) : javac(f, text));
    }
    for (String g : List.of("generated", "generated2")) {
      Method gen = Class.forName("review.Probe5").getDeclaredMethod(g);
      gen.setAccessible(true);
      probes.put("(Probe5." + g + ")", (Map<String, byte[]>) gen.invoke(null));
    }
    for (Map.Entry<String, Map<String, byte[]>> p : probes.entrySet()) {
      System.out.println("== " + p.getKey());
      Map<String, ClassNode> nodes = new TreeMap<>();
      p.getValue().forEach((n, b) -> nodes.put(n, node(b)));
      Path2 cp = n -> nodes.containsKey(n) ? nodes.get(n) : platform(n);
      for (ClassNode c : nodes.values()) {
        MethodNode f = null;
        for (MethodNode m : c.methods) {
          if (m.name.equals("f")) {
            f = m;
          }
        }
        FieldInsnNode get = null;
        for (AbstractInsnNode i : f == null ? new InsnList() : f.instructions) {
          if (i.getOpcode() == GETSTATIC && get == null) {
            get = (FieldInsnNode) i;
          }
        }
        if (get == null) {
          continue;
        }
        String who = c.name.substring(c.name.lastIndexOf('/') + 1);
        ClassNode d = resolve(get.owner, get.name, get.desc, cp);
        if (d == null) {
          System.out.println(who + ": D1 resolves to nothing");
          continue;
        }
        FieldNode fd = declared(d, get.name, get.desc);
        String access = accessible(c, d, fd);
        if (access != null) {
          System.out.println(who + ": D1 refuses: " + access);
          continue;
        }
        Form2 r = form(d, cp);
        if ((d.access & ACC_INTERFACE) != 0) {
          r.reasons.add("D2:interface");
        }
        if (!isConstantField(fd)) {
          r.reasons.add("D2:field-not-static-final-of-D2");
        }
        String dn = d.name.substring(d.name.lastIndexOf('/') + 1);
        System.out.println(who + ": F = " + dn + "." + get.name + ":" + get.desc + "; D2, D3 but the bound N: "
            + (r.reasons.isEmpty() ? "in the form" : "OUTSIDE " + r.reasons) + " (elements " + r.elements + ", <clinit>s "
            + r.clinits + ", frame " + r.maxLocals + "+" + r.maxStack + ")");
        if (r.elements.compareTo(BigInteger.valueOf(bound)) > 0) {
          System.out.println(who + ": D3: OUTSIDE at N = " + bound + " (elements " + r.elements + " > N)");
          continue;
        }
        if (!r.reasons.isEmpty()) {
          continue;
        }
        if (r.elements.compareTo(BigInteger.valueOf(10_000_000)) > 0) {
          System.out.println(who + ": D4 not run (elements " + r.elements + ")");
          continue;
        }
        Map<String, byte[]> own = Map.of(d.name, p.getValue().get(d.name));
        String a = extract(own, d.name, get.name, get.desc, EIGHT_MIB, true);
        String b = extract(own, d.name, get.name, get.desc, EIGHT_MIB, true);
        String over = extract(p.getValue(), d.name, get.name, get.desc, EIGHT_MIB, false);
        System.out.println(who + ": D4 (D alone, a fresh thread of 8 MiB), D5: " + a
            + (a.equals(b) ? "; the same in a second fresh loader" : "; DIFFERENT: " + b)
            + (a.equals(over) ? "; the same over the probe's classes" : "; over the probe's classes: " + over));
      }
    }
  }

  static ClassNode resolve(String owner, String name, String desc, Path2 cp) {
    ClassNode c = cp.find(owner);
    if (c == null) {
      return null;
    }
    if (declared(c, name, desc) != null) {
      return c;
    }
    for (String i : c.interfaces) {
      ClassNode r = resolve(i, name, desc, cp);
      if (r != null) {
        return r;
      }
    }
    return c.superName == null ? null : resolve(c.superName, name, desc, cp);
  }

  static String accessible(ClassNode from, ClassNode d, FieldNode f) {
    if ((f.access & ACC_PUBLIC) != 0 || from.name.equals(d.name)) {
      return null;
    }
    if ((f.access & ACC_PRIVATE) != 0) {
      return "private field of another class";
    }
    String p1 = from.name.contains("/") ? from.name.substring(0, from.name.lastIndexOf('/')) : "";
    String p2 = d.name.contains("/") ? d.name.substring(0, d.name.lastIndexOf('/')) : "";
    return p1.equals(p2) ? null : "package-private field of another package";
  }

  // ---- D4 and D5: a loader that holds D alone, a fresh thread, a read by name and descriptor, a walk by identity --------

  /** The redesign's loader: D from its bytes, the JDK from the platform loader, and nothing else (every other name fails). */
  static final class Alone extends ClassLoader {
    private final String d;
    private final byte[] bytes;
    final List<String> asked = new ArrayList<>();

    Alone(String d, byte[] bytes) {
      super("m5t1a-alone", ClassLoader.getPlatformClassLoader());
      this.d = d.replace('/', '.');
      this.bytes = bytes;
    }

    @Override
    protected Class<?> findClass(String n) throws ClassNotFoundException {
      if (!n.equals(d)) {
        asked.add(n);
        throw new ClassNotFoundException(n);
      }
      return defineClass(n, bytes, 0, bytes.length);
    }
  }

  /** The first redesign's loader, for comparison: the probe's (or the fixture's) classes, each loaded when the JVM asks. */
  static final class OverPath extends ClassLoader {
    private final java.util.function.Function<String, byte[]> bytes;

    OverPath(java.util.function.Function<String, byte[]> bytes) {
      super("m5t1a-overpath", ClassLoader.getPlatformClassLoader());
      this.bytes = bytes;
    }

    @Override
    protected Class<?> findClass(String n) throws ClassNotFoundException {
      byte[] b = bytes.apply(n.replace('.', '/'));
      if (b == null) {
        throw new ClassNotFoundException(n);
      }
      return defineClass(n, b, 0, b.length);
    }
  }

  static String extract(Map<String, byte[]> bytes, String d, String name, String desc, long stack, boolean alone)
      throws InterruptedException {
    String[] out = new String[1];
    Thread t = new Thread(null, () -> out[0] = run(bytes, d, name, desc, alone), "m5t1a-extract", stack);
    t.start();
    t.join();
    return out[0];
  }

  static String run(Map<String, byte[]> bytes, String d, String name, String desc, boolean alone) {
    Class<?> k;
    Alone a = alone ? new Alone(d, bytes.get(d)) : null;
    try {
      k = Class.forName(d.replace('/', '.'), true, alone ? a : new OverPath(bytes::get));
    } catch (VirtualMachineError e) {
      return "a failure of the tool: " + e.getClass().getName();
    } catch (Throwable e) {
      return "refused: initialization throws " + e.getClass().getName()
          + (a != null && !a.asked.isEmpty() ? " (D's linking asked for " + a.asked.get(0) + ")" : "");
    }
    Object v;
    try {
      Class<?> type = typeOf(desc);
      MethodHandle h = MethodHandles.privateLookupIn(k, MethodHandles.lookup()).findStaticGetter(k, name, type);
      v = h.invoke();
    } catch (VirtualMachineError e) {
      return "a failure of the tool: " + e.getClass().getName();
    } catch (Throwable e) {
      return "refused: the read throws " + e.getClass().getName();
    }
    return walk(v);
  }

  static Class<?> typeOf(String desc) throws ClassNotFoundException {
    return switch (desc) {
      case "Z" -> boolean.class;
      case "B" -> byte.class;
      case "S" -> short.class;
      case "C" -> char.class;
      case "I" -> int.class;
      case "J" -> long.class;
      default -> Class.forName(desc.replace('/', '.'), false, null);
    };
  }

  static String walk(Object v) {
    if (v == null) {
      return "refused by D5: the value itself is null";
    }
    if (!v.getClass().isArray()) {
      return "a scalar constant, " + v.getClass().getSimpleName() + " " + v;
    }
    IdentityHashMap<Object, Boolean> seen = new IdentityHashMap<>();
    List<Object> work = new ArrayList<>(List.of(v));
    long elements = 0;
    long nulls = 0;
    long again = 0;
    java.util.zip.CRC32 crc = new java.util.zip.CRC32();
    while (!work.isEmpty()) {
      Object a = work.remove(work.size() - 1);
      if (seen.put(a, Boolean.TRUE) != null) {
        again++;
        continue;
      }
      int n = java.lang.reflect.Array.getLength(a);
      elements += n;
      for (int i = 0; i < n; i++) {
        Object e = java.lang.reflect.Array.get(a, i);
        if (a instanceof Object[]) {
          if (e == null) {
            nulls++;
          } else {
            work.add(e);
          }
        } else {
          crc.update(String.valueOf(e).getBytes(StandardCharsets.UTF_8));
          crc.update(',');
        }
      }
    }
    String s = v.getClass().getSimpleName() + " of " + seen.size() + " array(s), " + elements + " element(s), " + again
        + " reached again, " + (elements <= 8 && seen.size() == 1 ? java.util.Arrays.deepToString(new Object[] {v}) : "crc32 "
        + Long.toHexString(crc.getValue()));
    return nulls > 0 ? "refused by D5: " + nulls + " null element(s) in " + s : s;
  }

  // ---- F3: the largest frame the format allows, on a fresh thread, from a caller at a given depth; D alone ----------------

  static void frame(long stack, int depth) throws Exception {
    Map<String, byte[]> big = Map.of("m5t1a/BigFrame", bigFrame());
    String mode = System.getProperty("java.vm.info", "").split(",")[0];
    String fresh = at(depth, () -> extract(big, "m5t1a/BigFrame", "T", "[I", stack, true));
    System.out.println("BigFrame (max_locals " + FORMAT_MAX + ", max_stack " + FORMAT_MAX + "), " + mode + ", caller " + depth
        + " frames deep on the main thread, D alone, on a fresh thread of " + (stack >> 10) + " KiB: " + fresh);
  }

  // ---- the JDK's part of the path: D's linking loads the pinned JDK's deepest class, D alone -----------------------------

  /** D in the form, with a second method static S g(K) { return k; }, K the given JDK class and S its superclass. */
  static void deepJdk(long stack, String deep) throws Exception {
    String sup;
    try (InputStream in = ClassLoader.getSystemResourceAsStream(deep + ".class")) {
      sup = new ClassReader(in.readAllBytes()).getSuperName();
    }
    ClassWriter cw = new ClassWriter(0);
    cw.visit(52, ACC_PUBLIC | ACC_SUPER, "m5t1a/DeepJdk", null, "java/lang/Object", null);
    cw.visitField(ACC_PUBLIC | ACC_STATIC | ACC_FINAL, "T", "[I", null, null).visitEnd();
    MethodVisitor mv = cw.visitMethod(ACC_STATIC, "<clinit>", "()V", null, null);
    mv.visitCode();
    mv.visitInsn(ICONST_1);
    mv.visitIntInsn(NEWARRAY, T_INT);
    mv.visitFieldInsn(PUTSTATIC, "m5t1a/DeepJdk", "T", "[I");
    mv.visitInsn(RETURN);
    mv.visitMaxs(1, 0);
    mv.visitEnd();
    mv = cw.visitMethod(ACC_STATIC, "g", "(L" + deep + ";)L" + sup + ";", null, null);
    mv.visitCode();
    mv.visitVarInsn(ALOAD, 0);
    mv.visitInsn(ARETURN);
    mv.visitMaxs(1, 1);
    mv.visitEnd();
    cw.visitEnd();
    Map<String, byte[]> m = Map.of("m5t1a/DeepJdk", cw.toByteArray());
    String mode = System.getProperty("java.vm.info", "").split(",")[0];
    String r = extract(m, "m5t1a/DeepJdk", "T", "[I", stack, true);
    System.out.println("DeepJdk (g(" + deep + ") returns it as " + sup + "), " + mode + ", a fresh JVM; D alone, on a fresh thread of "
        + (stack >> 10) + " KiB: " + r);
  }

  // ---- F6's chains (Probe5's bytes): D's supertypes, or the classes its linking loads, from the class path -----------------

  @SuppressWarnings("unchecked")
  static void chain(String kind, int n, int warm, int warmN) throws Exception {
    Method gen = Class.forName("review.Probe5").getDeclaredMethod("chainClasses", String.class, int.class);
    gen.setAccessible(true);
    String d = kind.equals("iface") ? "review/DeepIface" : "review/DeepSuper";
    for (int w = 0; w < warm; w++) {
      // The reviewer's warm-up: chains of warmN extracted over the class path, so the nested loading path is compiled.
      extract((Map<String, byte[]>) gen.invoke(null, kind, warmN), d, "T", "[I", EIGHT_MIB, false);
    }
    Map<String, byte[]> m = (Map<String, byte[]>) gen.invoke(null, kind, n);
    Map<String, ClassNode> nodes = new TreeMap<>();
    m.forEach((x, b) -> nodes.put(x, node(b)));
    Form2 r = form(nodes.get(d), x -> nodes.containsKey(x) ? nodes.get(x) : platform(x));
    String mode = System.getProperty("java.vm.info", "").split(",")[0]
        + (java.lang.management.ManagementFactory.getRuntimeMXBean().getInputArguments().contains("-Xbatch") ? " -Xbatch" : "");
    long t0 = System.nanoTime();
    String alone = extract(m, d, "T", "[I", EIGHT_MIB, true);
    long ms = (System.nanoTime() - t0) / 1_000_000;
    String hwm = Files.readAllLines(Path.of("/proc/self/status")).stream().filter(x -> x.startsWith("VmHWM")).findFirst().orElse("")
        .replaceAll("\\s+", " ");
    System.out.println(d.substring(7) + " (" + kind + ", " + n + "; " + mode + ", "
        + (warm == 0 ? "first extraction" : "after " + warm + " extractions over the class path of chains of " + warmN) + "): D2, D3 "
        + (r.reasons.isEmpty() ? "in the form" : "OUTSIDE " + r.reasons) + "; D4, D alone, on a fresh thread of 8 MiB: " + alone
        + (Boolean.getBoolean("form.cost") ? " [" + ms + " ms, " + hwm + "]" : ""));
  }

  interface Call {
    String run() throws Exception;
  }

  static String at(int depth, Call c) throws Exception {
    return depth > 0 ? at(depth - 1, c) : c.run();
  }

  static byte[] bigFrame() {
    ClassWriter cw = new ClassWriter(0);
    cw.visit(52, ACC_PUBLIC | ACC_SUPER, "m5t1a/BigFrame", null, "java/lang/Object", null);
    cw.visitField(ACC_PUBLIC | ACC_STATIC | ACC_FINAL, "T", "[I", null, null).visitEnd();
    MethodVisitor mv = cw.visitMethod(ACC_STATIC, "<clinit>", "()V", null, null);
    mv.visitCode();
    mv.visitInsn(ICONST_1);
    mv.visitIntInsn(NEWARRAY, T_INT);
    mv.visitFieldInsn(PUTSTATIC, "m5t1a/BigFrame", "T", "[I");
    mv.visitInsn(RETURN);
    mv.visitMaxs(FORMAT_MAX, FORMAT_MAX);
    mv.visitEnd();
    cw.visitEnd();
    return cw.toByteArray();
  }

  static Map<String, byte[]> javac(String file, String text) throws IOException {
    JavaCompiler jc = ToolProvider.getSystemJavaCompiler();
    Path dir = Files.createTempDirectory("m5t1a-form");
    Path src = dir.resolve(file);
    Files.writeString(src, text, StandardCharsets.UTF_8);
    Path out = Files.createDirectories(dir.resolve("out"));
    ByteArrayOutputStream err = new ByteArrayOutputStream();
    if (jc.run(null, null, err, "--release", "21", "-d", out.toString(), src.toString()) != 0) {
      throw new IllegalStateException("javac " + file + ": " + err);
    }
    Map<String, byte[]> m = new TreeMap<>();
    try (var s = Files.walk(out)) {
      for (Path p : s.filter(x -> x.toString().endsWith(".class")).toList()) {
        String rel = out.relativize(p).toString();
        m.put(rel.substring(0, rel.length() - ".class".length()), Files.readAllBytes(p));
      }
    }
    return m;
  }
}
