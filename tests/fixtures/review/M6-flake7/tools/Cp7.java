import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.TreeMap;
import java.util.TreeSet;
import java.util.stream.Stream;
import javax.tools.Diagnostic;

/**
 * The reviewer's driver for M6-flake7, rounds 1 and 2 (no fixture marker). Compiled in RunCatalog's unnamed package with the self-test's units, so it
 * calls the branch's (or a plant's) {@code plantClassPath}, {@code isThirdPartyKotlinJar}, {@code classPathEntries}, {@code compileMemory},
 * {@code writeMemoryJar} and {@code requireInstalledEntries}: the steps of {@code RunCatalog.plant} after the patch, in its order.
 *
 * <pre>
 *   java Cp7 names                                   N1-N6: the class path of a planted install, by jar name; the self-test's own check
 *   java Cp7 build &lt;lib&gt; &lt;root&gt; &lt;probe&gt; &lt;work&gt;      L1, L2, K0-K2, C1 over the install &lt;lib&gt; (main's jars, kotlin-&lt;v&gt;.jar, kotlin-metadata-jvm)
 *   java Cp7 build-lk ...                            the same without C1 (for the plants)
 * </pre>
 *
 * One line per check, {@code ok   <id> ...} or {@code FAIL <id> ...: <why>}; exit 1 when one fails.
 */
public class Cp7 {
  static int failed = 0;

  static void check(String id, boolean ok, String why) {
    System.out.println((ok ? "ok   " : "FAIL ") + id + (ok || why.isEmpty() ? "" : ": " + why));
    if (!ok) failed++;
  }

  /** The install of a branch whose lifter reads frontend/kotlin (M6-T1c): main's 38 jars (docs/notes/m6-flake7.md), Achates' kotlin jar and the reader's library. */
  static final List<String> INSTALL = List.of("adapter-0.1.0.jar", "affected-0.1.0.jar", "annotations-13.0.jar", "asm-9.10.1.jar",
      "asm-analysis-9.10.1.jar", "asm-commons-9.10.1.jar", "asm-tree-9.10.1.jar", "asm-util-9.10.1.jar", "cli-0.1.0.jar", "conformance-0.1.0.jar",
      "coverage-0.1.0.jar", "diff-0.1.0.jar", "ecj-3.46.100.jar", "emit-0.1.0.jar", "evidence-0.1.0.jar", "fixture-0.1.0.jar", "generator-0.1.0.jar",
      "ir-0.1.0.jar", "jackson-annotations-2.22.jar", "jackson-core-2.22.3.jar", "jackson-databind-2.22.3.jar", "jdkclosure-0.1.0.jar",
      "jvmrun-0.1.0.jar", "kotlin-0.1.0.jar", "kotlin-build-tools-api-2.4.20.jar", "kotlin-compiler-embeddable-2.4.20.jar",
      "kotlin-daemon-embeddable-2.4.20.jar", "kotlin-metadata-jvm-2.4.20.jar", "kotlin-reflect-1.6.10.jar", "kotlin-script-runtime-2.4.20.jar",
      "kotlin-stdlib-2.4.20.jar", "kotlinx-coroutines-core-jvm-1.8.0.jar", "license-0.1.0.jar", "lift-0.1.0.jar", "own-0.1.0.jar",
      "picocli-4.7.7.jar", "scan-0.1.0.jar", "structure-0.1.0.jar", "value-0.1.0.jar", "verify-0.1.0.jar");
  /** The Kotlin compiler's jars (frontend/fixture's kotlinc and what it brings): "the Kotlin ones" under every reading of mutation.md, "The build". */
  static final List<String> COMPILER = List.of("kotlin-build-tools-api-2.4.20.jar", "kotlin-compiler-embeddable-2.4.20.jar",
      "kotlin-daemon-embeddable-2.4.20.jar", "kotlin-reflect-1.6.10.jar", "kotlin-script-runtime-2.4.20.jar");
  /** The other third-party jars, none of them Kotlin's: on every class path, as before the change. */
  static final List<String> OTHERS = List.of("annotations-13.0.jar", "asm-9.10.1.jar", "asm-analysis-9.10.1.jar", "asm-commons-9.10.1.jar",
      "asm-tree-9.10.1.jar", "asm-util-9.10.1.jar", "ecj-3.46.100.jar", "jackson-annotations-2.22.jar", "jackson-core-2.22.3.jar",
      "jackson-databind-2.22.3.jar", "kotlinx-coroutines-core-jvm-1.8.0.jar", "picocli-4.7.7.jar");
  /** The libraries frontend/kotlin compiles against (its build's kotlin-metadata-jvm, and kotlin-stdlib for kotlin.Metadata). */
  static final List<String> LIBRARIES = List.of("kotlin-metadata-jvm-2.4.20.jar", "kotlin-stdlib-2.4.20.jar");

  static List<String> classPath(List<String> names, String own) {
    Path lib = Path.of("install/lib");
    List<Path> jars = names.stream().map(lib::resolve).sorted().toList();
    return RunCatalog.plantClassPath(jars, lib.resolve(own)).stream().map(p -> p.getFileName().toString()).toList();
  }

  static void names() {
    for (String own : List.of("lift-0.1.0.jar", "kotlin-0.1.0.jar", "own-0.1.0.jar", "ir-0.1.0.jar")) {
      List<String> cp = classPath(INSTALL, own);
      check("N1 " + own + ": the planted module's own jar is left out", !cp.contains(own), String.join(" ", cp));
      List<String> missing = new ArrayList<>();
      for (String jar : INSTALL) if (jar.matches("[a-z]+-0\\.1\\.0\\.jar") && !jar.equals(own) && !cp.contains(jar)) missing.add(jar);
      for (String jar : OTHERS) if (!cp.contains(jar)) missing.add(jar);
      check("N2 " + own + ": every other project jar (kotlin-0.1.0.jar among them) and every non-Kotlin third-party jar stays", missing.isEmpty(),
          "left out " + String.join(" ", missing));
      List<String> kept = COMPILER.stream().filter(cp::contains).toList();
      check("N3 " + own + ": the Kotlin compiler's jars are left out", kept.isEmpty(), "kept " + String.join(" ", kept));
      // N6 (round 2): mutation.md, "The build": kotlin-metadata-jvm and kotlin-stdlib "stay for the module kotlin alone"
      boolean kotlin = own.equals("kotlin-0.1.0.jar");
      List<String> wrong = LIBRARIES.stream().filter(jar -> cp.contains(jar) != kotlin).toList();
      check("N6 " + own + ": kotlin-stdlib and kotlin-metadata-jvm are " + (kotlin ? "kept (the module kotlin declares them)" : "left out (only kotlin declares them)"),
          wrong.isEmpty(), (kotlin ? "left out " : "kept ") + String.join(" ", wrong));
    }
    // N4: by exact artifact id and a numeric version, never by the bare prefix
    Map<String, Boolean> forms = new TreeMap<>();
    for (String jar : COMPILER) forms.put(jar, true);
    forms.put("kotlin-compiler-embeddable-2.5.0.jar", true);
    forms.put("kotlin-reflect-2.4.20.jar", true);
    forms.put("kotlin-0.1.0.jar", false);
    forms.put("kotlin-1.0.0.jar", false);
    forms.put("kotlin-reader-0.1.0.jar", false);
    forms.put("kotlinx-coroutines-core-jvm-1.8.0.jar", false);
    forms.put("kotlin-compiler-embeddable-jvm-2.4.20.jar", false);
    List<String> wrong = new ArrayList<>();
    forms.forEach((jar, omitted) -> { if (RunCatalog.isThirdPartyKotlinJar(Path.of("install/lib", jar)) != omitted) wrong.add(jar + (omitted ? " kept" : " left out")); });
    check("N4 the predicate reads an exact artifact id and a numeric version, not the prefix kotlin-", wrong.isEmpty(), String.join(", ", wrong));
    List<String> selfTest = new ArrayList<>();
    RunCatalog.plantClassPathChecks(selfTest);
    check("N5 the self-test's own check passes on this predicate", selfTest.isEmpty(), String.join("; ", selfTest));
  }

  static Map<String, byte[]> sources(Path dir) throws IOException {
    Map<String, byte[]> out = new TreeMap<>();
    try (Stream<Path> s = Files.walk(dir)) {
      for (Path p : s.filter(p -> p.toString().endsWith(".java")).sorted().toList()) out.put(dir.relativize(p).toString().replace('\\', '/'), Files.readAllBytes(p));
    }
    return out;
  }

  static String first(RunCatalog.Compilation c) {
    if (c.ok()) return "";
    for (Diagnostic<?> d : c.diagnostics()) {
      if (d.getKind() == Diagnostic.Kind.ERROR || d.getKind() == Diagnostic.Kind.WARNING || d.getKind() == Diagnostic.Kind.MANDATORY_WARNING) {
        String src = d.getSource() == null ? "" : Path.of(((javax.tools.FileObject) d.getSource()).getName()).getFileName() + ":" + d.getLineNumber() + ": ";
        return "does not compile: " + src + d.getMessage(null).split("\n")[0];
      }
    }
    return "does not compile";
  }

  static Set<String> differing(Map<String, byte[]> a, Map<String, byte[]> b) {
    Set<String> names = new TreeSet<>(a.keySet());
    names.addAll(b.keySet());
    names.removeIf(n -> a.containsKey(n) && b.containsKey(n) && Arrays.equals(a.get(n), b.get(n)));
    return names;
  }

  static Path one(List<Path> all, String module) {
    List<Path> mine = all.stream().filter(p -> p.getFileName().toString().matches(module + "-[0-9][^/]*\\.jar")).toList();
    if (mine.size() != 1) throw new IllegalStateException("the set's install has " + mine.size() + " jars of the module " + module);
    return mine.get(0);
  }

  static void build(Path lib, Path root, Path probe, Path work, boolean controls) throws Exception {
    // Phase A as RunCatalog reads it: every jar of the install, whole, by file name
    RunCatalog.installedArchives = new TreeMap<>();
    List<Path> all;
    try (Stream<Path> s = Files.list(lib)) { all = s.filter(p -> p.toString().endsWith(".jar")).sorted().toList(); }
    for (Path jar : all) {
      byte[] bytes = Files.readAllBytes(jar);
      RunCatalog.installedArchives.put(jar.getFileName().toString(), bytes);
      RunCatalog.installedEntries.put(jar.getFileName().toString(), RunCatalog.jarEntries(bytes));
    }
    Set<String> compiler = new TreeSet<>();
    for (Path jar : all) {
      String n = jar.getFileName().toString();
      for (String c : List.of("kotlin-build-tools-api", "kotlin-compiler-embeddable", "kotlin-daemon-embeddable", "kotlin-reflect", "kotlin-script-runtime")) {
        if (n.matches(c + "-[0-9][^/]*\\.jar")) compiler.add(n);
      }
    }

    // L1, L2: the lifter of a branch that reads Achates' Kotlin reader (the stop M6-T1c recorded)
    Path lift = one(all, "lift");
    Map<String, byte[]> liftSources = sources(root.resolve("frontend/lift/src/main/java"));
    liftSources.put("achates/lift/KotlinFlags7.java", Files.readAllBytes(probe));
    RunCatalog.Compilation l1 = RunCatalog.compileMemory(liftSources, RunCatalog.classPathEntries(RunCatalog.plantClassPath(all, lift)));
    check("L1 the lifter with a class that reads achates.kotlin compiles against the planted class path", l1.ok(), first(l1));
    List<Path> others = all.stream().filter(p -> !p.equals(lift) && !compiler.contains(p.getFileName().toString())).toList();
    RunCatalog.Compilation l2 = RunCatalog.compileMemory(liftSources, RunCatalog.classPathEntries(others));
    Set<String> d = l1.ok() && l2.ok() ? differing(l1.classes(), l2.classes()) : Set.of("(a compile failed: " + first(l1) + first(l2) + ")");
    check("L2 its classes are those it gets with kotlin-stdlib and kotlin-metadata-jvm on its class path as well (" + l1.classes().size() + " classes)",
        d.isEmpty(), d.size() + " differ, first " + (d.isEmpty() ? "" : d.iterator().next()));

    // K0-K2: the control of a java-patch entry of the component kotlin (mutation.md, "Java patches": lift, structure, own, emit, kotlin, ir)
    Path kotlin = one(all, "kotlin");
    Map<String, byte[]> kotlinSources = sources(root.resolve("frontend/kotlin/src/main/java"));
    List<Path> kOthers = all.stream().filter(p -> !p.equals(kotlin) && !compiler.contains(p.getFileName().toString())).toList();
    RunCatalog.Compilation k0 = RunCatalog.compileMemory(kotlinSources, RunCatalog.classPathEntries(kOthers));
    check("K0 the unpatched module kotlin compiles against the install's other jars less the Kotlin compiler's", k0.ok(), first(k0));
    List<Path> kPath = RunCatalog.plantClassPath(all, kotlin);
    RunCatalog.Compilation k1 = RunCatalog.compileMemory(kotlinSources, RunCatalog.classPathEntries(kPath));
    List<String> out = all.stream().filter(p -> !kPath.contains(p)).map(p -> p.getFileName().toString()).toList();
    check("K1 the unpatched module kotlin compiles against the planted class path", k1.ok(), first(k1) + "; left out: " + String.join(" ", out));
    String k2 = "K1 failed";
    if (k1.ok()) {
      Path jar = work.resolve("kotlin-rebuilt.jar");
      Files.deleteIfExists(jar);
      RunCatalog.writeMemoryJar(RunCatalog.installedArchives.get(kotlin.getFileName().toString()), k1.classes(), jar);
      try { RunCatalog.requireInstalledEntries("kotlin", kotlin, jar); k2 = ""; } catch (IOException e) { k2 = e.getMessage(); }
    }
    check("K2 the rebuilt kotlin jar has the installed jar's entries (requireInstalledEntries, the nineteenth note's Δ1)", k2.isEmpty(), k2);

    // C1 (round 2): the control of each other component a java-patch may name, by plant's path: it compiles against the planted class path
    // and its rebuilt jar has the installed jar's entries (K1 and K2 are the same for kotlin)
    for (String module : controls ? List.of("ir", "lift", "structure", "own", "emit") : List.<String>of()) {
      Path mine = one(all, module);
      Map<String, byte[]> moduleSources = sources(root.resolve("frontend/" + module + "/src/main/java"));
      RunCatalog.Compilation c = RunCatalog.compileMemory(moduleSources, RunCatalog.classPathEntries(RunCatalog.plantClassPath(all, mine)));
      String why = first(c);
      if (c.ok()) {
        Path jar = work.resolve(module + "-rebuilt.jar");
        Files.deleteIfExists(jar);
        RunCatalog.writeMemoryJar(RunCatalog.installedArchives.get(mine.getFileName().toString()), c.classes(), jar);
        try { RunCatalog.requireInstalledEntries(module, mine, jar); } catch (IOException e) { why = e.getMessage(); }
      }
      check("C1 " + module + ": the unpatched module compiles against the planted class path and its rebuilt jar has the installed jar's entries ("
          + c.classes().size() + " classes)", why.isEmpty(), why);
    }
  }

  public static void main(String[] args) throws Exception {
    switch (args[0]) {
      case "names" -> names();
      case "build", "build-lk" -> build(Path.of(args[1]), Path.of(args[2]), Path.of(args[3]), Path.of(args[4]), args[0].equals("build"));
      default -> throw new IllegalArgumentException(args[0]);
    }
    System.exit(failed == 0 ? 0 : 1);
  }
}
