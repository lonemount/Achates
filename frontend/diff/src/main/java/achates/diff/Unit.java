package achates.diff;

import java.nio.file.Path;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.Callable;
import java.util.function.Supplier;

/**
 * What the differential run takes as one piece: the classes of a fixture (or of a chunk of generated programs), the Lean package
 * generated from them, and the methods to compare.
 *
 * <p>The model is made lazily: {@code prepare} builds the package and lists its registry, and runs at most once, on the first
 * method whose result is not already memoized. A run whose results are all memoized builds nothing.
 */
public final class Unit {
  /** The built model of a unit: its executable and the method ids of its registry. */
  public record Prepared(Path exe, Set<String> registry) {}

  /**
   * What the differential needs of an array method besides its descriptor: the written parameters (the method summary's {@code writes}, as parameter
   * indices in ascending order; docs/value-format.md section 6) and the options of its array inputs. A method that has an array parameter and no
   * shape is an error of the run, not a run that compares no post-state.
   */
  public record Shape(List<Integer> writes, DiffInputs.ArrayOptions arrays, achates.jvmrun.RunShape run) {
    public Shape(List<Integer> writes, DiffInputs.ArrayOptions arrays) {
      this(writes, arrays, achates.jvmrun.RunShape.STATIC);
    }
    public Shape {
      writes = List.copyOf(writes);
    }
  }

  private final String name;
  private final List<Path> classpath;
  private final String leanHash;
  private final List<String> methods;
  private final Callable<Prepared> prepare;
  private final Supplier<Map<String, String>> modules;
  private final String source;
  private final String goldenDir;
  private final Map<String, Set<String>> calls;
  private final Map<String, List<DiffInputs.Range>> ranges;
  private final Map<String, Shape> shapes;
  private Prepared prepared;
  private Exception failure;
  private boolean done;

  /**
   * @param name the name shown in the report
   * @param classpath the class directories the JVM side loads the methods from
   * @param leanHash a hash of the generated Lean modules: a part of every memo key of the unit
   * @param methods the method ids to compare (static methods; the judged ACCEPT ones of a fixture, every method of a generated set)
   * @param prepare builds the package and returns the executable and its registry
   */
  public Unit(String name, List<Path> classpath, String leanHash, List<String> methods, Callable<Prepared> prepare) {
    this(name, classpath, leanHash, methods, prepare, Map.of(), null, null);
  }

  /**
   * As above, with where the unit came from, for {@code achates diff --affected}: the generated Lean modules by file name, the repository-relative path of
   * the fixture source ({@code null} for generated programs), and the directory of the unit's golden Lean under {@code tests/fixtures/expected/lean}
   * ({@code null} when there is none).
   */
  public Unit(String name, List<Path> classpath, String leanHash, List<String> methods, Callable<Prepared> prepare, Map<String, String> modules, String source,
      String goldenDir) {
    this(name, classpath, leanHash, methods, prepare, modules, source, goldenDir, Map.of());
  }

  /**
   * As above, with the calls of the unit's document: for each method that calls, the ids of the methods it calls ({@code achates affected} follows them,
   * docs/testing.md section 8). The ids are those of the whole document, the closure of the judged methods included.
   */
  public Unit(String name, List<Path> classpath, String leanHash, List<String> methods, Callable<Prepared> prepare, Map<String, String> modules, String source,
      String goldenDir, Map<String, Set<String>> calls) {
    this(name, classpath, leanHash, methods, prepare, modules, source, goldenDir, calls, Map.of());
  }

  /**
   * As above, with the ranges that the header's {@code bound} fields put on the parameters of the methods (docs/fixture-format.md section 9.2): for a
   * method id, one entry per parameter, {@code null} for a parameter with no bound. A method with no entry has no bound.
   */
  public Unit(String name, List<Path> classpath, String leanHash, List<String> methods, Callable<Prepared> prepare, Map<String, String> modules, String source,
      String goldenDir, Map<String, Set<String>> calls, Map<String, List<DiffInputs.Range>> ranges) {
    this(name, classpath, leanHash, methods, prepare, modules, source, goldenDir, calls, ranges, Map.of());
  }

  /**
   * As above, with the shapes of the array methods, by method id (the written parameters and the options of the inputs of a method that has an array
   * parameter).
   */
  public Unit(String name, List<Path> classpath, String leanHash, List<String> methods, Callable<Prepared> prepare, Map<String, String> modules, String source,
      String goldenDir, Map<String, Set<String>> calls, Map<String, List<DiffInputs.Range>> ranges, Map<String, Shape> shapes) {
    this(name, classpath, leanHash, methods, prepare, constant(modules), source, goldenDir, calls, ranges, shapes);
  }

  /**
   * As above, with the modules made on demand by {@code modules} (called each time {@link #modules()} is, so it must be cheap or cache nothing large): a
   * unit of the generated seed set holds the path of its package, not the text of its Lean, which only {@code achates affected} reads, so that the
   * differential of thousands of programs does not keep all of it in the heap.
   */
  public Unit(String name, List<Path> classpath, String leanHash, List<String> methods, Callable<Prepared> prepare, Supplier<Map<String, String>> modules, String source,
      String goldenDir, Map<String, Set<String>> calls, Map<String, List<DiffInputs.Range>> ranges, Map<String, Shape> shapes) {
    this.shapes = Map.copyOf(shapes);
    this.ranges = copyRanges(ranges);
    this.calls = Map.copyOf(calls);
    this.name = name;
    this.modules = modules;
    this.source = source;
    this.goldenDir = goldenDir;
    this.classpath = List.copyOf(classpath);
    this.leanHash = leanHash;
    this.methods = List.copyOf(methods);
    this.prepare = prepare;
  }

  public String name() {
    return name;
  }

  public List<Path> classpath() {
    return classpath;
  }

  public String leanHash() {
    return leanHash;
  }

  public List<String> methods() {
    return methods;
  }

  /** The generated Lean modules by file name; empty when the unit was made without them. */
  public Map<String, String> modules() {
    return modules.get();
  }

  /** The repository-relative path of the fixture source, or {@code null} (a generated program, or unknown). */
  public String source() {
    return source;
  }

  /** The directory of the unit's golden Lean under {@code tests/fixtures/expected/lean}, or {@code null}. */
  public String goldenDir() {
    return goldenDir;
  }

  /** The shape of {@code methodId}, or empty when the unit declared none. */
  public java.util.Optional<Shape> shape(String methodId) {
    return java.util.Optional.ofNullable(shapes.get(methodId));
  }

  /** The ranges of the parameters of {@code methodId} (a {@code null} entry: no bound); empty when the method has none. */
  public List<DiffInputs.Range> ranges(String methodId) {
    return ranges.getOrDefault(methodId, List.of());
  }

  private static Map<String, List<DiffInputs.Range>> copyRanges(Map<String, List<DiffInputs.Range>> in) {
    Map<String, List<DiffInputs.Range>> out = new java.util.LinkedHashMap<>();
    in.forEach((k, v) -> out.put(k, java.util.Collections.unmodifiableList(new java.util.ArrayList<>(v))));   // List.copyOf rejects the null entries
    return java.util.Collections.unmodifiableMap(out);
  }

  private static Supplier<Map<String, String>> constant(Map<String, String> modules) {
    Map<String, String> copy = Map.copyOf(modules);
    return () -> copy;
  }

  /** The calls of the unit's document, by caller; empty when the unit was made without them (or nothing calls). */
  public Map<String, Set<String>> calls() {
    return calls;
  }

  /** The same unit for these methods only, which builds the same package. */
  public Unit withMethods(List<String> only) {
    return new Unit(name, classpath, leanHash, only, prepare, modules, source, goldenDir, calls, ranges, shapes);
  }

  /** The built model; the failure of the first attempt is the failure of every later one. */
  synchronized Prepared prepared() throws Exception {
    if (!done) {
      try {
        prepared = prepare.call();
      } catch (Exception e) {
        failure = e;
      }
      done = true;
    }
    if (failure != null) {
      throw failure;
    }
    return prepared;
  }
}
