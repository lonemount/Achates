package achates.cli;

import achates.value.*;
import java.lang.reflect.Array;
import java.util.*;

/** Reviewer helper of review/M6-T1d (no fixture): a Java object as text, fields in the class table's order; and as a codec datum. */
final class Dump {
  static String dump(Object o, ClassTable table) {
    if (o == null) return "null";
    var c = o.getClass();
    if (c.isArray()) {
      var sb = new StringBuilder("[");
      for (int k = 0; k < Array.getLength(o); k++) sb.append(k > 0 ? "," : "").append(dump(Array.get(o, k), table));
      return sb.append(']').toString();
    }
    if (c.isPrimitive() || o instanceof Number || o instanceof Boolean || o instanceof Character) return o instanceof Character ch ? Integer.toString(ch) : o.toString();
    var sb = new StringBuilder(c.getName()).append('{');
    boolean first = true;
    for (var f : table.fields(new ValueType.Obj(c.getName()))) {
      try {
        var r = c.getDeclaredField(f.name());
        r.setAccessible(true);
        sb.append(first ? "" : ",").append(f.name()).append('=').append(dump(r.get(o), table));
        first = false;
      } catch (ReflectiveOperationException e) {
        throw new IllegalStateException(e);
      }
    }
    return sb.append('}').toString();
  }

  static Datum datum(Object o, ValueType type, ClassTable table) {
    if (o == null) return Datum.NULL;
    if (type instanceof ValueType.Array a) {
      var out = new ArrayList<Datum>();
      for (int k = 0; k < Array.getLength(o); k++) out.add(datum(Array.get(o, k), a.element(), table));
      return new Datum.Arr(out);
    }
    if (type instanceof ValueType.Obj obj) {
      var values = new ArrayList<Datum>();
      for (var f : table.fields(obj)) {
        try {
          var r = o.getClass().getDeclaredField(f.name());
          r.setAccessible(true);
          values.add(datum(r.get(o), f.type(), table));
        } catch (ReflectiveOperationException e) {
          throw new IllegalStateException(e);
        }
      }
      return table.object(obj, values);
    }
    return switch ((ValueType.Prim) type) {
      case BOOLEAN -> new Value.Bool((Boolean) o);
      case BYTE -> new Value.Int((Byte) o);
      case SHORT -> new Value.Int((Short) o);
      case CHAR -> new Value.Int((Character) o);
      case INT -> new Value.Int((Integer) o);
      case LONG -> new Value.Long((Long) o);
    };
  }
}
