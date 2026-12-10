package achates.jvmrun;

import achates.value.ClassTable;
import achates.value.ValueType;
import achates.verify.ScalarType;
import java.lang.reflect.Array;
import java.lang.reflect.Constructor;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Modifier;
import java.util.IdentityHashMap;
import java.util.Optional;
import sun.reflect.ReflectionFactory;

/**
 * The object builder of docs/fixture-format.md 9.1. A table must contain only the checker's supported class types.
 *
 * <p>With {@code withoutConstructors} (the corpus harness's option, {@link RunShape#withoutConstructors()}; fixtures never set it) a class that has
 * neither a {@code gen(int)} hook nor a no-argument constructor is allocated without running any constructor of its own and its fields are then set as
 * for any class, so the constructor's absence is no reason to skip the class: every field it declares is overwritten (docs/ir-spec.md 2.6). The facility is
 * {@link ReflectionFactory#newConstructorForSerialization}, with {@code Object}'s constructor as the one to run: the class is initialised and allocated,
 * and the library's constructors, which may throw or loop for an effect the generator overwrites, never run.
 *
 * <p>A node of a closed class tree (docs/value-format.md section 15) is built as one of its variants. If the node declares a
 * {@code static N gen(int)} hook, that is rule 1 of 9.1; the object it returns must be of exactly one variant of the node. Otherwise
 * the seed picks the variant, {@code seed mod n} in the order of {@link ClassTable#variants}, so successive seeds take the variants in turn,
 * and that variant is built by the ordinary rules (its own hook, else its no-argument constructor). A node-typed field is built the same
 * way from its field seed.
 */
public final class ObjectInputs {
  private record OwnedNames(java.util.Set<String> values) {}

  public static final int MAX_DEPTH = 3;
  private static final int[] LENGTHS = {1, 2, 4, 8};
  private final ClassTable classes;
  private final ClassLoader loader;
  private final java.util.Set<String> owned;
  private final boolean withoutConstructors;
  private final IdentityHashMap<Object, Boolean> earlier = new IdentityHashMap<>();
  private final IdentityHashMap<Object, Boolean> roots = new IdentityHashMap<>();
  /** The class that built the root of the input being made: the class whose statics the root must not reach. */
  private Class<?> rootBuilder;

  public ObjectInputs(ClassTable classes, ClassLoader loader) {
    this(classes, loader, java.util.Set.of());
  }

  public ObjectInputs(ClassTable classes, ClassLoader loader, java.util.Set<Class<?>> owned) {
    this(classes, loader, owned, false);
  }

  public ObjectInputs(ClassTable classes, ClassLoader loader, java.util.Set<Class<?>> owned, boolean withoutConstructors) {
    this(classes, loader, new OwnedNames(
        owned.stream().map(Class::getName).collect(java.util.stream.Collectors.toUnmodifiableSet())), withoutConstructors);
  }

  private ObjectInputs(ClassTable classes, ClassLoader loader, OwnedNames owned, boolean withoutConstructors) {
    this.classes = classes;
    this.loader = loader;
    this.owned = java.util.Set.copyOf(owned.values());
    this.withoutConstructors = withoutConstructors;
  }

  static ObjectInputs withOwnedNames(ClassTable classes, ClassLoader loader, java.util.Set<String> owned,
      boolean withoutConstructors) {
    return new ObjectInputs(classes, loader, new OwnedNames(owned), withoutConstructors);
  }

  /**
   * Build one fresh input: the declared class's gen(int) hook first, otherwise its no-argument constructor and reflected fields.
   * Empty means the depth bound or an unmarked null field prevents satisfying nonnull; a bad hook or missing builder is a fixture error.
   * Runtime classes and root freshness are checked before any target runs; the supplied checker-owned set also enables footprint checks.
   */
  public Optional<Object> build(ValueType.Obj type, int seed) throws JvmRunException {
    try {
      rootBuilder = null;
      Object object = object(type, seed, 1);
      if (object == null) {
        return Optional.empty();
      }
      boolean nonnull = validate(object, javaClass(type), new IdentityHashMap<>());
      if (roots.put(object, true) != null) throw new IllegalArgumentException("builder reused an earlier root for " + type.name());
      var errors = HeapMonitor.inputViolationsByName(new Object[] {object}, rootBuilder, owned, earlier);
      if (!errors.isEmpty()) throw new IllegalArgumentException(String.join("; ", errors));
      return nonnull ? Optional.of(object) : Optional.empty();
    } catch (ReflectiveOperationException | RuntimeException e) {
      Throwable why = e instanceof InvocationTargetException invocation ? invocation.getCause() : e;
      throw new JvmRunException("object input " + type.name() + ": " + why, why);
    }
  }

  private Object object(ValueType.Obj type, int seed, int depth) throws ReflectiveOperationException {
    Class<?> declared = javaClass(type);
    try {
      var gen = declared.getDeclaredMethod("gen", int.class);
      if (Modifier.isStatic(gen.getModifiers()) && gen.getReturnType() == declared) {
        gen.setAccessible(true);
        Object value = gen.invoke(null, seed);
        if (value == null) {
          throw new IllegalArgumentException("gen returned null for " + declared.getName());
        }
        if (depth == 1) {
          rootBuilder = declared;
        }
        return value;
      }
    } catch (NoSuchMethodException e) {
      // No hook of the required signature: the default builder is the next rule (for a node, its variant's).
    }
    if (classes.isNode(type)) {
      // A node is abstract and has no zero object: one of its variants, in turn, built by the variant's own rules.
      var variants = classes.variants(type);
      return object(new ValueType.Obj(variants.get(Math.floorMod(seed, variants.size()))), seed, depth);
    }
    if (depth > MAX_DEPTH) {
      return null;
    }
    if (depth == 1) {
      rootBuilder = declared;
    }
    Constructor<?> ctor;
    try {
      ctor = declared.getDeclaredConstructor();
    } catch (NoSuchMethodException e) {
      if (!withoutConstructors) {
        throw e;
      }
      // The corpus option: no hook and no no-argument constructor; only Object's constructor runs, and every declared field is set below.
      ctor = ReflectionFactory.getReflectionFactory().newConstructorForSerialization(declared, Object.class.getDeclaredConstructor());
    }
    ctor.setAccessible(true);
    Object value = ctor.newInstance();
    int i = 0;
    for (ClassTable.Field field : classes.fields(type)) {
      var reflected = declared.getDeclaredField(field.name());
      reflected.setAccessible(true);
      int fieldSeed = seed + i++;
      Object contents = field.nullable() && Math.floorMod(fieldSeed, 2) == 0 ? null
          : value(field.type(), fieldSeed, depth + 1, field.unsigned());
      if (contents == null && !field.nullable()) {
        return null;
      }
      reflected.set(value, contents);
    }
    return value;
  }

  private Object value(ValueType type, int seed, int depth, boolean unsigned) throws ReflectiveOperationException {
    if (type instanceof ValueType.Obj object) {
      return object(object, seed, depth);
    }
    if (type instanceof ValueType.Array array) {
      int length = LENGTHS[Math.floorMod(seed, LENGTHS.length)];
      Object value = Array.newInstance(javaClass(array.element()), length);
      for (int k = 0; k < length; k++) {
        Array.set(value, k, value(array.element(), seed + k, depth, false));
      }
      return value;
    }
    var primitive = (ValueType.Prim) type;
    var scalar = ScalarType.ofDescriptor(primitive.descriptor().charAt(0));
    long[] edges = unsigned ? scalar.unsignedEdges() : scalar.edges();
    long v = edges[Math.floorMod(seed, edges.length)];
    return switch (primitive) {
      case BOOLEAN -> v != 0;
      case BYTE -> (byte) v;
      case SHORT -> (short) v;
      case CHAR -> (char) v;
      case INT -> (int) v;
      case LONG -> v;
    };
  }

  private Class<?> javaClass(ValueType type) throws ClassNotFoundException {
    return switch (type) {
      case ValueType.Obj object -> Class.forName(object.name(), true, loader);
      case ValueType.Array array -> javaClass(array.element()).arrayType();
      case ValueType.Prim primitive -> switch (primitive) {
        case BOOLEAN -> boolean.class;
        case BYTE -> byte.class;
        case SHORT -> short.class;
        case CHAR -> char.class;
        case INT -> int.class;
        case LONG -> long.class;
      };
    };
  }

  private boolean validate(Object object, Class<?> declared, IdentityHashMap<Object, Boolean> seen) throws ReflectiveOperationException {
    if (object == null) {
      return false;
    }
    if (!exact(object, declared)) {
      throw new IllegalArgumentException("expected " + (isNode(declared) ? "a variant of node " : "declared class ") + declared.getName()
          + ", got " + object.getClass().getName());
    }
    if (seen.put(object, true) != null) {
      return true;
    }
    boolean nonnull = true;
    if (declared.isArray()) {
      if (!declared.getComponentType().isPrimitive()) {
        for (int k = 0; k < Array.getLength(object); k++) {
          // Always visit every field/element: a null earlier in the graph must not hide a subclass later in it.
          nonnull &= validate(Array.get(object, k), declared.getComponentType(), seen);
        }
      }
    } else {
      // The fields are the ones of the class the object has: for a node, its variant's.
      Class<?> actual = object.getClass();
      for (ClassTable.Field field : classes.fields(new ValueType.Obj(actual.getName()))) {
        if (!(field.type() instanceof ValueType.Prim)) {
          var reflected = actual.getDeclaredField(field.name());
          reflected.setAccessible(true);
          Object contents = reflected.get(object);
          if (contents != null || !field.nullable()) nonnull &= validate(contents, reflected.getType(), seen);
        }
      }
    }
    return nonnull;
  }

  private boolean isNode(Class<?> declared) {
    return !declared.isArray() && !declared.isPrimitive() && classes.isNode(declared.getName());
  }

  /**
   * Whether the object is of the declared class itself (docs/fixture-format.md 9.1), or, for a node, of exactly one of its variants:
   * never of a subclass, an anonymous or hidden class, or the node itself.
   */
  private boolean exact(Object object, Class<?> declared) throws ClassNotFoundException {
    if (isNode(declared)) {
      for (var variant : classes.variants(new ValueType.Obj(declared.getName()))) {
        if (Class.forName(variant, true, loader) == object.getClass()) {
          return true;
        }
      }
      return false;
    }
    return object.getClass() == declared;
  }
}
