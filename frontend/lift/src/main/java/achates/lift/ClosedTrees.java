package achates.lift;

import java.util.ArrayDeque;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import org.objectweb.asm.Opcodes;
import org.objectweb.asm.tree.ClassNode;

/** KS1 (ir-spec 2.6.1): closure is decided from roots, never from a self-supporting set of candidate nodes. */
final class ClosedTrees {
    private final Map<String, String> roots = new HashMap<>();
    private final Map<String, List<String>> nodes = new HashMap<>();

    ClosedTrees(World world) throws LiftFailure {
        JvmVerifier verifier = new JvmVerifier(world);
        for (World.Known k : world.analysedClasses()) {
            ClassNode root = k.node();
            if (!World.OBJECT.equals(root.superName) || !candidate(world, root)) continue;
            Map<String, List<String>> found = new HashMap<>();
            Set<String> members = new HashSet<>();
            var todo = new ArrayDeque<String>();
            todo.add(root.name);
            boolean closed = true;
            while (closed && !todo.isEmpty()) {
                String name = todo.remove();
                if (!members.add(name)) { closed = false; break; }
                World.Known member = world.known(name);
                if (member == null || !world.objectClass(name) || !linked(verifier, name)) { closed = false; break; }
                ClassNode cn = member.node();
                if (candidate(world, cn)) {
                    List<String> list = cn.permittedSubclasses;
                    if (new HashSet<>(list).size() != list.size()) { closed = false; break; }
                    found.put(name, List.copyOf(list));
                    for (String child : list) {
                        World.Known p = world.known(child);
                        if (p == null || !world.objectClass(child) || !name.equals(p.node().superName)
                                || !world.accessible(name, child)) { closed = false; break; }
                        todo.add(child);
                    }
                } else if ((cn.access & Opcodes.ACC_FINAL) == 0) closed = false;
            }
            if (closed) {
                nodes.putAll(found);
                for (String member : members) roots.put(member, root.name);
            }
        }
    }

    private static boolean candidate(World world, ClassNode cn) throws LiftFailure {
        return (cn.access & Opcodes.ACC_ABSTRACT) != 0 && (cn.access & Opcodes.ACC_INTERFACE) == 0
                && cn.permittedSubclasses != null && !cn.permittedSubclasses.isEmpty() && world.objectClass(cn.name);
    }

    private static boolean linked(JvmVerifier verifier, String name) throws LiftFailure {
        JvmVerifier.Result result = verifier.link(World.binary(name));
        if (result.outcome() == JvmVerifier.Outcome.TOOL) verifier.loadable(World.binary(name), World.binary(name));
        // A verifier-choice class or a work-bound refusal opens the tree; it never fabricates a node.
        return result.outcome() == JvmVerifier.Outcome.LINKED;
    }

    boolean node(String name) { return nodes.containsKey(name); }
    List<String> permitted(String name) { return nodes.getOrDefault(name, List.of()); }
    boolean sameTree(String a, String b) { return roots.containsKey(a) && roots.get(a).equals(roots.get(b)); }

    String join(World world, String a, String b) throws LiftFailure {
        if (!sameTree(a, b)) return null;
        Set<String> ancestors = new HashSet<>();
        for (String c = a; c != null && ancestors.add(c); c = world.known(c).node().superName) {
            if (c.equals(roots.get(a))) break;
        }
        Set<String> seen = new HashSet<>();
        for (String c = b; c != null && seen.add(c); c = world.known(c).node().superName) {
            if (ancestors.contains(c)) return c;
            if (c.equals(roots.get(b))) break;
        }
        throw new LiftFailure(World.binary(a), "closed tree has no common ancestor");
    }

    boolean below(World world, String child, String parent) throws LiftFailure {
        return sameTree(child, parent) && world.assignable(child, parent) == World.Tri.YES;
    }
}
