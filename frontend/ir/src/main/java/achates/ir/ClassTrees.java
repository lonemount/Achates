package achates.ir;

import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import java.util.Set;

/** Queries of the marked records checked by ir-spec 10f. This reads no class files or inferred subclass sets. */
public final class ClassTrees {
    private final Map<String, Ir.ClassRecord> records = new HashMap<>();

    /** The records must have passed V1–V6. Walks still use visited names so a caller cannot introduce recursion. */
    public ClassTrees(List<Ir.ClassRecord> classes) {
        classes.forEach(c -> records.put(c.name(), c));
    }

    public boolean isNode(String name) {
        Ir.ClassRecord c = records.get(name);
        return c != null && c.isSealed();
    }

    /** Empty for records outside every marked tree, including an unlisted subclass of a marked record. */
    public Optional<String> root(String name) {
        Ir.ClassRecord c = records.get(name);
        if (c == null || !c.isSealed() && c.kind() != Ir.ClassKind.FINAL) return Optional.empty();
        Set<String> seen = new HashSet<>();
        while (seen.add(c.name())) {
            if (c.isSealed() && c.superName().equals("java.lang.Object")) return Optional.of(c.name());
            Ir.ClassRecord parent = records.get(c.superName());
            if (parent == null || !parent.isSealed() || !parent.permitted().contains(c.name())) return Optional.empty();
            c = parent;
        }
        return Optional.empty();
    }

    public boolean sameTree(String a, String b) {
        Optional<String> r = root(a);
        return r.isPresent() && r.equals(root(b));
    }

    /** Reflexive within a tree; ordinary upflows additionally require a node as destination. */
    public boolean below(String child, String parent) {
        if (!sameTree(child, parent)) return false;
        Set<String> seen = new HashSet<>();
        for (Ir.ClassRecord c = records.get(child); c != null && seen.add(c.name()); c = records.get(c.superName())) {
            if (c.name().equals(parent)) return true;
        }
        return false;
    }

    /** The flattened variants in depth-first permitted-list order (naming, Closed class trees). */
    public List<String> variants(String name) {
        if (root(name).isEmpty()) return List.of();
        List<String> result = new ArrayList<>();
        var pending = new ArrayDeque<String>();
        Set<String> seen = new HashSet<>();
        pending.push(name);
        while (!pending.isEmpty()) {
            Ir.ClassRecord c = records.get(pending.pop());
            if (c == null || !seen.add(c.name())) continue;
            if (c.isSealed()) {
                for (int i = c.permitted().size() - 1; i >= 0; i--) pending.push(c.permitted().get(i));
            } else if (c.kind() == Ir.ClassKind.FINAL) result.add(c.name());
        }
        return List.copyOf(result);
    }
}
