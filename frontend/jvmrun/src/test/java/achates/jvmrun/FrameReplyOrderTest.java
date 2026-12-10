package achates.jvmrun;

import static org.junit.jupiter.api.Assertions.*;

import achates.launch.FramePlants;
import achates.value.EvidenceFrames;
import java.lang.reflect.InvocationTargetException;
import java.time.Duration;
import java.util.List;
import java.util.Optional;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.ExecutionException;
import java.util.concurrent.Executors;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicBoolean;
import java.util.concurrent.atomic.AtomicInteger;
import java.util.stream.Stream;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.Arguments;
import org.junit.jupiter.params.provider.MethodSource;

/**
 * M8-T8d: the failure a request meets is decided by what the worker did, not by whether the write of the request or the
 * reader thread got there first. {@link FrameReplyTest} meets the two orders by chance (the reader wins alone, the write
 * can win at a busy host); here {@link Worker.Seam} fixes each order, so that a run does not depend on timing.
 *
 * <p>The plant answers request 1 with a valid frame and then a second frame with the same serial, and ends. The reader
 * thread is held where it has read the stale frame and not yet recorded the failure. Request 2 then either lets the
 * reader finish before it writes ({@code READER_FIRST}) or writes to the dead worker while the reader is held
 * ({@code WRITE_FIRST}, a write that meets the closed pipe).
 */
@Tag("fast")
class FrameReplyOrderTest {
  enum Order { READER_FIRST, WRITE_FIRST }

  /** The reader's text for both plants: serial 1 again where 2 was expected. */
  private static final String STALE = "the worker JVM: frame serial 1, expected 2 (stale or unsolicited reply)";

  static Stream<Arguments> staleAndDuplicate() {
    return Stream.of("stale", "duplicate").flatMap(mode -> Stream.of("exit", "kill").map(end -> Arguments.of(mode, end)));
  }

  @ParameterizedTest
  @MethodSource("staleAndDuplicate")
  void theSecondRequestMeetsTheReadersFailureWhicheverThreadIsFirst(String mode, String end) throws Exception {
    String readerFirst = secondRequestMessage(mode, end, Order.READER_FIRST);
    String writeFirst = secondRequestMessage(mode, end, Order.WRITE_FIRST);
    assertEquals(STALE, readerFirst.split("; diagnostics: ")[0]);
    assertEquals(STALE, writeFirst.split("; diagnostics: ")[0]);
  }

  /** A write that fails for a reason of its own, with the worker alive and the reader running, ends the worker and the request. */
  @Test
  void aRequestTooLargeToWriteEndsTheWorkerAndSaysSo() throws Exception {
    var request = Worker.class.getDeclaredMethod("request", String.class, long.class);
    request.setAccessible(true);
    try (var worker = new Worker(List.of())) {
      assertEquals(Optional.of("ok"), request.invoke(worker, "prepare\tjava.lang.Math#abs(I)I\t-", 60_000L));
      var error = assertTimeoutPreemptively(Duration.ofSeconds(60), () ->
          assertThrows(InvocationTargetException.class, () -> request.invoke(worker, "x".repeat(EvidenceFrames.MAX_PAYLOAD + 1), 10_000L)));
      assertInstanceOf(JvmRunException.class, error.getCause());
      assertEquals("the worker JVM is gone (frame length over bound)", error.getCause().getMessage());
      assertFalse(worker.alive());
    }
  }

  /** A timeout stops the peer but does not close this end until the reader has classified bytes already in the socket. */
  @Test
  void aMalformedReplyAlreadyAtTheTimeoutRemainsTheProtocolFailure() throws Exception {
    var request = Worker.class.getDeclaredMethod("request", String.class, long.class);
    request.setAccessible(true);
    var readerFailing = new CountDownLatch(1);
    var releaseReader = new CountDownLatch(1);
    var timedOut = new CountDownLatch(1);
    try (var worker = new Worker(List.of(), List.of("-cp", System.getProperty("java.class.path"),
        FramePlants.class.getName(), "header", "kill"));
        var executor = Executors.newSingleThreadExecutor()) {
      worker.seam = new Worker.Seam(
          () -> {},
          () -> await(readerFailing),
          () -> {},
          () -> {
            readerFailing.countDown();
            await(releaseReader);
          },
          timedOut::countDown);
      var call = executor.submit(() -> request.invoke(worker, "prepare\trequest", 1L));
      await(readerFailing);
      await(timedOut);
      releaseReader.countDown();
      var error = assertThrows(ExecutionException.class, () -> call.get(60, TimeUnit.SECONDS));
      assertInstanceOf(InvocationTargetException.class, error.getCause());
      var failure = ((InvocationTargetException) error.getCause()).getCause();
      assertInstanceOf(JvmRunException.class, failure);
      assertEquals("the worker JVM: invalid frame header; diagnostics: ", failure.getMessage());
      assertFalse(worker.alive());
    }
  }

  private static String secondRequestMessage(String mode, String end, Order order) throws Exception {
    var request = Worker.class.getDeclaredMethod("request", String.class, long.class);
    request.setAccessible(true);
    var processField = Worker.class.getDeclaredField("process");
    processField.setAccessible(true);
    var readerField = Worker.class.getDeclaredField("reader");
    readerField.setAccessible(true);
    try (var worker = new Worker(List.of(), List.of("-cp", System.getProperty("java.class.path"), FramePlants.class.getName(), mode, end))) {
      var held = new CountDownLatch(1);
      var released = new CountDownLatch(1);
      var writes = new AtomicInteger();
      var writeFailed = new AtomicBoolean();
      worker.seam = new Worker.Seam(
          () -> {
            if (writes.incrementAndGet() != 2) return;
            await(held);
            try {
              switch (order) {
                case READER_FIRST -> {
                  released.countDown();
                  ((Thread) readerField.get(worker)).join();
                }
                // The plant is gone, so its end of the socket is closed: the write fails, the reader is still held.
                case WRITE_FIRST -> ((Process) processField.get(worker)).waitFor();
              }
            } catch (IllegalAccessException | InterruptedException e) {
              throw new AssertionError(e);
            }
          },
          () -> {},
          () -> {
            writeFailed.set(true);
            released.countDown();
          },
          () -> {
            held.countDown();
            await(released);
          },
          () -> {});
      // The reader is held before it records the stale frame, so request 1 has its answer whichever way the order goes.
      assertEquals(Optional.of("ok"), request.invoke(worker, "prepare\trequest", 10_000L));
      var error = assertThrows(InvocationTargetException.class, () -> request.invoke(worker, "call\trequest", 10_000L));
      assertInstanceOf(JvmRunException.class, error.getCause());
      String message = error.getCause().getMessage();
      assertTrue(message.matches("(?s).*(frame|serial|header|bound|newline).*"), message);
      assertEquals(order == Order.WRITE_FIRST, writeFailed.get(), "the order that was driven: " + order);
      assertFalse(worker.alive());
      return message;
    }
  }

  private static void await(CountDownLatch latch) {
    try {
      if (!latch.await(60, TimeUnit.SECONDS)) throw new AssertionError("the forced order did not come about");
    } catch (InterruptedException e) {
      throw new AssertionError(e);
    }
  }
}
