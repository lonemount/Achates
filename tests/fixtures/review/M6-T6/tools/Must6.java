package review;

import java.io.IOException;
import java.net.URL;
import java.net.URLClassLoader;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashMap;
import java.util.HashSet;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.TreeSet;
import org.objectweb.asm.ClassReader;
import org.objectweb.asm.Opcodes;
import org.objectweb.asm.Type;
import org.objectweb.asm.tree.AbstractInsnNode;
import org.objectweb.asm.tree.ClassNode;
import org.objectweb.asm.tree.JumpInsnNode;
import org.objectweb.asm.tree.LabelNode;
import org.objectweb.asm.tree.LookupSwitchInsnNode;
import org.objectweb.asm.tree.MethodInsnNode;
import org.objectweb.asm.tree.MethodNode;
import org.objectweb.asm.tree.TableSwitchInsnNode;
import org.objectweb.asm.tree.TypeInsnNode;
import org.objectweb.asm.tree.VarInsnNode;
import org.objectweb.asm.tree.analysis.Analyzer;
import org.objectweb.asm.tree.analysis.BasicValue;
import org.objectweb.asm.tree.analysis.Frame;
import org.objectweb.asm.tree.analysis.SimpleVerifier;
import org.objectweb.asm.tree.analysis.SourceInterpreter;
import org.objectweb.asm.tree.analysis.SourceValue;

/**
 * Review M6-T6: the reviewer's reading of plan/M6-tasks.md, "Task 4: the design" (KS3.1 to KS3.3, KS7, KS8) and "Task 2: the design"
 * (KU1's rows), applied to compiled methods. It is a reading of the texts, not the product.
 *
 * <p>Usage: {@code java review.Must6 <label> <classes dir> <class path for types> <owner/Name> <name+descriptor>... [-- <group>]...}.
 * Or {@code java review.Must6 --instanceof <label> <classes dir> <owner/Name> <name+descriptor>...}: one line
 * {@code <label> <owner>#<method>: instanceof <n>} per method (or {@code missing}), the count of its {@code instanceof} instructions
 * (KS5's forms; run.sh step 4b, since M6-T4c's step). For each method
 * one line {@code <label> <owner>#<method>: clean}, or one line per fact:
 * <ul>
 *   <li>{@code param <i> <type>: node (KS7)} / {@code return <type>: node (KS7)}: a class of a closed tree that is not final (a root, by
 *       its PermittedSubclasses) at the boundary, UNSUPPORTED_TYPE until promise v4's row and M6-T4e;</li>
 *   <li>{@code ...: interface tree (KS8)}: an interface with PermittedSubclasses, UNSUPPORTED_TYPE in M6;</li>
 *   <li>{@code instanceof <P> on <C>: interface (KS3.1, KS8)}: a test whose operand type or P is an interface;</li>
 *   <li>{@code checkcast#<k> <P> on <C>: unproved narrowing (KS3.2)}: P below C (by superclass or by an interface's permitted
 *       list), and KS3.3's must-analysis does not prove P for the loaded local; UNSUPPORTED_INSN:checkcast;</li>
 *   <li>{@code checkcast#<k> <P> on <C>: across the tree (KS3.2)}: P and C classes of one tree, P neither C nor above C nor below
 *       C (KS3.2: "Any other cast in a tree is UNSUPPORTED_INSN:checkcast"); a cast that the typing below makes visible;</li>
 *   <li>{@code call <owner>.<name><desc>: K row (KU1, M6-T2f)}: one of KU1's seven standard-library rows, linked only at M6-T2f;</li>
 *   <li>{@code invokedynamic <bootstrap> (KS5, PLAN 3.2)}: refused (kotlinc's {@code typeSwitch} for an exhaustive {@code when}).</li>
 * </ul>
 *
 * <p>KS3.3 as the plan states it, on the bytecode (KS3.4: kotlinc tests the local in place; javac and ECJ bind with
 * {@code instanceof; ifeq; aload; checkcast; astore}): a partition of the locals into classes of equal values ({@code aload x; astore y}
 * puts y into x's class, any other store takes y out alone), and for each class the tree classes a test proved. An edge proves P for x
 * when it is the edge of a branch on {@code instanceof P} of {@code aload x} where the test is 1: {@code ifne} and {@code ifgt} on the
 * jump, {@code ifeq} and {@code ifle} on the fall-through, nothing for {@code iflt} and {@code ifge}. A test stored and branched on later
 * proves nothing. States meet over edges (intersection); the analysis starts at the top and goes down to the greatest fixpoint. A
 * narrowing of {@code aload y} to P is proved when y's class holds P or a class below P. A method with an exception table is reported
 * {@code exception table} and not analysed (EXCEPTION_HANDLER before KS3 runs).
 *
 * <p>The operand types are ASM's SimpleVerifier's, with L36's rule for a cast that cannot throw (docs/ir-spec.md, L36: "The entry
 * stays as it is, with the type that the analysis gave it"; KS3.2's first case, "P is C, or above C in the tree: L36 as today, no
 * statement"). A {@code checkcast T} of an entry whose type is a class C read in the run (not an interface), with T equal to C, a
 * superclass of C or an interface C implements, by the run's class files, and T accessible to the caller (public or in its package;
 * {@code java/lang/Object} always), keeps the entry's type C, where SimpleVerifier would give T; and, being no statement, it keeps the
 * entry itself, so a store of it is KS3.3's {@code assign(y, load x)}. Any other cast gives T, and an entry of it is no load. So
 * kotlinc's folded form ({@code new A; checkcast S; astore 1; aload 1; checkcast A}) is no narrowing: the local's class is A.
 * (Added at M6-T4c's step on this set, after the text repair: docs/reviews/M6-T4c.md, O1.)
 */
public final class Must6 {
  private Must6() {}

  /** KU1's K rows: the standard library's seven descriptors. */
  static final Set<String> K_ROWS = Set.of(
      "kotlin/UInt.constructor-impl(I)I",
      "kotlin/ULong.constructor-impl(J)J",
      "kotlin/UByte.constructor-impl(B)B",
      "kotlin/UShort.constructor-impl(S)S",
      "kotlin/jvm/internal/Intrinsics.compare(II)I",
      "kotlin/UnsignedKt.uintCompare(II)I",
      "kotlin/UnsignedKt.ulongCompare(JJ)I");

  static final Map<String, ClassNode> CLASSES = new HashMap<>();

  public static void main(String[] args) throws Exception {
    if (args.length > 0 && args[0].equals("--instanceof")) {
      instanceofs(Arrays.copyOfRange(args, 1, args.length));
      return;
    }
    int from = 0;
    for (int i = 0; i <= args.length; i++) {
      if (i == args.length || args[i].equals("--")) {
        group(Arrays.copyOfRange(args, from, i));
        from = i + 1;
      }
    }
  }

  /** One group: {@code <label> <classes dir> <class path for types> <owner/Name> <name+descriptor>...}. */
  static void group(String[] args) throws Exception {
    CLASSES.clear();
    String label = args[0];
    Path dir = Path.of(args[1]);
    List<URL> urls = new ArrayList<>();
    urls.add(dir.toUri().toURL());
    for (String e : args[2].split(":")) if (!e.isEmpty()) urls.add(Path.of(e).toUri().toURL());
    ClassLoader loader = new URLClassLoader(urls.toArray(URL[]::new), ClassLoader.getPlatformClassLoader());
    try (var s = Files.walk(dir)) {
      for (Path p : s.filter(f -> f.toString().endsWith(".class")).toList()) {
        ClassNode n = new ClassNode();
        new ClassReader(Files.readAllBytes(p)).accept(n, 0);
        CLASSES.put(n.name, n);
      }
    }
    String owner = args[3];
    ClassNode cls = CLASSES.get(owner);
    if (cls == null) throw new IOException("no class " + owner + " in " + dir);
    for (int i = 4; i < args.length; i++) {
      String want = args[i];
      MethodNode m = cls.methods.stream().filter(x -> (x.name + x.desc).equals(want)).findFirst().orElse(null);
      String head = label + " " + owner + "#" + want + ": ";
      if (m == null) {
        System.out.println(head + "missing");
        continue;
      }
      List<String> facts = List.copyOf(new java.util.LinkedHashSet<>(facts(cls, m, loader)));
      if (facts.isEmpty()) System.out.println(head + "clean");
      for (String f : facts) System.out.println(head + f);
    }
  }

  /** {@code <label> <classes dir> <owner/Name> <name+descriptor>...}: each method's count of instanceof instructions. */
  static void instanceofs(String[] args) throws IOException {
    Path file = Path.of(args[1]).resolve(args[2] + ".class");
    ClassNode cls = new ClassNode();
    new ClassReader(Files.readAllBytes(file)).accept(cls, 0);
    for (int i = 3; i < args.length; i++) {
      String want = args[i];
      MethodNode m = cls.methods.stream().filter(x -> (x.name + x.desc).equals(want)).findFirst().orElse(null);
      String head = args[0] + " " + args[2] + "#" + want + ": ";
      if (m == null) {
        System.out.println(head + "missing");
        continue;
      }
      long n = Arrays.stream(m.instructions.toArray()).filter(x -> x.getOpcode() == Opcodes.INSTANCEOF).count();
      System.out.println(head + "instanceof " + n);
    }
  }

  static boolean isInterfaceTree(String name) {
    ClassNode c = CLASSES.get(name);
    return c != null && (c.access & Opcodes.ACC_INTERFACE) != 0 && c.permittedSubclasses != null && !c.permittedSubclasses.isEmpty();
  }

  static boolean isNode(String name) {
    ClassNode c = CLASSES.get(name);
    return c != null && (c.access & (Opcodes.ACC_INTERFACE | Opcodes.ACC_FINAL)) == 0 && c.permittedSubclasses != null && !c.permittedSubclasses.isEmpty();
  }

  static boolean isInterface(String name) {
    ClassNode c = CLASSES.get(name);
    return c != null && (c.access & Opcodes.ACC_INTERFACE) != 0;
  }

  /**
   * L36's cast that cannot throw, for an entry of type {@code v}: a class C read in the run, and T C or above it (a superclass, or an
   * interface that C or a superclass implements), T accessible to the caller. The entry then stays as it is.
   */
  static boolean keeps(String caller, String t, BasicValue v) {
    if (v == null || v.getType() == null || v.getType().getSort() != Type.OBJECT) return false;
    String c = v.getType().getInternalName();
    if (!CLASSES.containsKey(c) || isInterface(c)) return false;
    if (!t.equals(c) && !t.equals("java/lang/Object") && !below(c, t)) return false;
    if (t.equals("java/lang/Object")) return true;
    ClassNode n = CLASSES.get(t);
    return n != null && ((n.access & Opcodes.ACC_PUBLIC) != 0 || pkg(t).equals(pkg(caller)));
  }

  static String pkg(String name) {
    int i = name.lastIndexOf('/');
    return i < 0 ? "" : name.substring(0, i);
  }

  /** The root of the closed tree a class is in (climbing while the superclass permits it), or null for a class of no tree. */
  static String root(String name) {
    ClassNode n = CLASSES.get(name);
    if (n == null || (n.access & Opcodes.ACC_INTERFACE) != 0) return null;
    String cur = name;
    while (true) {
      ClassNode c = CLASSES.get(cur);
      ClassNode s = c == null || c.superName == null ? null : CLASSES.get(c.superName);
      if (s == null || s.permittedSubclasses == null || !s.permittedSubclasses.contains(cur)) break;
      cur = s.name;
    }
    if (cur.equals(name) && (n.permittedSubclasses == null || n.permittedSubclasses.isEmpty())) return null;
    return cur;
  }

  /** P strictly below C: by superclass, or C an interface whose permitted list reaches P. */
  static boolean below(String p, String c) {
    if (p.equals(c)) return false;
    Set<String> seen = new HashSet<>();
    ArrayDeque<String> work = new ArrayDeque<>(List.of(p));
    while (!work.isEmpty()) {
      ClassNode n = CLASSES.get(work.poll());
      if (n == null || !seen.add(n.name)) continue;
      if (n.superName != null) {
        if (n.superName.equals(c)) return true;
        work.add(n.superName);
      }
      if (n.interfaces != null) {
        for (String i : n.interfaces) {
          if (i.equals(c)) return true;
          work.add(i);
        }
      }
    }
    return false;
  }

  static String boundary(String where, Type t) {
    if (t.getSort() != Type.OBJECT) return null;
    String n = t.getInternalName();
    if (isNode(n)) return where + " " + n + ": node (KS7)";
    if (isInterfaceTree(n)) return where + " " + n + ": interface tree (KS8)";
    return null;
  }

  static List<String> facts(ClassNode cls, MethodNode m, ClassLoader loader) throws Exception {
    List<String> out = new ArrayList<>();
    Type[] params = Type.getArgumentTypes(m.desc);
    int base = (m.access & Opcodes.ACC_STATIC) != 0 ? 0 : 1;
    if (base == 1) {
      String f = boundary("this", Type.getObjectType(cls.name));
      if (f != null) out.add(f);
    }
    for (int i = 0; i < params.length; i++) {
      String f = boundary("param " + (base + i), params[i]);
      if (f != null) out.add(f);
    }
    String r = boundary("return", Type.getReturnType(m.desc));
    if (r != null) out.add(r);
    for (AbstractInsnNode in : m.instructions) {
      if (in instanceof org.objectweb.asm.tree.InvokeDynamicInsnNode indy) out.add("invokedynamic " + indy.bsm.getOwner() + "." + indy.bsm.getName() + " (KS5, PLAN 3.2)");
      if (in instanceof MethodInsnNode call) {
        String key = call.owner + "." + call.name + call.desc;
        if (K_ROWS.contains(key)) out.add("call " + key + ": K row (KU1, M6-T2f)");
      }
    }
    if (!m.tryCatchBlocks.isEmpty()) {
      out.add("exception table");
      return out;
    }
    // The operand types (SimpleVerifier, with the class files' hierarchy).
    SimpleVerifier verifier = new SimpleVerifier(Opcodes.ASM9, Type.getObjectType(cls.name),
        cls.superName == null ? null : Type.getObjectType(cls.superName),
        cls.interfaces.stream().map(Type::getObjectType).toList(), (cls.access & Opcodes.ACC_INTERFACE) != 0) {
      @Override protected boolean isInterface(Type t) {
        return Must6.CLASSES.containsKey(t.getInternalName()) ? Must6.isInterface(t.getInternalName()) : super.isInterface(t);
      }

      // L36: a cast that cannot throw keeps the entry, with the type the analysis gave it.
      @Override public BasicValue unaryOperation(AbstractInsnNode insn, BasicValue value) throws org.objectweb.asm.tree.analysis.AnalyzerException {
        if (insn.getOpcode() == Opcodes.CHECKCAST && Must6.keeps(cls.name, ((TypeInsnNode) insn).desc, value)) return value;
        return super.unaryOperation(insn, value);
      }
    };
    verifier.setClassLoader(loader);
    Frame<BasicValue>[] types = new Analyzer<>(verifier).analyze(cls.name, m);
    Frame<SourceValue>[] sources = new Analyzer<>(new SourceInterpreter()).analyze(cls.name, m);
    Set<AbstractInsnNode> kept = new HashSet<>();
    for (int i = 0; i < m.instructions.size(); i++) {
      AbstractInsnNode in = m.instructions.get(i);
      Frame<BasicValue> f = types[i];
      if (f != null && in.getOpcode() == Opcodes.CHECKCAST && keeps(cls.name, ((TypeInsnNode) in).desc, f.getStack(f.getStackSize() - 1))) kept.add(in);
    }
    Map<AbstractInsnNode, Boolean> proved = new Ks33(m, sources, kept).run();
    int k = 0;
    for (int i = 0; i < m.instructions.size(); i++) {
      AbstractInsnNode in = m.instructions.get(i);
      Frame<BasicValue> f = types[i];
      if (f == null) continue;
      if (in instanceof TypeInsnNode t && (t.getOpcode() == Opcodes.INSTANCEOF || t.getOpcode() == Opcodes.CHECKCAST)) {
        BasicValue v = f.getStack(f.getStackSize() - 1);
        String c = v.getType() == null ? "?" : v.getType().getSort() == Type.OBJECT ? v.getType().getInternalName() : v.getType().getDescriptor();
        if (t.getOpcode() == Opcodes.INSTANCEOF) {
          if (isInterface(c) || isInterface(t.desc)) out.add("instanceof " + t.desc + " on " + c + ": interface (KS3.1, KS8)");
        } else {
          k++;
          if (below(t.desc, c) && !proved.getOrDefault(in, false)) out.add("checkcast#" + k + " " + t.desc + " on " + c + ": unproved narrowing (KS3.2)");
          String rt = root(t.desc);
          if (rt != null && rt.equals(root(c)) && !t.desc.equals(c) && !below(t.desc, c) && !below(c, t.desc)) out.add("checkcast#" + k + " " + t.desc + " on " + c + ": across the tree (KS3.2)");
        }
      }
    }
    return out;
  }

  /** KS3.3 on one method's instructions; answers, for each checkcast, whether the narrowing of its loaded local is proved. */
  static final class Ks33 {
    final MethodNode m;
    final Frame<SourceValue>[] sources;
    final Set<AbstractInsnNode> kept;
    final int n;
    final int locals;

    /** {@code kept}: the casts that cannot throw (L36), which leave the entry as it is. */
    Ks33(MethodNode m, Frame<SourceValue>[] sources, Set<AbstractInsnNode> kept) {
      this.m = m;
      this.sources = sources;
      this.kept = kept;
      this.n = m.instructions.size();
      this.locals = m.maxLocals;
    }

    /** A stack entry's origin: a load of local x (x not written since), the test of such a load, or anything else. */
    record Origin(int kind, int local, String type) {
      static final Origin OTHER = new Origin(0, -1, null);
      static Origin load(int x) { return new Origin(1, x, null); }
      static Origin test(int x, String p) { return new Origin(2, x, p); }
    }

    /** The state on an edge; {@code null} is the top. */
    static final class State {
      final int[] rep;
      final List<Set<String>> proved;
      final List<Origin> stack;

      State(int[] rep, List<Set<String>> proved, List<Origin> stack) {
        this.rep = rep;
        this.proved = proved;
        this.stack = stack;
      }

      State copy() {
        List<Set<String>> p = new ArrayList<>();
        for (Set<String> s : proved) p.add(new TreeSet<>(s));
        return new State(rep.clone(), p, new ArrayList<>(stack));
      }

      /** Canonical labels: each class is named by its smallest member; members share one proved set. */
      State canon() {
        int[] r = new int[rep.length];
        Map<Integer, Integer> first = new HashMap<>();
        for (int i = 0; i < rep.length; i++) r[i] = first.computeIfAbsent(rep[i], x -> rep.length + first.size());
        Map<Integer, Integer> smallest = new HashMap<>();
        for (int i = 0; i < r.length; i++) smallest.putIfAbsent(r[i], i);
        for (int i = 0; i < r.length; i++) r[i] = smallest.get(r[i]);
        for (int i = 0; i < r.length; i++) rep[i] = r[i];
        return this;
      }

      void alone(int y) {
        int fresh = -1 - y;
        rep[y] = fresh;
        proved.set(y, new TreeSet<>());
        for (int i = 0; i < stack.size(); i++) if (stack.get(i).local() == y) stack.set(i, Origin.OTHER);
        canon();
      }

      void join(int y, int x) {
        for (int i = 0; i < stack.size(); i++) if (stack.get(i).local() == y) stack.set(i, Origin.OTHER);
        rep[y] = rep[x];
        proved.set(y, new TreeSet<>(proved.get(x)));
        canon();
      }

      void prove(int x, String p) {
        for (int i = 0; i < rep.length; i++) if (rep[i] == rep[x]) proved.get(i).add(p);
      }

      @Override public boolean equals(Object o) {
        return o instanceof State s && Arrays.equals(rep, s.rep) && proved.equals(s.proved) && stack.equals(s.stack);
      }

      @Override public int hashCode() {
        return Arrays.hashCode(rep);
      }
    }

    static State meet(State a, State b) {
      if (a == null) return b == null ? null : b.copy();
      if (b == null) return a.copy();
      int len = a.rep.length;
      int[] rep = new int[len];
      Map<List<Integer>, Integer> pairs = new LinkedHashMap<>();
      List<Set<String>> proved = new ArrayList<>();
      for (int i = 0; i < len; i++) {
        rep[i] = pairs.computeIfAbsent(List.of(a.rep[i], b.rep[i]), x -> pairs.size());
        Set<String> s = new TreeSet<>(a.proved.get(i));
        s.retainAll(b.proved.get(i));
        proved.add(s);
      }
      List<Origin> stack = new ArrayList<>();
      for (int i = 0; i < Math.min(a.stack.size(), b.stack.size()); i++) stack.add(a.stack.get(i).equals(b.stack.get(i)) ? a.stack.get(i) : Origin.OTHER);
      return new State(rep, proved, stack).canon();
    }

    Map<AbstractInsnNode, Boolean> run() {
      // in[i]: the meet of the edges into instruction i; edges[i][j]: the state on the edge i -> j.
      Map<Integer, Map<Integer, State>> into = new HashMap<>();
      State entry;
      {
        int[] rep = new int[locals];
        List<Set<String>> p = new ArrayList<>();
        for (int i = 0; i < locals; i++) {
          rep[i] = i;
          p.add(new TreeSet<>());
        }
        entry = new State(rep, p, new ArrayList<>());
      }
      // Every edge starts at the top (absent from the map); the entry edge is fixed.
      ArrayDeque<Integer> work = new ArrayDeque<>();
      for (int i = 0; i < n; i++) work.add(i);
      State[] in = new State[n];
      Map<AbstractInsnNode, Boolean> answer = new HashMap<>();
      int guard = 0;
      while (!work.isEmpty()) {
        if (++guard > 1_000_000) throw new IllegalStateException("KS3.3 did not settle");
        int i = work.poll();
        if (sources[i] == null) continue;
        State s = i == 0 ? entry.copy() : null;
        boolean top = i != 0;
        for (State e : into.getOrDefault(i, Map.of()).values()) {
          if (e == null) continue;
          s = top ? e.copy() : meet(s, e);
          top = false;
        }
        if (top) continue;
        in[i] = s;
        for (Map.Entry<Integer, State> out : step(i, s.copy()).entrySet()) {
          Map<Integer, State> target = into.computeIfAbsent(out.getKey(), x -> new HashMap<>());
          State old = target.get(i);
          if (!out.getValue().equals(old)) {
            target.put(i, out.getValue());
            work.add(out.getKey());
          }
        }
      }
      for (int i = 0; i < n; i++) {
        AbstractInsnNode insn = m.instructions.get(i);
        if (insn.getOpcode() == Opcodes.CHECKCAST && in[i] != null) {
          Origin o = in[i].stack.isEmpty() ? Origin.OTHER : in[i].stack.get(in[i].stack.size() - 1);
          boolean ok = false;
          if (o.kind() == 1) {
            String p = ((TypeInsnNode) insn).desc;
            for (String q : in[i].proved.get(o.local())) if (q.equals(p) || Must6.below(q, p)) ok = true;
          }
          answer.put(insn, ok);
        }
      }
      return answer;
    }

    int index(AbstractInsnNode x) {
      return m.instructions.indexOf(x);
    }

    int next(int i) {
      return i + 1 < n ? i + 1 : -1;
    }

    /** The out-edges of instruction i from state s. */
    Map<Integer, State> step(int i, State s) {
      AbstractInsnNode in = m.instructions.get(i);
      Map<Integer, State> out = new LinkedHashMap<>();
      int op = in.getOpcode();
      if (op < 0) { // label, line, frame
        if (next(i) >= 0) out.put(next(i), s);
        return out;
      }
      List<Origin> st = s.stack;
      switch (op) {
        case Opcodes.ALOAD -> st.add(Origin.load(((VarInsnNode) in).var));
        case Opcodes.ASTORE -> {
          Origin o = st.remove(st.size() - 1);
          int y = ((VarInsnNode) in).var;
          if (o.kind() == 1 && o.local() != y) s.join(y, o.local());
          else if (!(o.kind() == 1 && o.local() == y)) s.alone(y);
        }
        case Opcodes.ISTORE, Opcodes.FSTORE -> {
          st.remove(st.size() - 1);
          s.alone(((VarInsnNode) in).var);
        }
        case Opcodes.LSTORE, Opcodes.DSTORE -> {
          st.remove(st.size() - 1);
          s.alone(((VarInsnNode) in).var);
          if (((VarInsnNode) in).var + 1 < locals) s.alone(((VarInsnNode) in).var + 1);
        }
        case Opcodes.IINC -> s.alone(((org.objectweb.asm.tree.IincInsnNode) in).var);
        case Opcodes.DUP -> st.add(st.get(st.size() - 1));
        case Opcodes.INSTANCEOF -> {
          Origin o = st.remove(st.size() - 1);
          st.add(o.kind() == 1 ? Origin.test(o.local(), ((TypeInsnNode) in).desc) : Origin.OTHER);
        }
        case Opcodes.CHECKCAST -> {
          if (!kept.contains(in)) { // a cast that cannot throw is no statement: the entry stays a load of its local
            st.remove(st.size() - 1);
            st.add(Origin.OTHER);
          }
        }
        case Opcodes.IFEQ, Opcodes.IFNE, Opcodes.IFLT, Opcodes.IFGE, Opcodes.IFGT, Opcodes.IFLE -> {
          Origin o = st.remove(st.size() - 1);
          State jump = s.copy();
          State fall = s;
          if (o.kind() == 2) {
            if (op == Opcodes.IFNE || op == Opcodes.IFGT) jump.prove(o.local(), o.type());
            if (op == Opcodes.IFEQ || op == Opcodes.IFLE) fall.prove(o.local(), o.type());
          }
          out.put(index(((JumpInsnNode) in).label), jump);
          if (next(i) >= 0) out.merge(next(i), fall, Ks33::meet);
          return out;
        }
        default -> {
          generic(i, s);
        }
      }
      if (in instanceof JumpInsnNode j) {
        out.put(index(j.label), s.copy());
        if (op != Opcodes.GOTO && next(i) >= 0) out.merge(next(i), s, Ks33::meet);
        return out;
      }
      if (in instanceof TableSwitchInsnNode t) {
        out.put(index(t.dflt), s.copy());
        for (LabelNode l : t.labels) out.merge(index(l), s.copy(), Ks33::meet);
        return out;
      }
      if (in instanceof LookupSwitchInsnNode t) {
        out.put(index(t.dflt), s.copy());
        for (LabelNode l : t.labels) out.merge(index(l), s.copy(), Ks33::meet);
        return out;
      }
      if ((op >= Opcodes.IRETURN && op <= Opcodes.RETURN) || op == Opcodes.ATHROW) return out;
      if (next(i) >= 0) out.put(next(i), s);
      return out;
    }

    /** Any other instruction: what it pops and pushes, read from the source frames; pushed entries are OTHER. */
    void generic(int i, State s) {
      AbstractInsnNode in = m.instructions.get(i);
      int before = sources[i].getStackSize();
      int after;
      int pushed = 0;
      int succ = in instanceof JumpInsnNode j ? index(j.label) : next(i);
      if ((in.getOpcode() >= Opcodes.IRETURN && in.getOpcode() <= Opcodes.RETURN) || in.getOpcode() == Opcodes.ATHROW
          || in instanceof TableSwitchInsnNode || in instanceof LookupSwitchInsnNode) {
        after = 0;
      } else {
        Frame<SourceValue> f = succ >= 0 ? sources[succ] : null;
        after = f == null ? 0 : f.getStackSize();
        if (f != null) {
          for (int k = 0; k < after; k++) if (f.getStack(k).insns.contains(in)) pushed++;
        }
      }
      int popped = before - (after - pushed);
      for (int k = 0; k < popped && !s.stack.isEmpty(); k++) s.stack.remove(s.stack.size() - 1);
      for (int k = 0; k < pushed; k++) s.stack.add(Origin.OTHER);
      if (in instanceof VarInsnNode v && v.getOpcode() >= Opcodes.ISTORE && v.getOpcode() <= Opcodes.ASTORE) s.alone(v.var);
    }
  }
}
