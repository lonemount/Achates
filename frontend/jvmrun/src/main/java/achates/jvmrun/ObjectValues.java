package achates.jvmrun;

import achates.value.*;
import java.lang.reflect.*;
import java.util.*;

/** Reflection crossings for the codec; no internal allocation and no inherited state. */
final class ObjectValues {
  private final ClassTable classes;
  private final ClassLoader loader;
  private final ObjectInputs inputs;
  private final boolean withoutConstructors;
  private final Map<String, Integer> seeds = new HashMap<>();

  ObjectValues(RunShape shape, ClassLoader loader) {
    this.classes = shape.classes();
    this.loader = loader;
    this.withoutConstructors = shape.withoutConstructors();
    this.inputs = ObjectInputs.withOwnedNames(classes, loader, shape.ownedClassNames(), withoutConstructors);
  }

  Datum generate(ValueType.Obj type, int seed) throws JvmRunException {
    var built = inputs.build(type, seed);
    if (built.isEmpty()) return null;
    Datum datum = from(built.get(), type);
    seeds.putIfAbsent(key(datum, type), seed);
    return datum;
  }

  private static String key(Datum datum, ValueType type) {
    return type.descriptor() + ValueCodec.encodeInput(List.of(datum));
  }

  Class<?> javaClass(ValueType type) throws ClassNotFoundException {
    if (type instanceof ValueType.Obj obj) return Class.forName(obj.name(), true, loader);
    if (type instanceof ValueType.Array array) return javaClass(array.element()).arrayType();
    return switch ((ValueType.Prim) type) {
      case BOOLEAN -> boolean.class;
      case BYTE -> byte.class;
      case SHORT -> short.class;
      case CHAR -> char.class;
      case INT -> int.class;
      case LONG -> long.class;
    };
  }

  Object to(Datum datum, ValueType type) throws ReflectiveOperationException, JvmRunException {
    if (datum instanceof Datum.Null) return null;
    if (datum instanceof Datum.Arr array) {
      var element = ((ValueType.Array) type).element();
      Object out = Array.newInstance(javaClass(element), array.elements().size());
      for (int k = 0; k < array.elements().size(); k++) Array.set(out, k, to(array.elements().get(k), element));
      return out;
    }
    if (!(type instanceof ValueType.Obj object)) return WorkerMain.toJava(datum, type);
    Integer seed = seeds.get(key(datum, type));
    if (seed != null) {
      Object out = inputs.build(object, seed).orElseThrow(() -> new JvmRunException("object hook no longer satisfies nonnull: " + object.name()));
      if (!from(out, type).equals(datum)) throw new JvmRunException("object hook is not deterministic: " + object.name());
      return out;
    }
    // A value of a node is built as the variant it names: the class is part of the value, never inferred from its fields.
    ValueType.Obj concrete = object;
    Datum.Obj data;
    if (!(datum instanceof Datum.Obj plain)) {
      throw new JvmRunException("a value of " + object.name() + " is not an object: " + datum);
    } else if (classes.isNode(object)) {
      if (plain.variant() == null || !classes.variants(object).contains(plain.variant())) {
        throw new JvmRunException("a value of node " + object.name() + " must be a variant of it: " + datum);
      }
      concrete = new ValueType.Obj(plain.variant());
      data = plain.asVariantless();
    } else if (plain.variant() != null) {
      throw new JvmRunException("a value of " + object.name() + ", which is no node, carries the class " + plain.variant());
    } else {
      data = plain;
    }
    Class<?> declared = javaClass(concrete);
    var values = new ArrayList<Object>();
    var types = new ArrayList<Class<?>>();
    for (var field : classes.fields(concrete)) {
      values.add(to(data.get(field.name()), field.type()));
      types.add(javaClass(field.type()));
    }
    Object out;
    if (declared.isRecord()) {
      var ctor = declared.getDeclaredConstructor(types.toArray(Class<?>[]::new));
      ctor.setAccessible(true);
      out = ctor.newInstance(values.toArray());
    } else {
      try {
        var ctor = declared.getDeclaredConstructor();
        ctor.setAccessible(true);
        out = ctor.newInstance();
      } catch (NoSuchMethodException e) {
        Method gen = null;
        try {
          gen = declared.getDeclaredMethod("gen", int.class);
        } catch (NoSuchMethodException none) {
          // No hook either: under the corpus option the class is allocated below, as ObjectInputs allocates it.
          if (!withoutConstructors) throw none;
        }
        if (gen == null) {
          var ctor = sun.reflect.ReflectionFactory.getReflectionFactory().newConstructorForSerialization(declared, Object.class.getDeclaredConstructor());
          ctor.setAccessible(true);
          out = ctor.newInstance();
        } else {
          if (!Modifier.isStatic(gen.getModifiers()) || gen.getReturnType() != declared) throw e;
          gen.setAccessible(true);
          out = gen.invoke(null, 0);
        }
      }
      if (out == null || out.getClass() != declared) throw new JvmRunException("input is not of declared class " + concrete.name());
      int k = 0;
      for (var field : classes.fields(concrete)) {
        var reflected = declared.getDeclaredField(field.name());
        reflected.setAccessible(true);
        reflected.set(out, values.get(k++));
      }
    }
    // Constructors used for materialization may normalize fields. Never run a different input from the model's.
    if (!from(out, type).equals(datum)) throw new JvmRunException("cannot materialize exact value of " + concrete.name());
    return out;
  }

  Datum from(Object object, ValueType type) {
    return from(object, type, new IdentityHashMap<>(), 0);
  }

  private Datum from(Object object, ValueType type, IdentityHashMap<Object, Boolean> path, int depth) {
    if (object == null) return Datum.NULL;
    if (type instanceof ValueType.Prim) return WorkerMain.fromJava(object, type);
    if (depth > 30 || path.put(object, true) != null) throw new IllegalArgumentException("object outcome is cyclic or too deep");
    try {
      if (type instanceof ValueType.Obj node && classes.isNode(node)) {
        // The class of the object is part of its value: exactly one of the variants of the node, never the node or a subclass.
        for (var variant : classes.variants(node)) {
          var concrete = new ValueType.Obj(variant);
          if (object.getClass() == javaClass(concrete)) return fields(object, concrete, path, depth).asVariant(variant);
        }
        throw new IllegalArgumentException("value of class " + object.getClass().getName() + " is not a variant of node " + node.name());
      }
      if (object.getClass() != javaClass(type)) throw new IllegalArgumentException("value is not of declared class " + type.descriptor());
      if (type instanceof ValueType.Array array) {
        var elements = new ArrayList<Datum>();
        for (int k = 0; k < Array.getLength(object); k++) elements.add(from(Array.get(object, k), array.element(), path, depth + 1));
        return new Datum.Arr(elements);
      }
      return fields(object, (ValueType.Obj) type, path, depth);
    } catch (ReflectiveOperationException e) {
      throw new IllegalArgumentException("cannot read object value " + type.descriptor(), e);
    } finally { path.remove(object); }
  }

  /** The object of the (non-node) class {@code type} that {@code object} is, field by field. */
  private Datum.Obj fields(Object object, ValueType.Obj type, IdentityHashMap<Object, Boolean> path, int depth) throws ReflectiveOperationException {
    var values = new ArrayList<Datum>();
    for (var field : classes.fields(type)) {
      var reflected = object.getClass().getDeclaredField(field.name());
      reflected.setAccessible(true);
      values.add(from(reflected.get(object), field.type(), path, depth + 1));
    }
    return classes.object(type, values);
  }
}
