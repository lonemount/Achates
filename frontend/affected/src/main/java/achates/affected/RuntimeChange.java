package achates.affected;

import java.util.ArrayDeque;
import java.util.HashMap;
import java.util.HashSet;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.TreeMap;

/**
 * Which definitions of the Lean runtime ({@code lean/AchatesExec.lean} and {@code lean/AchatesExec/**}) a change can affect.
 *
 * <p>A definition is <em>dirty</em> when its text changed or it is new or gone, when it is in a module whose context changed (an
 * {@code instance}, an {@code open}, an {@code import}, ...: see {@link LeanSource}) or in a module that imports one, or when it
 * mentions a dirty definition. Comments and white space do not count. The set is closed under "mentions".
 */
public final class RuntimeChange {
  private final Set<String> dirty;
  private final LeanSource.Index index;

  private RuntimeChange(Set<String> dirty, LeanSource.Index index) {
    this.dirty = dirty;
    this.index = index;
  }

  /** The runtime of a revision that did not change: nothing is dirty. */
  public static RuntimeChange none(Map<String, String> files) {
    return new RuntimeChange(Set.of(), new LeanSource.Index(names(parse(files).values())));
  }

  /**
   * @param before the runtime sources before, by path under {@code lean/}
   * @param after the runtime sources now, by path under {@code lean/}
   */
  public static RuntimeChange compare(Map<String, String> before, Map<String, String> after) {
    Map<String, LeanSource.Module> old = parse(before);
    Map<String, LeanSource.Module> now = parse(after);
    Map<String, String> oldText = texts(old.values());
    Map<String, String> newText = texts(now.values());
    Set<String> dirty = new LinkedHashSet<>();
    for (Map.Entry<String, String> e : newText.entrySet()) {
      if (!e.getValue().equals(oldText.get(e.getKey()))) {
        dirty.add(e.getKey());
      }
    }
    for (String gone : oldText.keySet()) {
      if (!newText.containsKey(gone)) {
        dirty.add(gone);
      }
    }
    // A module whose context changed taints itself and every module that imports it, whatever it imports through.
    Set<String> tainted = new HashSet<>();
    Map<String, Set<String>> importers = new HashMap<>();
    for (LeanSource.Module m : now.values()) {
      for (String imp : m.imports()) {
        importers.computeIfAbsent(imp, k -> new HashSet<>()).add(m.name());
      }
    }
    for (LeanSource.Module m : now.values()) {
      LeanSource.Module o = old.get(m.name());
      if (o == null || !sorted(o.context()).equals(sorted(m.context())) || !sorted(o.imports()).equals(sorted(m.imports()))) {
        ArrayDeque<String> todo = new ArrayDeque<>(List.of(m.name()));
        while (!todo.isEmpty()) {
          String next = todo.pop();
          if (tainted.add(next)) {
            todo.addAll(importers.getOrDefault(next, Set.of()));
          }
        }
      }
    }
    for (LeanSource.Module o : old.values()) {
      if (!now.containsKey(o.name())) {   // a module that is gone: whoever imported it changed an import, which is seen above
        tainted.add(o.name());
      }
    }
    for (LeanSource.Module m : now.values()) {
      if (tainted.contains(m.name())) {
        m.decls().forEach(d -> dirty.add(d.name()));
      }
    }
    LeanSource.Index index = new LeanSource.Index(newText.keySet());
    Map<String, Set<String>> uses = new LinkedHashMap<>();   // definition -> definitions it mentions
    for (LeanSource.Module m : now.values()) {
      for (LeanSource.Decl d : m.decls()) {
        uses.computeIfAbsent(d.name(), k -> new LinkedHashSet<>()).addAll(index.resolve(d.tokens()));
      }
    }
    boolean grew = true;
    while (grew) {
      grew = false;
      for (Map.Entry<String, Set<String>> e : uses.entrySet()) {
        if (!dirty.contains(e.getKey()) && e.getValue().stream().anyMatch(dirty::contains)) {
          dirty.add(e.getKey());
          grew = true;
        }
      }
    }
    return new RuntimeChange(dirty, index);
  }

  /** The dirty definitions, by qualified name. */
  public Set<String> dirty() {
    return dirty;
  }

  /** True when a name in {@code tokens} (as {@link LeanSource#tokens} reads them) can refer to a dirty definition. */
  boolean touches(Set<String> tokens) {
    if (dirty.isEmpty()) {
      return false;
    }
    return index.resolve(tokens).stream().anyMatch(dirty::contains);
  }

  private static Map<String, LeanSource.Module> parse(Map<String, String> files) {
    Map<String, LeanSource.Module> out = new TreeMap<>();
    files.forEach((path, text) -> {
      String name = LeanSource.moduleOf(path);
      out.put(name, LeanSource.parse(name, text));
    });
    return out;
  }

  /** Name -> text of every definition (the texts of a name defined twice are joined). */
  private static Map<String, String> texts(Iterable<LeanSource.Module> modules) {
    Map<String, String> out = new TreeMap<>();
    for (LeanSource.Module m : modules) {
      for (LeanSource.Decl d : m.decls()) {
        out.merge(d.name(), d.text(), (a, b) -> a + "\n" + b);
      }
    }
    return out;
  }

  private static Set<String> names(Iterable<LeanSource.Module> modules) {
    return texts(modules).keySet();
  }

  private static List<String> sorted(List<String> l) {
    return l.stream().sorted().toList();
  }
}
