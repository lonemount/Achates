package achates.jvmrun;

import static org.junit.jupiter.api.Assertions.*;

import achates.verify.MemoCache;
import java.io.File;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.TimeUnit;
import javax.tools.ToolProvider;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.ValueSource;

/** P1: the actual heap-checked worker, held while its pipe fills, then killed after the outcome's tab. */
@Tag("gate")
@Tag("solo")
class CutCallTest {
  @ParameterizedTest
  @ValueSource(strings = {"after-tab", "inside-outcome", "control", "held-control"})
  void aKillAfterTheOutcomeCannotHideTheFindingOrCreateAReplay(String mode) throws Exception {
    Path tmp = Files.createTempDirectory(Path.of(System.getProperty("achates.launch.scratch")), "cut-call-");
      Path dir = Files.createDirectories(tmp.resolve(mode));
      Path ready = dir.resolve("ready");
      Path go = dir.resolve("go");
      Path classes = Files.createDirectories(dir.resolve("classes"));
      Path source = Files.writeString(dir.resolve("K.java"), """
          package p;
          public class K {
            public static int[] big(int[] a, int n, int k, int ms) throws Exception {
              java.nio.file.Files.writeString(java.nio.file.Path.of("%s"), "ready");
              while (!java.nio.file.Files.exists(java.nio.file.Path.of("%s"))) Thread.onSpinWait();
              a[0] = 7;
              int[] result = new int[n];
              result[0] = k;
              return result;
            }
          }
          """.formatted(ready, go));
      assertEquals(0, ToolProvider.getSystemJavaCompiler().run(null, null, null, "--release", "21", "-d", classes.toString(), source.toString()));
      // The socket's buffer exceeds the former 64-KiB pipe. A large reply blocks on either transport.
      int n = 1_000_000;
      Path log = dir.resolve("call.log");
      Process parent = start(classes, dir.resolve("store"), n, log);
      boolean stopped = false;
      try {
        await(() -> Files.exists(ready), "method entered", parent);
        ProcessHandle worker = parent.descendants().filter(p -> p.info().commandLine().orElse("").contains("achates.jvmrun.WorkerMain"))
            .findFirst().orElseThrow();
        if (!mode.equals("control")) {
          signal(parent.pid(), "STOP");
          stopped = true;
        }
        Files.writeString(go, "go");
        if (stopped) {
          await(() -> {
            try {
              try (var tasks = Files.list(Path.of("/proc", Long.toString(worker.pid()), "task"))) {
                for (Path task : tasks.toList()) {
                  String wait = Files.readString(task.resolve("wchan"));
                  if (wait.contains("pipe_write") || wait.contains("sock_alloc_send") || wait.contains("unix_stream_send")) return true;
                }
                return false;
              }
            } catch (java.io.IOException e) { return false; }
          }, "worker blocked writing the full evidence channel", parent);
          if (!mode.equals("held-control")) signal(worker.pid(), "KILL");
          signal(parent.pid(), "CONT");
          stopped = false;
        }
        assertTrue(parent.waitFor(60, TimeUnit.SECONDS), "runner finished");
        assertEquals(0, parent.exitValue(), Files.readString(log));
        String output = Files.readString(log);
        long storedAfterCut = resultFiles(dir.resolve("store"));
        // Same class bytes, inputs and store: the cut cannot give a cached pass on the next run.
        Path replay = dir.resolve("replay.log");
        Process second = start(classes, dir.resolve("store"), n, replay);
        assertTrue(second.waitFor(60, TimeUnit.SECONDS));
        assertEquals(0, second.exitValue(), Files.readString(replay));
        String replayed = Files.readString(replay);
        assertAll(mode,
            () -> assertTrue(mode.contains("control") ? output.contains("RESULT cached=false violations=1 workers=1")
                : output.contains("ERROR "), output),
            () -> { if (mode.equals("after-tab")) assertTrue(output.contains("cut line"), output); },
            () -> { if (!mode.contains("control")) assertEquals(0, storedAfterCut, output); },
            () -> assertTrue(replayed.contains("violations=1"), replayed),
            () -> assertTrue(replayed.contains(mode.contains("control") ? "cached=true" : "cached=false"), replayed),
            () -> assertTrue(replayed.contains(mode.contains("control") ? "workers=0" : "workers=1"), replayed));
      } finally {
        if (stopped) signal(parent.pid(), "CONT");
        parent.descendants().forEach(ProcessHandle::destroyForcibly);
        parent.destroyForcibly();
      }
  }

  static long resultFiles(Path store) throws Exception {
    if (!Files.exists(store)) return 0;
    try (var files = Files.walk(store)) { return files.filter(Files::isRegularFile).count(); }
  }

  private static Process start(Path classes, Path store, int n, Path log) throws Exception {
    List<String> cp = new ArrayList<>();
    for (Class<?> c : List.of(Call.class, JvmRunner.class, achates.value.ValueCodec.class, MemoCache.class)) {
      cp.add(Path.of(c.getProtectionDomain().getCodeSource().getLocation().toURI()).toString());
    }
    var pb = new ProcessBuilder(Path.of(System.getProperty("java.home"), "bin/java").toString(),
        "-Xmx512m", "-XX:TieredStopAtLevel=1", "-XX:+UseSerialGC", "-cp", String.join(File.pathSeparator, cp),
        Call.class.getName(), classes.toString(), store.toString(), Integer.toString(n))
        .redirectErrorStream(true).redirectOutput(log.toFile());
    pb.environment().put("ACHATES_CACHE", log.getParent().resolve("image-store").toString());
    return pb.start();
  }

  private static void signal(long pid, String signal) throws Exception {
    assertEquals(0, new ProcessBuilder("/bin/kill", "-" + signal, Long.toString(pid)).start().waitFor());
  }

  private static void await(java.util.function.BooleanSupplier ready, String what, Process parent) throws Exception {
    long end = System.nanoTime() + TimeUnit.SECONDS.toNanos(30);
    while (!ready.getAsBoolean()) {
      if (!parent.isAlive() || System.nanoTime() > end) fail("waiting for " + what);
      Thread.sleep(10);
    }
  }

  public static final class Call {
    public static void main(String[] args) throws Exception {
      try (var runner = new JvmRunner(new MemoCache(Path.of(args[1])))) {
        try {
          var result = runner.run(List.of(Path.of(args[0])), "p.K#big([IIII)[I", List.of(),
              List.of("{\"v\":\"achates-value/0.1\",\"args\":[[0]," + args[2] + ",10,0]}"), 60_000, true);
          System.out.println("RESULT cached=" + result.cached() + " violations=" + result.violationCount()
              + " workers=" + runner.workersStarted() + " length=" + result.lines().getFirst().length());
        } catch (JvmRunException e) {
          System.out.println("ERROR " + e.getMessage());
        }
      }
    }
  }
}
