package achates.conformance;

import achates.value.Datum;
import achates.value.Value;
import achates.value.ValueType;
import java.util.ArrayList;

/**
 * The Java objects that stand for the values of the value format on the JVM side of the harness: a boxed primitive, or an array
 * ({@code int[]}, {@code long[][]}) built afresh for every call (docs/value-format.md section 4, "Copies").
 */
final class JavaValues {
  private JavaValues() {}

  /** The Java class of a value type: {@code int}, {@code byte[]}, {@code long[][]}. */
  static Class<?> javaClass(ValueType t) {
    if (t instanceof ValueType.Array a) {
      return javaClass(a.element()).arrayType();
    }
    return switch ((ValueType.Prim) t) {
      case BOOLEAN -> boolean.class;
      case BYTE -> byte.class;
      case SHORT -> short.class;
      case CHAR -> char.class;
      case INT -> int.class;
      case LONG -> long.class;
    };
  }

  /** The Java object for a datum read against {@code t}: a boxed primitive, or an array built afresh (a null array is {@code null}). */
  static Object toJava(Datum d, ValueType t) {
    return switch (d) {
      case Value.Bool b -> b.value();
      case Value.Long l -> l.value();
      case Value.Int i -> switch ((ValueType.Prim) t) {
        case BYTE -> (Object) (byte) i.value();
        case SHORT -> (Object) (short) i.value();
        case CHAR -> (Object) (char) i.value();
        default -> (Object) i.value();
      };
      case Datum.Null n -> null;
      case Datum.Obj o -> throw new UnsupportedOperationException("an object value: built by the harness of M4-T15b");
      case Datum.Arr a -> {
        var element = ((ValueType.Array) t).element();
        var out = java.lang.reflect.Array.newInstance(javaClass(element), a.elements().size());
        for (int k = 0; k < a.elements().size(); k++) {
          java.lang.reflect.Array.set(out, k, toJava(a.elements().get(k), element));
        }
        yield out;
      }
    };
  }

  /** The datum for a Java object of the value type {@code t}: the inverse of {@link #toJava}. */
  static Datum fromJava(Object r, ValueType t) {
    if (t instanceof ValueType.Array a) {
      if (r == null) {
        return Datum.NULL;
      }
      int n = java.lang.reflect.Array.getLength(r);
      var elements = new ArrayList<Datum>(n);
      for (int k = 0; k < n; k++) {
        elements.add(fromJava(java.lang.reflect.Array.get(r, k), a.element()));
      }
      return new Datum.Arr(elements);
    }
    return switch (r) {
      case Boolean b -> new Value.Bool(b);
      case Byte b -> new Value.Int(b);
      case Short s -> new Value.Int(s);
      case Character c -> new Value.Int(c);
      case Integer i -> new Value.Int(i);
      case Long l -> new Value.Long(l);
      default -> throw new IllegalStateException("unexpected value " + r.getClass());
    };
  }
}
