import java.io.*;
import java.net.URI;
import java.nio.charset.StandardCharsets;
import java.nio.file.*;
import java.security.MessageDigest;
import java.util.*;
import java.util.stream.*;
import java.util.zip.*;
import javax.tools.*;

/**
 * Probe for the nineteenth note: does RunCatalog's in-memory route (plant() + compileMemory, copied with the option list made a
 * parameter) reproduce the installed jar's class entries byte for byte, per component, under each option list?
 * args: <checkout> <install lib dir> <component>... ; option lists are fixed below and printed.
 */
public class Rebuild {
  static final List<String> TYPED = List.of("--release", "21", "-encoding", "UTF-8", "-Xlint:all", "-Werror", "-proc:none");

  public static void main(String[] a) throws Exception {
    Path checkout = Path.of(a[0]);
    Path lib = Path.of(a[1]);
    Map<String, List<String>> lists = new LinkedHashMap<>();
    lists.put("typed", TYPED);
    List<String> g = new ArrayList<>(TYPED); g.add("-g");
    lists.put("typed+-g", g);
    // Gradle 8.10's JavaCompilerArgumentsBuilder for this build (release, encoding, -g, -proc:none, -XDuseUnsharedTable=true; user args).
    lists.put("gradle", List.of("--release", "21", "-encoding", "UTF-8", "-g", "-proc:none", "-XDuseUnsharedTable=true", "-Xlint:all", "-Werror"));
    List<String> p = new ArrayList<>(g); p.add("-parameters");
    lists.put("typed+-g+-parameters", p);
    for (int i = 2; i < a.length; i++) {
      String component = a[i];
      Path src = checkout.resolve("frontend/" + component + "/src/main/java");
      if (!Files.isDirectory(src)) { System.out.println(component + "\tno module"); continue; }
      List<Path> all;
      try (Stream<Path> s = Files.list(lib)) { all = s.filter(x -> x.toString().endsWith(".jar")).sorted().toList(); }
      List<Path> mine = all.stream().filter(x -> x.getFileName().toString().matches(java.util.regex.Pattern.quote(component) + "-[0-9][^/]*\\.jar")).toList();
      Path own = mine.get(0);
      Map<String, byte[]> cp = new LinkedHashMap<>();
      for (Path j : all) if (!j.equals(own) && !j.getFileName().toString().startsWith("kotlin-")) jarEntries(Files.readAllBytes(j)).forEach(cp::putIfAbsent);
      Map<String, byte[]> installed = new TreeMap<>();
      jarEntries(Files.readAllBytes(own)).forEach((n, b) -> { if (n.endsWith(".class")) installed.put(n, b); });
      Map<String, byte[]> sources = new TreeMap<>();
      try (Stream<Path> s = Files.walk(src)) {
        for (Path f : s.filter(x -> x.toString().endsWith(".java")).sorted().toList()) sources.put(src.relativize(f).toString(), Files.readAllBytes(f));
      }
      for (var e : lists.entrySet()) {
        long t0 = System.nanoTime();
        var c = compile(sources, cp, e.getValue());
        double secs = (System.nanoTime() - t0) / 1e9;
        int same = 0, differ = 0, onlyInstalled = 0, onlyRebuilt = 0;
        String first = "";
        for (String n : installed.keySet()) {
          byte[] r = c.get(n);
          if (r == null) { onlyInstalled++; if (first.isEmpty()) first = "only installed " + n; }
          else if (Arrays.equals(r, installed.get(n))) same++;
          else { differ++; if (first.isEmpty()) first = "differs " + n; }
        }
        for (String n : c.keySet()) if (!installed.containsKey(n)) { onlyRebuilt++; if (first.isEmpty()) first = "only rebuilt " + n; }
        System.out.printf("%s\t%s\tinstalled %d\tsame %d\tdiffer %d\tonly-installed %d\tonly-rebuilt %d\t%.1fs\t%s%n",
            component, e.getKey(), installed.size(), same, differ, onlyInstalled, onlyRebuilt, secs, first);
      }
    }
  }

  static Map<String, byte[]> jarEntries(byte[] bytes) throws IOException {
    Map<String, byte[]> entries = new LinkedHashMap<>();
    try (var zip = new ZipInputStream(new ByteArrayInputStream(bytes))) {
      for (ZipEntry entry; (entry = zip.getNextEntry()) != null;) if (!entry.isDirectory()) entries.putIfAbsent(entry.getName(), zip.readAllBytes());
    }
    return entries;
  }

  static final class MemoryFile extends SimpleJavaFileObject {
    final String path; final byte[] bytes;
    MemoryFile(String path, Kind kind, byte[] bytes) { super(URI.create("memory:///" + path), kind); this.path = path; this.bytes = bytes; }
    @Override public InputStream openInputStream() { return new ByteArrayInputStream(bytes); }
    @Override public CharSequence getCharContent(boolean ignoreEncodingErrors) { return new String(bytes, StandardCharsets.UTF_8); }
  }

  // RunCatalog.compileMemory at 8fa6052d, the option list a parameter.
  static Map<String, byte[]> compile(Map<String, byte[]> sources, Map<String, byte[]> classPath, List<String> options) throws IOException {
    JavaCompiler javac = ToolProvider.getSystemJavaCompiler();
    DiagnosticCollector<JavaFileObject> diags = new DiagnosticCollector<>();
    Map<String, ByteArrayOutputStream> outputs = new TreeMap<>();
    try (StandardJavaFileManager standard = javac.getStandardFileManager(diags, null, StandardCharsets.UTF_8)) {
      standard.setLocation(StandardLocation.CLASS_PATH, List.of());
      standard.setLocation(StandardLocation.SOURCE_PATH, List.of());
      standard.setLocation(StandardLocation.ANNOTATION_PROCESSOR_PATH, List.of());
      var inputs = new TreeMap<String, MemoryFile>();
      classPath.forEach((name, bytes) -> { if (name.endsWith(".class") && !name.startsWith("META-INF/")) inputs.put(name, new MemoryFile(name, JavaFileObject.Kind.CLASS, bytes)); });
      JavaFileManager fm = new ForwardingJavaFileManager<StandardJavaFileManager>(standard) {
        @Override public Iterable<JavaFileObject> list(Location location, String pkg, Set<JavaFileObject.Kind> kinds, boolean recurse) throws IOException {
          if (location != StandardLocation.CLASS_PATH) return super.list(location, pkg, kinds, recurse);
          if (!kinds.contains(JavaFileObject.Kind.CLASS)) return List.of();
          String prefix = pkg.isEmpty() ? "" : pkg.replace('.', '/') + "/";
          return inputs.values().stream().filter(f -> f.path.startsWith(prefix) && (recurse || f.path.indexOf('/', prefix.length()) < 0)).map(f -> (JavaFileObject) f).toList();
        }
        @Override public String inferBinaryName(Location location, JavaFileObject file) {
          return file instanceof MemoryFile m ? m.path.substring(0, m.path.length() - m.getKind().extension.length()).replace('/', '.') : super.inferBinaryName(location, file);
        }
        @Override public JavaFileObject getJavaFileForInput(Location location, String name, JavaFileObject.Kind kind) throws IOException {
          return location == StandardLocation.CLASS_PATH ? inputs.get(name.replace('.', '/') + kind.extension) : super.getJavaFileForInput(location, name, kind);
        }
        @Override public FileObject getFileForInput(Location location, String pkg, String name) throws IOException {
          if (location == StandardLocation.CLASS_PATH) {
            String path = (pkg.isEmpty() ? "" : pkg.replace('.', '/') + "/") + name;
            byte[] bytes = classPath.get(path);
            return bytes == null ? null : new MemoryFile(path, JavaFileObject.Kind.OTHER, bytes);
          }
          return super.getFileForInput(location, pkg, name);
        }
        @Override public JavaFileObject getJavaFileForOutput(Location location, String name, JavaFileObject.Kind kind, FileObject sibling) throws IOException {
          if (location != StandardLocation.CLASS_OUTPUT || kind != JavaFileObject.Kind.CLASS) throw new IOException("unexpected javac output " + location + " " + name);
          String path = name.replace('.', '/') + kind.extension;
          return new SimpleJavaFileObject(URI.create("memory:///" + path), kind) {
            @Override public OutputStream openOutputStream() {
              ByteArrayOutputStream bytes = new ByteArrayOutputStream();
              if (outputs.putIfAbsent(path, bytes) != null) throw new IllegalStateException("duplicate javac output " + path);
              return bytes;
            }
          };
        }
        @Override public FileObject getFileForOutput(Location location, String pkg, String name, FileObject sibling) throws IOException {
          throw new IOException("unexpected javac resource output " + location + " " + name);
        }
      };
      var units = sources.entrySet().stream().map(e -> new MemoryFile(e.getKey(), JavaFileObject.Kind.SOURCE, e.getValue())).toList();
      boolean ok = javac.getTask(null, fm, diags, options, null, units).call();
      if (!ok) throw new IOException("does not compile: " + diags.getDiagnostics());
      Map<String, byte[]> classes = new TreeMap<>();
      outputs.forEach((path, bytes) -> classes.put(path, bytes.toByteArray()));
      return classes;
    }
  }
}
