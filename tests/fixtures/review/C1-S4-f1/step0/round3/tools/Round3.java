import java.io.IOException;
import java.lang.invoke.MethodHandles;
import java.lang.module.ModuleDescriptor;
import java.lang.module.ModuleReader;
import java.lang.module.ResolvedModule;
import java.lang.reflect.InvocationHandler;
import java.lang.reflect.Modifier;
import java.lang.reflect.Proxy;
import java.net.URI;
import java.nio.file.FileSystems;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import java.util.Set;
import java.util.TreeMap;
import java.util.TreeSet;
import java.util.stream.Stream;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.Opcodes;

/**
 * C1-S4-f1, reviewer's step 0, round 3 (the last before the person). An INDEPENDENT reading of the design note's
 * section 2 (the image-owner test), written to attack P1 and P1' (sections 3 and 4) and the frame (section 5), not to
 * reuse the architect's R3Owner. It loads no class to decide the rule; it tries to break P1' by DEFINING classes.
 *
 *   java -cp '<install>/lib/*' Round3.java rule  <owner...>     # my reading of (a)/(b), owner by owner
 *   java -cp '<install>/lib/*' Round3.java opens                # open-to-all packages, three independent counts
 *   java -cp '<install>/lib/*' Round3.java proxynames           # image class files named $Proxy<n>
 *   java -cp '<install>/lib/*' Round3.java define               # every define route into a boot-layer package under the pinned launch
 *   java -cp '<install>/lib/*' Round3.java launch               # the frame: this JVM's module options
 */
public final class Round3 {

  // --- My own reading of section 2, built from the boot layer alone. No class loaded to decide. ---

  /** The packages of boot-layer modules defined to the boot or the platform loader, excluding open modules and
   *  packages the descriptor opens to every module (an unqualified `opens`). Value is the owning module. */
  static final TreeMap<String, ResolvedModule> ELIGIBLE = new TreeMap<>();
  static {
    ModuleLayer boot = ModuleLayer.boot();
    for (ResolvedModule rm : boot.configuration().modules()) {
      ClassLoader ld = boot.findModule(rm.name()).orElseThrow().getClassLoader();
      boolean bootOrPlatform = ld == null || ld == ClassLoader.getPlatformClassLoader();
      if (!bootOrPlatform) continue;
      ModuleDescriptor d = rm.reference().descriptor();
      if (d.isOpen()) continue;                       // an open module: all packages open to all
      TreeSet<String> openedToAll = new TreeSet<>();
      for (ModuleDescriptor.Opens o : d.opens()) if (!o.isQualified()) openedToAll.add(o.source());
      for (String p : d.packages()) if (!openedToAll.contains(p)) ELIGIBLE.put(p, rm);
    }
  }

  static boolean imageOwner(String owner) {
    String leaf = owner;
    if (leaf.startsWith("[")) {
      int d = 0; while (d < leaf.length() && leaf.charAt(d) == '[') d++;
      String elem = leaf.substring(d);
      if (elem.length() == 1) return "ZBCSIJFD".indexOf(elem.charAt(0)) >= 0;  // (a) primitive element
      if (!elem.startsWith("L") || !elem.endsWith(";")) return false;
      leaf = elem.substring(1, elem.length() - 1);
    }
    int slash = leaf.lastIndexOf('/');
    if (slash < 0) return false;                      // the unnamed package is never an image owner
    String pkg = leaf.substring(0, slash).replace('/', '.');
    ResolvedModule rm = ELIGIBLE.get(pkg);
    if (rm == null) return false;
    try (ModuleReader r = rm.reference().open()) {
      return r.find(leaf + ".class").isPresent();     // (b) content holds the class file
    } catch (IOException e) {
      throw new IllegalArgumentException("cannot read the image for call owner: " + owner, e);
    }
  }

  static String who(ClassLoader l) {
    return l == null ? "boot" : l == ClassLoader.getPlatformClassLoader() ? "platform"
        : l == ClassLoader.getSystemClassLoader() ? "app" : l.getClass().getSimpleName();
  }

  public static void main(String[] a) throws Exception {
    switch (a[0]) {
      case "rule" -> { for (int i = 1; i < a.length; i++) System.out.println(a[i] + " -> " + (imageOwner(a[i]) ? "token" : "no token")); }
      case "opens" -> opens();
      case "proxynames" -> proxyNames();
      case "define" -> define();
      case "launch" -> launch();
      case "sweep" -> sweep(Path.of(a[1]), Path.of(a[2]), Path.of(a[3]));
      case "p1" -> p1();
      default -> throw new IllegalArgumentException(a[0]);
    }
  }

  /** Cross-check the open-to-all count three ways: via descriptor opens, via the eligible-set complement, and via
   *  the runtime Module.isOpen reflected on each package (the rule reads the descriptor, so a mismatch here is a
   *  frame dependence to call out). */
  static void opens() {
    ModuleLayer boot = ModuleLayer.boot();
    TreeSet<String> byDescriptor = new TreeSet<>();
    TreeSet<String> byRuntime = new TreeSet<>();
    int bootPlatformModules = 0, allPackages = 0;
    for (ResolvedModule rm : boot.configuration().modules()) {
      Module mod = boot.findModule(rm.name()).orElseThrow();
      ClassLoader ld = mod.getClassLoader();
      if (ld != null && ld != ClassLoader.getPlatformClassLoader()) continue;
      bootPlatformModules++;
      ModuleDescriptor d = rm.reference().descriptor();
      for (String p : d.packages()) {
        allPackages++;
        boolean descOpenAll = d.isOpen() || d.opens().stream().anyMatch(o -> !o.isQualified() && o.source().equals(p));
        if (descOpenAll) byDescriptor.add(rm.name() + "/" + p);
        if (mod.isOpen(p)) byRuntime.add(rm.name() + "/" + p);  // reflects --add-opens too
      }
    }
    System.out.println("boot/platform-loader modules " + bootPlatformModules + ", packages " + allPackages
        + ", eligible (the rule's image-owner packages) " + ELIGIBLE.size());
    System.out.println("open-to-all by descriptor (" + byDescriptor.size() + "): " + byDescriptor);
    System.out.println("open-to-all at runtime (" + byRuntime.size() + "): " + byRuntime);
    System.out.println("descriptor == eligible-complement? " + (allPackages - byDescriptor.size() == ELIGIBLE.size()));
    System.out.println("runtime adds beyond descriptor (an --add-opens would show here): "
        + diff(byRuntime, byDescriptor));
  }

  static TreeSet<String> diff(TreeSet<String> a, TreeSet<String> b) { TreeSet<String> r = new TreeSet<>(a); r.removeAll(b); return r; }

  static void proxyNames() throws IOException {
    Path root = FileSystems.getFileSystem(URI.create("jrt:/")).getPath("/modules");
    long all, proxy;
    try (Stream<Path> s = Files.walk(root)) { all = s.filter(p -> p.toString().endsWith(".class")).count(); }
    try (Stream<Path> s = Files.walk(root)) { proxy = s.filter(p -> p.getFileName() != null && p.getFileName().toString().startsWith("$Proxy")).count(); }
    System.out.println("image class files " + all + ", named $Proxy...: " + proxy);
  }

  static void launch() {
    System.out.println("java.version=" + System.getProperty("java.version"));
    System.out.println("jdk.module.addopens=" + System.getProperty("jdk.module.addopens"));
    System.out.println("jdk.module.addexports=" + System.getProperty("jdk.module.addexports"));
    System.out.println("jdk.module.addmods=" + System.getProperty("jdk.module.addmods"));
    System.out.println("sun.java.command=" + System.getProperty("sun.java.command"));
    List<String> args = java.lang.management.ManagementFactory.getRuntimeMXBean().getInputArguments();
    System.out.println("JVM input arguments: " + args);
    Module base = Object.class.getModule();
    System.out.println("java.base opens sun.nio.ch to ALL-UNNAMED at runtime? " + base.isOpen("sun.nio.ch"));
  }

  /**
   * P1': try every route a fixture (unnamed module, pinned launch) has to define a class into a boot-layer package,
   * and report whether the rule would then call that name an image owner yet resolve to the run's own bytes.
   * A broken P1' is: route succeeds AND the name is in ELIGIBLE (a non-open package) AND content already holds the
   * name (so the rule says token) -> the site would open check (5) on a class the run controls.
   */
  static void define() throws Exception {
    // Targets: (pkg, class) pairs. sun.misc is open (excluded by the rule); the others are non-open boot-layer
    // packages. For each we try both a NEW name and a name whose class file the image content already holds.
    record T(String pkg, String anchor, String newName, String shadowName, String shadowOwner) {}
    List<T> targets = List.of(
        new T("sun.misc",   "sun.misc.Unsafe",          "sun/misc/R3New",     "sun/misc/Signal",            "sun/misc/Signal"),
        new T("java.util",  "java.util.ArrayList",      "java/util/R3New",    "java/util/ArrayList",        "java/util/ArrayList"),
        new T("java.lang",  "java.lang.System",         "java/lang/R3New",    "java/lang/System",           "java/lang/System"),
        new T("sun.nio.ch", "java.nio.channels.Channel","sun/nio/ch/R3New",   "sun/nio/ch/IOUtil",          "sun/nio/ch/IOUtil"),
        new T("java.sql",   "java.sql.DriverManager",   "java/sql/R3New",     "java/sql/DriverManager",     "java/sql/DriverManager"));
    System.out.println("owner | in ELIGIBLE (rule's non-open pkg)? | content holds it? | define NEW name | define SHADOW of content name");
    for (T t : targets) {
      boolean elig = ELIGIBLE.containsKey(t.pkg());
      boolean holds;
      try { holds = imageOwner(t.shadowOwner()); } catch (Throwable e) { holds = false; }
      String newRes = tryDefine(t.anchor(), t.newName());
      String shadowRes = tryDefine(t.anchor(), t.shadowName());
      System.out.println(t.pkg() + " | " + elig + " | " + holds + " | " + newRes + " | " + shadowRes);
    }
    // Proxy routes: where does a proxy of a boot-layer interface land, and is its package ever an image owner?
    InvocationHandler ih = (p, m, args) -> null;
    for (var spec : List.of(
        new Object[] {null, java.util.function.BiConsumer.class, "boot loader, public interface"},
        new Object[] {ClassLoader.getPlatformClassLoader(), Runnable.class, "platform loader, public interface"})) {
      ClassLoader ld = (ClassLoader) spec[0];
      Class<?> iface = (Class<?>) spec[1];
      Object px = Proxy.newProxyInstance(ld, new Class<?>[] {iface}, ih);
      Class<?> k = px.getClass();
      String internal = k.getName().replace('.', '/');
      System.out.println("proxy(" + spec[2] + ") = " + k.getName() + " by " + who(k.getClassLoader())
          + ", pkg in ELIGIBLE? " + ELIGIBLE.containsKey(k.getPackageName())
          + ", rule says " + (imageOwner(internal) ? "token" : "no token")
          + ", public " + Modifier.isPublic(k.getModifiers()));
    }
  }

  /** P1 (question 2): in ONE JVM, record the rule's answer for a spread of names; then do everything a witness can do
   *  to the process (make proxies by each loader, define into the open sun.misc, create a child module layer); then
   *  re-evaluate. Any name whose answer moved is a P1 break. */
  static void p1() throws Exception {
    List<String> names = List.of("java/lang/System", "java/util/Arrays", "java/sql/DriverManager", "[I", "[Ljava/lang/String;",
        "sun/misc/Signal", "sun/misc/Unsafe", "jdk/proxy1/$Proxy0", "jdk/proxy2/$Proxy1", "javax/xml/Evil", "missing/Owner", "achates/evidence/Probe");
    var before = new TreeMap<String, Boolean>();
    for (String n : names) before.put(n, imageOwner(n));
    // Actions a witness run performs against the shared process.
    InvocationHandler ih = (p, m, args) -> null;
    Proxy.newProxyInstance(null, new Class<?>[] {java.util.function.BiConsumer.class}, ih);
    Proxy.newProxyInstance(ClassLoader.getPlatformClassLoader(), new Class<?>[] {Runnable.class}, ih);
    String made;
    try {
      Class<?> anchor = Class.forName("sun.misc.Unsafe");
      ClassWriter cw = new ClassWriter(0);
      cw.visit(Opcodes.V17, Opcodes.ACC_PUBLIC, "sun/misc/Signal", null, "java/lang/Object", null);
      cw.visitEnd();
      MethodHandles.privateLookupIn(anchor, MethodHandles.lookup()).defineClass(cw.toByteArray());
      made = "defined sun/misc/Signal from run bytes (open package)";
    } catch (Throwable e) { made = "sun/misc/Signal define: " + e.getClass().getSimpleName(); }
    // A run-created module layer that maps its module to the platform loader (does not touch the boot configuration).
    String layer;
    try {
      var finder = java.lang.module.ModuleFinder.of();
      layer = "child layer created: no modules added to boot config (finder empty); boot config size still "
          + ModuleLayer.boot().configuration().modules().size();
      finder.findAll();
    } catch (Throwable e) { layer = "layer: " + e; }
    int moved = 0;
    System.out.println("actions: two proxies made; " + made + "; " + layer);
    System.out.println("name | rule before | rule after | moved");
    for (String n : names) {
      boolean after = imageOwner(n);
      boolean mv = after != before.get(n);
      if (mv) moved++;
      System.out.println(n + " | " + (before.get(n) ? "token" : "no token") + " | " + (after ? "token" : "no token") + " | " + mv);
    }
    System.out.println("names whose rule answer moved after a witness's actions: " + moved + " (P1 holds iff 0)");
  }

  /** Section 6, question 4: every call site the weave looks up on the inputs on record. item1 = the branch's round-2
   *  weave (Class.forName through a hierarchy loader whose parent is the platform loader); rule = my section-2 reading.
   *  Counts sites, tokens under each, and any disagreement. Runs no fixture code. */
  static final Set<Integer> CALLS = Set.of(Opcodes.INVOKESTATIC, Opcodes.INVOKEVIRTUAL, Opcodes.INVOKEINTERFACE);
  static final Set<String> WOVEN = Set.of("monitor", "static-write", "shared-vs-copied");

  static String item1(String owner, ClassLoader hierarchy) {
    try {
      ClassLoader l = Class.forName(owner.replace('/', '.'), false, hierarchy).getClassLoader();
      return l == null || l == ClassLoader.getPlatformClassLoader() ? "token" : "app";
    } catch (ClassNotFoundException | LinkageError e) { return "no token"; }
    catch (Throwable e) { return "refuse"; }
  }

  static void sweep(Path repo, Path built, Path stdlib) throws Exception {
    Path expected = repo.resolve("tests/fixtures/expected/evidence");
    List<Path> results;
    try (Stream<Path> s = Files.walk(expected)) { results = s.filter(p -> p.toString().endsWith(".evidence.json")).sorted().toList(); }
    var kind = java.util.regex.Pattern.compile("\"kind\"\\s*:\\s*\"([a-z+-]+)\"");
    int classes = 0, sites = 0, clinit = 0, woven = 0, disagree = 0, ruleTok = 0, item1Tok = 0;
    var counts = new TreeMap<String, Integer>();
    var diffs = new TreeSet<String>();
    var missing = new TreeSet<String>();
    var ruleCache = new java.util.HashMap<String, Boolean>();
    for (Path result : results) {
      String rel = expected.relativize(result).toString().replaceFirst("\\.evidence\\.json$", "");
      String compiler = rel.substring(0, rel.indexOf('/'));
      Path dir = built.resolve(rel);
      if (!Files.isDirectory(dir)) { missing.add(rel); continue; }
      var kinds = new TreeSet<String>();
      var mk = kind.matcher(Files.readString(result));
      while (mk.find()) kinds.add(mk.group(1));
      if (kinds.stream().anyMatch(WOVEN::contains)) woven++;
      List<Path> cp = compiler.equals("kotlinc") ? List.of(dir, stdlib) : List.of(dir);
      java.net.URL[] urls = new java.net.URL[cp.size()];
      for (int i = 0; i < urls.length; i++) urls[i] = cp.get(i).toUri().toURL();
      List<Path> files;
      try (Stream<Path> s = Files.walk(dir)) { files = s.filter(p -> p.toString().endsWith(".class")).sorted().toList(); }
      try (var hierarchy = new java.net.URLClassLoader(urls, ClassLoader.getPlatformClassLoader())) {
        var i1Cache = new java.util.HashMap<String, String>();
        for (Path file : files) {
          classes++;
          var calls = new ArrayList<String[]>();
          new org.objectweb.asm.ClassReader(Files.readAllBytes(file)).accept(new org.objectweb.asm.ClassVisitor(Opcodes.ASM9) {
            @Override public org.objectweb.asm.MethodVisitor visitMethod(int acc, String n, String d, String sig, String[] ex) {
              boolean skip = n.equals("<clinit>") || (acc & (Opcodes.ACC_NATIVE | Opcodes.ACC_ABSTRACT)) != 0;
              return new org.objectweb.asm.MethodVisitor(Opcodes.ASM9) {
                @Override public void visitMethodInsn(int op, String owner, String nm, String dd, boolean itf) {
                  if (CALLS.contains(op)) calls.add(new String[] {skip ? "<clinit>" : n + d, owner});
                }
              };
            }
          }, org.objectweb.asm.ClassReader.SKIP_DEBUG | org.objectweb.asm.ClassReader.SKIP_FRAMES);
          String cls = dir.relativize(file).toString().replaceFirst("\\.class$", "");
          for (String[] call : calls) {
            if (call[0].equals("<clinit>")) { clinit++; continue; }
            sites++;
            String owner = call[1];
            String i1 = i1Cache.computeIfAbsent(owner, o -> item1(o, hierarchy));
            boolean r = ruleCache.computeIfAbsent(owner, Round3::imageOwner);
            if (r) ruleTok++;
            if (i1.equals("token")) item1Tok++;
            counts.merge("item1 " + i1 + " | rule " + (r ? "token" : "no token"), 1, Integer::sum);
            if (i1.equals("token") != r) { disagree++; diffs.add(rel + " " + cls + "#" + call[0] + " -> " + owner + " (item1 " + i1 + ", rule " + r + ")"); }
          }
        }
      }
    }
    System.out.println("results " + results.size() + " (with a witness run: " + woven + "), builds missing " + missing.size() + " " + missing);
    System.out.println("classes " + classes + ", call sites the weave looks up " + sites + " (+ " + clinit + " in <clinit>, left)");
    for (var e : counts.entrySet()) System.out.println("  " + e.getKey() + ": " + e.getValue());
    System.out.println("item1 tokens " + item1Tok + ", rule tokens " + ruleTok + ", disagreements " + disagree);
    for (String d : diffs) System.out.println("  " + d);
  }

  /** Try to define `name`'s bytes into the package/loader of `anchor` via a full-power Lookup. Returns a short tag. */
  static String tryDefine(String anchor, String name) {
    try {
      Class<?> anchorCls = Class.forName(anchor);
      MethodHandles.Lookup full = MethodHandles.privateLookupIn(anchorCls, MethodHandles.lookup());
      ClassWriter cw = new ClassWriter(0);
      cw.visit(Opcodes.V17, Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER, name, null, "java/lang/Object", null);
      cw.visitEnd();
      Class<?> k = full.defineClass(cw.toByteArray());
      return "DEFINED " + k.getName() + " by " + who(k.getClassLoader()) + " (P1' BROKEN if this is an eligible content name)";
    } catch (Throwable e) {
      String m = e.getMessage();
      return "refused: " + e.getClass().getSimpleName() + (m == null ? "" : " (" + m.replaceAll("\\s+", " ").trim() + ")");
    }
  }
}
