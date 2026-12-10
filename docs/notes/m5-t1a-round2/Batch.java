import static org.objectweb.asm.Opcodes.ACC_FINAL;
import static org.objectweb.asm.Opcodes.ACC_STATIC;

import java.lang.invoke.MethodHandles;
import java.lang.reflect.Array;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.IdentityHashMap;
import java.util.List;
import java.util.Map;
import java.util.TreeMap;
import java.util.concurrent.atomic.AtomicReference;
import org.objectweb.asm.ClassReader;
import org.objectweb.asm.tree.ClassNode;

/** JVM API probe for ir-spec.md 2.7's fixed batch; not a product implementation or review oracle. */
public final class Batch {
  private static final class Loader extends ClassLoader {
    Loader() { super(ClassLoader.getPlatformClassLoader()); }
    Class<?> define(byte[] bytes) { return defineClass(null, bytes, 0, bytes.length); }
  }

  private static final class Node {
    int incoming;
    boolean hasNull;
    final List<Object> children = new ArrayList<>();
  }

  private static Class<?> type(String desc) throws ClassNotFoundException {
    return switch (desc) {
      case "Z" -> boolean.class;
      case "B" -> byte.class;
      case "S" -> short.class;
      case "C" -> char.class;
      case "I" -> int.class;
      case "J" -> long.class;
      default -> Class.forName(desc, false, ClassLoader.getPlatformClassLoader());
    };
  }

  private static Map<String, Object> read(byte[] bytes) throws Exception {
    ClassNode parsed = new ClassNode();
    new ClassReader(bytes).accept(parsed, 0);
    Map<String, Object> values = new TreeMap<>();
    AtomicReference<Throwable> error = new AtomicReference<>();
    Thread thread = new Thread(null, () -> {
      try {
        Class<?> d = new Loader().define(bytes);
        var lookup = MethodHandles.privateLookupIn(d, MethodHandles.lookup());
        // Enumerate bytes, including fields no requested method reads; never enumerate by reflection.
        for (var f : parsed.fields) {
          if ((f.access & (ACC_STATIC | ACC_FINAL)) == (ACC_STATIC | ACC_FINAL)
              && f.desc.matches("\\[*[ZBSCIJ]")) {
            values.put(f.name + ":" + f.desc, lookup.findStaticGetter(d, f.name, type(f.desc)).invoke());
          }
        }
      } catch (Throwable t) { error.set(t); }
    }, "batch-probe", 8L << 20);
    thread.start();
    thread.join();
    if (error.get() != null) throw new AssertionError(error.get());
    return values;
  }

  private static void edge(Object array, IdentityHashMap<Object, Node> graph, ArrayDeque<Object> queue) {
    Node n = graph.get(array);
    if (n == null) {
      n = new Node();
      graph.put(array, n);
      queue.add(array);
    }
    n.incoming++;
  }

  private static Map<String, List<String>> walk(Map<String, Object> values) {
    var graph = new IdentityHashMap<Object, Node>();
    var queue = new ArrayDeque<Object>();
    values.values().stream().filter(v -> v != null && v.getClass().isArray()).forEach(v -> edge(v, graph, queue));
    while (!queue.isEmpty()) {
      Object a = queue.remove();
      Node n = graph.get(a);
      if (a.getClass().getComponentType().isPrimitive()) continue;
      for (int i = 0; i < Array.getLength(a); i++) {
        Object child = Array.get(a, i);
        if (child == null) n.hasNull = true;
        else {
          n.children.add(child);
          edge(child, graph, queue);
        }
      }
    }
    var result = new TreeMap<String, List<String>>();
    values.forEach((key, root) -> {
      boolean shared = false;
      boolean hasNull = root == null;
      var seen = new IdentityHashMap<Object, Boolean>();
      var pending = new ArrayDeque<Object>();
      if (root != null && root.getClass().isArray()) pending.add(root);
      while (!pending.isEmpty()) {
        Object a = pending.remove();
        if (seen.put(a, true) != null) continue;
        Node n = graph.get(a);
        shared |= n.incoming > 1;
        hasNull |= n.hasNull;
        pending.addAll(n.children);
      }
      List<String> reasons = new ArrayList<>();
      if (shared) reasons.add("CLINIT_SIDE_EFFECT");
      if (hasNull) reasons.add("NULL_ELEMENTS");
      result.put(key, reasons);
    });
    System.out.println("distinct arrays: " + graph.size());
    return result;
  }

  public static void main(String[] args) throws Exception {
    for (String name : List.of("AliasPair", "NoAliasPair", "Baseline", "SharedRows")) {
      var reasons = walk(read(Files.readAllBytes(Path.of(args[0], "review", name + ".class"))));
      boolean alias = name.equals("AliasPair") || name.equals("SharedRows");
      if (reasons.isEmpty() || reasons.values().stream().anyMatch(r -> !r.equals(alias ? List.of("CLINIT_SIDE_EFFECT") : List.of()))) {
        throw new AssertionError(name + ": " + reasons);
      }
      System.out.println(name + ": " + reasons.size() + " fields, " + (alias ? "all shared" : "all unshared"));
    }
  }
}
