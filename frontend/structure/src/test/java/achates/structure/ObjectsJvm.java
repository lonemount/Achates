package achates.structure;

import java.lang.reflect.Array;
import java.lang.reflect.Constructor;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.lang.reflect.Modifier;
import java.util.ArrayList;
import java.util.IdentityHashMap;
import java.util.List;
import java.util.Map;
import java.util.Random;
import java.util.TreeMap;
import org.objectweb.asm.Type;

/**
 * The JVM's side of the comparison of {@link ObjectsDifferentialTest}: the classes of a test in a loader of their own, the methods and constructors
 * found by id, objects made for the parameters (an instance of a class is made with no constructor, every field set at random, so that the inputs
 * are not limited to what the class's own constructors build), the same graph rebuilt in the IR's heap ({@link ObjectsInterp}) and the text of
 * a graph after a run ({@link #snapshot}), which is the text that {@link ObjectsInterp#snapshot} writes for the IR's heap.
 */
final class ObjectsJvm {
    private final ClassLoader loader;
    private static final Object UNSAFE;
    private static final Method ALLOCATE;

    static {
        try {
            Class<?> unsafe = Class.forName("sun.misc.Unsafe");
            Field f = unsafe.getDeclaredField("theUnsafe");
            f.setAccessible(true);
            UNSAFE = f.get(null);
            ALLOCATE = unsafe.getMethod("allocateInstance", Class.class);
        } catch (ReflectiveOperationException e) {
            throw new ExceptionInInitializerError(e);
        }
    }

    ObjectsJvm(Map<String, byte[]> classes) {
        this.loader = new ClassLoader(ObjectsJvm.class.getClassLoader()) {
            @Override
            protected Class<?> findClass(String name) throws ClassNotFoundException {
                byte[] b = classes.get(name);
                if (b == null) {
                    throw new ClassNotFoundException(name);
                }
                return defineClass(name, b, 0, b.length);
            }
        };
    }

    Class<?> load(String className) throws ClassNotFoundException {
        return loader.loadClass(className);
    }

    /** The parameter types of a descriptor as classes of this loader. */
    Class<?>[] parameterTypes(String descriptor) throws ClassNotFoundException {
        Type[] args = Type.getArgumentTypes(descriptor);
        Class<?>[] types = new Class<?>[args.length];
        for (int i = 0; i < args.length; i++) {
            types[i] = classOf(args[i]);
        }
        return types;
    }

    private Class<?> classOf(Type t) throws ClassNotFoundException {
        return switch (t.getSort()) {
            case Type.INT -> int.class;
            case Type.LONG -> long.class;
            case Type.BOOLEAN -> boolean.class;
            case Type.BYTE -> byte.class;
            case Type.SHORT -> short.class;
            case Type.CHAR -> char.class;
            case Type.VOID -> void.class;
            case Type.ARRAY -> Array.newInstance(classOf(t.getElementType()), new int[t.getDimensions()]).getClass();
            default -> load(t.getClassName());
        };
    }

    /** The method (or constructor) of the id {@code p.A#name(desc)ret}. */
    Object member(String id) throws ReflectiveOperationException {
        String className = id.substring(0, id.indexOf('#'));
        String name = id.substring(id.indexOf('#') + 1, id.indexOf('('));
        String descriptor = id.substring(id.indexOf('('));
        Class<?> c = load(className);
        Class<?>[] types = parameterTypes(descriptor);
        if (name.equals("<init>")) {
            Constructor<?> k = c.getDeclaredConstructor(types);
            k.setAccessible(true);
            return k;
        }
        Method m = c.getDeclaredMethod(name, types);
        m.setAccessible(true);
        return m;
    }

    // ---- inputs

    /** A source of values for parameters: edge values of each primitive type and, for a class, an object with random fields (sharing a part of an earlier one now and then). */
    static final class Gen {
        private final Random random;
        private final int[] ints;
        private final List<Object> pool = new ArrayList<>(); // finished objects and arrays, for aliasing
        private final java.util.Set<Object> building = java.util.Collections.newSetFromMap(new IdentityHashMap<>());

        Gen(long seed, int[] ints) {
            this.random = new Random(seed);
            this.ints = ints;
        }

        void newTuple() {
            pool.clear();
        }

        int nextInt() {
            return ints[random.nextInt(ints.length)];
        }

        private boolean chance(int percent) {
            return random.nextInt(100) < percent;
        }

        /** A value of class {@code t}: a primitive (boxed), an array, or an object ({@code null} now and then, unless {@code nonNull}). */
        Object value(Class<?> t, boolean nonNull) throws ReflectiveOperationException {
            if (t == int.class) {
                return nextInt();
            }
            if (t == long.class) {
                return ((long) nextInt() << (chance(30) ? 20 : 0)) + (chance(10) ? 1 : 0);
            }
            if (t == boolean.class) {
                return random.nextBoolean();
            }
            if (t == byte.class) {
                return (byte) nextInt();
            }
            if (t == short.class) {
                return (short) nextInt();
            }
            if (t == char.class) {
                return (char) nextInt();
            }
            if (!nonNull && chance(20)) {
                return null;
            }
            if (!pool.isEmpty() && chance(25)) {
                for (int tries = 0; tries < 4; tries++) {
                    Object o = pool.get(random.nextInt(pool.size()));
                    if (t.isInstance(o) && o.getClass() == t) {
                        return o; // an alias of a finished object of the same class: never an ancestor of the one being built, so no cycle
                    }
                }
            }
            if (t.isArray()) {
                int length = random.nextInt(5);
                Object a = Array.newInstance(t.getComponentType(), length);
                for (int i = 0; i < length; i++) {
                    Array.set(a, i, value(t.getComponentType(), false));
                }
                pool.add(a);
                return a;
            }
            if (t.isRecord()) {
                // the fields of a record cannot be set reflectively: its canonical constructor makes it from random components
                java.lang.reflect.RecordComponent[] components = t.getRecordComponents();
                Class<?>[] types = new Class<?>[components.length];
                Object[] values = new Object[components.length];
                for (int i = 0; i < components.length; i++) {
                    types[i] = components[i].getType();
                    values[i] = value(types[i], false);
                }
                Constructor<?> canonical = t.getDeclaredConstructor(types);
                canonical.setAccessible(true);
                Object r = canonical.newInstance(values);
                pool.add(r);
                return r;
            }
            Object o = ALLOCATE.invoke(UNSAFE, t);
            building.add(o);
            for (Class<?> c = t; c != null && c != Object.class; c = c.getSuperclass()) {
                for (Field f : c.getDeclaredFields()) {
                    if (Modifier.isStatic(f.getModifiers())) {
                        continue;
                    }
                    f.setAccessible(true);
                    f.set(o, value(f.getType(), false));
                }
            }
            building.remove(o);
            pool.add(o);
            return o;
        }
    }

    // ---- the same graph in the IR's heap

    /** The IR's value for a JVM value: a boxed primitive as the IR holds it, an array and an object as a copy, with the sharing of the original. */
    static Object mirror(Object v, IdentityHashMap<Object, Object> seen) throws ReflectiveOperationException {
        if (v == null || v instanceof Integer || v instanceof Long || v instanceof Boolean) {
            return v;
        }
        if (v instanceof Byte b) {
            return (int) b;
        }
        if (v instanceof Short s) {
            return (int) s;
        }
        if (v instanceof Character c) {
            return (int) c;
        }
        Object have = seen.get(v);
        if (have != null) {
            return have;
        }
        Class<?> c = v.getClass();
        if (c.isArray()) {
            int length = Array.getLength(v);
            Object copy = Array.newInstance(c.getComponentType(), length);
            seen.put(v, copy);
            for (int i = 0; i < length; i++) {
                Object e = Array.get(v, i);
                Array.set(copy, i, c.getComponentType().isPrimitive() ? e : mirror(e, seen));
            }
            return copy;
        }
        ObjectsInterp.Obj o = new ObjectsInterp.Obj(c.getName());
        seen.put(v, o);
        for (Class<?> k = c; k != null && k != Object.class; k = k.getSuperclass()) {
            for (Field f : k.getDeclaredFields()) {
                if (Modifier.isStatic(f.getModifiers())) {
                    continue;
                }
                f.setAccessible(true);
                Object x = f.get(v);
                o.fields.put(k.getName() + "." + f.getName(), f.getType().isPrimitive() ? number(x) : mirror(x, seen));
            }
        }
        return o;
    }

    /** A primitive field's value as the IR's heap holds it: an {@code int} for {@code boolean}, {@code byte}, {@code short}, {@code char} and {@code int}. */
    private static Object number(Object x) {
        return x instanceof Boolean b ? (Object) (b ? 1 : 0) : x instanceof Byte b ? (Object) (int) b : x instanceof Short s ? (Object) (int) s
                : x instanceof Character c ? (Object) (int) c : x;
    }

    // ---- what a run leaves

    /** The graph reachable from {@code roots}, as text: the format of {@link ObjectsInterp#snapshot}. */
    static String snapshot(List<Object> roots) throws ReflectiveOperationException {
        IdentityHashMap<Object, Integer> ids = new IdentityHashMap<>();
        List<Object> order = new ArrayList<>();
        StringBuilder out = new StringBuilder();
        for (Object r : roots) {
            out.append("root ").append(ref(r, ids, order)).append('\n');
        }
        for (int i = 0; i < order.size(); i++) {
            Object o = order.get(i);
            out.append('#').append(i).append(' ');
            Class<?> c = o.getClass();
            if (c.isArray()) {
                out.append(c.getName()).append('[');
                for (int k = 0; k < Array.getLength(o); k++) {
                    out.append(ref(Array.get(o, k), ids, order)).append(',');
                }
                out.append(']');
            } else {
                out.append(c.getName()).append('{');
                TreeMap<String, Object> fields = new TreeMap<>();
                for (Class<?> k = c; k != null && k != Object.class; k = k.getSuperclass()) {
                    for (Field f : k.getDeclaredFields()) {
                        if (!Modifier.isStatic(f.getModifiers())) {
                            f.setAccessible(true);
                            fields.put(k.getName() + "." + f.getName(), f.get(o));
                        }
                    }
                }
                for (Map.Entry<String, Object> f : fields.entrySet()) {
                    out.append(f.getKey()).append('=').append(ref(f.getValue(), ids, order)).append(';');
                }
                out.append('}');
            }
            out.append('\n');
        }
        return out.toString();
    }

    private static String ref(Object v, IdentityHashMap<Object, Integer> ids, List<Object> order) {
        if (v == null) {
            return "null";
        }
        if (v instanceof Boolean b) {
            return b ? "1" : "0";
        }
        if (v instanceof Character c) {
            return String.valueOf((int) c);
        }
        if (v instanceof Number) {
            return v.toString();
        }
        Integer id = ids.get(v);
        if (id == null) {
            id = order.size();
            ids.put(v, id);
            order.add(v);
        }
        return "#" + id;
    }
}
