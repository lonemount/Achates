import java.lang.reflect.Method;
import java.net.URL;
import java.net.URLClassLoader;
import java.nio.file.*;
import java.util.*;
import java.util.stream.Stream;
import org.objectweb.asm.*;

/**
 * C1-S4-f1, reviewer's step 4: every class of a built-fixtures tree woven twice, by the branch's Weave and by main's
 * (a copy compiled ahead of the install), every method woven (calls on). Per method, the branch must add exactly one
 * Probe.open for each invokestatic, invokevirtual and invokeinterface whose owner Owners4's oracle calls a token, and
 * nothing else (M12-S4: a site in code no path reaches is counted apart, {@link #dead}: ASM's COMPUTE_FRAMES writes such code as
 * nop ... athrow in both weaves, so neither output holds the call or a probe for it, and both outputs are held to that);
 * both weaves must succeed or refuse alike; and every class the branch weaves must define and verify
 * on the JVM wherever main's does. Not a fixture: a driver (no marker).
 *
 *   java -cp <classes>:<install>/lib/* Sweep4 <built fixtures> <main Weave classes> <kotlin-stdlib jar> [limit]
 */
public final class Sweep4 {
  record Weaver(Method weave) {
    byte[] run(byte[] b, ClassLoader hierarchy) throws Throwable {
      try { return (byte[]) weave.invoke(null, b, Map.of(), true, hierarchy); }
      catch (java.lang.reflect.InvocationTargetException e) { throw e.getCause(); }
    }
  }

  static Weaver weaver(ClassLoader l) throws Exception {
    Method m = Class.forName("achates.evidence.Weave", true, l).getDeclaredMethod("weave", byte[].class, Map.class, boolean.class, ClassLoader.class);
    m.setAccessible(true);
    return new Weaver(m);
  }

  /** Per method: the Probe.open count, and the sites whose owner the oracle calls a token (woven methods only). */
  static Map<String, int[]> census(byte[] bytes, boolean sites) {
    var out = new TreeMap<String, int[]>();
    new ClassReader(bytes).accept(new ClassVisitor(Opcodes.ASM9) {
      @Override public MethodVisitor visitMethod(int access, String name, String desc, String s, String[] x) {
        int[] c = new int[2];
        out.put(name + desc, c);
        boolean woven = (access & (Opcodes.ACC_NATIVE | Opcodes.ACC_ABSTRACT)) == 0 && !name.equals("<clinit>");
        return new MethodVisitor(Opcodes.ASM9) {
          @Override public void visitMethodInsn(int op, String owner, String n, String d, boolean i) {
            if (owner.equals("achates/evidence/Probe") && n.equals("open")) c[0]++;
            else if (sites && woven && (op == Opcodes.INVOKESTATIC || op == Opcodes.INVOKEVIRTUAL || op == Opcodes.INVOKEINTERFACE)
                && Owners4.oracle(owner).equals("token")) c[1]++;
          }
        };
      }
    }, 0);
    return out;
  }

  /**
   * M12-S4. Per method of the unwoven class: the token sites (as {@link #census} counts them) at instructions that no path from the
   * method's first instruction reaches (ASM's Analyzer: no frame; handlers are reached from the reached instructions of their ranges).
   * Weave writes with COMPUTE_FRAMES, and ASM's writer replaces unreachable code by nop ... athrow, so a call there is in neither
   * weave's output and cannot run: it needs no token. spec.UnsupArraycopyDead (M6-F5 part 3, 934da4d05: `return` followed by
   * System.arraycopy, class version 49) has three such methods; the sweep counted their calls as sites and failed on main too.
   * A method the Analyzer cannot read has no dead site here (every site is counted as before).
   */
  static Map<String, Integer> dead(byte[] bytes) {
    var out = new TreeMap<String, Integer>();
    var cn = new org.objectweb.asm.tree.ClassNode();
    new ClassReader(bytes).accept(cn, 0);
    for (var mn : cn.methods) {
      int n = 0;
      boolean woven = (mn.access & (Opcodes.ACC_NATIVE | Opcodes.ACC_ABSTRACT)) == 0 && !mn.name.equals("<clinit>");
      if (woven && mn.instructions.size() > 0) {
        try {
          var frames = new org.objectweb.asm.tree.analysis.Analyzer<>(new org.objectweb.asm.tree.analysis.BasicInterpreter()).analyze(cn.name, mn);
          for (int i = 0; i < frames.length; i++) {
            if (frames[i] == null && mn.instructions.get(i) instanceof org.objectweb.asm.tree.MethodInsnNode call
                && (call.getOpcode() == Opcodes.INVOKESTATIC || call.getOpcode() == Opcodes.INVOKEVIRTUAL || call.getOpcode() == Opcodes.INVOKEINTERFACE)
                && !(call.owner.equals("achates/evidence/Probe") && call.name.equals("open")) && Owners4.oracle(call.owner).equals("token")) n++;
          }
        } catch (org.objectweb.asm.tree.analysis.AnalyzerException | RuntimeException e) { n = 0; }
      }
      out.put(mn.name + mn.desc, n);
    }
    return out;
  }

  /** Defines the woven class beside the unwoven others of its output and forces verification, as MonitorRun does. */
  static String verify(Path dir, Path stdlib, String internal, byte[] woven, ClassLoader probe) {
    try (var urls = new URLClassLoader(new URL[] {dir.toUri().toURL(), stdlib.toUri().toURL()}, ClassLoader.getPlatformClassLoader()) {
      @Override protected Class<?> loadClass(String n, boolean r) throws ClassNotFoundException {
        if (n.equals("achates.evidence.Probe")) return Class.forName(n, false, probe);
        if (n.equals(internal.replace('/', '.'))) {
          synchronized (getClassLoadingLock(n)) {
            Class<?> c = findLoadedClass(n);
            return c != null ? c : defineClass(n, woven, 0, woven.length);
          }
        }
        return super.loadClass(n, r);
      }
    }) {
      Class.forName(internal.replace('/', '.'), false, urls).getDeclaredMethods();
      return "ok";
    } catch (Throwable t) { return t.getClass().getName() + ": " + String.valueOf(t.getMessage()).replaceAll("\\s+", " "); }
  }

  public static void main(String[] a) throws Exception {
    Path built = Path.of(a[0]), mainClasses = Path.of(a[1]), stdlib = Path.of(a[2]);
    int limit = a.length > 3 ? Integer.parseInt(a[3]) : Integer.MAX_VALUE;
    ClassLoader self = Sweep4.class.getClassLoader();
    Weaver branch = weaver(self);
    var mainLoader = new URLClassLoader(new URL[] {mainClasses.toUri().toURL()}, self) {
      @Override protected Class<?> loadClass(String n, boolean r) throws ClassNotFoundException {
        if (n.startsWith("achates.evidence.Weave")) {
          synchronized (getClassLoadingLock(n)) { Class<?> c = findLoadedClass(n); return c != null ? c : findClass(n); }
        }
        return super.loadClass(n, r);
      }
    };
    Weaver main = weaver(mainLoader);
    if (main.weave().getDeclaringClass().getClassLoader() != mainLoader) throw new IllegalStateException("main's Weave not loaded");

    // A class's output directory is its path less its internal name's package directories.
    var dirs = new TreeSet<Path>();
    try (Stream<Path> s = Files.walk(built)) {
      for (Path p : s.filter(q -> q.toString().endsWith(".class")).toList()) {
        String internal = new ClassReader(Files.readAllBytes(p)).getClassName();
        Path d = p.getParent();
        for (int i = 0; i < internal.chars().filter(c -> c == '/').count(); i++) d = d.getParent();
        dirs.add(d);
      }
    }
    int classes = 0, methods = 0, sites = 0, deadSites = 0, refusedBoth = 0, bad = 0, verified = 0, verifyBoth = 0;
    var refusals = new TreeMap<String, Integer>();
    for (Path dir : dirs) {
      try (var hierarchy = new URLClassLoader(new URL[] {dir.toUri().toURL(), stdlib.toUri().toURL()}, ClassLoader.getPlatformClassLoader());
           Stream<Path> s = Files.walk(dir)) {
        for (Path f : s.filter(p -> p.toString().endsWith(".class")).sorted().toList()) {
          if (classes >= limit) break;
          byte[] bytes = Files.readAllBytes(f);
          String internal = new ClassReader(bytes).getClassName();
          classes++;
          byte[] wb = null, wm = null; String eb = null, em = null;
          try { wb = branch.run(bytes, hierarchy); } catch (Throwable t) { eb = t.getClass().getName() + ": " + t.getMessage(); }
          try { wm = main.run(bytes, hierarchy); } catch (Throwable t) { em = t.getClass().getName() + ": " + t.getMessage(); }
          if (eb != null || em != null) {
            if (eb != null && eb.equals(em)) { refusedBoth++; refusals.merge(eb.replaceAll(":.*", ""), 1, Integer::sum); System.out.println("  both refuse " + built.relativize(f) + ": " + eb); continue; }
            bad++; System.out.println("WEAVE DIFFERS " + built.relativize(f) + ": branch " + eb + " | main " + em); continue;
          }
          var cb = census(wb, true); var cm = census(wm, true); var co = census(bytes, true); var cd = dead(bytes);
          for (var e : co.entrySet()) {
            methods++;
            // M12-S4: the sites a path reaches are the oracle's count less the dead ones; each needs one Probe.open more than main's weave.
            int unreached = cd.get(e.getKey()), reached = e.getValue()[1] - unreached;
            int want = cm.get(e.getKey())[0] + reached;
            sites += reached;
            deadSites += unreached;
            if (cb.get(e.getKey())[0] != want) {
              bad++; System.out.println("SITES DIFFER " + built.relativize(f) + " " + e.getKey() + ": branch opens " + cb.get(e.getKey())[0]
                  + ", main " + cm.get(e.getKey())[0] + ", oracle tokens " + e.getValue()[1] + (unreached == 0 ? "" : ", " + unreached + " of them in code no path reaches"));
            }
            // A dead site is left out of the count above only where both outputs lack it: each weave's output holds the reached
            // token calls and no other (a dead call that an output still held would be a site without its probe).
            if (unreached != 0 && (cb.get(e.getKey())[1] != reached || cm.get(e.getKey())[1] != reached)) {
              bad++; System.out.println("DEAD SITES DIFFER " + built.relativize(f) + " " + e.getKey() + ": " + unreached + " of " + e.getValue()[1]
                  + " token sites are in code no path reaches, but the branch's output holds " + cb.get(e.getKey())[1] + " token calls and main's "
                  + cm.get(e.getKey())[1] + " (wanted " + reached + " in each)");
            }
          }
          String vb = verify(dir, stdlib, internal, wb, self), vm = verify(dir, stdlib, internal, wm, self);
          if (vb.equals("ok")) verified++;
          else if (!vm.equals("ok")) { verifyBoth++; System.out.println("  both fail " + built.relativize(f) + ": branch " + vb + (vb.equals(vm) ? "" : " | main " + vm)); }
          else { bad++; System.out.println("VERIFY DIFFERS " + built.relativize(f) + ": branch " + vb + " | main ok"); }
        }
      }
    }
    System.out.println("output directories " + dirs.size() + ", classes " + classes + ", methods " + methods
        + ", token sites in woven methods " + sites + " (and " + deadSites + " in code no path reaches, which neither weave's output holds)");
    System.out.println("refused by both weaves alike " + refusedBoth + " " + refusals);
    System.out.println("woven classes defined and verified " + verified + ", failing under both weaves alike " + verifyBoth);
    System.out.println(bad == 0 ? "sweep4: ok" : "sweep4: FAIL " + bad);
    System.exit(bad == 0 ? 0 : 1);
  }

}
