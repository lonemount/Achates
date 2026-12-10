package achates.cli;

import java.io.IOException;
import java.net.URI;
import java.nio.channels.SeekableByteChannel;
import java.nio.file.*;
import java.nio.file.attribute.*;
import java.nio.file.spi.FileSystemProvider;
import java.util.*;

/** CLI-only cache overlay; every derived path preserves its relative store and writes above. */
final class LayeredStore {
  private LayeredStore() {}
    static Path root(Path upper, Path lower) throws IOException {
      Path u = physical(upper), l = physical(lower);
      if (u.startsWith(l) || l.startsWith(u)) {
        throw new IOException("cache layers overlap: " + upper + " and " + lower);
      }
      Fs fs = new Fs(upper.toAbsolutePath().normalize(), lower.toAbsolutePath().normalize());
      return new LPath(fs, fs.upper);
    }

    private static Path physical(Path path) throws IOException {
      Path abs = path.toAbsolutePath().normalize();
      Path existing = abs;
      while (!Files.exists(existing, LinkOption.NOFOLLOW_LINKS)) {
        existing = existing.getParent();
        if (existing == null) throw new IOException("no existing ancestor: " + path);
      }
      return existing.toRealPath().resolve(existing.relativize(abs)).normalize();
    }
  static final class Fs extends FileSystem {
    final Path upper, lower;
    volatile MutationHits.Trace trace;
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
    public Set<String> supportedFileAttributeViews() { return fsViews(); }
    private Set<String> fsViews() { return FileSystems.getDefault().supportedFileAttributeViews(); }
    public Path getPath(String first, String... more) { return new LPath(this, Path.of(first, more)); }
    public PathMatcher getPathMatcher(String s) {
      PathMatcher matcher = FileSystems.getDefault().getPathMatcher(s);
      return p -> p instanceof LPath l && l.fs == this && matcher.matches(l.p);
    }
    public UserPrincipalLookupService getUserPrincipalLookupService() { return FileSystems.getDefault().getUserPrincipalLookupService(); }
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
    private Path read(Path p) throws IOException {
      Path u = up(p);
      if (present(u)) return u;
      Path b = fs.below(u);
      return b != null && present(b) ? b : u;
    }
    private boolean present(Path p) throws IOException {
      try {
        Files.readAttributes(p, BasicFileAttributes.class, LinkOption.NOFOLLOW_LINKS);
        return true;
      } catch (NoSuchFileException e) {
        return false;
      }
    }
    private boolean exists(Path p) throws IOException { return present(read(p)); }
    private boolean directory(Path p, LinkOption... options) throws IOException {
      try { return Files.readAttributes(p, BasicFileAttributes.class, options).isDirectory(); }
      catch (NoSuchFileException e) { return false; }
    }
    /** Makes the parent of {@code u} above when it is a directory only below. */
    private void mirrorParent(Path u) throws IOException {
      Path parent = u.getParent();
      if (parent == null || directory(parent, LinkOption.NOFOLLOW_LINKS)) return;
      Path layeredParent = new LPath(fs, parent);
      if (directory(read(layeredParent), LinkOption.NOFOLLOW_LINKS)) Files.createDirectories(parent);
    }
    public String getScheme() { return "achates-layered"; }
    public FileSystem newFileSystem(URI u, Map<String, ?> e) { throw new UnsupportedOperationException(); }
    public FileSystem getFileSystem(URI u) { throw new UnsupportedOperationException(); }
    public Path getPath(URI u) { throw new UnsupportedOperationException(); }
    public SeekableByteChannel newByteChannel(Path p, Set<? extends OpenOption> o, FileAttribute<?>... a) throws IOException {
      if (o.stream().allMatch(x -> x == StandardOpenOption.READ || x == LinkOption.NOFOLLOW_LINKS)) {
        Path chosen = read(p), u = up(p);
        MutationHits.Trace trace = fs.trace;
        if (trace == null) return Files.newByteChannel(chosen, o, a);
        MutationHits.Bracket bracket = MutationHits.current();
        boolean open = bracket != null && bracket.open;
        String path = fs.upper.relativize(u.toAbsolutePath().normalize()).toString();
        String layer = present(chosen) ? chosen.equals(u) ? "above" : "below" : "none";
        try {
          return new RecordedChannel(Files.newByteChannel(chosen, o, a), trace, bracket, open, path, layer);
        } catch (IOException e) {
          trace.read(bracket, open, path, "none", "");
          throw e;
        }
      }
      if (o.contains(StandardOpenOption.CREATE_NEW) && exists(p)) throw new FileAlreadyExistsException(p.toString());
      Path u = up(p);
      mirrorParent(u);
      return Files.newByteChannel(u, o, a);
    }
    public DirectoryStream<Path> newDirectoryStream(Path dir, DirectoryStream.Filter<? super Path> f) throws IOException {
      Path u = up(dir);
      Path chosen = read(dir);
      if (!directory(chosen)) throw exists(dir) ? new NotDirectoryException(dir.toString()) : new NoSuchFileException(dir.toString());
      Path b = fs.below(u);
      boolean du = directory(u), db = b != null && directory(b);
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
        boolean open = true, iterated;
        public Iterator<Path> iterator() {
          if (!open) throw new IllegalStateException("directory stream closed");
          if (iterated) throw new IllegalStateException("directory stream already iterated");
          iterated = true;
          return out.iterator();
        }
        public void close() { open = false; }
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
    public void createSymbolicLink(Path link, Path target, FileAttribute<?>... attributes) throws IOException {
      Path u = up(link);
      mirrorParent(u);
      Files.createSymbolicLink(u, up(target), attributes);
    }
    public Path readSymbolicLink(Path link) throws IOException {
      // Symbolic links are not cache entries; this non-read-overlay operation stays above.
      return new LPath(fs, Files.readSymbolicLink(up(link)));
    }
    public boolean isSameFile(Path a, Path b) throws IOException {
      return Files.isSameFile(read(a), b instanceof LPath ? read(b) : b);
    }
    public boolean isHidden(Path p) throws IOException { return Files.isHidden(read(p)); }
    public FileStore getFileStore(Path p) throws IOException { return Files.getFileStore(read(p)); }
    public void checkAccess(Path p, AccessMode... modes) throws IOException {
      Path r = Arrays.asList(modes).contains(AccessMode.WRITE) ? up(p) : read(p);
      r.getFileSystem().provider().checkAccess(r, modes);
    }
    public <V extends FileAttributeView> V getFileAttributeView(Path p, Class<V> t, LinkOption... o) {
      V view = Files.getFileAttributeView(up(p), t, o);
      if (view == null) return null;
      // Acquiring a view also happens on a copy's source. Mirror only when the view mutates.
      return t.cast(java.lang.reflect.Proxy.newProxyInstance(t.getClassLoader(), new Class<?>[]{t}, (proxy, method, args) -> {
        if (method.getDeclaringClass() != Object.class && !Set.of("name", "readAttributes", "getOwner", "getAcl", "list", "size", "read").contains(method.getName())) {
          mirrorParent(up(p));
        }
        try { return method.invoke(view, args); }
        catch (java.lang.reflect.InvocationTargetException e) { throw e.getCause(); }
      }));
    }
    public <A extends BasicFileAttributes> A readAttributes(Path p, Class<A> t, LinkOption... o) throws IOException { return Files.readAttributes(read(p), t, o); }
    public Map<String, Object> readAttributes(Path p, String a, LinkOption... o) throws IOException { return Files.readAttributes(read(p), a, o); }
    public void setAttribute(Path p, String a, Object v, LinkOption... o) throws IOException {
      mirrorParent(up(p));
      Files.setAttribute(up(p), a, v, o);
    }
  }

  /** Hash the bytes actually delivered, without another open of the entry. */
  private static final class RecordedChannel implements SeekableByteChannel {
    final SeekableByteChannel channel;
    final MutationHits.Trace trace;
    final MutationHits.Bracket bracket;
    final String path, layer;
    final java.security.MessageDigest digest = MutationHits.digest();
    boolean openBracket, closed, sequential = true;
    long position;
    RecordedChannel(SeekableByteChannel channel, MutationHits.Trace trace, MutationHits.Bracket bracket,
        boolean openBracket, String path, String layer) {
      this.channel = channel; this.trace = trace; this.bracket = bracket;
      this.openBracket = openBracket; this.path = path; this.layer = layer;
    }
    public int read(java.nio.ByteBuffer buffer) throws IOException {
      int start = buffer.position();
      if (bracket == null || !bracket.open || MutationHits.current() != bracket) openBracket = false;
      try {
        int n = channel.read(buffer);
        if (n > 0) {
          var served = buffer.duplicate();
          served.position(start).limit(start + n);
          digest.update(served);
          position += n;
        }
        return n;
      } catch (IOException e) { sequential = false; throw e; }
    }
    public int write(java.nio.ByteBuffer src) throws IOException { return channel.write(src); }
    public long position() throws IOException { return channel.position(); }
    public SeekableByteChannel position(long next) throws IOException {
      if (next != position) sequential = false;
      channel.position(next); return this;
    }
    public long size() throws IOException { return channel.size(); }
    public SeekableByteChannel truncate(long size) throws IOException { channel.truncate(size); return this; }
    public boolean isOpen() { return channel.isOpen(); }
    public void close() throws IOException {
      if (closed) return;
      closed = true;
      try { channel.close(); }
      finally {
        trace.read(bracket, openBracket, path, layer, sequential ? HexFormat.of().formatHex(digest.digest()) : "");
      }
    }
  }
}
