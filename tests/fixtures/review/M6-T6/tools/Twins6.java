package review;

import java.lang.reflect.Constructor;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.net.URL;
import java.net.URLClassLoader;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;

/**
 * Review M6-T6: docs/generator.md section 8 ("The Kotlin file of a program is the same program as its Java file") on the m6 recipes.
 *
 * <p>Usage: {@code java review.Twins6 <program> <kotlinc classes> <kotlin-stdlib> <java classes>...}. Runs every m6 method of the
 * program's facade in each class directory on the pinned JVM, with edge inputs (int and long extremes, zero divisors, empty, one- and
 * two-element arrays, {@code null} for the {@code IntArray?} parameters only, each variant of the closed hierarchy, data objects),
 * and prints one line per method: {@code same <n>} when every Java directory gives each input the outcome kotlinc's does (the value,
 * a data object's two components, or the exception's class), else {@code DIFFERS} with the first input. A last line lists the
 * methods and inputs on which kotlinc's form throws {@code ClassCastException} (plan/M6-tasks.md KS3.2: "no ClassCastException enters
 * the model"), or {@code none}.
 *
 * <p>The system property {@code twins.kotlinOnly} names (comma-separated) the methods that the manifest marks {@code "lang":
 * "kotlin"} ({@code docs/generator.md} sections 5 and 14): Java has no twin of them. Each is run under kotlinc alone (its
 * {@code ClassCastException}s are listed as above), and its line is {@code kotlin only <n>} when no Java directory has a method of that
 * name and parameters, else {@code DIFFERS}.
 */
public final class Twins6 {
  private Twins6() {}

  public static void main(String[] args) throws Exception {
    String prog = args[0];
    ClassLoader kt = new URLClassLoader(new URL[] {Path.of(args[1]).toUri().toURL(), Path.of(args[2]).toUri().toURL()}, ClassLoader.getPlatformClassLoader());
    List<ClassLoader> javas = new ArrayList<>();
    for (int i = 3; i < args.length; i++) javas.add(new URLClassLoader(new URL[] {Path.of(args[i]).toUri().toURL()}, ClassLoader.getPlatformClassLoader()));
    String[] names = {"nullableSafe", "nullableLet", "nullableBang", "nullableReturn", "uintArithmetic", "uintDivide", "uintRemainder",
        "uintCompare", "uintConvert", "ulongArithmetic", "ulongDivide", "ulongRemainder", "ulongCompare", "ulongConvert", "defaultValue",
        "useDefault", "companionValue", "makeData", "dataCopy", "dataComponents", "sealedIf", "sealedWhen"};
    List<String> kotlinOnly = List.of(System.getProperty("twins.kotlinOnly", "").split(","));
    List<String> casts = new ArrayList<>();
    for (String name : names) {
      Class<?> kf = kt.loadClass("gen." + prog);
      for (Method km : kf.getDeclaredMethods()) {
        if (!km.getName().equals(name)) continue;
        int n = 0;
        String bad = null;
        boolean alone = kotlinOnly.contains(name);
        if (alone) {
          for (ClassLoader jl : javas) {
            try {
              jl.loadClass("gen." + prog).getDeclaredMethod(name, javaTypes(km.getParameterTypes(), jl));
              bad = "java has it, though the manifest marks it kotlin only";
            } catch (NoSuchMethodException e) {
              // absent, as the manifest says
            }
          }
        }
        for (Object[] in : inputs(km.getParameterTypes(), prog, kt, name.startsWith("nullable"))) {
          String want = outcome(km, translate(in, kt, prog));
          if (want.equals("throw java.lang.ClassCastException")) casts.add(name + Arrays.deepToString(in));
          for (ClassLoader jl : alone ? List.<ClassLoader>of() : javas) {
            Method jm = jl.loadClass("gen." + prog).getDeclaredMethod(name, km.getParameterTypes().length == 0 ? new Class<?>[0] : javaTypes(km.getParameterTypes(), jl));
            Object[] jin = translate(in, jl, prog);
            String got = outcome(jm, jin);
            if (!got.equals(want) && bad == null) bad = Arrays.deepToString(show(in)) + ": kotlinc " + want + ", java " + got;
          }
          n++;
        }
        System.out.println(prog + "#" + name + Arrays.toString(km.getParameterTypes()).replace("class ", "") + ": "
            + (bad != null ? "DIFFERS " + bad : alone ? "kotlin only " + n : "same " + n));
      }
    }
    System.out.println("ClassCastException under kotlinc: " + (casts.isEmpty() ? "none" : String.join(" ", casts)));
  }

  static Class<?>[] javaTypes(Class<?>[] kt, ClassLoader jl) throws ClassNotFoundException {
    Class<?>[] out = new Class<?>[kt.length];
    for (int i = 0; i < kt.length; i++) out[i] = kt[i].isPrimitive() || kt[i].isArray() ? kt[i] : jl.loadClass(kt[i].getName());
    return out;
  }

  static final int[] INTS = {0, 1, -1, 2, 7, -7, Integer.MIN_VALUE, Integer.MAX_VALUE, 0x80000001, 65536};
  static final long[] LONGS = {0, 1, -1, 2, -7, Long.MIN_VALUE, Long.MAX_VALUE, 1L << 32, 0xFFFFFFFFL, 0x8000000000000001L};

  /** A value of the closed hierarchy or a data object, described so that both loaders can build it. */
  record Obj(String kind, int a, int b) {}

  static List<Object[]> inputs(Class<?>[] types, String prog, ClassLoader kt, boolean nullable) {
    List<List<Object>> per = new ArrayList<>();
    for (Class<?> t : types) {
      List<Object> vs = new ArrayList<>();
      if (t == int.class) for (int v : INTS) vs.add(v);
      else if (t == long.class) for (long v : LONGS) vs.add(v);
      else if (t == boolean.class) { vs.add(true); vs.add(false); }
      else if (t == int[].class) {
        if (nullable) vs.add(null);
        vs.add(new int[0]); vs.add(new int[] {5}); vs.add(new int[] {-3, 4});
      } else if (t.getName().endsWith("Shape")) {
        for (int v : new int[] {3, 0, -4, Integer.MIN_VALUE}) vs.add(new Obj("Point", v, 0));
        vs.add(new Obj("Pair", 2, -9)); vs.add(new Obj("Pair", Integer.MAX_VALUE, 1)); vs.add(new Obj("Empty", 0, 0));
      } else if (t.getName().endsWith("Data")) {
        vs.add(new Obj("Data", 1, 2)); vs.add(new Obj("Data", Integer.MAX_VALUE, Integer.MAX_VALUE)); vs.add(new Obj("Data", -5, 0));
      } else throw new IllegalArgumentException(t.getName());
      per.add(vs);
    }
    List<Object[]> out = new ArrayList<>();
    product(per, 0, new Object[types.length], out);
    return out;
  }

  static void product(List<List<Object>> per, int i, Object[] cur, List<Object[]> out) {
    if (i == per.size()) { out.add(cur.clone()); return; }
    for (Object v : per.get(i)) { cur[i] = v; product(per, i + 1, cur, out); }
  }

  static Object[] show(Object[] in) {
    Object[] out = in.clone();
    for (int i = 0; i < out.length; i++) if (out[i] instanceof int[] a) out[i] = Arrays.toString(a);
    return out;
  }

  /** Builds each Obj in the loader's own classes; arrays are copied so that a method that writes one cannot touch the other side. */
  static Object[] translate(Object[] in, ClassLoader l, String prog) throws Exception {
    Object[] out = new Object[in.length];
    for (int i = 0; i < in.length; i++) {
      Object v = in[i];
      if (v instanceof int[] a) out[i] = a.clone();
      else if (v instanceof Obj o) {
        Class<?> c = l.loadClass("gen." + prog + o.kind());
        Constructor<?> k = switch (o.kind()) {
          case "Point" -> c.getDeclaredConstructor(int.class);
          case "Empty" -> c.getDeclaredConstructor();
          default -> c.getDeclaredConstructor(int.class, int.class);
        };
        k.setAccessible(true);
        out[i] = switch (o.kind()) {
          case "Point" -> k.newInstance(o.a());
          case "Empty" -> k.newInstance();
          default -> k.newInstance(o.a(), o.b());
        };
      } else out[i] = v;
    }
    return out;
  }

  static String outcome(Method m, Object[] in) throws Exception {
    m.setAccessible(true);
    try {
      Object r = m.invoke(null, in);
      if (r == null) return "null";
      if (r instanceof int[] a) return Arrays.toString(a);
      if (r.getClass().getName().endsWith("Data")) {
        Method c1 = r.getClass().getDeclaredMethod("component1");
        Method c2 = r.getClass().getDeclaredMethod("component2");
        c1.setAccessible(true);
        c2.setAccessible(true);
        return "Data(" + c1.invoke(r) + ", " + c2.invoke(r) + ")";
      }
      return String.valueOf(r);
    } catch (InvocationTargetException e) {
      return "throw " + e.getCause().getClass().getName();
    }
  }
}
