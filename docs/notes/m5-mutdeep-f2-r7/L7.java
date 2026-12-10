// Architect's probe P18 of M5-mutdeep-f2, round 7 (decision "M5-mutdeep-f2, round 7's form", table C): the rows that run in table L's launch.
// probes7.sh copies this file into a private directory D and launches it as MutateCommand launches RunCatalog (row C1):
//   cd D && env -i PATH=/usr/local/bin:/usr/bin:/bin LANG=<the CLI's> LC_*=<the CLI's> <java.home>/bin/java --class-path D/cp D/L7.java <checkout>
// From inside that JVM it starts the rows that RunCatalog starts in table L's environment (C2, C3, and C13's git and JVM) and runs javac as `plant`
// and the self-test do (C12, C13). Each command's environment is cleared and given exactly its row's variables. Exit 0 only when every row gives
// the exit its row expects.
import java.io.*;
import java.lang.management.ManagementFactory;
import java.net.URI;
import java.nio.charset.StandardCharsets;
import java.nio.file.*;
import java.util.*;
import javax.tools.*;

public class L7 {
  static int bad = 0;
  static final Map<String, String> TABLE_L = new TreeMap<>();

  static void row(String id, String what, boolean ok) {
    System.out.println(id + " " + (ok ? "ok  " : "BAD ") + what);
    if (!ok) bad++;
  }

  record Result(int exit, String out) {}

  /** As RunCatalog's one function will: the environment cleared, then exactly {@code env}; the two streams merged. */
  static Result run(Path cwd, Map<String, String> env, String... cmd) throws Exception {
    ProcessBuilder pb = new ProcessBuilder(cmd).directory(cwd.toFile()).redirectErrorStream(true);
    pb.environment().clear();
    pb.environment().putAll(env);
    Process p = pb.start();
    byte[] out = p.getInputStream().readAllBytes();
    int exit = p.waitFor();
    System.out.println("   $ (cd " + cwd + " && env -i " + String.join(" ", env.keySet()) + " " + String.join(" ", cmd) + ") -> exit " + exit);
    return new Result(exit, new String(out, StandardCharsets.UTF_8));
  }

  public static void main(String[] a) throws Exception {
    Path checkout = Path.of(a[0]);
    Path d = Path.of(System.getProperty("user.dir"));
    // C1: the launch's own facts (table L).
    System.getenv().forEach((k, v) -> { if (k.equals("PATH") || k.equals("LANG") || k.startsWith("LC_")) TABLE_L.put(k, v); });
    List<String> names = new ArrayList<>(new TreeSet<>(System.getenv().keySet()));
    List<String> input = ManagementFactory.getRuntimeMXBean().getInputArguments();
    System.out.println("C1 java.class.path=" + System.getProperty("java.class.path") + " user.dir=" + d + " environment=" + names + " input=" + input
        + " java.home=" + System.getProperty("java.home"));
    row("C1", "the launch is table L's", System.getProperty("java.class.path").equals(d.resolve("cp").toString()) && names.equals(new ArrayList<>(TABLE_L.keySet()))
        && TABLE_L.get("PATH").equals("/usr/local/bin:/usr/bin:/bin") && input.equals(List.of("--add-modules=ALL-DEFAULT")));

    // C2 and C3: phase A's git, in the checkout, in table L's environment (the JDK finds a bare `git` on the launch's PATH).
    Result ls = run(checkout, TABLE_L, "git", "ls-files", "-z", "-co", "--exclude-standard");
    long paths = ls.out().chars().filter(c -> c == 0).count();
    row("C2", "git ls-files: " + paths + " paths", ls.exit() == 0 && paths > 1000);
    Result head = run(checkout, TABLE_L, "git", "rev-parse", "--short", "HEAD");
    row("C3", "git rev-parse --short HEAD: " + head.out().strip(), head.exit() == 0 && head.out().strip().matches("[0-9a-f]{7,40}"));

    // C12: plant's javac, in this JVM: sources from memory, class files to memory, --release 21 (the runtime image only).
    JavaCompiler javac = ToolProvider.getSystemJavaCompiler();
    List<String> opts = List.of("--release", "21", "-encoding", "UTF-8", "-Xlint:all", "-Werror");
    for (boolean good : List.of(true, false)) {
      String text = good ? "package p; public final class A { public static int f(int x) { return x + 1; } }"
          : "package p; public final class A { public static int f(int x) { return y + 1; } }";
      JavaFileObject src = new SimpleJavaFileObject(URI.create("mem:///p/A.java"), JavaFileObject.Kind.SOURCE) {
        @Override public CharSequence getCharContent(boolean ignore) { return text; }
      };
      Map<String, ByteArrayOutputStream> classes = new TreeMap<>();
      DiagnosticCollector<JavaFileObject> diags = new DiagnosticCollector<>();
      JavaFileManager fm = new ForwardingJavaFileManager<>(javac.getStandardFileManager(diags, null, StandardCharsets.UTF_8)) {
        @Override public JavaFileObject getJavaFileForOutput(Location l, String name, JavaFileObject.Kind k, FileObject sibling) {
          return new SimpleJavaFileObject(URI.create("mem:///" + name.replace('.', '/') + k.extension), k) {
            @Override public OutputStream openOutputStream() { return classes.computeIfAbsent(name, n -> new ByteArrayOutputStream()); }
          };
        }
      };
      boolean ok = javac.getTask(null, fm, diags, opts, null, List.of(src)).call();
      List<String> codes = diags.getDiagnostics().stream().map(x -> x.getKind() + ":" + x.getCode() + "@" + x.getLineNumber()).toList();
      System.out.println("   javac getTask " + opts + " on " + (good ? "a source that compiles" : "a source with an unknown name") + " -> " + ok + " " + codes
          + " classes in memory " + classes.keySet());
      row("C12", "plant's javac, " + (good ? "compiles" : "refuses at a position"),
          good ? ok && codes.isEmpty() && classes.containsKey("p.A") : !ok && codes.equals(List.of("ERROR:compiler.err.cant.resolve.location@1")));
    }

    // C13: the self-test's commands: its git in a directory of its own, its javac by `run`, and f6's launcher check.
    Path t = Files.createTempDirectory("achates-r7-selftest-");
    Map<String, String> gitEnv = new TreeMap<>(TABLE_L);
    gitEnv.put("GIT_CONFIG_NOSYSTEM", "1");
    gitEnv.put("GIT_CONFIG_GLOBAL", "/dev/null");
    Result init = run(t, gitEnv, "git", "init", "-q", "--template=");
    Files.writeString(t.resolve("STATUS.md"), "**Milestone:** M5\n");
    Result add = run(t, gitEnv, "git", "add", "--", "STATUS.md");
    Result commit = run(t, gitEnv, "git", "-c", "user.name=Key self-test", "-c", "user.email=key@example.invalid", "-c", "commit.gpgsign=false", "commit", "-qm", "key inputs");
    row("C13", "the self-test's git init, add, commit", init.exit() == 0 && add.exit() == 0 && commit.exit() == 0);
    Files.writeString(t.resolve("S.java"), "class S {}\n");
    int jr = javac.run(null, null, null, "--release", "21", "-d", t.resolve("out").toString(), t.resolve("S.java").toString());
    System.out.println("   javac run --release 21 -d " + t.resolve("out") + " " + t.resolve("S.java") + " -> " + jr);
    row("C13", "the self-test's javac", jr == 0 && Files.isRegularFile(t.resolve("out/S.class")));
    Path nonempty = Files.createDirectory(t.resolve("nonempty"));
    Files.writeString(nonempty.resolve("entry"), "x");
    Result lc = run(checkout, TABLE_L, Path.of(System.getProperty("java.home"), "bin/java").toString(), "--class-path", nonempty.toString(),
        checkout.resolve("mutation/RunCatalog.java").toString(), "--self-test");
    row("C13", "f6's launcher check: another class path stops with exit 2", lc.exit() == 2 && lc.out().contains("launcher class path must name one empty directory"));
    System.exit(bad == 0 ? 0 : 1);
  }
}
