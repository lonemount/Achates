package achates.jvmrun;

import achates.verify.EvidenceJvm;
import achates.verify.EvidenceChannel;
import achates.value.EvidenceFrames;

import java.io.File;
import java.io.IOException;
import java.net.URISyntaxException;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Optional;
import java.util.Set;
import java.util.concurrent.BlockingQueue;
import java.util.concurrent.LinkedBlockingQueue;
import java.util.concurrent.TimeUnit;

/**
 * The parent's end of one worker JVM ({@link WorkerMain}). A worker serves one classpath, in one class loader, and is
 * used by one thread at a time. A stuck call cannot be stopped inside the JVM, so {@link #kill()} ends the process and
 * the owner starts another (D13).
 */
final class Worker implements AutoCloseable {
  /** Loading and initializing a class is not a call: it gets this much time, not the per-call timeout. */
  static final long PREPARE_TIMEOUT_MS = 60_000;

  private static final String END = new String("<end of worker output>");

  private final Process process;
  private final EvidenceChannel channel;
  private final EvidenceFrames frames;
  private volatile long serial;
  private volatile IOException protocolFailure;
  private final long startupMillis;
  private final Thread reader;
  private boolean firstRequest = true;
  private final BlockingQueue<String> lines = new LinkedBlockingQueue<>();
  private final Set<String> prepared = new HashSet<>();
  private boolean killed;
  private String shape;

  /**
   * Test seam (M8-T8d): the places where the requesting thread and the reader thread meet, so that a test can force
   * either order. {@code beforeWrite} and {@code afterWrite} bracket a successful request write, {@code writeFailed}
   * runs right after a write failed, {@code readerFailing} runs on the reader thread before it records a protocol
   * failure, and {@code timedOut} runs on the requesting thread after its bounded wait expires.
   */
  record Seam(Runnable beforeWrite, Runnable afterWrite, Runnable writeFailed, Runnable readerFailing, Runnable timedOut) {
    static final Seam NONE = new Seam(() -> {}, () -> {}, () -> {}, () -> {}, () -> {});
  }

  volatile Seam seam = Seam.NONE;

  Worker(List<Path> classpath) throws JvmRunException {
    this(classpath, workerCommand(classpath));
  }

  private static List<String> workerCommand(List<Path> classpath) throws JvmRunException {
    var command = new ArrayList<String>();
    // Fixed flags: the outcome of a call must not depend on the machine's size. C1 only: short warm-up, same semantics.
    command.addAll(List.of("-Xmx512m", "-Xss1m", "-XX:+UseSerialGC", "-XX:TieredStopAtLevel=1", "-Xshare:off", "-XX:+DisableAttachMechanism"));
    command.addAll(List.of("-cp", ownClasspath(), WorkerMain.class.getName()));
    command.add(String.join(File.pathSeparator, classpath.stream().map(p -> p.toAbsolutePath().toString()).toList()));
    return command;
  }

  /** Package-local test seam: a stand-in child uses the same checked executable and environment construction. */
  Worker(List<Path> classpath, List<String> command) throws JvmRunException {
    long startedAt = System.nanoTime();
    Process started = null;
    EvidenceChannel opened = null;
    try {
      opened = new EvidenceChannel();
      started = EvidenceJvm.process(EvidenceJvm.command(Path.of(System.getProperty("java.home")), command)).start();
      channel = opened;
      process = started;
      frames = channel.connect(process, PREPARE_TIMEOUT_MS);
      startupMillis = TimeUnit.NANOSECONDS.toMillis(System.nanoTime() - startedAt);
    } catch (IOException | InterruptedException e) {
      if (started != null) started.destroyForcibly();
      if (opened != null) try { opened.close(); } catch (IOException ignored) {}
      if (e instanceof InterruptedException) Thread.currentThread().interrupt();
      throw new JvmRunException("cannot start the worker JVM: " + e.getMessage(), e);
    }
    reader = new Thread(this::pump, "jvm-run-reader");
    reader.setDaemon(true);
    reader.start();
  }

  private void pump() {
    try {
      for (long expected = 1; ; expected++) {
        var frame = frames.read(expected);
        if (frame == null) break;
        if (frame.serial() != serial) throw new IOException("unsolicited frame serial " + frame.serial());
        lines.add(frame.payload());
      }
    } catch (IOException e) {
      seam.readerFailing().run();
      protocolFailure = e;
    } finally {
      lines.add(END);
    }
  }

  /** The classes of this module and of {@code frontend/value}: the worker's own class path. */
  private static String ownClasspath() throws JvmRunException {
    try {
      var entries = new ArrayList<String>();
      for (var c : List.of(WorkerMain.class, achates.value.ValueCodec.class, achates.verify.ScalarType.class)) {
        entries.add(Path.of(c.getProtectionDomain().getCodeSource().getLocation().toURI()).toString());
      }
      return String.join(File.pathSeparator, entries);
    } catch (URISyntaxException | NullPointerException e) {
      throw new JvmRunException("cannot locate the worker's classes", e);
    }
  }

  boolean alive() {
    return !killed && process.isAlive();
  }

  void shape(RunShape metadata) throws JvmRunException {
    String wire = metadata.wire();
    if (wire.equals(shape)) return;
    var reply = request("shape\t" + wire, PREPARE_TIMEOUT_MS)
        .orElseThrow(() -> new JvmRunException("preparing class layouts timed out"));
    if (!reply.equals("ok")) throw new JvmRunException(reply);
    shape = wire;
    prepared.clear();
  }

  Optional<String> generate(achates.value.ValueType.Obj type, int seed) throws JvmRunException {
    var reply = request("generate\t" + type.descriptor() + "\t" + seed, PREPARE_TIMEOUT_MS)
        .orElseThrow(() -> new JvmRunException("object input builder timed out"));
    if (reply.startsWith("!error\t")) throw new JvmRunException(reply.substring(7));
    return reply.equals("skip") ? Optional.empty() : Optional.of(reply);
  }

  /** Makes sure the worker has loaded the method's class and found the method; once per method and set of written parameters ({@link JvmRunner#writesText}). */
  void prepare(String methodId, String writes) throws JvmRunException {
    if (prepared.contains(methodId + "\t" + writes)) {
      return;
    }
    var reply = request("prepare\t" + methodId + "\t" + writes, PREPARE_TIMEOUT_MS)
        .orElseThrow(() -> new JvmRunException("loading " + methodId + " took more than " + PREPARE_TIMEOUT_MS + " ms"));
    if (!reply.equals("ok")) {
      throw new JvmRunException(reply.startsWith("!error\t") ? reply.substring(7) : reply);
    }
    prepared.add(methodId + "\t" + writes);
  }

  /**
   * One call, under the heap-shape monitor when {@code heapCheck} (the reply then may carry violations after a tab). Empty when the worker did not answer within {@code timeoutMs}; the worker is then killed.
   *
   * @throws JvmRunException the worker died, or answered with an error
   */
  Optional<String> call(String methodId, String writes, String inputLine, long timeoutMs, boolean heapCheck) throws JvmRunException {
    var reply = request((heapCheck ? "check\t" : "call\t") + methodId + "\t" + writes + "\t" + inputLine, timeoutMs);
    if (reply.isPresent() && reply.get().startsWith("!error\t")) {
      throw new JvmRunException(reply.get().substring(7));
    }
    return reply;
  }

  private Optional<String> request(String line, long timeoutMs) throws JvmRunException {
    if (firstRequest) {
      timeoutMs = Math.max(0, timeoutMs - startupMillis);
      firstRequest = false;
    }
    IOException writeFailure = null;
    try {
      seam.beforeWrite().run();
      if (protocolFailure == null) {
        frames.write(++serial, line);
        seam.afterWrite().run();
      }
    } catch (IOException e) {
      writeFailure = e;
      seam.writeFailed().run();
    }
    String reply;
    try {
      if (writeFailure != null || protocolFailure != null) {
        // The worker is gone (or its end of the socket is not to be written to), and what it sent before is still in the
        // socket: the failure is the one the reader finds in those bytes, not whichever of the write and the reader was
        // first. The worker is ended (it is not used again), which closes its end and so ends the reader; no timer decides.
        process.destroyForcibly();
        reader.join();
        reply = END;
      } else {
        reply = lines.poll(timeoutMs, TimeUnit.MILLISECONDS);
      }
    } catch (InterruptedException e) {
      kill();
      Thread.currentThread().interrupt();
      throw new JvmRunException("interrupted", e);
    }
    if (reply == null) {
      seam.timedOut().run();
      // The peer may already have sent a malformed reply which the reader has not parsed yet. Stop the peer so its end
      // closes, then let the reader drain those bytes before closing our channel; our own close must not replace that
      // protocol failure with an AsynchronousCloseException.
      process.destroyForcibly();
      try {
        reader.join();
      } catch (InterruptedException e) {
        kill();
        Thread.currentThread().interrupt();
        throw new JvmRunException("interrupted", e);
      }
      // What the stop itself makes the reader find is not the worker's failure: the end of a frame the worker had begun and not
      // finished (EvidenceFrames' cut, an EOFException), and the reset of a socket that still held the unread request (a
      // SocketException). The call did not answer in time. Bytes the worker did send that are no frame stay its failure.
      boolean byTheStop = protocolFailure instanceof java.io.EOFException || protocolFailure instanceof java.net.SocketException;
      if (protocolFailure != null && !byTheStop) {
        kill();
        throw new JvmRunException("the worker JVM: " + protocolFailure.getMessage()
            + "; diagnostics: " + channel.diagnostics(), protocolFailure);
      }
      kill();
      return Optional.empty();
    }
    if (reply == END) {
      kill();
      if (protocolFailure != null) throw new JvmRunException("the worker JVM: " + protocolFailure.getMessage()
          + "; diagnostics: " + channel.diagnostics(), protocolFailure);
      if (writeFailure != null) throw new JvmRunException("the worker JVM is gone (" + writeFailure.getMessage() + ")", writeFailure);
      throw new JvmRunException("the worker JVM died (exit " + exitCode() + "); the method may have called System.exit");
    }
    if (protocolFailure != null) {
      kill();
      throw new JvmRunException("the worker JVM: " + protocolFailure.getMessage(), protocolFailure);
    }
    return Optional.of(reply);
  }

  private String exitCode() {
    try {
      return Integer.toString(process.waitFor());
    } catch (InterruptedException e) {
      Thread.currentThread().interrupt();
      return "unknown";
    }
  }

  void kill() {
    killed = true;
    process.destroyForcibly();
    try { channel.close(); } catch (IOException ignored) {}
  }

  @Override
  public void close() {
    kill();
  }
}
