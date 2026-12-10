import java.io.IOException;
import java.io.InputStream;
import java.lang.management.ManagementFactory;
import java.lang.management.ThreadMXBean;
import java.lang.reflect.Constructor;
import java.lang.reflect.Method;
import java.net.URI;
import java.nio.file.FileSystem;
import java.nio.file.FileSystems;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Deque;
import java.util.HashMap;
import java.util.HashSet;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.stream.Stream;
import java.util.zip.ZipEntry;
import java.util.zip.ZipFile;
import org.objectweb.asm.ClassReader;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.Label;
import org.objectweb.asm.MethodVisitor;
import org.objectweb.asm.Opcodes;
import org.objectweb.asm.Type;
import org.objectweb.asm.tree.AbstractInsnNode;
import org.objectweb.asm.tree.ClassNode;
import org.objectweb.asm.tree.FrameNode;
import org.objectweb.asm.tree.MethodNode;
import org.objectweb.asm.tree.TypeInsnNode;
import org.objectweb.asm.tree.analysis.Analyzer;
import org.objectweb.asm.tree.analysis.AnalyzerException;
import org.objectweb.asm.tree.analysis.BasicValue;
import org.objectweb.asm.tree.analysis.Frame;
import org.objectweb.asm.tree.analysis.Interpreter;
import org.objectweb.asm.tree.analysis.SimpleVerifier;

import static org.objectweb.asm.Opcodes.*;

/**
 * A measurement for decision "M5-T2-f1, the bound" (docs/notes/m5-t2-f1-bound.md), not a check and not the lifter.
 *
 * <p>{@code --chain <l>...}: the slot-chain shape (a loop that moves a type down a chain of l locals, one local per pass of the
 * fixpoint), run through main's {@code TypeAnalysis.analyze} and {@code crossCheck} by reflection on a fresh thread of 64 MiB, its CPU
 * and the meter of this program's model for the same method; {@code --verdict <l>}: main's {@code Lifter.liftBlocks} of it.
 *
 * <p>{@code --corpus <name> <jar|dir>...}: for every method with code, in every class file of the jars and directories (one index, the
 * first class of a name, then the JDK's image): N (the nodes of the instruction list, read with EXPAND_FRAMES as the lifter reads),
 * L (max_locals + max_stack), V = (N + 1) x (L + 1), and the model's meter: A, the values that ASM's Analyzer touches (a frame made,
 * copied or merged counts its size; an instruction executed counts 1) under an interpreter with the lifter's merge rule; and H, the
 * classes visited by the hierarchy walks the lifter's crossCheck and L36 ask (a walk with a seen set, counted without a memo).
 * Methods with jsr or ret are counted and left out; "step 3's" are the others with no exception table and no monitor.
 */
public final class Work2f1 {
  static final ThreadMXBean MX = ManagementFactory.getThreadMXBean();
  static final String PKG = "arch/t2f1/";

  public static void main(String[] args) throws Exception {
    if (args[0].equals("--mode")) {
      MODE = args[1];
      args = List.of(args).subList(2, args.length).toArray(new String[0]);
    }
    switch (args[0]) {
      case "--chain" -> {
        for (int i = 1; i < args.length; i++) {
          chain(Integer.parseInt(args[i]));
        }
      }
      case "--verdict" -> verdict(Integer.parseInt(args[1]));
      case "--slots" -> slots(Integer.parseInt(args[1]), Integer.parseInt(args[2]));
      case "--corpus" -> corpus(args[1], List.of(args).subList(2, args.length));
      default -> throw new IllegalArgumentException(args[0]);
    }
  }

  // ---- the model: the meter of one method -----------------------------------------------------------------------------------

  /** The counts of one analysis. */
  static final class Meter {
    long a; // values touched by the Analyzer's frames
    long h; // classes visited by hierarchy walks
    long executes;
  }

  static final class CFrame extends Frame<BasicValue> {
    final Meter m;

    CFrame(Meter m, int nl, int ns) {
      super(nl, ns);
      this.m = m;
    }

    CFrame(Meter m, Frame<? extends BasicValue> f) {
      super(f);
      this.m = m;
    }

    @Override
    public Frame<BasicValue> init(Frame<? extends BasicValue> f) {
      if (m != null) { // the copy constructor calls init before m is set; newFrame counts that copy
        m.a += getLocals() + getMaxStackSize();
      }
      return super.init(f);
    }

    @Override
    public boolean merge(Frame<? extends BasicValue> f, Interpreter<BasicValue> i) throws AnalyzerException {
      m.a += getLocals() + getMaxStackSize();
      return super.merge(f, i);
    }

    @Override
    public void execute(AbstractInsnNode insn, Interpreter<BasicValue> i) throws AnalyzerException {
      m.a += 1;
      m.executes++;
      super.execute(insn, i);
    }
  }

  static final class CAnalyzer extends Analyzer<BasicValue> {
    final Meter m;

    CAnalyzer(Meter m, Interpreter<BasicValue> i) {
      super(i);
      this.m = m;
    }

    @Override
    protected Frame<BasicValue> newFrame(int nl, int ns) {
      m.a += nl + ns;
      return new CFrame(m, nl, ns);
    }

    @Override
    protected Frame<BasicValue> newFrame(Frame<? extends BasicValue> f) {
      m.a += f.getLocals() + f.getMaxStackSize();
      return new CFrame(m, f);
    }
  }

  static final Type NULL_TYPE = Type.getObjectType("null");
  static final Type OBJECT = Type.getObjectType("java/lang/Object");

  /** The lifter's merge rule (TypeAnalysis.mergeTypes): equal, null, arrays of references by their elements, else Object. */
  static Type mergeTypes(Type t, Type u) {
    if (t.equals(u)) {
      return t;
    }
    if (t.equals(NULL_TYPE)) {
      return u;
    }
    if (u.equals(NULL_TYPE)) {
      return t;
    }
    if (t.getSort() == Type.ARRAY && u.getSort() == Type.ARRAY) {
      Type et = Type.getType(t.getDescriptor().substring(1));
      Type eu = Type.getType(u.getDescriptor().substring(1));
      if (ref(et) && ref(eu)) {
        return Type.getType("[" + mergeTypes(et, eu).getDescriptor());
      }
    }
    return OBJECT;
  }

  static boolean ref(Type t) {
    return t.getSort() == Type.ARRAY || t.getSort() == Type.OBJECT;
  }

  /** The lifter's verifier as far as the work goes: no assignability check, its merge, and L36's walk at a checkcast. */
  static final class Model extends SimpleVerifier {
    final Hier hier;
    final Meter m;

    Model(String owner, Hier hier, Meter m) {
      super(ASM9, Type.getObjectType(owner), null, null, false);
      this.hier = hier;
      this.m = m;
    }

    @Override
    protected boolean isSubTypeOf(BasicValue value, BasicValue expected) {
      return true;
    }

    @Override
    public BasicValue merge(BasicValue v, BasicValue w) {
      if (v.equals(w)) {
        return v;
      }
      if (!v.isReference() || !w.isReference()) {
        return BasicValue.UNINITIALIZED_VALUE;
      }
      return newValue(mergeTypes(v.getType(), w.getType()));
    }

    @Override
    public BasicValue unaryOperation(AbstractInsnNode insn, BasicValue value) throws AnalyzerException {
      if (insn.getOpcode() == CHECKCAST && value.isReference() && value.getType().getSort() == Type.OBJECT) {
        String cast = ((TypeInsnNode) insn).desc;
        if (!cast.startsWith("[") && !value.getType().equals(NULL_TYPE)) {
          m.h += hier.walk(value.getType().getInternalName(), cast);
        }
      }
      return super.unaryOperation(insn, value);
    }
  }

  /** The supertypes of a class, by name: the corpus's first class of a name, then the JDK's image. */
  static final class Hier {
    final Map<String, String[]> supers;

    Hier(Map<String, String[]> supers) {
      this.supers = supers;
    }

    /** Classes visited by World.assignable's walk from {@code from} to {@code to} (a seen set, no memo); 0 when it asks nothing. */
    long walk(String from, String to) {
      if (from.equals(to) || to.equals("java/lang/Object")) {
        return 0;
      }
      Set<String> seen = new HashSet<>();
      Deque<String> todo = new ArrayDeque<>();
      todo.add(from);
      seen.add(from);
      long visits = 0;
      while (!todo.isEmpty()) {
        String c = todo.poll();
        visits++;
        if (c.equals(to)) {
          return visits;
        }
        String[] s = supers.get(c);
        if (s == null) {
          continue;
        }
        for (String n : s) {
          if (n != null && seen.add(n)) {
            todo.add(n);
          }
        }
      }
      return visits;
    }
  }

  /** The meter of one method: the analysis, then crossCheck's walks for every class-typed entry of every frame. */
  static Meter measure(String owner, MethodNode mn, Hier hier) throws AnalyzerException {
    Meter m = new Meter();
    Frame<BasicValue>[] frames = new CAnalyzer(m, new Model(owner, hier, m)).analyze(owner, mn);
    for (int i = 0; i < mn.instructions.size(); i++) {
      if (!(mn.instructions.get(i) instanceof FrameNode fn) || frames[i] == null) {
        continue;
      }
      Frame<BasicValue> f = frames[i];
      int slot = 0;
      for (Object local : fn.local == null ? List.of() : fn.local) {
        if (slot < f.getLocals()) {
          m.h += cross(local, f.getLocal(slot), hier);
        }
        slot += local == Opcodes.LONG || local == Opcodes.DOUBLE ? 2 : 1;
      }
      List<Object> stack = fn.stack == null ? List.of() : fn.stack;
      for (int s = 0; s < stack.size() && s < f.getStackSize(); s++) {
        m.h += cross(stack.get(s), f.getStack(s), hier);
      }
    }
    return m;
  }

  static long cross(Object want, BasicValue got, Hier hier) {
    if (!(want instanceof String w) || w.startsWith("[") || got == null || !got.isReference()) {
      return 0;
    }
    Type t = got.getType();
    if (t == null || t.getSort() != Type.OBJECT || t.equals(NULL_TYPE)) {
      return 0;
    }
    return hier.walk(t.getInternalName(), w);
  }

  // ---- the corpus -------------------------------------------------------------------------------------------------------------

  record Row(String id, long n, long l, long v, long a, long h, long executes, boolean step3) {}

  static void corpus(String name, List<String> roots) throws Exception {
    Map<String, byte[]> classes = new LinkedHashMap<>();
    for (String r : roots) {
      if (r.equals("jrt")) { // the JDK's image itself, as code to measure
        FileSystem jrt = FileSystems.getFileSystem(URI.create("jrt:/"));
        try (Stream<Path> s = Files.walk(jrt.getPath("/modules"))) {
          for (Path f : s.filter(x -> x.toString().endsWith(".class")).sorted().toList()) {
            put(Files.readAllBytes(f), classes);
          }
        }
      } else {
        read(Paths.get(r), classes);
      }
    }
    Map<String, String[]> supers = new HashMap<>(jdkSupers());
    Map<String, String[]> own = new HashMap<>();
    for (Map.Entry<String, byte[]> e : classes.entrySet()) {
      ClassReader cr = new ClassReader(e.getValue());
      String[] ifs = cr.getInterfaces();
      String[] s = new String[ifs.length + 1];
      s[0] = cr.getSuperName();
      System.arraycopy(ifs, 0, s, 1, ifs.length);
      own.put(cr.getClassName(), s);
    }
    supers.putAll(own); // the corpus's class of a name over the image's, as World.known asks the JDK first only for java/ names; enough here
    Hier hier = new Hier(supers);
    List<Row> rows = new ArrayList<>();
    long jsr = 0;
    long failed = 0;
    long t0 = MX.getCurrentThreadCpuTime();
    for (Map.Entry<String, byte[]> e : classes.entrySet()) {
      ClassNode cn = new ClassNode();
      try {
        new ClassReader(e.getValue()).accept(cn, ClassReader.EXPAND_FRAMES);
      } catch (RuntimeException x) {
        failed++;
        continue;
      }
      for (MethodNode mn : cn.methods) {
        if (mn.instructions.size() == 0) {
          continue;
        }
        boolean hasJsr = false;
        boolean monitor = false;
        for (AbstractInsnNode i : mn.instructions) {
          int op = i.getOpcode();
          hasJsr |= op == JSR || op == RET;
          monitor |= op == MONITORENTER || op == MONITOREXIT;
        }
        if (hasJsr) {
          jsr++;
          continue;
        }
        long n = mn.instructions.size();
        long l = mn.maxLocals + mn.maxStack;
        Meter m;
        try {
          m = measure(cn.name, mn, hier);
        } catch (AnalyzerException | RuntimeException | AssertionError x) {
          failed++;
          continue;
        }
        boolean step3 = mn.tryCatchBlocks.isEmpty() && !monitor;
        rows.add(new Row(cn.name + "#" + mn.name + mn.desc, n, l, (n + 1) * (l + 1), m.a, m.h, m.executes, step3));
      }
    }
    long cpu = MX.getCurrentThreadCpuTime() - t0;
    System.out.printf("== %s: %d class files, %d methods measured (%d step 3's), %d with jsr/ret left out, %d that ASM rejects; %.1f CPU s%n",
        name, classes.size(), rows.size(), rows.stream().filter(Row::step3).count(), jsr, failed, cpu / 1e9);
    for (boolean only3 : new boolean[] {false, true}) {
      List<Row> rs = rows.stream().filter(r -> !only3 || r.step3()).toList();
      if (rs.isEmpty()) {
        continue;
      }
      System.out.println(only3 ? "-- step 3's (no exception table, no monitor):" : "-- every method:");
      top(rs, "N", Row::n);
      top(rs, "L", Row::l);
      top(rs, "V = (N+1)(L+1)", Row::v);
      top(rs, "A (values the Analyzer touches)", Row::a);
      top(rs, "H (classes the walks visit)", Row::h);
      top(rs, "A + H", r -> r.a() + r.h());
      ratio(rs, "A / V", r -> (double) r.a() / r.v());
      ratio(rs, "executes / N (passes)", r -> (double) r.executes() / r.n());
      ratio(rs, "H / V", r -> (double) r.h() / r.v());
    }
  }

  static void top(List<Row> rs, String what, java.util.function.ToLongFunction<Row> f) {
    List<Row> s = rs.stream().sorted((x, y) -> Long.compare(f.applyAsLong(y), f.applyAsLong(x))).limit(3).toList();
    long[] all = rs.stream().mapToLong(f).sorted().toArray();
    System.out.printf("  %-34s max %,d (%s); then %,d, %,d; p99.9 %,d, p99 %,d, median %,d%n", what, f.applyAsLong(s.get(0)), s.get(0).id(),
        s.size() > 1 ? f.applyAsLong(s.get(1)) : 0, s.size() > 2 ? f.applyAsLong(s.get(2)) : 0,
        all[(int) Math.min(all.length - 1, Math.floor(all.length * 0.999))], all[(int) Math.floor(all.length * 0.99)], all[all.length / 2]);
  }

  static void ratio(List<Row> rs, String what, java.util.function.ToDoubleFunction<Row> f) {
    Row m = rs.stream().max((x, y) -> Double.compare(f.applyAsDouble(x), f.applyAsDouble(y))).orElseThrow();
    double[] all = rs.stream().mapToDouble(f).sorted().toArray();
    System.out.printf("  %-34s max %.2f (%s, N %d, L %d); p99.9 %.2f, p99 %.2f, median %.2f%n", what, f.applyAsDouble(m), m.id(), m.n(), m.l(),
        all[(int) Math.min(all.length - 1, Math.floor(all.length * 0.999))], all[(int) Math.floor(all.length * 0.99)], all[all.length / 2]);
  }

  static void read(Path p, Map<String, byte[]> out) throws IOException {
    if (Files.isDirectory(p)) {
      try (Stream<Path> s = Files.walk(p)) {
        for (Path f : s.filter(x -> x.toString().endsWith(".class")).sorted().toList()) {
          put(Files.readAllBytes(f), out);
        }
      }
    } else if (p.toString().endsWith(".jar")) {
      try (ZipFile z = new ZipFile(p.toFile())) {
        for (ZipEntry e : z.stream().filter(x -> x.getName().endsWith(".class") && !x.getName().startsWith("META-INF/")).toList()) {
          try (InputStream in = z.getInputStream(e)) {
            put(in.readAllBytes(), out);
          }
        }
      }
    }
  }

  static void put(byte[] b, Map<String, byte[]> out) {
    try {
      out.putIfAbsent(new ClassReader(b).getClassName(), b);
    } catch (RuntimeException e) {
      // not a class file ASM reads; left out
    }
  }

  static Map<String, String[]> jdkSupers() throws IOException {
    Map<String, String[]> m = new HashMap<>();
    FileSystem jrt = FileSystems.getFileSystem(URI.create("jrt:/"));
    try (Stream<Path> s = Files.walk(jrt.getPath("/modules"))) {
      for (Path f : s.filter(x -> x.toString().endsWith(".class")).toList()) {
        ClassReader cr = new ClassReader(Files.readAllBytes(f));
        String[] ifs = cr.getInterfaces();
        String[] sup = new String[ifs.length + 1];
        sup[0] = cr.getSuperName();
        System.arraycopy(ifs, 0, sup, 1, ifs.length);
        m.putIfAbsent(cr.getClassName(), sup);
      }
    }
    return m;
  }

  // ---- the slot-chain shape on main's lifter ----------------------------------------------------------------------------------

  /**
   * {@code static int m(Integer p0, String p1, ..., String p(k-1))} with l locals (k = min(l, 255); locals k to l-1 copied from p1),
   * then a loop: {@code loop:} (frame: Integer, then Object in every other local) {@code aload (l-2); astore (l-1); ...; aload 0;
   * astore 1; aload 0; ifnonnull loop; iconst_1; ireturn}. The analysis meets Integer in local 1 after one pass, so local 1 becomes Object
   * at the loop's head; the next pass moves it to local 2, and so on: l - 1 passes over the loop, each of 2l instructions on a frame
   * of l + 1 values.
   */
  static byte[] chainClass(String name, int l) {
    int k = MODE.equals("null") ? 1 : Math.min(l, 255);
    ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_MAXS);
    cw.visit(65, ACC_PUBLIC | ACC_SUPER, name, null, "java/lang/Object", null);
    MethodVisitor mv = cw.visitMethod(ACC_PUBLIC | ACC_STATIC, "m", desc(l), null, null);
    mv.visitCode();
    for (int j = k; j < l; j++) {
      if (MODE.equals("null")) {
        mv.visitInsn(ACONST_NULL);
      } else {
        mv.visitVarInsn(ALOAD, 1);
      }
      mv.visitVarInsn(ASTORE, j);
    }
    Label loop = new Label();
    mv.visitLabel(loop);
    Object[] locals = new Object[l];
    locals[0] = first();
    for (int j = 1; j < l; j++) {
      locals[j] = MODE.equals("null") ? "[I" : "java/lang/Object";
    }
    mv.visitFrame(F_NEW, l, locals, 0, new Object[0]);
    for (int j = l - 1; j >= 1; j--) {
      mv.visitVarInsn(ALOAD, j - 1);
      mv.visitVarInsn(ASTORE, j);
    }
    mv.visitVarInsn(ALOAD, 0);
    mv.visitJumpInsn(IFNONNULL, loop);
    mv.visitInsn(ICONST_1);
    mv.visitInsn(IRETURN);
    mv.visitMaxs(0, 0);
    mv.visitEnd();
    cw.visitEnd();
    return cw.toByteArray();
  }

  /**
   * The variant ({@code --mode}): {@code str}, local 0 an Integer and the others Strings (above); {@code arr}, local 0 an {@code int[]}
   * and the others {@code long[]} parameters (the merge is Object); {@code null}, one parameter {@code int[]} and every other local
   * {@code aconst_null} before the loop, the frame {@code int[]} throughout (each pass turns one more local from null to int[]).
   */
  static String MODE = "str";

  static String first() {
    return MODE.equals("str") ? "java/lang/Integer" : "[I";
  }

  static String desc(int l) {
    if (MODE.equals("null")) {
      return "([I)I";
    }
    StringBuilder d = new StringBuilder(MODE.equals("str") ? "(Ljava/lang/Integer;" : "([I");
    for (int j = 1; j < Math.min(l, 255); j++) {
      d.append(MODE.equals("str") ? "Ljava/lang/String;" : "[J");
    }
    return d.append(")I").toString();
  }

  static void chain(int l) throws Exception {
    String owner = PKG + "Chain" + l;
    byte[] b = chainClass(owner, l);
    ClassNode cn = new ClassNode();
    new ClassReader(b).accept(cn, ClassReader.EXPAND_FRAMES);
    MethodNode mn = cn.methods.stream().filter(x -> x.name.equals("m")).findFirst().orElseThrow();
    Meter model = measure(owner, mn, new Hier(Map.of()));
    Map<String, byte[]> idx = new LinkedHashMap<>();
    idx.put(owner, b);
    long cpu = mainAnalysis(idx, owner, cn, mn);
    long n = mn.instructions.size();
    long ll = mn.maxLocals + mn.maxStack;
    System.out.printf("chain l %d: code %d bytes, N %d, L %d, V %,d; model: A %,d, executes %,d (passes %.1f), A/V %.1f; main's analyze + crossCheck %.3f CPU s (%.2f ns per A)%n",
        l, codeLength(b), n, ll, (n + 1) * (ll + 1), model.a, model.executes, (double) model.executes / n, (double) model.a / ((n + 1) * (ll + 1)),
        cpu / 1e9, (double) cpu / model.a);
  }

  /** The {@code code_length} of method {@code m}'s {@code Code} attribute, read from the class file. */
  static int codeLength(byte[] b) {
    ClassReader cr = new ClassReader(b);
    char[] buf = new char[cr.getMaxStringLength()];
    int u = cr.header + 6;
    u += 2 + 2 * cr.readUnsignedShort(u);
    int fields = cr.readUnsignedShort(u);
    u += 2;
    for (int i = 0; i < fields; i++) {
      u += 6;
      int ac = cr.readUnsignedShort(u);
      u += 2;
      for (int j = 0; j < ac; j++) {
        u += 6 + cr.readInt(u + 2);
      }
    }
    int methods = cr.readUnsignedShort(u);
    u += 2;
    for (int i = 0; i < methods; i++) {
      String name = cr.readUTF8(u + 2, buf);
      u += 6;
      int ac = cr.readUnsignedShort(u);
      u += 2;
      for (int j = 0; j < ac; j++) {
        String an = cr.readUTF8(u, buf);
        if (name.equals("m") && an.equals("Code")) {
          return cr.readInt(u + 10);
        }
        u += 6 + cr.readInt(u + 2);
      }
    }
    return -1;
  }

  static long mainAnalysis(Map<String, byte[]> idx, String owner, ClassNode cn, MethodNode mn) throws Exception {
    Object world = world(idx);
    Class<?> ta = Class.forName("achates.lift.TypeAnalysis");
    Class<?> w = Class.forName("achates.lift.World");
    Method analyze = ta.getDeclaredMethod("analyze", String.class, ClassNode.class, MethodNode.class, w);
    analyze.setAccessible(true);
    Class<?> frameArray = Class.forName("[Lorg.objectweb.asm.tree.analysis.Frame;");
    Method cross = ta.getDeclaredMethod("crossCheck", String.class, ClassNode.class, MethodNode.class, frameArray, w);
    cross.setAccessible(true);
    long[] out = new long[1];
    Throwable[] err = new Throwable[1];
    String id = owner.replace('/', '.') + "#m" + mn.desc;
    Thread t = new Thread(null, () -> {
      try {
        long t0 = MX.getCurrentThreadCpuTime();
        Object frames = analyze.invoke(null, id, cn, mn, world);
        cross.invoke(null, id, cn, mn, frames, world);
        out[0] = MX.getCurrentThreadCpuTime() - t0;
      } catch (Throwable e) {
        err[0] = e;
      }
    }, "t2f1-chain", 64L << 20);
    t.start();
    t.join();
    if (err[0] != null) {
      throw new RuntimeException("main's analysis failed", err[0]);
    }
    return out[0];
  }

  static void verdict(int l) throws Exception {
    String owner = PKG + "Chain" + l;
    Map<String, byte[]> idx = new LinkedHashMap<>();
    idx.put(owner, chainClass(owner, l));
    Class<?> lifter = Class.forName("achates.lift.Lifter");
    Class<?> compiler = Class.forName("achates.ir.Ir$Compiler");
    Method m = lifter.getMethod("liftBlocks", Class.forName("achates.lift.ClassPath"), Collection.class, compiler, boolean.class);
    @SuppressWarnings({"unchecked", "rawtypes"})
    Object asm = Enum.valueOf((Class) compiler, "assembler");
    String id = owner.replace('/', '.') + "#m" + desc(l);
    Object[] r = new Object[1];
    Throwable[] err = new Throwable[1];
    Thread t = new Thread(null, () -> {
      try {
        long t0 = MX.getCurrentThreadCpuTime();
        r[0] = m.invoke(null, classPath(idx), List.of(id), asm, false);
        System.out.printf("verdict l %d: liftBlocks %.3f CPU s%n", l, (MX.getCurrentThreadCpuTime() - t0) / 1e9);
      } catch (Throwable e) {
        err[0] = e;
      }
    }, "t2f1-verdict", 64L << 20);
    t.start();
    t.join();
    if (err[0] != null) {
      System.out.println("verdict l " + l + ": throws " + err[0]);
      return;
    }
    for (Object x : (List<?>) r[0]) {
      if (x.toString().contains(id)) {
        java.util.regex.Matcher mm = java.util.regex.Pattern.compile("code=([A-Z_]+)(, detail=Optional\\[([^\\]]*)\\])?").matcher(x.toString());
        List<String> codes = new ArrayList<>();
        while (mm.find()) {
          codes.add(mm.group(1) + (mm.group(3) != null ? ":" + mm.group(3) : ""));
        }
        System.out.println("verdict " + MODE + " l " + l + ": " + x.getClass().getSimpleName() + (codes.isEmpty() ? "" : " " + codes));
      }
    }
  }

  /**
   * {@code --slots n locals}: {@code static int m()} of n {@code nop} with max_locals {@code locals} (the reviewer's slots shape), through
   * main's analyze and crossCheck on a fresh thread of 64 MiB: CPU, and the heap in use after a collection while the frames are held.
   */
  static void slots(int n, int locals) throws Exception {
    String owner = PKG + "Slots";
    ClassWriter cw = new ClassWriter(0);
    cw.visit(65, ACC_PUBLIC | ACC_SUPER, owner, null, "java/lang/Object", null);
    MethodVisitor mv = cw.visitMethod(ACC_PUBLIC | ACC_STATIC, "m", "()I", null, null);
    mv.visitCode();
    for (int i = 0; i < n; i++) {
      mv.visitInsn(NOP);
    }
    mv.visitInsn(ICONST_1);
    mv.visitInsn(IRETURN);
    mv.visitMaxs(1, locals);
    mv.visitEnd();
    cw.visitEnd();
    byte[] b = cw.toByteArray();
    ClassNode cn = new ClassNode();
    new ClassReader(b).accept(cn, ClassReader.EXPAND_FRAMES);
    MethodNode mn = cn.methods.get(0);
    long nn = mn.instructions.size();
    long ll = mn.maxLocals + mn.maxStack;
    Map<String, byte[]> idx = new LinkedHashMap<>();
    idx.put(owner, b);
    Object world = world(idx);
    Class<?> ta = Class.forName("achates.lift.TypeAnalysis");
    Class<?> w = Class.forName("achates.lift.World");
    Method analyze = ta.getDeclaredMethod("analyze", String.class, ClassNode.class, MethodNode.class, w);
    analyze.setAccessible(true);
    Runtime rt = Runtime.getRuntime();
    System.gc();
    long before = rt.totalMemory() - rt.freeMemory();
    long[] out = new long[2];
    Throwable[] err = new Throwable[1];
    Thread t = new Thread(null, () -> {
      try {
        long t0 = MX.getCurrentThreadCpuTime();
        Object frames = analyze.invoke(null, owner.replace('/', '.') + "#m()I", cn, mn, world);
        out[0] = MX.getCurrentThreadCpuTime() - t0;
        System.gc();
        out[1] = rt.totalMemory() - rt.freeMemory();
        if (((Object[]) frames).length < 0) {
          throw new AssertionError(); // keeps the frames reachable until here
        }
      } catch (Throwable e) {
        err[0] = e;
      }
    }, "t2f1-slots", 64L << 20);
    t.start();
    t.join();
    if (err[0] != null) {
      System.out.println("slots n " + n + " locals " + locals + ": throws " + err[0]);
      return;
    }
    System.out.printf("slots n %d locals %d: N %d, L %d, V %,d; main's analyze %.3f CPU s; heap held by its frames %,d MiB (%.1f bytes per value of V)%n",
        n, locals, nn, ll, (nn + 1) * (ll + 1), out[0] / 1e9, (out[1] - before) >> 20, (double) (out[1] - before) / ((nn + 1) * (ll + 1)));
  }

  static Object classPath(Map<String, byte[]> idx) throws Exception {
    Map<String, byte[]> m = new LinkedHashMap<>();
    idx.forEach((k, v) -> m.put(k.replace('/', '.'), v));
    return Class.forName("achates.lift.ClassPath").getMethod("ofClasses", Map.class).invoke(null, m);
  }

  static Object world(Map<String, byte[]> idx) throws Exception {
    Class<?> w = Class.forName("achates.lift.World");
    Constructor<?> k = w.getDeclaredConstructor(Class.forName("achates.lift.ClassPath"), boolean.class);
    k.setAccessible(true);
    Object world = k.newInstance(classPath(idx), true);
    Method index = w.getDeclaredMethod("index");
    index.setAccessible(true);
    index.invoke(world);
    return world;
  }
}
