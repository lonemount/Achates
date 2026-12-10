package achates.affected;

import java.io.IOException;
import java.io.UncheckedIOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.Collection;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import java.util.Set;
import java.util.TreeMap;
import java.util.TreeSet;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import java.util.stream.Stream;

/**
 * What a change since a git revision can affect (PLAN §10.3 item 3, §10.4): the conformance operations, the methods of the fixtures
 * and of the generated programs, and the Gradle modules whose deep tests should run.
 *
 * <p>The change is the difference between a revision and the working tree (tracked files, and untracked files git does not ignore),
 * so a run before a commit sees what the commit would hold. A test file never changes a result (a path with {@code src/test} is
 * ignored). The rules, in the order of {@code docs/testing.md} section 8:
 * <ul>
 *   <li><b>The Lean runtime</b> ({@code lean/AchatesExec*}) by definition, as {@link RuntimeChange} says. A change to the Lake files or
 *       the toolchain pin changes everything.
 *   <li><b>An operation</b> is affected when its own line in the runner ({@code lean/Conformance/Main.lean}) or its case file changed,
 *       when the line mentions a dirty definition, or when the rest of the runner, the harness, the value codec or the input
 *       generator changed (then all operations are).
 *   <li><b>A method of a fixture</b> is affected when its source or a pin changed, when its generated Lean mentions a dirty definition,
 *       when the lifter, the IR module or the emitter changed and its Lean differs from the golden at the revision (or has none), or
 *       when the differential's own code changed. A method of a generated program, the same without the source and the golden:
 *       a change of the generator, the lifter or the emitter affects all of them.
 * </ul>
 * A call from one method to another is followed (from M2): a method is affected when a method it can reach through the calls of its document is.
 */
public final class Affected {
  /** What the selection of the methods of one package (a fixture under one compiler, or a chunk of generated programs) needs. */
  public record Target(String name, boolean generated, String source, String goldenDir, Map<String, String> modules, List<String> methods,
      Map<String, Set<String>> calls) {
    /** A target whose document has no calls. */
    public Target(String name, boolean generated, String source, String goldenDir, Map<String, String> modules, List<String> methods) {
      this(name, generated, source, goldenDir, modules, methods, Map.of());
    }
  }

  private static final Set<String> PER_METHOD = Set.of("Funs.lean", "Bridge.lean");
  private static final String RUNNER = "lean/Conformance/Main.lean";
  private static final String CASES = "conformance/cases/";
  private static final String GOLDENS = "tests/fixtures/expected/lean/";
  private static final List<String> LAKE_FILES = List.of("lean/lakefile.toml", "lean/lean-toolchain", "lean/lake-manifest.json");
  private static final List<String> EVERYTHING = List.of("build-logic/", "gradle/", "build.gradle.kts", "settings.gradle.kts", "gradle.properties");
  /** Code that makes the IR or the Lean of a method. */
  private static final List<String> GENERATION = List.of("frontend/lift/", "frontend/structure/", "frontend/kotlin/", "frontend/ir/", "frontend/own/", "frontend/emit/", "frontend/fixture/", "generator/",
      "frontend/cli/src/main/java/achates/cli/GoldenIr.java", "frontend/cli/src/main/java/achates/cli/Lifting.java", "frontend/cli/src/main/java/achates/cli/LeanPackage.java",
      "frontend/cli/src/main/java/achates/cli/CheckCommand.java", "frontend/cli/src/main/java/achates/cli/Manifests.java",
      "frontend/cli/src/main/java/achates/cli/DocumentInput.java");
  /** Code that decides what a differential run compares and with which inputs. */
  private static final List<String> DIFF_TOOL = List.of("frontend/diff/", "frontend/jvmrun/", "frontend/verify/", "frontend/value/", "frontend/conformance/",
      "frontend/cli/src/main/java/achates/cli/DiffCommand.java", "frontend/cli/src/main/java/achates/cli/LeanBuild.java");
  /** Code that decides what a conformance run compares and with which rows. */
  private static final List<String> CONFORMANCE_TOOL = List.of("frontend/conformance/", "frontend/verify/", "frontend/value/",
      "frontend/cli/src/main/java/achates/cli/ConformanceCommand.java", "tests/values/");
  /** A change here changes the translation-validation result of every fixture package, even when its ordinary generated Lean is unchanged. */
  private static final List<String> TV_ALL = List.of("lean/AchatesExec/Sem/", "lean/AchatesProof/Tv/", "frontend/emit/", "frontend/ir/");

  private final String rev;
  private final Path root;
  private final Git git;
  private final Set<String> changed;
  private final Set<String> touched;
  private final boolean everything;
  private final RuntimeChange runtime;
  private final Runner runnerNow;
  private final Runner runnerBefore;
  private final boolean runnerFileChanged;

  private Affected(String rev, Path root, Git git, Set<String> touched) {
    this.touched = touched;
    Set<String> changed = new TreeSet<>();
    touched.stream().filter(p -> !p.contains("src/test/")).forEach(changed::add);
    this.rev = rev;
    this.root = root;
    this.git = git;
    this.changed = changed;
    this.everything = changed.stream().anyMatch(p -> LAKE_FILES.contains(p) || startsWithAny(p, EVERYTHING)) || changed.contains("versions.toml") && pinsChanged(git, root, rev);
    Map<String, String> after = new TreeMap<>();
    boolean runtimeTouched = changed.stream().anyMatch(p -> p.startsWith("lean/AchatesExec/") || p.equals("lean/AchatesExec.lean"));
    Map<String, String> before = new TreeMap<>();
    if (runtimeTouched) {
      try {
        for (String p : git.list(rev, "lean/AchatesExec")) {
          git.show(rev, p).ifPresent(t -> before.put(p.substring("lean/".length()), t));
        }
        git.show(rev, "lean/AchatesExec.lean").ifPresent(t -> before.put("AchatesExec.lean", t));
      } catch (Git.GitException e) {
        throw new IllegalStateException(e);
      }
    }
    readRuntime(root, after);
    this.runtime = runtimeTouched ? RuntimeChange.compare(before, after) : RuntimeChange.none(after);
    this.runnerNow = Runner.parse(read(root.resolve(RUNNER)).orElse(""));
    this.runnerFileChanged = changed.contains(RUNNER);
    this.runnerBefore = runnerFileChanged ? Runner.parse(git.show(rev, RUNNER).orElse(null)) : runnerNow;
  }

  /**
   * Whether {@code versions.toml} changed outside the tables that no result reads. A pin (a compiler, the JDK, Lean, Gradle) changes everything; the tables {@code [spdx]} (M4-T8a: the texts the license matcher reads)
   * and {@code [sv_benchmarks]} (M4-T8b: the checkout the public-program adapter reads) change nothing, since no generated program, no comparison and no operation depends on either. A file that cannot be read at the
   * revision, or no longer exists, is a change.
   */
  static boolean pinsChanged(Git git, Path root, String rev) {
    Optional<String> before = git.show(rev, "versions.toml");
    Optional<String> now = read(root.resolve("versions.toml"));
    return before.isEmpty() || now.isEmpty() || !withoutTables(before.get()).equals(withoutTables(now.get()));
  }

  /** The tables of {@code versions.toml} that no result reads. */
  private static final List<String> UNREAD_TABLES = List.of("spdx", "sv_benchmarks");

  private static String withoutTables(String toml) {
    StringBuilder out = new StringBuilder();
    boolean skipping = false;
    for (String line : toml.replace("\r\n", "\n").split("\n", -1)) {
      String t = line.strip();
      if (t.startsWith("[")) {
        skipping = UNREAD_TABLES.stream().anyMatch(table -> t.startsWith("[" + table + "]"));
      }
      if (!skipping) {
        out.append(line).append('\n');
      }
    }
    return out.toString().stripTrailing();
  }

  /** The effect of the change between {@code rev} and the working tree of the repository at {@code root}. */
  public static Affected since(Path root, String rev) throws Git.GitException {
    Git git = new Git(root);
    Set<String> changed = new TreeSet<>();
    for (String p : git.changedSince(rev)) {
      if (!p.startsWith("docs/") && !p.startsWith("plan/") && !p.equals("STATUS.md") && !p.endsWith(".md")) {
        changed.add(p);
      }
    }
    return new Affected(rev, root, git, changed);
  }

  public String rev() {
    return rev;
  }

  /** The changed paths that can change a result (not tests of the tools, not documents), relative to the repository root. */
  public Set<String> changedPaths() {
    return changed;
  }

  public boolean changed(String path) {
    return changed.contains(path);
  }

  /** The dirty definitions of the Lean runtime. */
  public Set<String> dirtyDefinitions() {
    return runtime.dirty();
  }

  /** True when the Lake files or the toolchain pin changed, or the build setup: every result can change. */
  public boolean everything() {
    return everything;
  }

  /** True when code that makes the IR or the Lean of a method changed. */
  public boolean generationChanged() {
    return everything || changed.stream().anyMatch(p -> startsWithAny(p, GENERATION));
  }

  /** True when translation validation must run on every fixture package. */
  public boolean translationValidationChanged() {
    return everything || changed.stream().anyMatch(p -> startsWithAny(p, TV_ALL));
  }

  /** True when the code of the method differential changed: every method is affected. */
  public boolean diffToolChanged() {
    return everything || changed.stream().anyMatch(p -> startsWithAny(p, DIFF_TOOL));
  }

  /** True when a generated program or a fixture could be affected by the runtime or the generation: worth building their packages to look. */
  public boolean mayAffectGenerated() {
    return diffToolChanged() || generationChanged() || !runtime.dirty().isEmpty() || changed.stream().anyMatch(p -> p.startsWith("corpora/regression/"));
  }

  /** True when the conformance harness, the runner outside the operations' own lines, or what the runner mentions of the runtime, changed. */
  private boolean allOperations() {
    return everything || changed.stream().anyMatch(p -> startsWithAny(p, CONFORMANCE_TOOL))
        || runnerFileChanged && !runnerNow.base().equals(runnerBefore.base()) || runtime.touches(runnerNow.baseTokens())
        || changed.stream().anyMatch(p -> p.startsWith("lean/Conformance/") && !p.equals(RUNNER))
        || changed.stream().anyMatch(p -> p.startsWith(CASES) && !(p.endsWith(".case") && p.indexOf('/', CASES.length()) < 0));
  }

  /** The names among {@code all} (the operations of the harness's table) whose conformance result can change. */
  public List<String> operations(Collection<String> all) {
    List<String> out = new ArrayList<>();
    if (changed.isEmpty()) {
      return out;
    }
    boolean every = allOperations();
    for (String op : all) {
      String entry = runnerNow.entries().get(op);
      boolean hit = every || entry == null || !entry.equals(runnerBefore.entries().get(op)) || changed.contains(CASES + op + ".case")
          || runtime.touches(Runner.tokensOf(entry));
      if (hit) {
        out.add(op);
      }
    }
    return out;
  }

  /** True when the round trip of the value vectors can give another result. */
  public boolean vectors() {
    return !changed.isEmpty() && allOperations();
  }

  /**
   * The methods of {@code target} that can behave differently from the last run, in their order. A method is affected when it is dirty (its source or pin
   * changed, its generated Lean mentions a dirty definition, its block differs from the golden) or when a method it can reach through {@code target.calls()}
   * is; the callees are those of the whole document, so a callee that is no judged method still makes its callers affected.
   */
  public List<String> methods(Target target) {
    if (diffToolChanged() || target.source() != null && changed.contains(target.source())) {
      return target.methods();
    }
    Set<String> hit = new LinkedHashSet<>();
    if (generationChanged()) {
      Set<String> differ = target.generated() ? null : differingBlocks(target);
      if (differ == null) {
        return target.methods();
      }
      hit.addAll(differ);
    }
    Map<String, Set<String>> tokens = new LinkedHashMap<>();   // method id -> what its blocks mention
    Set<String> common = new LinkedHashSet<>();                // what the rest of the package mentions
    for (Map.Entry<String, String> m : target.modules().entrySet()) {
      if (!m.getKey().endsWith(".lean")) {
        continue;
      }
      if (PER_METHOD.contains(m.getKey())) {
        LeanBlocks.split(m.getValue()).forEach((id, text) ->
            (id.isEmpty() ? common : tokens.computeIfAbsent(id, k -> new LinkedHashSet<>())).addAll(LeanSource.tokens(LeanSource.stripComments(text))));
      } else {
        common.addAll(LeanSource.tokens(LeanSource.stripComments(m.getValue())));
      }
    }
    if (runtime.touches(common)) {
      return target.methods();
    }
    Set<String> known = new LinkedHashSet<>(target.methods());
    known.addAll(tokens.keySet());
    Map<String, Set<String>> callers = new LinkedHashMap<>();   // callee -> the methods that call it
    target.calls().forEach((caller, callees) -> {
      known.add(caller);
      for (String callee : callees) {
        known.add(callee);
        callers.computeIfAbsent(callee, k -> new LinkedHashSet<>()).add(caller);
      }
    });
    List<String> work = new ArrayList<>();
    Set<String> dirty = new LinkedHashSet<>();
    for (String id : known) {
      if (hit.contains(id) || (tokens.containsKey(id) ? runtime.touches(tokens.get(id)) : !runtime.dirty().isEmpty()) || changed.contains(pinFile(id))) {
        dirty.add(id);
        work.add(id);
      }
    }
    while (!work.isEmpty()) {
      for (String caller : callers.getOrDefault(work.remove(work.size() - 1), Set.of())) {
        if (dirty.add(caller)) {
          work.add(caller);
        }
      }
    }
    List<String> out = new ArrayList<>();
    for (String id : target.methods()) {
      if (dirty.contains(id)) {
        out.add(id);
      }
    }
    return out;
  }

  /** The path of the pins of a method ({@code achates.diff.Pins.fileName}, which this module does not depend on). */
  private static String pinFile(String id) {
    StringBuilder sb = new StringBuilder("corpora/regression/");
    for (char c : id.toCharArray()) {
      boolean plain = c >= 'a' && c <= 'z' || c >= 'A' && c <= 'Z' || c >= '0' && c <= '9' || c == '_' || c == '$' || c == '.';
      sb.append(plain ? c : '_');
    }
    return sb.append(".ndjson").toString();
  }

  /**
   * The methods of a fixture whose block of generated Lean differs from the golden at the revision, or {@code null} when something else
   * differs, or a golden is missing (nothing says the Lean is unchanged: every method).
   */
  private Set<String> differingBlocks(Target t) {
    if (t.goldenDir() == null) {
      return null;
    }
    Set<String> ids = new LinkedHashSet<>();
    for (Map.Entry<String, String> m : t.modules().entrySet()) {
      if (!m.getKey().endsWith(".lean")) {
        continue;
      }
      Optional<String> golden = git.show(rev, GOLDENS + t.goldenDir() + "/" + m.getKey());
      if (golden.isEmpty()) {
        return null;
      }
      if (golden.get().equals(m.getValue())) {
        continue;
      }
      if (!PER_METHOD.contains(m.getKey())) {
        return null;
      }
      Map<String, String> was = LeanBlocks.split(golden.get());
      Map<String, String> now = LeanBlocks.split(m.getValue());
      if (!was.getOrDefault("", "").equals(now.getOrDefault("", "")) || !was.keySet().equals(now.keySet())) {
        return null;
      }
      now.forEach((id, text) -> {
        if (!text.equals(was.get(id))) {
          ids.add(id);
        }
      });
    }
    return ids;
  }

  /**
   * The paths of the fixture sources whose golden IR and Lean can differ from what the tools make now, for {@code achates fixtures
   * golden --affected}: all of them when the lifter, the IR module or the emitter changed, else those whose source or golden changed.
   * {@code sourceOf} maps a fixture's {@code <compiler>/<stem>} golden directory (and {@code <compiler>/<stem>.ir.json}, {@code <compiler>/<stem>.manifest.json}) to its source path.
   */
  public boolean goldenAffected(String source, String stem) {
    return generationChanged() || changed.contains(source)
        || changed.stream().anyMatch(p -> p.startsWith("tests/fixtures/expected/") && (p.contains("/" + stem + "/") || p.endsWith("/" + stem + ".ir.json") || p.endsWith("/" + stem + ".manifest.json")));
  }

  /**
   * The Gradle modules whose tests ({@code deepTest}) should run: the modules with a changed file, the modules that depend on them,
   * and, for a change to the Lean runtime or the runner, the modules that run Lean in their tests. All of them when the build changed.
   * Paths look like {@code :frontend:lift}.
   */
  public List<String> modules() {
    Map<String, String> builds = new TreeMap<>();
    try {
      List<Path> dirs = new ArrayList<>();
      Path frontend = root.resolve("frontend");
      if (Files.isDirectory(frontend)) {
        try (Stream<Path> d = Files.list(frontend)) {
          d.filter(Files::isDirectory).sorted().forEach(dirs::add);
        }
      }
      for (String top : List.of("generator", "mutation")) {
        if (Files.isDirectory(root.resolve(top))) {
          dirs.add(root.resolve(top));
        }
      }
      for (Path d : dirs) {
        Path build = d.resolve("build.gradle.kts");
        if (Files.isRegularFile(build)) {
          builds.put(":" + root.relativize(d).toString().replace('/', ':'), Files.readString(build, StandardCharsets.UTF_8));
        }
      }
    } catch (IOException e) {
      throw new UncheckedIOException(e);
    }
    Set<String> hit = new TreeSet<>();
    if (everything) {
      hit.addAll(builds.keySet());
    }
    boolean leanChanged = touched.stream().anyMatch(p -> p.startsWith("lean/") && !p.startsWith("lean/AchatesProof") && !p.startsWith("lean/Spikes"));
    for (Map.Entry<String, String> b : builds.entrySet()) {
      String dir = b.getKey().substring(1).replace(':', '/') + "/";
      if (touched.stream().anyMatch(p -> p.startsWith(dir)) || leanChanged && Pattern.compile("\"lean\"|/lean\\b").matcher(b.getValue()).find()) {
        hit.add(b.getKey());
      }
    }
    boolean grew = true;
    while (grew) {
      grew = false;
      for (Map.Entry<String, String> b : builds.entrySet()) {
        if (hit.contains(b.getKey())) {
          continue;
        }
        Matcher m = Pattern.compile("project\\(\"(:[^\"]+)\"\\)").matcher(b.getValue());
        while (m.find()) {
          if (hit.contains(m.group(1))) {
            hit.add(b.getKey());
            grew = true;
            break;
          }
        }
      }
    }
    return new ArrayList<>(hit);
  }

  // ---- the runner ---------------------------------------------------------------------------------------------------

  /** {@code lean/Conformance/Main.lean} cut into the entry of each operation and the rest. */
  private record Runner(Map<String, String> entries, String base) {
    private static final Pattern ENTRY = Pattern.compile("^\\s*(?:\\[\\s*)?⟨\"([A-Za-z0-9_]+)\"");

    static Runner parse(String source) {
      if (source == null) {
        return new Runner(Map.of(), "\0missing");
      }
      Map<String, StringBuilder> entries = new LinkedHashMap<>();
      StringBuilder base = new StringBuilder();
      StringBuilder cur = null;
      for (String line : LeanSource.stripComments(source).split("\n", -1)) {
        Matcher m = ENTRY.matcher(line);
        if (m.find()) {
          cur = new StringBuilder();
          entries.put(m.group(1), cur);
        } else if (cur != null && (line.startsWith("def ") || line.startsWith("partial ") || line.startsWith("/-") || line.startsWith("#") || line.startsWith("namespace") || line.startsWith("end "))) {
          cur = null;
        }
        (cur != null ? cur : base).append(line).append('\n');
      }
      Map<String, String> out = new LinkedHashMap<>();
      entries.forEach((k, v) -> out.put(k, v.toString().replaceAll("\\s+", " ").strip()));
      return new Runner(out, base.toString().replaceAll("\\s+", " ").strip());
    }

    Set<String> baseTokens() {
      return LeanSource.tokens(base);
    }

    static Set<String> tokensOf(String entry) {
      return entry == null ? Set.of() : LeanSource.tokens(entry);
    }
  }

  // ---- files ----------------------------------------------------------------------------------------------------------

  private static void readRuntime(Path root, Map<String, String> into) {
    Path lean = root.resolve("lean");
    read(lean.resolve("AchatesExec.lean")).ifPresent(t -> into.put("AchatesExec.lean", t));
    Path dir = lean.resolve("AchatesExec");
    if (Files.isDirectory(dir)) {
      try (Stream<Path> s = Files.walk(dir)) {
        for (Path p : s.filter(Files::isRegularFile).filter(p -> p.toString().endsWith(".lean")).sorted().toList()) {
          read(p).ifPresent(t -> into.put(lean.relativize(p).toString().replace('\\', '/'), t));
        }
      } catch (IOException e) {
        throw new UncheckedIOException(e);
      }
    }
  }

  private static Optional<String> read(Path p) {
    try {
      return Files.isRegularFile(p) ? Optional.of(Files.readString(p, StandardCharsets.UTF_8)) : Optional.empty();
    } catch (IOException e) {
      throw new UncheckedIOException(e);
    }
  }

  private static boolean startsWithAny(String path, List<String> prefixes) {
    for (String p : prefixes) {
      if (path.equals(p) || path.startsWith(p)) {
        return true;
      }
    }
    return false;
  }
}
