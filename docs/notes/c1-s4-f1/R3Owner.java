import java.io.IOException;
import java.lang.invoke.MethodHandles;
import java.lang.module.ModuleReader;
import java.lang.module.ResolvedModule;
import java.lang.reflect.InvocationHandler;
import java.lang.reflect.Proxy;
import java.net.URL;
import java.net.URLClassLoader;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.TreeMap;
import java.util.TreeSet;
import java.util.function.BiConsumer;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import java.util.stream.Stream;
import org.objectweb.asm.ClassReader;
import org.objectweb.asm.ClassVisitor;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.MethodVisitor;
import org.objectweb.asm.Opcodes;

/**
 * C1-S4-f1, the architect's round 3 (decision "C1-S4-f1-r2"): a measurement of the image-owner rule, not product code.
 * The rule decides a call site's check (5) token from the boot layer's configuration and the image's module content alone:
 * the owner, or an array owner's element type, is a primitive type, or a class file in the content of a module of the boot
 * layer that the boot or the platform loader defines, in a package that the module's descriptor does not open to every module.
 * No class is loaded to decide it.
 *
 *   java -cp '<install>/lib/*' R3Owner.java shapes <scratch dir>
 *   java -cp '<install>/lib/*' R3Owner.java opens
 *   java -cp '<install>/lib/*' R3Owner.java shadow sun/misc/Signal
 *   java -cp '<install>/lib/*' R3Owner.java proxynames
 *   java -cp '<install>/lib/*' R3Owner.java sweep <repo root> <built fixtures> <kotlin-stdlib jar>
 *
 * shapes: names through item 1's lookup (the weave's hierarchy loader, Class.forName without initializing) and through the
 *         rule, before and after this JVM makes a proxy by the boot loader, a proxy by the platform loader, and a public class
 *         defined at run time by the boot loader in jdk.unsupported's sun.misc (MethodHandles.privateLookupIn, which that
 *         package's unconditional opens allows);
 * opens:  the packages of the boot layer's boot- and platform-loader modules that are open to every module (the rule's frame);
 * shadow: a class defined from a run's own bytes under an image class's name in such a package, twice in one JVM;
 * proxynames: the image's class files named $Proxy<n> (none means a proxy never takes a content name);
 * sweep:  every site the weave looks up on the inputs on record (Sweep2's enumeration, the reviewer's round 2), item 1 against
 *         the rule, site by site; runs no fixture code.
 */
public final class R3Owner {
  static final Set<Integer> CALLS = Set.of(Opcodes.INVOKESTATIC, Opcodes.INVOKEVIRTUAL, Opcodes.INVOKEINTERFACE);
  static final Set<String> WOVEN = Set.of("monitor", "static-write", "shared-vs-copied");
  static final Map<String, ResolvedModule> PACKAGES = new HashMap<>();
  static {
    ModuleLayer boot = ModuleLayer.boot();
    for (ResolvedModule m : boot.configuration().modules()) {
      ClassLoader l = boot.findModule(m.name()).orElseThrow().getClassLoader();
      if (l != null && l != ClassLoader.getPlatformClassLoader()) continue;
      var d = m.reference().descriptor();
      if (d.isOpen()) continue;
      for (String p : d.packages())
        if (d.opens().stream().noneMatch(o -> !o.isQualified() && o.source().equals(p))) PACKAGES.put(p, m);
    }
  }

  /** The rule. */
  static boolean imageOwner(String owner) {
    String leaf = owner;
    if (owner.startsWith("[")) {
      leaf = owner.replaceFirst("^\\[+", "");
      if (leaf.length() == 1) return "ZBCSIJFD".contains(leaf);
      if (!leaf.startsWith("L") || !leaf.endsWith(";")) return false;
      leaf = leaf.substring(1, leaf.length() - 1);
    }
    int slash = leaf.lastIndexOf('/');
    if (slash < 0) return false;
    ResolvedModule m = PACKAGES.get(leaf.substring(0, slash).replace('/', '.'));
    if (m == null) return false;
    try (ModuleReader r = m.reference().open()) {
      return r.find(leaf + ".class").isPresent();
    } catch (IOException e) {
      throw new IllegalArgumentException("cannot read the image for call owner: " + owner, e);
    }
  }

  /** Item 1 (the branch's weave with round 2's resolution): "token", "no token: <throwable>", "refuse: <throwable>", "app". */
  static String item1(String owner, ClassLoader hierarchy) {
    try {
      ClassLoader l = Class.forName(owner.replace('/', '.'), false, hierarchy).getClassLoader();
      return l == null || l == ClassLoader.getPlatformClassLoader() ? "token" : "app";
    } catch (ClassNotFoundException | LinkageError e) {
      return "no token: " + e.getClass().getSimpleName();
    } catch (Throwable e) {
      return "refuse: " + e.getClass().getSimpleName();
    }
  }

  public static void main(String[] args) throws Exception {
    switch (args[0]) {
      case "shapes" -> shapes(Path.of(args[1]));
      case "opens" -> opens();
      case "shadow" -> shadow(args[1]);
      case "proxynames" -> proxyNames();
      case "sweep" -> sweep(Path.of(args[1]), Path.of(args[2]), Path.of(args[3]));
      default -> throw new IllegalArgumentException(args[0]);
    }
  }

  static void shapes(Path cp) throws Exception {
    Files.createDirectories(cp);
    List<String> names = List.of("missing/Owner", "[Lmissing/Owner;", "java/lang/Absent", "javax/xml/Evil", "jdk/incubator/vector/IntVector",
        "com/sun/tools/javac/Main", "achates/evidence/Probe", "[I", "[[J", "[Ljava/lang/String;", "java/lang/Object", "java/lang/System",
        "java/sql/DriverManager", "java/util/List", "sun/misc/Unsafe", "sun/misc/Signal", "jdk/proxy1/$Proxy0", "jdk/proxy2/$Proxy1", "sun/misc/R3Made");
    var before = new TreeMap<String, String>();
    try (var h = new URLClassLoader(new URL[] {cp.toUri().toURL()}, ClassLoader.getPlatformClassLoader())) {
      for (String n : names) before.put(n, item1(n, h) + " | " + (imageOwner(n) ? "token" : "no token"));
    }
    InvocationHandler ih = (p, m, a) -> null;
    Object boot = Proxy.newProxyInstance(null, new Class<?>[] {BiConsumer.class}, ih);
    Object platform = Proxy.newProxyInstance(ClassLoader.getPlatformClassLoader(), new Class<?>[] {Runnable.class}, ih);
    Class<?> unsafe = Class.forName("sun.misc.Unsafe");
    String made;
    try {
      ClassWriter cw = new ClassWriter(0);
      cw.visit(Opcodes.V17, Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER, "sun/misc/R3Made", null, "java/lang/Object", null);
      MethodVisitor mv = cw.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "f", "(Ljava/lang/Object;Ljava/lang/Object;)V", null, null);
      mv.visitCode(); mv.visitInsn(Opcodes.RETURN); mv.visitMaxs(0, 2); mv.visitEnd();
      cw.visitEnd();
      Class<?> k = MethodHandles.privateLookupIn(unsafe, MethodHandles.lookup()).defineClass(cw.toByteArray());
      made = k.getName() + " by " + who(k.getClassLoader()) + " in " + k.getModule().getName() + ", public " + java.lang.reflect.Modifier.isPublic(k.getModifiers())
          + ", package exported " + k.getModule().isExported(k.getPackageName());
    } catch (Throwable e) {
      made = "sun/misc/R3Made not made: " + e;
    }
    System.out.println("this JVM made " + boot.getClass().getName() + " by " + who(boot.getClass().getClassLoader()) + ", " + platform.getClass().getName() + " by "
        + who(platform.getClass().getClassLoader()) + "; " + made + "; sun.misc open to all: " + unsafe.getModule().isOpen("sun.misc") + ", jdk.unsupported's loader "
        + who(unsafe.getClassLoader()));
    System.out.println("name | item 1 before | rule before | item 1 after | rule after | rule unchanged");
    int changedItem1 = 0, changedRule = 0;
    try (var h = new URLClassLoader(new URL[] {cp.toUri().toURL()}, ClassLoader.getPlatformClassLoader())) {
      for (String n : names) {
        String after = item1(n, h) + " | " + (imageOwner(n) ? "token" : "no token");
        String[] b = before.get(n).split(" \\| "), a = after.split(" \\| ");
        if (!b[0].equals(a[0])) changedItem1++;
        if (!b[1].equals(a[1])) changedRule++;
        System.out.println(n + " | " + b[0] + " | " + b[1] + " | " + a[0] + " | " + a[1] + " | " + b[1].equals(a[1]));
      }
    }
    System.out.println("names whose item 1 answer changed: " + changedItem1 + "; whose rule answer changed: " + changedRule);
  }

  /** Defines a class under an image class's name of an open package (sun/misc/Signal) twice, as two runs of one process would. */
  static void shadow(String name) throws Exception {
    Class<?> unsafe = Class.forName("sun.misc.Unsafe");
    for (int run = 1; run <= 2; run++) {
      String outcome;
      try {
        ClassWriter cw = new ClassWriter(0);
        cw.visit(Opcodes.V17, Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER, name, null, "java/lang/Object", null);
        cw.visitEnd();
        Class<?> k = MethodHandles.privateLookupIn(unsafe, MethodHandles.lookup()).defineClass(cw.toByteArray());
        outcome = "defined " + k.getName() + " by " + who(k.getClassLoader()) + " from the run's bytes";
      } catch (Throwable e) {
        outcome = e.getClass().getSimpleName() + ": " + e.getMessage();
      }
      System.out.println("run " + run + ": " + name + ": " + outcome + "; the rule: " + (imageOwner(name) ? "token" : "no token"));
    }
  }

  /** The image's class files named like a proxy class ($Proxy<n>): a proxy never takes a content name if there are none. */
  static void proxyNames() throws IOException {
    Path root = java.nio.file.FileSystems.getFileSystem(java.net.URI.create("jrt:/")).getPath("/modules");
    long all, proxy;
    try (Stream<Path> s = Files.walk(root)) { all = s.filter(p -> p.toString().endsWith(".class")).count(); }
    try (Stream<Path> s = Files.walk(root)) { proxy = s.filter(p -> p.getFileName() != null && p.getFileName().toString().startsWith("$Proxy")).count(); }
    System.out.println("image class files " + all + ", named $Proxy...: " + proxy);
  }

  static String who(ClassLoader l) {
    return l == null ? "boot" : l == ClassLoader.getPlatformClassLoader() ? "platform" : l == ClassLoader.getSystemClassLoader() ? "app" : l.getClass().getSimpleName();
  }

  static void opens() {
    ModuleLayer boot = ModuleLayer.boot();
    var lines = new TreeSet<String>();
    int modules = 0;
    for (ResolvedModule m : boot.configuration().modules()) {
      Module mod = boot.findModule(m.name()).orElseThrow();
      ClassLoader l = mod.getClassLoader();
      if (l != null && l != ClassLoader.getPlatformClassLoader()) continue;
      modules++;
      var d = m.reference().descriptor();
      if (d.isOpen()) lines.add(m.name() + " (" + who(l) + "): an open module");
      for (var o : d.opens()) if (!o.isQualified()) lines.add(m.name() + " (" + who(l) + "): opens " + o.source());
      for (String p : d.packages()) if (mod.isOpen(p) && !d.isOpen() && d.opens().stream().noneMatch(o -> !o.isQualified() && o.source().equals(p)))
        lines.add(m.name() + " (" + who(l) + "): " + p + " open to all at run time, not by its descriptor");
    }
    System.out.println("boot-layer modules defined by the boot or the platform loader: " + modules + "; packages the rule takes: " + PACKAGES.size());
    System.out.println("open to every module (" + lines.size() + "):");
    for (String s : lines) System.out.println("  " + s);
  }

  static void sweep(Path repo, Path built, Path stdlib) throws Exception {
    long t0 = System.nanoTime();
    Path expected = repo.resolve("tests/fixtures/expected/evidence");
    List<Path> results;
    try (Stream<Path> s = Files.walk(expected)) { results = s.filter(p -> p.toString().endsWith(".evidence.json")).sorted().toList(); }
    Pattern kind = Pattern.compile("\"kind\": \"([a-z+-]+)\"");
    int classes = 0, sites = 0, clinit = 0, wovenResults = 0, disagree = 0, ruleTokens = 0, owners = 0;
    var counts = new TreeMap<String, Integer>();
    var disagreements = new TreeSet<String>();
    var missing = new TreeSet<String>();
    var ruleCache = new HashMap<String, Boolean>();
    long ruleNanos = 0;
    for (Path result : results) {
      String rel = expected.relativize(result).toString().replaceFirst("\\.evidence\\.json$", "");
      String compiler = rel.substring(0, rel.indexOf('/'));
      Path dir = built.resolve(rel);
      if (!Files.isDirectory(dir)) { missing.add(rel); continue; }
      var kinds = new TreeSet<String>();
      Matcher m = kind.matcher(Files.readString(result));
      while (m.find()) kinds.add(m.group(1));
      if (kinds.stream().anyMatch(WOVEN::contains)) wovenResults++;
      List<Path> path = compiler.equals("kotlinc") ? List.of(dir, stdlib) : List.of(dir);
      URL[] urls = new URL[path.size()];
      for (int i = 0; i < urls.length; i++) urls[i] = path.get(i).toUri().toURL();
      List<Path> files;
      try (Stream<Path> s = Files.walk(dir)) { files = s.filter(p -> p.toString().endsWith(".class")).sorted().toList(); }
      try (var hierarchy = new URLClassLoader(urls, ClassLoader.getPlatformClassLoader())) {
        var cache = new HashMap<String, String>();
        for (Path file : files) {
          classes++;
          var calls = new ArrayList<String[]>();
          new ClassReader(Files.readAllBytes(file)).accept(new ClassVisitor(Opcodes.ASM9) {
            @Override public MethodVisitor visitMethod(int access, String name, String desc, String sig, String[] exc) {
              boolean skipped = name.equals("<clinit>") || (access & (Opcodes.ACC_NATIVE | Opcodes.ACC_ABSTRACT)) != 0;
              return new MethodVisitor(Opcodes.ASM9) {
                @Override public void visitMethodInsn(int op, String owner, String n, String d, boolean itf) {
                  if (CALLS.contains(op)) calls.add(new String[] {skipped ? "<clinit>" : name + desc, owner});
                }
              };
            }
          }, ClassReader.SKIP_DEBUG | ClassReader.SKIP_FRAMES);
          String cls = dir.relativize(file).toString().replaceFirst("\\.class$", "");
          for (String[] call : calls) {
            if (call[0].equals("<clinit>")) { clinit++; continue; }
            sites++;
            String owner = call[1];
            String i1 = cache.computeIfAbsent(owner, o -> item1(o, hierarchy));
            Boolean r = ruleCache.get(owner);
            if (r == null) {
              long s0 = System.nanoTime();
              r = imageOwner(owner);
              ruleNanos += System.nanoTime() - s0;
              owners++;
              ruleCache.put(owner, r);
            }
            if (r) ruleTokens++;
            String key = "item 1 " + (i1.startsWith("no token") ? "no token" : i1) + ", rule " + (r ? "token" : "no token");
            counts.merge(key, 1, Integer::sum);
            if (i1.equals("token") != r) { disagree++; disagreements.add(rel + " " + cls + "#" + call[0] + " -> " + owner + " (item 1 " + i1 + ", rule " + r + ")"); }
          }
        }
      }
    }
    System.out.println("results " + results.size() + " (with a witness run: " + wovenResults + "), builds missing " + missing.size() + missing);
    System.out.println("classes " + classes + ", call sites the weave looks up " + sites + " (+ " + clinit + " in <clinit>, which the weave leaves)");
    for (var e : counts.entrySet()) System.out.println("  " + e.getKey() + ": " + e.getValue());
    System.out.println("rule tokens " + ruleTokens + "; sites where item 1's token and the rule's differ: " + disagree);
    for (String d : disagreements) System.out.println("  " + d);
    System.out.printf("distinct owners decided by the rule: %d, in %.1f ms; the sweep %.1f s%n", owners, ruleNanos / 1e6, (System.nanoTime() - t0) / 1e9);
  }
}
