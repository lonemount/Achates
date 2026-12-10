package achates.fixture;

import java.io.ByteArrayOutputStream;
import java.io.DataInputStream;
import java.io.DataOutputStream;
import java.io.EOFException;
import java.io.PrintStream;
import java.nio.charset.StandardCharsets;
import java.util.concurrent.Executors;

/** The only product JVM that loads K2JVMCompiler. Pipe EOF ends it even during a compile. */
public final class KotlinCompileServer {
  private KotlinCompileServer() {}

  public static void main(String[] ignored) throws Exception {
    var input = new DataInputStream(System.in);
    var output = new DataOutputStream(System.out);
    var compiler = Executors.newSingleThreadExecutor(r ->
        new Thread(null, r, "achates-kotlinc", Compilers.COMPILE_STACK_BYTES));
    Runtime.getRuntime().addShutdownHook(new Thread(compiler::shutdownNow, "achates-kotlinc-shutdown"));
    try {
      while (true) {
        int header;
        try { header = input.readInt(); } catch (EOFException end) { System.exit(0); return; }
        if (header != KotlinServer.MAGIC) throw new IllegalStateException("bad compile request header");
        int count = input.readInt();
        if (count < 1 || count > 64) throw new IllegalStateException("bad compile argument count");
        String[] args = new String[count];
        for (int i = 0; i < count; i++) args[i] = input.readUTF();
        compiler.execute(() -> {
          // Executor tasks must never swallow an Error or turn it into a compile problem.
          try {
            var buf = new ByteArrayOutputStream();
            org.jetbrains.kotlin.cli.common.ExitCode code;
            try (var messages = new PrintStream(buf, true, StandardCharsets.UTF_8)) {
              code = new org.jetbrains.kotlin.cli.jvm.K2JVMCompiler().exec(messages, args);
            }
            byte[] bytes = buf.toByteArray();
            if (bytes.length > KotlinServer.MAX_TEXT_BYTES) throw new IllegalStateException("compiler reply too large");
            output.writeInt(KotlinServer.MAGIC);
            output.writeUTF(code.name());
            output.writeInt(bytes.length);
            output.write(bytes);
            output.flush();
            if (code == org.jetbrains.kotlin.cli.common.ExitCode.INTERNAL_ERROR
                || code == org.jetbrains.kotlin.cli.common.ExitCode.OOM_ERROR) System.exit(2);
          } catch (Throwable failure) {
            try { failure.printStackTrace(System.err); } finally { System.exit(2); }
          }
        });
      }
    } finally {
      // A partial request is a transport failure, and cannot leave the executor alive.
      System.exit(2);
    }
  }
}
