package achates.conformance;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;

import java.util.ArrayList;
import java.util.List;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

@Tag("fast")
class BatchProcessTest {
  private static final String TIMEOUT = "{\"v\":\"achates-value/0.1\",\"timeout\":true}";
  private static final String CRASH = "{\"v\":\"achates-value/0.1\",\"fail\":\"crash\"}";

  /** A process that answers each line with the line, except {@code hang} (never answers) and {@code die} (exits). */
  private static List<String> script() {
    // GNU sleep's infinite wait has no natural completion: only the runner's timeout can end it (Ξ2).
    return List.of("bash", "-c", "while IFS= read -r l; do case \"$l\" in hang) exec sleep infinity;; die) exit 3;; esac; echo \"$l\"; done");
  }

  @Test
  void fourSeparatedFailuresStopAtTheFourthFailureAndLeaveSixRowsNotRun() throws Exception {
    for (String failure : List.of("die", "hang")) {
      List<String> input = new ArrayList<>();
      for (int row = 1; row <= 20; row++) {
        input.add(List.of(2, 5, 9, 14).contains(row) ? failure : "row-" + row);
      }
      BatchProcess.Result r = BatchProcess.run(script(), null, input, 100, 100);
      String line = failure.equals("die") ? CRASH : TIMEOUT;
      for (int row = 1; row <= 20; row++) {
        assertEquals(row > 14 ? BatchProcess.NOT_RUN
            : List.of(2, 5, 9, 14).contains(row) ? line : input.get(row - 1), r.lines().get(row - 1));
      }
      assertEquals(4, failure.equals("die") ? r.crashes() : r.timeouts());
      assertEquals(6, r.notRun());
      assertEquals(4, r.stoppedAfterFailures());
    }
  }

  @Test
  void everyLineGetsItsAnswerInOrder() throws Exception {
    List<String> in = List.of("a", "b", "c");
    BatchProcess.Result r = BatchProcess.run(script(), null, in, 500, 5000);
    assertEquals(in, r.lines());
    assertEquals(0, r.timeouts());
    assertEquals(0, r.crashes());
  }

  @Test
  void aRowWithNoAnswerInTimeIsATimeoutAndTheRestRunInAFreshProcess() throws Exception {
    BatchProcess.Result r = BatchProcess.run(script(), null, List.of("a", "hang", "b", "c"), 300, 5000);
    assertEquals(List.of("a", TIMEOUT, "b", "c"), r.lines());
    assertEquals(1, r.timeouts());
    assertEquals(0, r.crashes());
  }

  @Test
  void aProcessThatDiesOnARowGetsACrashForIt() throws Exception {
    BatchProcess.Result r = BatchProcess.run(script(), null, List.of("a", "die", "b"), 500, 5000);
    assertEquals(List.of("a", CRASH, "b"), r.lines());
    assertEquals(1, r.crashes());
    assertEquals(0, r.timeouts());
  }

  @Test
  void aBatchGivesUpAfterTheFailuresItAllows() throws Exception {
    List<String> in = new ArrayList<>();
    for (int i = 0; i < 40; i++) {
      in.add("hang");
    }
    long t0 = System.nanoTime();
    BatchProcess.Result r = BatchProcess.run(script(), null, in, 100, 100);
    assertEquals(40, r.lines().size());
    assertEquals(java.util.Collections.nCopies(4, TIMEOUT), r.lines().subList(0, 4));
    assertEquals(java.util.Collections.nCopies(36, BatchProcess.NOT_RUN), r.lines().subList(4, 40));
    assertEquals(4, r.timeouts());
    assertEquals(36, r.notRun());
    assertEquals(4, r.stoppedAfterFailures());
    // The capped run returns at every order; this remains a limit on that event (Ξ3).
    assertTrue((System.nanoTime() - t0) / 1_000_000 < 10_000, "it stopped restarting");
  }

  @Test
  void threeFailuresThenPassesRunEveryRow() throws Exception {
    for (String failure : List.of("die", "hang")) {
      List<String> input = List.of(failure, "a", failure, "b", failure, "c", "d");
      BatchProcess.Result r = BatchProcess.run(script(), null, input, 100, 100);
      String line = failure.equals("die") ? CRASH : TIMEOUT;
      assertEquals(List.of(line, "a", line, "b", line, "c", "d"), r.lines());
      assertEquals(3, r.crashes() + r.timeouts());
      assertEquals(0, r.notRun());
      assertEquals(0, r.stoppedAfterFailures());
    }
  }

  @Test
  void oneRowHasAnOutcomeAndNoUnrunSuffix() throws Exception {
    for (String input : List.of("answer", "die", "hang")) {
      BatchProcess.Result r = BatchProcess.run(script(), null, List.of(input), 100, 100);
      assertEquals(List.of(input.equals("die") ? CRASH : input.equals("hang") ? TIMEOUT : input), r.lines());
      assertEquals(0, r.notRun());
      assertEquals(0, r.stoppedAfterFailures());
    }
  }

  @Test
  void theUncappedRunContinuesAfterFourFailures() throws Exception {
    BatchProcess.Result r = BatchProcess.run(script(), null, List.of("die", "die", "die", "die", "answer"),
        100, 100, Integer.MAX_VALUE);
    assertEquals(List.of(CRASH, CRASH, CRASH, CRASH, "answer"), r.lines());
    assertEquals(4, r.crashes());
    assertEquals(0, r.notRun());
    assertEquals(0, r.stoppedAfterFailures());
  }

  @Test
  void theFourthFailureOnTheLastRowStillRecordsTheCapStop() throws Exception {
    BatchProcess.Result r = BatchProcess.run(script(), null, List.of("die", "die", "die", "die"), 100, 100);
    assertEquals(List.of(CRASH, CRASH, CRASH, CRASH), r.lines());
    assertEquals(4, r.crashes());
    assertEquals(0, r.notRun());
    assertEquals(4, r.stoppedAfterFailures());
  }

  @Test
  void aProcessThatNeverStartsAnswersNothingAndEveryRowIsACrash() throws Exception {
    BatchProcess.Result r = BatchProcess.run(List.of("bash", "-c", "echo oops >&2; exit 2"), null, List.of("a", "b", "c"), 500, 5000);
    assertEquals(List.of(CRASH, CRASH, CRASH), r.lines());
    assertEquals(3, r.crashes());
    assertTrue(r.stderr().contains("oops"));
  }

  @Test
  void aLargeBatchDoesNotDeadlockThePipes() throws Exception {
    List<String> in = new ArrayList<>();
    for (int i = 0; i < 50_000; i++) {
      in.add("{\"v\":\"achates-value/0.1\",\"args\":[" + i + "]}");
    }
    BatchProcess.Result r = BatchProcess.run(List.of("cat"), null, in, 2000, 10_000);
    assertEquals(in, r.lines());
  }

  /** The default limit is the one the process sees, and a process over a limit dies and the batch goes on in a fresh one. */
  @Test
  void theProcessRunsUnderTheAddressSpaceLimit() throws Exception {
    BatchProcess.Result r = BatchProcess.run(List.of("sh", "-c", "ulimit -v"), null, List.of("a"), 500, 5000);
    assertEquals(0, r.timeouts());
    assertEquals(List.of(String.valueOf(BatchProcess.ADDRESS_SPACE_KIB)), r.lines());
    assertEquals(4L * 1024 * 1024, BatchProcess.ADDRESS_SPACE_KIB);
  }

  /** `tail -n 1 /dev/zero` buffers a line that never ends: an allocation without bound, which the limit stops at once. */
  @Test
  void anAllocationOverTheLimitIsACrashRowNotAKill() throws Exception {
    List<String> cmd = List.of("bash", "-c", "while IFS= read -r l; do case \"$l\" in alloc) exec tail -n 1 /dev/zero;; esac; echo \"$l\"; done");
    BatchProcess.Result r = BatchProcess.run(cmd, null, List.of("a", "alloc", "b"), 5000, 5000, 3, 256 * 1024);
    assertEquals(List.of("a", CRASH, "b"), r.lines());
    assertEquals(1, r.crashes());
    assertEquals(0, r.timeouts());
  }

  @Test
  void aProcessWithNoLimitSeesNone() throws Exception {
    BatchProcess.Result r = BatchProcess.run(List.of("sh", "-c", "ulimit -v"), null, List.of("a"), 500, 5000, 3,
        BatchProcess.NO_ADDRESS_SPACE_LIMIT);
    assertEquals(List.of("unlimited"), r.lines());
  }

  /**
   * The JVM of the ground truth has the heap {@link Harness#JVM_MAX_HEAP} whatever the default would be (here a machine of
   * 128 GiB, where a quarter is 32 GiB), and no address-space limit.
   */
  @Test
  void theGroundTruthJvmHasItsOwnHeapWhateverTheDefaultIs() throws Exception {
    String java = System.getProperty("java.home") + "/bin/java";
    String sh = "\"$@\" 2>&1 | grep -m 1 MaxHeapSize";   // the flag line, or nothing when the JVM dies at start
    List<String> cmd = List.of("sh", "-c", sh, "sh", java, "-XX:MaxRAM=128g", Harness.JVM_MAX_HEAP, "-XX:+UseSerialGC",
        "-XX:+PrintFlagsFinal", "-version");
    BatchProcess.Result r = BatchProcess.run(cmd, null, List.of("a"), 5000, 5000, 3, BatchProcess.NO_ADDRESS_SPACE_LIMIT);
    assertEquals(0, r.crashes(), r.stderr());
    assertTrue(r.lines().get(0).contains("536870912"), r.lines().get(0));
  }
}
