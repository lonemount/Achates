package achates.value;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Optional;

/**
 * The classes whose objects the format carries (docs/value-format.md section 5): for each class its name and its instance
 * fields in the order the class declares them. A caller builds it from the class records of a document
 * ({@code docs/ir-spec.md} 2.6), so this module needs no IR.
 *
 * <p>A table holds every class it is given, also one that no value can be read for. A class is <em>codable</em> when it is of
 * kind {@code final} or {@code class} (both are coded the same way, M4-leaf), its name and its field names are ASCII
 * identifiers, and every field is codable: a {@code Z}, {@code B}, {@code S}, {@code C}, {@code I} or {@code J}; an array of
 * them; or an object of a codable class of the table. {@code F}, {@code D}, a class that the table lacks (the JDK's
 * {@code String}, say), an abstract class, an interface and an array of objects make a class not codable. A descriptor that
 * names a class that is not codable is {@link ErrorCode#UNSUPPORTED_TYPE}.
 *
 * <p>A <em>node</em> of a closed class tree (section 15) is the one abstract class that is codable: a {@linkplain Layout#sealed() sealed}
 * layout of kind {@code abstract} that declares no field and whose permitted list is non-empty and names only codable final classes and
 * codable nodes. A value of a node is a {@link Datum.Obj} that carries the class of its variant ({@link Datum.Obj#variant()}); the {@linkplain #variants variants} of a node are the final
 * classes below it.
 */
public final class ClassTable {
  /** The table with no class: every class descriptor is unsupported. */
  public static final ClassTable EMPTY = new ClassTable(List.of());

  /** The kinds of {@code docs/ir-spec.md} 2.6. */
  public enum Kind {
    FINAL("final"),
    CLASS("class"),
    ABSTRACT("abstract"),
    INTERFACE("interface");

    private final String id;

    Kind(String id) {
      this.id = id;
    }

    /** The spelling of the class record. */
    public String id() {
      return id;
    }

    /** The kind that a class record spells. */
    public static Kind byId(String id) {
      for (var k : values()) {
        if (k.id.equals(id)) {
          return k;
        }
      }
      throw new IllegalArgumentException("unknown class kind: " + id);
    }
  }

  /** An instance field: its name, JVM descriptor ({@code Lp/B;} with slashes) and IR input flags. */
  public record FieldDecl(String name, String descriptor, boolean nullable, boolean unsigned) {
    public FieldDecl(String name, String descriptor) { this(name, descriptor, false, false); }
  }

  /**
   * A class: its binary name with dots ({@code p.Outer$Inner}), its kind and its fields in declaration order. A node of a closed class tree
   * ({@code docs/ir-spec.md} 2.6.1) is {@code sealed} and holds its permitted list, in the order of the class record; every other class has
   * neither.
   */
  public record Layout(String name, Kind kind, List<FieldDecl> fields, boolean sealed, List<String> permitted) {
    public Layout {
      fields = List.copyOf(fields);
      permitted = List.copyOf(permitted);
      if (!sealed && !permitted.isEmpty()) {
        throw new IllegalArgumentException("class " + name + " has a permitted list and no mark");
      }
    }

    /** A class that is not a node. */
    public Layout(String name, Kind kind, List<FieldDecl> fields) {
      this(name, kind, fields, false, List.of());
    }
  }

  /** A field of a codable class with its type resolved. */
  public record Field(String name, ValueType type, boolean nullable, boolean unsigned) {
    public Field(String name, ValueType type) { this(name, type, false, false); }
  }

  private final Map<String, Layout> layouts = new LinkedHashMap<>();
  private final Map<String, List<Field>> fields = new HashMap<>();
  private final Map<String, String> why = new HashMap<>();
  /** The variants of each codable node, flattened depth first through the permitted lists (docs/naming.md, "Closed class trees"). */
  private final Map<String, List<String>> variants = new HashMap<>();

  /** A table of these classes. Two classes of one name, or two fields of one name in a class, are an {@link IllegalArgumentException}. */
  public ClassTable(List<Layout> classes) {
    for (var c : classes) {
      if (layouts.put(c.name(), c) != null) {
        throw new IllegalArgumentException("class " + c.name() + " twice");
      }
      var seen = new java.util.HashSet<String>();
      for (var f : c.fields()) {
        if (!seen.add(f.name())) {
          throw new IllegalArgumentException("field " + f.name() + " twice in " + c.name());
        }
      }
    }
    resolve();
  }

  /** The codable classes are the greatest set in which every class passes its own checks and has only codable fields. */
  private void resolve() {
    var direct = new HashMap<String, String>();
    var refs = new HashMap<String, List<String>>();
    for (var c : layouts.values()) {
      var reason = own(c, refs);
      if (reason != null) {
        direct.put(c.name(), reason);
      }
    }
    why.putAll(direct);
    boolean changed = true;
    while (changed) {
      changed = false;
      for (var c : layouts.values()) {
        if (why.containsKey(c.name())) {
          continue;
        }
        for (var r : refs.get(c.name())) {
          if (!layouts.containsKey(r) || why.containsKey(r)) {
            why.put(c.name(), "a " + (c.sealed() ? "permitted" : "field's") + " class " + r + " is not codable: "
                + (layouts.containsKey(r) ? why.get(r) : "not in the table"));
            changed = true;
            break;
          }
          if (c.sealed() && !layouts.get(r).sealed() && layouts.get(r).kind() != Kind.FINAL) {
            why.put(c.name(), "the permitted class " + r + " is neither final nor a node");
            changed = true;
            break;
          }
        }
        if (!why.containsKey(c.name()) && c.sealed() && leaves(c.name()).isEmpty()) {
          why.put(c.name(), "the node has no variant");
          changed = true;
        }
      }
    }
    for (var c : layouts.values()) {
      if (!why.containsKey(c.name())) {
        if (c.sealed()) {
          variants.put(c.name(), List.copyOf(leaves(c.name())));
          continue;
        }
        var list = new ArrayList<Field>();
        for (var f : c.fields()) {
          list.add(new Field(f.name(), type(f.descriptor()), f.nullable(), f.unsigned()));
        }
        fields.put(c.name(), List.copyOf(list));
      }
    }
  }

  /** The final classes below {@code node} in the order of a depth-first walk through the permitted lists; a name met again is not met twice. */
  private List<String> leaves(String node) {
    var out = new ArrayList<String>();
    collect(node, new java.util.HashSet<>(), out);
    return out;
  }

  private void collect(String name, java.util.Set<String> seen, List<String> out) {
    var layout = layouts.get(name);
    if (layout == null || !seen.add(name)) {
      return;
    }
    if (layout.sealed()) {
      for (var p : layout.permitted()) {
        collect(p, seen, out);
      }
    } else {
      out.add(name);
    }
  }

  /** Why {@code c} is not codable by what it holds itself, or {@code null}; the classes of its fields, or of its permitted list, go to {@code refs}. */
  private static String own(Layout c, Map<String, List<String>> refs) {
    var classes = new ArrayList<String>();
    refs.put(c.name(), classes);
    if (c.sealed()) {
      if (c.kind() != Kind.ABSTRACT) {
        return "a " + c.kind().id() + " class is no node: a node is abstract";
      }
      if (!identifiers(c.name())) {
        return "the name is not an ASCII binary name";
      }
      if (!c.fields().isEmpty()) {
        return "a node declares the instance field " + c.fields().get(0).name();
      }
      if (c.permitted().isEmpty()) {
        return "a node has a permitted list of at least one class";
      }
      if (new java.util.HashSet<>(c.permitted()).size() != c.permitted().size()) {
        return "the permitted list names a class twice";
      }
      classes.addAll(c.permitted());
      return null;
    }
    if (c.kind() == Kind.ABSTRACT || c.kind() == Kind.INTERFACE) {
      return "a " + c.kind().id() + " class has no object of its own";
    }
    if (!identifiers(c.name())) {
      return "the name is not an ASCII binary name";
    }
    for (var f : c.fields()) {
      if (!Datum.Obj.isName(f.name())) {
        return "field " + f.name() + ": the name is not an ASCII identifier";
      }
      var d = f.descriptor();
      int dims = 0;
      while (dims < d.length() && d.charAt(dims) == '[') {
        dims++;
      }
      var base = d.substring(dims);
      if (dims > ValueType.MAX_DIMENSIONS) {
        return "field " + f.name() + ": an array of " + dims + " dimensions";
      }
      if (base.length() == 1 && "ZBSCIJ".indexOf(base.charAt(0)) >= 0) {
        continue;
      }
      if (dims == 0 && base.length() > 2 && base.charAt(0) == 'L' && base.endsWith(";") && base.indexOf('.') < 0) {
        classes.add(base.substring(1, base.length() - 1).replace('/', '.'));
        continue;
      }
      return "field " + f.name() + ": the type " + d + " is not read in achates-value/0.1";
    }
    return null;
  }

  private ValueType type(String descriptor) {
    int dims = 0;
    while (descriptor.charAt(dims) == '[') {
      dims++;
    }
    var base = descriptor.substring(dims);
    ValueType t;
    if (base.charAt(0) == 'L') {
      t = new ValueType.Obj(base.substring(1, base.length() - 1).replace('/', '.'));
    } else {
      try {
        t = ValueType.ofDescriptor(base);
      } catch (ValueFormatException e) {
        throw new IllegalStateException(e);
      }
    }
    for (int k = 0; k < dims; k++) {
      t = new ValueType.Array(t);
    }
    return t;
  }

  private static boolean identifiers(String name) {
    return Outcome.Threw.isClassName(name);
  }

  /** Whether the table has a class of this binary name (dots), codable or not. */
  public boolean has(String name) {
    return layouts.containsKey(name);
  }

  /** The reason the class is not codable, or empty when it is codable; {@code "not in the table"} for a class the table lacks. */
  public Optional<String> refusal(String name) {
    if (!layouts.containsKey(name)) {
      return Optional.of("the class is not in the table");
    }
    return Optional.ofNullable(why.get(name));
  }

  /** The fields of a codable class that is not a node, in declaration order. */
  public List<Field> fields(ValueType.Obj type) {
    var f = fields.get(type.name());
    if (f == null) {
      throw new IllegalArgumentException(type.name() + (isNode(type.name())
          ? " is a node: its value holds the fields of one of its variants" : " is not a codable class of the table"));
    }
    return f;
  }

  /** Whether the table has a codable node of this binary name: its value is {@code null} or a {@link Datum.Obj} with the class of a variant. */
  public boolean isNode(String name) {
    return variants.containsKey(name);
  }

  /** Whether this type is a codable node of the table. */
  public boolean isNode(ValueType.Obj type) {
    return isNode(type.name());
  }

  /**
   * The variants of a codable node, as binary names, in the order of a depth-first walk through the permitted lists, intermediate nodes
   * included in place (docs/naming.md, "Closed class trees"): the order in which the input builder takes them in turn.
   */
  public List<String> variants(ValueType.Obj node) {
    var v = variants.get(node.name());
    if (v == null) {
      throw new IllegalArgumentException(node.name() + " is not a codable node of the table");
    }
    return v;
  }

  /** The object of this class that has these values, one per field in declaration order: the order a writer must give. */
  public Datum.Obj object(ValueType.Obj type, List<? extends Datum> values) {
    var f = fields(type);
    if (f.size() != values.size()) {
      throw new IllegalArgumentException(type.name() + " has " + f.size() + " fields, " + values.size() + " values given");
    }
    var members = new ArrayList<Datum.Obj.Member>();
    for (int k = 0; k < f.size(); k++) {
      members.add(new Datum.Obj.Member(f.get(k).name(), values.get(k)));
    }
    return new Datum.Obj(members);
  }

  /** The value of {@code node} that stands for an object of the variant {@code variant}, which has these values, one per field in declaration order. */
  public Datum.Obj variant(ValueType.Obj node, String variant, List<? extends Datum> values) {
    if (!variants(node).contains(variant)) {
      throw new IllegalArgumentException(variant + " is no variant of " + node.name());
    }
    return object(new ValueType.Obj(variant), values).asVariant(variant);
  }
}
