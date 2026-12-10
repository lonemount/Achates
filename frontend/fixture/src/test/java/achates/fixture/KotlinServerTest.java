package achates.fixture;

import static org.junit.jupiter.api.Assertions.*;
import java.io.DataInputStream;
import java.io.DataOutputStream;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.TimeUnit;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;

/** Broken servers are tool failures across the public compile/memo path. */
@Tag("fast")
@Tag("solo")
class KotlinServerTest {
  @TempDir Path tmp;

  private List<String> fake(String mode) throws Exception {
    var args = new ArrayList<>(KotlinServer.command());
    int cp = args.indexOf("-cp") + 1;
    args.set(cp, args.get(cp) + java.io.File.pathSeparator
        + Path.of(Fake.class.getProtectionDomain().getCodeSource().getLocation().toURI())
        + java.io.File.pathSeparator
        + Path.of(achates.verify.EvidenceJvm.class.getProtectionDomain().getCodeSource().getLocation().toURI()));
    args.set(args.size() - 1, Fake.class.getName());
    args.add(mode);
    return args;
  }

  private void checkFailure(String mode) throws Exception {
    Path source = Files.writeString(tmp.resolve("A.kt"), "fun f(): Int = 1\n");
    var field = Compilers.class.getDeclaredField("server");
    field.setAccessible(true);
    Object previous = field.get(null);
    try (KotlinServer broken = mode.equals("killed") ? KotlinServer.start() : KotlinServer.start(fake(mode))) {
      field.set(null, broken);
      Thread killer = null;
      if (mode.equals("killed")) {
        var processField = KotlinServer.class.getDeclaredField("process");
        processField.setAccessible(true);
        Process process = (Process) processField.get(broken);
        killer = new Thread(() -> {
          try { Thread.sleep(200); } catch (InterruptedException e) { throw new IllegalStateException(e); }
          process.destroyForcibly();
        });
        killer.start();
      }
      var failure = assertThrows(Compilers.CompileFailure.class,
          () -> Compilers.compile("kotlinc", source, Files.createDirectories(tmp.resolve("direct"))));
      if (killer != null) killer.join();
      assertTrue(failure.getMessage().contains("server failed"));
      assertThrows(Compilers.CompileFailure.class, () -> SourceSet.compile("kotlinc", List.of(source),
          Files.createDirectories(tmp.resolve("out")), tmp.resolve("cache")));
      assertFalse(new CompileCache(tmp.resolve("cache")).restore(CompileCache.key("kotlinc", source),
          Files.createDirectories(tmp.resolve("restore"))));
      // A failed transport cannot quietly restart and return a kept value.
      assertThrows(Compilers.CompileFailure.class, () -> Compilers.compile("kotlinc", source, tmp.resolve("direct")));
    } finally {
      field.set(null, previous);
    }
  }

  @Test void killedMidRequestIsAToolFailureAndNotMemoized() throws Exception { checkFailure("killed"); }
  @Test void malformedReplyIsAToolFailureAndNotMemoized() throws Exception { checkFailure("bad"); }
  @Test void internalErrorIsAToolFailureAndNotMemoized() throws Exception { checkFailure("internal"); }
  @Test void outOfMemoryExitIsAToolFailureAndNotMemoized() throws Exception { checkFailure("oom"); }

  @Test void checkedLauncherAndFixedEnvironmentReachTheCompilerChild() throws Exception {
    var command = KotlinServer.command();
    assertEquals(Path.of(System.getProperty("java.home")).toRealPath().resolve("bin/java").toString(), command.getFirst());
    try (var server = KotlinServer.start(fake("environment"))) {
      var reply = server.compile(List.of());
      assertEquals("OK", reply.code());
      assertEquals("{LANG=C.UTF-8, TZ=UTC}", reply.text());
    }
  }

  @Test void refusedStartIsAnExceptionFromCompile() throws Exception {
    var field = Compilers.class.getDeclaredField("server");
    field.setAccessible(true);
    Object previous = field.get(null);
    String home = System.getProperty("java.home");
    try {
      KotlinServer.command();
      Class.forName("java.lang.ProcessImpl");
      field.set(null, null);
      System.setProperty("java.home", tmp.resolve("absent-jdk").toString());
      Path source = Files.writeString(tmp.resolve("A.kt"), "fun f(): Int = 1\n");
      var failure = assertThrows(Compilers.CompileFailure.class, () -> Compilers.compile("kotlinc", source, tmp));
      assertTrue(failure.getMessage().contains("cannot start"), failure.toString());
    } finally {
      System.setProperty("java.home", home);
      field.set(null, previous);
    }
  }

  @Test void parentSigkillEndsServerDuringCompileWithinOneSecond() throws Exception {
    var parent = new ProcessBuilder(fake("parent")).redirectError(ProcessBuilder.Redirect.INHERIT).start();
    try {
      var lines = new java.io.BufferedReader(new java.io.InputStreamReader(parent.getInputStream()));
      long pid = Long.parseLong(lines.readLine());
      // The child has sent the request, and is blocked in the reply read.
      assertEquals("sent", lines.readLine());
      var server = ProcessHandle.of(pid).orElseThrow();
      long end = System.nanoTime() + TimeUnit.SECONDS.toNanos(1);
      parent.destroyForcibly();
      assertTrue(parent.waitFor(1, TimeUnit.SECONDS));
      while (server.isAlive() && System.nanoTime() < end) Thread.sleep(10);
      // Linux can retain an orphan's zombie until its adoptive parent reaps it.
      boolean zombie = Files.exists(Path.of("/proc", "" + pid, "stat"))
          && Files.readString(Path.of("/proc", "" + pid, "stat")).matches(".*\\) Z .*\\n?");
      assertTrue(!server.isAlive() || zombie, "compile server survived parent SIGKILL");
    } finally { parent.destroyForcibly(); }
  }

  public static class Fake {
    public static void main(String[] args) throws Exception {
      if (args[0].equals("parent")) {
        var server = new ProcessBuilder(KotlinServer.command()).redirectError(ProcessBuilder.Redirect.INHERIT).start();
        System.out.println(server.pid());
        var out = new DataOutputStream(server.getOutputStream());
        out.writeInt(KotlinServer.MAGIC);
        Path dir = Files.createTempDirectory("achates-kill-compile-");
        Path source = Files.writeString(dir.resolve("A.kt"), "fun f(): Int = 1\n");
        List<String> request = new ArrayList<>(Compilers.flags("kotlinc"));
        request.addAll(List.of("-cp", Compilers.kotlinStdlib().toString(), "-d", dir.toString(), source.toString()));
        out.writeInt(request.size());
        for (String arg : request) out.writeUTF(arg);
        out.flush();
        System.out.println("sent");
        System.out.flush();
        Thread.sleep(60000);
        return;
      }
      var in = new DataInputStream(System.in);
      in.readInt();
      int n = in.readInt();
      for (int i = 0; i < n; i++) in.readUTF();
      var out = new DataOutputStream(System.out);
      out.writeInt(args[0].equals("bad") ? 0 : KotlinServer.MAGIC);
      if (args[0].equals("internal") || args[0].equals("oom")) {
        out.writeUTF(args[0].equals("internal") ? "INTERNAL_ERROR" : "OOM_ERROR");
        out.writeInt(0);
      } else if (args[0].equals("environment")) {
        byte[] text = new java.util.TreeMap<>(System.getenv()).toString().getBytes(java.nio.charset.StandardCharsets.UTF_8);
        out.writeUTF("OK");
        out.writeInt(text.length);
        out.write(text);
      }
      out.flush();
    }
  }
}
