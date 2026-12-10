package achates.jvmrun;

import static org.junit.jupiter.api.Assertions.assertNotEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;

import java.nio.file.Files;
import java.nio.file.Path;
import java.util.List;
import java.util.concurrent.TimeUnit;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;

@Tag("fast")
@Tag("solo")
class AttachTest {
  @Test
  void anotherProcessCannotAttachToTheRunningWorker(@TempDir Path tmp) throws Exception {
    try (Worker worker = new Worker(List.of())) {
      // Preparation waits for the worker, rather than timing the attach against JVM startup.
      worker.prepare("java.lang.Math#abs(I)I", "-");
      var field = Worker.class.getDeclaredField("process");
      field.setAccessible(true);
      Process evidence = (Process) field.get(worker);
      Path log = tmp.resolve("jcmd.log");
      var pb = new ProcessBuilder(Path.of(System.getProperty("java.home"), "bin/jcmd").toString(),
          Long.toString(evidence.pid()), "VM.version").redirectErrorStream(true).redirectOutput(log.toFile());
      pb.environment().clear();
      pb.environment().putAll(java.util.Map.of("LANG", "C.UTF-8", "TZ", "UTC"));
      Process attach = pb.start();
      boolean ended = attach.waitFor(15, TimeUnit.SECONDS);
      if (!ended) attach.destroyForcibly();
      assertTrue(ended, "jcmd did not finish");
      String output = Files.readString(log);
      assertNotEquals(0, attach.exitValue(), output);
      assertTrue(output.contains("The VM does not support the attach mechanism"), output);
    }
  }
}
