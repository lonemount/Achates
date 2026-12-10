package achates.fixture;

import java.io.IOException;
import java.io.UncheckedIOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.ExecutionException;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.Future;
import java.util.stream.Stream;

/**
 * {@code achates fixtures build} (docs/fixture-format.md sections 5 and 10): compiles every active fixture with each wired
 * compiler into {@code <out>/<compiler>/<stem>/}, resolves its selectors, bounds and witnesses, and runs its witnesses
 * once. The compilers are {@link Compilers}: the JDK's own {@code javac}, the pinned ECJ and the pinned {@code kotlinc}, and for {@code .asm}
 * listings the {@link Assembler}.
 */
public final class FixtureBuild {
  private FixtureBuild() {}

  /** Compilers of the format and the milestone that wires each (section 5). */
  public static final Map<String, Integer> WIRED_AT = Map.of("javac", 1, "ecj", 2, "kotlinc", 2, "assembler", 2, "document", 6);

  /** True when {@code compiler} is wired at {@code milestone}. */
  public static boolean wired(String compiler, int milestone) {
    return Milestone.isAtMost(WIRED_AT.get(compiler), milestone);
  }

  /** The output directory of {@code f} under {@code compiler}. */
  public static Path classDir(Path out, String compiler, Fixture f) {
    return out.resolve(compiler).resolve(f.stem());
  }

  /** {@code cached} and {@code compiled}: compiles read from the memo store, and compiles run (both 0 without a store). */
  public record Report(List<String> lines, List<FixtureError> errors, int built, int deferred, int waiting, int skipped, int cached, int compiled) {}

  /** One fixture under one compiler: what the build compiles. */
  private record Job(Fixture fixture, String compiler, Path dir, String shown) {}

  /** The result of a job's compile: its errors, and whether the memo store answered it. */
  private record Compiled(List<FixtureError> errors, boolean cached) {}

  /** {@link #build(FixtureSet, int, Path, Path)} without a memo store: every file is compiled. */
  public static Report build(FixtureSet set, int milestone, Path out) {
    return build(set, milestone, out, null);
  }

  /**
   * Builds every active fixture with every wired compiler of its header. The compiles run side by side (kotlinc one at a time,
   * see {@link Compilers}); each is memoized per file under {@code cache} when it is not null (key: {@link CompileCache#key}).
   * The checks that follow run one fixture after another, so the report is the same whatever the order of the compiles.
   */
  public static Report build(FixtureSet set, int milestone, Path out, Path cache) {
    return build(set, milestone, out, cache, dir -> {}, bytes -> {
      throw new IllegalArgumentException("no document reader supplied");
    });
  }

  /** Test seam for directory-only checks after compilation and before any class reader. */
  static Report build(FixtureSet set, int milestone, Path out, Path cache, java.util.function.Consumer<Path> afterCompile) {
    return build(set, milestone, out, cache, afterCompile, bytes -> {
      throw new IllegalArgumentException("no document reader supplied");
    });
  }

  public static Report buildDocuments(FixtureSet set, int milestone, Path out, Path cache, DocumentFixture.Reader reader) {
    return build(set, milestone, out, cache, dir -> {}, reader);
  }

  private static Report build(FixtureSet set, int milestone, Path out, Path cache,
      java.util.function.Consumer<Path> afterCompile, DocumentFixture.Reader reader) {
    List<String> lines = new ArrayList<>();
    List<FixtureError> errors = new ArrayList<>();
    int deferred = 0;
    int skipped = 0;
    List<Job> jobs = new ArrayList<>();
    for (Fixture f : set.fixtures()) {
      String shown = FixtureSet.DIRECTORY + "/" + f.key();
      for (Part p : f.header().parts()) {
        if (Milestone.isAfter(p.milestone(), milestone)) {
          lines.add("deferred " + f.key() + "::" + p.selectorText() + " (M" + p.milestone() + ")");
          deferred++;
        }
      }
      lines.addAll(f.waitingLines(milestone));
      if (!f.active(milestone)) {
        continue;
      }
      List<String> wired = new ArrayList<>();
      for (String c : f.compilers()) {
        if (wired(c, milestone)) {
          wired.add(c);
        } else {
          lines.add("skipped " + c + " (M" + WIRED_AT.get(c) + ") " + f.key());
          skipped++;
        }
      }
      if (wired.isEmpty()) {
        lines.add("skipped " + f.key() + " (no listed compiler is wired)");
        continue;
      }
      for (String c : wired) {
        if (f.document()) {
          Path dir = classDir(out, c, f);
          try {
            if (Files.exists(dir)) CompileCache.deleteTree(dir);
            byte[] bytes = DocumentFixture.body(Files.readAllBytes(f.file()));
            List<String> index = reader.read(bytes);
            Files.createDirectories(dir);
            Files.write(dir.resolve(DocumentFixture.COPY), bytes);
            Files.writeString(dir.resolve(DocumentFixture.INDEX), String.join("\n", index) + "\n");
            int before = errors.size();
            new Resolver(f, dir).resolve(shown, Milestone.last(), errors);
            if (errors.size() != before) CompileCache.deleteTree(dir);
            else lines.add("built document " + f.key() + ": " + index.size() + " indexed method(s)");
          } catch (IllegalArgumentException e) {
            errors.add(new FixtureError(shown, 1, "document", e.getMessage()));
          } catch (IOException e) {
            throw new UncheckedIOException(e);
          }
          continue;
        }
        jobs.add(new Job(f, c, classDir(out, c, f), shown));
      }
    }
    lines.addAll(set.unmatchedLines());
    int waiting = set.waitingParts(milestone);
    CompileCache store = cache == null ? null : new CompileCache(cache);
    List<Compiled> compiled = compileAll(jobs, store);
    int built = (int) set.fixtures().stream().filter(f -> f.document() && f.active(milestone) && wired("document", milestone)
        && DocumentFixture.built(classDir(out, "document", f)) && errors.stream().noneMatch(e -> e.file().equals(FixtureSet.DIRECTORY + "/" + f.key()))).count();
    int hits = 0;
    int ran = 0;
    for (int i = 0; i < jobs.size(); i++) {
      Job j = jobs.get(i);
      if (store != null && Compilers.memoized(j.compiler())) {
        if (compiled.get(i).cached()) {
          hits++;
        } else {
          ran++;
        }
      }
      errors.addAll(compiled.get(i).errors());
      if (!compiled.get(i).errors().isEmpty()) {
        continue;
      }
      int before = errors.size();
      afterCompile.accept(j.dir());
      checkModuleDescriptors(j.shown(), j.dir(), errors);
      if (errors.size() != before) continue;
      if (j.fixture().stop()) {
        Set<String> names = new LinkedHashSet<>();
        names.add(j.fixture().header().stop().cls());
        for (String id : j.fixture().header().entry()) names.add(id.substring(0, id.indexOf('#')));
        for (String name : names) if (!Files.isRegularFile(j.dir().resolve(name.replace('.', '/') + ".class")))
          errors.add(new FixtureError(j.shown(), 0, "stop-class-missing", "no class file for " + name));
        if (errors.size() == before) {
          lines.add("built " + j.compiler() + " " + j.fixture().key() + ": " + classCount(j.dir()) + " class file(s), 0 judged method(s)");
          built++;
        }
        continue;
      }
      Resolver r = new Resolver(j.fixture(), j.dir());
      List<Resolver.Resolved> resolved = r.resolve(j.shown(), milestone, errors);
      if (errors.size() == before) {
        runWitnesses(j.shown(), r, Compilers.classPath(j.compiler(), j.dir()), resolved, errors);
      }
      if (errors.size() == before) {
        int methods = resolved.stream().mapToInt(x -> x.entries().size()).sum();
        lines.add("built " + j.compiler() + " " + j.fixture().key() + ": " + classCount(j.dir()) + " class file(s), " + methods + " judged method(s)");
        built++;
      }
    }
    if (store != null) {
      lines.add("compile memo: " + hits + " from the store, " + ran + " compiled");
    }
    return new Report(lines, errors, built, deferred, waiting, skipped, hits, ran);
  }

  /** MD1: use directory names, before any reader sees the unit (also on memo restores). */
  static void checkModuleDescriptors(String shown, Path dir, List<FixtureError> errors) {
    try (Stream<Path> files = Files.walk(dir, java.nio.file.FileVisitOption.FOLLOW_LINKS)) {
      for (Path file : files.filter(Files::isRegularFile).sorted().toList()) {
        String name = file.getFileName().toString();
        if (name.equals("module-info.class") || name.endsWith(".module-info.class"))
          errors.add(new FixtureError(shown, 0, "module-descriptor", "unit contains a module-descriptor candidate: " + dir.relativize(file)));
      }
    } catch (IOException e) { throw new UncheckedIOException(e); }
  }

  private static List<Compiled> compileAll(List<Job> jobs, CompileCache store) {
    int threads = Math.max(1, Math.min(4, Runtime.getRuntime().availableProcessors()));
    ExecutorService pool = Executors.newFixedThreadPool(threads, r -> {
      Thread t = new Thread(r, "fixture-compile");
      t.setDaemon(true);
      return t;
    });
    try {
      List<Future<Compiled>> futures = new ArrayList<>();
      for (Job j : jobs) {
        futures.add(pool.submit(() -> compile(j, store)));
      }
      List<Compiled> out = new ArrayList<>();
      for (Future<Compiled> f : futures) {
        try {
          out.add(f.get());
        } catch (InterruptedException e) {
          Thread.currentThread().interrupt();
          throw new IllegalStateException("interrupted", e);
        } catch (ExecutionException e) {
          if (e.getCause() instanceof RuntimeException re) {
            throw re;
          }
          throw new IllegalStateException(e.getCause());
        }
      }
      return out;
    } finally {
      pool.shutdownNow();
    }
  }

  private static int classCount(Path dir) {
    try (Stream<Path> s = Files.walk(dir)) {
      return (int) s.filter(p -> p.toString().endsWith(".class")).count();
    } catch (IOException e) {
      throw new UncheckedIOException(e);
    }
  }

  private static Compiled compile(Job j, CompileCache store) {
    Path dir = j.dir();
    try {
      if (Files.exists(dir)) {
        CompileCache.deleteTree(dir);
      }
      Files.createDirectories(dir);
    } catch (IOException e) {
      throw new UncheckedIOException(e);
    }
    CompileCache memo = Compilers.memoized(j.compiler()) ? store : null;
    String key = memo == null ? null : CompileCache.key(j.compiler(), j.fixture().file());
    if (memo != null && memo.restore(key, dir)) {
      return new Compiled(List.of(), true);
    }
    List<FixtureError> errors = new ArrayList<>();
    for (Compilers.Problem p : Compilers.compile(j.compiler(), j.fixture().file(), dir)) {
      errors.add(new FixtureError(j.shown(), p.line(), "compile", j.compiler() + ": " + p.message()));
    }
    if (memo != null && errors.isEmpty()) {
      memo.store(key, dir);
    }
    return new Compiled(errors, false);
  }

  private static void runWitnesses(String shown, Resolver r, List<Path> classPath, List<Resolver.Resolved> resolved, List<FixtureError> errors) {
    Set<String> done = new LinkedHashSet<>();
    for (Resolver.Resolved x : resolved) {
      if (x.entries().isEmpty()) {
        continue;
      }
      for (Resolver.Witness w : r.witnesses(shown, x.part(), new ArrayList<>())) {
        boolean both = w.kind().equals(ReasonCodes.SHARED_VS_COPIED);
        for (Boolean shared : both ? new Boolean[] {true, false} : new Boolean[] {null}) {
          if (!done.add(w.cls() + "#" + w.method().name() + "/" + shared)) {
            continue;
          }
          String why = WitnessRunner.run(classPath, w.cls(), w.method().name(), w.method().desc(), shared);
          if (why != null) {
            errors.add(
                new FixtureError(shown, x.part().line(), "witness-run",
                    "witness " + w.cls().replace('/', '.') + "#" + w.method().name() + (shared == null ? "" : "(" + shared + ")") + " " + why));
          }
        }
      }
    }
  }
}
