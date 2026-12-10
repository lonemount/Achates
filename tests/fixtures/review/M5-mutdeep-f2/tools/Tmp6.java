// Reviewer step 0 of M5-mutdeep-f2, round 6: a helper of probes6.sh, not a fixture.
// Probe (round 6, table T): runs the in-process compilers that a run's commands run (kotlinc's K2JVMCompiler, ECJ's BatchCompiler,
// javac through javax.tools) the way achates.fixture.Compilers calls them, then prints what java.io.tmpdir and user.home hold.
import java.io.*;
import java.nio.file.*;
import java.util.*;
import java.util.stream.*;
public class Tmp6 {
  public static void main(String[] a) throws Exception {
    Path out = Path.of(a[0]);
    Path kt = out.resolve("K.kt"); Files.writeString(kt, "package k\nfun f(x: Int): Int = x + 1\n");
    Path jv = out.resolve("J.java"); Files.writeString(jv, "package j; public class J { public static int f(int x) { return x + 1; } }\n");
    Files.createDirectories(out.resolve("k")); Files.createDirectories(out.resolve("e")); Files.createDirectories(out.resolve("j"));
    String stdlib = a[1];
    var buf = new ByteArrayOutputStream();
    var code = new org.jetbrains.kotlin.cli.jvm.K2JVMCompiler().exec(new PrintStream(buf, true), new String[] {"-jvm-target", "21", "-no-stdlib", "-no-reflect", "-nowarn", "-module-name", "fixture", "-cp", stdlib, "-d", out.resolve("k").toString(), kt.toString()});
    System.out.println("kotlinc: " + code + " " + buf.toString().strip().replace('\n', ' '));
    var o = new StringWriter(); var e = new StringWriter();
    boolean ok = org.eclipse.jdt.core.compiler.batch.BatchCompiler.compile(new String[] {"--release", "21", "-g", "-proc:none", "-encoding", "UTF-8", "-nowarn", "-Xemacs", "-d", out.resolve("e").toString(), jv.toString()}, new PrintWriter(o), new PrintWriter(e), null);
    System.out.println("ecj: " + ok + " " + (o + " " + e).strip().replace('\n', ' '));
    int r = javax.tools.ToolProvider.getSystemJavaCompiler().run(null, null, null, "--release", "21", "-g", "-proc:none", "-encoding", "UTF-8", "-d", out.resolve("j").toString(), jv.toString());
    System.out.println("javac: " + r);
    for (String p : List.of("java.io.tmpdir", "user.home")) {
      Path d = Path.of(System.getProperty(p));
      try (Stream<Path> s = Files.walk(d)) {
        System.out.println(p + " = " + d + ": " + s.filter(x -> !x.equals(d)).map(x -> d.relativize(x).toString()).sorted().collect(Collectors.joining(" ")));
      }
    }
  }
}
