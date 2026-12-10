package achates.verify;

import java.io.IOException;
import java.io.UncheckedIOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.FileVisitOption;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.LinkOption;
import java.math.BigInteger;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.util.Arrays;
import java.util.HashMap;
import java.util.HexFormat;
import java.util.Map;
import java.util.regex.Pattern;

/** Checked content identity of an immutable JDK image (M6-P1-f1). */
public final class JdkImage {
  private JdkImage() {}

  private static final Map<Path, String> CHECKED = new HashMap<>();
  private static final Map<Path, Path> SELECTED = new HashMap<>();
  private static String toolIdentity;
  private static MemoCache recordStore = MemoCache.fromEnvironment(System.getenv(), defaultRoot());

  private static Path defaultRoot() {
    Path from = Path.of("").toAbsolutePath();
    for (Path p = from; p != null; p = p.getParent())
      if (Files.isRegularFile(p.resolve("versions.toml"))) return p;
    return from;
  }

  /** Select before the tool check; null disables both record reads and writes. */
  public static synchronized void recordStore(MemoCache store) { recordStore = store; }

  public abstract static class Failure extends RuntimeException {
    private static final long serialVersionUID = 1L;
    private Failure(String message, Throwable cause) { super(message, cause); }
  }

  /** A tool failure, never an evidence outcome or a memoizable per-method failure. */
  public static final class Mismatch extends Failure {
    private static final long serialVersionUID = 1L;
    private Mismatch(Path home, String expected, String actual, Throwable cause) {
      super("JDK_IMAGE_MISMATCH home=" + home + " expected=" + expected + " actual=" + actual, cause);
    }
  }

  public static final class Writable extends Failure {
    private static final long serialVersionUID = 1L;
    private Writable(Path home, String entry, Throwable cause) {
      super(("JDK_IMAGE_WRITABLE home=" + home + " entry=" + entry).replace("\n", "\\n").replace("\r", "\\r"), cause);
    }
  }

  /** The actual running executable and mapped JVM must agree with java.home. */
  public static synchronized String checkedTool() {
    if (toolIdentity != null) return toolIdentity;
    Path selected = Path.of(System.getProperty("java.home"));
    try {
      Path executable = Path.of("/proc/self/exe").toRealPath();
      Path home = executable.getParent().getParent();
      if (!executable.equals(EvidenceJvm.executable(home)))
        throw new IOException("executable is not bin/java: " + executable);
      var libraries = Files.readAllLines(Path.of("/proc/self/maps")).stream()
          .map(line -> line.split("\\s+", 6))
          .filter(fields -> fields.length == 6 && fields[5].endsWith("/libjvm.so"))
          .map(fields -> Path.of(fields[5])).distinct().toList();
      if (libraries.size() != 1 || !libraries.getFirst().toRealPath().equals(home.resolve("lib/server/libjvm.so").toRealPath()))
        throw new IOException("mapped JVM does not belong to executable home");
      if (!selected.toRealPath().equals(home))
        throw new IOException("java.home differs from executable home=" + home);
      toolIdentity = checked(home);
      return toolIdentity;
    } catch (IOException | SecurityException e) {
      throw new Mismatch(selected, pin(), "process-image-inconsistent", e);
    }
  }

  /** Bind a selection once; replacing its link cannot redirect a later launch. */
  public static synchronized Path realHome(Path selected) {
    Path name = selected.toAbsolutePath();
    Path known = SELECTED.get(name);
    if (known != null) return known;
    try {
      Path real = selected.toRealPath();
      // Retain only a home whose rule and bytes pass. Failed selections never become bindings.
      checked(real);
      SELECTED.put(name, real);
      return real;
    }
    catch (IOException | SecurityException e) { throw new Mismatch(selected, pin(), "unreadable", e); }
  }

  public static String checked() {
    return checked(Path.of(System.getProperty("java.home")));
  }

  /** Each selected home is checked once per process, including before a cache hit. */
  public static synchronized String checked(Path selectedHome) {
    Path bound = SELECTED.get(selectedHome.toAbsolutePath());
    Path home = bound;
    if (home == null) {
      try { home = selectedHome.toRealPath(); }
      catch (IOException | SecurityException e) { throw new Mismatch(selectedHome, pin(), "unreadable", e); }
    }
    String known = CHECKED.get(home);
    if (known != null) {
      SELECTED.put(selectedHome.toAbsolutePath(), home);
      return known;
    }
    String expected = pin();
    String actual;
    try {
      checkProcessRights(home);
      var leaves = new java.util.ArrayList<Leaf>();
      Path checkedHome = home;
      actual = checkWithRecord(() -> walkImage(checkedHome, leaves).view(), expected,
          JdkImage::codeIdentity, recordStore, () -> hashLeaves(checkedHome, leaves));
    } catch (IOException | UncheckedIOException | SecurityException e) {
      throw new Mismatch(home, expected, "unreadable", e);
    }
    if (!actual.equals(expected)) throw new Mismatch(home, expected, actual, null);
    CHECKED.put(home, actual);
    SELECTED.put(selectedHome.toAbsolutePath(), home);
    return actual;
  }

  /** The sole pin is packaged from versions.toml, so an installed CLI works outside the checkout. */
  public static String pin() {
    try (var in = JdkImage.class.getResourceAsStream("/achates-versions.toml")) {
      if (in == null) throw new IllegalStateException("missing packaged versions.toml");
      String text = new String(in.readAllBytes(), StandardCharsets.UTF_8);
      var table = Pattern.compile("(?ms)^\\[java]\\s*\\n(.*?)(?=^\\[|\\z)").matcher(text);
      if (table.find()) {
        var value = Pattern.compile("(?m)^image\\s*=\\s*\"([0-9a-f]{64})\"").matcher(table.group(1));
        if (value.find()) return value.group(1);
      }
      throw new IllegalStateException("missing [java] image pin");
    } catch (IOException e) {
      throw new UncheckedIOException(e);
    }
  }

  /**
   * Walk all leaf entries, following links, except *.jsa. Sort relative paths by unsigned UTF-8 bytes.
   * For each entry hash a four-byte big-endian path length, its path bytes, and its 32-byte SHA-256.
   * A dangling link contributes its target text's bytes. Directories are traversed, not read as files.
   */
  public static String hash(Path home) throws IOException {
    return hash(home, false);
  }

  private static String hash(Path home, boolean immutable) throws IOException {
    MessageDigest tree = sha256();
    if (immutable) {
      var entries = new java.util.ArrayList<Leaf>();
      walkImage(home, entries);
      return hashLeaves(home, entries);
    }
    try (var walk = Files.walk(home, FileVisitOption.FOLLOW_LINKS)) {
      var entries = walk.sorted((a, b) -> Arrays.compareUnsigned(relative(home, a), relative(home, b))).toList();
      byte[] buffer = new byte[64 * 1024];
      for (Path entry : entries) {
        if (Files.isDirectory(entry) || entry.getFileName().toString().endsWith(".jsa")) continue;
        byte[] path = relative(home, entry);
        tree.update(new byte[] {(byte) (path.length >>> 24), (byte) (path.length >>> 16),
            (byte) (path.length >>> 8), (byte) path.length});
        tree.update(path);
        MessageDigest content = sha256();
        if (Files.isSymbolicLink(entry) && !Files.exists(entry)) {
          content.update(Files.readSymbolicLink(entry).toString().getBytes(StandardCharsets.UTF_8));
        } else {
          if (!Files.isRegularFile(entry)) throw new IOException("not a readable file: " + entry);
          try (var in = Files.newInputStream(entry)) {
            for (int n; (n = in.read(buffer)) != -1;) content.update(buffer, 0, n);
          }
        }
        tree.update(content.digest());
      }
    }
    return HexFormat.of().formatHex(tree.digest());
  }

  private static String hashLeaves(Path home, java.util.List<Leaf> entries) throws IOException {
    MessageDigest tree = sha256();
    entries.sort((a, b) -> Arrays.compareUnsigned(relative(home, a.name()), relative(home, b.name())));
    byte[] buffer = new byte[64 * 1024];
    for (Leaf entry : entries) {
      byte[] path = relative(home, entry.name());
      tree.update(new byte[] {(byte) (path.length >>> 24), (byte) (path.length >>> 16),
          (byte) (path.length >>> 8), (byte) path.length});
      tree.update(path);
      MessageDigest content = sha256();
      try (var in = Files.newInputStream(entry.real())) {
        for (int n; (n = in.read(buffer)) != -1;) content.update(buffer, 0, n);
      }
      tree.update(content.digest());
    }
    return HexFormat.of().formatHex(tree.digest());
  }

  @FunctionalInterface interface Read<T> { T read() throws IOException; }
  record View(Path home, Map<Path, Map<String, Object>> attributes, Map<Path, Path> links,
      String mountinfo, String boot) {}

  /** A captured pass, never a second read of attributes after hashing the image. */
  static CacheKey recordKey(View view, String expected, String code) {
    var key = new CacheKey().string("kind", "jdk-image-check/1").string("code", code)
        .string("pin", expected).string("home", view.home().toString())
        .string("mountinfo", view.mountinfo()).string("boot", view.boot());
    var paths = view.attributes().keySet().stream().sorted((a, b) -> Arrays.compareUnsigned(
        a.toString().getBytes(StandardCharsets.UTF_8), b.toString().getBytes(StandardCharsets.UTF_8))).toList();
    for (int i = 0; i < paths.size(); i++) {
      Path path = paths.get(i);
      String prefix = "path/" + String.format(java.util.Locale.ROOT, "%08d", i);
      key.string(prefix, path.toString());
      for (var attr : new java.util.TreeMap<>(view.attributes().get(path)).entrySet()) {
        if (attr.getKey().equals("lastAccessTime")) continue;
        Object value = attr.getValue();
        if (value instanceof java.util.Set<?> members)
          key.set(prefix + "/" + attr.getKey(), members.stream().map(JdkImage::attributeText).toList());
        else key.string(prefix + "/" + attr.getKey(), attributeText(value));
      }
      if (view.links().containsKey(path)) key.string(prefix + "/link", view.links().get(path).toString());
    }
    return key;
  }

  private static String attributeText(Object value) { return value.getClass().getName() + ":" + value; }

  /** The rule runs before even opening the store. A non-pin record never replaces a hash. */
  static String checkWithRecord(Read<View> pass, String expected, Read<String> code, MemoCache store,
      Read<String> hash) throws IOException {
    View view = pass.read();
    CacheKey key = recordKey(view, expected, code.read());
    MemoCache records = writableRecords(store);
    if (records != null) {
      try {
        var found = records.get(key);
        if (found.isPresent() && Arrays.equals(found.get(), expected.getBytes(StandardCharsets.US_ASCII))) return expected;
      } catch (UncheckedIOException | SecurityException e) { records = null; }
    }
    String actual = hash.read();
    if (!actual.equals(expected)) throw new Mismatch(view.home(), expected, actual, null);
    if (records != null) {
      try { records.put(key, actual.getBytes(StandardCharsets.US_ASCII)); }
      catch (UncheckedIOException | SecurityException e) { /* Unavailable stores fall back to full checks. */ }
    }
    return actual;
  }

  private static MemoCache writableRecords(MemoCache store) {
    if (store == null) return null;
    Path root = store.root().resolve("jdk-image-check");
    try {
      Files.createDirectories(root);
      if (!Files.isWritable(root)) return null;
      // Prove that the store can be opened and written before reading even the image record.
      Path probe = Files.createTempFile(root, ".write-", ".part");
      Files.delete(probe);
      return new MemoCache(root);
    } catch (IOException | SecurityException e) { return null; }
  }

  static String codeIdentity() throws IOException {
    try {
      Path location = Path.of(JdkImage.class.getProtectionDomain().getCodeSource().getLocation().toURI());
      var key = new CacheKey();
      if (Files.isDirectory(location)) {
        try (var files = Files.walk(location)) {
          for (Path file : files.filter(Files::isRegularFile).sorted().toList())
            key.file(location.relativize(file).toString(), file);
        }
      } else key.file("jar", location);
      return key.hex();
    } catch (java.net.URISyntaxException e) { throw new IOException(e); }
  }

  /** The same predicate is exercised for root and capability plants without granting either right. */
  static void processRights(Path home, long effectiveUid, BigInteger effectiveCapabilities) {
    if (effectiveUid == 0 || effectiveCapabilities.signum() != 0)
      throw new Writable(home, "process uid=" + effectiveUid + " CapEff=" + effectiveCapabilities.toString(16), null);
  }

  private static void checkProcessRights(Path home) {
    for (String map : java.util.List.of("uid_map", "gid_map")) {
      try { ownerMap(home, map, Files.readString(Path.of("/proc/self/" + map))); }
      catch (IOException | SecurityException e) { throw new Writable(home, "map=" + map + " unreadable", e); }
    }
    try {
      String status = Files.readString(Path.of("/proc/self/status"));
      var uid = Pattern.compile("(?m)^Uid:\\s+\\d+\\s+(\\d+)").matcher(status);
      var cap = Pattern.compile("(?m)^CapEff:\\s+([0-9a-fA-F]+)").matcher(status);
      if (!uid.find() || !cap.find()) throw new IOException("missing process rights");
      processRights(home, Long.parseLong(uid.group(1)), new BigInteger(cap.group(1), 16));
    } catch (IOException | SecurityException | NumberFormatException e) {
      throw new Writable(home, "process-rights-unreadable", e);
    }
  }

  static void ownerMap(Path home, String name, String text) {
    if (!text.strip().matches("0[ \\t]+0[ \\t]+4294967295"))
      throw new Writable(home, "map=" + name, null);
  }

  static void storeType(Path home, Path entry, String type) {
    if (!java.util.Set.of("ext4", "xfs", "btrfs", "tmpfs", "overlay").contains(type))
      throw new Writable(home, "store=S4 mount=" + entry + " type=" + type, null);
  }

  /** One mountinfo snapshot, shared with the entry walk; never inferred from FileStore. */
  record Mount(long id, long parent, String device, Path root, Path point,
      java.util.List<String> options, String type, String source, String superOptions) {}

  static final class StoreRule {
    final Path home;
    final java.util.List<Mount> mounts;
    final Mount root;
    final Map<Path, Mount> others = new HashMap<>();
    final java.util.Set<String> rows = new java.util.HashSet<>();

    StoreRule(Path home, String text) {
      this.home = home;
      var parsed = new java.util.ArrayList<Mount>();
      if (text == null) throw new Writable(home, "store=S1 mountinfo unreadable", null);
      int lineNumber = 0;
      for (String line : text.lines().toList()) {
        lineNumber++;
        try { parsed.add(parseMount(line)); }
        catch (IllegalArgumentException e) {
          throw new Writable(home, "store=S1 line=" + lineNumber + " text=" + line, e);
        }
      }
      rows.add("S1");
      mounts = java.util.List.copyOf(parsed);
      var roots = mounts.stream().filter(m -> m.point().equals(Path.of("/"))).toList();
      if (roots.size() != 1) throw new Writable(home, "store=S2 roots=" + roots.size(), null);
      rows.add("S2");
      root = roots.getFirst();
      for (Mount mount : mounts) if (mount != root) others.put(mount.point(), mount);
      storeType(home, root.point(), root.type());
      rows.add("S4");
      for (Mount mount : mounts) {
        if (mount.device().equals(root.device()) && mount.options().contains("idmapped"))
          throw new Writable(home, "store=S5 mount=" + mount.point() + " device=" + mount.device(), null);
      }
      rows.add("S5");
    }

    void judge(Path path) {
      Mount mount = others.get(path);
      if (mount != null)
        throw new Writable(home, "store=S3 mount=" + mount.point() + " type=" + mount.type(), null);
      rows.add("S3");
    }
  }

  /** proc(5): six fixed fields, optional fields, '-', type, source and super options. */
  static Mount parseMount(String line) {
    String[] fields = line.split(" ", -1);
    int separator = 6;
    while (separator < fields.length && !fields[separator].equals("-")) separator++;
    if (separator + 4 != fields.length || line.indexOf('\t') >= 0 || line.indexOf('\0') >= 0
        || Arrays.stream(fields).anyMatch(String::isEmpty)
        || !fields[0].matches("[0-9]+") || !fields[1].matches("[0-9]+")
        || !fields[2].matches("[0-9]+:[0-9]+"))
      throw new IllegalArgumentException("malformed mountinfo");
    long id = Long.parseLong(fields[0]), parent = Long.parseLong(fields[1]);
    String[] device = fields[2].split(":");
    String number = Long.parseLong(device[0]) + ":" + Long.parseLong(device[1]);
    Path root = Path.of(unescapeMountPath(fields[3])), point = Path.of(unescapeMountPath(fields[4]));
    if (!root.isAbsolute() || !point.isAbsolute() || !root.normalize().equals(root) || !point.normalize().equals(point))
      throw new IllegalArgumentException("nonabsolute or noncanonical mountinfo path");
    var options = Arrays.asList(fields[5].split(",", -1));
    if (options.contains("")) throw new IllegalArgumentException("empty mount option");
    return new Mount(id, parent, number, root, point, java.util.List.copyOf(options),
        fields[separator + 1], fields[separator + 2], fields[separator + 3]);
  }

  static String unescapeMountPath(String field) {
    var out = new StringBuilder();
    for (int i = 0; i < field.length(); i++) {
      char c = field.charAt(i);
      if (c == '\\') {
        if (i + 3 >= field.length() || !field.substring(i + 1, i + 4).matches("[0-3][0-7][0-7]"))
          throw new IllegalArgumentException("malformed mountinfo escape");
        c = (char) Integer.parseInt(field.substring(i + 1, i + 4), 8);
        i += 3;
      }
      out.append(c);
    }
    return out.toString();
  }

  enum Kind { DIRECTORY, FILE, LINK, OTHER }

  /** The full unix view is retained for the key; a link's mode still judges nothing. */
  record Entry(Kind kind, long uid, int mode, long linkCount, Map<String, Object> attributes) {
    Entry(Kind kind, long uid, int mode, long linkCount) { this(kind, uid, mode, linkCount, Map.of()); }
    Entry(Kind kind, long uid, int mode) { this(kind, uid, mode, 1); }
  }
  interface Access {
    Entry entry(Path path) throws IOException;
    Path link(Path path) throws IOException;
    String mountinfo() throws IOException;
    default String boot() throws IOException { return Files.readString(Path.of("/proc/sys/kernel/random/boot_id")); }
  }
  static final Access SYSTEM = new Access() {
    public Entry entry(Path path) throws IOException {
      var attrs = Files.readAttributes(path, "unix:*", LinkOption.NOFOLLOW_LINKS);
      Kind kind = (boolean) attrs.get("isSymbolicLink") ? Kind.LINK : (boolean) attrs.get("isDirectory") ? Kind.DIRECTORY
          : (boolean) attrs.get("isRegularFile") ? Kind.FILE : Kind.OTHER;
      int mode = kind == Kind.DIRECTORY || kind == Kind.FILE
          ? ((Number) attrs.get("mode")).intValue() : 0;
      return new Entry(kind, ((Number) attrs.get("uid")).longValue(), mode,
          ((Number) attrs.get("nlink")).longValue(), Map.copyOf(attrs));
    }
    public Path link(Path path) throws IOException { return Files.readSymbolicLink(path); }
    public String mountinfo() throws IOException { return Files.readString(Path.of("/proc/self/mountinfo")); }
  };

  /** All callers, including the synthetic row plants, use this predicate. Sticky and hard-link counts grant nothing. */
  static void entryRule(Path home, Path path, Entry entry) {
    if (entry.kind() == Kind.OTHER || entry.uid() != 0
        || ((entry.kind() == Kind.DIRECTORY || entry.kind() == Kind.FILE) && (entry.mode() & 0022) != 0))
      throw new Writable(home, path + " row=" + entry.kind(), null);
  }

  /** Resolve without lexical normalization: even a directory before '..' must pass its row. */
  static final class Rule {
    final Path home;
    final Access access;
    final Map<Path, Entry> judged = new HashMap<>();
    final Map<Path, Path> links = new HashMap<>();
    final String mountinfo;
    final StoreRule store;
    Rule(Path home, Access access) {
      this.home = home; this.access = access;
      String text;
      try { text = access.mountinfo(); }
      catch (IOException | SecurityException e) { throw new Writable(home, "store=S1 mountinfo unreadable", e); }
      store = new StoreRule(home, text);
      mountinfo = text;
    }
    Entry judge(Path path) throws IOException {
      Entry entry = judged.get(path);
      if (entry == null) {
        store.judge(path);
        entry = access.entry(path);
        entryRule(home, path, entry);
        judged.put(path, entry);
      }
      return entry;
    }
    Path resolve(Path path) {
      try { return resolve(path.toAbsolutePath(), new int[] {0}); }
      catch (IOException | SecurityException | UnsupportedOperationException e) {
        throw new Writable(home, path + " row=resolution", e);
      }
    }
    private Path resolve(Path path, int[] links) throws IOException {
      Path current = path.getRoot();
      judge(current);
      for (Path part : path) {
        if (judge(current).kind() != Kind.DIRECTORY) throw new IOException("not a directory: " + current);
        if (part.toString().equals(".")) continue;
        if (part.toString().equals("..")) {
          current = current.getParent() == null ? current : current.getParent();
          continue;
        }
        current = current.resolve(part);
        Entry entry = judge(current);
        if (entry.kind() == Kind.LINK) {
          if (++links[0] > 40) throw new IOException("too many symbolic links");
          Path target = access.link(current);
          this.links.put(current, target);
          current = resolve(target.isAbsolute() ? target : current.getParent().resolve(target), links);
        }
      }
      return current;
    }
    View view() throws IOException {
      var attributes = new HashMap<Path, Map<String, Object>>();
      judged.forEach((path, entry) -> attributes.put(path, entry.attributes()));
      return new View(home, Map.copyOf(attributes), Map.copyOf(links), mountinfo, access.boot());
    }
  }

  private record Leaf(Path name, Path real) {}
  /** The production walk, exposed within this package for its end-to-end census. */
  static Rule walkImage(Path home, java.util.List<Leaf> leaves) throws IOException {
    return walkImage(home, leaves, SYSTEM);
  }
  static Rule walkImage(Path home, java.util.List<Leaf> leaves, Access access) throws IOException {
    var rule = new Rule(home, access);
    collect(home, rule.resolve(home), rule, leaves, new java.util.HashSet<>());
    return rule;
  }
  private static void collect(Path name, Path real, Rule rule, java.util.List<Leaf> leaves,
      java.util.Set<Path> ancestors) throws IOException {
    if (rule.judge(real).kind() == Kind.DIRECTORY) {
      if (!ancestors.add(real)) throw new Writable(rule.home, name + " row=directory-loop", null);
      try (var children = Files.newDirectoryStream(real)) {
        for (Path child : children) {
          Path next = name.resolve(child.getFileName());
          collect(next, rule.resolve(real.resolve(child.getFileName())), rule, leaves, ancestors);
        }
      }
      ancestors.remove(real);
    } else if (!name.getFileName().toString().endsWith(".jsa")) {
      leaves.add(new Leaf(name, real));
    }
  }

  private static byte[] relative(Path home, Path entry) {
    return home.relativize(entry).toString().replace('\\', '/').getBytes(StandardCharsets.UTF_8);
  }

  private static MessageDigest sha256() {
    try { return MessageDigest.getInstance("SHA-256"); }
    catch (NoSuchAlgorithmException e) { throw new IllegalStateException(e); }
  }

  /** Recompute the pin with the check's own code, without starting an evidence JVM. */
  public static void main(String[] args) throws IOException {
    if (args.length != 1) throw new IllegalArgumentException("expected JDK home");
    System.out.println(hash(Path.of(args[0])));
  }
}
