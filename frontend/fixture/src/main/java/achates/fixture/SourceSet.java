package achates.fixture;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.StandardCopyOption;
import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.ExecutionException;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.Future;
import java.util.stream.Stream;

/**
 * Compiles a set of source files, each on its own, with one of the compilers of the fixture build ({@link Compilers}): the same
 * flags, the same class path, and the same per-file memo ({@link CompileCache}, docs/fixture-format.md section 5) as a fixture. The
 * generated programs of {@code achates gen} (docs/generator.md) are built this way, under {@code javac}, {@code ecj} and
 * {@code kotlinc}. A Kotlin file of the generator declares top-level functions of the package {@code gen}, so two of them cannot be
 * compiled together (conflicting overloads): one compile for each file is also what makes a file's class files depend on that file alone.
 */
public final class SourceSet {
  private SourceSet() {}

  /** What {@link #compile} did: the errors (empty on success, each "file: line: message") and how many files the memo answered or the compiler ran. */
  public record Outcome(List<String> errors, int cached, int compiled) {}

  /**
   * Compiles every file of {@code sources} with {@code compiler} into {@code outDir} (which exists and is empty).
   *
   * @param cache the memo store, or {@code null} for none; compiles are kept under {@code <cache>/compile}
   */
  public static Outcome compile(String compiler, List<Path> sources, Path outDir, Path cache) {
    CompileCache store = cache == null || !Compilers.memoized(compiler) ? null : new CompileCache(cache);
    int threads = Math.max(1, Math.min(4, Runtime.getRuntime().availableProcessors()));
    ExecutorService pool = Executors.newFixedThreadPool(threads, r -> {
      Thread t = new Thread(r, "source-set-compile");
      t.setDaemon(true);
      return t;
    });
    try {
      List<Future<One>> futures = new ArrayList<>();
      for (Path source : sources) {
        futures.add(pool.submit(() -> one(compiler, source, outDir, store)));
      }
      List<String> errors = new ArrayList<>();
      int cached = 0;
      int compiled = 0;
      for (Future<One> f : futures) {
        One r;
        try {
          r = f.get();
        } catch (InterruptedException e) {
          Thread.currentThread().interrupt();
          throw new IllegalStateException("interrupted", e);
        } catch (ExecutionException e) {
          if (e.getCause() instanceof RuntimeException re) {
            throw re;
          }
          throw new IllegalStateException(e.getCause());
        }
        errors.addAll(r.errors());
        if (r.errors().isEmpty()) {
          if (r.cached()) {
            cached++;
          } else {
            compiled++;
          }
        }
      }
      return new Outcome(errors, cached, compiled);
    } finally {
      pool.shutdownNow();
    }
  }

  private record One(List<String> errors, boolean cached) {}

  private static One one(String compiler, Path source, Path outDir, CompileCache store) throws IOException {
    String key = store == null ? null : CompileCache.key(compiler, source);
    Path scratch = Files.createTempDirectory(outDir.getParent() == null ? outDir : outDir.getParent(), ".compile-");
    try {
      if (store != null && store.restore(key, scratch)) {
        publish(scratch, outDir);
        return new One(List.of(), true);
      }
      List<String> errors = new ArrayList<>();
      for (Compilers.Problem p : Compilers.compile(compiler, source, scratch)) {
        errors.add(source.getFileName() + ": " + compiler + ": " + (p.line() > 0 ? "line " + p.line() + ": " : "") + p.message());
      }
      if (!errors.isEmpty()) {
        return new One(errors, false);
      }
      if (store != null) {
        store.store(key, scratch);
      }
      publish(scratch, outDir);
      return new One(List.of(), false);
    } finally {
      CompileCache.deleteTree(scratch);
    }
  }

  private static final Object PUBLISH = new Object();

  /**
   * Copies the class files of one compile into the shared output directory. Nothing else: kotlinc writes {@code META-INF/<module>.kotlin_module}
   * for each compile, the same name every time, and the class files do not need it.
   */
  private static void publish(Path from, Path to) throws IOException {
    synchronized (PUBLISH) {
      try (Stream<Path> s = Files.walk(from)) {
        for (Path p : (Iterable<Path>) s.filter(f -> f.toString().endsWith(".class"))::iterator) {
          Path q = to.resolve(from.relativize(p).toString());
          Files.createDirectories(q.getParent());
          Files.copy(p, q, StandardCopyOption.REPLACE_EXISTING);
        }
      }
    }
  }
}
