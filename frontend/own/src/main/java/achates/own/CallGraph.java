package achates.own;

import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Deque;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.TreeSet;

/** SCCs of every IR call (dead calls included), in callee-first order; iterative walks do not consume the Java stack. */
final class CallGraph {
    private CallGraph() {}

    /** Constant triples of the whole call closure; propagate to a fixed point within callee-first SCCs. */
    static Map<String, Set<achates.ir.Ir.FieldKey>> staticReads(Map<String, Scan> scans) {
        Map<String, Set<achates.ir.Ir.FieldKey>> out = new HashMap<>();
        scans.forEach((id, scan) -> out.put(id, new HashSet<>(scan.staticReads)));
        for (List<String> component : components(scans.keySet(), scans)) {
            boolean changed;
            do {
                changed = false;
                for (String id : component) {
                    for (String callee : scans.get(id).callees()) {
                        changed |= out.get(id).addAll(out.getOrDefault(callee, Set.of()));
                    }
                }
            } while (changed);
        }
        return out;
    }

    private record Frame(String id, Iterator<String> edges) {}

    static List<List<String>> components(Set<String> methods, Map<String, Scan> scans) {
        Map<String, List<String>> callers = new HashMap<>();
        for (String id : methods) {
            for (String callee : scans.get(id).callees()) {
                if (methods.contains(callee)) {
                    callers.computeIfAbsent(callee, k -> new ArrayList<>()).add(id);
                }
            }
        }
        List<String> finished = new ArrayList<>();
        Set<String> seen = new HashSet<>();
        Deque<Frame> stack = new ArrayDeque<>();
        for (String root : new TreeSet<>(methods)) {
            if (!seen.add(root)) {
                continue;
            }
            stack.push(new Frame(root, scans.get(root).callees().iterator()));
            while (!stack.isEmpty()) {
                Frame f = stack.peek();
                if (!f.edges().hasNext()) {
                    finished.add(stack.pop().id());
                } else {
                    String next = f.edges().next();
                    if (methods.contains(next) && seen.add(next)) {
                        stack.push(new Frame(next, scans.get(next).callees().iterator()));
                    }
                }
            }
        }
        Collections.reverse(finished);
        seen.clear();
        List<List<String>> components = new ArrayList<>();
        Deque<String> pending = new ArrayDeque<>();
        for (String root : finished) {
            if (!seen.add(root)) {
                continue;
            }
            List<String> component = new ArrayList<>();
            pending.push(root);
            while (!pending.isEmpty()) {
                String id = pending.pop();
                component.add(id);
                for (String caller : callers.getOrDefault(id, List.of())) {
                    if (seen.add(caller)) {
                        pending.push(caller);
                    }
                }
            }
            component.sort(Scan.BYTES);
            components.add(List.copyOf(component));
        }
        Collections.reverse(components);
        return components;
    }

    /** The two triggers and their shared transitive closure for closed_world (section 8, assumes, item 7). */
    static Set<String> closedWorld(Map<String, Scan> scans) {
        Map<String, List<String>> callers = new HashMap<>();
        Deque<String> pending = new ArrayDeque<>();
        for (var entry : scans.entrySet()) {
            if (entry.getValue().cha || entry.getValue().namesNode() || entry.getValue().namesLeaf()) {
                pending.add(entry.getKey());
            }
            for (String callee : entry.getValue().callees()) {
                callers.computeIfAbsent(callee, k -> new ArrayList<>()).add(entry.getKey());
            }
        }
        Set<String> needs = new HashSet<>();
        while (!pending.isEmpty()) {
            String id = pending.remove();
            if (needs.add(id)) {
                pending.addAll(callers.getOrDefault(id, List.of()));
            }
        }
        return needs;
    }
}
