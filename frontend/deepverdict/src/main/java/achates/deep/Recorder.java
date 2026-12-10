package achates.deep;

import java.io.IOException;
import java.io.UncheckedIOException;
import java.io.Writer;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.StandardOpenOption;
import java.util.Optional;
import org.junit.platform.engine.TestExecutionResult;
import org.junit.platform.launcher.TestExecutionListener;
import org.junit.platform.launcher.TestIdentifier;
import org.junit.platform.launcher.TestPlan;

/**
 * R2 of M5-T8-f1's second redesign, as the architect's stand-in (docs/notes/m5-t8-f1-round3.md). One file per execution of the plan Gradle's worker runs:
 * "plan started", then one line per event (registered, started, skipped, finished: event TAB kind TAB status TAB unique id),
 * then "plan finished". A plan whose launcher was not called by Gradle's worker (a test's own launcher) is not transcribed.
 * After a write fails, nothing more is written, so the file has no end. No name, reason or throwable is read.
 */
public final class Recorder implements TestExecutionListener {
    private static final String WORKER = "org.gradle.api.internal.tasks.testing.junitplatform.";
    private final Object lock = new Object();
    private Writer out;
    private boolean broken;

    @Override public void testPlanExecutionStarted(TestPlan plan) {
        String dir = System.getenv("ACHATES_DEEP_RECORD");
        String caller = caller();
        if (dir == null || !caller.startsWith(WORKER)) return;
        try {
            Files.createDirectories(Path.of(dir));
            Path f = Path.of(dir, ProcessHandle.current().pid() + "-" + System.nanoTime() + ".tsv");
            synchronized (lock) {
                out = Files.newBufferedWriter(f, StandardCharsets.UTF_8, StandardOpenOption.CREATE_NEW, StandardOpenOption.WRITE);
            }
        } catch (IOException e) { throw new UncheckedIOException(e); }
        write("plan\tstarted\t" + ProcessHandle.current().pid() + "\t"
                + ProcessHandle.current().info().startInstant().orElseThrow() + "\t" + caller + "\n");
    }
    @Override public void dynamicTestRegistered(TestIdentifier id) { event("registered", id, "-"); }
    @Override public void executionStarted(TestIdentifier id) { event("started", id, "-"); }
    @Override public void executionSkipped(TestIdentifier id, String reason) { event("skipped", id, "SKIPPED"); }
    @Override public void executionFinished(TestIdentifier id, TestExecutionResult r) { event("finished", id, r.getStatus().name()); }
    @Override public void testPlanExecutionFinished(TestPlan plan) {
        write("plan\tfinished\n");
        synchronized (lock) {
            try { if (out != null) out.close(); } catch (IOException e) { throw new UncheckedIOException(e); }
            out = null;
        }
    }
    private void event(String event, TestIdentifier id, String status) {
        String kind = id.isTest() && id.isContainer() ? "CONTAINER_AND_TEST" : id.isTest() ? "TEST" : "CONTAINER";
        write(event + "\t" + kind + "\t" + status + "\t" + id.getUniqueId() + "\n");
    }
    private void write(String s) {
        synchronized (lock) {
            if (out == null || broken) return;
            try { out.write(s); out.flush(); }
            catch (IOException | RuntimeException e) { broken = true; throw e instanceof IOException x ? new UncheckedIOException(x) : (RuntimeException) e; }
        }
    }
    /** The first frame above this call outside the platform, the JDK and this class: the code that called the launcher. */
    private static String caller() {
        Optional<String> c = StackWalker.getInstance().walk(s -> s.map(StackWalker.StackFrame::getClassName)
                .filter(n -> !(n.startsWith("org.junit.platform.") || n.startsWith("java.") || n.startsWith("jdk.")
                        || n.startsWith("sun.") || n.equals(Recorder.class.getName())))
                .findFirst());
        return c.orElse("-");
    }
}
