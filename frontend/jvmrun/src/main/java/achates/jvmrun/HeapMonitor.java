package achates.jvmrun;

import java.io.IOException;
import java.io.UncheckedIOException;
import java.lang.reflect.Field;
import java.lang.reflect.Modifier;
import java.net.URISyntaxException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.util.ArrayList;
import java.util.HexFormat;
import java.util.IdentityHashMap;
import java.util.List;
import java.util.Set;
import java.util.jar.JarFile;
import java.util.stream.Stream;

/**
 * The heap-shape monitor (PLAN §9.2, check 3; docs/promise/same-behavior.md 3.1, item 4). It runs on the JVM side of a call of an accepted method and
 * answers whether the call left the heap in the shape the model assumes. Four rules, over the arguments' references at entry, the result and the statics:
 * <ol>
 *   <li><b>Forest.</b> After the call, the owned objects and arrays reachable from the arguments and from the result are trees (none is reached twice: neither
 *       by two paths nor by a cycle), and the footprints of the arguments and of the result are pairwise disjoint.
 *   <li><b>Statics.</b> No footprint object reachable from an argument (at entry or after the call) or result became reachable from a static field during the call.
 *   <li><b>The result is fresh.</b> No footprint object of the result was reachable at entry from an argument or from a static field.
 *   <li><b>Unwritten parameters.</b> A reference parameter that the method summary does not list as written is deep-equal after the call to the copy taken before it.
 * </ol>
 * Reachability is by identity ({@link IdentityHashMap}), never by {@code equals}. A footprint contains arrays and checker-owned objects,
 * following reference fields/elements. Immutable values are outside footprints and may be shared; snapshots compare their fields too.
 * The statics are the declared static fields of the method's initialized class; reading another class's static would run its initializer.
 *
 * <p>One monitor serves one call: {@link #before} takes the snapshot, {@link #after} judges. Nothing here changes the heap, and nothing is kept between calls.
 */
public final class HeapMonitor {
  /**
   * Evidence check (5): open at a fixture call's entry, close at its return (a throw included). The arguments include the receiver.
   * Only objects in two or more argument footprints are judged; immutable value objects are outside every footprint.
   * {@code ownedClasses} must come from the checker's type classes in the loader of this run, including owned leaf classes.
   * The ordinary differential monitor does not open this check: overlapping read-only call arguments are permitted.
   */
  public static CallOverlap callEntry(Object[] args, Set<Class<?>> ownedClasses) {
    return new CallOverlap(args, ownedClasses);
  }

  /** A call-local snapshot, independent of every other call (including recursive calls). */
  public static final class CallOverlap {
    private record Cell(String path, Object value, boolean primitive) {}
    private record OwnState(Object object, List<Field> fields, List<Cell> cells) {}

    private final List<OwnState> overlap = new ArrayList<>();

    private CallOverlap(Object[] args, Set<Class<?>> ownedClasses) {
      Set<Class<?>> owned = Set.copyOf(ownedClasses);
      var counts = new IdentityHashMap<Object, Integer>();
      var paths = new IdentityHashMap<Object, String>();
      // Keep traversal order separately: IdentityHashMap's iteration order is not a protocol order.
      var order = new ArrayList<Object>();
      for (int k = 0; k < args.length; k++) {
        var seen = new IdentityHashMap<Object, Boolean>();
        var stack = new ArrayList<Object[]>();
        stack.add(new Object[] {args[k], "arg" + k});
        while (!stack.isEmpty()) {
          var at = stack.remove(stack.size() - 1);
          Object object = at[0];
          String path = (String) at[1];
          if (object == null || !(isArray(object) || owned.contains(object.getClass())) || seen.put(object, true) != null) {
            continue;
          }
          if (!counts.containsKey(object)) {
            paths.put(object, path);
            order.add(object);
          }
          counts.merge(object, 1, Integer::sum);
          OwnState state = ownState(object, path);
          for (int i = state.cells().size() - 1; i >= 0; i--) {
            Cell cell = state.cells().get(i);
            if (!cell.primitive()) {
              stack.add(new Object[] {cell.value(), cell.path()});
            }
          }
        }
      }
      for (Object object : order) {
        if (counts.get(object) > 1) {
          overlap.add(ownState(object, paths.get(object)));
        }
      }
    }

    /** Compare only the overlapping object's own cells: primitives by value, references by identity, at the return. */
    public List<String> after() {
      var findings = new ArrayList<String>();
      for (OwnState state : overlap) {
        for (int i = 0; i < state.cells().size(); i++) {
          Cell cell = state.cells().get(i);
          Object now = state.fields() == null ? java.lang.reflect.Array.get(state.object(), i) : read(state.fields().get(i), state.object());
          boolean equal = cell.primitive() ? bits(cell.value()).equals(bits(now)) : cell.value() == now;
          if (!equal) {
            findings.add("rule 5: " + cell.path() + " changed in an object shared by call arguments");
            break;
          }
        }
      }
      return List.copyOf(findings);
    }

    /** The identity of the overlapping object owning this cell at entry, even if its path was rebound during the call. */
    public Object objectAtEntry(String cellPath) {
      for (OwnState state : overlap) {
        for (Cell cell : state.cells()) if (cell.path().equals(cellPath)) return state.object();
      }
      return null;
    }

    private static OwnState ownState(Object object, String path) {
      var cells = new ArrayList<Cell>();
      if (isArray(object)) {
        boolean primitive = object.getClass().getComponentType().isPrimitive();
        for (int i = 0; i < java.lang.reflect.Array.getLength(object); i++) {
          cells.add(new Cell(path + "[" + i + "]", java.lang.reflect.Array.get(object, i), primitive));
        }
        return new OwnState(object, null, List.copyOf(cells));
      }
      List<Field> fields = java.util.Arrays.stream(object.getClass().getDeclaredFields())
          .filter(f -> !Modifier.isStatic(f.getModifiers())).sorted(java.util.Comparator.comparing(Field::getName)).toList();
      for (Field field : fields) {
        cells.add(new Cell(path + "." + field.getName(), read(field, object), field.getType().isPrimitive()));
      }
      return new OwnState(object, fields, List.copyOf(cells));
    }

    private static Object read(Field field, Object object) {
      try {
        field.setAccessible(true);
        return field.get(object);
      } catch (ReflectiveOperationException | RuntimeException e) {
        // A missing cell is an error of this run, never an empty footprint or a quiet check.
        throw new IllegalStateException("cannot snapshot " + field.getDeclaringClass().getName() + "." + field.getName(), e);
      }
    }
  }

  private final Object[] args;
  private final Class<?> owner;
  private final Set<Integer> written;
  private final IdentityHashMap<Object, String> entry = new IdentityHashMap<>();
  private final IdentityHashMap<Object, String> staticsBefore = new IdentityHashMap<>();
  private final Object[] copies;
  private final Set<String> owned;
  private final Set<String> values;

  private HeapMonitor(Object[] args, Class<?> owner, List<Integer> writes, Set<String> owned, Set<String> values) {
    this.args = args;
    this.owner = owner;
    this.written = Set.copyOf(writes);
    this.copies = new Object[args.length];
    this.owned = Set.copyOf(owned);
    this.values = Set.copyOf(values);
  }

  /**
   * The snapshot before the call: the footprint of each argument and of the statics by identity, and a deep copy of each reference argument that
   * {@code writes} (the summary's written parameters) does not list.
   *
   * @param args the arguments as handed to the method (a {@code null} is a null reference)
   * @param owner the class whose static fields are the statics
   */
  public static HeapMonitor before(Object[] args, Class<?> owner, List<Integer> writes) {
    return before(args, owner, writes, Set.of());
  }

  public static HeapMonitor before(Object[] args, Class<?> owner, List<Integer> writes, Set<Class<?>> owned) {
    return before(args, owner, writes, owned, Set.of());
  }

  public static HeapMonitor before(Object[] args, Class<?> owner, List<Integer> writes, Set<Class<?>> owned, Set<Class<?>> values) {
    return beforeByName(args, owner, writes, classNames(owned), classNames(values));
  }

  static HeapMonitor beforeByName(Object[] args, Class<?> owner, List<Integer> writes, Set<String> owned, Set<String> values) {
    var m = new HeapMonitor(args, owner, writes, owned, values);
    for (int k = 0; k < args.length; k++) {
      if (m.tracked(args[k])) {
        m.walk(args[k], "arg" + k, m.entry);
      }
      if (m.comparable(args[k]) && !m.written.contains(k)) m.copies[k] = m.snapshot(args[k], new IdentityHashMap<>());
    }
    m.statics(owner, m.staticsBefore);
    return m;
  }

  /** Entry forest, disjointness from statics and freshness of generated inputs, before serialization erases identity. */
  public static List<String> inputViolations(Object[] args, Class<?> owner, Set<Class<?>> owned,
      IdentityHashMap<Object, Boolean> earlier) {
    return inputViolationsByName(args, owner, classNames(owned), earlier);
  }

  static List<String> inputViolationsByName(Object[] args, Class<?> owner, Set<String> owned,
      IdentityHashMap<Object, Boolean> earlier) {
    var m = new HeapMonitor(args, owner, List.of(), owned, Set.of());
    var all = new IdentityHashMap<Object, String>();
    var statics = new IdentityHashMap<Object, String>();
    var findings = new ArrayList<String>();
    for (int k = 0; k < args.length; k++) {
      if (m.tracked(args[k])) m.footprint(args[k], "arg" + k, all, m.entry, findings);
    }
    // Decoded arrays are fresh; only input objects can overlap statics or earlier inputs.
    if (m.entry.keySet().stream().allMatch(HeapMonitor::isArray)) return List.copyOf(findings);
    m.statics(owner, statics);
    for (var e : m.entry.entrySet()) {
      if (statics.containsKey(e.getKey())) findings.add("input " + e.getValue() + " is reachable from a static");
      if (earlier.containsKey(e.getKey())) findings.add("input " + e.getValue() + " reuses an earlier mutable object");
    }
    if (findings.isEmpty()) m.entry.keySet().forEach(o -> earlier.put(o, true));
    return List.copyOf(findings);
  }

  /**
   * The violations after the call, in rule order; empty when the heap is as the model assumes. {@code result} is the returned reference ({@code null} when
   * the method returned a scalar, nothing or a null reference, or threw): the arguments are judged after a throw as well.
   */
  public List<String> after(Object result) {
    var out = new ArrayList<String>();
    // Rule 1: every footprint is a tree, and no two overlap.
    var owners = new IdentityHashMap<Object, String>();
    var post = new IdentityHashMap<Object, String>();
    for (int k = 0; k < args.length; k++) {
      if (tracked(args[k])) {
        footprint(args[k], "arg" + k, owners, post, out);
      }
    }
    if (tracked(result)) {
      footprint(result, "result", owners, post, out);
    }
    // Rule 2: nothing of the footprints became reachable from a static.
    var staticsAfter = new IdentityHashMap<Object, String>();
    statics(owner, staticsAfter);
    for (var s : staticsAfter.entrySet()) {
      if (staticsBefore.containsKey(s.getKey())) {
        continue;
      }
      var where = post.containsKey(s.getKey()) ? post.get(s.getKey()) : entry.get(s.getKey());
      if (where != null) {
        out.add("rule 2: " + where + " became reachable from " + s.getValue() + " during the call");
      }
    }
    // Rule 3: the result is made of arrays that nothing could reach before the call.
    if (tracked(result)) {
      var seen = new IdentityHashMap<Object, String>();
      walk(result, "result", seen);
      for (var s : seen.entrySet()) {
        var before = entry.containsKey(s.getKey()) ? entry.get(s.getKey()) : staticsBefore.get(s.getKey());
        if (before != null) {
          out.add("rule 3: " + s.getValue() + " is the array that was reachable at entry as " + before);
        }
      }
    }
    // Rule 4: a parameter the summary says is unwritten is what it was.
    for (int k = 0; k < args.length; k++) {
      if (copies[k] != null) {
        var d = difference((Snapshot) copies[k], args[k], "arg" + k, new IdentityHashMap<>());
        if (d != null) {
          out.add("rule 4: " + d + ", and the summary says arg" + k + " is not written");
        }
      }
    }
    out.sort(String::compareTo);
    return out.stream().map(s -> s.replace('\t', ' ').replace('\n', ' ')).toList();
  }

  private static boolean isArray(Object o) {
    return o != null && o.getClass().isArray();
  }

  private boolean tracked(Object o) { return isArray(o) || o != null && owned.contains(o.getClass().getName()); }
  private boolean comparable(Object o) { return tracked(o) || o != null && values.contains(o.getClass().getName()); }

  private static Set<String> classNames(Set<Class<?>> classes) {
    return classes.stream().map(Class::getName).collect(java.util.stream.Collectors.toUnmodifiableSet());
  }

  private List<CallOverlap.Cell> cells(Object object, String path) {
    return CallOverlap.ownState(object, path).cells();
  }

  /** Only tracked children need traversal cells and paths; snapshots still read every element. */
  private List<CallOverlap.Cell> referenceCells(Object object, String path) {
    if (object instanceof Object[] array) {
      var children = new ArrayList<CallOverlap.Cell>();
      for (int i = 0; i < array.length; i++) {
        if (tracked(array[i])) children.add(new CallOverlap.Cell(path + "[" + i + "]", array[i], false));
      }
      return children;
    }
    if (isArray(object) && object.getClass().getComponentType().isPrimitive()) return List.of();
    return cells(object, path);
  }

  private static final class Snapshot {
    final Class<?> type;
    final List<Object> values = new ArrayList<>();
    Snapshot(Class<?> type) { this.type = type; }
  }

  private Snapshot snapshot(Object object, IdentityHashMap<Object, Snapshot> seen) {
    if (seen.containsKey(object)) return seen.get(object);
    var out = new Snapshot(object.getClass());
    seen.put(object, out);
    for (var cell : cells(object, "")) {
      out.values.add(comparable(cell.value()) ? snapshot(cell.value(), seen) : bits(cell.value()));
    }
    return out;
  }

  private String difference(Snapshot was, Object now, String path, IdentityHashMap<Snapshot, IdentityHashMap<Object, Boolean>> seen) {
    if (now == null || now.getClass() != was.type) return path + " changed type or became null";
    var pairs = seen.computeIfAbsent(was, ignored -> new IdentityHashMap<>());
    if (pairs.put(now, true) != null) return null;
    var current = cells(now, path);
    if (current.size() != was.values.size()) return path + " changed length";
    for (int k = 0; k < current.size(); k++) {
      var old = was.values.get(k);
      var cell = current.get(k);
      if (old instanceof Snapshot child) {
        String d = difference(child, cell.value(), cell.path(), seen);
        if (d != null) return d;
      } else if (!java.util.Objects.equals(old, bits(cell.value()))) {
        return cell.path() + " is " + cell.value() + " and was " + old;
      }
    }
    return null;
  }

  /** Every array below {@code root} (itself included) by identity, with the path it was first reached by; the elements of primitive arrays are not followed. */
  private void walk(Object root, String path, IdentityHashMap<Object, String> into) {
    if (into.containsKey(root)) {
      return;
    }
    into.put(root, path);
    for (var cell : referenceCells(root, path)) {
      if (tracked(cell.value())) walk(cell.value(), cell.path(), into);
    }
  }

  /**
   * Walks one footprint, recording each array in {@code owners} (across footprints) and in {@code post}: an array met twice inside the footprint is not
   * a tree, and one met in another footprint is shared with it.
   */
  private void footprint(Object root, String label, IdentityHashMap<Object, String> owners, IdentityHashMap<Object, String> post, List<String> out) {
    var mine = new IdentityHashMap<Object, String>();
    var stack = new ArrayList<Object[]>();   // {array, path}
    stack.add(new Object[] {root, label});
    while (!stack.isEmpty()) {
      var top = stack.remove(stack.size() - 1);
      var a = top[0];
      var path = (String) top[1];
      var again = mine.get(a);
      if (again != null) {
        out.add("rule 1: " + path + " is the array already reached as " + again + " (not a tree)");
        continue;
      }
      mine.put(a, path);
      var other = owners.get(a);
      if (other != null) {
        out.add("rule 1: " + path + " is the array of " + other + " (footprints are not disjoint)");
      } else {
        owners.put(a, path);
      }
      post.putIfAbsent(a, path);
      var children = referenceCells(a, path);
      for (int k = children.size() - 1; k >= 0; k--) {
        var cell = children.get(k);
        if (tracked(cell.value())) {
          stack.add(new Object[] {cell.value(), cell.path()});
        }
      }
    }
  }

  /** The arrays reachable from the reference-typed static fields declared by {@code owner}. */
  private void statics(Class<?> owner, IdentityHashMap<Object, String> into) {
    for (Field f : owner.getDeclaredFields()) {
      if (!Modifier.isStatic(f.getModifiers()) || f.getType().isPrimitive()) {
        continue;
      }
      try {
        f.setAccessible(true);
        var v = f.get(null);
        if (tracked(v)) {
          walk(v, "static " + owner.getName() + "." + f.getName(), into);
        }
      } catch (ReflectiveOperationException | RuntimeException e) {
        throw new IllegalStateException("cannot read static " + owner.getName() + "." + f.getName(), e);
      }
    }
  }

  /** An element for comparison by its bits ({@code 0.0} is not {@code -0.0}, {@code NaN} is {@code NaN}); the boxed class is part of it. */
  private static Object bits(Object e) {
    return switch (e) {
      case Float f -> "f" + Float.floatToRawIntBits(f);
      case Double d -> "d" + Double.doubleToRawLongBits(d);
      case null -> "null";
      default -> e;
    };
  }

  private static String codeHash;

  /**
   * Hash of all worker, monitor, builder, codec and scalar-input code; part of JVM and differential keys (PLAN §10.3).
   */
  public static synchronized String codeHash() {
    if (codeHash == null) {
      codeHash = computeCodeHash();   // the code of a running JVM does not change: read once, not once for each result that is keyed on it
    }
    return codeHash;
  }

  private static String computeCodeHash() {
    try {
      var md = MessageDigest.getInstance("SHA-256");
      for (var code : List.of(HeapMonitor.class, achates.value.ValueCodec.class, achates.verify.ScalarType.class)) {
      var location = Path.of(code.getProtectionDomain().getCodeSource().getLocation().toURI());
      if (Files.isDirectory(location)) {
        try (Stream<Path> s = Files.walk(location)) {
          for (var p : s.filter(Files::isRegularFile).sorted().toList()) {
            var rel = location.relativize(p).toString().replace('\\', '/');
            if (rel.endsWith(".class")) {
              add(md, rel, Files.readAllBytes(p));
            }
          }
        }
      } else {
        try (var jar = new JarFile(location.toFile())) {
          var entries = jar.stream().filter(e -> e.getName().endsWith(".class")).sorted(java.util.Comparator.comparing(java.util.jar.JarEntry::getName)).toList();
          for (var e : entries) {
            try (var in = jar.getInputStream(e)) {
              add(md, e.getName(), in.readAllBytes());
            }
          }
        }
      }
      }
      return HexFormat.of().formatHex(md.digest());
    } catch (URISyntaxException | NoSuchAlgorithmException e) {
      throw new IllegalStateException(e);
    } catch (IOException e) {
      throw new UncheckedIOException(e);
    }
  }

  private static void add(MessageDigest md, String name, byte[] bytes) {
    md.update((name + "\0" + bytes.length + "\0").getBytes(StandardCharsets.UTF_8));
    md.update(bytes);
  }
}
