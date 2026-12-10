import java.lang.reflect.Array;
import java.lang.reflect.Constructor;
import java.lang.reflect.Executable;
import java.lang.reflect.Field;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.lang.reflect.Modifier;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

/**
 * M4-T4b review, round 1: the JVM's outcome line (docs/value-format.md 1.2, 5, 6) of each case `<id>\t<input line>\t<written indices>`, by
 * reflection on the compiled classes of the program: the input's values built by the method's declared types (an object of the declared
 * class itself, its fields set by name; a constructor's receiver made with every field zero and no constructor run, section 5), the call
 * made, and `ok` (a constructor's built object, `null` for `void`), `post` (the arguments at the written indices, in order, whole; the
 * indices are those of the IR's params: 0 is `this`) or `throw` (the class's binary name) written. Prints `<id>\t<input>\t<output>` for
 * review/M2-T3b's Emit `objects`. Not product code.
 */
public final class JvmLines {
    static final String V = "{\"v\":\"achates-value/0.1\"";

    public static void main(String[] a) throws Throwable {
        for (String line : Files.readAllLines(Path.of(a[0]))) {
            if (line.isBlank()) continue;
            String[] f = line.split("\t", -1);
            System.out.println(f[0] + "\t" + f[1] + "\t" + outcome(f[0], f[1], f[2]));
        }
    }

    static String outcome(String id, String input, String written) throws Throwable {
        int hash = id.indexOf('#'), open = id.indexOf('(', hash), close = id.indexOf(')', open);
        Class<?> owner = Class.forName(id.substring(0, hash));
        String name = id.substring(hash + 1, open);
        List<Class<?>> ps = types(id.substring(open + 1, close));
        Class<?> ret = types(id.substring(close + 1)).get(0);
        @SuppressWarnings("unchecked")
        List<Object> args = (List<Object>) ((Map<String, Object>) new Json(input).value()).get("args");
        boolean ctor = name.equals("<init>");
        Executable ex = ctor ? owner.getDeclaredConstructor(ps.toArray(new Class<?>[0])) : owner.getDeclaredMethod(name, ps.toArray(new Class<?>[0]));
        ex.setAccessible(true);
        boolean inst = !ctor && !Modifier.isStatic(ex.getModifiers());
        List<Object> irArgs = new ArrayList<>();   // the values at the IR's param indices (0: this, for an instance method or a constructor)
        Object recv = null;
        int k = 0;
        if (inst) { recv = value(args.get(k++), owner); irArgs.add(recv); }
        if (ctor) { recv = blank(owner); irArgs.add(recv); }
        Object[] call = new Object[ps.size()];
        for (int i = 0; i < ps.size(); i++) { call[i] = value(args.get(k++), ps.get(i)); irArgs.add(call[i]); }
        List<Class<?>> irTypes = new ArrayList<>();
        if (inst || ctor) irTypes.add(owner);
        irTypes.addAll(ps);
        Object r;
        try {
            if (ctor) {
                // `new` then the constructor: the JVM runs a constructor only on an object it has just made, every field zero, which is the
                // harness's receiver as far as the line shows (the format holds no identity); the receiver is never in `post`
                var lookup = java.lang.invoke.MethodHandles.privateLookupIn(owner, java.lang.invoke.MethodHandles.lookup());
                var mh = lookup.findConstructor(owner, java.lang.invoke.MethodType.methodType(void.class, ps.toArray(new Class<?>[0])));
                r = mh.invokeWithArguments(call);
            } else r = ((Method) ex).invoke(recv, call);
        } catch (InvocationTargetException e) {
            return V + ",\"throw\":\"" + e.getCause().getClass().getName() + "\"}";
        } catch (Throwable e) {
            if (ctor) return V + ",\"throw\":\"" + e.getClass().getName() + "\"}";
            throw e;
        }
        StringBuilder sb = new StringBuilder(V + ",\"ok\":");
        sb.append(ctor ? enc(r, owner) : ret == void.class ? "null" : enc(r, ret)).append(",\"post\":[");
        boolean first = true;
        for (String w : written.split(",")) {
            if (w.isEmpty()) continue;
            int i = Integer.parseInt(w);
            if (!first) sb.append(',');
            first = false;
            sb.append(enc(irArgs.get(i), irTypes.get(i)));
        }
        return sb.append("]}").toString();
    }

    static List<Field> fields(Class<?> c) {
        List<Field> out = new ArrayList<>();
        for (Field f : c.getDeclaredFields()) if (!Modifier.isStatic(f.getModifiers()) && !f.isSynthetic()) { f.setAccessible(true); out.add(f); }
        return out;
    }

    static Object blank(Class<?> c) throws Exception {
        var unsafe = Class.forName("sun.misc.Unsafe");
        Field u = unsafe.getDeclaredField("theUnsafe");
        u.setAccessible(true);
        return unsafe.getMethod("allocateInstance", Class.class).invoke(u.get(null), c);
    }

    @SuppressWarnings("unchecked")
    static Object value(Object j, Class<?> t) throws Exception {
        if (t == int.class) return ((Number) j).intValue();
        if (t == long.class) return Long.parseLong((String) j);
        if (t == boolean.class) return (Boolean) j;
        if (t == byte.class) return ((Number) j).byteValue();
        if (t == short.class) return ((Number) j).shortValue();
        if (t == char.class) return (char) ((Number) j).intValue();
        if (j == null) return null;
        if (t.isArray()) {
            List<Object> xs = (List<Object>) j;
            Object arr = Array.newInstance(t.getComponentType(), xs.size());
            for (int i = 0; i < xs.size(); i++) Array.set(arr, i, value(xs.get(i), t.getComponentType()));
            return arr;
        }
        Map<String, Object> m = (Map<String, Object>) j;
        Object o = blank(t);
        for (Field f : fields(t)) f.set(o, value(m.get(f.getName()), f.getType()));
        return o;
    }

    static String enc(Object o, Class<?> t) throws Exception {
        if (t == long.class) return "\"" + o + "\"";
        if (t == char.class) return Integer.toString((Character) o);
        if (t.isPrimitive()) return o.toString();
        if (o == null) return "null";
        if (t.isArray()) {
            StringBuilder sb = new StringBuilder("[");
            for (int i = 0; i < Array.getLength(o); i++) { if (i > 0) sb.append(','); sb.append(enc(Array.get(o, i), t.getComponentType())); }
            return sb.append(']').toString();
        }
        StringBuilder sb = new StringBuilder("{");
        boolean first = true;
        for (Field f : fields(o.getClass())) {
            if (!first) sb.append(',');
            first = false;
            sb.append('"').append(f.getName()).append("\":").append(enc(f.get(o), f.getType()));
        }
        return sb.append('}').toString();
    }

    static List<Class<?>> types(String d) throws Exception {
        List<Class<?>> out = new ArrayList<>();
        for (int i = 0; i < d.length(); ) {
            int s = i;
            while (d.charAt(i) == '[') i++;
            if (d.charAt(i) == 'L') i = d.indexOf(';', i) + 1; else i++;
            out.add(type(d.substring(s, i)));
        }
        return out;
    }

    static Class<?> type(String d) throws Exception {
        return switch (d.charAt(0)) {
            case 'I' -> int.class; case 'J' -> long.class; case 'Z' -> boolean.class; case 'B' -> byte.class; case 'S' -> short.class;
            case 'C' -> char.class; case 'V' -> void.class;
            case 'L' -> Class.forName(d.substring(1, d.length() - 1).replace('/', '.'));
            default -> Class.forName(d.replace('/', '.'));
        };
    }

    /** The JSON of the generator's input lines: objects, arrays, strings without escapes, integers, true, false, null. */
    static final class Json {
        final String s; int i;
        Json(String s) { this.s = s; }
        Object value() {
            char c = s.charAt(i);
            if (c == '{') {
                i++; Map<String, Object> m = new LinkedHashMap<>();
                if (s.charAt(i) == '}') { i++; return m; }
                while (true) { String k = (String) value(); i++; m.put(k, value()); if (s.charAt(i++) == '}') return m; }
            }
            if (c == '[') {
                i++; List<Object> l = new ArrayList<>();
                if (s.charAt(i) == ']') { i++; return l; }
                while (true) { l.add(value()); if (s.charAt(i++) == ']') return l; }
            }
            if (c == '"') { int e = s.indexOf('"', i + 1); String r = s.substring(i + 1, e); i = e + 1; return r; }
            if (s.startsWith("true", i)) { i += 4; return Boolean.TRUE; }
            if (s.startsWith("false", i)) { i += 5; return Boolean.FALSE; }
            if (s.startsWith("null", i)) { i += 4; return null; }
            int e = i; while (e < s.length() && "-0123456789".indexOf(s.charAt(e)) >= 0) e++;
            Long n = Long.parseLong(s.substring(i, e)); i = e; return n;
        }
    }
}
