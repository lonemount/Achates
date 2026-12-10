// Reviewer step 0 of M5-mutdeep-f2, round 5: a helper of probes5.sh, not a fixture. It runs javac in this JVM as RunCatalog's plant runs it
// (mutation/RunCatalog.java, `plant`: --release 21, -encoding UTF-8, -Xlint:all, -Werror, the install's other jars on the class path), with the
// class files to memory through the file manager (round 5's form, MC7 (f)), after all but `free` file descriptors of this process are taken
// (a stand-in for a machine that cannot open a file: EMFILE here; ENFILE, ENOMEM or EIO give javac the same path). It prints what javac
// returned, each diagnostic (kind, code, place, message) and what round 5's rule for javac gives: "does not compile" only when javac returns
// false, at least one ERROR or WARNING is at a position (line 1 or more) in a source of the tree, and no ERROR is at no position except
// -Werror's own (compiler.err.warnings.and.werror); anything else, an exception included, a harness error.
//
//   java -cp <this class> Javac5 <class path> <source tree> <free>      (free < 0: take no descriptor)
import java.io.ByteArrayOutputStream;
import java.io.FileInputStream;
import java.io.IOException;
import java.io.OutputStream;
import java.net.URI;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.TreeMap;
import javax.tools.Diagnostic;
import javax.tools.DiagnosticCollector;
import javax.tools.FileObject;
import javax.tools.ForwardingJavaFileManager;
import javax.tools.JavaCompiler;
import javax.tools.JavaFileManager;
import javax.tools.JavaFileObject;
import javax.tools.SimpleJavaFileObject;
import javax.tools.StandardJavaFileManager;
import javax.tools.ToolProvider;

public class Javac5 {
  public static void main(String[] a) throws Exception {
    String cp = a[0];
    Path src = Path.of(a[1]).toAbsolutePath().normalize();
    int free = Integer.parseInt(a[2]);
    List<Path> sources;
    try (var s = Files.walk(src)) {
      sources = s.filter(p -> p.toString().endsWith(".java")).sorted().toList();
    }
    JavaCompiler javac = ToolProvider.getSystemJavaCompiler();
    DiagnosticCollector<JavaFileObject> diags = new DiagnosticCollector<>();
    StandardJavaFileManager std = javac.getStandardFileManager(diags, null, StandardCharsets.UTF_8);
    Map<String, ByteArrayOutputStream> classes = new TreeMap<>();
    JavaFileManager fm = new ForwardingJavaFileManager<>(std) {
      @Override public JavaFileObject getJavaFileForOutput(Location l, String name, JavaFileObject.Kind k, FileObject sibling) {
        return new SimpleJavaFileObject(URI.create("mem:///" + name.replace('.', '/') + k.extension), k) {
          @Override public OutputStream openOutputStream() {
            return classes.computeIfAbsent(name, n -> new ByteArrayOutputStream());
          }
        };
      }
    };
    Iterable<? extends JavaFileObject> units = std.getJavaFileObjectsFromPaths(sources);
    List<String> options = List.of("--release", "21", "-encoding", "UTF-8", "-Xlint:all", "-Werror", "-cp", cp);
    List<FileInputStream> held = new ArrayList<>();
    if (free >= 0) {
      try {
        while (true) held.add(new FileInputStream("/dev/null"));
      } catch (IOException full) {
        // every descriptor is taken
      }
      for (int i = 0; i < free && !held.isEmpty(); i++) held.remove(held.size() - 1).close();
    }
    boolean ok;
    String thrown = "";
    try {
      ok = javac.getTask(null, fm, diags, options, null, units).call();
    } catch (Throwable t) {
      ok = false;
      thrown = t.getClass().getName();
    }
    for (FileInputStream f : held) f.close();
    boolean positioned = false;
    boolean stray = false;
    StringBuilder shown = new StringBuilder();
    int n = 0;
    for (Diagnostic<? extends JavaFileObject> d : diags.getDiagnostics()) {
      Path file = d.getSource() == null ? null : Path.of(d.getSource().toUri()).normalize();
      boolean at = file != null && file.startsWith(src) && d.getLineNumber() >= 1;
      if (at && (d.getKind() == Diagnostic.Kind.ERROR || d.getKind() == Diagnostic.Kind.WARNING || d.getKind() == Diagnostic.Kind.MANDATORY_WARNING)) positioned = true;
      if (d.getKind() == Diagnostic.Kind.ERROR && !at && !"compiler.err.warnings.and.werror".equals(d.getCode())) stray = true;
      if (n++ < 2) {
        String where = at ? src.relativize(file) + ":" + d.getLineNumber() : "no position";
        String message = d.getMessage(Locale.ROOT).replace('\n', ' ').replaceAll("\\s+", " ").replaceAll("/\\S*/", "");
        shown.append(" [").append(d.getKind()).append(' ').append(d.getCode()).append(' ').append(where).append(": ").append(message).append(']');
      }
    }
    String verdict = !thrown.isEmpty() ? "harness error (javac threw " + thrown + ")"
        : ok ? "compiles (" + classes.size() + " class files, in memory)"
        : positioned && !stray ? "DOES NOT COMPILE" : "harness error";
    System.out.println("free " + free + ": javac returned " + ok + ", " + diags.getDiagnostics().size() + " diagnostic(s); round 5's rule: " + verdict + ";" + shown);
  }
}
