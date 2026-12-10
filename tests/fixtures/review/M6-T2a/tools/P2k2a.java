package review;

import achates.fixture.Compilers;
import achates.lift.ClassPath;
import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import java.io.ByteArrayInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.net.URL;
import java.net.URLClassLoader;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import java.util.Set;
import java.util.TreeMap;
import java.util.TreeSet;
import java.util.jar.Attributes;
import java.util.jar.JarEntry;
import java.util.jar.JarFile;
import java.util.jar.JarOutputStream;
import java.util.jar.Manifest;
import java.util.stream.Stream;
import org.objectweb.asm.ClassReader;
import org.objectweb.asm.ClassVisitor;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.MethodVisitor;
import org.objectweb.asm.Opcodes;

/**
 * Reviewer probes of M6-T2a, step 0, round 2 (docs/reviews/M6-T2a.md, "Step 0, round 2"): the redesign of "Task 2: the design"
 * (decision "M6-T2a-r1"), attacked by its question for round 2.
 *
 * <ul>
 * <li>{@code ranges}: the platform calls of each function of kt/Ranges2a.kt (the constructs of KU1's closed list written in place,
 * stored, taken as a parameter, reversed, with {@code contains}), and the platform {@code invokestatic} descriptors outside KU1's
 * fourteen.</li>
 * <li>{@code packages}: the pinned jar's packages, from its root class entries, as P2k reads them.</li>
 * <li>{@code index}: the lifter's class-path index ({@code achates.lift.ClassPath}, the one P2k is to be built on) on class paths
 * that hold the unit's shadow {@code Intrinsics} before and after the jar, the architect's second and third members, the two names
 * that the jar's reflection loads, a multi-release unit jar whose versioned entry is the shadow, a byte-identical copy of the jar
 * and a re-zipped copy: which analysed names lie in a package of the jar (what P2k would stop), and from where the index reads a
 * name.</li>
 * <li>{@code member}: the three members of F1's class on the pinned JVM, with the harness's loader (a {@code URLClassLoader} over
 * the class path, parent the platform loader), the unit before and after the jar.</li>
 * <li>{@code mr}: the multi-release unit jar on the JVM, before and after the pinned jar.</li>
 * <li>{@code reflect}: the two reflection targets, unit classes in packages the jar lacks, reached on purpose.</li>
 * <li>{@code achates}: today's lifter on the multi-release class path.</li>
 * <li>{@code reach}: tools/Reach2a.java from the seven K rows, L29's three and KS4's constructor.</li>
 * </ul>
 * The unit classes of the members and the reflection targets are built with ASM here (they need the standard library on no
 * compile path); each marks a system property when it runs. Usage: {@code P2k2a <set dir> <scratch dir> <repo root>}.
 */
public class P2k2a {
  static final List<String> ROOTS = List.of(
      "kotlin/UInt.constructor-impl(I)I", "kotlin/ULong.constructor-impl(J)J", "kotlin/UByte.constructor-impl(B)B", "kotlin/UShort.constructor-impl(S)S",
      "kotlin/jvm/internal/Intrinsics.compare(II)I", "kotlin/UnsignedKt.uintCompare(II)I", "kotlin/UnsignedKt.ulongCompare(JJ)I",
      "kotlin/jvm/internal/Intrinsics.checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V", "kotlin/jvm/internal/Intrinsics.checkNotNull(Ljava/lang/Object;)V",
      "kotlin/jvm/internal/Intrinsics.checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V", "kotlin/NoWhenBranchMatchedException.<init>()V");
  static final Set<String> FOURTEEN = Set.of(
      "java/lang/Integer.divideUnsigned(II)I", "java/lang/Integer.remainderUnsigned(II)I", "java/lang/Integer.compareUnsigned(II)I", "java/lang/Integer.toUnsignedLong(I)J",
      "java/lang/Long.divideUnsigned(JJ)J", "java/lang/Long.remainderUnsigned(JJ)J", "java/lang/Long.compareUnsigned(JJ)I",
      "kotlin/UInt.constructor-impl(I)I", "kotlin/ULong.constructor-impl(J)J", "kotlin/UByte.constructor-impl(B)B", "kotlin/UShort.constructor-impl(S)S",
      "kotlin/jvm/internal/Intrinsics.compare(II)I", "kotlin/UnsignedKt.uintCompare(II)I", "kotlin/UnsignedKt.ulongCompare(JJ)I");
  static final String INTRINSICS = "kotlin.jvm.internal.Intrinsics";
  /** The scratch directory and the checkout root, written as {@code <out>} and {@code <root>} in a stop that names a path. */
  static Path SCRATCH, ROOT;

  static String norm(String s) {
    return s.replace(SCRATCH.toString(), "<out>").replace(ROOT.toString(), "<root>");
  }

  public static void main(String[] args) throws Exception {
    Path set = Path.of(args[0]).toAbsolutePath();
    Path scratch = Path.of(args[1]).toAbsolutePath();
    Path root = Path.of(args[2]).toAbsolutePath();
    SCRATCH = scratch;
    ROOT = root;
    Path jar = Compilers.kotlinStdlib();
    Path kt = Files.createDirectories(scratch.resolve("p2k-kt"));
    Path shadow = Files.createDirectories(scratch.resolve("p2k-shadow"));
    Path knpe = Files.createDirectories(scratch.resolve("p2k-knpe"));
    Path companion = Files.createDirectories(scratch.resolve("p2k-companion"));
    Path refl = Files.createDirectories(scratch.resolve("p2k-refl"));
    compile("kotlinc", set.resolve("kt/Ranges2a.kt"), kt);
    compile("javac", set.resolve("java/kotlin/jvm/internal/Intrinsics.java"), shadow);
    plant(companion, "kotlin/UInt$Companion", "(Lkotlin/jvm/internal/DefaultConstructorMarker;)V", false, "review.p2k.companion");
    plant(knpe, "kotlin/KotlinNullPointerException", "()V", false, "review.p2k.knpe");
    plant(refl, "kotlin/reflect/jvm/internal/ReflectionFactoryImpl", "()V", false, "review.p2k.factory");
    plant(refl, "android/os/Build$VERSION", "()V", true, "review.p2k.sdk");
    Path mr = scratch.resolve("unit-mr.jar");
    multiRelease(mr, shadow.resolve("kotlin/jvm/internal/Intrinsics.class"));
    Path copy = scratch.resolve("copy-of-stdlib.jar");
    Files.copy(jar, copy);
    Path rezip = scratch.resolve("rezip.jar");
    rezip(jar, rezip);

    System.out.println("== ranges: the platform calls of kt/Ranges2a.kt (" + Compilers.version("kotlinc") + ", flags " + Compilers.flags("kotlinc") + "), grouped by the set of calls");
    Map<String, Set<String>> calls = census(kt);
    Map<String, List<String>> groups = new TreeMap<>(Comparator.comparing((String k) -> k.isEmpty() ? 0 : k.split(", ").length).thenComparing(k -> k));
    calls.forEach((m, s) -> groups.computeIfAbsent(String.join(", ", s), k -> new ArrayList<>()).add(m));
    groups.forEach((k, ms) -> System.out.println("ranges {" + k + "}" + (k.isEmpty() ? " (no platform call)" : "") + ": " + String.join(" ", ms)));
    Set<String> outside = new TreeSet<>();
    calls.forEach((m, s) -> s.stream().filter(c -> c.startsWith("invokestatic ") && !FOURTEEN.contains(c.substring(13))).forEach(c -> outside.add(c.substring(13) + " <- " + m)));
    System.out.println("ranges: platform invokestatic descriptors outside KU1's fourteen: " + outside.size());
    outside.forEach(s -> System.out.println("ranges outside " + s));

    System.out.println("== packages: the pinned jar's root class entries, by package (P2k's set)");
    Set<String> packages = packages(jar);
    System.out.println("packages " + packages.size() + ": " + String.join(" ", packages));

    System.out.println("== index: achates.lift.ClassPath on each class path: the analysed names in a package of the jar, and where a name is read from");
    index("shadow:kt:jar (the harness's order)", List.of(shadow, kt, jar), packages, INTRINSICS);
    index("jar:shadow:kt (the jar first)", List.of(jar, shadow, kt), packages, INTRINSICS);
    index("knpe:kt:jar (a unit kotlin.KotlinNullPointerException, L29's member)", List.of(knpe, kt, jar), packages, "kotlin.KotlinNullPointerException");
    index("companion:kt:jar (a unit kotlin.UInt$Companion, the K row's own class)", List.of(companion, kt, jar), packages, "kotlin.UInt$Companion");
    index("refl:kt:jar (the two names the jar's reflection loads)", List.of(refl, kt, jar), packages, "kotlin.reflect.jvm.internal.ReflectionFactoryImpl");
    index("unit-mr.jar:kt:jar (a multi-release unit jar, the shadow as META-INF/versions/9/kotlin/jvm/internal/Intrinsics.class)", List.of(mr, kt, jar), packages, INTRINSICS);
    index("kt:copy:jar (a byte-identical copy of the pinned jar)", List.of(kt, copy, jar), packages, "kotlin.UInt");
    index("kt:rezip:jar (the pinned jar's entries written again: other bytes)", List.of(kt, rezip, jar), packages, "kotlin.UInt");

    System.out.println("== member: F1's class on the pinned JVM with the harness's loader, the unit before and after the jar");
    for (boolean first : new boolean[] {true, false}) {
      String where = first ? "unit before the jar" : "jar before the unit";
      try (URLClassLoader l = loader(first ? List.of(shadow, kt, jar) : List.of(jar, shadow, kt))) {
        System.out.println("member shadow (" + where + "): Intrinsics from " + from(l, INTRINSICS) + "; inR(5) = " + call(l, "inR-WZ4Q5Ns", 5) + "; loopU(4) = " + call(l, "loopU-WZ4Q5Ns", 4) + "; touch(null) = " + call(l, "touch", (Object) null));
      }
      try (URLClassLoader l = loader(first ? List.of(knpe, kt, jar) : List.of(jar, knpe, kt))) {
        String r;
        try {
          l.loadClass(INTRINSICS).getMethod("checkNotNullParameter", Object.class, String.class).invoke(null, new int[0], "x");
          r = "returned";
        } catch (InvocationTargetException e) {
          r = "threw " + e.getCause().getClass().getName();
        } catch (Throwable t) {
          r = "threw " + t.getClass().getName();
        }
        System.out.println("member L29 (" + where + "): checkNotNullParameter(new int[0], \"x\") " + r + "; KotlinNullPointerException from " + from(l, "kotlin.KotlinNullPointerException"));
      }
      try (URLClassLoader l = loader(first ? List.of(companion, kt, jar) : List.of(jar, companion, kt))) {
        System.clearProperty("review.p2k.companion");
        String v = String.valueOf(call(l, "loopU-WZ4Q5Ns", 3));
        System.out.println("member companion (" + where + "): loopU(3) = " + v + "; the unit's kotlin.UInt$Companion " + (System.getProperty("review.p2k.companion") != null ? "ran inside UInt's initialization" : "did not run") + "; UInt$Companion from " + from(l, "kotlin.UInt$Companion"));
      }
    }

    System.out.println("== mr: the multi-release unit jar on the pinned JVM with the harness's loader");
    for (boolean first : new boolean[] {true, false}) {
      try (URLClassLoader l = loader(first ? List.of(mr, kt, jar) : List.of(kt, jar, mr))) {
        System.out.println("mr (" + (first ? "unit jar before the pinned jar" : "pinned jar before the unit jar") + "): Intrinsics from " + from(l, INTRINSICS) + "; inR(5) = " + call(l, "inR-WZ4Q5Ns", 5) + "; loopU(4) = " + call(l, "loopU-WZ4Q5Ns", 4) + "; touch(null) = " + call(l, "touch", (Object) null));
      }
    }

    System.out.println("== reflect: the two names the jar's reflection loads, supplied by the unit (packages the jar lacks)");
    for (boolean first : new boolean[] {true, false}) {
      try (URLClassLoader l = loader(first ? List.of(refl, jar) : List.of(jar, refl))) {
        System.clearProperty("review.p2k.factory");
        System.clearProperty("review.p2k.sdk");
        String a;
        try {
          Method m = l.loadClass("kotlin.jvm.internal.Reflection").getMethod("getOrCreateKotlinClass", Class.class);
          m.setAccessible(true);
          a = String.valueOf(m.invoke(null, Object.class));
        } catch (InvocationTargetException e) {
          a = "threw " + e.getCause().getClass().getName();
        }
        String b;
        try {
          Method m = l.loadClass("kotlin.ExceptionsKt").getMethod("addSuppressed", Throwable.class, Throwable.class);
          m.setAccessible(true);   // declared in the package-private multifile part ExceptionsKt__ExceptionsKt
          m.invoke(null, new RuntimeException("a"), new RuntimeException("b"));
          b = "returned";
        } catch (InvocationTargetException e) {
          b = "threw " + e.getCause().getClass().getName();
        }
        System.out.println("reflect (" + (first ? "unit before the jar" : "jar before the unit") + "): Reflection.getOrCreateKotlinClass(Object.class) = " + a + ", the unit's ReflectionFactoryImpl "
            + (System.getProperty("review.p2k.factory") != null ? "was constructed by Reflection.<clinit>" : "did not run") + "; ExceptionsKt.addSuppressed " + b + ", the unit's android.os.Build$VERSION "
            + (System.getProperty("review.p2k.sdk") != null ? "was initialized by ReflectSdkVersion" : "did not run"));
      }
    }

    System.out.println("== achates: today's lifter (bin/achates extract --closure) on unit-mr.jar:kt:jar");
    achates(root, scratch.resolve("ir-mr.json"), mr + ":" + kt + ":" + jar, List.of("review.Ranges2aKt#inR-WZ4Q5Ns(I)Z", "review.Ranges2aKt#touch([I)I", "review.Ranges2aKt#loopU-WZ4Q5Ns(I)I"));

    System.out.println("== reach: the jar's code that the seven K rows, L29's three calls and KS4's constructor can run (tools/Reach2a.java)");
    for (String line : Reach2a.run(jar, ROOTS)) {
      System.out.println(line);
    }
  }

  // ---- the census ----

  static Map<String, Set<String>> census(Path dir) throws IOException {
    Map<String, Set<String>> calls = new LinkedHashMap<>();
    List<Path> files;
    try (Stream<Path> s = Files.walk(dir)) {
      files = s.filter(p -> p.toString().endsWith(".class")).sorted().toList();
    }
    for (Path f : files) {
      ClassReader r = new ClassReader(Files.readAllBytes(f));
      String owner = r.getClassName();
      r.accept(new ClassVisitor(Opcodes.ASM9) {
        @Override
        public MethodVisitor visitMethod(int acc, String name, String desc, String sig, String[] ex) {
          Set<String> set = calls.computeIfAbsent((owner.endsWith("Kt") ? "" : owner + ".") + name, k -> new TreeSet<>());
          return new MethodVisitor(Opcodes.ASM9) {
            @Override
            public void visitMethodInsn(int op, String o, String n, String d, boolean itf) {
              String c = o + "." + n + d;
              if ((o.startsWith("java/") || o.startsWith("kotlin/")) && !c.equals("java/lang/Object.<init>()V") && !c.startsWith("kotlin/jvm/internal/Intrinsics.checkNotNullParameter(")) {
                set.add(org.objectweb.asm.util.Printer.OPCODES[op].toLowerCase() + " " + c);
              }
            }
          };
        }
      }, 0);
    }
    return calls;
  }

  // ---- the jar and the index ----

  static Set<String> packages(Path jar) throws IOException {
    Set<String> out = new TreeSet<>();
    try (JarFile j = new JarFile(jar.toFile(), false)) {
      for (var e = j.entries(); e.hasMoreElements();) {
        String n = e.nextElement().getName();
        if (n.endsWith(".class") && !n.startsWith("META-INF/")) {
          out.add(n.contains("/") ? n.substring(0, n.lastIndexOf('/')).replace('/', '.') : "");
        }
      }
    }
    return out;
  }

  static void index(String label, List<Path> path, Set<String> packages, String name) throws IOException {
    // Since M6-T2g the index checks CP1 to CP4 and P2k at ClassPath.of and every lookup of a stopped index raises its decided stop as
    // checked I/O (L18's carrier; 2.6, "Stops and their order"): the line then pins the stop, which names the rule, the element and the
    // entry, in place of the names P2k would have stopped. An internal failure of the index is not caught (the set fails).
    ClassPath cp;
    Set<String> names;
    try {
      cp = ClassPath.of(path);
      names = cp.classes();
    } catch (IOException e) {
      System.out.println("index " + label + ": the index stops: " + norm(e.getMessage()));
      return;
    }
    List<String> inJar = new ArrayList<>();
    for (String n : names) {
      if (packages.contains(n.contains(".") ? n.substring(0, n.lastIndexOf('.')) : "")) {
        inJar.add(n);
      }
    }
    Optional<byte[]> bytes = cp.find(name);
    String from = bytes.isEmpty() ? "none" : (cp.platform(name) ? "the pinned jar" : "the unit") + " (" + bytes.get().length + " bytes)";
    System.out.println("index " + label + ": " + names.size() + " analysed names, " + inJar.size() + " in a package of the jar" + (inJar.size() > 6 ? " (" + String.join(" ", inJar.subList(0, 3)) + " ...)" : (inJar.isEmpty() ? "" : " (" + String.join(" ", inJar) + ")"))
        + "; " + name + " read from " + from);
  }

  static void multiRelease(Path jar, Path intrinsics) throws IOException {
    Manifest m = new Manifest();
    m.getMainAttributes().put(Attributes.Name.MANIFEST_VERSION, "1.0");
    m.getMainAttributes().put(Attributes.Name.MULTI_RELEASE, "true");
    try (JarOutputStream out = new JarOutputStream(Files.newOutputStream(jar), m)) {
      out.putNextEntry(new JarEntry("META-INF/versions/9/kotlin/jvm/internal/Intrinsics.class"));
      out.write(Files.readAllBytes(intrinsics));
      out.closeEntry();
    }
  }

  static void rezip(Path jar, Path out) throws IOException {
    try (JarFile j = new JarFile(jar.toFile(), false); JarOutputStream o = new JarOutputStream(Files.newOutputStream(out))) {
      for (var e = j.entries(); e.hasMoreElements();) {
        JarEntry z = e.nextElement();
        if (z.isDirectory()) {
          continue;
        }
        JarEntry n = new JarEntry(z.getName());
        n.setTime(0);
        o.putNextEntry(n);
        try (InputStream in = j.getInputStream(z)) {
          o.write(in.readAllBytes());
        }
        o.closeEntry();
      }
    }
  }

  /** A unit class of {@code name} whose constructor of {@code ctorDesc} (or, with {@code clinit}, static initializer) sets {@code property}. */
  static void plant(Path dir, String name, String ctorDesc, boolean clinit, String property) throws IOException {
    ClassWriter w = new ClassWriter(0);
    w.visit(Opcodes.V17, Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER, name, null, "java/lang/Object", null);
    if (name.endsWith("Build$VERSION")) {
      w.visitField(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "SDK_INT", "I", null, 30).visitEnd();
    }
    MethodVisitor c = w.visitMethod(Opcodes.ACC_PUBLIC, "<init>", ctorDesc, null, null);
    c.visitCode();
    c.visitVarInsn(Opcodes.ALOAD, 0);
    c.visitMethodInsn(Opcodes.INVOKESPECIAL, "java/lang/Object", "<init>", "()V", false);
    if (!clinit) {
      mark(c, property);
    }
    c.visitInsn(Opcodes.RETURN);
    c.visitMaxs(2, 2);
    c.visitEnd();
    if (clinit) {
      MethodVisitor s = w.visitMethod(Opcodes.ACC_STATIC, "<clinit>", "()V", null, null);
      s.visitCode();
      mark(s, property);
      s.visitInsn(Opcodes.RETURN);
      s.visitMaxs(2, 0);
      s.visitEnd();
    }
    w.visitEnd();
    Path f = dir.resolve(name + ".class");
    Files.createDirectories(f.getParent());
    Files.write(f, w.toByteArray());
  }

  static void mark(MethodVisitor m, String property) {
    m.visitLdcInsn(property);
    m.visitLdcInsn("ran");
    m.visitMethodInsn(Opcodes.INVOKESTATIC, "java/lang/System", "setProperty", "(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;", false);
    m.visitInsn(Opcodes.POP);
  }

  // ---- the JVM ----

  static URLClassLoader loader(List<Path> path) throws IOException {
    URL[] urls = new URL[path.size()];
    for (int i = 0; i < urls.length; i++) {
      urls[i] = path.get(i).toUri().toURL();
    }
    return new URLClassLoader(urls, ClassLoader.getPlatformClassLoader());
  }

  static String from(URLClassLoader l, String name) {
    try {
      String p = l.loadClass(name).getProtectionDomain().getCodeSource().getLocation().getPath();
      return p.endsWith("/") ? "the unit" : p.endsWith("kotlin-stdlib-2.4.20.jar") ? "the pinned jar" : p.substring(p.lastIndexOf('/') + 1);
    } catch (Throwable t) {
      return "not loadable: " + t.getClass().getName();
    }
  }

  static Object call(URLClassLoader l, String name, Object... args) {
    try {
      Class<?> k = l.loadClass("review.Ranges2aKt");
      Method m = null;
      for (Method x : k.getDeclaredMethods()) {
        if (x.getName().equals(name)) {
          m = x;
        }
      }
      return m.invoke(null, args);
    } catch (InvocationTargetException e) {
      return e.getCause().getClass().getName();
    } catch (Throwable t) {
      return "failed: " + t;
    }
  }

  static void compile(String compiler, Path source, Path outDir) throws IOException {
    List<Compilers.Problem> problems = Compilers.compile(compiler, source, outDir);
    if (!problems.isEmpty()) {
      for (Compilers.Problem p : problems) {
        System.err.println(source.getFileName() + ":" + p.line() + ": " + p.message());
      }
      throw new IllegalStateException(compiler + " failed on " + source);
    }
  }

  // ---- today's lifter ----

  static void achates(Path root, Path out, String classPath, List<String> entries) throws Exception {
    List<String> cmd = new ArrayList<>(List.of(root.resolve("bin/achates").toString(), "extract", "--compiler", "kotlinc", "--closure", "--classpath", classPath, "--out", out.toString()));
    for (String e : entries) {
      cmd.add("--entry");
      cmd.add(e);
    }
    Process p = new ProcessBuilder(cmd).redirectErrorStream(true).start();
    String log = new String(p.getInputStream().readAllBytes());
    int code = p.waitFor();
    if (code != 0) {
      System.out.println("achates mr: exit " + code + " " + norm(log.trim().replace('\n', ' ')));
      return;
    }
    JsonNode doc = new ObjectMapper().readTree(out.toFile());
    for (JsonNode m : doc.get("methods")) {
      StringBuilder b = new StringBuilder("achates mr " + m.get("id").asText() + ": ");
      if (m.has("refused")) {
        for (JsonNode r : m.get("refused")) {
          b.append(r.get("code").asText()).append(r.has("detail") ? "(" + r.get("detail").asText() + ")" : "").append(' ');
        }
      } else {
        b.append("LIFTED");
        for (JsonNode s : m.get("body")) {
          b.append(' ').append(s.get("k").asText());
        }
      }
      System.out.println(b.toString().trim());
    }
  }
}
