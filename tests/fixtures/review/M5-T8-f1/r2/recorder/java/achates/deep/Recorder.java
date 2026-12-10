package achates.deep;

import java.io.IOException;
import java.io.UncheckedIOException;
import java.io.Writer;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.StandardOpenOption;
import org.junit.platform.engine.TestExecutionResult;
import org.junit.platform.launcher.TestExecutionListener;
import org.junit.platform.launcher.TestIdentifier;
import org.junit.platform.launcher.TestPlan;

/**
 * R2 as the reviewer reads it (step 0, round 2): for every executionSkipped and executionFinished, one line
 * "kind TAB status TAB unique id", flushed as written, in the directory the system property achates.deep.record names.
 * It reads no name, reason or throwable. One file per plan this JVM executes (the text does not say which plans).
 */
public final class Recorder implements TestExecutionListener {
    private final Object lock = new Object();
    private Writer out;

    @Override public void testPlanExecutionStarted(TestPlan plan) {
        String dir = System.getProperty("achates.deep.record");
        if (dir == null) return;
        try {
            Files.createDirectories(Path.of(dir));
            Path f = Path.of(dir, ProcessHandle.current().pid() + "-" + System.nanoTime() + ".tsv");
            synchronized (lock) {
                out = Files.newBufferedWriter(f, StandardCharsets.UTF_8, StandardOpenOption.CREATE_NEW, StandardOpenOption.WRITE);
            }
        } catch (IOException e) { throw new UncheckedIOException(e); }
    }
    @Override public void executionSkipped(TestIdentifier id, String reason) { line(id, "SKIPPED"); }
    @Override public void executionFinished(TestIdentifier id, TestExecutionResult r) { line(id, r.getStatus().name()); }
    @Override public void testPlanExecutionFinished(TestPlan plan) {
        synchronized (lock) {
            try { if (out != null) out.close(); } catch (IOException e) { throw new UncheckedIOException(e); }
            out = null;
        }
    }
    private void line(TestIdentifier id, String status) {
        String s = (id.isTest() ? "TEST" : "CONTAINER") + "\t" + status + "\t" + id.getUniqueId() + "\n";
        synchronized (lock) {
            if (out == null) return;
            try { out.write(s); out.flush(); } catch (IOException e) { throw new UncheckedIOException(e); }
        }
    }
}
