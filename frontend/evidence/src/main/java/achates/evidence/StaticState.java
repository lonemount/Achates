package achates.evidence;

import java.lang.reflect.*;
import java.util.*;

/** A deterministic deep value snapshot, with reference numbering to terminate cycles and preserve sharing. */
final class StaticState {
  private StaticState() {}

  static List<String> snapshot(List<Class<?>> classes) {
    var out = new ArrayList<String>();
    var seen = new IdentityHashMap<Object, Integer>();
    var fixture = new HashSet<>(classes);
    for (Class<?> cls : classes) {
      for (Field field : fields(cls, true)) {
        out.add(cls.getName() + "." + field.getName());
        value(read(field, null), fixture, seen, out);
      }
    }
    return List.copyOf(out);
  }

  static String result(Object value) {
    var out = new ArrayList<String>();
    value(value, Set.of(), new IdentityHashMap<>(), out);
    return out.toString();
  }

  private static void value(Object object, Set<Class<?>> fixture, IdentityHashMap<Object, Integer> seen, List<String> out) {
    if (object == null) { out.add("null"); return; }
    Class<?> cls = object.getClass();
    if (object instanceof String s) { out.add("String:" + s.length() + ":" + s); return; }
    if (object instanceof Float f) { out.add("Float:" + Float.floatToIntBits(f)); return; }
    if (object instanceof Double d) { out.add("Double:" + Double.doubleToLongBits(d)); return; }
    if (object instanceof Byte || object instanceof Short || object instanceof Integer || object instanceof Long || object instanceof Boolean || object instanceof Character) {
      out.add(cls.getName() + ":" + (object instanceof Character c ? (int) c : object)); return;
    }
    if (seen.containsKey(object)) { out.add("ref:" + seen.get(object)); return; }
    int id = seen.size(); seen.put(object, id);
    out.add("object:" + id + ":" + cls.getName());
    if (cls.isArray()) {
      int length = Array.getLength(object); out.add("length:" + length);
      for (int i = 0; i < length; i++) value(Array.get(object, i), fixture, seen, out);
    } else {
      if (!fixture.contains(cls)) throw new IllegalArgumentException("cannot snapshot non-fixture object " + cls.getName());
      for (Class<?> c = cls; fixture.contains(c); c = c.getSuperclass()) {
        for (Field f : fields(c, false)) {
          out.add(c.getName() + "." + f.getName()); value(read(f, object), fixture, seen, out);
        }
      }
    }
    out.add("end:" + id);
  }

  static List<Field> fields(Class<?> cls, boolean statics) {
    return Arrays.stream(cls.getDeclaredFields()).filter(f -> Modifier.isStatic(f.getModifiers()) == statics)
        .sorted(Comparator.comparing(Field::getName)).toList();
  }

  static Object read(Field field, Object object) {
    try { field.setAccessible(true); return field.get(object); }
    catch (ReflectiveOperationException | RuntimeException e) { throw new IllegalStateException("cannot snapshot " + field, e); }
  }
}
