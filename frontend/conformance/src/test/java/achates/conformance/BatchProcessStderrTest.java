package achates.conformance;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertTrue;

import java.io.IOException;
import java.io.InputStream;
import java.io.InterruptedIOException;
import java.nio.charset.StandardCharsets;
import java.util.List;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.Semaphore;
import java.util.concurrent.atomic.AtomicInteger;
import java.util.function.UnaryOperator;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.Timeout;

/**
 * The stderr of a child is complete in its result (M8-T8b, after M8-T8a). Each test fixes the order of the threads through
 * {@link BatchProcess.Seam}; none passes by a delay. {@code docs/notes/m8-t8b.md}.
 */
@Tag("fast")
@Timeout(60)
class BatchProcessStderrTest {
  private static final String CRASH = "{\"v\":\"achates-value/0.1\",\"fail\":\"crash\"}";
  private static final String MARKER = BatchProcess.STDERR_INCOMPLETE + "\n";

  /** A stderr that gives {@code late} and then never ends, as a pipe that a descendant of the exited child still holds. */
  private static final class Held extends InputStream {
    private final byte[] data = "late\n".getBytes(StandardCharsets.UTF_8);
    private final CountDownLatch released = new CountDownLatch(1);
    private int position;

    @Override
    public int read() throws IOException {
      byte[] one = new byte[1];
      return read(one, 0, 1) < 0 ? -1 : one[0] & 0xff;
    }

    @Override
    public int read(byte[] b, int off, int len) throws IOException {
      if (position < data.length) {
        b[off] = data[position++];
        return 1;
      }
      try {
        released.await();
      } catch (InterruptedException e) {
        throw new InterruptedIOException();
      }
      return -1;
    }

    void release() {
      released.countDown();
    }
  }

  private static BatchProcess.Result run(BatchProcess.Seam seam, String script, int rows) throws Exception {
    return BatchProcess.runWith(seam, List.of("bash", "-c", script), null, List.of("a", "b", "c").subList(0, rows), 500, 5000,
        BatchProcess.MAX_FAILURES, BatchProcess.ADDRESS_SPACE_KIB);
  }

  /**
   * The order that lost the text: the child has exited and been waited for before the drain reads its first byte. The
   * drain is held until the attempt has passed {@code p.waitFor()}; the old code had closed stderr by then (its destroy
   * ran before that wait returned), every time, whatever the load.
   */
  @Test
  void aDrainThatStartsAfterTheChildWasWaitedForStillGetsItsText() throws Exception {
    Semaphore waited = new Semaphore(0);
    BatchProcess.Seam seam = new BatchProcess.Seam(waited::acquireUninterruptibly, waited::release, stream -> stream,
        BatchProcess.DRAIN_DEADLINE_MILLIS);
    BatchProcess.Result r = run(seam, "echo oops >&2; exit 2", 3);
    assertEquals(List.of(CRASH, CRASH, CRASH), r.lines());
    assertEquals(3, r.crashes());
    assertEquals("oops\noops\noops\n", r.stderr());
  }

  /** A pipe that is held after the child exited: the deadline ends the wait, the text read stays, the marker says so. */
  @Test
  void aHeldPipeEndsAtTheDeadlineWithTheTextKeptAndTheMarker() throws Exception {
    Held held = new Held();
    try {
      BatchProcess.Seam seam = new BatchProcess.Seam(() -> {}, () -> {}, stream -> held, 1500);
      BatchProcess.Result r = run(seam, "exit 2", 1);
      assertEquals(List.of(CRASH), r.lines());
      assertEquals("late\n" + MARKER, r.stderr());
    } finally {
      held.release();
    }
  }

  /** The marker is the last line of the result, also when later attempts' text fills the 2,000 characters of the tail. */
  @Test
  void theMarkerOfAnEarlierAttemptStaysAtTheEndOfTheTail() throws Exception {
    Held held = new Held();
    try {
      AtomicInteger attempts = new AtomicInteger();
      UnaryOperator<InputStream> source = stream -> attempts.getAndIncrement() == 0 ? held : stream;
      BatchProcess.Seam seam = new BatchProcess.Seam(() -> {}, () -> {}, source, 800);
      BatchProcess.Result r = run(seam, "head -c 1500 /dev/zero | tr '\\0' x >&2; echo >&2; exit 2", 3);
      assertEquals(3, r.crashes());
      assertTrue(r.stderr().endsWith(MARKER), r.stderr());
      assertTrue(r.stderr().length() <= 2000, "tail length " + r.stderr().length());
      assertTrue(r.stderr().contains("xxxxxxxx"));
    } finally {
      held.release();
    }
  }

  /** A real descendant holds stderr after the child exits: the run ends and the text is there, whichever way the race went. */
  @Test
  void aRealDescendantHoldingTheStderrPipeLeavesTheTextAndEndsTheRun() throws Exception {
    BatchProcess.Seam seam = new BatchProcess.Seam(() -> {}, () -> {}, stream -> stream, 1000);
    BatchProcess.Result r = run(seam, "sleep 30 >/dev/null & echo $!; echo late >&2; exit 2", 2);
    try {
      assertEquals(2, r.lines().size());
      assertEquals(CRASH, r.lines().get(1));
      assertTrue(r.stderr().startsWith("late\n"), r.stderr());
      // The drain was blocked in read when the child exited (the marker) or read the JDK's buffer to end of file (none).
      assertTrue(r.stderr().equals("late\n") || r.stderr().equals("late\n" + MARKER), r.stderr());
      assertFalse(r.lines().get(0).isBlank());
    } finally {
      for (String line : r.lines()) {
        if (line.strip().matches("[0-9]+")) {
          ProcessHandle.of(Long.parseLong(line.strip())).ifPresent(ProcessHandle::destroyForcibly);
        }
      }
    }
  }
}
