import achates.lift.ClassPath;
import java.io.*;
import java.net.URL;
import java.net.URLClassLoader;
import java.nio.charset.StandardCharsets;
import java.nio.file.*;
import java.util.*;
import java.util.jar.*;
import java.util.zip.*;
import org.objectweb.asm.*;

/**
 * Probe (M6-T2a redesign r2, docs/notes/m6-t2a-r2.md, section 1): each form of a class-path element, planted, read three ways:
 *   url    the pinned JVM's URLClassLoader over the class path, parent the platform loader (the harness's loader);
 *   app    the application loader of a child JVM, `java -cp <class path> Who <names>`, with the JVM option the row names, if any;
 *   index  today's class-path index, achates.lift.ClassPath.of(<class path>): the non-platform names it enumerates in a package of the
 *          pinned jar (what P2k reads), and where find() reads the probed name from (its MARK, or the pinned jar).
 * Every planted class carries a static final String MARK that says which bytes it is. "std" is the pinned kotlin-stdlib jar.
 * Usage: java -cp <this probe's classes>:<the CLI's lib/*> Forms <scratch dir> <pinned kotlin-stdlib jar> <Who's class dir>
 */
public class Forms {
  static Path scratch, std, who;
  static final String INTR = "kotlin.jvm.internal.Intrinsics";

  public static void main(String[] a) throws Exception {
    scratch = Path.of(a[0]).toAbsolutePath();
    std = Path.of(a[1]).toAbsolutePath();
    who = Path.of(a[2]).toAbsolutePath();
    byte[] shadow = shadowIntrinsics();
    Files.write(scratch.resolve("shadow-intrinsics.class"), shadow);

    // 1. directory and root entry
    Path d1 = dir("d1");
    put(d1, "p/A", cls("p/A", "dir"));
    row("dir", "a directory element: p/A.class", List.of(d1, std), "p.A");

    // 2. multi-release: a versioned class with the attribute; without it (default and forced); above 21; the F3 member
    Path mr = jar("mr.jar", mf("Multi-Release: true"), Map.of("p/A.class", cls("p/A", "root"), "META-INF/versions/9/p/A.class", cls("p/A", "v9")));
    row("mr-v9", "Multi-Release: true, p/A at the root and at META-INF/versions/9/", List.of(mr, std), "p.A");
    Path plain = jar("plain-v9.jar", mf(), Map.of("p/A.class", cls("p/A", "root"), "META-INF/versions/9/p/A.class", cls("p/A", "v9")));
    row("plain-v9", "no Multi-Release attribute, the same two entries", List.of(plain, std), "p.A");
    rowOpt("plain-v9+force", "the same, the JVM run with -Djdk.util.jar.enableMultiRelease=force", List.of(plain, std), "-Djdk.util.jar.enableMultiRelease=force", "p.A");
    Path v22 = jar("mr-v22.jar", mf("Multi-Release: true"), Map.of("p/A.class", cls("p/A", "root"), "META-INF/versions/22/p/A.class", cls("p/A", "v22")));
    row("mr-v22", "Multi-Release: true, p/A at the root and at META-INF/versions/22/ (above the pinned 21)", List.of(v22, std), "p.A");
    Path f3 = jar("mr-f3.jar", mf("Multi-Release: true"), Map.of("META-INF/versions/9/kotlin/jvm/internal/Intrinsics.class", shadow));
    row("mr-f3", "F3's member: Multi-Release: true, the shadow Intrinsics at META-INF/versions/9/ only, before std", List.of(f3, std), INTR);
    Path mi = jar("mr-mi.jar", mf("Multi-Release: true"), Map.of("META-INF/versions/9/module-info.class", cls("module-info", "versioned-class-module-info")));
    row("mr-module-info-class", "Multi-Release: true, a class (no ACC_MODULE) called module-info at META-INF/versions/9/ only", List.of(mi, std), "module-info");
    Path md = jar("mr-md.jar", mf("Multi-Release: true"), Map.of("META-INF/versions/9/module-info.class", moduleDescriptor()));
    row("mr-module-descriptor", "Multi-Release: true, a module descriptor at META-INF/versions/9/module-info.class", List.of(md, std), "module-info");
    Path n5 = jar("mr-n5.jar", mf("Multi-Release: true"), Map.of("META-INF/versions/9/p/Sub.class", cls("META-INF/versions/9/p/Sub", "n5")));
    row("mr-n5", "Multi-Release: true, META-INF/versions/9/p/Sub.class that says META-INF/versions/9/p/Sub (M4-T2a's N5)", List.of(n5, std), "META-INF.versions.9.p.Sub");
    Path n5p = jar("plain-n5.jar", mf(), Map.of("META-INF/versions/9/p/Sub.class", cls("META-INF/versions/9/p/Sub", "s27")));
    row("plain-s27", "no attribute, the same entry (M4-T2a's S27)", List.of(n5p, std), "META-INF.versions.9.p.Sub");
    Path mx = jar("mr-metainf.jar", mf("Multi-Release: true"), Map.of("META-INF/x/Y.class", cls("META-INF/x/Y", "metainf")));
    row("mr-metainf", "Multi-Release: true, META-INF/x/Y.class that says META-INF/x/Y", List.of(mx, std), "META-INF.x.Y");

    // 3. a manifest's Class-Path, INDEX.LIST, a nested jar
    Path cpd = dir("cp");
    jarAt(cpd.resolve("s.jar"), mf(), Map.of("kotlin/jvm/internal/Intrinsics.class", shadow, "q/Hidden.class", cls("q/Hidden", "class-path")));
    Path cpu = jarAt(cpd.resolve("u.jar"), mf("Class-Path: s.jar"), Map.of("p/A.class", cls("p/A", "u")));
    row("class-path", "u.jar with Class-Path: s.jar (beside it, not on the class path; the shadow Intrinsics and q/Hidden), before std", List.of(cpu, std), INTR, "q.Hidden");
    Path ixd = dir("index");
    jarAt(ixd.resolve("s2.jar"), mf(), Map.of("kotlin/jvm/internal/Intrinsics.class", shadow, "q/Hidden.class", cls("q/Hidden", "index")));
    Path ixu = jarAt(ixd.resolve("u.jar"), mf(), Map.of("p/A.class", cls("p/A", "u"),
        "META-INF/INDEX.LIST", "JarIndex-Version: 1.0\n\nu.jar\np\n\ns2.jar\nkotlin/jvm/internal\nq\n\n".getBytes(StandardCharsets.UTF_8)));
    row("index-list", "u.jar with META-INF/INDEX.LIST naming s2.jar (beside it, not on the class path) for kotlin/jvm/internal and q, before std", List.of(ixu, std), INTR, "q.Hidden");
    rowOpt("index-list+enable", "the same, the JVM run with -Djdk.net.URLClassPath.enableJarIndex=true", List.of(ixu, std), "-Djdk.net.URLClassPath.enableJarIndex=true", INTR, "q.Hidden");
    ByteArrayOutputStream inner = new ByteArrayOutputStream();
    try (JarOutputStream o = new JarOutputStream(inner)) { entry(o, "kotlin/jvm/internal/Intrinsics.class", shadow); entry(o, "q/Hidden.class", cls("q/Hidden", "nested")); }
    Path nest = jar("nested.jar", mf(), Map.of("lib/s.jar", inner.toByteArray(), "p/A.class", cls("p/A", "u")));
    row("nested", "a jar holding lib/s.jar (the shadow Intrinsics and q/Hidden), before std", List.of(nest, std), INTR, "q.Hidden");

    // 4. a directory element's manifest and versioned path
    Path dm = dir("dirmf");
    Files.createDirectories(dm.resolve("META-INF"));
    Files.writeString(dm.resolve("META-INF/MANIFEST.MF"), "Manifest-Version: 1.0\r\nMulti-Release: true\r\nClass-Path: s.jar\r\n\r\n");
    jarAt(dm.resolve("s.jar"), mf(), Map.of("q/Hidden.class", cls("q/Hidden", "dir-class-path")));
    put(dm, "META-INF/versions/9/kotlin/jvm/internal/Intrinsics", shadow);
    row("dir-manifest", "a directory with META-INF/MANIFEST.MF (Multi-Release, Class-Path: s.jar) and META-INF/versions/9/kotlin/jvm/internal/Intrinsics.class, before std", List.of(dm, std), INTR, "q.Hidden");

    // 5. an entry whose name is not its this_class; a name twice in one jar; a name in two elements
    Path wn = jar("wrong-name.jar", mf(), Map.of("kotlin/jvm/internal/Intrinsics.class", cls("q/Other", "wrong-name")));
    row("wrong-name", "kotlin/jvm/internal/Intrinsics.class that says q/Other, before std", List.of(wn, std), INTR, "q.Other");
    Path wn2 = jar("wrong-name2.jar", mf(), Map.of("q/Fake.class", shadow));
    row("wrong-name2", "q/Fake.class that says kotlin/jvm/internal/Intrinsics, before std", List.of(wn2, std), INTR, "q.Fake");
    Path dup = duplicate("dup.jar", "p/A.class", cls("p/A", "first"), cls("p/A", "secnd"));
    row("duplicate", "one jar with the entry p/A.class twice (MARK first, then secnd)", List.of(dup, std), "p.A");
    Path two1 = jar("two1.jar", mf(), Map.of("p/A.class", cls("p/A", "two1")));
    Path two2 = jar("two2.jar", mf(), Map.of("p/A.class", cls("p/A", "two2")));
    row("two-elements", "p/A in two jars", List.of(two1, two2, std), "p.A");
    Path after = dir("after");
    put(after, "kotlin/jvm/internal/Intrinsics", shadow);
    row("after-std", "the shadow Intrinsics in a directory after std", List.of(std, after), INTR);

    // 6. a signed jar, valid and with a changed entry; a sealed package split across elements
    signed();
    Path sealed = jar("sealed.jar", mf("Sealed: true"), Map.of("p/A.class", cls("p/A", "sealed")));
    Path sd = dir("sealed-dir");
    put(sd, "p/B", cls("p/B", "dir"));
    row("sealed", "sealed.jar (Sealed: true) with p/A, a directory with p/B", List.of(sealed, sd, std), "p.A", "p.B");

    // 7. not from the class path: defined by the program's code, a JVM option
    Path w = who;
    String injected = run(List.of("-cp", w + File.pathSeparator + std, "Who", "--inject", scratch.resolve("shadow-intrinsics.class").toString(), INTR));
    System.out.println("row inject: the program defines the shadow Intrinsics with Lookup.defineClass before anything loads it (class path: std)\n  app: " + injected);
    Path boot = jar("boot.jar", mf(), Map.of("kotlin/jvm/internal/Intrinsics.class", shadow));
    System.out.println("row bootclasspath: -Xbootclasspath/a:boot.jar (the shadow Intrinsics), class path std\n  app: "
        + run(List.of("-Xbootclasspath/a:" + boot, "-cp", w + File.pathSeparator + std, "Who", INTR)));

    // 8. element paths that a URL spells differently: "!/" (a jar URL's separator) and "#" (a URL's fragment)
    Files.createDirectories(scratch.resolve("bang!"));
    jarAt(scratch.resolve("bang"), mf(), Map.of("p/A.class", cls("p/A", "bang-file")));
    Path bang = jarAt(scratch.resolve("bang!/u.jar"), mf(), Map.of("p/A.class", cls("p/A", "bang-inner")));
    row("bang", "an element at <scratch>/bang!/u.jar (p/A, MARK bang-inner) beside a jar called <scratch>/bang (p/A, MARK bang-file)", List.of(bang, std), "p.A");
    Files.createDirectories(scratch.resolve("h#x %20"));
    Path hash = jarAt(scratch.resolve("h#x %20/u.jar"), mf(), Map.of("p/A.class", cls("p/A", "hash")));
    row("hash", "an element at <scratch>/h#x %20/u.jar", List.of(hash, std), "p.A");

    // 9. elements the JVM skips
    Path junk = scratch.resolve("junk.jar");
    Files.writeString(junk, "not a zip");
    row("not-a-zip", "a file that is no zip, before std", List.of(junk, std), INTR);
    row("missing", "an element that does not exist, before std", List.of(scratch.resolve("missing.jar"), std), INTR);
  }

  // ---- reading

  static void row(String id, String what, List<Path> path, String... names) throws Exception {
    rowOpt(id, what, path, null, names);
  }

  static void rowOpt(String id, String what, List<Path> path, String option, String... names) throws Exception {
    System.out.println("row " + id + ": " + what);
    if (option == null) {
      StringBuilder b = new StringBuilder();
      try (URLClassLoader l = new URLClassLoader(urls(path), ClassLoader.getPlatformClassLoader())) {
        for (String n : names) b.append(n).append(": ").append(where(l, n)).append("; ");
      }
      System.out.println("  url: " + b.toString().replaceAll("; $", ""));
    }
    List<String> cmd = new ArrayList<>();
    if (option != null) cmd.add(option);
    cmd.add("-cp");
    StringBuilder cp = new StringBuilder(who.toString());
    for (Path p : path) cp.append(File.pathSeparator).append(p);
    cmd.add(cp.toString());
    cmd.add("Who");
    cmd.addAll(List.of(names));
    System.out.println("  app" + (option == null ? "" : " " + option) + ": " + run(cmd));
    if (option == null) System.out.println("  index: " + index(path, names));
  }

  static String index(List<Path> path, String... names) {
    try {
      ClassPath cp = ClassPath.of(path);
      Set<String> kotlin = new TreeSet<>();
      Set<String> all = cp.classes();
      for (String n : all) if (n.startsWith("kotlin.")) kotlin.add(n);
      StringBuilder b = new StringBuilder("enumerates " + all.size() + " names" + (kotlin.isEmpty() ? "" : ", in kotlin packages " + kotlin));
      for (String n : names) {
        Optional<byte[]> f = cp.find(n);
        b.append("; find ").append(n).append(": ").append(f.isEmpty() ? "none" : cp.platform(n) ? "std (platform)" : "MARK " + mark(f.get()));
      }
      return b.toString();
    } catch (Throwable t) {
      return "throws " + t.getClass().getSimpleName() + ": " + String.valueOf(t.getMessage()).replace(scratch.toString(), "<scratch>");
    }
  }

  static String where(ClassLoader l, String name) {
    try {
      Class<?> c = Class.forName(name, false, l);
      var cs = c.getProtectionDomain().getCodeSource();
      String from = cs == null ? "no code source" : Path.of(cs.getLocation().toURI()).getFileName().toString();
      String m;
      try { m = String.valueOf(c.getField("MARK").get(null)); } catch (NoSuchFieldException e) { m = "-"; }
      return "from " + from + ", MARK " + m;
    } catch (Throwable t) {
      return "throws " + t.getClass().getName() + (t.getMessage() == null ? "" : ": " + t.getMessage().replace(scratch.toString(), "<scratch>"));
    }
  }

  static String run(List<String> args) throws Exception {
    List<String> cmd = new ArrayList<>(List.of(Path.of(System.getProperty("java.home"), "bin", "java").toString(), "-XX:TieredStopAtLevel=1", "-XX:+UseSerialGC", "-Xshare:auto"));
    cmd.addAll(args);
    Process p = new ProcessBuilder(cmd).redirectErrorStream(true).start();
    String out = new String(p.getInputStream().readAllBytes(), StandardCharsets.UTF_8).trim();
    p.waitFor();
    return out.replace(scratch.toString(), "<scratch>").replace("\n", " | ");
  }

  static String mark(byte[] b) {
    String[] m = {"-"};
    new ClassReader(b).accept(new ClassVisitor(Opcodes.ASM9) {
      @Override public FieldVisitor visitField(int acc, String n, String d, String s, Object v) { if (n.equals("MARK")) m[0] = String.valueOf(v); return null; }
    }, ClassReader.SKIP_CODE);
    return m[0];
  }

  static URL[] urls(List<Path> path) throws IOException {
    URL[] u = new URL[path.size()];
    for (int i = 0; i < u.length; i++) u[i] = path.get(i).toUri().toURL();
    return u;
  }

  // ---- planting

  static byte[] cls(String name, String mark) {
    ClassWriter w = new ClassWriter(0);
    w.visit(Opcodes.V17, Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER, name, null, "java/lang/Object", null);
    w.visitField(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC | Opcodes.ACC_FINAL, "MARK", "Ljava/lang/String;", null, mark).visitEnd();
    w.visitEnd();
    return w.toByteArray();
  }

  /** The shadow: a public class kotlin/jvm/internal/Intrinsics with MARK "shadow" and compare(II)I that returns 42. */
  static byte[] shadowIntrinsics() {
    ClassWriter w = new ClassWriter(0);
    w.visit(Opcodes.V17, Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER, "kotlin/jvm/internal/Intrinsics", null, "java/lang/Object", null);
    w.visitField(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC | Opcodes.ACC_FINAL, "MARK", "Ljava/lang/String;", null, "shadow").visitEnd();
    MethodVisitor m = w.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "compare", "(II)I", null, null);
    m.visitCode();
    m.visitIntInsn(Opcodes.BIPUSH, 42);
    m.visitInsn(Opcodes.IRETURN);
    m.visitMaxs(1, 2);
    m.visitEnd();
    w.visitEnd();
    return w.toByteArray();
  }

  static byte[] moduleDescriptor() {
    ClassWriter w = new ClassWriter(0);
    w.visit(Opcodes.V9, Opcodes.ACC_MODULE, "module-info", null, null, null);
    ModuleVisitor mv = w.visitModule("probe.m", 0, null);
    mv.visitRequire("java.base", Opcodes.ACC_MANDATED, null);
    mv.visitEnd();
    w.visitEnd();
    return w.toByteArray();
  }

  static Path dir(String name) throws IOException { return Files.createDirectories(scratch.resolve(name)); }

  static void put(Path dir, String internalName, byte[] bytes) throws IOException {
    Path f = dir.resolve(internalName + ".class");
    Files.createDirectories(f.getParent());
    Files.write(f, bytes);
  }

  static Manifest mf(String... attrs) throws IOException {
    StringBuilder b = new StringBuilder("Manifest-Version: 1.0\r\n");
    for (String s : attrs) b.append(s).append("\r\n");
    b.append("\r\n");
    return new Manifest(new ByteArrayInputStream(b.toString().getBytes(StandardCharsets.UTF_8)));
  }

  static Path jar(String name, Manifest m, Map<String, byte[]> entries) throws IOException { return jarAt(scratch.resolve(name), m, entries); }

  static Path jarAt(Path f, Manifest m, Map<String, byte[]> entries) throws IOException {
    try (JarOutputStream o = new JarOutputStream(Files.newOutputStream(f), m)) {
      for (var e : new TreeMap<>(entries).entrySet()) entry(o, e.getKey(), e.getValue());
    }
    return f;
  }

  static void entry(ZipOutputStream o, String name, byte[] bytes) throws IOException {
    o.putNextEntry(new ZipEntry(name));
    o.write(bytes);
    o.closeEntry();
  }

  /** A jar whose central directory holds `name` twice: written with a placeholder of the same length, then renamed in place. */
  static Path duplicate(String file, String name, byte[] first, byte[] second) throws IOException {
    String other = name.substring(0, name.length() - 7) + "Z.class";
    Path f = jar(file, mf(), new LinkedHashMap<>());
    try (JarOutputStream o = new JarOutputStream(Files.newOutputStream(f), mf())) {
      ZipEntry a = new ZipEntry(name); a.setMethod(ZipEntry.STORED); a.setSize(first.length); a.setCrc(crc(first));
      o.putNextEntry(a); o.write(first); o.closeEntry();
      ZipEntry b = new ZipEntry(other); b.setMethod(ZipEntry.STORED); b.setSize(second.length); b.setCrc(crc(second));
      o.putNextEntry(b); o.write(second); o.closeEntry();
    }
    byte[] bytes = Files.readAllBytes(f);
    byte[] from = other.getBytes(StandardCharsets.UTF_8), to = name.getBytes(StandardCharsets.UTF_8);
    for (int i = 0; i + from.length <= bytes.length; i++) {
      if (Arrays.equals(bytes, i, i + from.length, from, 0, from.length)) System.arraycopy(to, 0, bytes, i, to.length);
    }
    Files.write(f, bytes);
    return f;
  }

  static long crc(byte[] b) { CRC32 c = new CRC32(); c.update(b); return c.getValue(); }

  /** A jar with p/A signed by a key made here; a copy whose p/A.class bytes were changed after signing. */
  static void signed() throws Exception {
    Path bin = Path.of(System.getProperty("java.home"), "bin");
    Path ks = scratch.resolve("probe.ks");
    Files.deleteIfExists(ks);
    Path in = jar("to-sign.jar", mf(), Map.of("p/A.class", cls("p/A", "signed")));
    Path out = scratch.resolve("signed.jar");
    exec(List.of(bin.resolve("keytool").toString(), "-J-XX:TieredStopAtLevel=1", "-genkeypair", "-keystore", ks.toString(), "-storepass", "probepass", "-keypass", "probepass",
        "-alias", "probe", "-keyalg", "EC", "-dname", "CN=probe", "-validity", "2"));
    exec(List.of(bin.resolve("jarsigner").toString(), "-J-XX:TieredStopAtLevel=1", "-keystore", ks.toString(), "-storepass", "probepass", "-signedjar", out.toString(), in.toString(), "probe"));
    row("signed", "a signed jar with p/A (a key made here)", List.of(out, std), "p.A");
    Path changed = scratch.resolve("signed-changed.jar");
    try (JarFile j = new JarFile(out.toFile(), false); ZipOutputStream o = new ZipOutputStream(Files.newOutputStream(changed))) {
      for (var e = j.entries(); e.hasMoreElements();) {
        JarEntry z = e.nextElement();
        byte[] b = j.getInputStream(z).readAllBytes();
        entry(o, z.getName(), z.getName().equals("p/A.class") ? cls("p/A", "chang") : b);
      }
    }
    row("signed-changed", "the same jar, p/A.class's bytes changed after signing", List.of(changed, std), "p.A");
  }

  static void exec(List<String> cmd) throws Exception {
    Process p = new ProcessBuilder(cmd).redirectErrorStream(true).start();
    String o = new String(p.getInputStream().readAllBytes(), StandardCharsets.UTF_8);
    if (p.waitFor() != 0) throw new IOException(cmd.get(0) + " failed: " + o);
  }
}
