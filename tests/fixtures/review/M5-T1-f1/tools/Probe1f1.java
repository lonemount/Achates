package review;

import java.io.IOException;
import java.io.InputStream;
import java.lang.invoke.MethodHandles;
import java.lang.invoke.MethodType;
import java.lang.management.ManagementFactory;
import java.lang.management.ThreadMXBean;
import java.lang.reflect.Constructor;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.lang.reflect.UndeclaredThrowableException;
import java.net.URL;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.Collection;
import java.util.HashMap;
import java.util.HashSet;
import java.util.IdentityHashMap;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import java.util.Random;
import java.util.Set;
import java.util.TreeMap;
import java.util.TreeSet;
import java.util.regex.Pattern;
import org.objectweb.asm.ClassReader;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.Label;
import org.objectweb.asm.MethodVisitor;

import static org.objectweb.asm.Opcodes.*;

/**
 * Reviewer step 0 of M5-T1-f1, round 2: the redesign G0 to G7 of plan/M5-tasks.md ("M5-T1-f1", decision "M5-T1-f1, the
 * redesign"), before any code. The property (the design's first paragraph): what a link decides is a function of the name of its
 * target, of the bytes of the run's class path as the reader read them, and of the pinned JDK; never of the lifter's depth, of what
 * its JIT has compiled, of the run's other checks or their order, of the host's memory or speed, or of the options of the tool's
 * JVM; and no link verifies a class whose verification the JVMS leaves to the JVM (major version 50).
 *
 * <p>Three readings of each check, side by side:
 * <ul>
 *   <li><b>design</b>: G0 to G7 as written, read by this file ({@link Linker}): Link(T) in a fresh loader per link whose parent is
 *       the platform loader (G1), memoized by T; the loader answers a name from the name, the class path and the image, supertypes
 *       first from a post-order work list, a cycle a ClassCircularityError, a name the image has the platform loader's (G2, the
 *       image read as World.jdkClass reads it); each link at the base of a fresh thread of 8 MiB (G3); W, the sum of P over the
 *       classes the loader defines, at most W_L = 65,536 (G4); the outcome by kind (G5: a LinkageError or T's own
 *       ClassNotFoundException with no VirtualMachineError in the chain is "not linked", everything else the tool's); no link over a
 *       class of major 50 (G6, decided first); G0's measurement (L12's two checks, by this file's own canary since step 1a4, and
 *       L38.4's closed list over the JVM's input arguments). L12 links the class and fails when the image has C's name. G7's loop is modelled by {@link #loopResolve}.
 *   <li><b>main</b>: the product's achates.lift.JvmVerifier (require for L12, loadable for L31 and L32), World and Lifter, by
 *       reflection, as main runs them today (one scratch loader per run, nested definitions, on the caller's thread).
 *   <li><b>JVM</b>: a plain loader (a class defined when the JVM asks for it) on a thread of 64 MiB, and for the names of G2 a
 *       child JVM whose application loader holds the class path ({@link Run}): what the pinned JVM says of the class.
 * </ul>
 *
 * <p>Usage: {@code Probe1f1} (the gate part), {@code --modes <tag>} (the chains in an -Xint or -Xbatch JVM), {@code --g0 <tag>
 * <dir>} (G0 under one form of the tool JVM's options), {@code --g5} (overflows landed inside a check), {@code --deep}, {@code
 * --margin}, {@code --crash}, {@code --world-one} (the larger measurements).
 */
public final class Probe1f1 {
  static final long W_L = 65_536;
  static final long FRESH = 8L << 20;
  static final long BIG = 64L << 20;
  static final long CLI = 1L << 20;
  static final String PKG = "review/f1/";

  public static void main(String[] args) throws Exception {
    String mode = args.length == 0 ? "" : args[0];
    switch (mode) {
      case "--modes" -> modes(args[1]);
      case "--g0" -> g0(args[1], Path.of(args[2]));
      case "--write-opt" -> writeOpt(Path.of(args[1]));
      case "--deep" -> deep();
      case "--g5" -> g5();
      case "--world" -> worldLimits(Integer.parseInt(args[1]));
      case "--world-one" -> worldOne(Integer.parseInt(args[1]), Integer.parseInt(args[2]));
      case "--crash" -> crash(Integer.parseInt(args[1]), Integer.parseInt(args[2]));
      case "--margin" -> margin(args[1], Integer.parseInt(args[2]), Integer.parseInt(args[3]));
      case "--cost" -> cost(Integer.parseInt(args[1]), Integer.parseInt(args[2]));
      case "--vlog" -> vlog();
      case "--g6" -> {
        g6();
        g6r3();
      }
      default -> gate();
    }
  }

  // =============================================================================================================================
  // The gate part
  // =============================================================================================================================

  static void gate() throws Exception {
    System.out.println("== M5-T1-f1 step 0, round 2 (" + vm() + "); G0: " + G0.line());
    orders();
    descriptors();
    names();
    g6();
    g6r3();
    bound();
    cycles();
    kinds();
    g7();
    f2();
    carry();
  }

  // ---- G1: Link(T) is a function of T; a run in every order; the memo ---------------------------------------------------------

  record M(String id, List<String> news) {}

  /**
   * Round 1's F1 shapes, re-sized under W_L: each target links alone (a chain of 360 classes has W = 65,340), and under M5-S2's one
   * loader per lifted class (the contrast, printed beside) a second one in the same loader would pass W_L. The design's verdicts
   * are read in every order and subset of the methods, with the memo (one Linker for the run) and without it (a Linker per check).
   */
  static void orders() throws Exception {
    System.out.println("== G1: a run in every order and subset, with and without the memo; the contrast is M5-S2's loader per lifted class with W");
    Map<String, byte[]> idx = new LinkedHashMap<>();
    String x1 = superChain(idx, "a", 359, "X1");
    String x2 = superChain(idx, "b", 359, "X2");
    idx.put(PKG + "Two", runner(PKG + "Two", "java/lang/Object", Map.of("a", List.of(x1), "b", List.of(x2))));
    String x3 = superChain(idx, "s", 179, "X3");
    String x4 = superChainOn(idx, "t", 180, PKG + "s/C178", "X4");
    idx.put(PKG + "Share", runner(PKG + "Share", "java/lang/Object", Map.of("a", List.of(x3), "b", List.of(x4))));
    String tallSuper = superChain(idx, "u", 300, null);
    String x5 = superChain(idx, "v", 299, "X5");
    idx.put(PKG + "Tall", runner(PKG + "Tall", tallSuper, Map.of("a", List.of(), "b", List.of(x5))));
    Paths paths = new Paths(idx);
    for (String t : List.of(x1, x2, x3, x4, x5, PKG + "Tall")) {
      System.out.println(simple(t) + ": W of its link " + wOf(idx, paths, t) + "; design: " + new Linker(idx).link(t) + "; JVM: " + jvm(idx, t, null));
    }
    for (String cls : List.of("Two", "Share", "Tall")) {
      String c = PKG + cls;
      Map<String, M> ms = new TreeMap<>();
      for (String m : List.of("a", "b")) {
        ms.put(m, new M(cls + "#" + m + "()V", news(idx.get(c), m)));
      }
      List<List<String>> runs = List.of(List.of("a"), List.of("b"), List.of("a", "b"), List.of("b", "a"));
      Map<String, Set<String>> verdicts = new TreeMap<>();
      Linker memo = new Linker(idx);
      for (List<String> run : runs) {
        List<M> order = new ArrayList<>();
        for (String m : run) {
          order.add(ms.get(m));
        }
        for (Map<String, String> v : List.of(designRun(memo, c, order), designRun(new Linker(idx), c, order))) {
          v.forEach((m, verdict) -> verdicts.computeIfAbsent(m, k -> new TreeSet<>()).add(verdict));
        }
        if (run.size() == 2 && run.get(0).equals("a")) {
          System.out.println(cls + " run {a, b} under M5-S2's loader per lifted class with W (the contrast): " + classRun(idx, paths, c, order));
          System.out.println(cls + " run {b} under the contrast: " + classRun(idx, paths, c, List.of(ms.get("b"))));
        }
      }
      StringBuilder sb = new StringBuilder();
      boolean same = true;
      for (Map.Entry<String, Set<String>> e : verdicts.entrySet()) {
        same &= e.getValue().size() == 1;
        sb.append(sb.length() == 0 ? "" : "; ").append(e.getKey()).append(' ').append(e.getValue().size() == 1 ? e.getValue().iterator().next() : e.getValue().toString());
      }
      System.out.println(cls + " in every order and subset ({a}, {b}, {a, b}, {b, a}), with and without the memo: "
          + (same ? "one verdict per method: " : "VERDICTS DIFFER: ") + sb + "; the memo made " + memo.links + " links for " + memo.asks + " asks");
    }
  }

  /** The run under the design: the lifter's order (a method's L31 targets, then L12 of C), each Link(T) through the Linker. */
  static Map<String, String> designRun(Linker linker, String c, List<M> ms) {
    Map<String, String> out = new LinkedHashMap<>();
    for (M m : ms) {
      List<String> reasons = new ArrayList<>();
      for (String t : m.news()) {
        Out o = linker.link(t);
        if (o.kind().equals("tool")) {
          out.put(m.id(), "a failure of the tool (L31: " + o.text() + "), the run stops");
          return out;
        }
        if (!o.kind().equals("links")) {
          reasons.add("UNSUPPORTED_INSN:new (" + simple(t) + ": " + o.text() + ")");
        }
      }
      if (!reasons.isEmpty()) {
        out.put(m.id(), "refused " + String.join(", ", reasons));
        continue;
      }
      Out o = linker.l12(c);
      if (!o.kind().equals("links")) {
        out.put(m.id(), "a failure of the tool (L12: " + o.text() + "), the run stops");
        return out;
      }
      out.put(m.id(), "lifted");
    }
    return out;
  }

  /** The contrast: M5-S2's G1 (one loader for all of C's checks) with G4's W in place of N_L. */
  static String classRun(Map<String, byte[]> idx, Paths paths, String c, List<M> ms) {
    Loader shared = new Loader(idx, paths);
    List<String> out = new ArrayList<>();
    for (M m : ms) {
      List<String> reasons = new ArrayList<>();
      for (String t : m.news()) {
        Out o = onFresh(FRESH, () -> linkClass(shared, binary(t)));
        if (!o.kind().equals("links")) {
          reasons.add("UNSUPPORTED_INSN:new (" + simple(t) + ": " + o.text() + ")");
        }
      }
      if (!reasons.isEmpty()) {
        out.add(m.id() + " refused " + String.join(", ", reasons));
        continue;
      }
      Out o = onFresh(FRESH, () -> linkClass(shared, binary(c)));
      if (!o.kind().equals("links")) {
        out.add(m.id() + ": a failure of the tool (L12: " + o.text() + "), the run stops");
        break;
      }
      out.add(m.id() + " lifted");
    }
    return String.join("; ", out);
  }

  // ---- G1: L12 links the class, not the method ---------------------------------------------------------------------------------

  /**
   * Desc has four static methods whose descriptors name: X (a class of the class path), Missing (on no class path), SubFinal (extends
   * a final class: HotSpot cannot load it) and BadV (loads, does not verify). On main L12 resolves the method and loads the
   * descriptor's classes, so its outcome is per method; the design's Link(Desc) is one outcome for the class. The JVM: Call.c2()
   * calls Desc.m2(null) and returns 1 without loading Missing (an execution the lift of m2 describes).
   */
  static void descriptors() throws Exception {
    System.out.println("== G1: L12 links the class, not the method: Desc's methods name X, Missing, SubFinal (extends a final class) and BadV (does not verify)");
    Map<String, byte[]> idx = new LinkedHashMap<>();
    idx.put(PKG + "X", type(65, PKG + "X", "java/lang/Object", List.of(), false, true));
    idx.put(PKG + "Fin", type(65, PKG + "Fin", "java/lang/Object", List.of(), false, true));
    idx.put(PKG + "SubFinal", type(65, PKG + "SubFinal", PKG + "Fin", List.of(), false, true));
    idx.put(PKG + "Fin", withFinal(PKG + "Fin"));
    idx.put(PKG + "BadV", badClass(PKG + "BadV"));
    Map<String, String> ms = new LinkedHashMap<>();
    ms.put("m1", "(L" + PKG + "X;)I");
    ms.put("m2", "(L" + PKG + "Missing;)I");
    ms.put("m3", "(L" + PKG + "SubFinal;)I");
    ms.put("m4", "(L" + PKG + "BadV;)I");
    idx.put(PKG + "Desc", methods(PKG + "Desc", ms));
    idx.put(PKG + "Call", caller(PKG + "Call", PKG + "Desc", ms));
    Linker linker = new Linker(idx);
    Out d = linker.l12(PKG + "Desc");
    System.out.println("Desc as C (L12): design: " + d + " (one Link(Desc), the same for m1 to m4; the loader defined " + linker.lastDefined() + ")");
    for (Map.Entry<String, String> e : ms.entrySet()) {
      System.out.println("Desc#" + e.getKey() + e.getValue() + ": main's L12 (the class row, then require): "
          + mainRequire(idx, Set.of(PKG + "Desc"), PKG + "Desc", new String[] {e.getKey(), e.getValue()}, FRESH, 0)
          + "; JVM: Call.c" + e.getKey().substring(1) + "() = Desc." + e.getKey() + "(null): " + run(idx, PKG + "Call", "c" + e.getKey().substring(1)));
    }
    for (String t : List.of("SubFinal", "BadV", "Missing")) {
      System.out.println(t + " as a target (L31, L32): design: " + linker.link(PKG + t) + "; JVM: " + jvm(idx, PKG + t, null));
    }
  }

  // ---- G2: the loader answers a name from the name, the class path and the image --------------------------------------------

  /**
   * Names on the class path that the image has (World's reading: a jrt resource of the system class loader), in a platform module
   * (javax.xml.parsers.FactoryConfigurationError) and in a module of the application loader (com.sun.tools.javac.Main), with bytes
   * that do not verify; a name of a module that is not in the boot layer (jdk.incubator.vector.IntVector: not the image's reading, so
   * the class path's); a name in a package that a module owns (javax.xml.parsers.Mine); and a java/ name (java.lang.Mine2). The
   * program's JVM is a child whose application loader holds the class path ({@link Run}).
   */
  static void names() throws Exception {
    System.out.println("== G2: names the image has, names in a module's package, java/ names: the design, main and the program's JVM (a child JVM, -cp)");
    Map<String, byte[]> idx = new LinkedHashMap<>();
    String fce = "javax/xml/parsers/FactoryConfigurationError";
    String jmain = "com/sun/tools/javac/Main";
    String vec = "jdk/incubator/vector/IntVector";
    String mine = "javax/xml/parsers/Mine";
    String mine2 = "java/lang/Mine2";
    idx.put(fce, badClass(fce));
    idx.put(jmain, badClass(jmain));
    idx.put(vec, subject(65, vec, "java/lang/Object", List.of(), true));
    idx.put(mine, subject(65, mine, "java/lang/Object", List.of(), true));
    idx.put(mine2, subject(65, mine2, "java/lang/Object", List.of(), true));
    Map<String, List<String>> uses = new LinkedHashMap<>();
    uses.put("a", List.of(fce));
    uses.put("b", List.of(jmain));
    uses.put("c", List.of(vec));
    uses.put("d", List.of(mine));
    uses.put("e", List.of(mine2));
    idx.put(PKG + "Use2", users(PKG + "Use2", uses));
    Map<String, String> child = child(idx, List.of("review.f1.Use2#a", "review.f1.Use2#b", "review.f1.Use2#c", "review.f1.Use2#d", "review.f1.Use2#e"));
    String[] l12 = {"m", "()I"};
    int i = 0;
    for (String n : List.of(fce, jmain, vec, mine, mine2)) {
      String key = "review.f1.Use2#" + "abcde".charAt(i++);
      Linker linker = new Linker(idx);
      Out t = linker.link(n);
      String defined = linker.lastDefined();
      Out c = linker.l12(n);
      System.out.println(n + " (the image has the name: " + (imageHas(n) ? "yes" : "no") + "): design: as a target (L31, L32) " + t
          + ", the loader defined " + defined + "; as C (L12) " + c + "; main: L31 " + mainLoadable(idx, Set.of(), n, FRESH, 0)
          + ", L12 " + mainRequire(idx, Set.of(n), n, l12, FRESH, 0) + "; the program's JVM, new " + simple(n) + "(): " + child.get(key));
    }
  }

  // ---- G6: no link verifies a class of major 50 ------------------------------------------------------------------------------

  static void g6() throws Exception {
    System.out.println("== G6: version 50 as C, as C's superclass and superinterface, as a target of L31/L32 and its superclass,"
        + " and loaded only for an assignability check");
    Map<String, byte[]> idx = new LinkedHashMap<>();
    for (String c : List.of("FmP", "FmQ")) {
      idx.put(PKG + c, type(49, PKG + c, "java/lang/Object", List.of(), false, false));
    }
    idx.put(PKG + "Fm50", failMerge(PKG + "Fm50", 50, false));
    idx.put(PKG + "Fm50F", failMerge(PKG + "Fm50F", 50, true));
    idx.put(PKG + "Fm51", failMerge(PKG + "Fm51", 51, false));
    idx.put(PKG + "Fm50W", wrongFrame(PKG + "Fm50W", 50));
    idx.put(PKG + "Fm50W1", wrongFrame(PKG + "Fm50W1", 1 << 16 | 50));
    idx.put(PKG + "Fm51W", wrongFrame(PKG + "Fm51W", 51));
    idx.put(PKG + "Fm50I", noFrameInterface(PKG + "Fm50I", 50));
    idx.put(PKG + "Fm51I", noFrameInterface(PKG + "Fm51I", 51));
    idx.put(PKG + "SupW", subject(65, PKG + "SupW", PKG + "Fm50W", List.of(), false));
    idx.put(PKG + "SupW1", subject(65, PKG + "SupW1", PKG + "Fm50W1", List.of(), false));
    idx.put(PKG + "Sup50", subject(65, PKG + "Sup50", PKG + "Fm50", List.of(), false));
    idx.put(PKG + "Ifc50", subject(65, PKG + "Ifc50", "java/lang/Object", List.of(PKG + "Fm50I"), false));
    idx.put(PKG + "Ifc51", subject(65, PKG + "Ifc51", "java/lang/Object", List.of(PKG + "Fm51I"), false));
    idx.put(PKG + "Far50", subject(65, PKG + "Far50", PKG + "Sup50", List.of(), false));
    idx.put(PKG + "Sub50", subject(65, PKG + "Sub50", PKG + "Fm50", List.of(), false));
    idx.put(PKG + "Asg50", assign(PKG + "Asg50", PKG + "Sub50", PKG + "Fm50"));
    String[] l12 = {"m", "()I"};
    String[] fm = {"f", "()I"};
    for (String c : List.of("Fm50", "Fm50F", "Fm50W", "Fm50W1", "Fm51", "Fm51W")) {
      g6Line(idx, c + " as C (L12)", PKG + c, fm);
    }
    for (String c : List.of("SupW", "SupW1", "Sup50", "Far50", "Ifc50", "Ifc51")) {
      g6Line(idx, c + " (" + supers(idx, PKG + c) + ") as C (L12)", PKG + c, l12);
    }
    for (String c : List.of("Fm50", "Fm50W1", "Fm51", "SupW", "Far50", "Ifc50")) {
      g6Line(idx, c + " as the target of new or of a field (L31, L32)", PKG + c, null);
    }
    Linker linker = new Linker(idx);
    Out o = linker.l12(PKG + "Asg50");
    System.out.println("Asg50 as C (L12), g(Sub50) returns an Fm50: design: " + o + "; the link's loader defined " + linker.lastDefined());
    Plain p = new Plain(idx);
    System.out.println("Asg50: JVM: " + jvmWith(p, PKG + "Asg50", new String[] {"g", "(L" + PKG + "Sub50;)L" + PKG + "Fm50;"})
        + "; the JVM's loader defined " + p.definedNames());
  }

  static void g6Line(Map<String, byte[]> idx, String what, String target, String[] l12) throws Exception {
    Linker linker = new Linker(idx);
    Out o = l12 != null ? linker.l12(target) : linker.link(target);
    String main = l12 != null ? mainRequire(idx, Set.of(target), target, l12, FRESH, 0)
        : mainLoadable(idx, Set.of(), target, FRESH, 0);
    System.out.println(what + ": design: " + rule(o, l12 != null) + "; main: " + main + "; JVM: " + jvm(idx, target, l12));
  }

  /** What L12 (step 1's class row) or L31 and L32 write for Link(T)'s outcome when it is the JVM's choice (G6, the table's new column). */
  static String rule(Out o, boolean l12) {
    if (!o.kind().equals("choice")) {
      return o.toString();
    }
    return l12 ? "refused VERIFIER_CHOICE, no at, by step 1's class row (" + o.text() + "); L12's own link is not asked"
        : "VERIFIER_CHOICE at the instruction (" + o.text() + ")";
  }

  static String supers(Map<String, byte[]> idx, String c) {
    List<String> out = new ArrayList<>();
    for (String s : closure(idx, c)) {
      if (!s.equals(c)) {
        out.add(simple(s) + " " + version(idx.get(s)));
      }
    }
    return "supertypes " + String.join(", ", out);
  }

  // ---- G6 as the person's code changed it (round 3): V(T) against HotSpot, the order, the rows ------------------------------

  /** The classes of major 50 in V(T), as G6 words it: T and the supertypes that G2 would define, by a loop with a seen set. */
  static List<String> fifty(Map<String, byte[]> idx, String t) {
    List<String> out = new ArrayList<>();
    for (String s : closure(idx, t)) {
      if (major(idx.get(s)) == 50) {
        out.add(simple(s) + " " + version(idx.get(s)));
      }
    }
    return out;
  }

  static final String VP = PKG + "v/";

  record VShape(String name, String target, String what) {}

  /**
   * Round 3's shapes for V(T), each in a package of its own (so that HotSpot's log names the shape): T's own version, a class at 50
   * among T's supertypes in each place JVMS 5.4 links one, classes at 50 that the verifier only loads or that T only names, names
   * that G2 does not define, and the order (a class at 50 in V(T) beside each other answer of the same link).
   */
  static List<VShape> vShapes(Map<String, byte[]> idx) {
    List<VShape> s = new ArrayList<>();
    for (Object[] v : new Object[][] {{"T50.0", 50}, {"T50.1", 1 << 16 | 50}, {"T50.65535", 0xFFFF << 16 | 50}, {"T49", 49}, {"T51", 51}}) {
      String n = (String) v[0];
      String t = VP + n.replace('.', '_') + "/T";
      idx.put(t, frameClass(t, (Integer) v[1], "java/lang/Object", List.of(), true, false));
      s.add(new VShape(n, t, "T at " + version(idx.get(t)) + ", a frame that type checking rejects"));
    }
    String ok = VP + "T50ok/T";
    idx.put(ok, subject(50, ok, "java/lang/Object", List.of(), true));
    s.add(new VShape("T50ok", ok, "T at 50.0 that type checking accepts"));
    String sup = VP + "Super50/";
    idx.put(sup + "S", frameClass(sup + "S", 50, "java/lang/Object", List.of(), true, false));
    idx.put(sup + "T", subject(65, sup + "T", sup + "S", List.of(), true));
    s.add(new VShape("Super50", sup + "T", "T at 65, its superclass S at 50"));
    String far = VP + "Far50/";
    idx.put(far + "S2", frameClass(far + "S2", 50, "java/lang/Object", List.of(), true, false));
    idx.put(far + "S1", subject(65, far + "S1", far + "S2", List.of(), true));
    idx.put(far + "T", subject(65, far + "T", far + "S1", List.of(), true));
    s.add(new VShape("Far50", far + "T", "T, S1 at 65, S1's superclass S2 at 50"));
    String ifc = VP + "Ifc50/";
    idx.put(ifc + "I", noFrameInterface(ifc + "I", 50));
    idx.put(ifc + "T", subject(65, ifc + "T", "java/lang/Object", List.of(ifc + "I"), true));
    s.add(new VShape("Ifc50", ifc + "T", "T at 65 implements I at 50"));
    String ii = VP + "IfcIfc50/";
    idx.put(ii + "I", noFrameInterface(ii + "I", 50));
    idx.put(ii + "J", type(65, ii + "J", "java/lang/Object", List.of(ii + "I"), true, false));
    idx.put(ii + "T", subject(65, ii + "T", "java/lang/Object", List.of(ii + "J"), true));
    s.add(new VShape("IfcIfc50", ii + "T", "T implements J at 65, J extends I at 50 (an interface's superinterface)"));
    String si = VP + "SuperIfc50/";
    idx.put(si + "I", noFrameInterface(si + "I", 50));
    idx.put(si + "S", subject(65, si + "S", "java/lang/Object", List.of(si + "I"), true));
    idx.put(si + "T", subject(65, si + "T", si + "S", List.of(), true));
    s.add(new VShape("SuperIfc50", si + "T", "T extends S at 65, S implements I at 50 (the superclass's superinterface)"));
    String dia = VP + "Diamond50/";
    idx.put(dia + "I", noFrameInterface(dia + "I", 50));
    idx.put(dia + "A", type(65, dia + "A", "java/lang/Object", List.of(dia + "I"), true, false));
    idx.put(dia + "B", type(65, dia + "B", "java/lang/Object", List.of(dia + "I"), true, false));
    idx.put(dia + "T", subject(65, dia + "T", "java/lang/Object", List.of(dia + "A", dia + "B"), true));
    s.add(new VShape("Diamond50", dia + "T", "T implements A and B at 65, both extend I at 50"));
    String asg = VP + "Asg50/";
    idx.put(asg + "F", frameClass(asg + "F", 50, "java/lang/Object", List.of(), true, false));
    idx.put(asg + "Sub", subject(65, asg + "Sub", asg + "F", List.of(), true));
    idx.put(asg + "T", assign(asg + "T", asg + "Sub", asg + "F"));
    s.add(new VShape("Asg50", asg + "T", "T's g(Sub) returns an F: the verifier loads Sub at 65 and its superclass F at 50"));
    String cat = VP + "Catch50/";
    idx.put(cat + "X", type(50, cat + "X", "java/lang/Exception", List.of(), false, true));
    idx.put(cat + "T", catcher(cat + "T", cat + "X"));
    s.add(new VShape("Catch50", cat + "T", "T's handler catches X at 50 (the verifier loads X to check it is a Throwable)"));
    String nam = VP + "Named50/";
    idx.put(nam + "X", frameClass(nam + "X", 50, "java/lang/Object", List.of(), true, true));
    idx.put(nam + "T", namer(nam + "T", nam + "X"));
    s.add(new VShape("Named50", nam + "T", "T names X at 50 in a field, a descriptor, a new, an invokestatic, a getfield and a checkcast"));
    String img = VP + "Image50/";
    idx.put("javax/xml/parsers/FactoryConfigurationError", frameClass("javax/xml/parsers/FactoryConfigurationError", 50, "java/lang/Error", List.of(), true, false));
    idx.put(img + "T", subject(65, img + "T", "javax/xml/parsers/FactoryConfigurationError", List.of(), true));
    s.add(new VShape("Image50", img + "T", "T extends javax/xml/parsers/FactoryConfigurationError, which the image has and the class path has at 50"));
    String jv = VP + "Java50/";
    idx.put("java/lang/Mine50", frameClass("java/lang/Mine50", 50, "java/lang/Object", List.of(), true, false));
    idx.put(jv + "T", subject(65, jv + "T", "java/lang/Mine50", List.of(), true));
    s.add(new VShape("Java50", jv + "T", "T extends java/lang/Mine50, which the class path has at 50"));
    // The order: a class at 50 in V(T) beside each other answer of the same link.
    String om = VP + "OrdMissing/";
    idx.put(om + "I", noFrameInterface(om + "I", 50));
    idx.put(om + "T", subject(65, om + "T", om + "Missing", List.of(om + "I"), true));
    s.add(new VShape("OrdMissing", om + "T", "T extends Missing, which no class path has, and implements I at 50"));
    String oc = VP + "OrdCycle/";
    idx.put(oc + "I", noFrameInterface(oc + "I", 50));
    idx.put(oc + "A", subject(65, oc + "A", oc + "B", List.of(), true));
    idx.put(oc + "B", subject(65, oc + "B", oc + "A", List.of(), true));
    idx.put(oc + "T", subject(65, oc + "T", oc + "A", List.of(oc + "I"), true));
    s.add(new VShape("OrdCycle", oc + "T", "T extends A, A and B extend each other, T implements I at 50"));
    String ow = VP + "OrdWide/";
    idx.put(ow + "I", noFrameInterface(ow + "I", 50));
    String prev = "java/lang/Object";
    for (int k = 0; k < 360; k++) {
      String c = ow + "C" + k;
      idx.put(c, type(65, c, prev, List.of(), false, true));
      prev = c;
    }
    idx.put(ow + "T", subject(65, ow + "T", prev, List.of(ow + "I"), true));
    s.add(new VShape("OrdWide", ow + "T", "T over a chain of 360 classes implements I at 50 (W past W_L)"));
    String ob = VP + "OrdBad/";
    idx.put(ob + "I", noFrameInterface(ob + "I", 50));
    idx.put(ob + "T", frameClass(ob + "T", 65, "java/lang/Object", List.of(ob + "I"), true, false));
    s.add(new VShape("OrdBad", ob + "T", "T at 65 does not verify and implements I at 50"));
    String ob5 = VP + "OrdBad50/";
    idx.put(ob5 + "T", frameClass(ob5 + "T", 50, "java/lang/Object", List.of(), false, false));
    s.add(new VShape("OrdBad50", ob5 + "T", "T at 50 that neither verifier accepts"));
    return s;
  }

  /**
   * A class with a constructor and {@code h(I)I}; {@code wrong}: h joins with a frame that says local 0 is a float (type checking
   * rejects it, inference accepts it, M5-T1a's Fm50W); otherwise h returns an int as an Object, which neither verifier accepts.
   * {@code g}: an instance method g()I that returns 1.
   */
  static byte[] frameClass(String name, int version, String sup, List<String> ifaces, boolean wrong, boolean field) {
    ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_MAXS);
    cw.visit(version, ACC_PUBLIC | ACC_SUPER, name, null, sup, ifaces.toArray(new String[0]));
    if (field) {
      cw.visitField(ACC_PUBLIC, "f", "I", null, null).visitEnd();
    }
    ctor(cw, sup);
    MethodVisitor mv = cw.visitMethod(ACC_PUBLIC | ACC_STATIC, "h", wrong ? "(I)I" : "()Ljava/lang/Object;", null, null);
    mv.visitCode();
    if (wrong) {
      Label join = new Label();
      mv.visitVarInsn(ILOAD, 0);
      mv.visitJumpInsn(IFEQ, join);
      mv.visitInsn(ICONST_1);
      mv.visitInsn(IRETURN);
      mv.visitLabel(join);
      mv.visitFrame(F_NEW, 1, new Object[] {FLOAT}, 0, new Object[0]);
      mv.visitInsn(ICONST_2);
      mv.visitInsn(IRETURN);
    } else {
      mv.visitInsn(ICONST_1);
      mv.visitInsn(ARETURN);
    }
    mv.visitMaxs(0, 0);
    mv.visitEnd();
    reader1(cw);
    cw.visitEnd();
    return cw.toByteArray();
  }

  /** {@code static int h() { try { return 1; } catch (X e) { return 2; } }}. */
  static byte[] catcher(String name, String x) {
    ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_MAXS);
    cw.visit(65, ACC_PUBLIC | ACC_SUPER, name, null, "java/lang/Object", null);
    MethodVisitor mv = cw.visitMethod(ACC_PUBLIC | ACC_STATIC, "h", "()I", null, null);
    mv.visitCode();
    Label from = new Label();
    Label to = new Label();
    Label handler = new Label();
    mv.visitTryCatchBlock(from, to, handler, x);
    mv.visitLabel(from);
    mv.visitInsn(ICONST_1);
    mv.visitLabel(to);
    mv.visitInsn(IRETURN);
    mv.visitLabel(handler);
    mv.visitFrame(F_NEW, 0, new Object[0], 1, new Object[] {x});
    mv.visitInsn(POP);
    mv.visitInsn(ICONST_2);
    mv.visitInsn(IRETURN);
    mv.visitMaxs(0, 0);
    mv.visitEnd();
    reader1(cw);
    cw.visitEnd();
    return cw.toByteArray();
  }

  /** A class that names X in a field, a parameter, a new (returned as an Object), an invokestatic, a getfield and a checkcast. */
  static byte[] namer(String name, String x) {
    ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_MAXS);
    cw.visit(65, ACC_PUBLIC | ACC_SUPER, name, null, "java/lang/Object", null);
    cw.visitField(ACC_PUBLIC | ACC_STATIC, "x", "L" + x + ";", null, null).visitEnd();
    MethodVisitor mv = cw.visitMethod(ACC_PUBLIC | ACC_STATIC, "n", "(L" + x + ";)Ljava/lang/Object;", null, null);
    mv.visitCode();
    mv.visitVarInsn(ALOAD, 0);
    mv.visitFieldInsn(GETFIELD, x, "f", "I");
    mv.visitInsn(POP);
    mv.visitMethodInsn(INVOKESTATIC, x, "f", "()I", false);
    mv.visitInsn(POP);
    mv.visitVarInsn(ALOAD, 0);
    mv.visitTypeInsn(CHECKCAST, x);
    mv.visitInsn(POP);
    mv.visitTypeInsn(NEW, x);
    mv.visitInsn(DUP);
    mv.visitMethodInsn(INVOKESPECIAL, x, "<init>", "()V", false);
    mv.visitInsn(ARETURN);
    mv.visitMaxs(0, 0);
    mv.visitEnd();
    reader1(cw);
    cw.visitEnd();
    return cw.toByteArray();
  }

  /**
   * The child JVM of round 3 (-Xlog:class+init=info): each shape's T linked by linkClass's form in a plain loader of its own (the
   * JVM's view: a class defined when the JVM asks for it), on a thread of 64 MiB. HotSpot's log lines name each class it verifies.
   */
  static void vlog() {
    Map<String, byte[]> idx = new LinkedHashMap<>();
    for (VShape v : vShapes(idx)) {
      Out o = onFresh(BIG, () -> linkClass(new Plain(idx), binary(v.target())));
      System.out.println("RESULT " + v.name() + " " + (o.kind().equals("links") ? "links" : o.under()));
    }
  }

  static void g6r3() throws Exception {
    System.out.println("== G6 as the person's code changed it (round 3): V(T) against the classes HotSpot verifies when it links T"
        + " (a child JVM, -Xlog:class+init=info), the JVM's choice decided first");
    Map<String, byte[]> idx = new LinkedHashMap<>();
    List<VShape> shapes = vShapes(idx);
    List<String> cmd = List.of(Path.of(System.getProperty("java.home"), "bin", "java").toString(), "-XX:ActiveProcessorCount=1",
        "-XX:+UseSerialGC", "-XX:-UsePerfData", "-Xlog:class+init=info:stdout:none", "-cp", System.getProperty("java.class.path"),
        Probe1f1.class.getName(), "--vlog");
    Process pr = new ProcessBuilder(cmd).redirectError(ProcessBuilder.Redirect.DISCARD).start();
    String out = new String(pr.getInputStream().readAllBytes(), StandardCharsets.UTF_8);
    pr.waitFor();
    Map<String, String> result = new HashMap<>();
    Map<String, Set<String>> verified = new HashMap<>();
    Map<String, Set<String>> failover = new HashMap<>();
    String vp = binary(VP);
    for (String line : out.split("\n")) {
      if (line.startsWith("RESULT ")) {
        String[] w = line.split(" ", 3);
        result.put(w[1], w[2]);
        continue;
      }
      for (String key : List.of("Start class verification for: ", "Fail over class verification to old verifier for: ")) {
        int i = line.indexOf(key);
        if (i < 0) {
          continue;
        }
        String cls = line.substring(i + key.length()).trim();
        String shape;
        String simple;
        if (cls.startsWith(vp)) {
          String rest = cls.substring(vp.length());
          shape = rest.substring(0, rest.indexOf('.'));
          simple = rest.substring(rest.indexOf('.') + 1);
        } else {
          shape = "elsewhere";
          simple = cls;
        }
        (key.startsWith("Start") ? verified : failover).computeIfAbsent(shape, k -> new TreeSet<>()).add(simple);
      }
    }
    for (VShape v : shapes) {
      String dir = v.target().substring(VP.length(), v.target().lastIndexOf('/'));
      Set<String> inV = new TreeSet<>();
      for (String c : closure(idx, v.target())) {
        inV.add(c.substring(c.lastIndexOf('/') + 1) + " " + version(idx.get(c)));
      }
      Set<String> got = verified.getOrDefault(dir, Set.of());
      Set<String> vNames = new TreeSet<>();
      for (String c : closure(idx, v.target())) {
        vNames.add(c.substring(c.lastIndexOf('/') + 1));
      }
      String jvm = result.getOrDefault(v.name(), "no answer");
      String same = vNames.equals(got) ? "V(T) is what HotSpot verified"
          : "V(T) is not what HotSpot verified" + (jvm.equals("links") ? "" : " (the link ended with " + jvm + " first)");
      String shown = inV.size() <= 6 ? inV.toString() : inV.size() + " classes, at 50: " + fifty(idx, v.target());
      System.out.println("V(T) for " + v.name() + " (" + v.what() + "): V(T) = " + shown + "; design: " + new Linker(idx).link(v.target())
          + "; HotSpot: " + jvm + ", verified " + (got.size() <= 6 ? got.toString() : got.size() + " classes") + ", failed over "
          + failover.getOrDefault(dir, Set.of()) + "; " + same);
    }
    rows3();
  }

  // ---- Round 3: step 1's class row, L31, L32 and D4, on programs that the two JVM choices at 50 run differently ----------------

  static final String RP = PKG + "r/";

  record Prog(String name, String entry, List<String> entries, String what) {}

  /**
   * Programs whose entry {@code Use<k>#m()I} the pinned JVM and a JVM that does not fail over at 50.0 may run differently: each
   * instruction kind by which an activation can make the program's JVM link a class (a new, a field instruction, a static call, a
   * constructor, a virtual call, a read of a constant, a call through a cycle, a class initializer), with near-misses. X is a class
   * at 50 whose method h(I)I type checking rejects and inference accepts (M5-T1a's Fm50W).
   */
  static List<Prog> progs(Map<String, byte[]> idx) {
    List<Prog> ps = new ArrayList<>();
    String x = RP + "X";
    idx.put(x, xClass(x, 50));
    // 1. new X.
    String u1 = RP + "Use1";
    idx.put(u1, user(u1, mv -> {
      mv.visitTypeInsn(NEW, x);
      mv.visitInsn(DUP);
      mv.visitMethodInsn(INVOKESPECIAL, x, "<init>", "()V", false);
      mv.visitInsn(POP);
      mv.visitInsn(ICONST_1);
    }));
    ps.add(new Prog("new", u1, List.of(), "m() makes an X"));
    // 2. getfield on a parameter that m passes as null: no JVM links X for it.
    String u2 = RP + "Use2";
    idx.put(u2, user(u2, mv -> {
      mv.visitInsn(ACONST_NULL);
      mv.visitMethodInsn(INVOKESTATIC, u2, "g", "(L" + x + ";)I", false);
    }, cw -> {
      MethodVisitor g = cw.visitMethod(ACC_PUBLIC | ACC_STATIC, "g", "(L" + x + ";)I", null, null);
      g.visitCode();
      Label nul = new Label();
      g.visitVarInsn(ALOAD, 0);
      g.visitJumpInsn(IFNULL, nul);
      g.visitVarInsn(ALOAD, 0);
      g.visitFieldInsn(GETFIELD, x, "f", "I");
      g.visitInsn(IRETURN);
      g.visitLabel(nul);
      g.visitFrame(F_NEW, 1, new Object[] {x}, 0, new Object[0]);
      g.visitInsn(ICONST_0);
      g.visitInsn(IRETURN);
      g.visitMaxs(0, 0);
      g.visitEnd();
    }));
    ps.add(new Prog("getfield", u2, List.of(), "m() calls g(null), and g reads x.f when x is not null"));
    // 3. invokestatic of a method of X.
    String u3 = RP + "Use3";
    idx.put(u3, user(u3, mv -> mv.visitMethodInsn(INVOKESTATIC, x, "f", "()I", false)));
    ps.add(new Prog("static call", u3, List.of(), "m() calls X.f()"));
    // 4. a static call of a class at 65 whose superclass is X.
    String sub = RP + "Sub";
    idx.put(sub, xSub(sub, x, true));
    String u4 = RP + "Use4";
    idx.put(u4, user(u4, mv -> mv.visitMethodInsn(INVOKESTATIC, sub, "k", "()I", false)));
    ps.add(new Prog("subclass", u4, List.of(), "m() calls Sub.k(), Sub at 65 extends X"));
    // 5. invokestatic Sub2.f(): f is X's, inherited (L19 looks in the owner alone).
    String sub2 = RP + "Sub2";
    idx.put(sub2, xSub(sub2, x, false));
    String u5 = RP + "Use5";
    idx.put(u5, user(u5, mv -> mv.visitMethodInsn(INVOKESTATIC, sub2, "f", "()I", false)));
    ps.add(new Prog("inherited static", u5, List.of(), "m() calls Sub2.f(), declared by X"));
    // 6. a read of a constant of a D at 50 whose initializer is in L38.3's form and has no StackMapTable.
    String d = RP + "D";
    idx.put(d, constants(d, 50));
    String u6 = RP + "Use6";
    idx.put(u6, user(u6, mv -> {
      mv.visitFieldInsn(GETSTATIC, d, "T", "[I");
      mv.visitInsn(ICONST_0);
      mv.visitInsn(IALOAD);
    }));
    ps.add(new Prog("constant", u6, List.of(), "m() returns D.T[0], D at 50"));
    // 7. a virtual call that CHA resolves to X2's method: B abstract at 65, X2 at 50 its one concrete subclass.
    String b = RP + "B";
    idx.put(b, abstractB(b));
    String x2 = RP + "X2";
    idx.put(x2, xClassOn(x2, 50, b));
    String u7 = RP + "Use7";
    idx.put(u7, user(u7, mv -> {
      mv.visitTypeInsn(NEW, x2);
      mv.visitInsn(DUP);
      mv.visitMethodInsn(INVOKESPECIAL, x2, "<init>", "()V", false);
      mv.visitMethodInsn(INVOKESTATIC, u7, "v", "(L" + b + ";)I", false);
    }, cw -> {
      MethodVisitor v = cw.visitMethod(ACC_PUBLIC | ACC_STATIC, "v", "(L" + b + ";)I", null, null);
      v.visitCode();
      Label nul = new Label();
      v.visitVarInsn(ALOAD, 0);
      v.visitJumpInsn(IFNULL, nul);
      v.visitVarInsn(ALOAD, 0);
      v.visitMethodInsn(INVOKEVIRTUAL, b, "g", "()I", false);
      v.visitInsn(IRETURN);
      v.visitLabel(nul);
      v.visitFrame(F_NEW, 1, new Object[] {b}, 0, new Object[0]);
      v.visitInsn(ICONST_0);
      v.visitInsn(IRETURN);
      v.visitMaxs(0, 0);
      v.visitEnd();
    }));
    ps.add(new Prog("virtual", u7, List.of(), "m() makes an X2 and calls v(it), v calls b.g(); B abstract at 65, X2 at 50 its one concrete subclass"));
    // 8. a cycle of calls through X3 at 50.
    String x3 = RP + "X3";
    String u8 = RP + "Use8";
    idx.put(x3, cycleX(x3, u8));
    idx.put(u8, user(u8, mv -> {
      mv.visitInsn(ICONST_3);
      mv.visitMethodInsn(INVOKESTATIC, u8, "c", "(I)I", false);
    }, cw -> {
      MethodVisitor c = cw.visitMethod(ACC_PUBLIC | ACC_STATIC, "c", "(I)I", null, null);
      c.visitCode();
      c.visitVarInsn(ILOAD, 0);
      c.visitMethodInsn(INVOKESTATIC, x3, "r", "(I)I", false);
      c.visitInsn(IRETURN);
      c.visitMaxs(0, 0);
      c.visitEnd();
    }));
    ps.add(new Prog("cycle", u8, List.of(), "m() calls c(3), c calls X3.r, r calls c until 0"));
    // 9. a class initializer that makes an X: C at 65, its <clinit> runs new X; m() calls C.k().
    String c9 = RP + "C9";
    idx.put(c9, clinitNew(c9, x));
    String u9 = RP + "Use9";
    idx.put(u9, user(u9, mv -> mv.visitMethodInsn(INVOKESTATIC, c9, "k", "()I", false)));
    ps.add(new Prog("initializer", u9, List.of(), "m() calls C9.k(), C9's <clinit> makes an X"));
    // 10. a run that goes on: X#f and Use10#m in one run, Use10#m unrelated.
    String u10 = RP + "Use10";
    idx.put(u10, user(u10, mv -> mv.visitInsn(ICONST_1)));
    ps.add(new Prog("the run goes on", u10, List.of(binary(x) + "#f()I"), "the run's entries are X#f()I and Use10#m()I"));
    // 11. new of an abstract class at 50 (a row before the link).
    String a11 = RP + "Abs";
    idx.put(a11, abstractAt(a11, 50));
    String u11 = RP + "Use11";
    idx.put(u11, user(u11, mv -> {
      mv.visitTypeInsn(NEW, a11);
      mv.visitInsn(POP);
      mv.visitInsn(ICONST_1);
    }));
    ps.add(new Prog("new abstract", u11, List.of(), "m() runs new Abs, Abs abstract at 50"));
    // 12. new of K at 65 that implements J at 65, J extends I at 50 (an interface's superinterface).
    String i12 = RP + "I";
    idx.put(i12, noFrameInterface(i12, 50));
    String j12 = RP + "J";
    idx.put(j12, type(65, j12, "java/lang/Object", List.of(i12), true, false));
    String k12 = RP + "K";
    idx.put(k12, type(65, k12, "java/lang/Object", List.of(j12), false, true));
    String u12 = RP + "Use12";
    idx.put(u12, user(u12, mv -> {
      mv.visitTypeInsn(NEW, k12);
      mv.visitInsn(DUP);
      mv.visitMethodInsn(INVOKESPECIAL, k12, "<init>", "()V", false);
      mv.visitInsn(POP);
      mv.visitInsn(ICONST_1);
    }));
    ps.add(new Prog("interface's superinterface", u12, List.of(), "m() makes a K, K implements J, J extends I at 50"));
    // 13. near-misses: a class at 51 that verifies, and X's bytes at 49 (inference alone, as the JVMS says).
    String x51 = RP + "X51";
    idx.put(x51, subject(51, x51, "java/lang/Object", List.of(), true));
    String u13 = RP + "Use13";
    idx.put(u13, user(u13, mv -> mv.visitMethodInsn(INVOKESTATIC, x51, "m", "()I", false)));
    ps.add(new Prog("near-miss at 51", u13, List.of(), "m() calls X51.m(), X51 at 51.0"));
    String x49 = RP + "X49";
    idx.put(x49, xClass(x49, 49));
    String u14 = RP + "Use14";
    idx.put(u14, user(u14, mv -> {
      mv.visitTypeInsn(NEW, x49);
      mv.visitInsn(DUP);
      mv.visitMethodInsn(INVOKESPECIAL, x49, "<init>", "()V", false);
      mv.visitFieldInsn(GETFIELD, x49, "f", "I");
      mv.visitInsn(POP);
      mv.visitMethodInsn(INVOKESTATIC, x49, "f", "()I", false);
    }));
    ps.add(new Prog("near-miss at 49", u14, List.of(), "m() makes an X49, reads its f and calls X49.f(); X49 is X's bytes at 49.0"));
    return ps;
  }

  interface Body {
    void emit(MethodVisitor mv);
  }

  interface Extra {
    void add(ClassWriter cw);
  }

  static byte[] user(String name, Body body) {
    return user(name, body, cw -> { });
  }

  /** {@code public class name { public static int m() { body; return <int on the stack>; } extra }} at 65. */
  static byte[] user(String name, Body body, Extra extra) {
    ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_MAXS);
    cw.visit(65, ACC_PUBLIC | ACC_SUPER, name, null, "java/lang/Object", null);
    MethodVisitor mv = cw.visitMethod(ACC_PUBLIC | ACC_STATIC, "m", "()I", null, null);
    mv.visitCode();
    body.emit(mv);
    mv.visitInsn(IRETURN);
    mv.visitMaxs(0, 0);
    mv.visitEnd();
    extra.add(cw);
    cw.visitEnd();
    return cw.toByteArray();
  }

  /** X: a field f, a constructor, f()I, an instance g()I, and h(I)I whose frame type checking rejects (inference accepts it). */
  static byte[] xClass(String name, int version) {
    return xClassOn(name, version, "java/lang/Object");
  }

  static byte[] xClassOn(String name, int version, String sup) {
    return xBuild(name, version, sup, 0, cw -> { });
  }

  static byte[] xBuild(String name, int version, String sup, int access, Extra extra) {
    ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_MAXS);
    cw.visit(version, ACC_PUBLIC | ACC_SUPER | access, name, null, sup, null);
    cw.visitField(ACC_PUBLIC, "f", "I", null, null).visitEnd();
    ctor(cw, sup);
    MethodVisitor g = cw.visitMethod(ACC_PUBLIC, "g", "()I", null, null);
    g.visitCode();
    g.visitInsn(ICONST_1);
    g.visitInsn(IRETURN);
    g.visitMaxs(0, 0);
    g.visitEnd();
    MethodVisitor mv = cw.visitMethod(ACC_PUBLIC | ACC_STATIC, "h", "(I)I", null, null);
    mv.visitCode();
    Label join = new Label();
    mv.visitVarInsn(ILOAD, 0);
    mv.visitJumpInsn(IFEQ, join);
    mv.visitInsn(ICONST_1);
    mv.visitInsn(IRETURN);
    mv.visitLabel(join);
    mv.visitFrame(F_NEW, 1, new Object[] {FLOAT}, 0, new Object[0]);
    mv.visitInsn(ICONST_2);
    mv.visitInsn(IRETURN);
    mv.visitMaxs(0, 0);
    mv.visitEnd();
    reader1(cw);
    extra.add(cw);
    cw.visitEnd();
    return cw.toByteArray();
  }

  static byte[] abstractAt(String name, int version) {
    return xBuild(name, version, "java/lang/Object", ACC_ABSTRACT, cw -> { });
  }

  /** A class at 65 that extends x; with {@code k}, a static k()I that returns 1. */
  static byte[] xSub(String name, String x, boolean k) {
    ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_MAXS);
    cw.visit(65, ACC_PUBLIC | ACC_SUPER, name, null, x, null);
    ctor(cw, x);
    if (k) {
      MethodVisitor mv = cw.visitMethod(ACC_PUBLIC | ACC_STATIC, "k", "()I", null, null);
      mv.visitCode();
      mv.visitInsn(ICONST_1);
      mv.visitInsn(IRETURN);
      mv.visitMaxs(0, 0);
      mv.visitEnd();
    }
    cw.visitEnd();
    return cw.toByteArray();
  }

  /** {@code public abstract class B { public abstract int g(); }} at 65. */
  static byte[] abstractB(String name) {
    ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_MAXS);
    cw.visit(65, ACC_PUBLIC | ACC_SUPER | ACC_ABSTRACT, name, null, "java/lang/Object", null);
    ctor(cw, "java/lang/Object");
    cw.visitMethod(ACC_PUBLIC | ACC_ABSTRACT, "g", "()I", null, null).visitEnd();
    cw.visitEnd();
    return cw.toByteArray();
  }

  /** X3 at 50: X's members and {@code static int r(int n) { return n == 0 ? 1 : Use8.c(n - 1); }}. */
  static byte[] cycleX(String name, String use) {
    return xBuild(name, 50, "java/lang/Object", 0, cw -> {
      MethodVisitor mv = cw.visitMethod(ACC_PUBLIC | ACC_STATIC, "r", "(I)I", null, null);
      mv.visitCode();
      Label more = new Label();
      mv.visitVarInsn(ILOAD, 0);
      mv.visitJumpInsn(IFNE, more);
      mv.visitInsn(ICONST_1);
      mv.visitInsn(IRETURN);
      mv.visitLabel(more);
      mv.visitFrame(F_NEW, 1, new Object[] {INTEGER}, 0, new Object[0]);
      mv.visitVarInsn(ILOAD, 0);
      mv.visitInsn(ICONST_1);
      mv.visitInsn(ISUB);
      mv.visitMethodInsn(INVOKESTATIC, use, "c", "(I)I", false);
      mv.visitInsn(IRETURN);
      mv.visitMaxs(0, 0);
      mv.visitEnd();
    });
  }

  /** C at 65: {@code static { new X(); } public static int k() { return 1; }}. */
  static byte[] clinitNew(String name, String x) {
    ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_MAXS);
    cw.visit(65, ACC_PUBLIC | ACC_SUPER, name, null, "java/lang/Object", null);
    MethodVisitor ci = cw.visitMethod(ACC_STATIC, "<clinit>", "()V", null, null);
    ci.visitCode();
    ci.visitTypeInsn(NEW, x);
    ci.visitInsn(DUP);
    ci.visitMethodInsn(INVOKESPECIAL, x, "<init>", "()V", false);
    ci.visitInsn(POP);
    ci.visitInsn(RETURN);
    ci.visitMaxs(0, 0);
    ci.visitEnd();
    MethodVisitor mv = cw.visitMethod(ACC_PUBLIC | ACC_STATIC, "k", "()I", null, null);
    mv.visitCode();
    mv.visitInsn(ICONST_1);
    mv.visitInsn(IRETURN);
    mv.visitMaxs(0, 0);
    mv.visitEnd();
    cw.visitEnd();
    return cw.toByteArray();
  }

  /**
   * D: {@code public static final int[] T}, and a {@code <clinit>} in L38.3's form ({@code if (0 == 0) {} T = new int[] {7};}) with no
   * StackMapTable: type checking rejects it (no frame at the branch's target), inference accepts it.
   */
  static byte[] constants(String name, int version) {
    ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_MAXS);
    cw.visit(version, ACC_PUBLIC | ACC_SUPER, name, null, "java/lang/Object", null);
    cw.visitField(ACC_PUBLIC | ACC_STATIC | ACC_FINAL, "T", "[I", null, null).visitEnd();
    MethodVisitor mv = cw.visitMethod(ACC_STATIC, "<clinit>", "()V", null, null);
    mv.visitCode();
    Label l = new Label();
    mv.visitInsn(ICONST_0);
    mv.visitJumpInsn(IFEQ, l);
    mv.visitLabel(l);
    mv.visitInsn(ICONST_1);
    mv.visitIntInsn(NEWARRAY, T_INT);
    mv.visitInsn(DUP);
    mv.visitInsn(ICONST_0);
    mv.visitIntInsn(BIPUSH, 7);
    mv.visitInsn(IASTORE);
    mv.visitFieldInsn(PUTSTATIC, name, "T", "[I");
    mv.visitInsn(RETURN);
    mv.visitMaxs(0, 0);
    mv.visitEnd();
    cw.visitEnd();
    return cw.toByteArray();
  }

  /** The index with every class of major 50 rewritten to 51.0: a JVM that does not fail over at 50.0 (type checking alone). */
  static Map<String, byte[]> noFailOver(Map<String, byte[]> idx) {
    Map<String, byte[]> out = new LinkedHashMap<>();
    idx.forEach((k, v) -> {
      byte[] b = v;
      if (major(v) == 50) {
        b = v.clone();
        b[4] = 0;
        b[5] = 0;
        b[6] = 0;
        b[7] = 51;
      }
      out.put(k, b);
    });
    return out;
  }

  /** The program's JVM, in process: m() of the entry's class in a plain loader of its own; where it throws, whether a class initializer did. */
  static String run3(Map<String, byte[]> idx, String owner) {
    Object[] r = new Object[1];
    Throwable[] t = new Throwable[1];
    onFresh(BIG, () -> {
      try {
        Class<?> c = Class.forName(binary(owner), true, new Plain(idx));
        r[0] = c.getMethod("m").invoke(null);
      } catch (InvocationTargetException e) {
        t[0] = e.getCause();
      }
    });
    if (t[0] == null) {
      return "returns " + r[0];
    }
    String where = "";
    for (StackTraceElement f : t[0].getStackTrace()) {
      if (f.getMethodName().equals("<clinit>") && f.getClassName().startsWith(binary(RP))) {
        where = " in " + simple(f.getClassName()) + ".<clinit>";
        break;
      }
    }
    return "throws " + t[0].getClass().getSimpleName() + where;
  }

  static void rows3() throws Exception {
    System.out.println("== G6, round 3: step 1's class row, L31, L32 and D4 on programs that the two JVM choices at 50 may run differently;"
        + " design (the model of section 7 with the class row and 7.1), main, the pinned JVM, a JVM that does not fail over (each class at 50 read at 51.0)");
    Map<String, byte[]> idx = new LinkedHashMap<>();
    List<Prog> ps = progs(idx);
    Map<String, byte[]> other = noFailOver(idx);
    int differ = 0;
    int refused = 0;
    int clinit = 0;
    int lifted = 0;
    for (Prog p : ps) {
      List<String> entries = new ArrayList<>(p.entries());
      String entry = binary(p.entry()) + "#m()I";
      entries.add(entry);
      Map<String, String> design = design3(idx, entries);
      Map<String, String> main = mainRun(idx, entries);
      String pinned = run3(idx, p.entry());
      String nofo = run3(other, p.entry());
      boolean same = pinned.equals(nofo);
      String dv = design.get(entry);
      StringBuilder sb = new StringBuilder();
      sb.append("Program ").append(p.name()).append(" (").append(p.what()).append("): ");
      for (String id : entries) {
        sb.append(simple(id.replace('.', '/'))).append(": design ").append(design.get(id)).append(", main ").append(main.get(id)).append("; ");
      }
      sb.append("Use.m() on the pinned JVM ").append(pinned).append(", on a JVM that does not fail over ").append(nofo);
      if (!same) {
        differ++;
        if (!dv.equals("lifted")) {
          refused++;
          sb.append(": the choices differ, and the design refuses m");
        } else if (nofo.contains(".<clinit>")) {
          clinit++;
          sb.append(": the choices differ in an initializer the activation runs, and the design lifts m (clinit_ok)");
        } else {
          lifted++;
          sb.append(": the choices differ, and the design lifts m");
        }
      }
      System.out.println(sb);
      Map<String, String> callees = new TreeMap<>(design);
      entries.forEach(callees::remove);
      if (!callees.isEmpty()) {
        StringBuilder cs = new StringBuilder("  its callees: ");
        callees.forEach((id, v) -> cs.append(simple(id.replace('.', '/'))).append(" design ").append(v).append(", main ").append(main.get(id)).append("; "));
        System.out.println(cs.toString().replaceAll("; $", ""));
      }
    }
    System.out.println("Programs that the two choices at 50 run differently: " + differ + "; the design refuses the entry of " + refused
        + "; it lifts " + clinit + " where the difference is in an initializer (clinit_ok), and " + lifted + " otherwise");
  }

  /** Main's verdicts (Lifter.liftBlocks with the closure) for each id of the run. */
  static Map<String, String> mainRun(Map<String, byte[]> idx, List<String> entries) throws Exception {
    Class<?> lifter = Class.forName("achates.lift.Lifter");
    Class<?> compiler = Class.forName("achates.ir.Ir$Compiler");
    Method m = lifter.getMethod("liftBlocks", Class.forName("achates.lift.ClassPath"), Collection.class, compiler, boolean.class);
    Object cp = classPath(idx);
    @SuppressWarnings({"unchecked", "rawtypes"})
    Object asm = Enum.valueOf((Class) compiler, "assembler");
    Object[] r = new Object[1];
    Throwable[] err = new Throwable[1];
    onFresh(FRESH, () -> {
      try {
        r[0] = m.invoke(null, cp, entries, asm, true);
      } catch (InvocationTargetException e) {
        err[0] = e.getCause();
      }
    });
    Map<String, String> out = new TreeMap<>();
    if (err[0] != null) {
      for (String id : entries) {
        out.put(id, "a failure of the tool (" + err[0].getClass().getSimpleName() + ")");
      }
      return out;
    }
    for (Object x : (List<?>) r[0]) {
      String s = x.toString();
      String id = null;
      for (Method g : x.getClass().getMethods()) {
        if (g.getName().equals("id") && g.getParameterCount() == 0) {
          id = (String) g.invoke(x);
        }
      }
      if (x.getClass().getSimpleName().equals("Refused")) {
        List<String> codes = new ArrayList<>();
        java.util.regex.Matcher mm = java.util.regex.Pattern.compile("code=([A-Z_]+), detail=Optional(?:\\[([^\\]]*)\\]|\\.empty)").matcher(s);
        while (mm.find()) {
          codes.add(mm.group(1) + (mm.group(2) == null ? "" : ":" + mm.group(2)));
        }
        out.put(id, "refused " + String.join(", ", codes));
      } else {
        out.put(id, "lifted");
      }
    }
    return out;
  }

  /**
   * The design's verdicts, by the rules as round 3 reads them: step 1's class row (VERIFIER_CHOICE, no at, when V(C) holds a class at
   * 50); L31 (a new of an abstract class keeps UNSUPPORTED_INSN:new, the row before the link; otherwise VERIFIER_CHOICE when V(T)
   * holds one); L32 (VERIFIER_CHOICE when V(owner) holds one); D4 (VERIFIER_CHOICE at a getstatic of a D at 50); then 7.1 over the
   * run (a call whose callee has no record, or is not in M*, is UNKNOWN_EXTERNAL). The run is the entries and their callees: L19's
   * callee in the owner alone, a constructor, and CHA's one target for an invokevirtual. Every other row of section 7 is main's, and
   * the programs are built so that main gives none.
   */
  static Map<String, String> design3(Map<String, byte[]> idx, List<String> entries) {
    Map<String, List<String>> reasons = new TreeMap<>();
    Map<String, List<String[]>> calls = new TreeMap<>();
    ArrayDeque<String> todo = new ArrayDeque<>(entries);
    while (!todo.isEmpty()) {
      String id = todo.poll();
      if (reasons.containsKey(id)) {
        continue;
      }
      int h = id.indexOf('#');
      int par = id.indexOf('(');
      String owner = id.substring(0, h).replace('.', '/');
      String name = id.substring(h + 1, par);
      String desc = id.substring(par);
      org.objectweb.asm.tree.ClassNode cn = new org.objectweb.asm.tree.ClassNode();
      new ClassReader(idx.get(owner)).accept(cn, 0);
      org.objectweb.asm.tree.MethodNode mn = null;
      for (org.objectweb.asm.tree.MethodNode x : cn.methods) {
        if (x.name.equals(name) && x.desc.equals(desc)) {
          mn = x;
        }
      }
      List<String> rs = new ArrayList<>();
      List<String[]> cs = new ArrayList<>();
      if (!fifty(idx, owner).isEmpty()) {
        rs.add("VERIFIER_CHOICE");
      }
      for (org.objectweb.asm.tree.AbstractInsnNode in : mn.instructions) {
        if (in instanceof org.objectweb.asm.tree.TypeInsnNode t && t.getOpcode() == NEW) {
          byte[] b = idx.get(t.desc);
          if (b != null && (new ClassReader(b).getAccess() & ACC_ABSTRACT) != 0) {
            rs.add("UNSUPPORTED_INSN:new");
          } else if (!fifty(idx, t.desc).isEmpty()) {
            rs.add("VERIFIER_CHOICE at new");
          }
        } else if (in instanceof org.objectweb.asm.tree.FieldInsnNode f) {
          if ((f.getOpcode() == GETFIELD || f.getOpcode() == PUTFIELD) && !fifty(idx, f.owner).isEmpty()) {
            rs.add("VERIFIER_CHOICE at " + (f.getOpcode() == GETFIELD ? "getfield" : "putfield"));
          } else if (f.getOpcode() == GETSTATIC && idx.containsKey(f.owner) && major(idx.get(f.owner)) == 50) {
            rs.add("VERIFIER_CHOICE at getstatic");
          }
        } else if (in instanceof org.objectweb.asm.tree.MethodInsnNode c) {
          if (c.owner.equals("java/lang/Object") && c.name.equals("<init>")) {
            continue;
          }
          String target = c.getOpcode() == INVOKEVIRTUAL ? cha(idx, c.owner, c.name, c.desc) : declares(idx, c.owner, c.name, c.desc) ? c.owner : null;
          String callee = binary(target == null ? c.owner : target) + "#" + c.name + c.desc;
          cs.add(new String[] {callee, target == null ? "none" : "some"});
          if (target != null) {
            todo.add(callee);
          }
        }
      }
      reasons.put(id, rs);
      calls.put(id, cs);
    }
    Set<String> in = new TreeSet<>();
    reasons.forEach((id, rs) -> {
      if (rs.isEmpty()) {
        in.add(id);
      }
    });
    boolean changed = true;
    while (changed) {
      changed = false;
      for (String id : new ArrayList<>(in)) {
        for (String[] c : calls.get(id)) {
          if (c[1].equals("none") || !in.contains(c[0])) {
            in.remove(id);
            changed = true;
            break;
          }
        }
      }
    }
    Map<String, String> out = new TreeMap<>();
    reasons.forEach((id, rs) -> {
      if (in.contains(id)) {
        out.put(id, "lifted");
        return;
      }
      List<String> all = new ArrayList<>(rs);
      for (String[] c : calls.get(id)) {
        if (c[1].equals("none") || !in.contains(c[0])) {
          all.add("UNKNOWN_EXTERNAL:" + c[0]);
        }
      }
      out.put(id, "refused " + String.join(", ", all));
    });
    return out;
  }

  static boolean declares(Map<String, byte[]> idx, String owner, String name, String desc) {
    byte[] b = idx.get(owner);
    if (b == null) {
      return false;
    }
    org.objectweb.asm.tree.ClassNode cn = new org.objectweb.asm.tree.ClassNode();
    new ClassReader(b).accept(cn, ClassReader.SKIP_CODE);
    for (org.objectweb.asm.tree.MethodNode m : cn.methods) {
      if (m.name.equals(name) && m.desc.equals(desc) && (m.access & ACC_ABSTRACT) == 0) {
        return true;
      }
    }
    return false;
  }

  /** CHA as L34 says, over the index: the selections for every concrete class that is owner or a subclass; the target when there is one. */
  static String cha(Map<String, byte[]> idx, String owner, String name, String desc) {
    Set<String> targets = new TreeSet<>();
    for (String c : idx.keySet()) {
      if (!closure(idx, c).contains(owner) || (new ClassReader(idx.get(c)).getAccess() & (ACC_ABSTRACT | ACC_INTERFACE)) != 0) {
        continue;
      }
      for (String s = c; s != null && idx.containsKey(s); s = new ClassReader(idx.get(s)).getSuperName()) {
        if (declares(idx, s, name, desc)) {
          targets.add(s);
          break;
        }
      }
    }
    return targets.size() == 1 ? targets.iterator().next() : null;
  }

  // ---- G4: W at and past W_L, on the note's shapes ---------------------------------------------------------------------------

  /**
   * Each shape at the largest W the bound allows and one step past it: superclass chains (360 classes, W 65,340; 361, 65,702), the
   * exact edge (360 classes plus 49 marker interfaces, W 65,536; plus 50, 65,540), interface chains (254, 65,280; 255, 65,792), the
   * ladder of diamonds (n = 11, 49,094; n = 12, 98,242), every interface extending all earlier ones (n = 14, 65,534; n = 15,
   * 131,070), and the ladder with 1,000 abstract methods in its root (the note's worst shape: the work is P times the signatures).
   * W is this file's reading of P (an interface's class-file superclass, Object, counts, as the note's numbers do). The CPU time of
   * each link is bucketed; --cost prints it.
   */
  static void bound() throws Exception {
    System.out.println("== G4: W at the bound and one step past it, for each shape of the note (section 4), with the link's CPU time");
    List<Object[]> shapes = new ArrayList<>();
    shapes.add(new Object[] {"superclass chain, 360 classes", (Shape) idx -> superChain(idx, "sc360", 359, "Sc360")});
    shapes.add(new Object[] {"superclass chain, 361 classes", (Shape) idx -> superChain(idx, "sc361", 360, "Sc361")});
    shapes.add(new Object[] {"360 classes and 49 marker interfaces (the edge)", (Shape) idx -> markers(idx, "ed49", 359, 49)});
    shapes.add(new Object[] {"360 classes and 50 marker interfaces", (Shape) idx -> markers(idx, "ed50", 359, 50)});
    shapes.add(new Object[] {"interface chain of 254", (Shape) idx -> ifaceChain(idx, "ic254", 254, "Ic254")});
    shapes.add(new Object[] {"interface chain of 255", (Shape) idx -> ifaceChain(idx, "ic255", 255, "Ic255")});
    shapes.add(new Object[] {"diamond ladder, n = 11", (Shape) idx -> ladder(idx, "ld11", 11, 0, 1)});
    shapes.add(new Object[] {"diamond ladder, n = 12", (Shape) idx -> ladder(idx, "ld12", 12, 0, 1)});
    shapes.add(new Object[] {"every interface extends all earlier ones, n = 14", (Shape) idx -> allEarlier(idx, "ae14", 14)});
    shapes.add(new Object[] {"every interface extends all earlier ones, n = 15", (Shape) idx -> allEarlier(idx, "ae15", 15)});
    shapes.add(new Object[] {"diamond ladder, n = 11, 1,000 abstract methods in A0", (Shape) idx -> ladder(idx, "lm11", 11, 1000, 1)});
    shapes.add(new Object[] {"diamond ladder, n = 12, 1,000 abstract methods in A0", (Shape) idx -> ladder(idx, "lm12", 12, 1000, 1)});
    shapes.add(new Object[] {"superclass chain, 360 classes, 50 distinct methods each (the vtable's work; --deep has 200)", (Shape) idx -> vtChain(idx, "vt50", 360, 50)});
    for (Object[] s : shapes) {
      Map<String, byte[]> idx = new LinkedHashMap<>();
      String t = ((Shape) s[1]).make(idx);
      Paths paths = new Paths(idx);
      long w = wOf(idx, paths, t);
      Linker linker = new Linker(idx);
      long[] cpu = new long[1];
      Out o = linker.linkTimed(t, cpu);
      System.out.println(s[0] + " (" + idx.size() + " classes, P(T) " + paths.p(t) + ", W " + w + "): design: " + o
          + (o.kind().equals("links") ? "" : ", after defining " + linker.lastCount() + " classes") + "; CPU " + bucket(cpu[0]));
    }
  }

  interface Shape {
    String make(Map<String, byte[]> idx);
  }

  static String bucket(long nanos) {
    double s = nanos / 1e9;
    String b = s < 5 ? "under 5 s" : s < 30 ? "5 to 30 s" : "over 30 s";
    return System.getenv("PROBE_TIMES") != null ? b + String.format(" (%.3f s)", s) : b;
  }

  /** --cost <n> <methods>: the superclass chain of n classes, each declaring that many distinct methods (the vtable's work; --deep). */
  static void cost(int n, int methods) throws Exception {
    Map<String, byte[]> idx = new LinkedHashMap<>();
    String t = vtChain(idx, "vt", n, methods);
    Paths paths = new Paths(idx);
    long w = wOf(idx, paths, t);
    Linker linker = new Linker(idx);
    long[] cpu = new long[1];
    Out o = linker.linkTimed(t, cpu);
    System.out.println("superclass chain of " + n + " classes, " + methods + " distinct methods each (W " + w + "): design: " + o + "; CPU " + bucket(cpu[0]));
  }

  /** A chain of n classes, each declaring {@code methods} instance methods of its own names (the vtable grows by n times methods). */
  static String vtChain(Map<String, byte[]> idx, String tag, int n, int methods) {
    String prev = "java/lang/Object";
    for (int k = 0; k < n; k++) {
      String c = PKG + tag + "/C" + k;
      ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_MAXS);
      cw.visit(65, ACC_PUBLIC | ACC_SUPER, c, null, prev, null);
      ctor(cw, prev);
      for (int m = 0; m < methods; m++) {
        MethodVisitor mv = cw.visitMethod(ACC_PUBLIC, "m" + k + "_" + m, "()V", null, null);
        mv.visitCode();
        mv.visitInsn(RETURN);
        mv.visitMaxs(0, 1);
        mv.visitEnd();
      }
      cw.visitEnd();
      idx.put(c, cw.toByteArray());
      prev = c;
    }
    return prev;
  }

  // ---- N1: supertype cycles ------------------------------------------------------------------------------------------------------

  static void cycles() throws Exception {
    System.out.println("== G2: supertype cycles among the class path's classes (ClassCircularityError before any class of the cycle is defined)");
    Map<String, byte[]> idx = new LinkedHashMap<>();
    idx.put(PKG + "CycA", type(65, PKG + "CycA", PKG + "CycB", List.of(), false, true));
    idx.put(PKG + "CycB", type(65, PKG + "CycB", PKG + "CycA", List.of(), false, true));
    idx.put(PKG + "CycS", type(65, PKG + "CycS", PKG + "CycS", List.of(), false, true));
    idx.put(PKG + "CycI", type(65, PKG + "CycI", "java/lang/Object", List.of(PKG + "CycJ"), true, false));
    idx.put(PKG + "CycJ", type(65, PKG + "CycJ", "java/lang/Object", List.of(PKG + "CycI"), true, false));
    idx.put(PKG + "OnCycA", subject(65, PKG + "OnCycA", PKG + "CycA", List.of(), true));
    idx.put(PKG + "OnCycS", subject(65, PKG + "OnCycS", PKG + "CycS", List.of(), true));
    idx.put(PKG + "OnCycI", subject(65, PKG + "OnCycI", "java/lang/Object", List.of(PKG + "CycI"), true));
    // A cycle of 1,000 classes under a subject, and one that only the verifier reaches (AsgCyc.g(OnCycA) returns an Object).
    String prev = PKG + "cyc/L999";
    for (int k = 0; k < 1000; k++) {
      String c = PKG + "cyc/L" + k;
      idx.put(c, type(65, c, prev, List.of(), false, false));
      prev = c;
    }
    idx.put(PKG + "OnCycL", subject(65, PKG + "OnCycL", PKG + "cyc/L999", List.of(), false));
    idx.put(PKG + "BaseC", type(65, PKG + "BaseC", "java/lang/Object", List.of(), false, true));
    idx.put(PKG + "AsgCyc", assign(PKG + "AsgCyc", PKG + "OnCycA", PKG + "BaseC"));
    for (String c : List.of("OnCycA", "OnCycS", "OnCycI", "OnCycL")) {
      Linker linker = new Linker(idx);
      Out o = linker.link(PKG + c);
      System.out.println(c + " as a target (L31, L32): design: " + o + ", the loader defined " + linker.lastDefined() + "; main: "
          + mainLoadable(idx, Set.of(), PKG + c, FRESH, 0) + "; JVM: " + jvm(idx, PKG + c, null));
    }
    Linker linker = new Linker(idx);
    Out o = linker.l12(PKG + "AsgCyc");
    System.out.println("AsgCyc as C (L12), g(OnCycA) returns a BaseC (the verifier loads OnCycA): design: " + o + ", the loader defined "
        + linker.lastDefined() + "; JVM: " + jvm(idx, PKG + "AsgCyc", null));
  }

  // ---- G5: the kinds ---------------------------------------------------------------------------------------------------------

  /**
   * One target per kind of "not linked", as the pinned JVM gives it, and the kind that reaches the top of the link's thread: the
   * design reads a LinkageError, or T's own ClassNotFoundException, with no VirtualMachineError in the chain, as "not linked".
   */
  static void kinds() throws Exception {
    System.out.println("== G5: the kinds that reach the top of a link's thread, one target per kind");
    Map<String, byte[]> idx = new LinkedHashMap<>();
    idx.put(PKG + "BadV", badClass(PKG + "BadV"));
    idx.put(PKG + "NoSuper", type(65, PKG + "NoSuper", PKG + "Missing", List.of(), false, false));
    idx.put(PKG + "CycA", type(65, PKG + "CycA", PKG + "CycB", List.of(), false, false));
    idx.put(PKG + "CycB", type(65, PKG + "CycB", PKG + "CycA", List.of(), false, false));
    byte[] whole = type(65, PKG + "Trunc", "java/lang/Object", List.of(), false, false);
    idx.put(PKG + "Trunc", java.util.Arrays.copyOf(whole, 40));
    idx.put(PKG + "V99", type(99, PKG + "V99", "java/lang/Object", List.of(), false, false));
    idx.put(PKG + "Ifc", type(65, PKG + "Ifc", "java/lang/Object", List.of(), true, false));
    idx.put(PKG + "ExtIfc", type(65, PKG + "ExtIfc", PKG + "Ifc", List.of(), false, false));
    idx.put(PKG + "ExtJdk", type(65, PKG + "ExtJdk", "sun/security/util/Debug", List.of(), false, false));
    idx.put(PKG + "q/Hidden", packagePrivate(PKG + "q/Hidden"));
    idx.put(PKG + "ExtHidden", type(65, PKG + "ExtHidden", PKG + "q/Hidden", List.of(), false, false));
    idx.put("java/lang/Mine3", subject(65, "java/lang/Mine3", "java/lang/Object", List.of(), true));
    String big = superChain(idx, "big", 360, "Big");
    idx.put(PKG + "BaseB", type(65, PKG + "BaseB", "java/lang/Object", List.of(), false, true));
    String sub = superChainOn(idx, "vb", 361, PKG + "BaseB", "SubBig");
    idx.put(PKG + "AsgBig", assign(PKG + "AsgBig", sub, PKG + "BaseB"));
    idx.put(PKG + "BadIfc", badInterface(PKG + "BadIfc"));
    idx.put(PKG + "GoodIfc", goodInterface(PKG + "GoodIfc"));
    idx.put(PKG + "ImplBad", subject(65, PKG + "ImplBad", "java/lang/Object", List.of(PKG + "BadIfc"), true));
    List<String[]> cases = List.of(
        new String[] {"BadV (a method that does not verify)", PKG + "BadV", null},
        new String[] {"NoSuper (extends Missing)", PKG + "NoSuper", null},
        new String[] {"CycA (a cycle)", PKG + "CycA", null},
        new String[] {"Trunc (40 bytes of a class file)", PKG + "Trunc", null},
        new String[] {"V99 (major version 99)", PKG + "V99", null},
        new String[] {"ExtIfc (extends an interface)", PKG + "ExtIfc", null},
        new String[] {"ExtJdk (extends sun.security.util.Debug, not exported)", PKG + "ExtJdk", null},
        new String[] {"ExtHidden (extends a package-private class of another package)", PKG + "ExtHidden", null},
        new String[] {"Missing (on no class path)", PKG + "Missing", null},
        new String[] {"java/lang/Mine3 (a java/ name of the class path)", "java/lang/Mine3", null},
        new String[] {"Big (361 classes, past W_L at T's own load)", big, null},
        new String[] {"AsgBig as C, g(SubBig) returns a BaseB (the verifier's load of SubBig is past W_L)", PKG + "AsgBig", "g"},
        new String[] {"BadIfc (an interface whose default method does not verify)", PKG + "BadIfc", null},
        new String[] {"GoodIfc (an interface with a static method) as C", PKG + "GoodIfc", "s"},
        new String[] {"ImplBad (implements BadIfc)", PKG + "ImplBad", null});
    Set<String> tops = new TreeSet<>();
    for (String[] c : cases) {
      Linker linker = new Linker(idx);
      Out o = c[2] != null ? linker.l12(c[1]) : linker.link(c[1]);
      tops.add(o.thrown() + (o.thrown().equals(o.under()) ? "" : " over " + o.under()));
      String[] l12 = c[2] == null ? null : new String[] {c[2], c[2].equals("g") ? "(L" + sub + ";)Ljava/lang/Object;" : "()I"};
      String asWritten = o.kind().equals("links") ? "links" : o.thrown().endsWith("Error") || o.thrown().equals("ClassNotFoundException")
          ? (o.kind().equals("tool") ? "the tool's" : "not linked") : "the tool's";
      System.out.println(c[0] + ": design (the cause of MethodHandles' exception read): " + o + "; at the top of the thread: " + o.thrown()
          + (o.thrown().equals(o.under()) ? "" : ", over " + o.under()) + "; G5 read at the top of the thread, as written: " + asWritten
          + "; JVM: " + jvm(idx, c[1], l12));
    }
    System.out.println("the kinds at the top of the thread over these targets: " + tops);
  }

  // ---- G7: World.lookup's order against the JVM's, and the loop ---------------------------------------------------------------

  /**
   * JVMS 5.4.3.2's order: the class's own fields, then each direct superinterface in order (its own superinterfaces before the next
   * one), then the superclass. Each declaring candidate's static final field f holds its own id, so the JVM's getstatic names the
   * class that resolution found; main's World.resolveField (the recursion G7 replaces) and this file's loop ({@link #loopResolve})
   * are read beside it, on five shapes and on 60 random hierarchies.
   */
  static void g7() throws Exception {
    System.out.println("== G7: field resolution's order (JVMS 5.4.3.2): World.lookup on main, the loop, and the JVM's getstatic");
    List<Object[]> shapes = new ArrayList<>();
    shapes.add(new Object[] {"(a) Sub extends S implements I; I.f = 1, S.f = 2", (Shape) idx -> {
      iface(idx, PKG + "ga/I", List.of(), 1);
      cls(idx, PKG + "ga/S", "java/lang/Object", List.of(), 2);
      return cls(idx, PKG + "ga/Sub", PKG + "ga/S", List.of(PKG + "ga/I"), 0);
    }});
    shapes.add(new Object[] {"(b) Sub extends S implements I1, I2; I1 extends J; J.f = 1, I2.f = 2", (Shape) idx -> {
      iface(idx, PKG + "gb/J", List.of(), 1);
      iface(idx, PKG + "gb/I1", List.of(PKG + "gb/J"), 0);
      iface(idx, PKG + "gb/I2", List.of(), 2);
      cls(idx, PKG + "gb/S", "java/lang/Object", List.of(), 0);
      return cls(idx, PKG + "gb/Sub", PKG + "gb/S", List.of(PKG + "gb/I1", PKG + "gb/I2"), 0);
    }});
    shapes.add(new Object[] {"(c) Sub extends S implements I; Sub.f = 3, I.f = 1, S.f = 2", (Shape) idx -> {
      iface(idx, PKG + "gc/I", List.of(), 1);
      cls(idx, PKG + "gc/S", "java/lang/Object", List.of(), 2);
      return cls(idx, PKG + "gc/Sub", PKG + "gc/S", List.of(PKG + "gc/I"), 3);
    }});
    shapes.add(new Object[] {"(d) Sub extends S; S extends R implements K; K.f = 1, R.f = 2", (Shape) idx -> {
      iface(idx, PKG + "gd/K", List.of(), 1);
      cls(idx, PKG + "gd/R", "java/lang/Object", List.of(), 2);
      cls(idx, PKG + "gd/S", PKG + "gd/R", List.of(PKG + "gd/K"), 0);
      return cls(idx, PKG + "gd/Sub", PKG + "gd/S", List.of(), 0);
    }});
    shapes.add(new Object[] {"(e) Sub extends S implements I; I.f = 1 (static), S.f an instance field; getfield Sub.f", (Shape) idx -> {
      iface(idx, PKG + "ge/I", List.of(), 1);
      cls(idx, PKG + "ge/S", "java/lang/Object", List.of(), -1);
      return cls(idx, PKG + "ge/Sub", PKG + "ge/S", List.of(PKG + "ge/I"), 0);
    }});
    int i = 0;
    for (Object[] s : shapes) {
      Map<String, byte[]> idx = new LinkedHashMap<>();
      String sub = ((Shape) s[1]).make(idx);
      boolean instance = ((String) s[0]).startsWith("(e)");
      idx.put(PKG + "Q" + i, query(PKG + "Q" + i, List.of(sub), instance));
      String world = worldDeclaring(idx, sub, "f", "I");
      String loop = loopResolve(idx, sub, "f", "I");
      String jvmr = instance ? run(idx, PKG + "Q" + i, "q0") : declaringByValue(idx, run(idx, PKG + "Q" + i, "q0"));
      System.out.println(s[0] + ": World.resolveField on main: " + world + "; the loop: " + loop + "; the JVM: " + jvmr
          + (instance ? "; the product's L32 (with the closure): " + lift(idx, "review.f1.Q" + i + "#q0()I", FRESH, 0, true) : ""));
      i++;
    }
    randomHierarchies(60, 24, 0x1f1);
  }

  /** Random hierarchies: classes and interfaces with random supertypes among the earlier ones, f declared at random. */
  static void randomHierarchies(int count, int size, long seed) throws Exception {
    Random rnd = new Random(seed);
    int agree = 0, found = 0, queries = 0;
    List<String> disagreements = new ArrayList<>();
    for (int h = 0; h < count; h++) {
      Map<String, byte[]> idx = new LinkedHashMap<>();
      List<String> ifaces = new ArrayList<>();
      List<String> classes = new ArrayList<>();
      List<String> all = new ArrayList<>();
      String pkg = PKG + "r" + h + "/";
      for (int k = 0; k < size; k++) {
        boolean isIface = rnd.nextInt(2) == 0;
        List<String> sup = new ArrayList<>();
        int n = rnd.nextInt(4);
        for (int j = 0; j < n && !ifaces.isEmpty(); j++) {
          String s = ifaces.get(rnd.nextInt(ifaces.size()));
          if (!sup.contains(s)) {
            sup.add(s);
          }
        }
        int value = rnd.nextInt(10) < 3 ? k + 1 : 0;
        String name = pkg + (isIface ? "I" : "C") + k;
        if (isIface) {
          iface(idx, name, sup, value);
          ifaces.add(name);
        } else {
          String sc = classes.isEmpty() || rnd.nextInt(5) == 0 ? "java/lang/Object" : classes.get(rnd.nextInt(classes.size()));
          cls(idx, name, sc, sup, value);
          classes.add(name);
        }
        all.add(name);
      }
      idx.put(pkg + "Q", query(pkg + "Q", all, false));
      Map<String, String> jvmOut = runAll(idx, pkg + "Q", all.size());
      for (int k = 0; k < all.size(); k++) {
        String world = worldDeclaring(idx, all.get(k), "f", "I");
        String loop = loopResolve(idx, all.get(k), "f", "I");
        String j = declaringByValue(idx, jvmOut.get("q" + k));
        queries++;
        if (!j.equals("none")) {
          found++;
        }
        if (world.equals(loop) && loop.equals(j)) {
          agree++;
        } else if (disagreements.size() < 5) {
          disagreements.add(simple(all.get(k)) + ": World " + world + ", loop " + loop + ", JVM " + j);
        }
      }
    }
    System.out.println(count + " random hierarchies of " + size + " classes and interfaces (seed " + Long.toHexString(seed) + "): " + queries
        + " resolutions, " + found + " found a field; World.resolveField on main, the loop and the JVM agree on " + agree + " of " + queries
        + (disagreements.isEmpty() ? "" : "; first disagreements: " + disagreements));
  }

  // ---- F2 / G7: the walk on the lifter's thread today, and the loop ---------------------------------------------------------

  static void f2() throws Exception {
    System.out.println("== F2 and G7: L32's field rows over 6,000 superclasses: World.lookup on main, the loop, the product lifter, and Link(W5999)");
    Map<String, byte[]> idx = new LinkedHashMap<>();
    String bottom = superChainField(idx, "w", 6000);
    idx.put(PKG + "Get", getter(PKG + "Get", bottom));
    for (long stack : List.of(CLI, FRESH)) {
      System.out.println("World.resolveField(W5999, f:I), a chain of 6,000 superclasses, f declared in W0, on a thread of " + mib(stack)
          + ": " + worldResolve(idx, binary(bottom), "f", "I", stack, 0));
    }
    Out[] loop = new Out[1];
    String[] where = new String[1];
    loop[0] = onFresh(64L << 10, () -> where[0] = loopResolve(idx, bottom, "f", "I"));
    System.out.println("the loop (G7, modelled here), the same question on a thread of 64 KiB: " + (loop[0].kind().equals("links") ? "found in " + where[0] : loop[0].toString()));
    for (long stack : List.of(CLI, FRESH)) {
      System.out.println("the product lifter, Get#g(Lreview/f1/w/W5999;)I (getfield W5999.f:I), on a thread of " + mib(stack) + ": "
          + lift(idx, "review.f1.Get#g(Lreview/f1/w/W5999;)I", stack, 0));
    }
    Linker linker = new Linker(idx);
    System.out.println("W5999 as the target of a field (L32): design: " + linker.link(bottom) + ", after defining " + linker.lastCount() + " classes");
  }

  // ---- The carry between classes on main (round 2's exposure; G1's fix) -------------------------------------------------------

  static void carry() throws Exception {
    System.out.println("== The carry between classes (G1): main's scratch loader is the run's; the design's is the link's");
    Map<String, byte[]> idx = new LinkedHashMap<>();
    String p = superChain(idx, "p", 120, "P");
    String q = superChainOn(idx, "q", 120, PKG + "p/C119", "Q");
    Set<String> known = Set.of(p, q);
    System.out.println("main, on a thread of 1 MiB: L12 of Q alone: " + mainRun(idx, known, List.of(q), CLI).get(0)
        + "; L12 of P then of Q: " + String.join(", then ", mainRun(idx, known, List.of(p, q), CLI)));
    Linker linker = new Linker(idx);
    System.out.println("design: L12 of Q alone: " + new Linker(idx).l12(q) + "; L12 of P then of Q (one Linker, a loader per link): "
        + linker.l12(p) + ", then " + linker.l12(q));
  }

  static List<String> mainRun(Map<String, byte[]> idx, Set<String> known, List<String> order, long stack) throws Exception {
    Object v = mainVerifier(idx, known);
    List<String> out = new ArrayList<>();
    for (String c : order) {
      out.add(simple(c) + " " + mainRequireWith(v, c, new String[] {"m", "()I"}, stack, 0));
    }
    return out;
  }

  // =============================================================================================================================
  // --modes <tag>: the chains under the design and on main, in a JVM of one mode (-Xint, or -Xbatch)
  // =============================================================================================================================

  /**
   * Round 1's chains (1,000 and 1,560 superclasses, 1,000 and 1,420 interfaces: all past W_L now) and two under the bound (a chain
   * of 300 classes, W 45,752; 200 interfaces, W 40,602), as C (L12) and as a target (L31, L32), the lifter's caller 0 and 1,000
   * frames deep, first and after a warm-up of ten links. The design's lines must not change between the JVMs of the two modes;
   * main's show round 2's exposure. -Xbatch is not on L38.4's list, so G0 would make every link of that JVM the tool's: the
   * lines read G1 to G7 alone, which is what the question of this probe is about.
   */
  static void modes(String tag) throws Exception {
    System.out.println("== the chains (" + tag + "); G0: " + G0.line() + "; the lines below read G1 to G7 alone");
    Map<String, byte[]> idx = new LinkedHashMap<>();
    String ds1000 = superChain(idx, "ds1000", 1000, "DeepSuper1000");
    String di1000 = ifaceChain(idx, "di1000", 1000, "DeepIface1000");
    String ds1560 = superChain(idx, "ds1560", 1560, "DeepSuper1560");
    String di1420 = ifaceChain(idx, "di1420", 1420, "DeepIface1420");
    String s300 = superChain(idx, "s300", 299, "Super300");
    String i200 = ifaceChain(idx, "i200", 200, "Iface200");
    Map<String, byte[]> warm = new LinkedHashMap<>();
    List<String> warms = new ArrayList<>();
    for (int w = 0; w < 10; w++) {
      warms.add(superChain(warm, "warm" + w, 300, "Warm" + w));
    }
    Linker linker = new Linker(idx);
    linker.applyG0 = false;
    for (String phase : List.of("first", "after a warm-up")) {
      if (phase.equals("after a warm-up")) {
        Linker wl = new Linker(warm);
        wl.applyG0 = false;
        for (String w : warms) {
          wl.link(w);
          mainLoadable(warm, Set.of(), w, FRESH, 0);
        }
      }
      for (String s : List.of(s300, i200, ds1000, di1000, ds1560, di1420)) {
        for (int depth : List.of(0, 1000)) {
          Out c = designDeep(linker, s, true, depth);
          Out t = designDeep(linker, s, false, depth);
          System.out.println(simple(s) + ", " + phase + ", the caller " + depth + " frames deep: design: as C (L12) " + c
              + "; as a target (L31, L32) " + t);
        }
      }
    }
    for (String s : List.of(s300, ds1560, di1420)) {
      System.out.println(simple(s) + ", main on a thread of 8 MiB, the caller 0 frames deep: L12 "
          + mainRequire(idx, Set.of(s), s, new String[] {"m", "()I"}, FRESH, 0) + "; L31/L32 " + mainLoadable(idx, Set.of(), s, FRESH, 0));
    }
  }

  /** The design's check asked from a caller {@code depth} frames deep on a thread of 1 MiB: G3 runs it at the base of its own thread. */
  static Out designDeep(Linker linker, String target, boolean l12, int depth) {
    Out[] out = new Out[1];
    Out outer = onFresh(CLI, () -> deepThen(depth, () -> out[0] = l12 ? linker.l12(target) : linker.link(target)));
    return out[0] != null ? out[0] : outer;
  }

  // =============================================================================================================================
  // --g0 <tag> <dir>: G0, the options of the tool's JVM
  // =============================================================================================================================

  /**
   * In a JVM launched with one form of option (run.sh): what L38.4's list says of the JVM's input arguments, what Self says, and
   * three links read under the design (G0 applied) and with G1 to G7 alone: Impl implements BadI (F3: an interface whose default
   * method does not verify; its own bytes on -Xbootclasspath/a, or an agent that rewrites it, make a plain loader link Impl);
   * Ext extends sun.security.util.Debug (not exported: --add-exports makes it link); Pat extends java.util.Added (a class that
   * --patch-module adds to java.base: the image has no such name, so G2 never asks the parent).
   */
  static void g0(String tag, Path dir) throws Exception {
    Map<String, byte[]> idx = badClasses();
    idx.put(PKG + "Ext", subject(65, PKG + "Ext", "sun/security/util/Debug", List.of(), true));
    idx.put(PKG + "Pat", subject(65, PKG + "Pat", "java/util/Added", List.of(), true));
    List<String> args = new ArrayList<>();
    for (String a : ManagementFactory.getRuntimeMXBean().getInputArguments()) {
      args.add(a.replace(dir.toString(), "<dir>").replaceAll("-javaagent:[^=]*=", "-javaagent:<jar>=").replaceAll("\\.jar", ".jar"));
    }
    List<String> bad = G0.outsideList(ManagementFactory.getRuntimeMXBean().getInputArguments());
    List<String> badShown = new ArrayList<>();
    for (String b : bad) {
      badShown.add(b.replace(dir.toString(), "<dir>").replaceAll("-javaagent:[^=]*=", "-javaagent:<jar>="));
    }
    System.out.println("== G0 (" + tag + "): arguments outside L38.4's list: " + (badShown.isEmpty() ? "none" : badShown) + "; the canary: "
        + (G0.selfProblem() == null ? "ok" : "a problem (" + G0.selfProblem().replaceAll("[(].*", "").trim() + ")") + "; under the design every link is "
        + (G0.problem() == null ? "read" : "the tool's"));
    Linker g0 = new Linker(idx);
    Linker alone = new Linker(idx);
    alone.applyG0 = false;
    for (String t : List.of("Impl", "Ext", "Pat")) {
      System.out.println(t + " as a target (L31): under the design: " + g0.link(PKG + t) + "; G1 to G7 alone: " + alone.link(PKG + t)
          + "; as C (L12), G1 to G7 alone: " + alone.l12(PKG + t));
    }
    System.out.println("Impl implements BadI: main: L12 " + mainRequire(idx, Set.of(PKG + "Impl"), PKG + "Impl", new String[] {"m", "()I"}, FRESH, 0)
        + "; the product lifter with the closure, Use#u()I (new Impl(); return 1): " + lift(idx, "review.f1.Use#u()I", FRESH, 0, true));
    System.out.println("Impl implements BadI: JVM: " + jvm(idx, PKG + "Impl", null) + "; Use.u() run in the plain loader: " + run(idx, PKG + "Use", "u"));
    // R3-N2's order in every one of these JVMs (step 1a4): the JVM's choice is decided before G0's measurement is read (L12's Link(T),
    // step 1's class row, L31), so a class at 50 is VERIFIER_CHOICE whether or not the tool JVM's arguments fit the list.
    idx.put(PKG + "Cv50", subject(50, PKG + "Cv50", "java/lang/Object", List.of(), true));
    idx.put(PKG + "UseCv50", user(PKG + "UseCv50", PKG + "Cv50"));
    Linker order = new Linker(idx);
    System.out.println("Cv50 (50.0): design: " + order.link(PKG + "Cv50") + "; main: L31 " + mainLoadable(idx, Set.of(), PKG + "Cv50", FRESH, 0)
        + ", L12 " + mainRequire(idx, Set.of(PKG + "Cv50"), PKG + "Cv50", new String[] {"m", "()I"}, FRESH, 0)
        + "; the product lifter with the closure, UseCv50#u()I (new Cv50(); return 1): " + lift(idx, "review.f1.UseCv50#u()I", FRESH, 0, true));
  }

  /** Writes F3's BadI (its own bytes for -Xbootclasspath/a, a good one for the agent) and --patch-module's java/util/Added. */
  static void writeOpt(Path dir) throws IOException {
    Map<String, byte[]> idx = badClasses();
    Path p = dir.resolve("bcp").resolve(PKG + "BadI.class");
    Files.createDirectories(p.getParent());
    Files.write(p, idx.get(PKG + "BadI"));
    Path good = dir.resolve("bcp-good").resolve("BadI.class");
    Files.createDirectories(good.getParent());
    Files.write(good, badI(true));
    Path added = dir.resolve("patch").resolve("java/util/Added.class");
    Files.createDirectories(added.getParent());
    Files.write(added, type(65, "java/util/Added", "java/lang/Object", List.of(), false, true));
  }

  static Map<String, byte[]> badClasses() {
    Map<String, byte[]> idx = new LinkedHashMap<>();
    idx.put(PKG + "BadI", badI(false));
    idx.put(PKG + "Impl", subject(65, PKG + "Impl", "java/lang/Object", List.of(PKG + "BadI"), true));
    idx.put(PKG + "Use", user(PKG + "Use", PKG + "Impl"));
    return idx;
  }

  // =============================================================================================================================
  // --g5: overflows landed inside a check (what HotSpot's wrappers do with a VirtualMachineError)
  // =============================================================================================================================

  /**
   * In an -Xint JVM: a chain of 50 linked with the design's loader on a thread of 1 MiB with the caller deeper and deeper (not G3's
   * fresh thread: the point is to land an overflow at every point of the check). G5 needs every such overflow to come out with a
   * VirtualMachineError in the chain, never as a bare LinkageError or ClassNotFoundException that would read as "not linked".
   */
  static void g5() throws Exception {
    System.out.println("== G5 (" + vm() + "): a chain of 50 linked with the design's loader on a thread of 1 MiB, the caller deeper and deeper");
    Map<String, byte[]> idx = new LinkedHashMap<>();
    String s = superChain(idx, "g5", 50, "G5");
    Paths paths = new Paths(idx);
    for (int variant = 0; variant < 4; variant++) {
      boolean l12 = variant % 2 == 1;
      boolean pre = variant >= 2;
      int lo = 0, hi = 100_000;
      while (hi - lo > 1) {
        int mid = (lo + hi) / 2;
        if (onCaller(idx, paths, s, mid, null, pre).kind().equals("links")) {
          lo = mid;
        } else {
          hi = mid;
        }
      }
      Set<String> kinds = new TreeSet<>();
      Set<String> tops = new TreeSet<>();
      int inside = 0;
      for (int depth = lo + 1; depth <= lo + 300; depth++) {
        String[] top = new String[1];
        Out o = onCaller(idx, paths, s, depth, top, pre);
        if (top[0] != null && !top[0].equals("review.Probe1f1.deepThen")) {
          inside++;
          tops.add(top[0]);
          kinds.add(o.kind().equals("links") ? "links" : o.kind().equals("tool") ? "the tool's: " + o.text() : o.toString());
        }
      }
      System.out.println("G5, " + (l12 ? "as C (L12)" : "as a target (L31, L32)") + (pre ? ", its classes defined first" : "")
          + ": 300 callers past the deepest that links: " + (inside == 0 ? "no overflow inside the check"
              : pre ? "overflows inside the check (the link: MethodHandles' resolution)"
              : "overflows inside the check, at " + (tops.size() >= 10 ? "10 or more" : "fewer than 10") + " different frames")
          + "; what they give: " + kinds);
      if (System.getenv("PROBE_TIMES") != null) {
        System.out.println("  (scratch: " + inside + " inside, " + tops.size() + " frames: " + tops + ")");
      }
    }
  }

  static Out onCaller(Map<String, byte[]> idx, Paths paths, String target, int depth, String[] top, boolean pre) {
    Loader d = new Loader(idx, paths);
    if (pre) {
      onFresh(FRESH, () -> Class.forName(binary(target), false, d));
    }
    return onFresh(CLI, () -> deepThen(depth, () -> {
      try {
        linkClass(d, binary(target));
      } catch (Throwable t) {
        if (top != null) {
          for (Throwable c = t; c != null; c = c.getCause()) {
            if (c instanceof StackOverflowError && c.getStackTrace().length > 0) {
              StackTraceElement f = c.getStackTrace()[0];
              top[0] = f.getClassName() + "." + f.getMethodName();
              break;
            }
          }
        }
        throw t;
      }
    }));
  }

  // =============================================================================================================================
  // --deep and the child-JVM measurements
  // =============================================================================================================================

  static void deep() throws Exception {
    System.out.println("== --deep (" + vm() + ")");
    cost(360, 200);
    Map<String, byte[]> idx = new LinkedHashMap<>();
    String t = ladder(idx, "lm11d", 11, 1000, 1000);
    Paths paths = new Paths(idx);
    Linker linker = new Linker(idx);
    long[] cpu = new long[1];
    Out o = linker.linkTimed(t, cpu);
    System.out.println("diamond ladder, n = 11, 1,000 abstract methods in A0 and 1,000 default methods in B0 (W " + wOf(idx, paths, t) + "): design: " + o + "; CPU " + bucket(cpu[0]));
  }

  /** --margin super|iface <n> <KiB>: the design's link of a chain on a fresh thread of that size, nothing else in the JVM (N2). */
  static void margin(String kind, int n, int kib) throws Exception {
    Map<String, byte[]> idx = new LinkedHashMap<>();
    String s = kind.equals("iface") ? ifaceChain(idx, "mi", n, "MarginI") : superChain(idx, "ms", n, "MarginS");
    Paths paths = new Paths(idx);
    Loader d = new Loader(idx, paths);
    onFresh(BIG, () -> Class.forName(binary(s), false, d)); // defined on a large thread; only the link on the small one
    Out o = onFresh((long) kib << 10, () -> linkClass(d, binary(s)));
    System.out.println("margin " + kind + " " + n + " (W " + wOf(idx, paths, s) + ") on " + kib + " KiB: " + o);
  }

  /** --crash <n> <step>: main today, on the CLI's thread of 1 MiB (round 1's N2: a chain defined a step at a time, then linked at once). */
  static void crash(int n, int step) throws Exception {
    Map<String, byte[]> idx = new LinkedHashMap<>();
    superChain(idx, "y", n, "Ytop");
    ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_MAXS);
    cw.visit(65, ACC_PUBLIC | ACC_SUPER, PKG + "Cr", null, "java/lang/Object", null);
    List<Integer> ms = new ArrayList<>();
    for (int i = step - 1; i < n; i += step) {
      MethodVisitor mv = cw.visitMethod(ACC_PUBLIC | ACC_STATIC, "m" + i, "(L" + PKG + "y/C" + i + ";)V", null, null);
      mv.visitCode();
      mv.visitInsn(RETURN);
      mv.visitMaxs(0, 1);
      mv.visitEnd();
      ms.add(i);
    }
    cw.visitEnd();
    idx.put(PKG + "Cr", cw.toByteArray());
    Object v = mainVerifier(idx, Set.of(PKG + "Cr"));
    Method req = v.getClass().getDeclaredMethod("require", String.class, String.class, String.class, String.class, boolean.class);
    req.setAccessible(true);
    Method ld = v.getClass().getDeclaredMethod("loadable", String.class, String.class);
    ld.setAccessible(true);
    Object[] r = new Object[1];
    Out o = onFresh(CLI, () -> {
      for (int i : ms) {
        req.invoke(v, "review.f1.Cr#m" + i, "review.f1.Cr", "m" + i, "(L" + PKG + "y/C" + i + ";)V", true);
      }
      r[0] = ld.invoke(v, "review.f1.Cr#z()V", "review.f1.Ytop");
    });
    System.out.println("crash " + n + " " + step + ": main, " + ms.size() + " L12 links of Cr then L31's check of Ytop, on a thread of 1 MiB: "
        + (o.kind().equals("links") ? "loadable is " + r[0] : o.toString()));
  }

  static void worldOne(int n, int kib) throws Exception {
    Map<String, byte[]> idx = new LinkedHashMap<>();
    String bottom = superChainField(idx, "w", n);
    System.out.println("World.resolveField over a chain of " + n + " superclasses on a thread of " + kib + " KiB (" + vm() + "): "
        + worldResolve(idx, binary(bottom), "f", "I", (long) kib << 10, 0));
  }

  static void worldLimits(int kib) throws Exception {
    for (int n : List.of(2000, 3000, 4000, 6000, 8000, 12000, 16000)) {
      Map<String, byte[]> idx = new LinkedHashMap<>();
      String bottom = superChainField(idx, "w", n);
      System.out.println("n " + n + ": " + worldResolve(idx, binary(bottom), "f", "I", (long) kib << 10, 0));
    }
  }

  // =============================================================================================================================
  // The design: G0 to G7 as written
  // =============================================================================================================================

  /** World.jdkClass's reading of "the image has n": a resource of the system class loader with the jrt protocol. */
  static final Map<String, Boolean> IMAGE = new HashMap<>();

  static boolean imageHas(String internal) {
    if (internal.equals("module-info")) {
      return false;
    }
    return IMAGE.computeIfAbsent(internal, n -> {
      URL url = ClassLoader.getSystemClassLoader().getResource(n + ".class");
      return url != null && "jrt".equals(url.getProtocol());
    });
  }

  static byte[] imageBytes(String internal) {
    try (InputStream in = ClassLoader.getSystemClassLoader().getResource(internal + ".class").openStream()) {
      return in.readAllBytes();
    } catch (IOException e) {
      throw new IllegalStateException(e);
    }
  }

  /** G4's P(X): the paths of X's supertype graph from X, read from the class files alone, by a loop; a cycle has no P. */
  static final class Paths {
    static final long CYCLE = -1;
    final Map<String, byte[]> index;
    final Map<String, Long> memo = new HashMap<>();
    final Map<String, List<String>> supers = new HashMap<>();

    Paths(Map<String, byte[]> index) {
      this.index = index;
    }

    /** X's direct superclass and superinterfaces from the class file that stands for X (the image's when the image has the name); null when there is none. */
    List<String> supersOf(String c) {
      return supers.computeIfAbsent(c, n -> {
        if (imageHas(n)) {
          return directSupers(imageBytes(n));
        }
        byte[] b = index.get(n);
        if (b == null || n.startsWith("java/")) {
          return null;
        }
        try {
          return directSupers(b);
        } catch (RuntimeException e) {
          return List.of(); // bytes that ASM cannot read: HotSpot's ClassFormatError decides the definition
        }
      });
    }

    long p(String root) {
      Long have = memo.get(root);
      if (have != null) {
        return have;
      }
      Map<String, Integer> colour = new HashMap<>();
      ArrayDeque<String> stack = new ArrayDeque<>();
      stack.push(root);
      while (!stack.isEmpty()) {
        String c = stack.peek();
        if (memo.containsKey(c)) {
          stack.pop();
          continue;
        }
        List<String> sup = supersOf(c);
        if (sup == null) {
          memo.put(c, 1L);
          stack.pop();
          continue;
        }
        Integer col = colour.get(c);
        if (col == null) {
          colour.put(c, 1);
          for (String s : sup) {
            if (!memo.containsKey(s)) {
              if (Integer.valueOf(1).equals(colour.get(s))) {
                memo.put(s, CYCLE);
              } else {
                stack.push(s);
              }
            }
          }
        } else {
          long sum = 1;
          for (String s : sup) {
            long v = memo.getOrDefault(s, CYCLE);
            if (v == CYCLE) {
              sum = CYCLE;
              break;
            }
            sum = Math.min(1L << 60, sum + v);
          }
          memo.put(c, sum);
          colour.put(c, 2);
          stack.pop();
        }
      }
      return memo.get(root);
    }
  }

  /** W over S(T): T and its class-path supertypes (the classes a link defines before the verifier asks for anything). */
  static long wOf(Map<String, byte[]> idx, Paths paths, String t) {
    long w = 0;
    for (String c : closure(idx, t)) {
      long p = paths.p(c);
      if (p == Paths.CYCLE) {
        return -1;
      }
      w += p;
    }
    return w;
  }

  /** G1 to G4: the loader of one link. Its parent is the platform loader; it answers a name as G2 says; W is G4's. */
  static final class Loader extends ClassLoader {
    final Map<String, byte[]> index;
    final Paths paths;
    long w;
    final List<String> names = new ArrayList<>();

    Loader(Map<String, byte[]> index, Paths paths) {
      super("m5t1f1-link", ClassLoader.getPlatformClassLoader());
      this.index = index;
      this.paths = paths;
    }

    String definedNames() {
      List<String> out = new ArrayList<>();
      for (String n : names) {
        out.add(simple(n));
      }
      return out.toString();
    }

    @Override
    protected Class<?> loadClass(String name, boolean resolve) throws ClassNotFoundException {
      synchronized (getClassLoadingLock(name)) {
        Class<?> c = findLoadedClass(name);
        if (c != null) {
          return c;
        }
        String in = name.replace('.', '/');
        if (imageHas(in)) {
          return getParent().loadClass(name);
        }
        if (!index.containsKey(in) || in.startsWith("java/")) {
          throw new ClassNotFoundException(name);
        }
        for (String x : workList(in)) {
          String bx = binary(x);
          if (findLoadedClass(bx) != null) {
            continue;
          }
          long p = paths.p(x);
          if (p == Paths.CYCLE) {
            throw new ClassCircularityError(x);
          }
          if (w + p > W_L) {
            throw new ClassNotFoundException(name + " (past W_L: W " + w + " + P(" + simple(x) + ") " + p + ")");
          }
          w += p;
          byte[] b = index.get(x);
          defineClass(bx, b, 0, b.length);
          names.add(x);
        }
        c = findLoadedClass(name);
        if (c == null) {
          throw new ClassNotFoundException(name);
        }
        return c;
      }
    }

    /** Post-order over the class-path supertypes that this loader has not defined (G2), with an explicit stack; a cycle fails. */
    List<String> workList(String in) {
      List<String> order = new ArrayList<>();
      Map<String, Integer> colour = new HashMap<>();
      ArrayDeque<Object[]> todo = new ArrayDeque<>();
      todo.push(new Object[] {in, false});
      while (!todo.isEmpty()) {
        Object[] top = todo.pop();
        String c = (String) top[0];
        if ((Boolean) top[1]) {
          colour.put(c, 2);
          order.add(c);
          continue;
        }
        Integer col = colour.get(c);
        if (col != null) {
          if (col == 1) {
            throw new ClassCircularityError(c);
          }
          continue;
        }
        if (findLoadedClass(binary(c)) != null || imageHas(c) || !index.containsKey(c) || c.startsWith("java/")) {
          continue;
        }
        colour.put(c, 1);
        todo.push(new Object[] {c, true});
        List<String> sup = paths.supersOf(c);
        if (sup != null) {
          for (int i = sup.size() - 1; i >= 0; i--) {
            String x = sup.get(i);
            if (Integer.valueOf(1).equals(colour.get(x))) {
              throw new ClassCircularityError(x);
            }
            if (!colour.containsKey(x)) {
              todo.push(new Object[] {x, false});
            }
          }
        }
      }
      return order;
    }
  }

  /** Link(T) with the memo (G1), G0's measurement, G3's thread, G5's kinds and G6's rule; L12 at the class with G2's name rule. */
  static final class Linker {
    final Map<String, byte[]> index;
    final Paths paths;
    final Map<String, Out> memo = new HashMap<>();
    boolean applyG0 = true;
    int asks;
    int links;
    Loader last;

    Linker(Map<String, byte[]> index) {
      this.index = index;
      this.paths = new Paths(index);
    }

    String lastDefined() {
      return last == null ? "[]" : last.definedNames();
    }

    int lastCount() {
      return last == null ? 0 : last.names.size();
    }

    Out link(String t) {
      asks++;
      Out have = memo.get(t);
      if (have != null) {
        return have;
      }
      links++;
      Out o = linkOn(t, FRESH, null);
      if (!o.kind().equals("tool")) {
        memo.put(t, o);
      }
      return o;
    }

    Out linkTimed(String t, long[] cpu) {
      return linkOn(t, FRESH, cpu);
    }

    /** L12: the class, not the method; a failure of the tool when the image has C's name. */
    Out l12(String c) {
      if (imageHas(c)) {
        return new Out("tool", "L12: the image has C's name, the program runs the image's class", "");
      }
      return link(c);
    }

    Out linkOn(String t, long stack, long[] cpu) {
      // G6 as the person's code changed it (round 3): decided first, from the class files, before G0's measurement is read and
      // before G2 defines anything (L12's Link(T): "The JVM's choice is decided first, before reading the JVM measurement"; R3-N2's
      // words; round 3's set took G0 first, both orders being sound).
      List<String> v50 = fifty(index, t);
      if (!v50.isEmpty()) {
        return new Out("choice", "V(T) holds " + String.join(", ", v50), "G6");
      }
      if (applyG0 && G0.problem() != null) {
        return new Out("tool", "G0: " + G0.problem(), "");
      }
      Loader d = new Loader(index, paths);
      last = d;
      ThreadMXBean mx = ManagementFactory.getThreadMXBean();
      return onFresh(stack, () -> {
        long t0 = cpu == null ? 0 : mx.getCurrentThreadCpuTime();
        try {
          linkClass(d, binary(t));
        } finally {
          if (cpu != null) {
            cpu[0] = mx.getCurrentThreadCpuTime() - t0;
          }
        }
      });
    }
  }

  /** G0: L12's two measurements, by this file's own canary ({@link #canary}), and L38.4's closed list over the JVM's input arguments. */
  static final class G0 {
    static final List<Pattern> LIST = List.of(
        Pattern.compile("-XX:TieredStopAtLevel=1|-XX:\\+UseSerialGC|-XX:-UsePerfData|-Xint|-ea|-enableassertions|-da|-disableassertions"),
        Pattern.compile("-X(mx|ms|ss)[1-9][0-9]*[kKmMgG]?"),
        Pattern.compile("-XX:ActiveProcessorCount=[1-9][0-9]*"),
        Pattern.compile("-D(achates\\.spec|achates\\.lift\\.reviewed|achates\\.lift\\.reviewed\\.m2|org\\.gradle\\.internal\\.worker\\.tmpdir|achates\\.lean\\.dir"
            + "|achates\\.emit\\.m2|achates\\.structure\\.reviewed\\.m2|achates\\.structure\\.reviewed\\.m3|achates\\.repo|achates\\.ownership|achates\\.emit\\.reserved"
            + "|achates\\.golden\\.ir|inputs|steps)=.*", Pattern.DOTALL),
        Pattern.compile("-Dachates\\.emit\\.regenerate=(true|false)"),
        Pattern.compile("-Dfile\\.encoding=UTF-8|-Duser\\.country=US|-Duser\\.language=en|-Duser\\.variant|-Duser\\.variant="));
    private static String self;
    private static boolean measured;

    static List<String> outsideList(List<String> args) {
      List<String> out = new ArrayList<>();
      for (String a : args) {
        boolean ok = false;
        for (Pattern p : LIST) {
          ok |= p.matcher(a).matches();
        }
        if (!ok) {
          out.add(a);
        }
      }
      return out;
    }

    static synchronized String selfProblem() {
      if (!measured) {
        measured = true;
        self = canary();
      }
      return self;
    }

    /**
     * G0's first two checks as L12 words them ("linking rejects a generated invalid class with the form's VerifyError, runs no
     * initializer"), with this file's own canary (step 1a4: main's Self now holds the list too, so the design no longer reads it):
     * by the form (Class.forName without initialization, then getClass resolved with MethodHandles) on a fresh 8 MiB thread, a class
     * whose method does not verify ends with a ReflectiveOperationException whose immediate cause is a VerifyError, a sound class
     * links, and neither initializer (each sets a property of a fresh name) ran.
     */
    static String canary() {
      String key = "m5t1f1.canary." + Long.toHexString(System.nanoTime());
      try {
        Map<String, byte[]> idx = new LinkedHashMap<>();
        idx.put("m5t1f1/canary/Broken", canaryClass("m5t1f1/canary/Broken", key + ".broken", true));
        idx.put("m5t1f1/canary/Sound", canaryClass("m5t1f1/canary/Sound", key + ".sound", false));
        Throwable[] bad = new Throwable[1];
        Throwable[] good = new Throwable[1];
        onFresh(FRESH, () -> {
          try {
            linkClass(new Plain(idx), "m5t1f1.canary.Broken");
          } catch (Throwable e) {
            bad[0] = e;
          }
          try {
            linkClass(new Plain(idx), "m5t1f1.canary.Sound");
          } catch (Throwable e) {
            good[0] = e;
          }
        });
        if (bad[0] == null) {
          return "the JVM links a class that does not verify";
        }
        if (!(bad[0] instanceof ReflectiveOperationException) || !(bad[0].getCause() instanceof VerifyError)) {
          return "the check class failed for another reason than the verifier: " + bad[0];
        }
        if (good[0] != null) {
          return "the sound check class failed to link: " + good[0];
        }
        if (System.getProperty(key + ".broken") != null || System.getProperty(key + ".sound") != null) {
          return "linking ran an initializer";
        }
        return null;
      } catch (Throwable e) {
        return "the check could not run: " + e;
      } finally {
        System.clearProperty(key + ".broken");
        System.clearProperty(key + ".sound");
      }
    }

    static byte[] canaryClass(String name, String property, boolean bad) {
      ClassWriter cw = new ClassWriter(0);
      cw.visit(V21, ACC_PUBLIC | ACC_SUPER, name, null, "java/lang/Object", null);
      MethodVisitor mv = cw.visitMethod(ACC_STATIC, "<clinit>", "()V", null, null);
      mv.visitCode();
      mv.visitLdcInsn(property);
      mv.visitLdcInsn("ran");
      mv.visitMethodInsn(INVOKESTATIC, "java/lang/System", "setProperty", "(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;", false);
      mv.visitInsn(POP);
      mv.visitInsn(RETURN);
      mv.visitMaxs(2, 0);
      mv.visitEnd();
      if (bad) {
        mv = cw.visitMethod(ACC_PUBLIC | ACC_STATIC, "bad", "()I", null, null);
        mv.visitCode();
        mv.visitInsn(LCONST_0);
        mv.visitInsn(IRETURN); // a long returned as an int: the type checker rejects it
        mv.visitMaxs(2, 0);
        mv.visitEnd();
      }
      cw.visitEnd();
      return cw.toByteArray();
    }

    static String problem() {
      String s = selfProblem();
      if (s != null) {
        return "the canary: " + s.replaceAll("[(].*", "").trim();
      }
      List<String> bad = outsideList(ManagementFactory.getRuntimeMXBean().getInputArguments());
      return bad.isEmpty() ? null : "arguments outside L38.4's list";
    }

    static String line() {
      List<String> bad = outsideList(ManagementFactory.getRuntimeMXBean().getInputArguments());
      return (selfProblem() == null ? "the canary ok" : "the canary reports a problem") + ", arguments outside L38.4's list: " + (bad.isEmpty() ? "none" : bad);
    }
  }

  /** The JVM's view: a class defined when the JVM asks for it (nested), as an application loader does. */
  static final class Plain extends ClassLoader {
    final Map<String, byte[]> index;
    final List<String> names = new ArrayList<>();

    Plain(Map<String, byte[]> index) {
      super("m5t1f1-plain", ClassLoader.getPlatformClassLoader());
      this.index = index;
    }

    String definedNames() {
      List<String> out = new ArrayList<>();
      for (String n : names) {
        out.add(simple(n));
      }
      return out.toString();
    }

    @Override
    protected Class<?> findClass(String name) throws ClassNotFoundException {
      byte[] b = index.get(name.replace('.', '/'));
      if (b == null) {
        throw new ClassNotFoundException(name);
      }
      Class<?> c = defineClass(name, b, 0, b.length);
      names.add(name.replace('.', '/'));
      return c;
    }
  }

  /**
   * What a link gives: links; not (not linked, by G5's two kinds or G6); tool (the tool's). {@code thrown} names the kind at the top of
   * the thread, {@code under} the first LinkageError, ClassNotFoundException or VirtualMachineError in its chain of causes (the kind
   * the pinned JVM gave). G5 is read with the cause of a ReflectiveOperationException unwrapped (MethodHandles' resolution wraps the
   * JVM's LinkageError in an IllegalAccessException); the kinds probe prints both readings.
   */
  record Out(String kind, String text, String thrown, String under) {
    Out(String kind, String text, String thrown) {
      this(kind, text, thrown, thrown);
    }

    @Override
    public String toString() {
      return switch (kind) {
        case "links" -> "links";
        case "not" -> "not linked (" + text + ")";
        case "choice" -> "the JVM's choice (" + text + ")";
        default -> "the tool's (" + text + ")";
      };
    }
  }

  interface Task {
    void run() throws Throwable;
  }

  static Out onFresh(long stack, Task task) {
    Throwable[] thrown = new Throwable[1];
    Thread t = new Thread(null, () -> {
      try {
        task.run();
      } catch (Throwable e) {
        thrown[0] = e;
      }
    }, "m5t1f1-link", stack);
    t.start();
    boolean interrupted = false;
    while (true) {
      try {
        t.join();
        break;
      } catch (InterruptedException e) {
        interrupted = true;
      }
    }
    if (interrupted) {
      Thread.currentThread().interrupt();
      return new Out("tool", "an interrupted wait", "InterruptedException");
    }
    return classify(thrown[0]);
  }

  static void deepThen(int depth, Task task) throws Throwable {
    if (depth == 0) {
      task.run();
    } else {
      deepThen(depth - 1, task);
    }
  }

  /** G5: the kind at the top of the thread, and the chain of causes and suppressed exceptions below it. */
  static Out classify(Throwable t) {
    if (t == null) {
      return new Out("links", "", "none");
    }
    Throwable vme = findVme(t, new IdentityHashMap<>());
    String top = t.getClass().getSimpleName();
    if (vme != null) {
      return new Out("tool", "a " + vme.getClass().getSimpleName() + (vme == t ? "" : " under " + top), top, vme.getClass().getSimpleName());
    }
    Throwable u = t;
    if (t instanceof ReflectiveOperationException && !(t instanceof ClassNotFoundException) && t.getCause() != null) {
      u = t.getCause(); // MethodHandles' resolution: an IllegalAccessException or NoSuchMethodException over the JVM's LinkageError
    }
    String under = u.getClass().getSimpleName();
    if (u instanceof LinkageError) {
      String text = under;
      for (Throwable c = u; c != null; c = c.getCause()) {
        if (c instanceof ClassNotFoundException && String.valueOf(c.getMessage()).contains("past W_L")) {
          text = "past W_L, " + under;
        }
      }
      return new Out("not", text, top, under);
    }
    if (u instanceof ClassNotFoundException) {
      return new Out("not", String.valueOf(u.getMessage()).contains("past W_L") ? "past W_L, T's own load" : "T's own load: ClassNotFoundException", top, under);
    }
    return new Out("tool", top, top, under);
  }

  static Throwable findVme(Throwable t, Map<Throwable, Boolean> seen) {
    if (t == null || seen.put(t, true) != null) {
      return null;
    }
    if (t instanceof VirtualMachineError) {
      return t;
    }
    Throwable c = findVme(t.getCause(), seen);
    if (c != null) {
      return c;
    }
    for (Throwable s : t.getSuppressed()) {
      Throwable v = findVme(s, seen);
      if (v != null) {
        return v;
      }
    }
    return null;
  }

  /** As achates.lift.JvmVerifier.link, for a static method (main's L12). */
  static void link(ClassLoader loader, String className, String method, String descriptor) throws ReflectiveOperationException {
    Class<?> c = Class.forName(className, false, loader);
    MethodHandles.Lookup lookup = MethodHandles.privateLookupIn(c, MethodHandles.lookup());
    MethodType type = MethodType.fromMethodDescriptorString(descriptor, loader);
    lookup.findStatic(c, method, type);
  }

  /** As achates.lift.JvmVerifier.linkClass: the design's Link(T). */
  static void linkClass(ClassLoader loader, String className) throws ReflectiveOperationException {
    Class<?> c = Class.forName(className, false, loader);
    MethodHandles.Lookup lookup = c.getClassLoader() == loader
        ? MethodHandles.privateLookupIn(c, MethodHandles.lookup()) : MethodHandles.publicLookup();
    lookup.findVirtual(c, "getClass", MethodType.methodType(Class.class));
  }

  static String jvm(Map<String, byte[]> idx, String target, String[] l12) {
    return jvmWith(new Plain(idx), target, l12);
  }

  /** The pinned JVM's link of the class (linkClass, as the design's Link(T) and the program's own linking of C); {@code l12} is unused. */
  static String jvmWith(Plain p, String target, String[] l12) {
    Out o = onFresh(BIG, () -> linkClass(p, binary(target)));
    return o.kind().equals("links") ? "links" : o.under();
  }

  /** Runs {@code owner.name()I} in a plain loader (the program's JVM, in process). */
  static String run(Map<String, byte[]> idx, String owner, String name) {
    Object[] r = new Object[1];
    Out o = onFresh(BIG, () -> {
      Class<?> c = Class.forName(binary(owner), true, new Plain(idx));
      r[0] = c.getMethod(name).invoke(null);
    });
    return o.kind().equals("links") ? "returns " + r[0] : "throws " + o.under();
  }

  /** Runs q0 .. q(n-1) of a query class in one plain loader. */
  static Map<String, String> runAll(Map<String, byte[]> idx, String owner, int n) {
    Map<String, String> out = new LinkedHashMap<>();
    Plain p = new Plain(idx);
    onFresh(BIG, () -> {
      Class<?> c = Class.forName(binary(owner), true, p);
      for (int i = 0; i < n; i++) {
        try {
          out.put("q" + i, "returns " + c.getMethod("q" + i).invoke(null));
        } catch (InvocationTargetException e) {
          out.put("q" + i, "throws " + e.getCause().getClass().getSimpleName());
        }
      }
    });
    return out;
  }

  /** The program's JVM: a child JVM whose application loader holds the class path (a directory with the index's class files). */
  static Map<String, String> child(Map<String, byte[]> idx, List<String> calls) throws Exception {
    Path dir = Files.createTempDirectory("m5t1f1-cp");
    for (Map.Entry<String, byte[]> e : idx.entrySet()) {
      Path p = dir.resolve(e.getKey() + ".class");
      Files.createDirectories(p.getParent());
      Files.write(p, e.getValue());
    }
    List<String> cmd = new ArrayList<>(List.of(Path.of(System.getProperty("java.home"), "bin", "java").toString(), "-XX:ActiveProcessorCount=1",
        "-XX:+UseSerialGC", "-XX:-UsePerfData", "-cp", dir + java.io.File.pathSeparator + System.getProperty("java.class.path"), Run.class.getName()));
    cmd.addAll(calls);
    Process pr = new ProcessBuilder(cmd).redirectError(ProcessBuilder.Redirect.DISCARD).start();
    String out = new String(pr.getInputStream().readAllBytes(), StandardCharsets.UTF_8);
    pr.waitFor();
    Map<String, String> m = new LinkedHashMap<>();
    for (String line : out.split("\n")) {
      int i = line.indexOf(": ");
      if (i > 0) {
        m.put(line.substring(0, i), line.substring(i + 2));
      }
    }
    for (String c : calls) {
      m.putIfAbsent(c, "no output (exit " + pr.exitValue() + ")");
    }
    deleteTree(dir);
    return m;
  }

  static void deleteTree(Path dir) throws IOException {
    try (var s = Files.walk(dir)) {
      for (Path p : s.sorted(java.util.Comparator.reverseOrder()).toList()) {
        Files.deleteIfExists(p);
      }
    }
  }

  /** The child's main: calls each {@code owner#method} and prints what it gives. */
  public static final class Run {
    public static void main(String[] args) {
      for (String a : args) {
        int h = a.indexOf('#');
        String out;
        try {
          Object r = Class.forName(a.substring(0, h)).getMethod(a.substring(h + 1)).invoke(null);
          out = "returns " + r;
        } catch (InvocationTargetException e) {
          out = "throws " + e.getCause().getClass().getName();
        } catch (Throwable t) {
          out = "throws " + t.getClass().getName();
        }
        System.out.println(a + ": " + out);
      }
    }
  }

  // =============================================================================================================================
  // The product, by reflection: main's JvmVerifier, World and Lifter
  // =============================================================================================================================

  static Map<String, byte[]> binaryKeys(Map<String, byte[]> idx) {
    Map<String, byte[]> m = new LinkedHashMap<>();
    idx.forEach((k, v) -> m.put(binary(k), v));
    return m;
  }

  static Object classPath(Map<String, byte[]> idx) throws Exception {
    Class<?> cp = Class.forName("achates.lift.ClassPath");
    return cp.getMethod("ofClasses", Map.class).invoke(null, binaryKeys(idx));
  }

  static Object mainVerifier(Map<String, byte[]> idx, Set<String> known) throws Exception {
    Class<?> v = Class.forName("achates.lift.JvmVerifier");
    Constructor<?> k = v.getDeclaredConstructor(Class.forName("achates.lift.ClassPath"), Map.class);
    k.setAccessible(true);
    Map<String, byte[]> kn = new LinkedHashMap<>();
    for (String c : known) {
      kn.put(binary(c), idx.get(c));
    }
    return k.newInstance(classPath(idx), kn);
  }

  static String mainRequire(Map<String, byte[]> idx, Set<String> known, String c, String[] l12, long stack, int depth) throws Exception {
    return mainRequireWith(mainVerifier(idx, known), c, l12, stack, depth);
  }

  /**
   * Main's L12 as the lifter runs it since step 1: step 1's class row first (JvmVerifier.verifierChoice, Refusal.classReason), then
   * require for a class the row lets through.
   */
  static String mainRequireWith(Object v, String c, String[] l12, long stack, int depth) throws Exception {
    Method m = v.getClass().getDeclaredMethod("require", String.class, String.class, String.class, String.class, boolean.class);
    m.setAccessible(true);
    Method choice = v.getClass().getDeclaredMethod("verifierChoice", String.class);
    choice.setAccessible(true);
    String[] failure = new String[1];
    boolean[] row = new boolean[1];
    Out o = onFresh(stack, () -> deepThen(depth, () -> {
      try {
        if (Boolean.TRUE.equals(choice.invoke(v, binary(c)))) {
          row[0] = true;
          return;
        }
        m.invoke(v, binary(c) + "#" + l12[0] + l12[1], binary(c), l12[0], l12[1], true);
      } catch (InvocationTargetException e) {
        Throwable lf = e.getCause();
        if (!lf.getClass().getSimpleName().equals("LiftFailure")) {
          throw lf;
        }
        Throwable shown = lf.getCause();
        for (Throwable x = shown; x != null; x = x.getCause()) {
          if (x instanceof LinkageError || x instanceof VirtualMachineError) {
            shown = x;
            break;
          }
        }
        failure[0] = shown == null ? "LiftFailure" : shown.getClass().getSimpleName();
      }
    }));
    if (!o.kind().equals("links")) {
      return o.toString();
    }
    if (row[0]) {
      return "refused VERIFIER_CHOICE, no at, by step 1's class row";
    }
    return failure[0] == null ? "links" : "a failure of the tool (" + failure[0] + ")";
  }

  /**
   * Main's L31 and L32 as the lifter runs them since step 1 (Refusal.linkReason): Link(T)'s outcome the JVM's choice gives
   * VERIFIER_CHOICE at the instruction; otherwise loadable.
   */
  static String mainLoadable(Map<String, byte[]> idx, Set<String> known, String t, long stack, int depth) throws Exception {
    Object v = mainVerifier(idx, known);
    Method m = v.getClass().getDeclaredMethod("loadable", String.class, String.class);
    m.setAccessible(true);
    Method link = v.getClass().getDeclaredMethod("link", String.class);
    link.setAccessible(true);
    Object[] r = new Object[1];
    Out o = onFresh(stack, () -> deepThen(depth, () -> {
      Object result = link.invoke(v, binary(t));
      Method outcome = result.getClass().getDeclaredMethod("outcome");
      outcome.setAccessible(true);
      if (String.valueOf(outcome.invoke(result)).equals("CHOICE")) {
        r[0] = "choice";
        return;
      }
      r[0] = m.invoke(v, "review.f1.X#x()V", binary(t));
    }));
    if (!o.kind().equals("links")) {
      return "throws " + o.under();
    }
    if ("choice".equals(r[0])) {
      return "VERIFIER_CHOICE at the instruction";
    }
    return Boolean.TRUE.equals(r[0]) ? "links" : "refused (loadable is false)";
  }

  static Object world(Map<String, byte[]> idx) throws Exception {
    Class<?> w = Class.forName("achates.lift.World");
    Constructor<?> k = w.getDeclaredConstructor(Class.forName("achates.lift.ClassPath"), boolean.class);
    k.setAccessible(true);
    return k.newInstance(classPath(idx), true);
  }

  static String worldResolve(Map<String, byte[]> idx, String owner, String name, String desc, long stack, int depth) throws Exception {
    Object world = world(idx);
    Method m = world.getClass().getDeclaredMethod("resolveField", String.class, String.class, String.class);
    m.setAccessible(true);
    Object[] r = new Object[1];
    Out o = onFresh(stack, () -> deepThen(depth, () -> r[0] = m.invoke(world, owner.replace('.', '/'), name, desc)));
    if (!o.kind().equals("links")) {
      return "throws " + o.under();
    }
    String s = String.valueOf(r[0]);
    return s.contains("found=Optional[") ? "found" : "not found";
  }

  /** The declaring class that main's World.resolveField names, or "none". */
  static String worldDeclaring(Map<String, byte[]> idx, String owner, String name, String desc) throws Exception {
    Object world = world(idx);
    Method m = world.getClass().getDeclaredMethod("resolveField", String.class, String.class, String.class);
    m.setAccessible(true);
    Object res = m.invoke(world, owner, name, desc);
    Method fm = res.getClass().getMethod("found");
    fm.setAccessible(true);
    Optional<?> found = (Optional<?>) fm.invoke(res);
    if (found.isEmpty()) {
      return "none";
    }
    Object ref = found.get();
    Method dm = ref.getClass().getMethod("declaring");
    dm.setAccessible(true);
    Object node = dm.invoke(ref);
    return simple((String) node.getClass().getField("name").get(node));
  }

  /** G7's loop: JVMS 5.4.3.2's order over the index (image classes read from the image), with an explicit stack and a seen set. */
  static String loopResolve(Map<String, byte[]> idx, String owner, String name, String desc) {
    Set<String> seen = new HashSet<>();
    ArrayDeque<Object[]> stack = new ArrayDeque<>();
    stack.push(new Object[] {owner, -1});
    while (!stack.isEmpty()) {
      Object[] top = stack.peek();
      String c = (String) top[0];
      int next = (Integer) top[1];
      byte[] b = imageHas(c) ? imageBytes(c) : idx.get(c);
      if (b == null) {
        stack.pop();
        continue;
      }
      ClassReader r = new ClassReader(b);
      if (next == -1) {
        stack.pop();
        if (!seen.add(c)) {
          continue;
        }
        if (hasField(r, name, desc)) {
          return simple(c);
        }
        stack.push(new Object[] {c, 0});
        continue;
      }
      String[] ifs = r.getInterfaces();
      if (next < ifs.length) {
        top[1] = next + 1;
        stack.push(new Object[] {ifs[next], -1});
      } else {
        stack.pop();
        if (r.getSuperName() != null) {
          stack.push(new Object[] {r.getSuperName(), -1});
        }
      }
    }
    return "none";
  }

  static boolean hasField(ClassReader r, String name, String desc) {
    boolean[] has = new boolean[1];
    r.accept(new org.objectweb.asm.ClassVisitor(ASM9) {
      @Override
      public org.objectweb.asm.FieldVisitor visitField(int access, String n, String d, String sig, Object value) {
        has[0] |= n.equals(name) && d.equals(desc);
        return null;
      }
    }, ClassReader.SKIP_CODE);
    return has[0];
  }

  /** The class whose id a getstatic returned (each candidate's f holds its id), or "none" for a NoSuchFieldError. */
  static String declaringByValue(Map<String, byte[]> idx, String ran) {
    if (!ran.startsWith("returns ")) {
      return ran.contains("NoSuchFieldError") ? "none" : ran;
    }
    int v = Integer.parseInt(ran.substring("returns ".length()));
    for (Map.Entry<String, byte[]> e : idx.entrySet()) {
      Object[] value = new Object[1];
      new ClassReader(e.getValue()).accept(new org.objectweb.asm.ClassVisitor(ASM9) {
        @Override
        public org.objectweb.asm.FieldVisitor visitField(int access, String n, String d, String sig, Object val) {
          if (n.equals("f") && d.equals("I")) {
            value[0] = val;
          }
          return null;
        }
      }, ClassReader.SKIP_CODE);
      if (Integer.valueOf(v).equals(value[0])) {
        return simple(e.getKey());
      }
    }
    return "value " + v + " of no class";
  }

  /** The product lifter (Lifter.liftBlocks, the assembler's compiler) on a thread of {@code stack}, {@code depth} frames deep. */
  static String lift(Map<String, byte[]> idx, String id, long stack, int depth) throws Exception {
    return lift(idx, id, stack, depth, false);
  }

  static String lift(Map<String, byte[]> idx, String id, long stack, int depth, boolean closure) throws Exception {
    Class<?> lifter = Class.forName("achates.lift.Lifter");
    Class<?> compiler = Class.forName("achates.ir.Ir$Compiler");
    Method m = lifter.getMethod("liftBlocks", Class.forName("achates.lift.ClassPath"), Collection.class, compiler, boolean.class);
    Object cp = classPath(idx);
    @SuppressWarnings({"unchecked", "rawtypes"})
    Object asm = Enum.valueOf((Class) compiler, "assembler");
    Object[] r = new Object[1];
    Throwable[] err = new Throwable[1];
    onFresh(stack, () -> deepThen(depth, () -> {
      try {
        r[0] = m.invoke(null, cp, List.of(id), asm, closure);
      } catch (InvocationTargetException e) {
        err[0] = e.getCause();
      }
    }));
    if (err[0] != null) {
      Throwable e = err[0];
      if (e.getClass().getSimpleName().equals("LiftFailure")) {
        Throwable k = e.getCause();
        for (Throwable x = k; x != null; x = x.getCause()) {
          if (x instanceof LinkageError || x instanceof VirtualMachineError) {
            k = x;
            break;
          }
        }
        String where = "";
        if (k instanceof StackOverflowError) {
          int n = 0;
          for (StackTraceElement f : k.getStackTrace()) {
            if (f.getClassName().equals("achates.lift.World") && f.getMethodName().equals("lookup")) {
              n++;
            }
          }
          where = n >= 1000 ? ", 1,000 or more of the overflow's first 1,024 frames World.lookup" : ", the overflow elsewhere";
        }
        return "a failure of the tool (" + (k == null ? "LiftFailure" : k.getClass().getSimpleName()) + where + ")";
      }
      return "throws " + e.getClass().getSimpleName();
    }
    if (r[0] == null) {
      return "no result (the caller's own frames overflowed)";
    }
    List<?> methods = (List<?>) r[0];
    Object first = null;
    for (Object x : methods) {
      if (x.toString().contains(id)) {
        first = x;
        break;
      }
    }
    if (first == null) {
      return "no record of " + id;
    }
    if (first.getClass().getSimpleName().equals("Refused")) {
      String s = first.toString();
      int i = s.indexOf("reasons=");
      List<String> codes = new ArrayList<>();
      java.util.regex.Matcher mm = java.util.regex.Pattern.compile("code=([A-Z_]+), detail=Optional(?:\\[([^\\]]*)\\]|\\.empty)").matcher(s);
      while (mm.find()) {
        codes.add(mm.group(1) + (mm.group(2) == null ? "" : ":" + mm.group(2)));
      }
      return "refused " + (codes.isEmpty() ? s.substring(Math.max(0, i)) : String.join(", ", codes));
    }
    return "lifted";
  }

  // =============================================================================================================================
  // Class files
  // =============================================================================================================================

  static byte[] type(int version, String name, String sup, List<String> ifaces, boolean iface, boolean ctor) {
    ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_MAXS);
    cw.visit(version, ACC_PUBLIC | (iface ? ACC_INTERFACE | ACC_ABSTRACT : ACC_SUPER), name, null, sup, ifaces.toArray(new String[0]));
    if (ctor && !iface) {
      ctor(cw, sup);
    }
    cw.visitEnd();
    return cw.toByteArray();
  }

  static void ctor(ClassWriter cw, String sup) {
    MethodVisitor mv = cw.visitMethod(ACC_PUBLIC, "<init>", "()V", null, null);
    mv.visitCode();
    mv.visitVarInsn(ALOAD, 0);
    mv.visitMethodInsn(INVOKESPECIAL, sup, "<init>", "()V", false);
    mv.visitInsn(RETURN);
    mv.visitMaxs(0, 0);
    mv.visitEnd();
  }

  /** {@code public class name extends sup implements ifaces { public int f; [public name() {}] public static int m() { return 1; } }}. */
  static byte[] subject(int version, String name, String sup, List<String> ifaces, boolean withCtor) {
    ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_MAXS);
    cw.visit(version, ACC_PUBLIC | ACC_SUPER, name, null, sup, ifaces.toArray(new String[0]));
    cw.visitField(ACC_PUBLIC, "f", "I", null, null).visitEnd();
    if (withCtor) {
      ctor(cw, sup);
    }
    MethodVisitor mv = cw.visitMethod(ACC_PUBLIC | ACC_STATIC, "m", "()I", null, null);
    mv.visitCode();
    mv.visitInsn(ICONST_1);
    mv.visitInsn(IRETURN);
    mv.visitMaxs(0, 0);
    mv.visitEnd();
    cw.visitEnd();
    return cw.toByteArray();
  }

  /** {@code public final class name {}} with a constructor. */
  static byte[] withFinal(String name) {
    ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_MAXS);
    cw.visit(65, ACC_PUBLIC | ACC_FINAL | ACC_SUPER, name, null, "java/lang/Object", null);
    ctor(cw, "java/lang/Object");
    cw.visitEnd();
    return cw.toByteArray();
  }

  /** A package-private class with a public constructor. */
  static byte[] packagePrivate(String name) {
    ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_MAXS);
    cw.visit(65, ACC_SUPER, name, null, "java/lang/Object", null);
    ctor(cw, "java/lang/Object");
    cw.visitEnd();
    return cw.toByteArray();
  }

  /** {@code public class name { public name() {} static int bad() { <iconst_1; areturn> } public static int m() { return 1; } }}: loads, does not verify. */
  static byte[] badClass(String name) {
    ClassWriter cw = new ClassWriter(0);
    cw.visit(65, ACC_PUBLIC | ACC_SUPER, name, null, "java/lang/Object", null);
    MethodVisitor mv = cw.visitMethod(ACC_PUBLIC, "<init>", "()V", null, null);
    mv.visitCode();
    mv.visitVarInsn(ALOAD, 0);
    mv.visitMethodInsn(INVOKESPECIAL, "java/lang/Object", "<init>", "()V", false);
    mv.visitInsn(RETURN);
    mv.visitMaxs(1, 1);
    mv.visitEnd();
    mv = cw.visitMethod(ACC_STATIC, "bad", "()I", null, null);
    mv.visitCode();
    mv.visitInsn(ICONST_1);
    mv.visitInsn(ARETURN);
    mv.visitMaxs(1, 0);
    mv.visitEnd();
    mv = cw.visitMethod(ACC_PUBLIC | ACC_STATIC, "m", "()I", null, null);
    mv.visitCode();
    mv.visitInsn(ICONST_1);
    mv.visitInsn(IRETURN);
    mv.visitMaxs(1, 0);
    mv.visitEnd();
    cw.visitEnd();
    return cw.toByteArray();
  }

  /** An interface whose default method does not verify (BadIfc) and one with a static method s()I (GoodIfc). */
  static byte[] badInterface(String name) {
    ClassWriter cw = new ClassWriter(0);
    cw.visit(65, ACC_PUBLIC | ACC_INTERFACE | ACC_ABSTRACT, name, null, "java/lang/Object", null);
    MethodVisitor mv = cw.visitMethod(ACC_PUBLIC, "d", "()V", null, null);
    mv.visitCode();
    mv.visitInsn(ICONST_1);
    mv.visitInsn(IRETURN);
    mv.visitMaxs(1, 1);
    mv.visitEnd();
    cw.visitEnd();
    return cw.toByteArray();
  }

  static byte[] goodInterface(String name) {
    ClassWriter cw = new ClassWriter(0);
    cw.visit(65, ACC_PUBLIC | ACC_INTERFACE | ACC_ABSTRACT, name, null, "java/lang/Object", null);
    MethodVisitor mv = cw.visitMethod(ACC_PUBLIC | ACC_STATIC, "s", "()I", null, null);
    mv.visitCode();
    mv.visitInsn(ICONST_1);
    mv.visitInsn(IRETURN);
    mv.visitMaxs(1, 0);
    mv.visitEnd();
    cw.visitEnd();
    return cw.toByteArray();
  }

  /** A class of static methods {@code name(desc)}, each returning 1 (the descriptors name classes the method never uses). */
  static byte[] methods(String name, Map<String, String> ms) {
    ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_MAXS);
    cw.visit(65, ACC_PUBLIC | ACC_SUPER, name, null, "java/lang/Object", null);
    for (Map.Entry<String, String> e : ms.entrySet()) {
      MethodVisitor mv = cw.visitMethod(ACC_PUBLIC | ACC_STATIC, e.getKey(), e.getValue(), null, null);
      mv.visitCode();
      mv.visitInsn(ICONST_1);
      mv.visitInsn(IRETURN);
      mv.visitMaxs(0, 0);
      mv.visitEnd();
    }
    cw.visitEnd();
    return cw.toByteArray();
  }

  /** {@code public class Call { public static int c<k>() { return Desc.m<k>(null); } }} for each method of Desc. */
  static byte[] caller(String name, String desc, Map<String, String> ms) {
    ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_MAXS);
    cw.visit(65, ACC_PUBLIC | ACC_SUPER, name, null, "java/lang/Object", null);
    for (Map.Entry<String, String> e : ms.entrySet()) {
      MethodVisitor mv = cw.visitMethod(ACC_PUBLIC | ACC_STATIC, "c" + e.getKey().substring(1), "()I", null, null);
      mv.visitCode();
      mv.visitInsn(ACONST_NULL);
      mv.visitMethodInsn(INVOKESTATIC, desc, e.getKey(), e.getValue(), false);
      mv.visitInsn(IRETURN);
      mv.visitMaxs(0, 0);
      mv.visitEnd();
    }
    cw.visitEnd();
    return cw.toByteArray();
  }

  /** A chain of n superclasses under the subject: C0 extends Object, Ck extends C(k-1); the subject extends C(n-1). */
  static String superChain(Map<String, byte[]> idx, String tag, int n, String subjectName) {
    return superChainOn(idx, tag, n, "java/lang/Object", subjectName);
  }

  static String superChainOn(Map<String, byte[]> idx, String tag, int n, String root, String subjectName) {
    String prev = root;
    for (int k = 0; k < n; k++) {
      String c = PKG + tag + "/C" + k;
      idx.put(c, type(65, c, prev, List.of(), false, true));
      prev = c;
    }
    if (subjectName == null) {
      return prev;
    }
    String s = PKG + subjectName;
    idx.put(s, subject(65, s, prev, List.of(), true));
    return s;
  }

  /** A chain of n superclasses under a subject that also implements k marker interfaces (P = 2 each). */
  static String markers(Map<String, byte[]> idx, String tag, int n, int k) {
    String top = superChain(idx, tag, n, null);
    List<String> ms = new ArrayList<>();
    for (int i = 0; i < k; i++) {
      String m = PKG + tag + "/M" + i;
      idx.put(m, type(65, m, "java/lang/Object", List.of(), true, false));
      ms.add(m);
    }
    String s = PKG + tag + "/Edge";
    idx.put(s, subject(65, s, top, ms, true));
    return s;
  }

  /** A chain of n interfaces: I0, Ik extends I(k-1); the subject implements I(n-1). */
  static String ifaceChain(Map<String, byte[]> idx, String tag, int n, String subjectName) {
    String prev = null;
    for (int k = 0; k < n; k++) {
      String c = PKG + tag + "/I" + k;
      idx.put(c, type(65, c, "java/lang/Object", prev == null ? List.of() : List.of(prev), true, false));
      prev = c;
    }
    String s = PKG + subjectName;
    idx.put(s, subject(65, s, "java/lang/Object", prev == null ? List.of() : List.of(prev), true));
    return s;
  }

  /** Interfaces I1 .. In, each extending every earlier one; I1 declares a default method; the subject implements all. */
  static String allEarlier(Map<String, byte[]> idx, String tag, int n) {
    List<String> all = new ArrayList<>();
    for (int k = 1; k <= n; k++) {
      String c = PKG + tag + "/I" + k;
      ClassWriter cw = new ClassWriter(0);
      cw.visit(V1_8, ACC_PUBLIC | ACC_ABSTRACT | ACC_INTERFACE, c, null, "java/lang/Object", all.toArray(new String[0]));
      if (k == 1) {
        MethodVisitor mv = cw.visitMethod(ACC_PUBLIC, "d", "()V", null, null);
        mv.visitCode();
        mv.visitInsn(RETURN);
        mv.visitMaxs(0, 1);
        mv.visitEnd();
      }
      cw.visitEnd();
      idx.put(c, cw.toByteArray());
      all.add(c);
    }
    String s = PKG + tag + "/All";
    idx.put(s, subject(65, s, "java/lang/Object", all, true));
    return s;
  }

  /** A chain of n superclasses W0 .. W(n-1) in package tag; W0 declares the field f:I. Returns W(n-1). */
  static String superChainField(Map<String, byte[]> idx, String tag, int n) {
    String prev = "java/lang/Object";
    for (int k = 0; k < n; k++) {
      String c = PKG + tag + "/W" + k;
      ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_MAXS);
      cw.visit(65, ACC_PUBLIC | ACC_SUPER, c, null, prev, null);
      if (k == 0) {
        cw.visitField(ACC_PUBLIC, "f", "I", null, null).visitEnd();
      }
      ctor(cw, prev);
      cw.visitEnd();
      idx.put(c, cw.toByteArray());
      prev = c;
    }
    return prev;
  }

  /** {@code public class Get { public static int g(W w) { return w.f; } }}. */
  static byte[] getter(String name, String owner) {
    ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_MAXS);
    cw.visit(65, ACC_PUBLIC | ACC_SUPER, name, null, "java/lang/Object", null);
    MethodVisitor mv = cw.visitMethod(ACC_PUBLIC | ACC_STATIC, "g", "(L" + owner + ";)I", null, null);
    mv.visitCode();
    mv.visitVarInsn(ALOAD, 0);
    mv.visitFieldInsn(GETFIELD, owner, "f", "I");
    mv.visitInsn(IRETURN);
    mv.visitMaxs(0, 0);
    mv.visitEnd();
    cw.visitEnd();
    return cw.toByteArray();
  }

  /** A class whose static methods allocate the given classes: {@code static void a() { new X1(); }} (new, dup, invokespecial, pop). */
  static byte[] runner(String name, String sup, Map<String, List<String>> methods) {
    ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_MAXS);
    cw.visit(65, ACC_PUBLIC | ACC_SUPER, name, null, sup, null);
    for (Map.Entry<String, List<String>> e : new TreeMap<>(methods).entrySet()) {
      MethodVisitor mv = cw.visitMethod(ACC_PUBLIC | ACC_STATIC, e.getKey(), "()V", null, null);
      mv.visitCode();
      for (String x : e.getValue()) {
        mv.visitTypeInsn(NEW, x);
        mv.visitInsn(DUP);
        mv.visitMethodInsn(INVOKESPECIAL, x, "<init>", "()V", false);
        mv.visitInsn(POP);
      }
      mv.visitInsn(RETURN);
      mv.visitMaxs(0, 0);
      mv.visitEnd();
    }
    cw.visitEnd();
    return cw.toByteArray();
  }

  /** The classes that method {@code m} of a runner allocates, read back from its bytes (in order). */
  static List<String> news(byte[] b, String m) {
    List<String> out = new ArrayList<>();
    new ClassReader(b).accept(new org.objectweb.asm.ClassVisitor(ASM9) {
      @Override
      public MethodVisitor visitMethod(int access, String name, String desc, String sig, String[] ex) {
        if (!name.equals(m)) {
          return null;
        }
        return new MethodVisitor(ASM9) {
          @Override
          public void visitTypeInsn(int op, String type) {
            if (op == NEW) {
              out.add(type);
            }
          }
        };
      }
    }, 0);
    return out;
  }

  /** {@code public class Use2 { public static int a() { new X(); return 1; } ... }}: one method per entry, allocating its classes. */
  static byte[] users(String name, Map<String, List<String>> methods) {
    ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_MAXS);
    cw.visit(65, ACC_PUBLIC | ACC_SUPER, name, null, "java/lang/Object", null);
    for (Map.Entry<String, List<String>> e : methods.entrySet()) {
      MethodVisitor mv = cw.visitMethod(ACC_PUBLIC | ACC_STATIC, e.getKey(), "()I", null, null);
      mv.visitCode();
      for (String x : e.getValue()) {
        mv.visitTypeInsn(NEW, x);
        mv.visitInsn(DUP);
        mv.visitMethodInsn(INVOKESPECIAL, x, "<init>", "()V", false);
        mv.visitInsn(POP);
      }
      mv.visitInsn(ICONST_1);
      mv.visitInsn(IRETURN);
      mv.visitMaxs(0, 0);
      mv.visitEnd();
    }
    cw.visitEnd();
    return cw.toByteArray();
  }

  /** {@code public class Use { public static int u() { new Impl(); return 1; } }}. */
  static byte[] user(String name, String impl) {
    ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_MAXS);
    cw.visit(65, ACC_PUBLIC | ACC_SUPER, name, null, "java/lang/Object", null);
    MethodVisitor mv = cw.visitMethod(ACC_PUBLIC | ACC_STATIC, "u", "()I", null, null);
    mv.visitCode();
    mv.visitTypeInsn(NEW, impl);
    mv.visitInsn(DUP);
    mv.visitMethodInsn(INVOKESPECIAL, impl, "<init>", "()V", false);
    mv.visitInsn(POP);
    mv.visitInsn(ICONST_1);
    mv.visitInsn(IRETURN);
    mv.visitMaxs(0, 0);
    mv.visitEnd();
    cw.visitEnd();
    return cw.toByteArray();
  }

  /** BadI (65): {@code interface BadI { default void d() { <iconst_1; ireturn> } }}; with {@code good}, {@code return;}. */
  static byte[] badI(boolean good) {
    ClassWriter cw = new ClassWriter(0);
    cw.visit(65, ACC_PUBLIC | ACC_INTERFACE | ACC_ABSTRACT, PKG + "BadI", null, "java/lang/Object", null);
    MethodVisitor mv = cw.visitMethod(ACC_PUBLIC, "d", "()V", null, null);
    mv.visitCode();
    if (good) {
      mv.visitInsn(RETURN);
      mv.visitMaxs(0, 1);
    } else {
      mv.visitInsn(ICONST_1);
      mv.visitInsn(IRETURN);
      mv.visitMaxs(1, 1);
    }
    mv.visitEnd();
    cw.visitEnd();
    return cw.toByteArray();
  }

  /** M5-T1a's Fm50 family (round 3 and 4): h(Z, FmP, FmQ) returns one of them through a join; f() returns 1. */
  static byte[] failMerge(String owner, int version, boolean frames) {
    ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_MAXS | (frames ? ClassWriter.COMPUTE_FRAMES : 0)) {
      @Override
      protected String getCommonSuperClass(String a, String b) {
        return "java/lang/Object";
      }
    };
    cw.visit(version, ACC_PUBLIC | ACC_SUPER, owner, null, "java/lang/Object", null);
    ctor(cw, "java/lang/Object");
    MethodVisitor mv = cw.visitMethod(ACC_STATIC, "h", "(ZL" + PKG + "FmP;L" + PKG + "FmQ;)Ljava/lang/Object;", null, null);
    mv.visitCode();
    Label second = new Label();
    Label join = new Label();
    mv.visitVarInsn(ILOAD, 0);
    mv.visitJumpInsn(IFEQ, second);
    mv.visitVarInsn(ALOAD, 1);
    mv.visitJumpInsn(GOTO, join);
    mv.visitLabel(second);
    mv.visitVarInsn(ALOAD, 2);
    mv.visitLabel(join);
    mv.visitInsn(ARETURN);
    mv.visitMaxs(0, 0);
    mv.visitEnd();
    reader1(cw);
    cw.visitEnd();
    return cw.toByteArray();
  }

  /** M5-T1a's Fm50W (round 5): h(I)I joins with a StackMapTable frame that says local 0 is a float; f() returns 1. */
  static byte[] wrongFrame(String owner, int version) {
    ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_MAXS);
    cw.visit(version, ACC_PUBLIC | ACC_SUPER, owner, null, "java/lang/Object", null);
    ctor(cw, "java/lang/Object");
    MethodVisitor mv = cw.visitMethod(ACC_STATIC, "h", "(I)I", null, null);
    mv.visitCode();
    Label join = new Label();
    mv.visitVarInsn(ILOAD, 0);
    mv.visitJumpInsn(IFEQ, join);
    mv.visitInsn(ICONST_1);
    mv.visitInsn(IRETURN);
    mv.visitLabel(join);
    mv.visitFrame(F_NEW, 1, new Object[] {FLOAT}, 0, new Object[0]);
    mv.visitInsn(ICONST_2);
    mv.visitInsn(IRETURN);
    mv.visitMaxs(0, 0);
    mv.visitEnd();
    reader1(cw);
    cw.visitEnd();
    return cw.toByteArray();
  }

  /** An interface whose {@code <clinit>} branches with no StackMapTable: the type checker fails; at 50 HotSpot fails over. */
  static byte[] noFrameInterface(String owner, int version) {
    ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_MAXS);
    cw.visit(version, ACC_PUBLIC | ACC_INTERFACE | ACC_ABSTRACT, owner, null, "java/lang/Object", null);
    cw.visitField(ACC_PUBLIC | ACC_STATIC | ACC_FINAL, "T", "I", null, null).visitEnd();
    MethodVisitor mv = cw.visitMethod(ACC_STATIC, "<clinit>", "()V", null, null);
    mv.visitCode();
    Label join = new Label();
    mv.visitInsn(ICONST_0);
    mv.visitJumpInsn(IFEQ, join);
    mv.visitLabel(join);
    mv.visitInsn(ICONST_1);
    mv.visitFieldInsn(PUTSTATIC, owner, "T", "I");
    mv.visitInsn(RETURN);
    mv.visitMaxs(0, 0);
    mv.visitEnd();
    cw.visitEnd();
    return cw.toByteArray();
  }

  static void reader1(ClassWriter cw) {
    MethodVisitor mv = cw.visitMethod(ACC_PUBLIC | ACC_STATIC, "f", "()I", null, null);
    mv.visitCode();
    mv.visitInsn(ICONST_1);
    mv.visitInsn(IRETURN);
    mv.visitMaxs(0, 0);
    mv.visitEnd();
  }

  /** {@code public class name { static To g(From x) { return x; } public static int m() { return 1; } }}: the verifier loads both. */
  static byte[] assign(String name, String from, String to) {
    ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_MAXS);
    cw.visit(65, ACC_PUBLIC | ACC_SUPER, name, null, "java/lang/Object", null);
    MethodVisitor mv = cw.visitMethod(ACC_PUBLIC | ACC_STATIC, "g", "(L" + from + ";)L" + to + ";", null, null);
    mv.visitCode();
    mv.visitVarInsn(ALOAD, 0);
    mv.visitInsn(ARETURN);
    mv.visitMaxs(0, 0);
    mv.visitEnd();
    reader1(cw);
    cw.visitEnd();
    return cw.toByteArray();
  }

  /** F4's ladder in package tag, with {@code abstracts} abstract methods and {@code defaults} default methods in A0; returns the subject. */
  static String ladder(Map<String, byte[]> idx, String tag, int n, int abstracts, int defaults) {
    for (int k = 0; k <= n; k++) {
      for (String s : List.of("A", "B")) {
        String c = PKG + tag + "/" + s + k;
        ClassWriter cw = new ClassWriter(0);
        List<String> sup = k == 0 ? List.of() : List.of(PKG + tag + "/A" + (k - 1), PKG + tag + "/B" + (k - 1));
        cw.visit(V1_8, ACC_PUBLIC | ACC_ABSTRACT | ACC_INTERFACE, c, null, "java/lang/Object", sup.toArray(new String[0]));
        if (k == 0 && s.equals("A")) {
          for (int d = 0; d < defaults; d++) {
            MethodVisitor mv = cw.visitMethod(ACC_PUBLIC, "d" + d, "()V", null, null);
            mv.visitCode();
            mv.visitInsn(RETURN);
            mv.visitMaxs(0, 1);
            mv.visitEnd();
          }
          for (int a = 0; a < abstracts; a++) {
            cw.visitMethod(ACC_PUBLIC | ACC_ABSTRACT, "a" + a, "()V", null, null).visitEnd();
          }
        }
        cw.visitEnd();
        idx.put(c, cw.toByteArray());
      }
    }
    String subj = PKG + tag + "/Lad";
    ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_MAXS);
    cw.visit(65, ACC_PUBLIC | ACC_SUPER | ACC_ABSTRACT, subj, null, "java/lang/Object", new String[] {PKG + tag + "/A" + n, PKG + tag + "/B" + n});
    ctor(cw, "java/lang/Object");
    reader1(cw);
    cw.visitEnd();
    idx.put(subj, cw.toByteArray());
    return subj;
  }

  /** An interface with the given superinterfaces; with {@code value} > 0, {@code public static final int f = value}. */
  static void iface(Map<String, byte[]> idx, String name, List<String> sup, int value) {
    ClassWriter cw = new ClassWriter(0);
    cw.visit(65, ACC_PUBLIC | ACC_INTERFACE | ACC_ABSTRACT, name, null, "java/lang/Object", sup.toArray(new String[0]));
    if (value > 0) {
      cw.visitField(ACC_PUBLIC | ACC_STATIC | ACC_FINAL, "f", "I", null, value).visitEnd();
    }
    cw.visitEnd();
    idx.put(name, cw.toByteArray());
  }

  /** A class with a superclass and superinterfaces; {@code value} > 0 gives {@code public static final int f = value}, -1 a public instance field f. */
  static String cls(Map<String, byte[]> idx, String name, String sup, List<String> ifaces, int value) {
    ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_MAXS);
    cw.visit(65, ACC_PUBLIC | ACC_SUPER, name, null, sup, ifaces.toArray(new String[0]));
    if (value > 0) {
      cw.visitField(ACC_PUBLIC | ACC_STATIC | ACC_FINAL, "f", "I", null, value).visitEnd();
    } else if (value < 0) {
      cw.visitField(ACC_PUBLIC, "f", "I", null, null).visitEnd();
    }
    ctor(cw, sup);
    cw.visitEnd();
    idx.put(name, cw.toByteArray());
    return name;
  }

  /** {@code public class Q { public static int q<k>() { return <owners[k]>.f; } }}: getstatic, or getfield on a new owner. */
  static byte[] query(String name, List<String> owners, boolean instance) {
    ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_MAXS);
    cw.visit(65, ACC_PUBLIC | ACC_SUPER, name, null, "java/lang/Object", null);
    for (int k = 0; k < owners.size(); k++) {
      MethodVisitor mv = cw.visitMethod(ACC_PUBLIC | ACC_STATIC, "q" + k, "()I", null, null);
      mv.visitCode();
      if (instance) {
        mv.visitTypeInsn(NEW, owners.get(k));
        mv.visitInsn(DUP);
        mv.visitMethodInsn(INVOKESPECIAL, owners.get(k), "<init>", "()V", false);
        mv.visitFieldInsn(GETFIELD, owners.get(k), "f", "I");
      } else {
        mv.visitFieldInsn(GETSTATIC, owners.get(k), "f", "I");
      }
      mv.visitInsn(IRETURN);
      mv.visitMaxs(0, 0);
      mv.visitEnd();
    }
    cw.visitEnd();
    return cw.toByteArray();
  }

  // =============================================================================================================================
  // Helpers
  // =============================================================================================================================

  static List<String> directSupers(byte[] b) {
    ClassReader r = new ClassReader(b);
    List<String> out = new ArrayList<>();
    if (r.getSuperName() != null) {
      out.add(r.getSuperName());
    }
    out.addAll(List.of(r.getInterfaces()));
    return out;
  }

  /** T and its supertypes that the class path has and the image does not, transitively (G6's set, and S(T) of G4). */
  static Set<String> closure(Map<String, byte[]> idx, String t) {
    Set<String> seen = new LinkedHashSet<>();
    ArrayDeque<String> todo = new ArrayDeque<>();
    todo.add(t);
    while (!todo.isEmpty()) {
      String c = todo.poll();
      if (!idx.containsKey(c) || imageHas(c) || c.startsWith("java/") || !seen.add(c)) {
        continue;
      }
      try {
        todo.addAll(directSupers(idx.get(c)));
      } catch (RuntimeException e) {
        // bytes that ASM cannot read: nothing above them
      }
    }
    return seen;
  }

  static int major(byte[] b) {
    return b.length < 8 ? 0 : (b[6] & 0xff) << 8 | (b[7] & 0xff);
  }

  static String version(byte[] b) {
    return major(b) + "." + ((b[4] & 0xff) << 8 | (b[5] & 0xff));
  }

  static String binary(String internal) {
    return internal.replace('/', '.');
  }

  static String simple(String name) {
    String n = name.replace('.', '/');
    return n.startsWith(PKG) ? n.substring(PKG.length()) : n;
  }

  static String mib(long bytes) {
    return (bytes >> 20) + " MiB";
  }

  static String vm() {
    List<String> in = ManagementFactory.getRuntimeMXBean().getInputArguments();
    String info = System.getProperty("java.vm.info", "").split(",")[0];
    return info + (in.contains("-Xbatch") ? " -Xbatch" : "");
  }
}
