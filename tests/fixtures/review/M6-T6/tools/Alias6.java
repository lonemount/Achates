package review;

import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.lang.reflect.Modifier;
import java.net.URL;
import java.net.URLClassLoader;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;

/**
 * Review M6-T6, round 2 (F6): the m6 methods with an array result, run on the pinned JVM, against two rules that no M6 activation
 * relaxes.
 * <ul>
 *   <li>{@code docs/ownership.md}, {@code params-borrowed} and 5.0's "Order and reasons": a returned path rooted at a parameter is
 *       {@code ALIAS_RETURN}, and a {@code nullable} flag "removes no ... {@code ALIAS_RETURN}". Its JVM side is
 *       {@code same-behavior.md} 3.1 item 4(b): the result shares with an argument. A line {@code returns its argument <i>} is that
 *       sharing, seen as the identity of the result and an argument.</li>
 *   <li>{@code docs/ir-spec.md} 6a, KN1: the flags are read for a document whose every method has compiler {@code kotlinc}. A javac or
 *       ECJ result is unflagged, and {@code return const null} is {@code NULL_ELEMENTS} for an unflagged return (ownership.md 5, the
 *       statement table). A line {@code null at an unflagged array result} is a javac or ECJ method that returns null.</li>
 * </ul>
 *
 * <p>Usage: {@code java review.Alias6 <program> <kotlinc classes> <stdlib jar> <javac classes> <ecj classes> <name+descriptor>...}.
 * A method that the manifest marks for one source language ({@code docs/generator.md} sections 5 and 14) is given as
 * {@code <name+descriptor>@kotlin} or {@code @java}: it is run under that language's compilers only, and under the others it must be
 * absent ({@code <compiler> <method>: absent, as its lang says}); a method found there is a fact.
 * Inputs: every array parameter {@code {7, -3}} or {@code {}} (never null: an unflagged parameter's domain has no null, and a
 * flagged one's null cannot be the argument returned), booleans both, ints and longs {@code 0, 1, -1}. One line per method and
 * compiler: {@code <compiler> <method>: clean} or one line per fact, and a last line {@code facts: <n>}.
 */
public final class Alias6 {
  private Alias6() {}

  public static void main(String[] args) throws Exception {
    String prog = args[0];
    String[][] compilers = {{"kotlinc", args[1], args[2]}, {"javac", args[3], ""}, {"ecj", args[4], ""}};
    int facts = 0;
    for (String[] c : compilers) {
      List<URL> urls = new ArrayList<>();
      urls.add(Path.of(c[1]).toUri().toURL());
      if (!c[2].isEmpty()) urls.add(Path.of(c[2]).toUri().toURL());
      try (var loader = new URLClassLoader(urls.toArray(URL[]::new), ClassLoader.getPlatformClassLoader())) {
        Class<?> facade = Class.forName("gen." + prog, true, loader);
        for (int k = 5; k < args.length; k++) {
          String[] marked = args[k].split("@", 2);
          String sig = marked[0];
          Method m = find(facade, sig);
          if (marked.length == 2 && !marked[1].equals(c[0].equals("kotlinc") ? "kotlin" : "java")) {
            if (m == null) System.out.println(c[0] + " " + sig + ": absent, as its lang says");
            else { System.out.println(c[0] + " " + sig + ": present, though the manifest marks it " + marked[1] + " only"); facts++; }
            continue;
          }
          if (m == null) { System.out.println(c[0] + " " + sig + ": missing"); facts++; continue; }
          List<String> found = new ArrayList<>();
          for (Object[] in : inputs(m.getParameterTypes())) {
            Object r;
            try { r = m.invoke(null, in); }
            catch (InvocationTargetException e) { continue; }
            for (int i = 0; i < in.length; i++) {
              if (r != null && in[i] == r) add(found, "returns its argument " + i + " (ALIAS_RETURN; same-behavior 3.1 item 4(b))");
            }
            if (r == null && !c[0].equals("kotlinc")) add(found, "null at an unflagged array result (NULL_ELEMENTS; KN1: no flag for " + c[0] + ")");
          }
          if (found.isEmpty()) System.out.println(c[0] + " " + sig + ": clean");
          for (String f : found) { System.out.println(c[0] + " " + sig + ": " + f); facts++; }
        }
      }
    }
    System.out.println("facts: " + facts);
  }

  static void add(List<String> found, String f) { if (!found.contains(f)) found.add(f); }

  static Method find(Class<?> facade, String sig) {
    for (Method m : facade.getDeclaredMethods()) {
      if (Modifier.isStatic(m.getModifiers()) && sig.equals(m.getName() + descriptor(m))) { m.setAccessible(true); return m; }
    }
    return null;
  }

  static String descriptor(Method m) {
    StringBuilder b = new StringBuilder("(");
    for (Class<?> p : m.getParameterTypes()) b.append(org(p));
    return b.append(')').append(org(m.getReturnType())).toString();
  }

  static String org(Class<?> t) {
    if (t.isArray()) return "[" + org(t.getComponentType());
    if (t == int.class) return "I";
    if (t == long.class) return "J";
    if (t == boolean.class) return "Z";
    if (t == byte.class) return "B";
    if (t == short.class) return "S";
    if (t == char.class) return "C";
    if (t == void.class) return "V";
    return "L" + t.getName().replace('.', '/') + ";";
  }

  static List<Object[]> inputs(Class<?>[] types) {
    List<Object[]> out = new ArrayList<>();
    out.add(new Object[types.length]);
    for (int i = 0; i < types.length; i++) {
      List<Object> values = new ArrayList<>();
      if (types[i] == int[].class) { values.add(null); values.add(null); }
      else if (types[i] == boolean.class) { values.add(true); values.add(false); }
      else if (types[i] == int.class) { values.add(0); values.add(1); values.add(-1); }
      else if (types[i] == long.class) { values.add(0L); values.add(1L); values.add(-1L); }
      else return List.of();
      List<Object[]> next = new ArrayList<>();
      for (Object[] row : out) {
        for (int v = 0; v < values.size(); v++) {
          Object[] copy = row.clone();
          // A fresh array for each call, so the identity of the result names this call's argument.
          copy[i] = types[i] == int[].class ? (v == 0 ? new int[] {7, -3} : new int[0]) : values.get(v);
          next.add(copy);
        }
      }
      out = next;
    }
    return out;
  }
}
