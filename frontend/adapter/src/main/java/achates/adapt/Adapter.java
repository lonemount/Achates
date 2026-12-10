package achates.adapt;

import achates.fixture.Compilers;
import achates.license.LicenseMatcher;
import achates.license.Rule3Record;
import achates.license.SourceDocument;
import java.io.IOException;
import java.io.PrintWriter;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.HashSet;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import java.util.stream.Stream;

/**
 * The public-program adapter (M4-T8b): reads the {@code java/<set>/<Task>/} directories of an SV-COMP checkout and writes, for each program that the license
 * rules take and that can be adapted, {@code <out>/<set>/<OrigClass>/} with the adapted source, the license files and a {@code SOURCE.md}; every other program
 * is listed in {@code SKIPPED.md} with the reason and the file that decided it. The result is a function of the checkout, the pin and the matcher.
 */
public final class Adapter {
  private Adapter() {}

  /**
   * @param upstream the checkout; its {@code HEAD} must be the pin's commit when {@code checkCommit}
   * @param sets the sets of {@code java/} to read
   * @param tasks the task directories to read; every task of the sets when empty
   * @param out the directory written; each program's directory in it is replaced
   * @param allReasons whether a skipped program lists every reason of every rule, not the first (a diagnostic)
   */
  public record Config(Path upstream, Pin pin, List<String> sets, Set<String> tasks, Path out, boolean checkCommit, boolean allReasons) {}

  /** A program written. */
  public record Written(String set, String task, String origClass, List<Rewriter.Param> params, int asserts, int assumes, List<String> license, String verdicts) {}

  /** A program not written: the first rule that stopped it. */
  public record Skipped(String set, String task, String reason, String file) {}

  /** What a run wrote. */
  public record Summary(List<Written> written, List<Skipped> skipped) {}

  private static final List<String> COMPILERS = List.of("javac", "ecj");

  /** Reads the sets and writes the output. */
  public static Summary run(Config cfg, PrintWriter log) throws IOException {
    Upstream up = new Upstream(cfg.upstream());
    if (cfg.checkCommit()) {
      String have = up.commit();
      if (!have.equals(cfg.pin().commit())) {
        throw new IOException("the checkout " + cfg.upstream() + " is at " + have + ", and versions.toml pins " + cfg.pin().commit() + " (scripts/fetch-sv-benchmarks.sh)");
      }
    }
    LicenseMatcher matcher = LicenseMatcher.pinned();
    List<Written> written = new ArrayList<>();
    List<Skipped> skipped = new ArrayList<>();
    for (String set : cfg.sets()) {
      Path setDir = up.root.resolve("java").resolve(set);
      if (!Files.isDirectory(setDir)) {
        throw new IOException("the checkout has no java/" + set);
      }
      List<Path> tasks;
      try (Stream<Path> s = Files.list(setDir)) {
        tasks = s.filter(Files::isDirectory).filter(p -> cfg.tasks().isEmpty() || cfg.tasks().contains(p.getFileName().toString())).sorted().toList();
      }
      Map<String, String> taken = new LinkedHashMap<>();
      for (Path taskDir : tasks) {
        String task = taskDir.getFileName().toString();
        String orig = origClass(task);
        Outcome o = process(up, cfg, set, taskDir, orig, matcher, taken);
        if (o.skip() != null) {
          skipped.add(new Skipped(set, task, o.skip().code() + ": " + o.skip().detail() + o.extra(), o.skip().file()));
          log.println("skipped " + set + "/" + task + ": " + o.skip().code() + " (" + o.skip().file() + ")");
        } else {
          written.add(o.written());
          taken.put(orig, task);
          log.println("adapted " + set + "/" + task + " -> " + set + "/" + orig + " (" + o.written().params().size() + " parameter(s), " + o.written().asserts() + " assert(s))");
        }
      }
    }
    Files.createDirectories(cfg.out());
    Files.writeString(cfg.out().resolve("SKIPPED.md"), skippedMd(cfg, skipped), StandardCharsets.UTF_8);
    Files.writeString(cfg.out().resolve("ADAPTED.md"), adaptedMd(cfg, written), StandardCharsets.UTF_8);
    return new Summary(List.copyOf(written), List.copyOf(skipped));
  }

  private record Outcome(Written written, Licensing.Skip skip, String extra) {}

  /** The class name a task takes: its directory name, cut at every character that is not a letter or a digit, each part capitalised. */
  static String origClass(String task) {
    StringBuilder sb = new StringBuilder();
    for (String part : task.split("[^A-Za-z0-9]+")) {
      if (!part.isEmpty()) {
        sb.append(Character.toUpperCase(part.charAt(0))).append(part.substring(1));
      }
    }
    String s = sb.toString();
    return s.isEmpty() || Character.isDigit(s.charAt(0)) ? "T" + s : s;
  }

  /** The package of a set: its name with every character that is not a letter or a digit an underscore. */
  static String packageOf(String set) {
    String s = set.replaceAll("[^A-Za-z0-9]", "_");
    return Character.isDigit(s.charAt(0)) ? "_" + s : s;
  }

  private static Outcome process(Upstream up, Config cfg, String set, Path taskDir, String orig, LicenseMatcher matcher, Map<String, String> taken) throws IOException {
    String taskRel = up.rel(taskDir);
    List<Path> sources;
    try (Stream<Path> s = Files.walk(taskDir)) {
      sources = s.filter(p -> Files.isRegularFile(p) && p.getFileName().toString().endsWith(".java")).sorted().toList();
    }
    if (sources.isEmpty()) {
      return skip("NO_JAVA", "no .java file", taskRel);
    }
    if (sources.size() > 1) {
      return skip("MULTI_FILE", sources.size() + " .java files (" + String.join(", ", sources.stream().map(p -> up.rel(p)).toList()) + "); a fixture is one file", taskRel);
    }
    Path javaFile = sources.get(0);
    String text = up.readText(javaFile);
    if (text == null) {
      return skip("NOT_UTF8", "the source is not valid UTF-8", up.rel(javaFile));
    }
    if (taken.containsKey(orig)) {
      return skip("NAME_COLLISION", "the class name " + orig + " is the one of " + taken.get(orig), taskRel);
    }
    Rewriter.Result rw = Rewriter.rewrite(text, orig);
    List<Licensing.Skip> more = cfg.allReasons() ? new ArrayList<>() : null;
    Licensing.Result lic = Licensing.decide(up, javaFile, text, rw.headerEnd(), matcher, more);
    if (lic.skip() != null) {
      List<String> others = alsoReasons(more, lic.skip());
      if (rw.skip() != null && cfg.allReasons()) {
        others.add(rw.skip().code() + ": " + rw.skip().detail());
      }
      return new Outcome(null, lic.skip(), also(others));
    }
    if (rw.skip() != null) {
      return skip(rw.skip().code(), rw.skip().detail(), up.rel(javaFile));
    }
    Licensing.Taken lt = lic.taken();
    String pkg = packageOf(set);
    String verdicts = verdicts(up, taskDir);
    String provenance;
    try {
      provenance = sourceMd(set, taskDir.getFileName().toString(), orig, pkg, up.rel(javaFile), cfg.pin(), lt, rw, verdicts, up);
    } catch (Rule3Record.Invalid e) {
      return skip("LICENSE_UNCLEAR", "upstream values cannot be represented in SOURCE.md: " + e.getMessage(), up.rel(javaFile));
    }
    String file = fixtureText(set, orig, pkg, up.rel(javaFile), cfg.pin(), rw);
    // The two compilers of the header compile it.
    Path tmp = Files.createTempDirectory("achates-adapt-");
    try {
      Path src = tmp.resolve(orig + ".java");
      Files.writeString(src, file, StandardCharsets.UTF_8);
      for (String c : COMPILERS) {
        Path outDir = Files.createDirectory(tmp.resolve(c));
        List<Compilers.Problem> problems = Compilers.compile(c, src, outDir);
        if (!problems.isEmpty()) {
          Compilers.Problem p = problems.get(0);
          return skip("COMPILE_ERROR", c + ", line " + p.line() + ": " + p.message().lines().findFirst().orElse(""), up.rel(javaFile));
        }
      }
    } finally {
      deleteTree(tmp);
    }
    // Write the program's directory.
    Path dir = cfg.out().resolve(set).resolve(orig);
    deleteTree(dir);
    Files.createDirectories(dir);
    Files.writeString(dir.resolve(orig + ".java"), file, StandardCharsets.UTF_8);
    for (Licensing.CopiedFile f : lt.files()) {
      Files.write(dir.resolve(f.name()), up.read(f.source()));
    }
    if (lt.dotLicense() != null) {
      Files.write(dir.resolve(orig + ".java.license"), up.read(lt.dotLicense()));
    }
    Files.writeString(dir.resolve("SOURCE.md"), provenance, StandardCharsets.UTF_8);
    return new Outcome(new Written(set, taskDir.getFileName().toString(), orig, rw.params(), rw.asserts(), rw.assumes(), lt.expression(), verdicts), null, "");
  }

  private static List<String> alsoReasons(List<Licensing.Skip> more, Licensing.Skip first) {
    List<String> out = new ArrayList<>();
    if (more != null) {
      for (Licensing.Skip s : more) {
        if (!s.equals(first)) {
          out.add(s.toString());
        }
      }
    }
    return out;
  }

  private static String also(List<String> others) {
    return others.isEmpty() ? "" : "; also: " + String.join("; ", others);
  }

  private static Outcome skip(String code, String detail, String file) {
    return new Outcome(null, new Licensing.Skip(code, detail, file), "");
  }

  /** The fixture file before the test writer: the header's fields that the adapter knows, a notice, the package line, and the upstream text with its edits. */
  static String fixtureText(String set, String orig, String pkg, String path, Pin pin, Rewriter.Result rw) {
    StringBuilder sb = new StringBuilder();
    sb.append("// achates-fixture\n");
    sb.append("// source: public:").append(set).append('\n');
    sb.append("// feature: ").append(orig).append('\n');
    sb.append("// compilers: ").append(String.join(", ", COMPILERS)).append('\n');
    sb.append("// milestone: M4\n\n");
    sb.append("// Adapted by `achates adapt` (M4-T8b) from ").append(path).append(" of SV-Benchmarks (").append(pin.url()).append(", commit ")
        .append(pin.commit()).append(").\n");
    sb.append("// What was changed is listed in SOURCE.md; every copyright and license notice of the upstream file follows as it was.\n");
    sb.append("// The verdict, reason and evidence lines of the header are the test writer's (M4-F2); this file has none yet.\n");
    sb.append("package ").append(pkg).append(";\n\n");
    sb.append(rw.body());
    if (!rw.body().endsWith("\n")) {
      sb.append('\n');
    }
    return sb.toString();
  }

  private static String sourceMd(String set, String task, String orig, String pkg, String path, Pin pin, Licensing.Taken lt, Rewriter.Result rw, String verdicts, Upstream up) throws Rule3Record.Invalid {
    return new SourceDocument(orig, pin.url(), pin.commit(), path,
        String.join(lt.choice() ? " OR " : " AND ", lt.expression()), lt.choice() ? lt.taken() : null,
        lt.files().stream().map(f -> new SourceDocument.LicenseFile(f.name(), f.rel())).toList(),
        lt.dotLicense() == null ? null : new SourceDocument.LicenseFile(orig + ".java.license", up.rel(lt.dotLicense())),
        verdicts.isEmpty() ? null : "java/" + set + "/" + task + ".yml", verdicts.isEmpty() ? null : verdicts,
        task, set, pkg, rw.renames(), rw.params().stream().map(p -> new SourceDocument.Param(p.name(), p.type(), p.call(), p.line())).toList(),
        rw.asserts(), rw.assumes(), lt.record()).render();
  }

  private static final Pattern VERDICT = Pattern.compile("property_file:\\s*\\S*/([\\w-]+)\\.prp\\s*\\n\\s*expected_verdict:\\s*(true|false)");

  /** The task definition's expected verdicts, as {@code valid-assert = false, ...}; empty when there is none to read. */
  private static String verdicts(Upstream up, Path taskDir) throws IOException {
    Path yml = taskDir.resolveSibling(taskDir.getFileName() + ".yml");
    if (!Files.isRegularFile(yml)) {
      return "";
    }
    String t = up.readText(yml);
    if (t == null) {
      return "";
    }
    List<String> out = new ArrayList<>();
    Matcher m = VERDICT.matcher(t);
    while (m.find()) {
      out.add(m.group(1) + " = " + m.group(2));
    }
    return String.join(", ", out);
  }

  private static String skippedMd(Config cfg, List<Skipped> skipped) {
    StringBuilder sb = new StringBuilder();
    sb.append("# Skipped public programs\n\n");
    sb.append("For `tests/fixtures/CATALOG.md` section 7 (name, set, reason, and the file that decided it), as `achates adapt` found them in commit `")
        .append(cfg.pin().commit()).append("`.\n\n");
    sb.append("| Program | Set | Reason | File |\n|---|---|---|---|\n");
    for (Skipped s : skipped.stream().sorted(Comparator.comparing(Skipped::set).thenComparing(Skipped::task)).toList()) {
      sb.append("| ").append(esc(s.task())).append(" | ").append(esc(s.set())).append(" | ").append(esc(s.reason())).append(" | ").append(esc(s.file())).append(" |\n");
    }
    return sb.toString();
  }

  private static String adaptedMd(Config cfg, List<Written> written) {
    StringBuilder sb = new StringBuilder();
    sb.append("# Adapted public programs\n\nCommit `").append(cfg.pin().commit()).append("`.\n\n");
    sb.append("| Program | Set | Class | SPDX | Parameters | Asserts | Assumes | Upstream verdicts |\n|---|---|---|---|---|---|---|---|\n");
    for (Written w : written.stream().sorted(Comparator.comparing(Written::set).thenComparing(Written::task)).toList()) {
      sb.append("| ").append(esc(w.task())).append(" | ").append(esc(w.set())).append(" | ").append(esc(w.origClass())).append(" | ").append(String.join(", ", w.license()))
          .append(" | ").append(String.join(", ", w.params().stream().map(p -> p.type()).toList())).append(" | ").append(w.asserts()).append(" | ").append(w.assumes())
          .append(" | ").append(esc(w.verdicts())).append(" |\n");
    }
    return sb.toString();
  }

  private static String esc(String s) {
    return s.replace("|", "\\|").replace("\n", " ");
  }

  private static void deleteTree(Path dir) throws IOException {
    if (!Files.exists(dir)) {
      return;
    }
    try (Stream<Path> s = Files.walk(dir)) {
      for (Path p : s.sorted(Comparator.reverseOrder()).toList()) {
        Files.delete(p);
      }
    }
  }
}
