// P23 (architect, 2026-10-11; decision "M5-mutdeep-f2, the builder's two questions"). Not the builder's code: a probe that the
// route of item 2 exists. A file system of a class outside every hashed module (here, this file) makes MC3's lower layer under
// the install's own MemoCache and CompileCache, unchanged; and a Sides decorator outside the diff module covers every method of
// Sides. Run from the checkout, with an empty scratch directory:
//   java --class-path 'frontend/cli/build/install/achates/lib/*' docs/notes/m5-mutdeep-f2-r9/LayeredProbe.java <scratch>
import achates.diff.Sides;
import achates.jvmrun.RunShape;
import achates.value.Datum;
import achates.value.ValueType;
import achates.verify.CacheKey;
import achates.verify.MemoCache;
import java.io.IOException;
import java.lang.reflect.Constructor;
import java.lang.reflect.Method;
import java.lang.reflect.Modifier;
import java.net.URI;
import java.nio.channels.SeekableByteChannel;
import java.nio.charset.StandardCharsets;
import java.nio.file.*;
import java.nio.file.attribute.BasicFileAttributes;
import java.nio.file.attribute.FileAttribute;
import java.nio.file.attribute.FileAttributeView;
import java.nio.file.attribute.UserPrincipalLookupService;
import java.nio.file.spi.FileSystemProvider;
import java.security.MessageDigest;
import java.util.*;
import java.util.stream.Stream;

public class LayeredProbe {
  static int failed = 0;

  static void check(boolean ok, String what) {
    System.out.println((ok ? "ok   " : "FAIL ") + what);
    if (!ok) failed++;
  }

  public static void main(String[] args) throws Exception {
    Path scratch = Path.of(args[0]).toAbsolutePath().normalize();
    Path lowerRoot = scratch.resolve("lower"), upperRoot = scratch.resolve("upper");
    Files.createDirectories(lowerRoot);
    Files.createDirectories(upperRoot);

    // 1. The tier writes the checkout's store as today: a sub-store by resolve on the store's root.
    MemoCache tier = new MemoCache(lowerRoot);
    CacheKey k1 = new CacheKey().string("kind", "probe/1").string("n", "1");
    CacheKey k2 = new CacheKey().string("kind", "probe/1").string("n", "2");
    new MemoCache(tier.root().resolve("diff")).put(k1, bytes("diff below"));
    new MemoCache(tier.root().resolve("extract")).put(k2, bytes("extract below"));
    Class<?> cc = Class.forName("achates.fixture.CompileCache");
    Constructor<?> ccNew = cc.getDeclaredConstructor(Path.class);
    Method store = cc.getDeclaredMethod("store", String.class, Path.class);
    Method restore = cc.getDeclaredMethod("restore", String.class, Path.class);
    ccNew.setAccessible(true);
    store.setAccessible(true);
    restore.setAccessible(true);
    Path classes = scratch.resolve("classes");
    Files.createDirectories(classes.resolve("p"));
    Files.writeString(classes.resolve("p/A.class"), "A's bytes");
    String c1 = "ab" + "1".repeat(62), c2 = "cd" + "2".repeat(62);
    store.invoke(ccNew.newInstance(lowerRoot), c1, classes);
    String before = listing(lowerRoot);

    // 2. A mutant's command: one store, whose root is the layered path; every sub-store made as the commands make it today.
    Path root = Layered.root(upperRoot, lowerRoot);
    MemoCache top = new MemoCache(root);
    MemoCache diff = new MemoCache(top.root().resolve("diff"));        // DiffCommand, DiffUnits
    MemoCache extract = new MemoCache(top.root().resolve("extract"));  // ExtractionMemo
    check(Arrays.equals(diff.get(k1).orElse(null), bytes("diff below")), "diff/: a key kept below is read, its bytes");
    check(Arrays.equals(extract.get(k2).orElse(null), bytes("extract below")), "extract/: a key kept below is read, its bytes");
    check(extract.get(k1).isEmpty(), "extract/: another sub-store's key is a miss (the relative path is kept)");
    CacheKey k3 = new CacheKey().string("kind", "probe/1").string("n", "3");
    check(diff.get(k3).isEmpty(), "diff/: a key kept nowhere is a miss");
    check(diff.put(k3, bytes("diff above")), "diff/: put of a new key creates the entry");
    check(Arrays.equals(diff.get(k3).orElse(null), bytes("diff above")), "diff/: the new entry is read");
    check(!diff.put(k1, bytes("other")), "diff/: put of a key kept below: an entry exists, nothing written");
    check(Arrays.equals(diff.getOrCompute(k1, () -> { throw new AssertionError("computed"); }), bytes("diff below")),
        "diff/: getOrCompute of a key kept below reads it, computes nothing");
    Object ccLayered = ccNew.newInstance(root);
    Path out = scratch.resolve("out");
    Files.createDirectories(out);
    check((Boolean) restore.invoke(ccLayered, c1, out) && Files.readString(out.resolve("p/A.class")).equals("A's bytes"),
        "compile/: CompileCache.restore of an entry kept below copies its files");
    store.invoke(ccLayered, c2, classes);
    check(Files.isRegularFile(upperRoot.resolve("compile/cd/" + c2 + "/p/A.class")), "compile/: CompileCache.store writes above");
    store.invoke(ccLayered, c1, classes);
    check(!Files.exists(upperRoot.resolve("compile/ab/" + c1)), "compile/: CompileCache.store of a key kept below writes nothing");

    // 3. Below: nothing written. Above: only what the command made.
    check(listing(lowerRoot).equals(before), "below: every name, kind, size, time and byte unchanged");
    check(Files.isRegularFile(upperRoot.resolve("diff").resolve(k3.hex().substring(0, 2)).resolve(k3.hex())), "above: the new diff/ entry");
    check(!Files.exists(upperRoot.resolve("diff").resolve(k1.hex().substring(0, 2)).resolve(k1.hex())), "above: a hit below is not copied");
    Path onlyBelow = top.root().resolve("diff").resolve(k1.hex().substring(0, 2)).resolve(k1.hex());
    try {
      Files.delete(onlyBelow);
      check(false, "below: a delete of an entry kept only below fails");
    } catch (NoSuchFileException e) {
      check(true, "below: a delete of an entry kept only below fails (NoSuchFileException)");
    }
    try (Stream<Path> s = Files.walk(top.root())) {
      check(s.anyMatch(p -> p.endsWith(Path.of(k1.hex())) || p.toString().endsWith(k1.hex())), "a walk of the store sees the entries of both layers");
    }
    check(listing(lowerRoot).equals(before), "below: still unchanged after the delete and the walk");

    // 4. MC4: a decorator of Sides outside the diff module declares every method of the interface, default ones included.
    int n = 0;
    for (Method m : Sides.class.getMethods()) {
      if (Modifier.isStatic(m.getModifiers())) continue;
      Method d = Decorator.class.getDeclaredMethod(m.getName(), m.getParameterTypes());
      check(d.getDeclaringClass() == Decorator.class, "Sides." + m.getName() + Arrays.toString(m.getParameterTypes()).replace("class ", "")
          + (m.isDefault() ? " (default)" : "") + " is forwarded");
      n++;
    }
    check(n == 7, "Sides has " + n + " methods, all forwarded");
    Class<?> harness = Class.forName("achates.conformance.Harness");
    check(Modifier.isPublic(harness.getMethod("runOperation", String.class).getModifiers())
        && Modifier.isPublic(harness.getMethod("runVectors").getModifiers()), "Harness.runOperation and runVectors are public");
    System.out.println(failed == 0 ? "ALL OK" : failed + " FAILED");
    System.exit(failed == 0 ? 0 : 1);
  }

  static byte[] bytes(String s) {
    return s.getBytes(StandardCharsets.UTF_8);
  }

  /** Every entry under {@code dir}: path, kind, size, modification time and, for a file, the SHA-256 of its bytes. */
  static String listing(Path dir) throws Exception {
    StringBuilder sb = new StringBuilder();
    try (Stream<Path> s = Files.walk(dir)) {
      for (Path p : s.sorted().toList()) {
        BasicFileAttributes a = Files.readAttributes(p, BasicFileAttributes.class, LinkOption.NOFOLLOW_LINKS);
        sb.append(dir.relativize(p)).append(' ').append(a.isDirectory() ? "d" : "f").append(' ').append(a.size()).append(' ').append(a.lastModifiedTime());
        if (a.isRegularFile()) sb.append(' ').append(HexFormat.of().formatHex(MessageDigest.getInstance("SHA-256").digest(Files.readAllBytes(p))));
        sb.append('\n');
      }
    }
    return sb.toString();
  }

  /** The MC4 decorator's shape: every call forwarded to the delegate's same method; a line after each. */
  static final class Decorator implements Sides {
    final Sides d;
    Decorator(Sides d) { this.d = d; }
    void line(String what) { System.err.println("mutation-progress\t" + what); }
    public Answers jvm(List<Path> cp, String m, List<Integer> w, List<String> in, long t) throws Exception {
      try { return d.jvm(cp, m, w, in, t); } finally { line("jvm\t" + m); }
    }
    public Answers jvm(List<Path> cp, String h, String m, List<Integer> w, List<String> in, long t) throws Exception {
      try { return d.jvm(cp, h, m, w, in, t); } finally { line("jvm\t" + m); }
    }
    public Answers jvm(List<Path> cp, String h, String m, List<Integer> w, List<String> in, long t, RunShape s) throws Exception {
      try { return d.jvm(cp, h, m, w, in, t, s); } finally { line("jvm\t" + m); }
    }
    public Optional<Datum> objectInput(List<Path> cp, String h, RunShape s, ValueType.Obj type, int seed) throws Exception {
      try { return d.objectInput(cp, h, s, type, seed); } finally { line("object-input"); }
    }
    public Answers model(Path exe, String m, List<String> in, long t, long st) throws Exception {
      try { return d.model(exe, m, in, t, st); } finally { line("model\t" + m); }
    }
    public void endUnit() {
      try { d.endUnit(); } finally { line("unit"); }
    }
    public void close() { d.close(); }
  }

  /** An overlay of two directories: reads above, else below at the same relative path; every write above; nothing below opened but to read. */
  static final class Layered {
    static Path root(Path upper, Path lower) {
      Fs fs = new Fs(upper.toAbsolutePath().normalize(), lower.toAbsolutePath().normalize());
      return new LPath(fs, fs.upper);
    }
  }

  static final class Fs extends FileSystem {
    final Path upper, lower;
    final Prov prov = new Prov(this);
    Fs(Path upper, Path lower) { this.upper = upper; this.lower = lower; }
    /** The path below that the path above {@code u} stands for; none outside the store. */
    Path below(Path u) {
      Path abs = u.toAbsolutePath().normalize();
      return abs.startsWith(upper) ? lower.resolve(upper.relativize(abs).toString()) : null;
    }
    public FileSystemProvider provider() { return prov; }
    public void close() {}
    public boolean isOpen() { return true; }
    public boolean isReadOnly() { return false; }
    public String getSeparator() { return "/"; }
    public Iterable<Path> getRootDirectories() { return List.of(new LPath(this, Path.of("/"))); }
    public Iterable<FileStore> getFileStores() { return FileSystems.getDefault().getFileStores(); }
    public Set<String> supportedFileAttributeViews() { return Set.of("basic"); }
    public Path getPath(String first, String... more) { return new LPath(this, Path.of(first, more)); }
    public PathMatcher getPathMatcher(String s) { throw new UnsupportedOperationException(); }
    public UserPrincipalLookupService getUserPrincipalLookupService() { throw new UnsupportedOperationException(); }
    public WatchService newWatchService() { throw new UnsupportedOperationException(); }
  }

  static final class LPath implements Path {
    final Fs fs;
    final Path p;   // the path above
    LPath(Fs fs, Path p) { this.fs = fs; this.p = p; }
    private Path w(Path q) { return q == null ? null : new LPath(fs, q); }
    private Path un(Path o) {
      if (o instanceof LPath l && l.fs == fs) return l.p;
      throw new ProviderMismatchException();
    }
    public FileSystem getFileSystem() { return fs; }
    public boolean isAbsolute() { return p.isAbsolute(); }
    public Path getRoot() { return w(p.getRoot()); }
    public Path getFileName() { return w(p.getFileName()); }
    public Path getParent() { return w(p.getParent()); }
    public int getNameCount() { return p.getNameCount(); }
    public Path getName(int i) { return w(p.getName(i)); }
    public Path subpath(int b, int e) { return w(p.subpath(b, e)); }
    public boolean startsWith(Path o) { return o instanceof LPath l && l.fs == fs && p.startsWith(l.p); }
    public boolean endsWith(Path o) { return o instanceof LPath l && l.fs == fs && p.endsWith(l.p); }
    public Path normalize() { return w(p.normalize()); }
    public Path resolve(Path o) { return w(p.resolve(un(o))); }
    public Path relativize(Path o) { return w(p.relativize(un(o))); }
    public URI toUri() { throw new UnsupportedOperationException(); }
    public Path toAbsolutePath() { return w(p.toAbsolutePath()); }
    public Path toRealPath(LinkOption... o) { throw new UnsupportedOperationException(); }
    public WatchKey register(WatchService s, WatchEvent.Kind<?>[] k, WatchEvent.Modifier... m) { throw new UnsupportedOperationException(); }
    public int compareTo(Path o) { return p.compareTo(un(o)); }
    public boolean equals(Object o) { return o instanceof LPath l && l.fs == fs && l.p.equals(p); }
    public int hashCode() { return p.hashCode(); }
    public String toString() { return p.toString(); }
  }

  static final class Prov extends FileSystemProvider {
    final Fs fs;
    Prov(Fs fs) { this.fs = fs; }
    private Path up(Path p) {
      if (p instanceof LPath l && l.fs == fs) return l.p;
      throw new ProviderMismatchException();
    }
    /** The layer that holds {@code p}: above when there, else below when there, else above (whose error the caller sees). */
    private Path read(Path p) {
      Path u = up(p);
      if (Files.exists(u, LinkOption.NOFOLLOW_LINKS)) return u;
      Path b = fs.below(u);
      return b != null && Files.exists(b, LinkOption.NOFOLLOW_LINKS) ? b : u;
    }
    private boolean exists(Path p) { return Files.exists(read(p), LinkOption.NOFOLLOW_LINKS); }
    /** Makes the parent of {@code u} above when it is a directory only below. */
    private void mirrorParent(Path u) throws IOException {
      Path parent = u.getParent();
      if (parent == null || Files.isDirectory(parent, LinkOption.NOFOLLOW_LINKS)) return;
      Path b = fs.below(parent);
      if (b != null && Files.isDirectory(b, LinkOption.NOFOLLOW_LINKS)) Files.createDirectories(parent);
    }
    public String getScheme() { return "achates-layered"; }
    public FileSystem newFileSystem(URI u, Map<String, ?> e) { throw new UnsupportedOperationException(); }
    public FileSystem getFileSystem(URI u) { throw new UnsupportedOperationException(); }
    public Path getPath(URI u) { throw new UnsupportedOperationException(); }
    public SeekableByteChannel newByteChannel(Path p, Set<? extends OpenOption> o, FileAttribute<?>... a) throws IOException {
      if (o.stream().allMatch(x -> x == StandardOpenOption.READ || x == LinkOption.NOFOLLOW_LINKS)) return Files.newByteChannel(read(p), o, a);
      if (o.contains(StandardOpenOption.CREATE_NEW) && exists(p)) throw new FileAlreadyExistsException(p.toString());
      Path u = up(p);
      mirrorParent(u);
      return Files.newByteChannel(u, o, a);
    }
    public DirectoryStream<Path> newDirectoryStream(Path dir, DirectoryStream.Filter<? super Path> f) throws IOException {
      Path u = up(dir), b = fs.below(u);
      boolean du = Files.isDirectory(u, LinkOption.NOFOLLOW_LINKS), db = b != null && Files.isDirectory(b, LinkOption.NOFOLLOW_LINKS);
      if (!du && !db) throw exists(dir) ? new NotDirectoryException(dir.toString()) : new NoSuchFileException(dir.toString());
      TreeSet<String> names = new TreeSet<>();
      for (Path layer : du && db ? List.of(u, b) : List.of(du ? u : b)) {
        try (DirectoryStream<Path> s = Files.newDirectoryStream(layer)) {
          for (Path q : s) names.add(q.getFileName().toString());
        }
      }
      List<Path> out = new ArrayList<>();
      for (String name : names) {
        Path q = dir.resolve(name);
        if (f.accept(q)) out.add(q);
      }
      return new DirectoryStream<>() {
        public Iterator<Path> iterator() { return out.iterator(); }
        public void close() {}
      };
    }
    public void createDirectory(Path d, FileAttribute<?>... a) throws IOException {
      if (exists(d)) throw new FileAlreadyExistsException(d.toString());
      Path u = up(d);
      mirrorParent(u);
      Files.createDirectory(u, a);
    }
    public void delete(Path p) throws IOException { Files.delete(up(p)); }
    public void copy(Path s, Path t, CopyOption... o) throws IOException {
      Path u = up(t);
      mirrorParent(u);
      Files.copy(read(s), u, o);
    }
    public void move(Path s, Path t, CopyOption... o) throws IOException {
      Path u = up(t);
      mirrorParent(u);
      Files.move(up(s), u, o);
    }
    public void createLink(Path link, Path existing) throws IOException {
      if (exists(link)) throw new FileAlreadyExistsException(link.toString());
      Path u = up(link);
      mirrorParent(u);
      Files.createLink(u, up(existing));
    }
    public boolean isSameFile(Path a, Path b) throws IOException { return Files.isSameFile(read(a), read(b)); }
    public boolean isHidden(Path p) throws IOException { return Files.isHidden(read(p)); }
    public FileStore getFileStore(Path p) throws IOException { return Files.getFileStore(read(p)); }
    public void checkAccess(Path p, AccessMode... modes) throws IOException {
      Path r = Arrays.asList(modes).contains(AccessMode.WRITE) ? up(p) : read(p);
      r.getFileSystem().provider().checkAccess(r, modes);
    }
    public <V extends FileAttributeView> V getFileAttributeView(Path p, Class<V> t, LinkOption... o) { return Files.getFileAttributeView(up(p), t, o); }
    public <A extends BasicFileAttributes> A readAttributes(Path p, Class<A> t, LinkOption... o) throws IOException { return Files.readAttributes(read(p), t, o); }
    public Map<String, Object> readAttributes(Path p, String a, LinkOption... o) throws IOException { return Files.readAttributes(read(p), a, o); }
    public void setAttribute(Path p, String a, Object v, LinkOption... o) throws IOException { Files.setAttribute(up(p), a, v, o); }
  }
}
