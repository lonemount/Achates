package achates.diff;

import achates.conformance.Hashes;
import achates.jvmrun.MethodId;
import achates.jvmrun.RunShape;
import achates.value.ClassTable;
import achates.value.Datum;
import achates.value.Outcome;
import achates.value.Value;
import achates.value.ValueCodec;
import achates.value.ValueType;
import achates.verify.MemoCache;
import achates.verify.Profile;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.StandardCopyOption;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import java.util.Set;
import java.util.stream.Stream;

/**
 * The driver of the M5-diffmemo review set (README.md). It runs {@link Diff} as {@code achates diff} does, with the real JVM side and object input
 * builder ({@link Sides.Real}: worker JVMs from the jars on this class path), and an in-process model in place of a Lean package.
 *
 * <pre>
 *   compile &lt;out&gt; &lt;src dir&gt;     the .java files under the directory, compiled into out (javax.tools, in this JVM)
 *   run &lt;spec&gt;...               one differential run per spec, in order, each with fresh sides (fresh worker JVMs)
 *     spec: &lt;classes&gt;,&lt;cache&gt;,&lt;methods joined by +: a b t u s r&gt;,&lt;exact|oddbug&gt;   one unit of those methods (rd.M's; r is rd.V's), Profile.SMOKE, seed 7
 *           cp,&lt;from&gt;,&lt;to&gt;                                                  copies a file (a class changed at the same class path)
 * </pre>
 *
 * The model answers the JVM's answer x of the first input (for r, the receiver) (exact); oddbug answers x + 1 when x is odd: a model defect that
 * only some inputs show, which is what the differential is for. One line per method of a run: {@code <spec number> <name> <status> <cached|computed> rows=<n> mismatches=<n> inputs=<hash>},
 * the hash being the first 12 hex digits of {@link Hashes#lines} over the lines the JVM side got (what the key before M5-diffmemo hashed), or
 * {@code -} when nothing ran.
 */
public final class Memo {
  static final Map<String, String> IDS = Map.of("a", "rd.M#a(Lrd/Q;)I", "b", "rd.M#b(Lrd/P;)I", "t", "rd.M#t(Lrd/T;)I", "u", "rd.M#u(Lrd/U;)I",
      "s", "rd.M#s(I)I", "r", "rd.V#r(I)I");

  static RunShape objects() {
    return objects(false);
  }

  /** The object classes; {@code instance}: the methods take a receiver (the first input). */
  static RunShape objects(boolean instance) {
    var layouts = new ArrayList<ClassTable.Layout>();
    for (String c : List.of("rd.P", "rd.Q", "rd.T", "rd.U", "rd.V")) {
      layouts.add(new ClassTable.Layout(c, ClassTable.Kind.FINAL, List.of(new ClassTable.FieldDecl("x", "I"))));
    }
    return new RunShape(instance, layouts, Set.of("rd.P", "rd.Q", "rd.T", "rd.U", "rd.V"));
  }

  static RunShape shapeOf(String method) {
    return method.endsWith("#s(I)I") ? RunShape.STATIC : objects(method.startsWith("rd.V#"));
  }

  static final class Recording implements Sides {
    final Sides.Real real = new Sides.Real(null);
    final boolean oddBug;
    final Map<String, List<String>> inputs = new LinkedHashMap<>();

    Recording(boolean oddBug) {
      this.oddBug = oddBug;
    }

    @Override public Answers jvm(List<Path> cp, String method, List<Integer> writes, List<String> in, long timeout) {
      throw new AssertionError("the run shape must reach the JVM side");
    }

    @Override public Answers jvm(List<Path> cp, String hash, String method, List<Integer> writes, List<String> in, long timeout, RunShape s) throws Exception {
      inputs.computeIfAbsent(method, k -> new ArrayList<>()).addAll(in);
      return real.jvm(cp, hash, method, writes, in, timeout, s);
    }

    @Override public Optional<Datum> objectInput(List<Path> cp, String hash, RunShape s, ValueType.Obj type, int seed) throws Exception {
      return real.objectInput(cp, hash, s, type, seed);
    }

    @Override public Answers model(Path exe, String method, List<String> lines, long timeout, long startup) throws Exception {
      var shape = shapeOf(method);
      var id = MethodId.parse(method, shape);
      var answers = new ArrayList<String>();
      for (String line : lines) {
        var arg = ValueCodec.decodeInput(line, id.params(), shape.classes()).getFirst();
        int x = ((Value.Int) (arg instanceof Datum.Obj o ? o.get("x") : arg)).value();
        answers.add(ValueCodec.encodeOutcome(new Outcome.Ok(new Value.Int(oddBug && (x & 1) != 0 ? x + 1 : x), List.of())));
      }
      return new Answers(answers, 0, 0, "");
    }

    @Override public void endUnit() { real.endUnit(); }

    @Override public void close() { real.close(); }
  }

  public static void main(String[] args) throws Exception {
    if (args.length >= 3 && args[0].equals("compile")) {
      List<String> files;
      try (Stream<Path> s = Files.walk(Path.of(args[2]))) {
        files = s.filter(p -> p.toString().endsWith(".java")).map(Path::toString).sorted().toList();
      }
      var command = new ArrayList<>(List.of("-nowarn", "-d", args[1]));
      command.addAll(files);
      int rc = javax.tools.ToolProvider.getSystemJavaCompiler().run(null, null, null, command.toArray(String[]::new));
      System.exit(rc == 0 ? 0 : 1);
    }
    if (args.length < 2 || !args[0].equals("run")) {
      System.err.println("usage: Memo compile <out> <src dir> | Memo run <spec>...");
      System.exit(2);
    }
    for (int n = 1; n < args.length; n++) {
      String[] f = args[n].split(",", -1);
      if (f.length == 3 && f[0].equals("cp")) {
        Files.copy(Path.of(f[1]), Path.of(f[2]), StandardCopyOption.REPLACE_EXISTING);
        continue;
      }
      if (f.length != 4) throw new IllegalArgumentException("not a spec: " + args[n]);
      Path classes = Path.of(f[0]).toAbsolutePath();
      Path cache = Path.of(f[1]).toAbsolutePath();
      List<String> methods = new ArrayList<>();
      for (String m : f[2].split("\\+")) methods.add(known(IDS.get(m), m));
      Map<String, Unit.Shape> shapes = new LinkedHashMap<>();
      for (String m : methods) {
        if (shapeOf(m) != RunShape.STATIC) shapes.put(m, new Unit.Shape(List.of(), DiffInputs.ArrayOptions.NONE, shapeOf(m)));
      }
      var unit = new Unit("rd", List.of(classes), "model-v1", methods, () -> new Unit.Prepared(Path.of("no-model"), Set.copyOf(methods)),
          Map.of(), null, null, Map.of(), Map.of(), shapes);
      // Long call timeouts: a timeout is never stored and would make a check read a machine's load, not the key.
      var config = new Diff.Config(Profile.SMOKE, 7, new MemoCache(cache), cache.resolve("no-pins"), "runtime", "lean", Fingerprints.jdkIdentity(),
          60_000, 60_000, 1);
      try (var sides = new Recording(f[3].equals("oddbug"))) {
        for (MethodResult r : new Diff(config, sides).run(List.of(unit))) {
          String name = r.method().substring(r.method().indexOf('#') + 1, r.method().indexOf('('));
          var in = sides.inputs.get(r.method());
          System.out.println(n + " " + name + " " + r.status() + " " + (r.cached() ? "cached" : "computed") + " rows=" + r.rows()
              + " mismatches=" + r.mismatchCount() + " inputs=" + (in == null ? "-" : Hashes.lines(in).substring(0, 12))
              + (r.status() == MethodResult.Status.ERROR ? " note=" + r.note() : ""));
        }
      }
    }
  }

  private static String known(String id, String name) {
    if (id == null) throw new IllegalArgumentException("no method " + name + " (a, b, t, u, s or r)");
    return id;
  }
}
