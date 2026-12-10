import java.lang.invoke.MethodHandles;
import java.lang.module.ModuleDescriptor;
import java.lang.module.ModuleFinder;
import java.lang.module.ModuleReader;
import java.lang.module.ModuleReference;
import java.lang.module.ResolvedModule;
import java.lang.reflect.Method;
import java.lang.reflect.Proxy;
import java.net.URL;
import java.net.URLClassLoader;
import java.util.*;
import org.objectweb.asm.*;

/**
 * C1-S4-f1, reviewer's step 4: the product's owner test (Weave, as the witness weave runs it) against an independent
 * reading of the design note's section 2, name by name. Not a fixture: a driver (no marker).
 *
 *   java -cp <classes>:<install>/lib/* Owners4 diff [every]   # every image class name, arrays, edges, malformed; P1; P1' sample
 *
 * The product's answer is read the way the witness reads it: a class with one call site naming the owner is woven by
 * achates.evidence.Weave (calls on, the method judged) and the Probe.open calls are counted: 2 = the activation and a
 * token at the site, 1 = the activation alone. The hierarchy loader given to the weave throws on any lookup, so an
 * answer that asks a loader is a failure. The oracle loads no class either (boot layer + image only).
 * Exit 1 on any disagreement that a definable class file could carry, or any moved answer.
 */
public final class Owners4 {
  // ---- the oracle: section 2, my own reading (the same as round 3's Round3.imageOwner) ----
  static final TreeMap<String, ResolvedModule> ELIGIBLE = new TreeMap<>();
  static final Set<String> QUALIFIED_OPEN = new TreeSet<>(), OPEN_MODULES = new TreeSet<>(), ALL_OPEN = new TreeSet<>();
  static {
    ModuleLayer boot = ModuleLayer.boot();
    for (ResolvedModule rm : boot.configuration().modules()) {
      ClassLoader ld = boot.findModule(rm.name()).orElseThrow().getClassLoader();
      if (ld != null && ld != ClassLoader.getPlatformClassLoader()) continue;
      ModuleDescriptor d = rm.reference().descriptor();
      if (d.isOpen()) { OPEN_MODULES.add(rm.name()); continue; }
      Set<String> all = new HashSet<>();
      for (ModuleDescriptor.Opens o : d.opens()) { if (!o.isQualified()) all.add(o.source()); else QUALIFIED_OPEN.add(o.source()); }
      ALL_OPEN.addAll(all);
      for (String p : d.packages()) if (!all.contains(p)) ELIGIBLE.put(p, rm);
    }
  }

  static String oracle(String owner) {
    String leaf = owner;
    if (leaf.startsWith("[")) {
      int d = 0; while (d < leaf.length() && leaf.charAt(d) == '[') d++;
      String elem = leaf.substring(d);
      if (elem.length() == 1) return "ZBCSIJFD".indexOf(elem.charAt(0)) >= 0 ? "token" : "none";
      if (!elem.startsWith("L") || !elem.endsWith(";")) return "none";
      leaf = elem.substring(1, elem.length() - 1);
    }
    int slash = leaf.lastIndexOf('/');
    if (slash < 0) return "none";
    ResolvedModule rm = ELIGIBLE.get(leaf.substring(0, slash).replace('/', '.'));
    if (rm == null) return "none";
    try (ModuleReader r = rm.reference().open()) { return r.find(leaf + ".class").isPresent() ? "token" : "none"; }
    catch (Exception e) { return "refused"; }
  }

  // ---- the product, as MonitorRun's loader calls it ----
  static Method WEAVE;
  static final ClassLoader NO_LOOKUP = new ClassLoader(null) {
    @Override protected Class<?> loadClass(String name, boolean resolve) { throw new AssertionError("owner lookup: " + name); }
  };

  static byte[] site(String owner) {
    ClassWriter w = new ClassWriter(0);
    w.visit(Opcodes.V21, Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER, "rv4/Site", null, "java/lang/Object", null);
    MethodVisitor m = w.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "site", "()V", null, null);
    m.visitCode();
    if (owner.startsWith("[")) {
      m.visitInsn(Opcodes.ACONST_NULL);
      m.visitMethodInsn(Opcodes.INVOKEVIRTUAL, owner, "clone", "()Ljava/lang/Object;", false);
      m.visitInsn(Opcodes.POP);
    } else {
      m.visitMethodInsn(Opcodes.INVOKESTATIC, owner, "absent", "()V", false);
    }
    m.visitInsn(Opcodes.RETURN); m.visitMaxs(2, 0); m.visitEnd(); w.visitEnd();
    return w.toByteArray();
  }

  static String product(String owner) {
    byte[] woven;
    try { woven = (byte[]) WEAVE.invoke(null, site(owner), Map.of("site()V", 0), true, NO_LOOKUP); }
    catch (java.lang.reflect.InvocationTargetException e) {
      Throwable c = e.getCause();
      return (c.getMessage() != null && c.getMessage().startsWith("cannot read the image")) ? "refused" : "threw " + c;
    } catch (ReflectiveOperationException e) { throw new IllegalStateException(e); }
    int[] opens = {0};
    new ClassReader(woven).accept(new ClassVisitor(Opcodes.ASM9) {
      @Override public MethodVisitor visitMethod(int a, String n, String d, String s, String[] x) {
        return new MethodVisitor(Opcodes.ASM9) {
          @Override public void visitMethodInsn(int op, String o, String name, String desc, boolean i) {
            if (o.equals("achates/evidence/Probe") && name.equals("open")) opens[0]++;
          }
        };
      }
    }, 0);
    return opens[0] == 2 ? "token" : opens[0] == 1 ? "none" : "opens=" + opens[0];
  }

  // ---- the names ----
  static List<String> imageNames() throws Exception {
    var names = new TreeSet<String>();
    for (ModuleReference ref : ModuleFinder.ofSystem().findAll()) {
      try (ModuleReader r = ref.open()) {
        r.list().filter(n -> n.endsWith(".class") && !n.equals("module-info.class")).forEach(n -> names.add(n.substring(0, n.length() - 6)));
      }
    }
    return new ArrayList<>(names);
  }

  static List<String> edges() {
    var e = new ArrayList<String>(List.of("Object", "System", "String", "Probe", "java/lang/Object$AchatesAbsent",
        "java/lang/module-info", "java/lang/AchatesAbsent", "achates/evidence/Probe", "kotlin/jvm/internal/Intrinsics",
        "jdk/proxy1/$Proxy0", "jdk/proxy2/$Proxy1", "com/sun/proxy/$Proxy0",
        "[Z", "[B", "[C", "[S", "[I", "[J", "[F", "[D", "[[I", "[[[J", "[[Ljava/lang/String;", "[Lmissing/Owner;", "[LObject;",
        "[Ljava/lang/AchatesAbsent;", "[Lsun/misc/Unsafe;", "[Lcom/sun/tools/javac/Main;"));
    e.add("[".repeat(255) + "I");
    e.add("[".repeat(255) + "Ljava/lang/Object;");
    for (String p : ELIGIBLE.keySet()) e.add(p.replace('.', '/') + "/AchatesAbsent");
    return e;
  }

  /** Names that no definable class file carries as a CONSTANT_Class (JVMS 4.2.1, 4.4.1). */
  static List<String> malformed() {
    return List.of("[V", "[X", "[", "[[", "[L;", "[Ljava/lang/String", "[Ljava/util/ArrayListX", "[Ljava/lang/Object;;",
        "[".repeat(256) + "I", "[".repeat(256) + "Ljava/lang/Object;", "java.lang.Object", "java/lang.Object", "java/lang/Object;",
        "/java/lang/Object", "java//lang/Object", "java/lang/", "java/lang/[Object", "Ljava/lang/Object;");
  }

  /** A loader as strict as the run's (not trusted: names are format-checked); defines one site class naming the owner. */
  static String define(String owner) {
    var loader = new ClassLoader(ClassLoader.getPlatformClassLoader()) {
      Class<?> def(byte[] b) { return defineClass("rv4.Site", b, 0, b.length); }
    };
    try { loader.def(site(owner)).getDeclaredMethods(); return "defined"; }
    catch (ClassFormatError e) { return "ClassFormatError"; }
    catch (Throwable e) { return e.getClass().getSimpleName(); }
  }

  public static void main(String[] a) throws Exception {
    Class<?> weave = Class.forName("achates.evidence.Weave");
    WEAVE = weave.getDeclaredMethod("weave", byte[].class, Map.class, boolean.class, ClassLoader.class);
    WEAVE.setAccessible(true);
    int every = a.length > 1 ? Integer.parseInt(a[1]) : 1;
    int bad = 0;

    List<String> image = imageNames();
    var all = new ArrayList<String>();
    for (int i = 0; i < image.size(); i += every) { all.add(image.get(i)); all.add("[L" + image.get(i) + ";"); }
    all.addAll(edges());
    var first = new LinkedHashMap<String, String>();
    var tally = new TreeMap<String, Integer>();
    for (String n : all) {
      String p = product(n), o = oracle(n);
      first.put(n, p);
      tally.merge(p + (p.equals(o) ? "" : " (oracle " + o + ")"), 1, Integer::sum);
      if (!p.equals(o)) { bad++; System.out.println("DISAGREE " + n + ": product " + p + ", oracle " + o); }
    }
    System.out.println("image class files " + image.size() + " (every " + every + "), names judged " + all.size()
        + " (with one array of each and " + edges().size() + " edges)");
    System.out.println("eligible packages " + ELIGIBLE.size() + ", of them opened to some modules only (still eligible): "
        + QUALIFIED_OPEN.stream().filter(ELIGIBLE::containsKey).toList() + "; opened to every module (left out): " + ALL_OPEN
        + "; open modules of the boot or platform loader (left out): " + OPEN_MODULES);
    for (var t : tally.entrySet()) System.out.println("  " + t.getKey() + ": " + t.getValue());

    // Malformed names: where the readings differ, no class file can carry the name, so no site of it ever runs.
    int unobservable = 0;
    for (String n : malformed()) {
      String p = product(n), o = oracle(n), d = define(n);
      boolean differ = !p.equals(o);
      if (differ && !d.equals("ClassFormatError")) { bad++; System.out.println("DISAGREE (definable) " + n + ": product " + p + ", oracle " + o + ", define " + d); }
      if (differ) unobservable++;
      System.out.println("  malformed " + (n.length() > 40 ? n.substring(0, 12) + "...(" + n.length() + " chars)" : n)
          + ": product " + p + ", oracle " + o + ", a class naming it: " + d);
    }
    System.out.println("malformed names " + malformed().size() + ", readings differ on " + unobservable + ", each refused by the JVM's format check");

    // P1: what a witness can do in the shared process, then every answer again in fresh weaves.
    var made = new ArrayList<String>();
    for (ClassLoader l : Arrays.asList(null, ClassLoader.getPlatformClassLoader())) {
      made.add(Proxy.newProxyInstance(l, new Class<?>[] {Runnable.class}, (s, m, x) -> null).getClass().getName().replace('.', '/'));
    }
    Class<?> anchor = Class.forName("sun.misc.Unsafe", false, ClassLoader.getPlatformClassLoader());
    var lookup = MethodHandles.privateLookupIn(anchor, MethodHandles.lookup());
    ClassWriter cw = new ClassWriter(0);
    cw.visit(Opcodes.V21, Opcodes.ACC_PUBLIC, "sun/misc/AchatesStep4", null, "java/lang/Object", null); cw.visitEnd();
    made.add(lookup.defineClass(cw.toByteArray()).getName().replace('.', '/'));
    ClassWriter hw = new ClassWriter(0);
    hw.visit(Opcodes.V21, Opcodes.ACC_PUBLIC, "AchatesHidden4", null, "java/lang/Object", null); hw.visitEnd();
    made.add(MethodHandles.lookup().defineHiddenClass(hw.toByteArray(), false).lookupClass().getName().replace('.', '/'));
    int moved = 0;
    for (var e : first.entrySet()) {
      String now = product(e.getKey());
      if (!now.equals(e.getValue())) { moved++; bad++; System.out.println("MOVED " + e.getKey() + ": " + e.getValue() + " -> " + now); }
    }
    for (String n : made) {
      String p = product(n);
      if (!p.equals("none")) { bad++; System.out.println("RUN-DEFINED TOKEN " + n + ": " + p); }
      System.out.println("  run-defined " + n + ": product " + p + ", oracle " + oracle(n));
    }
    System.out.println("P1: after two proxies, a class defined into sun.misc and a hidden class, " + moved + " of " + first.size() + " answers moved");

    // P1': the class that a token name resolves to from a loader like the run's (parent the platform loader) is the image's.
    int checked = 0, image0 = 0, unloadable = 0;
    try (var run = new URLClassLoader(new URL[0], ClassLoader.getPlatformClassLoader())) {
      for (int i = 0; i < image.size(); i += Math.max(every, 1)) {
        String n = image.get(i);
        if (!first.getOrDefault(n, "").equals("token")) continue;
        checked++;
        Class<?> c;
        try { c = Class.forName(n.replace('/', '.'), false, run); }
        catch (Throwable t) { unloadable++; continue; }
        ResolvedModule want = ELIGIBLE.get(n.substring(0, n.lastIndexOf('/')).replace('/', '.'));
        boolean own = c.getModule().getLayer() == ModuleLayer.boot() && c.getModule().getName().equals(want.name())
            && (c.getClassLoader() == null || c.getClassLoader() == ClassLoader.getPlatformClassLoader());
        if (own) image0++; else { bad++; System.out.println("NOT THE IMAGE'S " + n + ": " + c.getModule() + " " + c.getClassLoader()); }
      }
    }
    System.out.println("P1': token names resolved through a platform-parented loader: " + checked + ", the image module's own class "
        + image0 + ", not loadable without initialization " + unloadable);
    System.out.println(bad == 0 ? "owners4: ok" : "owners4: FAIL " + bad);
    System.exit(bad == 0 ? 0 : 1);
  }
}
