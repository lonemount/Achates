import java.nio.file.Path;
import java.nio.file.Files;
import java.time.Instant;
import java.util.concurrent.atomic.AtomicInteger;
import java.util.concurrent.atomic.AtomicReference;

/** Diagnostic lifecycle workload: each JVM creates and removes only its own perf file. */
public class PerfExitReproduction {
    public static void main(String[] args) throws Exception {
        Path root = Path.of(args[0]).toAbsolutePath();
        AtomicInteger completed = new AtomicInteger();
        AtomicReference<Process> live = new AtomicReference<>();
        AtomicReference<Throwable> failure = new AtomicReference<>();
        Thread lifecycles = new Thread(() -> {
            try (var records = Files.newBufferedWriter(Path.of(args[1]))) {
                while (!Thread.currentThread().isInterrupted()) {
                    Process child = new ProcessBuilder(Path.of(System.getProperty("java.home"), "bin/java").toString(), "-version")
                            .redirectOutput(ProcessBuilder.Redirect.DISCARD).redirectError(ProcessBuilder.Redirect.DISCARD).start();
                    live.set(child);
                    records.write("start\t" + child.pid() + "\t" + Instant.now() + "\n"); records.flush();
                    int exit = child.waitFor();
                    records.write("end\t" + child.pid() + "\t" + exit + "\t" + Instant.now() + "\n"); records.flush();
                    live.set(null);
                    if (exit != 0) throw new IllegalStateException("lifecycle JVM exit " + exit);
                    completed.incrementAndGet();
                }
            } catch (InterruptedException expected) {
                Thread.currentThread().interrupt();
            } catch (Throwable problem) {
                failure.set(problem);
            } finally {
                Process child = live.getAndSet(null);
                if (child != null) {
                    child.destroyForcibly();
                    try { child.waitFor(); } catch (InterruptedException ignored) { Thread.currentThread().interrupt(); }
                }
            }
        }, "perf-file-lifecycles");
        int exit;
        lifecycles.start();
        try {
            exit = new ProcessBuilder("./gradlew", "-q", "-Pachates.t0=true", ":frontend:cli:test", "--rerun", "--tests",
                    "achates.cli.MutateCommandTest.selfTestUsesTheSameRunnerAsTheGate")
                    .directory(root.toFile()).inheritIO().start().waitFor();
        } finally {
            lifecycles.interrupt();
            lifecycles.join();
        }
        System.out.println("lifecycle JVMs completed=" + completed.get() + " test exit=" + exit);
        if (failure.get() != null) throw new IllegalStateException("lifecycle workload failed", failure.get());
        System.exit(exit);
    }
}
