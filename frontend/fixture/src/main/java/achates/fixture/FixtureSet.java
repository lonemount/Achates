package achates.fixture;

import java.io.IOException;
import java.io.UncheckedIOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import java.util.Optional;
import java.util.Set;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import java.util.stream.Stream;

/**
 * Finds the fixtures under {@code tests/fixtures} (docs/fixture-format.md section 1), parses their headers and checks
 * what needs no compiler: the location, the package, the extension, the agreement of {@code source} with the directory.
 * Every problem is an error; a file with an error is not in {@link #fixtures}.
 */
public record FixtureSet(Path root, List<Fixture> fixtures, List<FixtureError> errors, int files, List<String> unmatched) {
  public static final String DIRECTORY = "tests/fixtures";

  private static final Set<String> EXTENSIONS = Set.of("java", "kt", "asm", "ir");
  private static final Set<String> DIRS = Set.of("spec", "ownership", "tricky", "pitfall");
  private static final Pattern PACKAGE = Pattern.compile("package\\s+([A-Za-z_][A-Za-z0-9_]*(?:\\.[A-Za-z_][A-Za-z0-9_]*)*)\\s*;?\\s*(?://.*)?");
  private static final Pattern STEM = Pattern.compile("[A-Za-z_$][A-Za-z0-9_$]*");

  /**
   * Loads the fixtures of the repository at {@code repo}. With {@code only} non-empty, only fixtures whose file is one of
   * those paths, or under one of them, are loaded.
   */
  public static FixtureSet load(Path repo, List<Path> only) {
    return load(repo, only, false);
  }

  /**
   * As {@link #load(Path, List)}; with {@code withWaiting} no fixture waits for a task (docs/fixture-format.md section 3.1, {@code --with-waiting}).
   * The entries of "Waiting fixtures" in {@code STATUS.md} are read here: a line that does not parse is an error ({@code waiting-syntax}), a
   * fixture a task of a later milestone than one of its parts is held back by is an error ({@code waiting-later}), and the paths of the
   * entries that match no fixture are in {@code unmatched} (only when {@code only} is empty: a narrower load matches fewer).
   */
  public static FixtureSet load(Path repo, List<Path> only, boolean withWaiting) {
    Waiting waiting = Waiting.read(repo);
    Path base = repo.resolve(DIRECTORY);
    List<FixtureError> errors = new ArrayList<>(waiting.errors());
    List<Fixture> fixtures = new ArrayList<>();
    List<String> seen = new ArrayList<>();
    List<Path> filter = only.stream().map(p -> p.toAbsolutePath().normalize()).toList();
    int files = 0;
    for (String top : List.of("java", "kotlin", "public", "review")) {
      Path dir = base.resolve(top);
      if (!Files.isDirectory(dir)) {
        continue;
      }
      List<Path> all;
      try (Stream<Path> s = Files.walk(dir)) {
        all = s.filter(Files::isRegularFile).sorted().toList();
      } catch (IOException e) {
        throw new UncheckedIOException(e);
      }
      for (Path file : all) {
        String name = file.getFileName().toString();
        int dot = name.lastIndexOf('.');
        String ext = dot < 0 ? "" : name.substring(dot + 1);
        if (!EXTENSIONS.contains(ext)) {
          continue;
        }
        if (!filter.isEmpty() && filter.stream().noneMatch(f -> file.toAbsolutePath().normalize().startsWith(f))) {
          continue;
        }
        String key = base.relativize(file).toString().replace('\\', '/');
        String text;
        try {
          text = new String(Files.readAllBytes(file), StandardCharsets.UTF_8);
        } catch (IOException e) {
          throw new UncheckedIOException(e);
        }
        if (top.equals("review") && !text.startsWith(HeaderParser.MARKER)) {
          continue; // the reviewer's own file (run.sh, a scratch listing)
        }
        files++;
        seen.add(key);
        load(key, file, text, ext, top, waiting, withWaiting, errors).ifPresent(fixtures::add);
      }
    }
    // a .java file and an .asm listing of one stem would share the golden and build paths of that stem
    java.util.Set<String> stems = new java.util.HashSet<>();
    for (Fixture f : fixtures) {
      String basename = f.file().getFileName().toString().replaceFirst("\\.[^.]+$", "");
      boolean documentSibling = f.document() && (Files.isRegularFile(f.file().resolveSibling(basename + ".java"))
          || Files.isRegularFile(f.file().resolveSibling(basename + ".asm")));
      if (documentSibling || f.ext().equals("asm") && fixtures.stream().anyMatch(g -> g.ext().equals("java") && g.stem().equals(f.stem()))) {
        errors.add(new FixtureError(DIRECTORY + "/" + f.key(), 1, "stem", "a .java file of the same name is beside this listing; one stem is one fixture (section 1)"));
        stems.add(f.key());
      }
    }
    fixtures.removeIf(f -> stems.contains(f.key()));
    List<String> unmatched = new ArrayList<>();
    if (filter.isEmpty()) {
      for (Waiting.Entry e : waiting.entries()) {
        if (seen.stream().noneMatch(e::matches)) {
          unmatched.add(e.path());
        }
      }
    }
    return new FixtureSet(repo, List.copyOf(fixtures), List.copyOf(errors), files, List.copyOf(unmatched));
  }

  private static Optional<Fixture> load(
      String key, Path file, String text, String ext, String top, Waiting waiting, boolean withWaiting, List<FixtureError> errors) {
    String[] parts = key.split("/");
    String shown = DIRECTORY + "/" + key;
    int before = errors.size();
    String expectedPackage = location(shown, parts, ext, top, errors);
    HeaderParser.Result r = HeaderParser.parse(shown, text, ext);
    errors.addAll(r.errors());
    if (r.header().isEmpty() || errors.size() != before) {
      return Optional.empty();
    }
    Header header = r.header().get();
    String source = header.parts().get(0).source();
    String wantSource = wantedSource(parts, top);
    if (wantSource != null && !(source.equals(wantSource) || wantSource.startsWith("promoted:") && source.startsWith(wantSource + "-"))) {
      errors.add(
          new FixtureError(shown, 1, "source-location", "a fixture under " + key.substring(0, key.lastIndexOf('/')) + "/ has source '" + wantSource + "', not '" + source + "'"));
    }
    String pkg = null;
    String primary = null;
    Object[] found = null;
    if (ext.equals("ir")) {
      pkg = "document"; // the primary class comes from the build's method index
    } else if (ext.equals("asm")) {
      String[] cls = asmClass(text);
      if (cls == null) {
        errors.add(new FixtureError(shown, 1, "no-class", "an .asm listing has a '.class' line (section 7)"));
      } else {
        primary = cls[0];
        int slash = primary.lastIndexOf('/');
        pkg = slash < 0 ? "" : primary.substring(0, slash).replace('/', '.');
        found = new Object[] {pkg};
      }
    } else {
      found = packageLine(text);
      if (found == null) {
        if (expectedPackage != null) {
          errors.add(new FixtureError(shown, 1, "package", "no package statement: the package is '" + expectedPackage + "' (section 8)"));
        }
        pkg = "";
      } else {
        pkg = (String) found[0];
      }
      String stem = parts[parts.length - 1].replaceFirst("\\.[a-z]+$", "");
      if (ext.equals("java")) {
        if (!STEM.matcher(stem).matches()) {
          errors.add(new FixtureError(shown, 1, "file-name", "'" + stem + "' is not a Java class name"));
        }
        primary = pkg.isEmpty() ? stem : pkg.replace('.', '/') + "/" + stem;
      }
    }
    if (found != null && expectedPackage != null && !pkg.equals(expectedPackage)) {
      errors.add(new FixtureError(shown, 1, "package", "the package is '" + expectedPackage + "' here (section 8), not '" + pkg + "'"));
    }
    if (errors.size() != before) {
      return Optional.empty();
    }
    if (ext.equals("asm") && header.stop() == null && text.contains(".rawclass")) {
      try {
        Set<String> ordinary = Assembler.ordinaryClasses(text);
        for (Part p : header.parts()) {
          Selector selector = p.selector() == null ? null : Selector.parse(p.selector());
          List<String> named = new ArrayList<>();
          named.add(selector == null || selector.cls() == null ? primary : listingClass(pkg, selector.cls()));
          for (Part.Witness w : p.witnesses()) named.add(listingClass(pkg, w.cls()));
          for (String name : named) if (!ordinary.contains(name))
            errors.add(new FixtureError(shown, p.line(), "raw-selector", "a selector or witness must name an ordinary .class block: " + name));
        }
      } catch (Assembler.AsmError e) { errors.add(new FixtureError(shown, e.line(), "raw-listing", e.getMessage())); }
    }
    if (errors.size() != before) return Optional.empty();
    for (Part p : header.parts()) {
      for (String id : waiting.named(key)) {
        if (Milestone.isAfter(Waiting.milestoneOf(id), p.milestone())) {
          errors.add(
              new FixtureError(
                  shown, 0, "waiting-later", "a part of M" + p.milestone() + " waits for " + id + ", a task of a later milestone: a part cannot wait for work that comes after it"));
        }
      }
    }
    if (errors.size() != before) {
      return Optional.empty();
    }
    return Optional.of(new Fixture(key, file, ext, pkg, primary, header, withWaiting ? List.of() : waiting.awaited(key)));
  }

  private static String listingClass(String pkg, String cls) {
    return cls.contains(".") ? cls.replace('.', '/') : pkg.isEmpty() ? cls : pkg.replace('.', '/') + "/" + cls;
  }

  /**
   * The guards of the waiting rule at {@code milestone} ({@code waiting-active}, at line 0 of the fixture): a fixture that waits must not hold
   * back a check that runs. It is an error when a part of it would wait and the fixture has a golden IR or Lean module under some compiler
   * ({@code tests/fixtures/expected}), or the part is of an earlier milestone than {@code milestone}.
   */
  public List<FixtureError> guards(int milestone) {
    List<FixtureError> errors = new ArrayList<>();
    Path expected = root.resolve(DIRECTORY).resolve("expected");
    for (Fixture f : fixtures) {
      List<String> ids = f.waitingFor(milestone);
      if (ids.isEmpty()) {
        continue;
      }
      String shown = DIRECTORY + "/" + f.key();
      for (Part p : f.header().parts()) {
        if (f.waits(p, milestone) && Milestone.isBefore(p.milestone(), milestone)) {
          errors.add(
              new FixtureError(
                  shown,
                  0,
                  "waiting-active",
                  "the part " + p.selectorText() + " is of M" + p.milestone() + ", earlier than M" + milestone + ", and so cannot wait for " + String.join(", ", ids) + " (a waiting entry holds back new work only)"));
        }
      }
      String golden = golden(expected, f);
      if (golden != null && f.header().parts().stream().anyMatch(p -> f.waits(p, milestone))) {
        errors.add(
            new FixtureError(shown, 0, "waiting-active", "it waits for " + String.join(", ", ids) + " and has a golden (" + golden + "): a waiting entry never switches off a check that runs"));
      }
    }
    return errors;
  }

  /** The first golden of {@code f} under {@code expected/{ir,lean}/<compiler>/}, as a path relative to {@code expected}; {@code null} when there is none. */
  private static String golden(Path expected, Fixture f) {
    for (String kind : List.of("ir", "lean")) {
      Path dir = expected.resolve(kind);
      if (!Files.isDirectory(dir)) {
        continue;
      }
      try (Stream<Path> compilers = Files.list(dir)) {
        for (Path c : compilers.filter(Files::isDirectory).sorted().toList()) {
          Path g = c.resolve(f.stem() + (kind.equals("ir") ? ".ir.json" : ""));
          if (kind.equals("ir") ? Files.isRegularFile(g) : hasFile(g)) {
            return expected.relativize(g).toString().replace('\\', '/');
          }
        }
      } catch (IOException e) {
        throw new UncheckedIOException(e);
      }
    }
    return null;
  }

  /** True when {@code dir} is a directory with a regular file somewhere under it (an empty directory left behind is no golden). */
  private static boolean hasFile(Path dir) {
    if (!Files.isDirectory(dir)) {
      return false;
    }
    try (Stream<Path> s = Files.walk(dir)) {
      return s.anyMatch(Files::isRegularFile);
    } catch (IOException e) {
      throw new UncheckedIOException(e);
    }
  }

  /** The {@code waiting <key>::<selector> (<ids>)} lines of every waiting part at {@code milestone}, then one per entry that matches no fixture. */
  public List<String> waitingLines(int milestone) {
    List<String> lines = new ArrayList<>();
    for (Fixture f : fixtures) {
      lines.addAll(f.waitingLines(milestone));
    }
    lines.addAll(unmatchedLines());
    return lines;
  }

  /** One line for each entry of "Waiting fixtures" that matches no fixture; not an error: entries go in before their fixtures merge. */
  public List<String> unmatchedLines() {
    return unmatched.stream().map(path -> "waiting entry matches no fixture: " + path).toList();
  }

  /** The number of waiting parts at {@code milestone}. */
  public int waitingParts(int milestone) {
    int n = 0;
    for (Fixture f : fixtures) {
      n += (int) f.header().parts().stream().filter(p -> f.waits(p, milestone)).count();
    }
    return n;
  }

  /** Checks where the file is; returns the package it must have, or {@code null} when any package goes. */
  private static String location(String shown, String[] parts, String ext, String top, List<FixtureError> errors) {
    if (ext.equals("ir")) {
      if (parts.length != 3 || !top.equals("java") || !parts[1].equals("document")) {
        errors.add(new FixtureError(shown, 1, "location", "a document fixture is tests/fixtures/java/document/<Name>.ir"));
      }
      return "document";
    }
    Set<String> want = switch (top) {
      case "java" -> Set.of("java", "asm"); // an .asm listing sits beside the Java fixtures (section 7)
      case "kotlin" -> Set.of("kt");
      default -> null;
    };
    if (want != null && !want.contains(ext)) {
      errors.add(new FixtureError(shown, 0, "location", "a ." + ext + " file does not belong under tests/fixtures/" + top + "/ (section 1)"));
      return null;
    }
    switch (top) {
      case "java", "kotlin" -> {
        // <top>/<dir>/<File>  or  <top>/promoted/<origin>/<File>  (origin: gen, real, review or mutant)
        boolean promoted = parts.length >= 2 && parts[1].equals("promoted");
        int depth = promoted ? 4 : 3;
        boolean ok = parts.length == depth && (promoted || DIRS.contains(parts[1]));
        if (!ok) {
          errors.add(
              new FixtureError(shown, 0, "location",
                  "a fixture is tests/fixtures/" + top + "/{spec,ownership,tricky,pitfall}/<File> or " + top + "/promoted/<origin>/<File> (section 1)"));
          return null;
        }
        return promoted ? "promoted" : parts[1];
      }
      case "public" -> {
        if (parts.length != 4) {
          errors.add(new FixtureError(shown, 0, "location", "a public fixture is tests/fixtures/public/<set>/<OrigClass>/<File> (section 1)"));
        }
        return null;
      }
      default -> {
        if (parts.length < 3) {
          errors.add(new FixtureError(shown, 0, "location", "a review fixture is tests/fixtures/review/<task>/<File> (section 1)"));
        }
        return null;
      }
    }
  }

  /** The {@code source} a directory fixes; for {@code promoted/<d>} any {@code promoted:<d>-<id>} goes too (CATALOG.md section 8 and section 3 of the format differ on the token). */
  private static String wantedSource(String[] parts, String top) {
    if (top.equals("public") && parts.length == 4) {
      return "public:" + parts[1];
    }
    if (top.equals("java") || top.equals("kotlin")) {
      if (parts.length >= 3 && parts[1].equals("promoted")) {
        return "promoted:" + parts[2];
      }
      if (parts.length == 3) {
        return switch (parts[1]) {
          case "spec" -> "jvm-spec";
          case "document" -> "ir-document";
          case "ownership" -> "ownership-rule";
          case "tricky" -> "tricky-source";
          case "pitfall" -> "pitfall";
          default -> null;
        };
      }
    }
    return null;
  }

  /** The text after the header up to the first {@code package} statement; {@code null} if there is none. */
  static Object[] packageLine(String text) {
    String[] lines = text.split("\n", -1);
    int i = 0;
    while (i < lines.length && lines[i].startsWith("//")) {
      i++;
    }
    for (; i < lines.length; i++) {
      Matcher m = PACKAGE.matcher(lines[i].strip());
      if (m.matches()) {
        return new Object[] {m.group(1), i + 1};
      }
    }
    return null;
  }

  /** {@code [internal name, major]} of the first {@code .class} line, or {@code null}. */
  static String[] asmClass(String text) {
    for (String l : text.split("\n", -1)) {
      String s = l.contains(";") ? l.substring(0, l.indexOf(';')) : l;
      String[] t = s.strip().split("\\s+");
      if (t.length >= 3 && t[0].equals(".class")) {
        return new String[] {t[t.length - 2], t[t.length - 1]};
      }
    }
    return null;
  }
}
