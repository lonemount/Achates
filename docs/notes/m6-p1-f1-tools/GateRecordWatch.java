import java.io.PrintWriter;
import java.nio.file.*;
import java.nio.file.attribute.BasicFileAttributes;
import java.time.Instant;
import java.util.*;
import java.util.concurrent.TimeUnit;

/** Read-only filesystem observation around the single foreground gate; no tool/store substitution. */
public final class GateRecordWatch {
  static final Map<WatchKey, Path> directories = new HashMap<>();
  static final Set<Path> registered = new HashSet<>();
  static final Set<String> seen = new HashSet<>();
  static WatchService watcher;
  static PrintWriter log;
  static boolean baseline = true;
  static int writes, overflows;

  static void file(Path p) {
    if (!p.toString().contains("/jdk-image-check/") || !p.getFileName().toString().matches("[0-9a-f]{64}")) return;
    try {
      var a = Files.readAttributes(p, BasicFileAttributes.class, LinkOption.NOFOLLOW_LINKS);
      if (!a.isRegularFile()) return;
      String identity = p + "\t" + a.fileKey();
      if (!seen.add(identity)) return;
      byte[] value = Files.readAllBytes(p);
      log.printf("%s\t%s\t%s\t%s\t%s%n", baseline ? "baseline" : "created", Instant.now(), p,
          a.fileKey(), HexFormat.of().formatHex(value));
      log.flush();
      if (!baseline) writes++;
    } catch (java.io.IOException e) {
      log.printf("unreadable\t%s\t%s\t%s%n", Instant.now(), p, e);
      log.flush();
    }
  }

  static void tree(Path root) throws java.io.IOException {
    if (!Files.isDirectory(root, LinkOption.NOFOLLOW_LINKS)) return;
    Files.walkFileTree(root, new SimpleFileVisitor<>() {
      public FileVisitResult preVisitDirectory(Path p, BasicFileAttributes a) throws java.io.IOException {
        // Only existing output/temp/cache trees are supplied; never follow directory links.
        if (registered.add(p)) directories.put(p.register(watcher, StandardWatchEventKinds.ENTRY_CREATE), p);
        return FileVisitResult.CONTINUE;
      }
      public FileVisitResult visitFile(Path p, BasicFileAttributes a) { file(p); return FileVisitResult.CONTINUE; }
      public FileVisitResult visitFileFailed(Path p, java.io.IOException e) { return FileVisitResult.CONTINUE; }
    });
  }

  static void events(WatchKey key) throws java.io.IOException {
    Path parent = directories.get(key);
    for (var event : key.pollEvents()) {
      if (event.kind() == StandardWatchEventKinds.OVERFLOW) { overflows++; log.println("OVERFLOW\t" + parent); log.flush(); continue; }
      Path p = parent.resolve((Path) event.context());
      if (Files.isDirectory(p, LinkOption.NOFOLLOW_LINKS)) tree(p); else file(p);
    }
    if (!key.reset()) { directories.remove(key); registered.remove(parent); }
  }

  public static void main(String[] args) throws Exception {
    Path root = Path.of("").toAbsolutePath();
    try (var out = new PrintWriter(Files.newBufferedWriter(Path.of(args[0])));
         var service = FileSystems.getDefault().newWatchService()) {
      log = out; watcher = service;
      tree(Path.of("/tmp"));
      Path cache = Path.of(System.getenv("ACHATES_CACHE"));
      if (Files.isDirectory(cache.resolve("jdk-image-check"))) tree(cache.resolve("jdk-image-check"));
      else directories.put(cache.register(watcher, StandardWatchEventKinds.ENTRY_CREATE), cache);
      tree(root.resolve("build")); tree(root.resolve(".achates-cache"));
      try (var modules = Files.list(root.resolve("frontend"))) {
        for (Path module : modules.toList()) tree(module.resolve("build"));
      }
      baseline = false;
      log.println("gate-start\t" + Instant.now()); log.flush();
      Process gate = new ProcessBuilder("make", "gate").inheritIO().start();
      while (gate.isAlive()) {
        var key = watcher.poll(100, TimeUnit.MILLISECONDS);
        if (key != null) events(key);
      }
      for (WatchKey key; (key = watcher.poll()) != null;) events(key);
      int rc = gate.waitFor();
      log.printf("gate-end\t%s\texit=%d\tcreated=%d\toverflows=%d\tobserver_cpu=%s%n", Instant.now(), rc,
          writes, overflows, ProcessHandle.current().info().totalCpuDuration().orElseThrow());
      log.flush();
      System.exit(rc);
    }
  }
}
