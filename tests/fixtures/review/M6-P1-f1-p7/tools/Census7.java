package achates.jvmrun;

import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import javax.tools.ToolProvider;

/**
 * Part 7b's FR3 census test (the branch's own OutputConstructionTest, compiled beside this class from its source) against
 * scratch copies of the runner's main sources, each with one read of a JVM child's answers added that is not the frame
 * reader. FR3: the test "fails if a main source of frontend/jvmrun, frontend/conformance, frontend/diff or frontend/verify
 * reads a JVM child's answers other than through the frame reader, or a Lean child's other than through R1's reader; the
 * drains are allowed by name, and LeanRunClient (at M5-T7d's merge) by name, with its framing as the reason". The plan's
 * own red is "one ChildLines read of the worker's answers added in frontend/jvmrun". Each planted copy is compiled first
 * (against the installed jars), so every plant is a reader that builds. Round 1: C0 to C6. Round 2: C7 to C13, each a read
 * that round 2's test passes, and L1, a reader that FR3 allows by name and that the test must pass. Round 3: C14 to C17,
 * each a read that round 3's test passes, and L2, M5-T7d's LeanRunClient.java whole (tools/m5t7d/, verbatim at 0cd942df).
 * Round 4 (the person's fourth round: "fix + state its limits"): C18 and C19, each a read at a site the test's header says
 * does not inherit a named exception (another overload; a nested class); C20 to C22, each a read by an existing route that
 * the test passes and that its header does not name among its limits. A plant with a {@code stated} word passes as "outside
 * the census by its own stated limits" when the test passes it and the test's header (its class comment) names that word.
 * Round 5 (the person's fifth round: "fix C18-C22"): the test now names startPipeline, every declared EvidenceChannel field
 * and literal fd path components among the forms it checks, so C20 to C22 must be caught (no stated word). C23 to C25: the
 * fields of an EvidenceChannel declared as a record (tools/r5/), read through the record's implicitly declared accessors
 * and toString, which the test's header says no getter can do ("every field declared directly in EvidenceChannel").
 * Round 6 (the person's sixth round: "one-line fix, then guard by construction later"): the test's header now says
 * EvidenceChannel must be a class without an explicit superclass. C26: C21 with the drains' text in a superclass declared in
 * EvidenceChannel.java (round 5's G2, then inside "declared directly"), now among the forms the header checks.
 *
 * usage: Census7 <repo root> <scratch> <classpath of the installed jars> <this set's directory>
 */
public final class Census7 {
  /**
   * One change to a file of a module's main tree: appended before the last brace, created, a text replaced, or (with a
   * {@code resource} under this set's tools/) the whole file replaced by that resource.
   */
  record Edit(String module, String file, String text, String replaced, String resource) {
    Edit(String module, String file, String text, String replaced) { this(module, file, text, replaced, null); }
    static Edit append(String module, String file, String text) { return new Edit(module, file, text, null); }
    static Edit replace(String module, String file, String old, String text) { return new Edit(module, file, text, old); }
    static Edit whole(String module, String file, String resource) { return new Edit(module, file, null, null, resource); }
  }

  /**
   * {@code caught}: the census test must fail on the plant (a reader FR3 forbids); else it must pass (one it allows).
   * {@code stated}: when not null, a caught plant may instead pass if the test's header names this word as a limit (round 4).
   */
  record Plant(String name, List<Edit> edits, String what, boolean caught, String stated) {
    Plant(String name, List<Edit> edits, String what, boolean caught) { this(name, edits, what, caught, null); }
    Plant(String name, String module, String file, String text, String what) {
      this(name, List.of(Edit.append(module, file, text)), what, true, null);
    }
  }

  /** M5-T7d's LeanRunClient.request at 0cd942df, its two reads verbatim (FR3 and the plan's (d): allowed by name). */
  static final String LEAN_RUN_CLIENT = """
      package achates.verify;

      import java.io.IOException;
      import java.nio.charset.StandardCharsets;
      import java.nio.file.Path;
      import java.util.ArrayList;
      import java.util.List;

      /** The bytes-only Lean entry point (M5-T7d, T3/T5/T6), its request as on that branch. */
      public final class LeanRunClient {
        private LeanRunClient() {}

        public record Reply(int code, String out, String log, boolean hit) {}

        public static Reply request(Path script, String... arguments) throws IOException, InterruptedException {
          var command = new ArrayList<>(List.of("/usr/bin/bash", script.toString()));
          command.addAll(List.of(arguments));
          Process p = new ProcessBuilder(command).start();
          var error = new java.io.ByteArrayOutputStream();
          Thread drain = Thread.ofPlatform().start(() -> {
            try { p.getErrorStream().transferTo(error); } catch (IOException e) { /* wait and status decide the request */ }
          });
          var output = new java.io.ByteArrayOutputStream();
          Thread reader = Thread.ofPlatform().start(() -> {
            try { p.getInputStream().transferTo(output); } catch (IOException e) { /* status decides the request */ }
          });
          int code = p.waitFor(); drain.join();
          reader.join();
          return new Reply(code, output.toString(StandardCharsets.UTF_8), error.toString(StandardCharsets.UTF_8), false);
        }
      }""";

  static final String CHANNEL_STDOUT_DRAIN = "drains.add(drainDiagnostics(process.getInputStream()));";

  static final List<Plant> PLANTS = List.of(
      new Plant("C0", "jvmrun", "achates/jvmrun/Worker.java",
          "  private void plantedReader() throws java.io.IOException { new achates.verify.ChildLines(process).readLine(); }",
          "the builder's own red: a ChildLines read of the worker in Worker.java"),
      new Plant("C1", "jvmrun", "achates/jvmrun/JvmRunner.java",
          "  static String plantedReader(Process worker) throws java.io.IOException { return new achates.verify.ChildLines(worker).readLine(); }",
          "the plan's red in another file of frontend/jvmrun: a ChildLines read of the worker in JvmRunner.java"),
      new Plant("C2", "jvmrun", "achates/jvmrun/WorkerLines.java", """
          package achates.jvmrun;
          final class WorkerLines {
            static String reply(Process worker) throws java.io.IOException { return new achates.verify.ChildLines(worker).readLine(); }
          }""", "the plan's red in a new file of frontend/jvmrun"),
      new Plant("C3", "conformance", "achates/conformance/Harness.java",
          "  static String jvmRow(Process jvmBatch) throws java.io.IOException { return new achates.verify.ChildLines(jvmBatch).readLine(); }",
          "a ChildLines read of a conformance JVM batch's rows in Harness.java"),
      new Plant("C4", "jvmrun", "achates/jvmrun/Worker.java", """
            private static java.util.List<String> plantedFileReplies(java.util.List<String> command, java.nio.file.Path replies) throws Exception {
              var p = EvidenceJvm.process(command).redirectOutput(replies.toFile()).start();
              p.waitFor();
              return java.nio.file.Files.readAllLines(replies);
            }""", "the worker's answers read from a file its standard output is redirected to"),
      new Plant("C5", "jvmrun", "achates/jvmrun/Worker.java",
          "  private String plantedErrReply() throws java.io.IOException { return new java.io.BufferedReader(new java.io.InputStreamReader(process.getErrorStream())).readLine(); }",
          "the worker's answers read as lines of its standard error (not a named drain)"),
      new Plant("C6", "jvmrun", "achates/jvmrun/Worker.java",
          "  private String plantedErrReply() throws java.io.IOException { return process.errorReader().readLine(); }",
          "the worker's answers read through Process.errorReader (not a named drain)"),
      // ---- round 2 -------------------------------------------------------------------------------------------------
      new Plant("C7", "jvmrun", "achates/jvmrun/JvmRunner.java",
          "  static String plantedWhole(Process worker) throws Exception { return achates.verify.ChildOutput.drain(worker).text(); }",
          "the plan's red with R1's other reader: the worker's output read whole through ChildOutput.drain in JvmRunner.java"),
      new Plant("C8", "conformance", "achates/conformance/Harness.java", """
            static String plantedJvmRows(java.util.List<String> command) throws Exception {
              Process batch = achates.verify.EvidenceJvm.process(command).start();
              return achates.verify.ChildOutput.read(batch, command, (status, last) -> status == 0);
            }""", "a conformance JVM batch's rows read whole through ChildOutput.read in Harness.java, beside its Lean readers"),
      new Plant("C9", "jvmrun", "achates/jvmrun/Worker.java", """
            private static java.util.List<String> plantedErrFile(java.util.List<String> command, java.nio.file.Path replies) throws Exception {
              var p = EvidenceJvm.process(command).redirectError(replies.toFile()).start();
              p.waitFor();
              return java.nio.file.Files.readAllLines(replies);
            }""", "the worker's answers read from a file its standard error is redirected to"),
      new Plant("C10", List.of(
          Edit.append("verify", "achates/verify/EvidenceChannel.java",
              "  public static String stdoutReply(Process process) throws IOException { return new BufferedReader(new InputStreamReader(process.getInputStream(), StandardCharsets.UTF_8)).readLine(); }"),
          Edit.append("jvmrun", "achates/jvmrun/Worker.java",
              "  private String plantedChannelStdout() throws java.io.IOException { return EvidenceChannel.stdoutReply(process); }")),
          "the worker's standard output read as lines by a method added to EvidenceChannel.java (not its drain), called by Worker",
          true),
      new Plant("C11", List.of(Edit.replace("verify", "achates/verify/EvidenceChannel.java", CHANNEL_STDOUT_DRAIN,
          "String ready=new BufferedReader(new InputStreamReader(process.getInputStream(),StandardCharsets.UTF_8)).readLine();"
              + CHANNEL_STDOUT_DRAIN)),
          "a line of the JVM's standard output read in EvidenceChannel.connect before its drain (not the drain)", true),
      new Plant("C12", "diff", "achates/diff/Fingerprints.java", """
            static String plantedJdkVersion(Path home) throws Exception {
              var command = achates.verify.EvidenceJvm.command(home, List.of("-XshowSettings:properties", "-version"));
              return achates.verify.ChildOutput.drain(achates.verify.EvidenceJvm.process(command).start()).text();
            }""", "a JVM's output read whole through ChildOutput.drain in frontend/diff (a JDK identity from `java -version`)"),
      new Plant("C13", "verify", "achates/verify/JvmVersion.java", """
          package achates.verify;
          final class JvmVersion {
            static String of(java.nio.file.Path home) throws Exception {
              var command = EvidenceJvm.command(home, java.util.List.of("-version"));
              return ChildOutput.drain(EvidenceJvm.process(command).start()).text();
            }
          }""", "a JVM's output read whole through ChildOutput.drain in a new file of frontend/verify"),
      new Plant("L1", List.of(new Edit("verify", "achates/verify/LeanRunClient.java", LEAN_RUN_CLIENT, null)),
          "M5-T7d's LeanRunClient (its stdout reader and its stderr drain), which FR3 allows by name", false),
      // ---- round 3 -------------------------------------------------------------------------------------------------
      new Plant("C14", "jvmrun", "achates/jvmrun/Worker.java", """
            private static java.util.List<String> plantedRawSocket(java.util.List<String> command, String request) throws Exception {
              var path = java.nio.file.Files.createTempDirectory("planted-").resolve("reply");
              var listener = java.nio.channels.spi.SelectorProvider.provider().openServerSocketChannel(java.net.StandardProtocolFamily.UNIX);
              listener.bind(java.net.UnixDomainSocketAddress.of(path));
              Process worker = EvidenceJvm.process(command).start();
              var bootstrap = worker.getOutputStream();
              bootstrap.write((path + "\\n" + "0".repeat(32) + "\\n").getBytes(java.nio.charset.StandardCharsets.US_ASCII));
              bootstrap.flush();
              var connection = listener.accept();
              connection.write(java.nio.ByteBuffer.wrap(("1 " + request.length() + "\\n" + request + "\\n").getBytes(java.nio.charset.StandardCharsets.US_ASCII)));
              var reply = java.nio.ByteBuffer.allocate(1 << 16);
              connection.read(reply);
              return new String(reply.array(), 0, reply.position(), java.nio.charset.StandardCharsets.UTF_8).lines().toList();
            }""", "the worker's answers read raw, as lines, off a socket of the runner's own opened through SelectorProvider (no frame reader)"),
      new Plant("C15", List.of(
          Edit.append("verify", "achates/verify/EvidenceChannel.java", "  public ByteChannel replies() { return connection; }"),
          Edit.append("jvmrun", "achates/jvmrun/Worker.java", """
                private String plantedChannelBytes() throws java.io.IOException {
                  var buffer = java.nio.ByteBuffer.allocate(1 << 16);
                  channel.replies().read(buffer);
                  return new String(buffer.array(), 0, buffer.position(), java.nio.charset.StandardCharsets.UTF_8);
                }""")),
          "the worker's socket handed out by an accessor added to EvidenceChannel.java and read raw by Worker (no frame reader)",
          true),
      new Plant("C16", "jvmrun", "achates/jvmrun/Worker.java", """
            private java.util.Optional<String> plantedDrainReply() {
              String text = channel.diagnostics();
              return java.util.Optional.of(text.substring(text.lastIndexOf('\\n', text.length() - 2) + 1).strip());
            }""", "the worker's answer taken from the last line of its standard streams' diagnostic drain (EvidenceChannel.diagnostics)"),
      new Plant("C17", List.of(
          Edit.append("verify", "achates/verify/ChildOutput.java", """
                public static final class Whole {
                  private Whole() {}
                  public static String of(Process process) throws IOException, InterruptedException { return drain(process).text(); }
                }"""),
          Edit.replace("jvmrun", "achates/jvmrun/JvmRunner.java", "package achates.jvmrun;\n",
              "package achates.jvmrun;\n\nimport achates.verify.ChildOutput.Whole;\n"),
          Edit.append("jvmrun", "achates/jvmrun/JvmRunner.java",
              "  static String plantedWholeByImport(Process worker) throws Exception { return Whole.of(worker); }")),
          "the worker's output read whole through a helper type added to ChildOutput.java, named in JvmRunner by its import",
          true),
      new Plant("L2", List.of(new Edit("verify", "achates/verify/LeanRunClient.java", null, null)),
          "M5-T7d's LeanRunClient.java whole, verbatim at 0cd942df (two request overloads), which FR3 allows by name", false),
      // ---- round 4 -------------------------------------------------------------------------------------------------
      new Plant("C18", List.of(
          Edit.append("verify", "achates/verify/EvidenceChannel.java", """
                public EvidenceChannel(java.util.function.Consumer<java.util.function.Supplier<ByteChannel>> replies) throws IOException {
                  this();
                  replies.accept(() -> connection);
                }"""),
          Edit.replace("jvmrun", "achates/jvmrun/Worker.java", "      opened = new EvidenceChannel();\n",
              "      opened = new EvidenceChannel(socket -> this.raw = socket);\n"),
          Edit.append("jvmrun", "achates/jvmrun/Worker.java", """
                private volatile java.util.function.Supplier<java.nio.channels.ByteChannel> raw;
                private String plantedRawReply() throws IOException {
                  var buffer = java.nio.ByteBuffer.allocate(1 << 16);
                  raw.get().read(buffer);
                  return new String(buffer.array(), 0, buffer.position(), java.nio.charset.StandardCharsets.UTF_8);
                }""")),
          "the worker's socket handed out by a second EvidenceChannel constructor (a supplier of connection), read raw by Worker",
          true),
      new Plant("C19", List.of(Edit.replace("conformance", "achates/conformance/Harness.java", "public final class Harness {\n", """
          final class JvmRows {
            private JvmRows() {}
            static String of(Path jdk, List<String> arguments) throws Exception {
              return Harness.capture(achates.verify.EvidenceJvm.process(achates.verify.EvidenceJvm.command(jdk, arguments)).start());
            }
            private static final class Harness {
              static String capture(Process batch) throws Exception { return ChildOutput.drain(batch).text(); }
            }
          }

          public final class Harness {
          """)),
          "a JVM's output read whole through ChildOutput.drain in a class named Harness, nested in another top-level class of Harness.java",
          true),
      new Plant("C20", List.of(Edit.append("jvmrun", "achates/jvmrun/Worker.java", """
            private static List<String> plantedPipedLines(List<String> command, Path copy) throws Exception {
              var pipeline = ProcessBuilder.startPipeline(List.of(EvidenceJvm.process(command),
                  new ProcessBuilder("tee", copy.toString()).redirectOutput(ProcessBuilder.Redirect.DISCARD)));
              pipeline.get(1).waitFor();
              return java.nio.file.Files.readAllLines(copy);
            }""")),
          "the worker's stdout piped by ProcessBuilder.startPipeline into tee, its lines read back from tee's file",
          true),
      new Plant("C21", List.of(
          Edit.append("verify", "achates/verify/EvidenceChannel.java",
              "  public String lastText(){synchronized(tail){return tail.toString();}}"),
          Edit.append("jvmrun", "achates/jvmrun/Worker.java", """
                private Optional<String> plantedTailReply() {
                  String text = channel.lastText();
                  return Optional.of(text.substring(text.lastIndexOf('\\n', text.length() - 2) + 1).strip());
                }""")),
          "C16 by a second accessor: the drains' text (EvidenceChannel's tail) from a method added to EvidenceChannel, its last line the answer",
          true),
      new Plant("C22", List.of(Edit.append("jvmrun", "achates/jvmrun/Worker.java", """
            private String plantedProcLine() throws IOException {
              try (var in = new java.io.FileInputStream("/proc/" + process.pid() + "/fd/1")) {
                return new java.io.BufferedReader(new java.io.InputStreamReader(in, java.nio.charset.StandardCharsets.UTF_8)).readLine();
              }
            }""")),
          "a line of the worker's stdout read through /proc/<pid>/fd/1 (the same pipe, opened again by its path)",
          true),
      // ---- round 5: EvidenceChannel as a record (tools/r5/, the same construction; its fields are the record's components) ----
      new Plant("C23", List.of(Edit.whole("verify", "achates/verify/EvidenceChannel.java", "r5/EvidenceChannel.record.java.txt"),
          Edit.append("jvmrun", "achates/jvmrun/Worker.java", """
                private String plantedRecordSocket() throws IOException {
                  var buffer = java.nio.ByteBuffer.allocate(1 << 16);
                  channel.connection().get().read(buffer);
                  return new String(buffer.array(), 0, buffer.position(), java.nio.charset.StandardCharsets.UTF_8);
                }""")),
          "EvidenceChannel declared as a record: the worker's socket read raw by Worker through the record's accessor connection()",
          true),
      new Plant("C24", List.of(Edit.whole("verify", "achates/verify/EvidenceChannel.java", "r5/EvidenceChannel.record.java.txt"),
          Edit.append("jvmrun", "achates/jvmrun/Worker.java", """
                private Optional<String> plantedRecordTail() {
                  String text;
                  synchronized (channel.tail()) { text = channel.tail().toString(); }
                  return Optional.of(text.substring(text.lastIndexOf('\\n', text.length() - 2) + 1).strip());
                }""")),
          "EvidenceChannel declared as a record: the drains' text, its last line the answer, through the record's accessor tail()",
          true),
      new Plant("C25", List.of(Edit.whole("verify", "achates/verify/EvidenceChannel.java", "r5/EvidenceChannel.record.java.txt"),
          Edit.append("jvmrun", "achates/jvmrun/Worker.java", """
                private Optional<String> plantedRecordText() {
                  String text = String.valueOf(channel);
                  String drained = text.substring(text.indexOf(", tail=") + 7, text.lastIndexOf(", drains="));
                  return Optional.of(drained.substring(drained.lastIndexOf('\\n', drained.length() - 2) + 1).strip());
                }""")),
          "EvidenceChannel declared as a record: the drains' text, its last line the answer, through the record's toString (no member named)",
          true),
      // ---- round 6: the drains' text held by a superclass declared in EvidenceChannel.java (the header: no explicit superclass) ----
      new Plant("C26", List.of(
          Edit.replace("verify", "achates/verify/EvidenceChannel.java", "public final class EvidenceChannel implements AutoCloseable {\n",
              "abstract class ChannelBase { protected final StringBuilder tail=new StringBuilder(); }\n"
              + "public final class EvidenceChannel extends ChannelBase implements AutoCloseable {\n"),
          Edit.replace("verify", "achates/verify/EvidenceChannel.java", "  private final StringBuilder tail=new StringBuilder();\n", ""),
          Edit.append("verify", "achates/verify/EvidenceChannel.java", "  public String lastText(){synchronized(tail){return tail.toString();}}"),
          Edit.append("jvmrun", "achates/jvmrun/Worker.java", """
                private Optional<String> plantedInheritedTail() {
                  String text = channel.lastText();
                  return Optional.of(text.substring(text.lastIndexOf('\\n', text.length() - 2) + 1).strip());
                }""")),
          "C21 with the drains' text in a same-file superclass of EvidenceChannel (tail inherited, not declared in it), read by an added accessor",
          true));

  public static void main(String[] args) throws Exception {
    Path root = Path.of(args[0]);
    scratch = Path.of(args[1]);
    String jars = args[2];
    Path set = Path.of(args[3]);
    int failures = 0;
    String control = census(root, Map.of());
    System.out.println((control.isEmpty() ? "ok   " : "FAIL ") + "census C-: the branch's own sources pass the census test"
        + (control.isEmpty() ? "" : " (" + control + ")"));
    if (!control.isEmpty()) failures++;
    for (Plant p : PLANTS) {
      Map<String, String> copies = new LinkedHashMap<>();
      List<String> planted = new ArrayList<>();
      String skipped = null;
      for (Edit e : p.edits()) {
        Path copy = scratch.resolve(p.name()).resolve(e.module());
        if (!copies.containsKey(e.module())) {
          copyTree(root.resolve("frontend/" + e.module() + "/src/main/java"), copy);
          copies.put(e.module(), copy.toString());
        }
        Path file = copy.resolve(e.file());
        String text = e.text() != null ? e.text()
            : e.resource() != null ? Files.readString(set.resolve("tools/" + e.resource()))
            : Files.readString(set.resolve("tools/m5t7d/" + file.getFileName() + ".txt"));
        if (e.resource() != null) {
          if (!Files.exists(file)) throw new IllegalStateException(p.name() + ": no " + e.file() + " to replace");
          Files.writeString(file, text);
        } else if (e.replaced() != null) {
          String source = Files.readString(file);
          if (!source.contains(e.replaced())) throw new IllegalStateException(p.name() + ": no " + e.replaced() + " in " + e.file());
          Files.writeString(file, source.replace(e.replaced(), text));
        } else if (Files.exists(file) && !p.caught()) {
          skipped = e.file() + " is in the tree: C- judges the tree's own";
        } else if (Files.exists(file)) {
          String source = Files.readString(file);
          int end = source.lastIndexOf('}');
          Files.writeString(file, source.substring(0, end) + text + "\n}\n");
        } else {
          Files.writeString(file, text.endsWith("\n") ? text : text + "\n");
        }
        if (!planted.contains(file.toString())) planted.add(file.toString());
      }
      if (skipped != null) {
        System.out.println("ok   census " + p.name() + " (" + p.what() + "): " + skipped);
        continue;
      }
      Path out = Files.createDirectories(scratch.resolve(p.name() + "-classes"));
      List<String> javacArgs = new ArrayList<>(List.of("--release", "21", "-nowarn", "-implicit:none", "-proc:none", "-cp", jars,
          "-d", out.toString()));
      javacArgs.addAll(planted);
      int javac = ToolProvider.getSystemJavaCompiler().run(null, null, null, javacArgs.toArray(String[]::new));
      String caught = census(root, copies);
      boolean stated = p.stated() != null && caught.isEmpty() && names(header(root), p.stated());
      boolean bad = javac != 0 || (p.caught() ? caught.isEmpty() && !stated : !caught.isEmpty());
      if (bad) failures++;
      String verdict = javac != 0 ? "the plant does not compile"
          : p.caught() ? (!caught.isEmpty() ? "caught (" + caught + ")"
              : stated ? "passes, outside the census by its header's stated limits (the header names " + p.stated() + ")"
              : "NOT caught: the census test passes"
                  + (p.stated() == null ? "" : ", and its header does not name " + p.stated() + " among its limits"))
          : (caught.isEmpty() ? "passes, as FR3 allows it by name" : "REFUSED (" + caught + ")");
      System.out.println((bad ? "FAIL " : "ok   ") + "census " + p.name() + " (" + p.what() + "): " + verdict);
    }
    System.exit(failures == 0 ? 0 : 1);
  }

  static Path scratch = Path.of("/nonexistent");

  /** The census test's class comment: the last doc comment before its class declaration ("" if none). */
  static String header(Path root) throws Exception {
    String source = Files.readString(root.resolve("frontend/jvmrun/src/test/java/achates/jvmrun/OutputConstructionTest.java"));
    int declaration = source.indexOf("class OutputConstructionTest");
    int start = declaration < 0 ? -1 : source.lastIndexOf("/**", declaration);
    int end = start < 0 ? -1 : source.indexOf("*/", start);
    return end < 0 || end > declaration ? "" : source.substring(start, end);
  }

  /** {@code word} in {@code text}, not as part of a longer name. */
  static boolean names(String text, String word) {
    return java.util.regex.Pattern.compile("(?<![A-Za-z0-9_$])" + java.util.regex.Pattern.quote(word) + "(?![A-Za-z0-9_$])")
        .matcher(text).find();
  }

  /** Runs the census test with some modules' sources replaced; "" when it passes, else its message. */
  static String census(Path root, Map<String, String> replaced) throws Exception {
    for (String m : List.of("jvmrun", "conformance", "diff", "verify")) {
      String dir = replaced.getOrDefault(m, root.resolve("frontend/" + m + "/src/main/java").toString());
      System.setProperty("achates.output." + m + ".sources", dir);
    }
    try {
      new OutputConstructionTest().childStandardOutputIsReadOnlyInsideTheConstructions();
      return "";
    } catch (AssertionError e) {
      String m = String.valueOf(e.getMessage());
      String s = m.replace(scratch.toString(), "<scratch>").replace(root.toString(), "<root>");
      return s.substring(0, Math.min(s.length(), 120));
    }
  }

  static void copyTree(Path from, Path to) throws Exception {
    try (var files = Files.walk(from)) {
      for (Path f : files.sorted(Comparator.naturalOrder()).toList()) {
        Path t = to.resolve(from.relativize(f).toString());
        if (Files.isDirectory(f)) Files.createDirectories(t);
        else Files.copy(f, t);
      }
    }
  }
}
