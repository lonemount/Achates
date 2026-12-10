package review;

import achates.fixture.Compilers;
import achates.lift.ClassPath;
import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import java.io.ByteArrayInputStream;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.IOException;
import java.lang.invoke.MethodHandles;
import java.lang.reflect.InvocationTargetException;
import java.net.URL;
import java.net.URLClassLoader;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Comparator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import java.util.Set;
import java.util.TreeMap;
import java.util.TreeSet;
import java.util.jar.JarOutputStream;
import java.util.jar.Manifest;
import java.util.zip.CRC32;
import java.util.zip.ZipEntry;
import java.util.zip.ZipOutputStream;
import org.objectweb.asm.ClassReader;
import org.objectweb.asm.ClassVisitor;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.FieldVisitor;
import org.objectweb.asm.Label;
import org.objectweb.asm.MethodVisitor;
import org.objectweb.asm.ModuleVisitor;
import org.objectweb.asm.Opcodes;

/**
 * Reviewer probes of M6-T2a, step 0, round 3 (docs/reviews/M6-T2a.md, "Step 0, round 3"): the second redesign of "Task 2: the
 * design" (decision "M6-T2a-r2"), attacked by its question for round 3.
 *
 * <ul>
 * <li>{@code form}: each form of a class-path element, planted, and read two ways: {@code url}, the pinned JVM with the
 * harness's loader (a {@code URLClassLoader} over the class path, parent the platform loader: {@code WorkerMain},
 * {@code WitnessRunner}, {@code MonitorRun}), and {@code index}, today's class-path index ({@code achates.lift.ClassPath},
 * the one CP1 to CP4 and P2k are to be built on): the names it enumerates, those in a package of the pinned jar, and where it
 * reads a name from. The r2 note's section 1 forms first (the same ids), then the forms that section did not plant: a
 * directory entry and an empty entry under a trusted name, a module descriptor under a trusted name, {@code ACC_MODULE} below
 * version 53, symbolic links, the manifest's spellings that {@code java.util.jar} reads ({@code Class-Path} under a lowercase
 * entry name, an uppercase attribute name, a continuation line, a named section, a directory value), a backslash, a leading
 * slash, an uppercase extension. {@code app}, the application loader of a child JVM ({@code tools/Who3a.java}), for the two
 * forms that need one: {@code -Xbootclasspath/a} and an empty element of {@code -cp}.</li>
 * <li>{@code inject}: F1's class, part (b): the program's own code defines a class named {@code kotlin.jvm.internal.Intrinsics}
 * with {@code Lookup.defineClass} before anything loads the name, through a full-privilege lookup on {@code kotlin.jvm.internal.Ref}
 * (the r2 note's {@code inject}); its {@code checkNotNullParameter} behaves as the pinned one on what it is given (returns on a
 * non-null value, throws {@code NullPointerException} on {@code null}) and also writes {@code T[0]} of {@code kt/Side3a.kt}, an
 * extracted constant that {@code g} reads. The run of {@code g("a")} with and without the injection; today's lifter and checker
 * on {@code g} ({@code bin/achates extract}, {@code check}).</li>
 * <li>{@code ranges3a}: the platform calls of {@code kt/Extra3a.kt} (in-place forms that KU1's grammar does not name by their
 * spelling, compound assignment, and forms outside the grammar), with the {@code invokestatic} descriptors outside the fourteen.</li>
 * <li>{@code cli}: {@code bin/achates extract} and {@code jvm-run} on a class path with an empty element (after the unit, in
 * the middle, before the unit): since C2-T4a a usage refusal, exit 2 with the element's 1-based position and no product.</li>
 * </ul>
 * Usage: {@code Forms3a <set dir> <scratch dir> <repo root> <Who3a's class dir>}.
 */
public class Forms3a {
  static final String INTR = "kotlin.jvm.internal.Intrinsics";
  static Path scratch, std, who, root, lib;

  public static void main(String[] args) throws Exception {
    Path set = Path.of(args[0]).toAbsolutePath();
    scratch = Files.createDirectories(Path.of(args[1]).toAbsolutePath().resolve("forms3a"));
    root = Path.of(args[2]).toAbsolutePath();
    who = Path.of(args[3]).toAbsolutePath();
    std = Compilers.kotlinStdlib();
    lib = std.getParent();
    byte[] shadow = shadowIntrinsics("shadow");
    Files.write(scratch.resolve("shadow-intrinsics.class"), shadow);

    System.out.println("== form: the forms of a class-path element (the r2 note's section 1, then the forms it did not plant), read by the harness's loader (url) and today's index (index)");
    // the r2 note's rows
    Path d1 = dir("d1");
    put(d1, "p/A", cls("p/A", "dir"));
    row("dir", "a directory element: p/A.class", List.of(d1, std), "p.A");
    Path two1 = jar("two1.jar", mf(), Map.of("p/A.class", cls("p/A", "two1")));
    Path two2 = jar("two2.jar", mf(), Map.of("p/A.class", cls("p/A", "two2")));
    row("two-elements", "p/A in two jars", List.of(two1, two2, std), "p.A");
    Path mr = jar("mr.jar", mf("Multi-Release: true"), Map.of("p/A.class", cls("p/A", "root"), "META-INF/versions/9/p/A.class", cls("p/A", "v9")));
    row("mr-v9", "Multi-Release: true, p/A at the root and at META-INF/versions/9/", List.of(mr, std), "p.A");
    Path plain = jar("plain-v9.jar", mf(), Map.of("p/A.class", cls("p/A", "root"), "META-INF/versions/9/p/A.class", cls("p/A", "v9")));
    row("plain-v9", "no Multi-Release attribute, the same two entries", List.of(plain, std), "p.A");
    Path v22 = jar("mr-v22.jar", mf("Multi-Release: true"), Map.of("p/A.class", cls("p/A", "root"), "META-INF/versions/22/p/A.class", cls("p/A", "v22")));
    row("mr-v22", "Multi-Release: true, p/A at the root and at META-INF/versions/22/ (above the pinned 21)", List.of(v22, std), "p.A");
    Path f3 = jar("mr-f3.jar", mf("Multi-Release: true"), Map.of("META-INF/versions/9/kotlin/jvm/internal/Intrinsics.class", shadow));
    row("mr-f3", "F3's member: Multi-Release: true, the shadow Intrinsics at META-INF/versions/9/ only, before std", List.of(f3, std), INTR);
    Path mi = jar("mr-mi.jar", mf("Multi-Release: true"), Map.of("META-INF/versions/9/module-info.class", cls("module-info", "versioned-class-module-info")));
    row("mr-module-info-class", "Multi-Release: true, a class (no ACC_MODULE) called module-info at META-INF/versions/9/ only", List.of(mi, std), "module-info");
    Path md = jar("mr-md.jar", mf("Multi-Release: true"), Map.of("META-INF/versions/9/module-info.class", moduleDescriptor("module-info")));
    row("mr-module-descriptor", "Multi-Release: true, a module descriptor at META-INF/versions/9/module-info.class", List.of(md, std), "module-info");
    Path n5 = jar("mr-n5.jar", mf("Multi-Release: true"), Map.of("META-INF/versions/9/p/Sub.class", cls("META-INF/versions/9/p/Sub", "n5")));
    row("mr-n5", "Multi-Release: true, META-INF/versions/9/p/Sub.class that says META-INF/versions/9/p/Sub (M4-T2a's N5)", List.of(n5, std), "META-INF.versions.9.p.Sub");
    Path n5p = jar("plain-n5.jar", mf(), Map.of("META-INF/versions/9/p/Sub.class", cls("META-INF/versions/9/p/Sub", "s27")));
    row("plain-s27", "no attribute, the same entry (M4-T2a's S27)", List.of(n5p, std), "META-INF.versions.9.p.Sub");
    Path mx = jar("mr-metainf.jar", mf("Multi-Release: true"), Map.of("META-INF/x/Y.class", cls("META-INF/x/Y", "metainf")));
    row("mr-metainf", "Multi-Release: true, META-INF/x/Y.class that says META-INF/x/Y", List.of(mx, std), "META-INF.x.Y");
    Path cpd = dir("cp");
    jarAt(cpd.resolve("s.jar"), mf(), Map.of("kotlin/jvm/internal/Intrinsics.class", shadow, "q/Hidden.class", cls("q/Hidden", "class-path")));
    Path cpu = jarAt(cpd.resolve("u.jar"), mf("Class-Path: s.jar"), Map.of("p/A.class", cls("p/A", "u")));
    row("class-path", "u.jar with Class-Path: s.jar (beside it, not on the class path; the shadow Intrinsics and q/Hidden), before std", List.of(cpu, std), INTR, "q.Hidden");
    Path ixd = dir("index");
    jarAt(ixd.resolve("s2.jar"), mf(), Map.of("kotlin/jvm/internal/Intrinsics.class", shadow, "q/Hidden.class", cls("q/Hidden", "index")));
    Path ixu = jarAt(ixd.resolve("u.jar"), mf(), Map.of("p/A.class", cls("p/A", "u"),
        "META-INF/INDEX.LIST", "JarIndex-Version: 1.0\n\nu.jar\np\n\ns2.jar\nkotlin/jvm/internal\nq\n\n".getBytes(StandardCharsets.UTF_8)));
    row("index-list", "u.jar with META-INF/INDEX.LIST naming s2.jar (beside it, not on the class path) for kotlin/jvm/internal and q, before std", List.of(ixu, std), INTR, "q.Hidden");
    ByteArrayOutputStream inner = new ByteArrayOutputStream();
    try (JarOutputStream o = new JarOutputStream(inner)) { entry(o, "kotlin/jvm/internal/Intrinsics.class", shadow); entry(o, "q/Hidden.class", cls("q/Hidden", "nested")); }
    Path nest = jar("nested.jar", mf(), Map.of("lib/s.jar", inner.toByteArray(), "p/A.class", cls("p/A", "u")));
    row("nested", "a jar holding lib/s.jar (the shadow Intrinsics and q/Hidden), before std", List.of(nest, std), INTR, "q.Hidden");
    Path dm = dir("dirmf");
    Files.createDirectories(dm.resolve("META-INF"));
    Files.writeString(dm.resolve("META-INF/MANIFEST.MF"), "Manifest-Version: 1.0\r\nMulti-Release: true\r\nClass-Path: s.jar\r\n\r\n");
    jarAt(dm.resolve("s.jar"), mf(), Map.of("q/Hidden.class", cls("q/Hidden", "dir-class-path")));
    put(dm, "META-INF/versions/9/kotlin/jvm/internal/Intrinsics", shadow);
    row("dir-manifest", "a directory with META-INF/MANIFEST.MF (Multi-Release, Class-Path: s.jar) and META-INF/versions/9/kotlin/jvm/internal/Intrinsics.class, before std", List.of(dm, std), INTR, "q.Hidden");
    Path wn = jar("wrong-name.jar", mf(), Map.of("kotlin/jvm/internal/Intrinsics.class", cls("q/Other", "wrong-name")));
    row("wrong-name", "kotlin/jvm/internal/Intrinsics.class that says q/Other, before std", List.of(wn, std), INTR, "q.Other");
    Path wn2 = jar("wrong-name2.jar", mf(), Map.of("q/Fake.class", shadow));
    row("wrong-name2", "q/Fake.class that says kotlin/jvm/internal/Intrinsics, before std", List.of(wn2, std), INTR, "q.Fake");
    Path dup = duplicate("dup.jar", "p/A.class", cls("p/A", "first"), cls("p/A", "secnd"));
    row("duplicate", "one jar with the entry p/A.class twice (MARK first, then secnd)", List.of(dup, std), "p.A");
    Path after = dir("after");
    put(after, "kotlin/jvm/internal/Intrinsics", shadow);
    row("after-std", "the shadow Intrinsics in a directory after std", List.of(std, after), INTR);
    signed();
    Path sealed = jar("sealed.jar", mf("Sealed: true"), Map.of("p/A.class", cls("p/A", "sealed")));
    Path sd = dir("sealed-dir");
    put(sd, "p/B", cls("p/B", "dir"));
    row("sealed", "sealed.jar (Sealed: true) with p/A, a directory with p/B", List.of(sealed, sd, std), "p.A", "p.B");
    Files.createDirectories(scratch.resolve("bang!"));
    jarAt(scratch.resolve("bang"), mf(), Map.of("p/A.class", cls("p/A", "bang-file")));
    Path bang = jarAt(scratch.resolve("bang!/u.jar"), mf(), Map.of("p/A.class", cls("p/A", "bang-inner")));
    row("bang", "an element at <scratch>/bang!/u.jar (p/A, MARK bang-inner) beside a jar called <scratch>/bang (p/A, MARK bang-file)", List.of(bang, std), "p.A");
    Files.createDirectories(scratch.resolve("h#x %20"));
    Path hash = jarAt(scratch.resolve("h#x %20/u.jar"), mf(), Map.of("p/A.class", cls("p/A", "hash")));
    row("hash", "an element at <scratch>/h#x %20/u.jar", List.of(hash, std), "p.A");
    Path junk = scratch.resolve("junk.jar");
    Files.writeString(junk, "not a zip");
    row("not-a-zip", "a file that is no zip, before std", List.of(junk, std), INTR);
    row("missing", "an element that does not exist, before std", List.of(scratch.resolve("missing.jar"), std), INTR);
    Path boot = jar("boot.jar", mf(), Map.of("kotlin/jvm/internal/Intrinsics.class", shadow));
    System.out.println("form bootclasspath: -Xbootclasspath/a:boot.jar (the shadow Intrinsics), class path std\n  app: "
        + child(null, List.of("-Xbootclasspath/a:" + boot), who + File.pathSeparator + std, INTR));

    // the forms the r2 note's section 1 did not plant
    System.out.println("-- forms the r2 note did not plant");
    Path dirEntry = jarWithDirectoryEntry("dir-entry.jar", "kotlin/jvm/internal/Intrinsics.class/");
    row("dir-entry-class", "a jar whose only entry under the trusted name is a directory entry kotlin/jvm/internal/Intrinsics.class/, before std", List.of(dirEntry, std), INTR);
    Path emptyEntry = jar("empty-entry.jar", mf(), Map.of("kotlin/jvm/internal/Intrinsics.class", new byte[0]));
    row("empty-class-entry", "a zero-byte entry kotlin/jvm/internal/Intrinsics.class, before std", List.of(emptyEntry, std), INTR);
    Path trunc = jar("truncated-entry.jar", mf(), Map.of("kotlin/jvm/internal/Intrinsics.class", Arrays.copyOf(shadow, 40)));
    row("truncated-class-entry", "the shadow's first 40 bytes (the magic and part of the constant pool) as kotlin/jvm/internal/Intrinsics.class, before std", List.of(trunc, std), INTR);
    Path mdName = jar("md-under-name.jar", mf(), Map.of("kotlin/jvm/internal/Intrinsics.class", moduleDescriptor("module-info")));
    row("md-under-name", "a module descriptor (ACC_MODULE, version 53, this_class module-info) at the root path kotlin/jvm/internal/Intrinsics.class, before std", List.of(mdName, std), INTR);
    Path mdDir = dir("md-dir");
    put(mdDir, "kotlin/jvm/internal/Intrinsics", moduleDescriptor("module-info"));
    row("md-under-name-dir", "the same descriptor as a directory's kotlin/jvm/internal/Intrinsics.class, before std", List.of(mdDir, std), INTR);
    Path acc52 = jar("acc-module-52.jar", mf(), Map.of("kotlin/jvm/internal/Intrinsics.class", shadowIntrinsicsAt(Opcodes.V1_8, Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER | Opcodes.ACC_MODULE, "acc52")));
    row("acc-module-52", "the shadow Intrinsics with ACC_MODULE (0x8000) set at class-file version 52, before std", List.of(acc52, std), INTR);
    Path mi52 = jar("module-info-52.jar", mf(), Map.of("p/module-info.class", cls("p/module-info", "mi52", Opcodes.V1_8, Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER | Opcodes.ACC_MODULE)));
    row("module-info-52", "p/module-info.class with ACC_MODULE set at version 52 (no Module attribute), a class by the JVMS of 52", List.of(mi52, std), "p.module-info");
    symlinks();
    manifests(shadow);
    Path ext = jar("ext-case.jar", mf(), Map.of("kotlin/jvm/internal/Intrinsics.CLASS", shadow));
    row("class-ext-case", "the shadow at kotlin/jvm/internal/Intrinsics.CLASS (uppercase extension), before std", List.of(ext, std), INTR);
    Path bs = jar("backslash.jar", mf(), Map.of("kotlin\\jvm\\internal\\Intrinsics.class", shadow));
    row("backslash", "the shadow at the entry name kotlin\\jvm\\internal\\Intrinsics.class, before std", List.of(bs, std), INTR);
    Path ls = jar("leading-slash.jar", mf(), Map.of("/kotlin/jvm/internal/Intrinsics.class", shadow));
    row("leading-slash", "the shadow at the entry name /kotlin/jvm/internal/Intrinsics.class, before std", List.of(ls, std), INTR);
    Path dot = jar("dot-segment.jar", mf(), Map.of("kotlin/./jvm/internal/Intrinsics.class", shadow));
    row("dot-segment", "the shadow at the entry name kotlin/./jvm/internal/Intrinsics.class, before std", List.of(dot, std), INTR);
    emptyElement(shadow);

    System.out.println("== inject: F1's class, part (b): the program's own code defines the shadow with Lookup.defineClass, then g (kt/Side3a.kt) runs");
    inject(set);

    System.out.println("== ranges3a: the platform calls of kt/Extra3a.kt (" + Compilers.version("kotlinc") + ", flags " + Compilers.flags("kotlinc") + "), grouped by the set of calls");
    Path extra = Files.createDirectories(scratch.resolve("extra"));
    compile("kotlinc", set.resolve("kt/Extra3a.kt"), extra);
    Map<String, Set<String>> calls = P2k2a.census(extra);
    Map<String, List<String>> groups = new TreeMap<>(Comparator.comparing((String k) -> k.isEmpty() ? 0 : k.split(", ").length).thenComparing(k -> k));
    calls.forEach((m, s) -> groups.computeIfAbsent(String.join(", ", s), k -> new ArrayList<>()).add(m));
    groups.forEach((k, ms) -> System.out.println("ranges3a {" + k + "}" + (k.isEmpty() ? " (no platform call)" : "") + ": " + String.join(" ", ms)));
    Set<String> outside = new TreeSet<>();
    calls.forEach((m, s) -> s.stream().filter(c -> c.startsWith("invokestatic ") && !P2k2a.FOURTEEN.contains(c.substring(13))).forEach(c -> outside.add(c.substring(13) + " <- " + m)));
    System.out.println("ranges3a: platform invokestatic descriptors outside KU1's fourteen: " + outside.size());
    outside.forEach(s -> System.out.println("ranges3a outside " + s));
  }

  // ---- a row: url (the harness's loader), index (today's index), app (a child JVM) when asked ----

  static void row(String id, String what, List<Path> path, String... names) throws Exception {
    System.out.println("form " + id + ": " + what);
    StringBuilder b = new StringBuilder();
    try (URLClassLoader l = loader(path)) {
      for (String n : names) b.append(n).append(": ").append(where(l, n)).append("; ");
    }
    System.out.println("  url: " + b.toString().replaceAll("; $", ""));
    System.out.println("  index: " + index(path, names));
  }

  static String index(List<Path> path, String... names) {
    try {
      ClassPath cp = ClassPath.of(path);
      Set<String> all = cp.classes();
      Set<String> kotlin = new TreeSet<>();
      for (String n : all) if (n.startsWith("kotlin.") || n.startsWith("kotlin\\")) kotlin.add(n);
      StringBuilder b = new StringBuilder("enumerates " + all.size() + " names" + (all.size() <= 3 ? " " + all : "") + (kotlin.isEmpty() ? "" : ", in kotlin packages " + kotlin));
      for (String n : names) {
        Optional<byte[]> f = cp.find(n);
        b.append("; find ").append(n).append(": ").append(f.isEmpty() ? "none" : cp.platform(n) ? "std (platform)" : (f.get().length == 0 ? "0 bytes" : "MARK " + mark(f.get())));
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
      String m;
      try { m = String.valueOf(c.getField("MARK").get(null)); } catch (NoSuchFieldException e) { m = "-"; }
      return "from " + from + ", MARK " + m;
    } catch (Throwable t) {
      return "throws " + t.getClass().getName() + (t.getMessage() == null ? "" : ": " + clean(t.getMessage()));
    }
  }

  static String child(Path cwd, List<String> options, String classPath, String... args) throws Exception {
    List<String> cmd = new ArrayList<>(List.of(Path.of(System.getProperty("java.home"), "bin", "java").toString(), "-XX:TieredStopAtLevel=1", "-XX:+UseSerialGC", "-XX:ActiveProcessorCount=1", "-Xshare:auto"));
    cmd.addAll(options);
    cmd.add("-cp");
    cmd.add(classPath);
    cmd.add("Who3a");
    cmd.addAll(List.of(args));
    ProcessBuilder pb = new ProcessBuilder(cmd).redirectErrorStream(true);
    if (cwd != null) pb.directory(cwd.toFile());
    Process p = pb.start();
    String out = new String(p.getInputStream().readAllBytes(), StandardCharsets.UTF_8).trim();
    p.waitFor();
    return clean(out).replace("\n", " | ");
  }

  static String clean(String s) {
    return s.replace(scratch.toString(), "<scratch>").replace(root.toString(), "<root>");
  }

  static String mark(byte[] b) {
    String[] m = {"-"};
    try {
      new ClassReader(b).accept(new ClassVisitor(Opcodes.ASM9) {
        @Override public FieldVisitor visitField(int acc, String n, String d, String s, Object v) { if (n.equals("MARK")) m[0] = String.valueOf(v); return null; }
      }, ClassReader.SKIP_CODE);
    } catch (RuntimeException e) {
      return "(unreadable: " + e.getClass().getSimpleName() + ")";
    }
    return m[0];
  }

  static URLClassLoader loader(List<Path> path) throws IOException {
    URL[] u = new URL[path.size()];
    for (int i = 0; i < u.length; i++) u[i] = path.get(i).toUri().toURL();
    return new URLClassLoader(u, ClassLoader.getPlatformClassLoader());
  }

  // ---- the forms the r2 note did not plant ----

  static void symlinks() throws Exception {
    Path target = dir("sl-target");
    put(target, "p/A", cls("p/A", "linked-dir"));
    Path sl = dir("sl");
    try {
      Files.createSymbolicLink(sl.resolve("p"), target.resolve("p"));
    } catch (UnsupportedOperationException | IOException e) {
      System.out.println("form symlink-dir: skipped (" + e.getClass().getSimpleName() + ")");
      return;
    }
    row("symlink-dir", "a directory element whose p/ is a symbolic link to another directory holding A.class", List.of(sl, std), "p.A");
    Path elem = scratch.resolve("sl-elem");
    Files.createSymbolicLink(elem, target);
    row("elem-symlink", "an element that is a symbolic link to a directory", List.of(elem, std), "p.A");
    Path dl = dir("sl-dangling");
    Files.createDirectories(dl.resolve("p"));
    Files.createSymbolicLink(dl.resolve("p/B.class"), scratch.resolve("nowhere.class"));
    put(dl, "p/A", cls("p/A", "beside-dangling"));
    row("dangling", "a directory element whose p/B.class is a dangling symbolic link (p/A.class a file)", List.of(dl, std), "p.A", "p.B");
    Path loop = dir("sl-loop");
    put(loop, "p/A", cls("p/A", "loop"));
    Files.createSymbolicLink(loop.resolve("q"), loop);
    row("symlink-loop", "a directory element holding p/A.class and a symbolic link q -> the element itself", List.of(loop, std), "p.A", "q.p.A");
  }

  static void manifests(byte[] shadow) throws Exception {
    Path d = dir("mf");
    jarAt(d.resolve("s.jar"), mf(), Map.of("kotlin/jvm/internal/Intrinsics.class", shadow, "q/Hidden.class", cls("q/Hidden", "via-class-path")));
    Path sdir = Files.createDirectories(d.resolve("sdir"));
    put(sdir, "kotlin/jvm/internal/Intrinsics", shadow);
    put(sdir, "q/Hidden", cls("q/Hidden", "via-class-path-dir"));
    Path lower = rawManifestJar(d.resolve("mf-lower.jar"), "meta-inf/manifest.mf", "Manifest-Version: 1.0\r\nClass-Path: s.jar\r\n\r\n");
    row("mf-lower-name", "u.jar whose manifest entry is called meta-inf/manifest.mf (lowercase) and says Class-Path: s.jar, before std", List.of(lower, std), INTR, "q.Hidden");
    Path attr = rawManifestJar(d.resolve("mf-attr.jar"), "META-INF/MANIFEST.MF", "Manifest-Version: 1.0\r\nCLASS-PATH: s.jar\r\n\r\n");
    row("mf-attr-case", "u.jar whose manifest says CLASS-PATH: s.jar (uppercase attribute name), before std", List.of(attr, std), INTR, "q.Hidden");
    Path cont = rawManifestJar(d.resolve("mf-cont.jar"), "META-INF/MANIFEST.MF", "Manifest-Version: 1.0\r\nClass-Path: s.\r\n jar\r\n\r\n");
    row("mf-continuation", "u.jar whose manifest says Class-Path: s. then a continuation line ' jar', before std", List.of(cont, std), INTR, "q.Hidden");
    Path named = rawManifestJar(d.resolve("mf-named.jar"), "META-INF/MANIFEST.MF", "Manifest-Version: 1.0\r\n\r\nName: p/A.class\r\nClass-Path: s.jar\r\n\r\n");
    row("mf-named-section", "u.jar whose manifest holds Class-Path: s.jar in a named section only, before std", List.of(named, std), INTR, "q.Hidden");
    Path dirValue = rawManifestJar(d.resolve("mf-dir.jar"), "META-INF/MANIFEST.MF", "Manifest-Version: 1.0\r\nClass-Path: sdir/\r\n\r\n");
    row("cp-dir-value", "u.jar whose manifest says Class-Path: sdir/ (a directory beside it holding the shadow and q/Hidden), before std", List.of(dirValue, std), INTR, "q.Hidden");
    Path twoMf = rawManifestJar(d.resolve("mf-two.jar"), "META-INF/MANIFEST.MF", "Manifest-Version: 1.0\r\n\r\n", "meta-inf/manifest.mf", "Manifest-Version: 1.0\r\nClass-Path: s.jar\r\n\r\n");
    row("mf-two-names", "u.jar with META-INF/MANIFEST.MF (no Class-Path) and meta-inf/manifest.mf (Class-Path: s.jar), before std", List.of(twoMf, std), INTR, "q.Hidden");
  }

  static void emptyElement(byte[] shadow) throws Exception {
    Path cwd = dir("empty-cwd");
    put(cwd, "q/Empty", cls("q/Empty", "cwd"));
    put(cwd, "kotlin/jvm/internal/Intrinsics", shadow);
    System.out.println("form empty-element: java -cp <who>:<lib/*>::<std> run in a directory holding q/Empty.class and the shadow Intrinsics (an empty element in the middle); the index asked of Path.of(\"\") there");
    System.out.println("  app: " + child(cwd, List.of(), who + File.pathSeparator + lib + "/*" + File.pathSeparator + File.pathSeparator + std, "--index", "q.Empty", INTR));
  }

  // ---- part (b): the side-effecting shadow ----

  static void inject(Path set) throws Exception {
    Path unit = Files.createDirectories(scratch.resolve("side"));
    compile("kotlinc", set.resolve("kt/Side3a.kt"), unit);
    byte[] side = sideEffectIntrinsics();
    for (boolean injected : new boolean[] {false, true}) {
      try (URLClassLoader l = loader(List.of(unit, std))) {
        String defined = "";
        if (injected) {
          Class<?> ref = Class.forName("kotlin.jvm.internal.Ref", false, l);
          Class<?> made = MethodHandles.privateLookupIn(ref, MethodHandles.lookup()).defineClass(side);
          defined = "defined " + made.getName() + " by Lookup.defineClass in the harness's loader (" + (made.getClassLoader() == l) + "); ";
        }
        Class<?> k = Class.forName("review.Side3aKt", true, l);
        var g = k.getMethod("g", int[].class);
        Object r1 = call(g, new int[0]);
        Object r2 = call(g, (Object) null);
        int[] t = (int[]) k.getField("T").get(null);
        System.out.println("inject " + (injected ? "with the shadow" : "without the shadow (the pinned Intrinsics)") + ": " + defined + "g(new int[0]) = " + r1 + ", g(null) throws " + r2 + ", T[0] after = " + t[0]
            + "; Intrinsics " + where(l, INTR));
      }
    }
    Path ir = scratch.resolve("side-ir.json");
    Path manifest = scratch.resolve("side-manifest.json");
    String log = achates(List.of("extract", "--compiler", "kotlinc", "--classpath", unit.toString(), "--entry", "review.Side3aKt#g([I)I", "--out", ir.toString()));
    if (log != null) {
      System.out.println("inject achates extract: " + log);
    } else {
      JsonNode m = new ObjectMapper().readTree(ir.toFile()).get("methods").get(0);
      StringBuilder b = new StringBuilder("inject achates extract g: ");
      if (m.has("refused")) {
        for (JsonNode r : m.get("refused")) b.append(r.get("code").asText()).append(r.has("detail") ? "(" + r.get("detail").asText() + ")" : "").append(' ');
      } else {
        b.append("LIFTED");
        for (JsonNode s : m.get("body")) b.append(' ').append(s.get("k").asText());
        b.append("; consts ").append(new ObjectMapper().readTree(ir.toFile()).path("consts").toString());
      }
      System.out.println(b.toString().trim());
      String log2 = achates(List.of("check", ir.toString(), "--out", manifest.toString()));
      if (log2 != null) {
        System.out.println("inject achates check: " + log2);
      } else {
        JsonNode mm = new ObjectMapper().readTree(manifest.toFile()).get("methods").get(0);
        System.out.println("inject achates check g: " + mm.toString());
      }
    }
    // N22's second route ("or the parse should stop"), built by C2-T4a: a class-path option refuses an empty element (exit 2, one
    // line with its 1-based position, no product). Until then the CLI dropped the element after the unit (exit 0, a document
    // from the unit alone). Each line is the exit, the number of lines the command printed and the last of them, and whether
    // the product was written; a command that exits 0 prints "exit 0", so a parse that drops or reads the element again differs.
    String ps = File.pathSeparator;
    String entry = "review.Side3aKt#g([I)I";
    System.out.println("== cli: bin/achates extract --classpath '<unit>::' (an empty element after the unit)");
    System.out.println("cli empty element: " + refusal(scratch.resolve("empty-ir.json"), "extract", "--compiler", "kotlinc", "--classpath", unit + ps + ps, "--entry", entry));
    System.out.println("== cli: the empty element in the middle, as the JVM's form empty-element has it ('<unit>::<std>'), for the lifter and for the harness; and before the unit (':<unit>')");
    System.out.println("cli empty element, extract, middle: " + refusal(scratch.resolve("empty-mid-ir.json"), "extract", "--compiler", "kotlinc", "--classpath", unit + ps + ps + std, "--entry", entry));
    System.out.println("cli empty element, extract, first: " + refusal(scratch.resolve("empty-first-ir.json"), "extract", "--compiler", "kotlinc", "--classpath", ps + unit, "--entry", entry));
    Path inputs = Files.writeString(scratch.resolve("empty-in.ndjson"), "");
    System.out.println("cli empty element, jvm-run, middle: " + refusal(null, "jvm-run", "--no-cache", "--classpath", unit + ps + ps + std, "--method", entry, "--inputs", inputs.toString()));
  }

  /**
   * bin/achates with the arguments (and {@code --out <product>} when a product is named): the exit code, the number of lines
   * it printed on both streams, the last of them, and whether the product exists afterwards.
   */
  static String refusal(Path product, String... args) throws Exception {
    List<String> cmd = new ArrayList<>();
    cmd.add(root.resolve("bin/achates").toString());
    cmd.addAll(List.of(args));
    if (product != null) {
      Files.deleteIfExists(product);
      cmd.addAll(List.of("--out", product.toString()));
    }
    Process p = new ProcessBuilder(cmd).redirectErrorStream(true).start();
    String log = new String(p.getInputStream().readAllBytes(), StandardCharsets.UTF_8).trim();
    int code = p.waitFor();
    String[] lines = log.isEmpty() ? new String[0] : log.split("\n");
    return "exit " + code + ", " + lines.length + (lines.length == 1 ? " line" : " lines") + (lines.length == 0 ? "" : ": " + clean(lines[lines.length - 1]))
        + (product == null ? "" : "; a document written: " + Files.exists(product));
  }

  static Object call(java.lang.reflect.Method m, Object arg) {
    try {
      return m.invoke(null, arg);
    } catch (InvocationTargetException e) {
      return e.getCause().getClass().getName();
    } catch (Throwable t) {
      return "failed: " + t;
    }
  }

  /** bin/achates with the arguments; null when it exits 0, else the exit code and the log's last line. */
  static String achates(List<String> args) throws Exception {
    List<String> cmd = new ArrayList<>();
    cmd.add(root.resolve("bin/achates").toString());
    cmd.addAll(args);
    Process p = new ProcessBuilder(cmd).redirectErrorStream(true).start();
    String log = new String(p.getInputStream().readAllBytes(), StandardCharsets.UTF_8).trim();
    int code = p.waitFor();
    if (code == 0) return null;
    String[] lines = log.split("\n");
    return "exit " + code + ": " + clean(lines[lines.length - 1]);
  }

  static void compile(String compiler, Path source, Path outDir) throws IOException {
    List<Compilers.Problem> problems = Compilers.compile(compiler, source, outDir);
    if (!problems.isEmpty()) {
      for (Compilers.Problem p : problems) System.err.println(source.getFileName() + ":" + p.line() + ": " + p.message());
      throw new IllegalStateException(compiler + " failed on " + source);
    }
  }

  // ---- planting ----

  static byte[] cls(String name, String mark) { return cls(name, mark, Opcodes.V17, Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER); }

  static byte[] cls(String name, String mark, int version, int access) {
    ClassWriter w = new ClassWriter(0);
    w.visit(version, access, name, null, "java/lang/Object", null);
    w.visitField(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC | Opcodes.ACC_FINAL, "MARK", "Ljava/lang/String;", null, mark).visitEnd();
    w.visitEnd();
    return w.toByteArray();
  }

  /** The shadow: a public class kotlin/jvm/internal/Intrinsics with MARK and compare(II)I that returns 42. */
  static byte[] shadowIntrinsics(String mark) { return shadowIntrinsicsAt(Opcodes.V17, Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER, mark); }

  static byte[] shadowIntrinsicsAt(int version, int access, String mark) {
    ClassWriter w = new ClassWriter(0);
    w.visit(version, access, "kotlin/jvm/internal/Intrinsics", null, "java/lang/Object", null);
    w.visitField(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC | Opcodes.ACC_FINAL, "MARK", "Ljava/lang/String;", null, mark).visitEnd();
    MethodVisitor m = w.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "compare", "(II)I", null, null);
    m.visitCode();
    m.visitIntInsn(Opcodes.BIPUSH, 42);
    m.visitInsn(Opcodes.IRETURN);
    m.visitMaxs(1, 2);
    m.visitEnd();
    w.visitEnd();
    return w.toByteArray();
  }

  /**
   * The side-effecting shadow: kotlin/jvm/internal/Intrinsics whose checkNotNullParameter(Object, String) throws
   * NullPointerException on null (as the pinned one does), and otherwise writes 99 into review.Side3aKt.T[0] and returns.
   */
  static byte[] sideEffectIntrinsics() {
    ClassWriter w = new ClassWriter(ClassWriter.COMPUTE_MAXS);
    w.visit(Opcodes.V17, Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER, "kotlin/jvm/internal/Intrinsics", null, "java/lang/Object", null);
    w.visitField(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC | Opcodes.ACC_FINAL, "MARK", "Ljava/lang/String;", null, "side-effect").visitEnd();
    MethodVisitor m = w.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "checkNotNullParameter", "(Ljava/lang/Object;Ljava/lang/String;)V", null, null);
    m.visitCode();
    Label ok = new Label();
    m.visitVarInsn(Opcodes.ALOAD, 0);
    m.visitJumpInsn(Opcodes.IFNONNULL, ok);
    m.visitTypeInsn(Opcodes.NEW, "java/lang/NullPointerException");
    m.visitInsn(Opcodes.DUP);
    m.visitVarInsn(Opcodes.ALOAD, 1);
    m.visitMethodInsn(Opcodes.INVOKESPECIAL, "java/lang/NullPointerException", "<init>", "(Ljava/lang/String;)V", false);
    m.visitInsn(Opcodes.ATHROW);
    m.visitLabel(ok);
    m.visitFrame(Opcodes.F_SAME, 0, null, 0, null);
    m.visitFieldInsn(Opcodes.GETSTATIC, "review/Side3aKt", "T", "[I");
    m.visitInsn(Opcodes.ICONST_0);
    m.visitIntInsn(Opcodes.BIPUSH, 99);
    m.visitInsn(Opcodes.IASTORE);
    m.visitInsn(Opcodes.RETURN);
    m.visitMaxs(0, 0);
    m.visitEnd();
    w.visitEnd();
    return w.toByteArray();
  }

  static byte[] moduleDescriptor(String thisClass) {
    ClassWriter w = new ClassWriter(0);
    w.visit(Opcodes.V9, Opcodes.ACC_MODULE, thisClass, null, null, null);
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

  /** A jar with p/A.class (MARK u) and the manifest text given under each entry name given (name, text, name, text, ...). */
  static Path rawManifestJar(Path f, String... nameAndText) throws IOException {
    try (ZipOutputStream o = new ZipOutputStream(Files.newOutputStream(f))) {
      for (int i = 0; i < nameAndText.length; i += 2) entry(o, nameAndText[i], nameAndText[i + 1].getBytes(StandardCharsets.UTF_8));
      entry(o, "p/A.class", cls("p/A", "u"));
    }
    return f;
  }

  static Path jarWithDirectoryEntry(String name, String dirEntry) throws IOException {
    Path f = scratch.resolve(name);
    try (ZipOutputStream o = new ZipOutputStream(Files.newOutputStream(f))) {
      o.putNextEntry(new ZipEntry(dirEntry));
      o.closeEntry();
      entry(o, "p/A.class", cls("p/A", "u"));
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
    Path f = scratch.resolve(file);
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
    if (!Files.isExecutable(bin.resolve("keytool")) || !Files.isExecutable(bin.resolve("jarsigner"))) {
      System.out.println("form signed: skipped (no keytool or jarsigner beside java)");
      return;
    }
    Path ks = scratch.resolve("probe.ks");
    Files.deleteIfExists(ks);
    Path in = jar("to-sign.jar", mf(), Map.of("p/A.class", cls("p/A", "signed")));
    Path out = scratch.resolve("signed.jar");
    exec(List.of(bin.resolve("keytool").toString(), "-J-XX:TieredStopAtLevel=1", "-J-XX:ActiveProcessorCount=1", "-genkeypair", "-keystore", ks.toString(), "-storepass", "probepass", "-keypass", "probepass",
        "-alias", "probe", "-keyalg", "EC", "-dname", "CN=probe", "-validity", "2"));
    exec(List.of(bin.resolve("jarsigner").toString(), "-J-XX:TieredStopAtLevel=1", "-J-XX:ActiveProcessorCount=1", "-keystore", ks.toString(), "-storepass", "probepass", "-signedjar", out.toString(), in.toString(), "probe"));
    row("signed", "a signed jar with p/A (a key made here)", List.of(out, std), "p.A");
    Path changed = scratch.resolve("signed-changed.jar");
    try (java.util.jar.JarFile j = new java.util.jar.JarFile(out.toFile(), false); ZipOutputStream o = new ZipOutputStream(Files.newOutputStream(changed))) {
      for (var e = j.entries(); e.hasMoreElements();) {
        java.util.jar.JarEntry z = e.nextElement();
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
