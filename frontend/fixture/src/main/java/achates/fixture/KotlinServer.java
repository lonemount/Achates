package achates.fixture;

import achates.verify.EvidenceJvm;
import java.io.DataInputStream;
import java.io.DataOutputStream;
import java.io.IOException;
import java.lang.management.ManagementFactory;
import java.net.URL;
import java.net.URLClassLoader;
import java.nio.charset.StandardCharsets;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.LinkedHashSet;
import java.util.List;

/** Private, persistent compiler transport. A failed server stays failed: no retry can turn a crash into a verdict. */
final class KotlinServer implements AutoCloseable {
  static final int MAGIC = 0x41434b31;
  static final int MAX_TEXT_BYTES = 64 << 20;
  // C1-codecache's R5c measured 58,764 KiB of code with this size (44.8%).
  static final String CODE_CACHE = "128m";
  static final String HEAP = "1g";
  record Reply(String code, String text) {}

  private final Process process;
  private final DataInputStream input;
  private final DataOutputStream output;
  private boolean failed;

  private KotlinServer(Process process) {
    this.process = process;
    input = new DataInputStream(process.getInputStream());
    output = new DataOutputStream(process.getOutputStream());
  }

  static KotlinServer start() {
    try {
      return start(command());
    } catch (Compilers.CompileFailure e) {
      throw e;
    } catch (RuntimeException e) {
      throw new Compilers.CompileFailure("cannot start Kotlin compile server: invalid launcher configuration", e);
    }
  }

  // Also used by isolated failure-plant tests. The production caller always uses command().
  static KotlinServer start(List<String> command) {
    ProcessBuilder builder = EvidenceJvm.process(command);
    builder.redirectError(ProcessBuilder.Redirect.INHERIT);
    try {
      KotlinServer server = new KotlinServer(builder.start());
      try {
        Runtime.getRuntime().addShutdownHook(new Thread(server::close, "achates-kotlinc-stop"));
      } catch (RuntimeException | Error e) {
        server.close();
        throw e;
      }
      return server;
    } catch (IOException e) {
      throw new Compilers.CompileFailure("cannot start Kotlin compile server", e);
    }
  }

  static List<String> command() {
    List<String> args = new ArrayList<>(List.of(
        "-XX:TieredStopAtLevel=1", "-XX:ReservedCodeCacheSize=" + CODE_CACHE,
        "-XX:+UseSerialGC", "-XX:-UsePerfData", "-Xmx" + HEAP));
    for (String arg : ManagementFactory.getRuntimeMXBean().getInputArguments()) {
      if (arg.matches("-Xlog:class\\+load=info:file=.+%p.*:uptime,level,tags:filecount=0")) args.add(arg);
    }
    args.addAll(List.of("-cp", classPath(), "achates.fixture.KotlinCompileServer"));
    return EvidenceJvm.command(Path.of(System.getProperty("java.home")), args);
  }

  private static String classPath() {
    // Installed CLI: java.class.path. Gradle workers: their application URL loader,
    // since java.class.path there names only gradle-worker.jar. No compiler class is loaded.
    LinkedHashSet<String> candidates = new LinkedHashSet<>();
    for (String p : System.getProperty("java.class.path").split(java.io.File.pathSeparator)) {
      candidates.add(Path.of(p).toAbsolutePath().toString());
    }
    for (ClassLoader loader = KotlinServer.class.getClassLoader(); loader != null; loader = loader.getParent()) {
      if (loader instanceof URLClassLoader urls) {
        for (URL url : urls.getURLs()) {
          try {
            candidates.add(Path.of(url.toURI()).toAbsolutePath().toString());
          } catch (java.net.URISyntaxException e) {
            throw new IllegalStateException("cannot locate compile server class path", e);
          }
        }
      }
    }
    LinkedHashSet<String> paths = new LinkedHashSet<>();
    try {
      paths.add(Path.of(Compilers.class.getProtectionDomain().getCodeSource().getLocation().toURI()).toString());
    } catch (java.net.URISyntaxException e) {
      throw new IllegalStateException("cannot locate compile server", e);
    }
    for (String candidate : candidates) {
      String name = Path.of(candidate).getFileName().toString();
      if (name.endsWith(".jar") && (name.startsWith("kotlin-")
          || name.startsWith("kotlinx-coroutines-core-jvm-") || name.startsWith("annotations-"))) {
        paths.add(candidate);
      }
    }
    return String.join(java.io.File.pathSeparator, paths);
  }

  Reply compile(List<String> args) {
    if (failed) throw new Compilers.CompileFailure("Kotlin compile server already failed", null);
    try {
      output.writeInt(MAGIC);
      output.writeInt(args.size());
      for (String arg : args) output.writeUTF(arg);
      output.flush();
      if (input.readInt() != MAGIC) throw new IOException("bad reply header");
      String code = input.readUTF();
      if (!List.of("OK", "COMPILATION_ERROR", "INTERNAL_ERROR", "SCRIPT_EXECUTION_ERROR", "OOM_ERROR").contains(code)) {
        throw new IOException("bad compiler exit code: " + code);
      }
      int size = input.readInt();
      if (size < 0 || size > MAX_TEXT_BYTES) throw new IOException("bad reply size: " + size);
      byte[] bytes = input.readNBytes(size);
      if (bytes.length != size) throw new IOException("truncated reply");
      String text = StandardCharsets.UTF_8.newDecoder().decode(java.nio.ByteBuffer.wrap(bytes)).toString();
      if (code.equals("INTERNAL_ERROR") || code.equals("OOM_ERROR")) throw new IOException("kotlinc " + code + ": " + text);
      return new Reply(code, text);
    } catch (IOException e) {
      failed = true;
      close();
      throw new Compilers.CompileFailure("Kotlin compile server failed", e);
    }
  }

  @Override public void close() {
    // Do not acquire the compile lock: shutdown must also end an in-flight compile.
    process.destroyForcibly();
    try { output.close(); } catch (IOException ignored) { /* process is already stopped */ }
    try { input.close(); } catch (IOException ignored) { /* process is already stopped */ }
  }
}
