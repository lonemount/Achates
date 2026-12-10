import java.net.*;
import java.nio.charset.StandardCharsets;
import java.nio.file.*;
import java.security.*;
import java.util.*;
import java.util.regex.*;
import java.util.zip.*;

/** Read-only acceptance (c). Run against installs, never development class directories. */
public class KeyReport {
  static MessageDigest sha() throws Exception { return MessageDigest.getInstance("SHA-256"); }
  static String hex(byte[] bytes) { return HexFormat.of().formatHex(bytes); }
  static void text(MessageDigest md, String value) { md.update(value.getBytes(StandardCharsets.UTF_8)); }
  static SortedMap<String, byte[]> entries(Path jar) throws Exception {
    var out = new TreeMap<String, byte[]>();
    try (var zip = new ZipInputStream(Files.newInputStream(jar))) {
      for (ZipEntry e; (e = zip.getNextEntry()) != null;) if (!e.isDirectory()) out.putIfAbsent(e.getName(), zip.readAllBytes());
    }
    return out;
  }
  record Install(String evidence, String diff, String installed, SortedMap<String, String> entryHashes,
      SortedMap<String, String> rawHashes, String snapshot) {}
  static Install read(Path install) throws Exception {
    List<Path> jars;
    try (var files = Files.list(install.resolve("lib"))) { jars = files.filter(p -> p.toString().endsWith(".jar")).sorted().toList(); }
    var urls = new ArrayList<URL>(); for (Path jar : jars) urls.add(jar.toUri().toURL());
    String evidence, diff;
    try (var loader = new URLClassLoader(urls.toArray(URL[]::new), ClassLoader.getPlatformClassLoader())) {
      var judge = loader.loadClass("achates.cli.EvidenceJudge");
      var memo = loader.loadClass("achates.verify.MemoCache");
      var constructor = judge.getDeclaredConstructor(memo, Map.class); constructor.setAccessible(true);
      Object instance = constructor.newInstance(memo.getConstructor(Path.class).newInstance(Path.of("unused-read-only-store")), Map.of());
      var tool = judge.getDeclaredField("tool"); tool.setAccessible(true); evidence = (String) tool.get(instance);
      var d = loader.loadClass("achates.diff.Diff");
      instance = d.getConstructors()[0].newInstance(null, null);
      tool = d.getDeclaredField("toolHash"); tool.setAccessible(true); diff = (String) tool.get(instance);
    }
    var installed = sha(); var hashes = new TreeMap<String, String>(); var raw = new TreeMap<String, String>();
    for (Path jar : jars) {
      String name = jar.getFileName().toString(); text(installed, name); installed.update((byte) 0);
      for (var e : entries(jar).entrySet()) {
        byte[] digest = sha().digest(e.getValue()); text(installed, e.getKey()); installed.update((byte) 0); installed.update(digest);
        hashes.put(name + "/" + e.getKey(), hex(digest));
      }
    }
    var snapshot = sha();
    try (var files = Files.walk(install)) {
      for (Path p : files.filter(Files::isRegularFile).sorted().toList()) {
        String name = install.relativize(p).toString(); byte[] digest = sha().digest(Files.readAllBytes(p)); raw.put(name, hex(digest));
        text(snapshot, "cli/" + name + "\0" + Files.isExecutable(p) + "\0"); snapshot.update(digest);
      }
    }
    return new Install(evidence, diff, hex(installed.digest()), hashes, raw, hex(snapshot.digest()));
  }
  static void changed(String kind, Map<String, String> a, Map<String, String> b) {
    var names = new TreeSet<>(a.keySet()); names.addAll(b.keySet()); int count = 0;
    for (String n : names) if (!Objects.equals(a.get(n), b.get(n))) { System.out.println(kind + "\t" + n + "\t" + a.get(n) + "\t" + b.get(n)); count++; }
    System.out.println(kind + "-count\t" + count);
  }
  public static void main(String[] args) throws Exception {
    Install a = read(Path.of(args[0])), b = read(Path.of(args[1]));
    System.out.println("evidence-tool-before\t" + a.evidence); System.out.println("evidence-tool-after\t" + b.evidence);
    System.out.println("diff-tool-before\t" + a.diff); System.out.println("diff-tool-after\t" + b.diff);
    System.out.println("installed-entries-before\t" + a.installed); System.out.println("installed-entries-after\t" + b.installed);
    System.out.println("cli-snapshot-before\t" + a.snapshot); System.out.println("cli-snapshot-after\t" + b.snapshot);
    changed("entry", a.entryHashes, b.entryHashes); changed("raw", a.rawHashes, b.rawHashes);
    if (a.evidence.equals(b.evidence) || !a.diff.equals(b.diff)) throw new AssertionError("unexpected tool hash movement");
    var counts = new TreeMap<String, Long>(); int files = 0;
    Pattern kind = Pattern.compile("\"kind\"\\s*:\\s*\"(monitor|static-write|shared-vs-copied)\"");
    try (var paths = Files.walk(Path.of(args[2]).resolve("tests/fixtures/expected/evidence"))) {
      for (Path p : paths.filter(Files::isRegularFile).sorted().toList()) {
        files++; Matcher m = kind.matcher(Files.readString(p)); while (m.find()) counts.merge(m.group(1), 1L, Long::sum);
      }
    }
    System.out.println("expected-files\t" + files); counts.forEach((k, v) -> System.out.println("expected-checks\t" + k + "\t" + v));
    System.out.println("PASS: witness tool moved; differential tool unchanged; no witness/differential executed");
  }
}
