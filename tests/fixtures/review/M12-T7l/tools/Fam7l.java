package achates.jvmrun;

import achates.value.ClassTable;
import achates.value.Outcome;
import achates.value.ValueCodec;
import java.lang.reflect.Constructor;
import java.lang.reflect.Method;
import java.net.URL;
import java.net.URLClassLoader;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import java.util.Set;
import java.util.TreeSet;

/**
 * Reviewer driver for M12-T7l (no fixture marker: a tool). It asks the JVM side of the differential for the outcome of the rows of a TSV file and
 * compares each with the line the JVM itself gives (pinned in the file), on the real worker ({@link JvmRunner}) and on a {@link WorkerMain} in this
 * JVM whose class loader records which class it defines during which request.
 *
 * <p>A row: {@code shape TAB method id TAB writes TAB timeout ms TAB args TAB expected [TAB properties]}. {@code shape} is {@code prod} (the shape
 * the differential sends: DiffUnits gives a method a run shape only when it has a reference or a flagged parameter, returns a reference or is a
 * constructor; every other method runs under {@link RunShape#STATIC}), {@code full} (the IR's shape, as {@code jvm-run --ir} sends it), {@code static}
 * or {@code names:a,b} (layouts without fields, as a test makes them). {@code expected} is the outcome line without its version member, or
 * {@code timeout}. {@code properties} are {@code key=value} pairs (value {@code -}: unset) of system properties that hold after the row in this JVM.
 * A line {@code == text} starts a section: a new runner, or a new worker.
 */
public final class Fam7l {
  private static final String V = "{\"v\":\"achates-value/0.1\",";
  private static int fails;

  private static void check(boolean ok, String what) {
    System.out.println((ok ? "ok   " : "FAIL ") + what);
    if (!ok) fails++;
  }

  private record Row(String shape, String id, String writes, long timeoutMs, String args, String expected, String properties) {
    String input() { return V + "\"args\":" + args + "}"; }
    String line() {
      if (expected.equals("timeout")) return ValueCodec.encodeOutcome(new Outcome.Timeout());
      int monitor = expected.indexOf(" violations: ");
      return monitor < 0 ? V + expected + "}" : V + expected.substring(0, monitor) + "}" + expected.substring(monitor);
    }
    String name() { return id.substring(0, id.indexOf('(')) + " " + args + " [" + shape.replaceAll(":.*", "") + "]"; }
  }

  /** Sections of rows; a section's first element is its title. */
  private static List<List<Object>> read(Path file) throws Exception {
    var out = new ArrayList<List<Object>>();
    for (String line : Files.readAllLines(file)) {
      if (line.isBlank() || line.startsWith("#")) continue;
      if (line.startsWith("== ")) { out.add(new ArrayList<>(List.of(line.substring(3)))); continue; }
      var p = line.split("\t", -1);
      if (p.length < 6) throw new IllegalArgumentException("bad row: " + line);
      if (out.isEmpty()) out.add(new ArrayList<>(List.of("rows")));
      out.getLast().add(new Row(p[0], p[1], p[2], Long.parseLong(p[3]), p[4], p[5], p.length > 6 ? p[6] : ""));
    }
    return out;
  }

  private static RunShape shape(Row row, Path ir) throws Exception {
    if (row.shape().equals("static")) return RunShape.STATIC;
    if (row.shape().startsWith("names:")) {
      var layouts = new ArrayList<ClassTable.Layout>();
      for (String n : row.shape().substring(6).split(",")) layouts.add(new ClassTable.Layout(n, ClassTable.Kind.FINAL, List.of()));
      return new RunShape(false, layouts, Set.of());
    }
    Method read = Class.forName("achates.cli.HarnessShapes").getDeclaredMethod("read", Path.class, String.class);
    read.setAccessible(true);
    RunShape full = (RunShape) read.invoke(null, ir, row.id());
    if (row.shape().equals("full")) return full;
    // DiffUnits.shapes: `if (!references && !flagged && !l.id().contains("#<init>")) continue;` and Diff.runMethod: no shape is RunShape.STATIC.
    String descriptor = row.id().substring(row.id().indexOf('('));
    boolean references = full.instance() || descriptor.contains("[") || descriptor.contains("L");
    boolean flagged = !full.nullable().isEmpty() || !full.unsigned().isEmpty();
    return references || flagged || row.id().contains("#<init>") ? full : RunShape.STATIC;
  }

  private static List<Integer> writes(Row row) {
    var out = new ArrayList<Integer>();
    if (!row.writes().equals("-")) for (String k : row.writes().split(",")) out.add(Integer.parseInt(k));
    return out;
  }

  private static List<Path> classpath(String text) {
    var out = new ArrayList<Path>();
    for (String e : text.split(java.io.File.pathSeparator)) out.add(Path.of(e));
    return out;
  }

  /** The real worker: one runner for each section; a row that is expected to time out costs its limit. */
  private static void rows(String label, List<Path> cp, Path ir, List<List<Object>> sections, int threads) throws Exception {
    var failures = java.util.Collections.synchronizedList(new ArrayList<String>());
    var workers = new ArrayList<Thread>();
    for (int t = 0; t < threads; t++) {
      var thread = new Thread(() -> {
        for (var section : sections) {
          int timeouts = 0;
          try (var runner = new JvmRunner(null)) {
            for (int k = 1; k < section.size(); k++) {
              var row = (Row) section.get(k);
              String got;
              try {
                var result = runner.run(cp, null, row.id(), writes(row), List.of(row.input()), row.timeoutMs(), true, shape(row, ir));
                got = result.lines().getFirst() + (result.violations().getFirst().isEmpty() ? "" : " violations: " + result.violations().getFirst());
              } catch (Exception e) {
                got = "error: " + e.getMessage();
              }
              if (got.equals(ValueCodec.encodeOutcome(new Outcome.Timeout())) && k + 1 < section.size()) timeouts++;
              String what = label + ": " + section.getFirst() + ": " + row.name() + " is " + row.expected();
              if (!got.equals(row.line())) failures.add(what + " (got " + got + ")");
              else if (threads == 1) check(true, what);
            }
            if (runner.workersStarted() != timeouts + 1) {
              failures.add(label + ": " + section.getFirst() + ": " + (timeouts + 1) + " workers, one more for each timeout (got " + runner.workersStarted() + ")");
            }
          }
        }
      });
      workers.add(thread);
      thread.start();
    }
    for (var thread : workers) thread.join();
    for (String f : failures) check(false, f);
    if (threads > 1) check(failures.isEmpty(), label + ": " + threads + " runners at a time over one class path, every row the JVM's own line");
  }

  /** A class loader as the worker's (the platform loader as parent) that records what it defines, by the request under way. */
  private static final class Recording extends URLClassLoader {
    final List<String> defined = new ArrayList<>();
    String phase = "start";

    Recording(List<Path> cp) throws Exception {
      super(urls(cp), ClassLoader.getPlatformClassLoader());
    }

    private static URL[] urls(List<Path> cp) throws Exception {
      var out = new ArrayList<URL>();
      for (Path p : cp) out.add(p.toUri().toURL());
      return out.toArray(URL[]::new);
    }

    @Override protected Class<?> findClass(String name) throws ClassNotFoundException {
      Class<?> c = super.findClass(name);
      synchronized (defined) { defined.add(phase + " " + name); }
      return c;
    }

    Set<String> in(String phase, String prefix) {
      var out = new TreeSet<String>();
      synchronized (defined) {
        for (String d : defined) if (d.startsWith(phase + " " + prefix)) out.add(d.substring(phase.length() + 1));
      }
      return out;
    }
  }

  /**
   * The worker's own request handler in this JVM: {@code fresh} gives each row a new worker (a worker as it is after a start: the first of a unit, the
   * one after a timeout's kill, the one of a method whose neighbours are memoized), otherwise a section shares one. Judged: the replies, that the shape
   * request defines no class, that the call defines no class of {@code prefix} (what the call first uses was loaded by preparation), the properties.
   */
  private static void inProcess(String label, String prefix, List<Path> cp, Path ir, List<List<Object>> sections, boolean fresh) throws Exception {
    Constructor<WorkerMain> make = WorkerMain.class.getDeclaredConstructor(ClassLoader.class);
    make.setAccessible(true);
    Method handle = WorkerMain.class.getDeclaredMethod("handle", String.class);
    handle.setAccessible(true);
    for (var section : sections) {
      for (String key : System.getProperties().stringPropertyNames()) if (key.startsWith("m12t7l.")) System.clearProperty(key);
      Recording loader = null;
      WorkerMain worker = null;
      for (int k = 1; k < section.size(); k++) {
        var row = (Row) section.get(k);
        if (fresh || worker == null) {
          loader = new Recording(cp);
          worker = make.newInstance(loader);
        }
        String what = label + ": " + section.getFirst() + ": " + row.name();
        RunShape shape = shape(row, ir);
        MethodId id = MethodId.parse(row.id(), shape);
        String input = row.args().equals("-") ? "" : ValueCodec.encodeInput(ValueCodec.decodeInput(row.input(), id.params(), shape.classes()));
        loader.phase = "shape";
        String shaped = (String) handle.invoke(worker, "shape\t" + shape.wire());
        loader.phase = "prepare";
        String prepared = (String) handle.invoke(worker, "prepare\t" + row.id() + "\t" + row.writes());
        check(shaped.equals("ok") && prepared.equals("ok"), what + ": the shape and the preparation answer ok"
            + (shaped.equals("ok") && prepared.equals("ok") ? "" : " (got " + shaped + " / " + prepared + ")"));
        if (!shaped.equals("ok") || !prepared.equals("ok")) continue;
        check(loader.in("shape", "").isEmpty(), what + ": the shape request defines no class" + (loader.in("shape", "").isEmpty() ? "" : " (got " + loader.in("shape", "") + ")"));
        if (!row.properties().isEmpty() && row.args().equals("-")) { properties(what + ": after the preparation", row.properties()); continue; }
        loader.phase = "call";
        String reply = ((String) handle.invoke(worker, "check\t" + row.id() + "\t" + row.writes() + "\t" + input)).replaceFirst("\t", " violations: ");
        loader.phase = "after";
        check(reply.equals(row.line()), what + " is " + row.expected() + (reply.equals(row.line()) ? "" : " (got " + reply + ")"));
        var cold = loader.in("call", prefix);
        if (fresh) {
          check(cold.isEmpty(), what + ": the first call defines no class of " + prefix + "* (its loading and linking is preparation's)"
              + (cold.isEmpty() ? "" : " (got " + cold + ")"));
          var other = loader.in("call", "");
          other.removeAll(cold);
          if (!other.isEmpty()) System.out.println("note " + what + ": the call also defines " + other);
        }
        if (!row.properties().isEmpty()) properties(what, row.properties());
      }
    }
  }

  private static void properties(String what, String pairs) {
    for (String pair : pairs.split(",")) {
      String key = pair.substring(0, pair.indexOf('=')), want = pair.substring(pair.indexOf('=') + 1);
      String got = System.getProperty(key);
      check(want.equals("-") ? got == null : want.equals(got), what + ": " + key + " is " + (want.equals("-") ? "unset" : want)
          + ((want.equals("-") ? got == null : want.equals(got)) ? "" : " (got " + got + ")"));
    }
  }

  /** D13 at the comparison: a JVM timeout line beside any model line is no pass. */
  private static void timeoutIsNoPass() {
    String timeout = ValueCodec.encodeOutcome(new Outcome.Timeout());
    var type = achates.value.ValueType.Prim.INT;
    boolean anyPass = false;
    for (String model : List.of(V + "\"ok\":2,\"post\":[]}", V + "\"throw\":\"java.lang.ArithmeticException\"}", timeout)) {
      anyPass |= achates.conformance.Verdict.of(timeout, model, type, List.of(), RunShape.STATIC.classes()).isPass();
    }
    check(!anyPass, "D13: a JVM timeout line is no pass beside a model's value, its exception or its own timeout");
  }

  public static void main(String[] args) throws Exception {
    String mode = args[0];
    if (mode.equals("d13")) {
      timeoutIsNoPass();
    } else {
      String label = args[1], prefix = args[2];
      var cp = classpath(args[3]);
      Path ir = args[4].equals("-") ? null : Path.of(args[4]);
      var sections = mode.equals("hook") ? List.<List<Object>>of() : read(Path.of(args[5]));
      if (mode.equals("hook")) {
        // The object builder's hook request, right after a shape on a new worker: `hook <label> <class> <class path> <ir> <method of the shape> <seed> <value>`.
        try (var runner = new JvmRunner(null)) {
          var row = new Row("full", args[5], "-", 0, "-", "-", "");
          var got = runner.objectInput(cp, null, shape(row, ir), new achates.value.ValueType.Obj(prefix), Integer.parseInt(args[6]));
          String text = got.isEmpty() ? "skip" : ValueCodec.encodeInput(List.of(got.get()));
          check(text.equals(V + "\"args\":[" + args[7] + "]}"), label + ": the gen(int) hook of " + prefix + " at seed " + args[6] + " builds " + args[7]
              + (text.equals(V + "\"args\":[" + args[7] + "]}") ? "" : " (got " + text + ")"));
        }
        System.out.println(fails == 0 ? "Fam7l hook: all ok" : "Fam7l hook: " + fails + " FAILED");
        System.exit(fails == 0 ? 0 : 1);
      }
      switch (mode) {
        case "rows" -> rows(label, cp, ir, sections, 1);
        case "many" -> rows(label, cp, ir, sections, 4);
        case "fresh" -> inProcess(label, prefix, cp, ir, sections, true);
        case "shared" -> inProcess(label, prefix, cp, ir, sections, false);
        default -> throw new IllegalArgumentException(mode);
      }
    }
    System.out.println(fails == 0 ? "Fam7l " + mode + ": all ok" : "Fam7l " + mode + ": " + fails + " FAILED");
    System.exit(fails == 0 ? 0 : 1);
  }
}
