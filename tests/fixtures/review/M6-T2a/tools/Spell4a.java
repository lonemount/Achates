package review;

import achates.lift.ClassPath;
import org.objectweb.asm.ClassReader;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.MethodVisitor;
import org.objectweb.asm.ModuleVisitor;
import org.objectweb.asm.Opcodes;

import java.net.URL;
import java.net.URLClassLoader;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import java.util.Set;
import java.util.TreeSet;
import java.util.jar.Attributes;
import java.util.jar.JarEntry;
import java.util.jar.JarFile;
import java.util.jar.JarOutputStream;
import java.util.jar.Manifest;

/**
 * Reviewer probe for M6-T2a, the text's round 1 (docs/reviews/M6-T2a.md, "Text, round 1"). Two groups of class paths, each read
 * by the pinned JVM's harness loader ({@code url}: a URLClassLoader over the class path, parent the platform loader), by its
 * application loader ({@code app}: a child JVM running tools/Who3a.java) and by today's class-path index ({@code index}:
 * {@code achates.lift.ClassPath}, the reading that M6-T2g brings to CP1 to CP4 and P2k).
 * <ul>
 *   <li>{@code spell}: a backslash inside a class's own binary name (JVMS 4.2.1 allows it), the shape of review/M4-T2a's S26: a jar
 *       entry {@code p\Sub.class} that holds the class {@code p\Sub} (a subclass of {@code p.Base}), and a directory file
 *       {@code q\Sub.class} that holds {@code q\Sub}. The text's CP4 (docs/ir-spec.md 2.6) says that an entry spelled with "a
 *       backslash" stops and that "the pinned JVM matches no such entry spelling, so defines nothing from it" (finding F1).</li>
 *   <li>{@code vmd}: a multi-release unit jar whose one class entry is a module descriptor at the path of a trusted name,
 *       {@code META-INF/versions/9/kotlin/jvm/internal/Intrinsics.class}, before the pinned jar: CP1 and CP4 except a descriptor,
 *       and P2k reads a class file's package from its path (note N1); and the same descriptor at a versioned path whose root
 *       entry is an ordinary subclass, {@code META-INF/versions/9/p/Sub.class}.</li>
 *   <li>{@code bsself} (the text's round 2): the repaired CP4 reads a backslash as a name character, so a class whose own binary
 *       name is {@code kotlin\jvm\internal\Intrinsics} (the unnamed package) at the entry or file of that spelling passes CP4, and
 *       P2k counts no package of the jar for it. Before the pinned jar, in a jar and in a directory: which class each loader
 *       defines for the trusted name and for the backslash name, and what L29's caller {@code p.K.f} returns.</li>
 * </ul>
 * Usage: {@code java -cp <tools>:<install lib/*> review.Spell4a <set dir> <scratch dir> <repo root> <who dir>}; prints the pin
 * {@code expected/text.txt}. Not a fixture (no marker).
 */
public final class Spell4a {
  static Path scratch, root, who, std;

  public static void main(String[] a) throws Exception {
    scratch = Path.of(a[1]).toAbsolutePath().resolve("spell4a");
    root = Path.of(a[2]).toAbsolutePath();
    who = Path.of(a[3]).toAbsolutePath();
    Files.createDirectories(scratch);
    try (var s = Files.list(root.resolve("frontend/cli/build/install/achates/lib"))) {
      std = s.filter(p -> p.getFileName().toString().matches("kotlin-stdlib-[0-9.]+\\.jar")).findFirst().orElseThrow();
    }

    System.out.println("== spell: a backslash inside a class's own binary name (JVMS 4.2.1), review/M4-T2a's S26 shape (finding F1)");
    Path base = scratch.resolve("base");
    write(base, "p/Base.class", plain("p/Base", "java/lang/Object"));
    Path bsJar = jar("bs.jar", null, Map.of("p\\Sub.class", plain("p\\Sub", "p/Base")));
    row("spell s26-jar", "p/Base in a directory, then a jar whose entry p\\Sub.class holds the class p\\Sub extends p/Base", List.of(base, bsJar), "p\\Sub");
    Path bsDir = scratch.resolve("bsdir");
    write(bsDir, "q\\Sub.class", plain("q\\Sub", "java/lang/Object"));
    row("spell s26-dir", "a directory whose file q\\Sub.class holds the class q\\Sub", List.of(bsDir), "q\\Sub");

    System.out.println("== vmd: a module descriptor at a versioned path (note N1)");
    Manifest mr = new Manifest();
    mr.getMainAttributes().put(Attributes.Name.MANIFEST_VERSION, "1.0");
    mr.getMainAttributes().put(Attributes.Name.MULTI_RELEASE, "true");
    byte[] md = descriptor();
    Path vmd = jar("vmd.jar", mr, Map.of("META-INF/versions/9/kotlin/jvm/internal/Intrinsics.class", md));
    row("vmd trusted", "Multi-Release: true, a module descriptor (ACC_MODULE, version 53, this_class module-info) at META-INF/versions/9/kotlin/jvm/internal/Intrinsics.class, before std",
        List.of(vmd, std), "kotlin.jvm.internal.Intrinsics");
    String pkg = "META-INF/versions/9/kotlin/jvm/internal";
    System.out.println("  P2k by the path's package: " + pkg + " is " + (stdPackages().contains(pkg) ? "" : "not ") + "a package of the pinned jar ("
        + stdPackages().size() + " packages from its root class entries); kotlin/jvm/internal is " + (stdPackages().contains("kotlin/jvm/internal") ? "" : "not ") + "one");
    Path k = scratch.resolve("k");
    write(k, "p/K.class", caller());
    System.out.println("  url p.K.f(new int[] {7}) with [vmd.jar, k, std]: " + run(List.of(vmd, k, std)) + "; with [k, std]: " + run(List.of(k, std)));
    Path sub = scratch.resolve("vsub");
    write(sub, "p/Sub.class", plain("p/Sub", "p/Base"));
    write(sub, "META-INF/versions/9/p/Sub.class", md);
    Path vsub = jarOf("vsub.jar", mr, sub);
    row("vmd other", "Multi-Release: true, the root entry p/Sub.class (p/Sub extends p/Base) and a module descriptor at META-INF/versions/9/p/Sub.class, after p/Base's directory",
        List.of(base, vsub), "p.Sub");

    System.out.println("== bsself: a class whose own binary name spells a trusted name with backslashes (the text's round 2: CP4 holds it, P2k counts no package for it)");
    byte[] self = selfShadow();
    Path bsSelf = jar("bsself.jar", null, Map.of("kotlin\\jvm\\internal\\Intrinsics.class", self));
    row("bsself jar", "a jar whose entry kotlin\\jvm\\internal\\Intrinsics.class holds the class kotlin\\jvm\\internal\\Intrinsics (the unnamed package; its checkNotNullParameter writes 99 into an int[]), before std",
        List.of(bsSelf, std), "kotlin.jvm.internal.Intrinsics", "kotlin\\jvm\\internal\\Intrinsics");
    Path bsSelfDir = scratch.resolve("bsselfdir");
    write(bsSelfDir, "kotlin\\jvm\\internal\\Intrinsics.class", self);
    row("bsself dir", "a directory whose file kotlin\\jvm\\internal\\Intrinsics.class holds the same class, before std",
        List.of(bsSelfDir, std), "kotlin.jvm.internal.Intrinsics", "kotlin\\jvm\\internal\\Intrinsics");
    System.out.println("  P2k by the class's package: the unnamed package is " + (stdPackages().contains("") ? "" : "not ") + "a package of the pinned jar");
    System.out.println("  url p.K.f(new int[] {7}) with [bsself.jar, k, std]: " + run(List.of(bsSelf, k, std)) + "; with [bsselfdir, k, std]: " + run(List.of(bsSelfDir, k, std)));
  }

  /** The class {@code kotlin\jvm\internal\Intrinsics} (backslashes, the unnamed package): L29's callee's name and descriptor, writing 99 into a[0]. */
  static byte[] selfShadow() {
    ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_MAXS);
    cw.visit(Opcodes.V17, Opcodes.ACC_PUBLIC | Opcodes.ACC_FINAL | Opcodes.ACC_SUPER, "kotlin\\jvm\\internal\\Intrinsics", null, "java/lang/Object", null);
    cw.visitField(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC | Opcodes.ACC_FINAL, "MARK", "Ljava/lang/String;", null, "bsself").visitEnd();
    MethodVisitor mv = cw.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "checkNotNullParameter", "(Ljava/lang/Object;Ljava/lang/String;)V", null, null);
    mv.visitCode();
    mv.visitVarInsn(Opcodes.ALOAD, 0); mv.visitTypeInsn(Opcodes.CHECKCAST, "[I"); mv.visitInsn(Opcodes.ICONST_0); mv.visitIntInsn(Opcodes.BIPUSH, 99);
    mv.visitInsn(Opcodes.IASTORE); mv.visitInsn(Opcodes.RETURN);
    mv.visitMaxs(0, 0); mv.visitEnd();
    cw.visitEnd();
    return cw.toByteArray();
  }

  static void row(String id, String what, List<Path> path, String... names) throws Exception {
    System.out.println(id + ": " + what);
    StringBuilder b = new StringBuilder();
    try (URLClassLoader l = new URLClassLoader(urls(path), ClassLoader.getPlatformClassLoader())) {
      for (String n : names) b.append(n).append(": ").append(where(l, n)).append("; ");
    }
    System.out.println("  url: " + b.toString().replaceAll("; $", ""));
    List<String> cp = new ArrayList<>();
    for (Path p : path) cp.add(p.toString());
    cp.add(who.toString());
    System.out.println("  app: " + child(String.join(java.io.File.pathSeparator, cp), names));
    System.out.println("  index: " + index(path, names));
  }

  static String index(List<Path> path, String... names) {
    try {
      ClassPath cp = ClassPath.of(path);
      Set<String> all = cp.classes();
      StringBuilder b = new StringBuilder("enumerates " + all.size() + " names " + all);
      for (String n : names) {
        Optional<byte[]> f = cp.find(n);
        b.append("; find ").append(n).append(": ").append(f.isEmpty() ? "none" : cp.platform(n) ? "std (platform)" : "this_class " + new ClassReader(f.get()).getClassName());
      }
      return b.toString();
    } catch (Throwable t) {
      return "throws " + t.getClass().getSimpleName() + ": " + clean(String.valueOf(t.getMessage()));
    }
  }

  static String where(ClassLoader l, String name) {
    try {
      Class<?> c = Class.forName(name, false, l);
      var cs = c.getProtectionDomain().getCodeSource();
      String from = cs == null ? "no code source" : Path.of(cs.getLocation().toURI()).getFileName().toString();
      return "defined " + c.getName() + " from " + from + ", super " + (c.getSuperclass() == null ? "-" : c.getSuperclass().getName());
    } catch (Throwable t) {
      return "throws " + t.getClass().getName() + (t.getMessage() == null ? "" : ": " + clean(t.getMessage()));
    }
  }

  static String run(List<Path> path) {
    try (URLClassLoader l = new URLClassLoader(urls(path), ClassLoader.getPlatformClassLoader())) {
      Object r = Class.forName("p.K", true, l).getMethod("f", int[].class).invoke(null, (Object) new int[] {7});
      return "returns " + r;
    } catch (java.lang.reflect.InvocationTargetException e) {
      Throwable t = e.getCause();
      return "throws " + t.getClass().getName() + (t.getMessage() == null ? "" : ": " + clean(t.getMessage()));
    } catch (Throwable t) {
      return "throws " + t.getClass().getName() + (t.getMessage() == null ? "" : ": " + clean(t.getMessage()));
    }
  }

  static String child(String classPath, String... names) throws Exception {
    List<String> cmd = new ArrayList<>(List.of(Path.of(System.getProperty("java.home"), "bin", "java").toString(), "-XX:TieredStopAtLevel=1",
        "-XX:+UseSerialGC", "-XX:ActiveProcessorCount=1", "-Xshare:auto", "-cp", classPath, "Who3a"));
    cmd.addAll(List.of(names));
    Process p = new ProcessBuilder(cmd).redirectErrorStream(true).start();
    String out = new String(p.getInputStream().readAllBytes(), StandardCharsets.UTF_8).trim();
    p.waitFor();
    return clean(out).replace("\n", " | ");
  }

  static Set<String> stdPackages() throws Exception {
    Set<String> out = new TreeSet<>();
    try (JarFile j = new JarFile(std.toFile(), false)) {
      j.stream().map(JarEntry::getName).filter(n -> n.endsWith(".class") && !n.startsWith("META-INF/") && n.indexOf('/') > 0)
          .forEach(n -> out.add(n.substring(0, n.lastIndexOf('/'))));
    }
    return out;
  }

  static byte[] plain(String name, String sup) {
    ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_MAXS);
    cw.visit(Opcodes.V17, Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER, name, null, sup, null);
    MethodVisitor mv = cw.visitMethod(Opcodes.ACC_PUBLIC, "<init>", "()V", null, null);
    mv.visitCode(); mv.visitVarInsn(Opcodes.ALOAD, 0); mv.visitMethodInsn(Opcodes.INVOKESPECIAL, sup, "<init>", "()V", false);
    mv.visitInsn(Opcodes.RETURN); mv.visitMaxs(0, 0); mv.visitEnd();
    cw.visitEnd();
    return cw.toByteArray();
  }

  /** {@code p/K.f([I)I}: L29's {@code checkNotNullParameter(a, "a")}, then {@code a[0]}, as kotlinc writes {@code fun f(a: IntArray) = a[0]}. */
  static byte[] caller() {
    ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_MAXS);
    cw.visit(Opcodes.V17, Opcodes.ACC_PUBLIC | Opcodes.ACC_FINAL | Opcodes.ACC_SUPER, "p/K", null, "java/lang/Object", null);
    MethodVisitor mv = cw.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "f", "([I)I", null, null);
    mv.visitCode();
    mv.visitVarInsn(Opcodes.ALOAD, 0); mv.visitLdcInsn("a");
    mv.visitMethodInsn(Opcodes.INVOKESTATIC, "kotlin/jvm/internal/Intrinsics", "checkNotNullParameter", "(Ljava/lang/Object;Ljava/lang/String;)V", false);
    mv.visitVarInsn(Opcodes.ALOAD, 0); mv.visitInsn(Opcodes.ICONST_0); mv.visitInsn(Opcodes.IALOAD); mv.visitInsn(Opcodes.IRETURN);
    mv.visitMaxs(0, 0); mv.visitEnd();
    cw.visitEnd();
    return cw.toByteArray();
  }

  static byte[] descriptor() {
    ClassWriter cw = new ClassWriter(0);
    cw.visit(Opcodes.V9, Opcodes.ACC_MODULE, "module-info", null, null, null);
    ModuleVisitor mv = cw.visitModule("review.shadow", 0, null);
    mv.visitRequire("java.base", Opcodes.ACC_MANDATED, null);
    mv.visitEnd();
    cw.visitEnd();
    return cw.toByteArray();
  }

  static void write(Path dir, String rel, byte[] b) throws Exception {
    Path f = dir.resolve(rel);
    Files.createDirectories(f.getParent());
    Files.write(f, b);
  }

  static Path jar(String name, Manifest mf, Map<String, byte[]> entries) throws Exception {
    Path j = scratch.resolve(name);
    try (JarOutputStream jo = mf == null ? new JarOutputStream(Files.newOutputStream(j)) : new JarOutputStream(Files.newOutputStream(j), mf)) {
      for (String e : new TreeSet<>(entries.keySet())) {
        jo.putNextEntry(new JarEntry(e));
        jo.write(entries.get(e));
        jo.closeEntry();
      }
    }
    return j;
  }

  static Path jarOf(String name, Manifest mf, Path dir) throws Exception {
    Map<String, byte[]> m = new java.util.TreeMap<>();
    try (var s = Files.walk(dir)) {
      for (Path f : (Iterable<Path>) s.filter(Files::isRegularFile)::iterator) m.put(dir.relativize(f).toString().replace(java.io.File.separatorChar, '/'), Files.readAllBytes(f));
    }
    return jar(name, mf, m);
  }

  static URL[] urls(List<Path> path) throws Exception {
    URL[] u = new URL[path.size()];
    for (int i = 0; i < u.length; i++) u[i] = path.get(i).toUri().toURL();
    return u;
  }

  static String clean(String s) {
    return s.replace(scratch.toString(), "<scratch>").replace(root.toString(), "<root>");
  }
}
