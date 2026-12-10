package achates.fixture;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.regex.Pattern;

/**
 * Resolves the parts of a built fixture against its class files: the selectors (docs/fixture-format.md section 4), the
 * bound targets (9.2), the witnesses' existence and signature (8, 10) and the object inputs (9.1). It reads class files
 * and runs nothing.
 */
public final class Resolver {
  /** A judged method: the binary name of its class (slash-separated) and the method. */
  public record Entry(String cls, ClassFile.Method method) {
    /** {@code <package>.<Class>#<name>(<descriptor>)}. */
    public String id() {
      return cls.replace('/', '.') + "#" + method.name() + method.desc();
    }
  }

  /** The judged methods of one part; empty for a part that is not active. */
  public record Resolved(Part part, List<Entry> entries) {}

  private static final Pattern SHARED_RESULT = Pattern.compile("\\(Z\\)(?:[IJZ]|\\[[IJZBSC])");

  private final Fixture fixture;
  private final Path classDir;
  private final Map<String, ClassFile> classes = new HashMap<>();
  private final String primary;
  private final List<Entry> documentEntries;

  public Resolver(Fixture fixture, Path classDir) {
    this.fixture = fixture;
    this.classDir = classDir;
    try {
      this.documentEntries = fixture.document() ? DocumentFixture.entries(classDir) : List.of();
    } catch (IOException e) { throw new java.io.UncheckedIOException(e); }
    this.primary = fixture.document() ? documentEntries.getFirst().cls() : fixture.primary() != null ? fixture.primary() : kotlinPrimary(fixture, classDir);
  }

  /** The resolved primary class, including a Kotlin facade when the file has no class of its own. */
  public String primary() {
    return primary;
  }

  /**
   * The primary class of a Kotlin file (section 8): {@code <Name>} if the build has a class of that name, else the facade class
   * {@code <Name>Kt}. It is the first when the build has neither, so that the error names a class a person would look for.
   */
  private static String kotlinPrimary(Fixture f, Path classDir) {
    String stem = f.key().substring(f.key().lastIndexOf('/') + 1).replaceFirst("\\.[a-z]+$", "");
    String base = f.pkg().isEmpty() ? stem : f.pkg().replace('.', '/') + "/" + stem;
    return !Files.isRegularFile(classDir.resolve(base + ".class")) && Files.isRegularFile(classDir.resolve(base + "Kt.class")) ? base + "Kt" : base;
  }

  /** The class file of {@code binaryName}, or {@code null} if the build has none. */
  public ClassFile load(String binaryName) {
    executable();
    if (classes.containsKey(binaryName)) {
      return classes.get(binaryName);
    }
    Path f = classDir.resolve(binaryName + ".class");
    ClassFile c = null;
    if (Files.isRegularFile(f)) {
      try {
        c = ClassFile.parse(Files.readAllBytes(f));
      } catch (IOException e) {
        c = null;
      }
    }
    classes.put(binaryName, c);
    return c;
  }

  /** The binary name of {@code Class} as a selector or witness writes it (section 8). */
  String classOf(String cls) {
    if (cls == null) {
      return primary;
    }
    if (cls.indexOf('.') >= 0) {
      return cls.replace('.', '/');
    }
    return fixture.pkg().isEmpty() ? cls : fixture.pkg().replace('.', '/') + "/" + cls;
  }

  /** Resolves every part of {@code milestone} or earlier; errors go to {@code errors} with the file's path as written. */
  public List<Resolved> resolve(String shown, int milestone, List<FixtureError> errors) {
    if (fixture.document()) return resolveDocument(shown, milestone, errors);
    List<Resolved> out = new ArrayList<>();
    if (fixture.stop()) return out;
    if (load(primary) == null) {
      errors.add(new FixtureError(shown, 1, "no-primary-class", "the build has no class '" + primary.replace('/', '.') + "'"));
      return out;
    }
    for (Part p : fixture.header().parts()) {
      if (Milestone.isAfter(p.milestone(), milestone)) {
        out.add(new Resolved(p, List.of()));
        continue;
      }
      int before = errors.size();
      List<Entry> entries = select(shown, p, errors);
      if (errors.size() == before) {
        for (Entry e : entries) {
          checkBounds(shown, p, e, errors);
          checkObjectInputs(shown, p, e, errors);
        }
        checkWitnesses(shown, p, errors);
      }
      out.add(new Resolved(p, entries));
    }
    return out;
  }

  // ---- selectors --------------------------------------------------------------------------------------------------

  private List<Entry> select(String shown, Part p, List<FixtureError> errors) {
    ClassFile pc = load(primary);
    List<Entry> out = new ArrayList<>();
    if (p.selector() == null) {
      Set<String> witnessNames = new LinkedHashSet<>();
      for (Part.Witness w : p.witnesses()) {
        if (primary.equals(classOf(w.cls()))) {
          witnessNames.add(w.method());
        }
      }
      for (ClassFile.Method m : pc.methods()) {
        boolean hook = m.isStatic() && m.name().equals("gen") && m.desc().equals("(I)L" + primary + ";");   // section 9.1: an input hook is no entry
        if (m.name().startsWith("<") || m.isSyntheticOrBridge() || hook || m.isStatic() && witnessNames.contains(m.name())) {
          continue;
        }
        out.add(new Entry(primary, m));
      }
      if (out.isEmpty()) {
        errors.add(new FixtureError(shown, 1, "empty-entry", "the implicit entry has no method left: every method is a constructor, synthetic, a witness or the gen hook (section 4)"));
      }
      return out;
    }
    Selector s = Selector.parse(p.selector());
    String cls = classOf(s.cls());
    ClassFile c = load(cls);
    if (c == null) {
      errors.add(new FixtureError(shown, p.line(), "no-class", "selector '" + p.selector() + "': the build has no class '" + cls.replace('/', '.') + "'"));
      return out;
    }
    List<ClassFile.Method> hits = new ArrayList<>();
    for (ClassFile.Method m : c.methods()) {
      if (s.matchesName(m.name()) && (s.desc() == null || s.desc().equals(m.desc()))) {
        hits.add(m);
      }
    }
    if (hits.isEmpty()) {
      errors.add(new FixtureError(shown, p.line(), "no-method", "selector '" + p.selector() + "' matches no method of " + cls.replace('/', '.')));
    } else if (hits.size() > 1) {
      errors.add(
          new FixtureError(shown, p.line(), "ambiguous-selector",
              "selector '" + p.selector() + "' matches " + hits.size() + " methods of " + cls.replace('/', '.') + ": "
                  + hits.stream().map(m -> m.name() + m.desc()).toList() + "; write the descriptor"));
    } else {
      out.add(new Entry(cls, hits.get(0)));
    }
    return out;
  }

  // ---- bounds (section 9.2) ---------------------------------------------------------------------------------------

  private static long[] range(String type) {
    return switch (type) {
      case "B" -> new long[] {Byte.MIN_VALUE, Byte.MAX_VALUE};
      case "S" -> new long[] {Short.MIN_VALUE, Short.MAX_VALUE};
      case "C" -> new long[] {0, Character.MAX_VALUE};
      case "I" -> new long[] {Integer.MIN_VALUE, Integer.MAX_VALUE};
      case "J" -> new long[] {Long.MIN_VALUE, Long.MAX_VALUE};
      case "Z" -> new long[] {0, 1};
      default -> null;
    };
  }

  /** The 0-based position of the parameter that a bound's name ({@code #<i>}, or a name from the debug information) names in {@code m}, or -1. */
  public static int paramIndex(ClassFile.Method m, String name) {
    if (name.startsWith("#")) {
      String digits = name.substring(1);
      int index = digits.isEmpty() || digits.length() > 6 || !digits.chars().allMatch(c -> c >= '0' && c <= '9') ? -1 : Integer.parseInt(digits);
      return index >= m.paramTypes().size() ? -1 : index;
    }
    return m.paramNames().indexOf(name);
  }

  private void checkBounds(String shown, Part p, Entry e, List<FixtureError> errors) {
    executable();
    for (Part.Bound b : p.bounds()) {
      BoundError error = checkBound(e, b);
      if (error != null) {
        errors.add(new FixtureError(shown, p.line(), error.rule(), error.message()));
      }
    }
  }

  /** A bound that does not hold on its method: the rule ({@code bound-target} or {@code bound-range}) and the message of the build check (9.2, "Checks"). */
  public record BoundError(String rule, String message) {}

  /**
   * The build checks of 9.2 for one bound of {@code e}: the target exists, is of the kind its form needs, and {@code lo..hi} lies inside the type and holds
   * two values at least. {@code null} when it does. The corpus harness ({@code achates eval-corpus}) applies the same checks to the bounds of
   * {@code realworld/libs.toml}, which have no part to carry them.
   */
  public static BoundError checkBound(Entry e, Part.Bound b) {
    List<String> types = e.method().paramTypes();
    String target = b.target();
    boolean len = target.startsWith("len(");
    boolean elem = target.startsWith("elem(");
    String name = len ? target.substring(4, target.length() - 1)
        : elem ? target.substring(5, target.length() - 1) : target;
    int index = paramIndex(e.method(), name);
    String where = " in " + e.id();
    if (index < 0) {
      return new BoundError("bound-target", "bound '" + target + "': no such parameter" + where + " (names come from -g; use #<i> when there are none)");
    }
    String type = types.get(index);
    long[] r;
    if (len) {
      if (!type.startsWith("[")) {
        return new BoundError("bound-target", "bound '" + target + "': '" + name + "' is not an array" + where);
      }
      r = new long[] {0, Integer.MAX_VALUE};
    } else if (elem) {
      String base = type.substring(type.lastIndexOf('[') + 1);
      r = type.startsWith("[") && !base.equals("Z") ? range(base) : null;
      if (r == null) {
        return new BoundError("bound-target", "bound '" + target + "': '" + name + "' has type " + type + ", not an array of byte, short, char, int or long" + where);
      }
    } else {
      r = range(type);
      if (r == null) {
        return new BoundError("bound-target", "bound '" + target + "': '" + name + "' has type " + type + ", not a primitive integer" + where);
      }
    }
    if (b.lo() < r[0] || b.hi() > r[1]) {
      return new BoundError("bound-range", "bound '" + target + " in " + b.lo() + ".." + b.hi() + "' is outside " + r[0] + ".." + r[1] + where);
    }
    if (b.lo() == b.hi()) {
      return new BoundError("bound-range", "bound '" + target + "' holds one value; it needs at least two" + where);
    }
    return null;
  }

  // ---- object inputs (section 9.1) --------------------------------------------------------------------------------

  private void checkObjectInputs(String shown, Part p, Entry e, List<FixtureError> errors) {
    executable();
    if (!p.accept()) {
      return;
    }
    List<String> needs = new ArrayList<>();
    if (!e.method().isStatic() && !e.method().name().equals("<init>")) {
      needs.add(e.cls());
    }
    for (String t : e.method().paramTypes()) {
      if (t.startsWith("L") && load(t.substring(1, t.length() - 1)) != null) {
        needs.add(t.substring(1, t.length() - 1));
      }
    }
    for (String cls : needs) {
      ClassFile c = load(cls);
      boolean hook = false;
      boolean noArg = false;
      for (ClassFile.Method m : c.methods()) {
        hook |= m.name().equals("gen") && m.isStatic() && m.desc().equals("(I)L" + cls + ";");
        noArg |= m.name().equals("<init>") && m.desc().equals("()V");
      }
      if (!hook && !noArg) {
        errors.add(
            new FixtureError(shown, p.line(), "object-input",
                cls.replace('/', '.') + " needs 'static " + cls.substring(cls.lastIndexOf('/') + 1) + " gen(int seed)' or a constructor with no parameters, for the inputs of "
                    + e.id() + " (section 9.1)"));
      }
    }
  }

  // ---- witnesses (section 8) --------------------------------------------------------------------------------------

  /** A witness after resolution: the kind it is for, its class (binary name) and its method. */
  public record Witness(String kind, String cls, ClassFile.Method method) {}

  /** The witnesses of {@code p} that resolved; reports the ones that did not. */
  public List<Witness> witnesses(String shown, Part p, List<FixtureError> errors) {
    executable();
    List<Witness> out = new ArrayList<>();
    String only = p.evidence().stream().filter(ReasonCodes::needsWitness).findFirst().orElse(null);
    for (Part.Witness w : p.witnesses()) {
      String kind = w.kind() != null ? w.kind() : only;
      String cls = classOf(w.cls());
      ClassFile c = load(cls);
      String text = w.cls() + "#" + w.method();
      if (c == null) {
        errors.add(new FixtureError(shown, p.line(), "witness-missing", "witness '" + text + "': the build has no class '" + cls.replace('/', '.') + "'"));
        continue;
      }
      List<ClassFile.Method> hits = c.methods().stream().filter(m -> m.name().equals(w.method()) && m.isStatic()).toList();
      if (hits.size() != 1) {
        errors.add(
            new FixtureError(shown, p.line(), "witness-missing",
                "witness '" + text + "': " + (hits.isEmpty() ? "no static method" : "several static methods") + " of that name (section 8)"));
        continue;
      }
      ClassFile.Method m = hits.get(0);
      boolean ok = kind.equals(ReasonCodes.SHARED_VS_COPIED) ? SHARED_RESULT.matcher(m.desc()).matches() : m.desc().equals("()V");
      if (!ok) {
        errors.add(
            new FixtureError(shown, p.line(), "witness-signature",
                "witness '" + text + "' has descriptor " + m.desc() + "; a " + kind + " witness is "
                    + (kind.equals(ReasonCodes.SHARED_VS_COPIED) ? "'static int|long|boolean|<array of those> run(boolean shared)'" : "'static void run()'")
                    + " (section 8)"));
        continue;
      }
      out.add(new Witness(kind, cls, m));
    }
    return out;
  }

  private void checkWitnesses(String shown, Part p, List<FixtureError> errors) {
    witnesses(shown, p, errors);
  }

  private void executable() {
    if (!fixture.executable()) {
      throw new IllegalArgumentException("a " + (fixture.document() ? "document" : "stop") + " fixture has no class files");
    }
  }

  private List<Resolved> resolveDocument(String shown, int milestone, List<FixtureError> errors) {
    List<Resolved> out = new ArrayList<>();
    for (Part p : fixture.header().parts()) {
      List<Entry> hits = List.of();
      if (Milestone.isAtMost(p.milestone(), milestone)) {
        Selector s = Selector.parse(p.selector());
        hits = documentEntries.stream().filter(e -> e.cls().equals(classOf(s.cls())) && s.matchesName(e.method().name())
            && (s.desc() == null || s.desc().equals(e.method().desc()))).toList();
        if (hits.size() != 1) errors.add(new FixtureError(shown, p.line(), hits.isEmpty() ? "no-method" : "ambiguous-selector",
            "selector '" + p.selector() + "' matches " + hits.size() + " methods in the document index"));
      }
      out.add(new Resolved(p, hits));
    }
    return out;
  }
}
